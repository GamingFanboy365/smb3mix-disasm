#!/usr/bin/env python3
"""mdbuild.py - build the Genesis ROM of the port from the user's ROM.

    mdbuild.py [baserom.nes] [OUT] [--lockstep | --profile]   (defaults: baserom.nes, build/smb3mix-md.bin)

--lockstep makes a test build for tools/lockstep.py: it copies NES RAM to
$FF1000 or $FF3800 as each NMI begins, and holds each NMI back until the
main loop waits for it (so it never lags). --profile makes one that also
notes, on every line, where the 68000 is (at $FF3000, 512 longs, the next
one at $FF2FFE), with the MMC3's scanline counter kept by those interrupts.

1. tools/asm6502.py exports the disassembly (src/) as build/prg.json;
2. tools/recomp.py translates its 6502 code into build/md-gen/code.s;
3. the 64 PRG banks are taken from the user's ROM (after checking it is the
   expected one) into build/md-gen/prg.bin, for the data the code reads,
   and its CHR-ROM is converted to Genesis tiles (write_chr) for
   genesis/render.s;
4. genesis/*.s and build/md-gen/*.s are assembled with the distribution's
   GNU binutils for the 68000 and linked with genesis/md.ld; the header
   checksum is filled in.
Everything made goes to build/; nothing of the game is committed.
"""

import glob
import hashlib
import math
import os
import struct
import subprocess
import sys

ROOT = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))
SHA1 = '9c69dff7714c8a661f6cc8c861cb3c6f3ffe7675'
SHA1_NOHEADER = 'ffc8a6b1663098752a672b88639e70dfcfb0a8ba'      # without the 16-byte header


def run(args, **kw):
    r = subprocess.run(args, capture_output=True, text=True, **kw)
    if r.returncode:
        sys.exit(os.path.basename(args[0]) + ' failed:\n' + (r.stderr or r.stdout)[-4000:])
    return r.stdout


def nes_color(c):
    """An RGB guess (0-1 each) for NES colour c, from how the PPU makes its
    video signal: each colour is a square wave between two voltage levels set
    by the colour's row (bits 4-5), high for half of the colour clock at a
    phase set by its hue (bits 0-3). Hue 0 stays at the high level (grey),
    hue 13 at the low one, 14 and 15 are black. The luma is the wave's mean;
    the chroma is its fundamental, at the hue's phase (30 degrees a step,
    hue 8 being the colour burst's). Luma and chroma then go through the
    usual YUV to RGB sums."""
    low = (0.350, 0.518, 0.962, 1.550)            # volts, by row
    high = (1.094, 1.506, 1.962, 1.962)
    black, white = 0.518, 1.962
    hue, row = c & 15, (c >> 4) & 3
    if hue >= 14:
        return (0.0, 0.0, 0.0)
    lo, hi = low[row], high[row]
    if hue == 0:
        lo = hi
    elif hue == 13:
        hi = lo
    y = ((lo + hi) / 2 - black) / (white - black)
    # a square wave's fundamental is 4/pi of its half swing; a TV's chroma
    # filter passes somewhat less, hence 0.75
    a = (hi - lo) / 2 * 4 / math.pi * 0.75 / (white - black) if 1 <= hue <= 12 else 0.0
    ang = math.radians((hue - 8) * 30 + 165)
    u, v = a * math.cos(ang), a * math.sin(ang)
    rgb = (y + 1.140 * v, y - 0.395 * u - 0.581 * v, y + 2.032 * u)
    return tuple(min(1.0, max(0.0, x)) for x in rgb)


def md_color(c):
    """NES colour c as a Genesis CRAM word (----BBB-GGG-RRR-)."""
    r, g, b = (round(x * 7) for x in nes_color(c))
    return b << 9 | g << 5 | r << 1


ANIM_FIRST = 0x60               # the levels' animated background banks: $60, $62, $64, $66 and
ANIM_COUNT = 8                  # round again in slot 2 of the table, $61, $63, ... in slot 3


