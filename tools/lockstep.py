#!/usr/bin/env python3
"""lockstep.py - compare the Genesis port with nesemu.py, game frame by game frame.

    lockstep.py baserom.nes PORT.bin FRAMES [--input SCRIPT] [--core atgames]

PORT.bin must be a test build (tools/mdbuild.py --lockstep): it copies NES RAM
to $FF1000 (even game frames) or $FF3800 (odd ones) as each NMI begins, and
takes each game frame's buttons from $FF1FF8-$FF1FFB, where this leaves
them, so that a Genesis frame with two game frames in it (a held NMI run
late in the frame, then the frame's own) keeps both, each with its buttons.
A "game frame" is an NMI that finds the main loop waiting for it ($1C set).
A test build holds each NMI back until the main loop waits for it, so that
it never lags either: this compares what the translated code does, not how
fast it is (tools/mdbuild.py's normal build is the one for that). Both are
compared, and given their input, by game frame:

1. nesemu.py runs the input script (its frames are the NES's frames), on a
   NES with four times the CPU time a frame so that it never lags (see
   NES_SPEED); each game frame's NES RAM at the NMI and the buttons then
   held are noted;
2. the port runs with those buttons pressed by its own game frame count
   (runtime.s's rt_game_frames), and its NES RAM is noted the same way;
3. the first game frame whose RAM differs is printed, with the addresses
   (the stack page and the frame counter $15, which counts lag frames too,
   are left out).
"""

import ctypes
import os
import re
import sys

ROOT = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))
sys.path.insert(0, os.path.join(ROOT, 'tools'))
import mdharness  # noqa: E402
import nesemu  # noqa: E402

# The reference NES has four times the CPU time a frame, so it never lags:
# a lag frame (an NMI that finds the main loop still busy) still runs the
# NMI's sound and frame counter, so lags on either side would make the two
# drift apart. (The test build's NMI waits for the main loop likewise.)
NES_SPEED = 4

NES_TO_MD = [(0x01, 'B'), (0x02, 'A'), (0x04, 'C'), (0x08, 'Start'), (0x10, 'Up'),
             (0x20, 'Down'), (0x40, 'Left'), (0x80, 'Right')]


def nes_game_frames(rom, frames, script):
    """[(RAM at the NMI, buttons held)] for each game frame."""
    n = nesemu.NES(open(rom, 'rb').read(), nesemu.parse_script(script) if script else [])
    n.speed = NES_SPEED
    out = []
    orig = n.interrupt

    def intr(vec):
        if vec == 0xFFFA and n.ram[0x1C]:
            out.append((bytes(n.ram[:0x800]), n.buttons if hasattr(n, 'buttons') else 0))
        orig(vec)
    n.interrupt = intr
    try:
        n.run(frames)
    except nesemu.Halt as e:
        print('nesemu stopped:', e)
    return out


def symbol(name):
    m = open(os.path.join(ROOT, 'build', 'md-obj', 'smb3mix-md.map')).read()
    return int(re.search(r'0x([0-9a-f]+)\s+' + name + r'\n', m).group(1), 16) & 0xFFFF


def port_game_frames(port, frames, buttons_by_gf, core):
    md = mdharness.MD(port, core=core)
    gf_addr = symbol('rt_game_frames')
    ram = ctypes.cast(md.lib.retro_get_memory_data(mdharness.RETRO_MEMORY_SYSTEM_RAM),
                      ctypes.POINTER(ctypes.c_ubyte))
    out = []
    last = 0
    for _ in range(frames):
        gf = int.from_bytes(md.ram()[gf_addr:gf_addr + 2], 'big')
        bits = buttons_by_gf[gf] if gf < len(buttons_by_gf) else 0
        for g in range(gf, gf + 4):         # the next game frames' buttons, for its NMIs
            b = buttons_by_gf[g] if g < len(buttons_by_gf) else 0
            pad = int(f'{b:08b}'[::-1], 2)  # (A in bit 7, as runtime.s's pad_now)
            ram[(0x1FF8 + (g & 3)) ^ 1] = pad   # (the core keeps 16-bit words in host order)
        md.run_frame([b for m, b in NES_TO_MD if bits & m])
        r = md.ram()
        now = int.from_bytes(r[gf_addr:gf_addr + 2], 'big')
        for g in range(last + 1, now + 1):  # game frames that began: their NMI-time copies
            base = 0x3800 if g & 1 else 0x1000
            out.append(r[base:base + 0x800])
        last = now
    return out


def main():
    rom, port, frames = sys.argv[1], sys.argv[2], int(sys.argv[3])
    script, core = None, mdharness.CORE
    a = sys.argv[4:]
    for i in range(0, len(a), 2):
        if a[i] == '--input':
            script = a[i + 1]
        elif a[i] == '--core':
            core = mdharness.ATGAMES_CORE if a[i + 1] == 'atgames' else a[i + 1]
    nes = nes_game_frames(rom, frames, script)
    port_frames = port_game_frames(port, frames + 600, [b for _, b in nes], core)
    print(f'{len(nes)} NES game frames, {len(port_frames)} port game frames')
    for f in range(min(len(nes), len(port_frames))):
        a, b = nes[f][0], port_frames[f]
        diff = [i for i in range(0x800) if a[i] != b[i] and not 0x100 <= i < 0x200 and i != 0x15]
        if diff:
            print(f'first difference at game frame {f}: ' +
                  ' '.join(f'${i:04X}:{a[i]:02X}/{b[i]:02X}' for i in diff[:24]))
            return f
    print('NES RAM the same at every game frame compared')


if __name__ == '__main__':
    main()
