#!/usr/bin/env python3
"""mdbuild.py - build the Genesis ROM of the port from the user's ROM.

    mdbuild.py [baserom.nes] [OUT] [--lockstep | --profile]   (defaults: baserom.nes, build/smb3mix-md.bin)

--lockstep makes a test build for tools/lockstep.py: it copies NES RAM to
$FF1000 as each NMI begins, and holds each NMI back until the main loop
waits for it (so it never lags). --profile makes one that also notes,
on every line, where the 68000 is (at $FF3000, 512 longs, the next one at
$FF2FFE), with the MMC3's scanline counter kept by those interrupts.

1. tools/asm6502.py exports the disassembly (src/) as build/prg.json;
2. tools/recomp.py translates its 6502 code into build/md-gen/code.s;
3. the 64 PRG banks are taken from the user's ROM (after checking it is the
   expected one) into build/md-gen/prg.bin, for the data the code reads;
4. genesis/*.s and build/md-gen/*.s are assembled with the distribution's
   GNU binutils for the 68000 and linked with genesis/md.ld; the header
   checksum is filled in.
Everything made goes to build/; nothing of the game is committed.
"""

import glob
import hashlib
import os
import struct
import subprocess
import sys

ROOT = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))
SHA1 = '9c69dff7714c8a661f6cc8c861cb3c6f3ffe7675'


def run(args, **kw):
    r = subprocess.run(args, capture_output=True, text=True, **kw)
    if r.returncode:
        sys.exit(os.path.basename(args[0]) + ' failed:\n' + (r.stderr or r.stdout)[-4000:])
    return r.stdout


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
    if hashlib.sha1(rom).hexdigest() != SHA1:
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
    objs = []
    for src in sorted(glob.glob(os.path.join(ROOT, 'genesis', '*.s'))) + \
            [os.path.join(gen, 'code.s'), os.path.join(gen, 'prg.s'), os.path.join(gen, 'z80drv.s')]:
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