def anim_tables(chr_rom):
    """For each animated bank, the runs of tiles in which the next one
    differs, as VDP writes for render.s (ren_vblank): the budget it takes
    in bytes, runs - 1, then for each run the DMA length registers, the low
    source registers (the bank's own to be added) and the VRAM command."""
    def tile(bank, i):
        o = bank * 0x400 + i * 16
        return chr_rom[o:o + 16]
    lines = ['\t.globl chr_anim', 'chr_anim:',
             '\t.word ' + ', '.join(f'chr_anim{n} - chr_anim' for n in range(ANIM_COUNT))]
    for n in range(ANIM_COUNT):
        old, new = ANIM_FIRST + n, ANIM_FIRST + (n + 2) % ANIM_COUNT
        runs = []
        for i in range(64):
            if tile(old, i) != tile(new, i):
                if runs and i - runs[-1][1] <= 2:       # (one tile over costs less than a run)
                    runs[-1][1] = i
                else:
                    runs.append([i, i])
        lines.append(f'chr_anim{n}:')
        lines.append(f'\t.word {sum((b - a + 1) * 32 + 40 for a, b in runs)}, {len(runs) - 1}')
        for a, b in runs:
            words = (b - a + 1) * 16
            vram = (2 + (n & 1)) * 0x800 + a * 32
            lines.append(f'\t.long 0x{0x94009300 | (words >> 8) << 16 | words & 0xFF:08X}, '
                         f'0x{0x96009500 | (a >> 4) << 16 | (a << 4) & 0xFF:08X}, '
                         f'0x{(0x4000 | vram) << 16 | 0x80:08X}')
    return lines


def write_chr(chr_rom, gen):
    """The CHR-ROM as Genesis tiles, in two forms, for runtime.s's renderer
    (render.s) to copy to VRAM with DMA: background tiles keep the NES's
    pixel values 0-3 (colours 1-3 of a palette line), sprite tiles have 1-3
    moved to 5-7 (0 stays transparent), so that each of the four palette
    lines holds a background palette and a sprite palette. A 1 KB CHR bank
    becomes 2 KB (64 tiles), at bank * 2 KB in each form. Also the NES
    colours as CRAM words (md_color)."""
    expand = []                                   # (low plane, high plane) byte -> 4 bytes, per form
    for form in (0, 4):
        t = []
        for lo in range(256):
            for hi in range(256):
                px = [(lo >> (7 - i) & 1) | (hi >> (7 - i) & 1) << 1 for i in range(8)]
                px = [p + form if p else 0 for p in px]
                t.append(bytes(px[i] << 4 | px[i + 1] for i in range(0, 8, 2)))
        expand.append(t)
    for name, t in zip(('chr-bg.bin', 'chr-spr.bin'), expand):
        out = bytearray()
        for tile in range(0, len(chr_rom), 16):
            for row in range(8):
                out += t[chr_rom[tile + row] << 8 | chr_rom[tile + 8 + row]]
        open(os.path.join(gen, name), 'wb').write(out)
    lines = ['| The CHR-ROM as Genesis tiles (tools/mdbuild.py, write_chr), and the NES colours.',
             '\t.section .rodata.chr,"a"', '\t.balign 2048',
             '\t.globl chr_bg, chr_spr, nes_colors',
             'chr_bg:', f'\t.incbin "{os.path.join(gen, "chr-bg.bin")}"',
             'chr_spr:', f'\t.incbin "{os.path.join(gen, "chr-spr.bin")}"',
             'nes_colors:']
    for i in range(0, 64, 8):
        lines.append('\t.word ' + ', '.join(f'0x{md_color(c):03X}' for c in range(i, i + 8)))
    lines += anim_tables(chr_rom)
    open(os.path.join(gen, 'chr.s'), 'w').write('\n'.join(lines) + '\n')


def main():
    args = [a for a in sys.argv[1:] if not a.startswith('--')]
    profile = '--profile' in sys.argv
    lockstep = '--lockstep' in sys.argv or profile
    rom_path = args[0] if args else os.path.join(ROOT, 'baserom.nes')
    out = args[1] if len(args) > 1 else os.path.join(ROOT, 'build',
                                                     'smb3mix-md-profile.bin' if profile else
                                                     'smb3mix-md-lockstep.bin' if lockstep else 'smb3mix-md.bin')
    if os.path.exists(out):                   # never leave an old ROM to be mistaken for this one
        os.remove(out)
    rom = open(rom_path, 'rb').read()
    if hashlib.sha1(rom[16:]).hexdigest() != SHA1_NOHEADER:     # (copies differ in the header)
        sys.exit(f'{rom_path} is not the expected Super Mario Bros. 3 Mix ROM (SHA-1 {SHA1})')
    gen = os.path.join(ROOT, 'build', 'md-gen')
    obj_dir = os.path.join(ROOT, 'build', 'md-obj')
    os.makedirs(gen, exist_ok=True)
    os.makedirs(obj_dir, exist_ok=True)
    py = sys.executable
    run([py, '-I', os.path.join(ROOT, 'tools', 'asm6502.py'), '-C', os.path.join(ROOT, 'src', 'layout.cfg'),
         '-o', os.path.join(ROOT, 'build', 'prg-check.nes'), '--json', os.path.join(ROOT, 'build', 'prg.json'),
         os.path.join(ROOT, 'src', 'main.asm')])
    print(run([py, '-I', os.path.join(ROOT, 'tools', 'recomp.py'), os.path.join(ROOT, 'build', 'prg.json'),
               os.path.join(gen, 'code.s')]).splitlines()[0])
    prg = rom[16:16 + 64 * 0x2000]
    open(os.path.join(gen, 'prg.bin'), 'wb').write(prg)
    lines = ['| The 64 PRG banks of the user\'s ROM, in order (runtime.s counts on it).',
             '\t.section .rodata.prg,"a"', '\t.even']
    for b in range(64):
        lines.append(f'\t.globl prg{b:02d}')
        lines.append(f'prg{b:02d}:')
        lines.append(f'\t.incbin "{os.path.join(gen, "prg.bin")}", 0x{b * 0x2000:X}, 0x2000')
    open(os.path.join(gen, 'prg.s'), 'w').write('\n'.join(lines) + '\n')
    run([py, '-I', os.path.join(ROOT, 'tools', 'z80drv.py'), os.path.join(gen, 'z80drv.s')])
    write_chr(rom[16 + 64 * 0x2000:16 + 64 * 0x2000 + 256 * 0x400], gen)
    objs = []
    for src in sorted(glob.glob(os.path.join(ROOT, 'genesis', '*.s'))) + \
            [os.path.join(gen, 'code.s'), os.path.join(gen, 'prg.s'), os.path.join(gen, 'z80drv.s'),
             os.path.join(gen, 'chr.s')]:
        obj = os.path.join(obj_dir, os.path.basename(src)[:-2] + '.o')
        run(['m68k-linux-gnu-as', '-m68000', '--register-prefix-optional', '-I', gen] +
            (['--defsym', 'LOCKSTEP=1'] if lockstep else []) +
            (['--defsym', 'PROFILE=1'] if profile else []) + ['-o', obj, src])
        objs.append(obj)
    elf = os.path.join(obj_dir, 'smb3mix-md.elf')
    run(['m68k-linux-gnu-ld', '-T', os.path.join(ROOT, 'genesis', 'md.ld'), '-Map',
         os.path.join(obj_dir, 'smb3mix-md.map'), '-o', elf] + objs)
    run(['m68k-linux-gnu-objcopy', '-O', 'binary', '--only-section=.text', elf, out])
    img = bytearray(open(out, 'rb').read())
    if len(img) % 2:
        img.append(0)
    total = sum(struct.unpack('>%dH' % ((len(img) - 0x200) // 2), bytes(img[0x200:]))) & 0xFFFF
    img[0x18E:0x190] = struct.pack('>H', total)
    open(out, 'wb').write(img)
    print(f'{out}: {len(img)} bytes, checksum ${total:04X}')


if __name__ == '__main__':
    main()
