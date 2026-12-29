#!/usr/bin/env python3
"""build.py - build Super Mario Bros. 3 Mix from this disassembly.

    python3 tools/build.py [baserom.nes]

Bring your own ROM: the repository holds no game data that isn't code or
written out as source, so the build reads the CHR-ROM from your copy of the
game. Put it at ./baserom.nes (or pass its path). It must be Super Mario Bros.
3 Mix rev 2B as made by applying smb3mix-rev2B-prg1.ips to Super Mario Bros. 3
(USA) (Rev 1); its SHA-1 is checked first.

The build writes build/smb3mix.nes, a listing (build/smb3mix.lst) and a symbol
file (build/smb3mix.sym), then checks that the output matches the original
byte for byte.

    python3 tools/build.py --regen [baserom.nes]

first regenerates src/prg/*.asm and src/layout.cfg with tools/disasm.py from
info/disasm.cfg (this overwrites any hand edits in src/prg/).
"""

import argparse
import hashlib
import os
import subprocess
import sys

ROOT = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))
TOOLS = os.path.join(ROOT, 'tools')

# Super Mario Bros. 3 Mix rev 2B (PRG1 patch), whole .nes file with header
MIX_SHA1 = '9c69dff7714c8a661f6cc8c861cb3c6f3ffe7675'
# The same without the 16-byte header
MIX_SHA1_NOHEADER = 'ffc8a6b1663098752a672b88639e70dfcfb0a8ba'
PRG_SIZE = 0x80000
CHR_SIZE = 0x40000


def sha1(data):
    return hashlib.sha1(data).hexdigest()


def load_baserom(path):
    if not os.path.exists(path):
        sys.exit(f'{path} not found. Put your Super Mario Bros. 3 Mix ROM there '
                 '(see README.md).')
    rom = open(path, 'rb').read()
    if sha1(rom) != MIX_SHA1:
        if len(rom) >= 16 and sha1(rom[16:]) == MIX_SHA1_NOHEADER:
            print(f'note: {path} has a different 16-byte header; its contents match, '
                  'so it will do.')
        else:
            sys.exit(f'{path} is not Super Mario Bros. 3 Mix rev 2B (PRG1): its SHA-1 is '
                     f'{sha1(rom)}, expected {MIX_SHA1}.')
    return rom


def run(cmd):
    print('+', ' '.join(os.path.relpath(c, ROOT) if os.path.isabs(c) else c for c in cmd))
    r = subprocess.run(cmd, cwd=ROOT)
    if r.returncode:
        sys.exit(r.returncode)


def main():
    ap = argparse.ArgumentParser(description='Build SMB3 Mix from source.')
    ap.add_argument('baserom', nargs='?', default=os.path.join(ROOT, 'baserom.nes'))
    ap.add_argument('--regen', action='store_true',
                    help='regenerate src/prg from info/disasm.cfg first')
    args = ap.parse_args()

    rom = load_baserom(args.baserom)
    build = os.path.join(ROOT, 'build')
    extracted = os.path.join(build, 'extracted')
    os.makedirs(extracted, exist_ok=True)
    chr_data = rom[16 + PRG_SIZE:16 + PRG_SIZE + CHR_SIZE]
    with open(os.path.join(extracted, 'chr.bin'), 'wb') as f:
        f.write(chr_data)

    if args.regen:
        run([sys.executable, os.path.join(TOOLS, 'disasm.py'), args.baserom,
             os.path.join(ROOT, 'info', 'disasm.cfg'), os.path.join(ROOT, 'src'),
             '--report', os.path.join(build, 'trace-report.txt'),
             '--readme', os.path.join(ROOT, 'README.md'),
             '--cdl', os.path.join(ROOT, 'info', 'cdl.txt'),
             '--levels', os.path.join(ROOT, 'info', 'levels.txt')])

    out = os.path.join(build, 'smb3mix.nes')
    run([sys.executable, os.path.join(TOOLS, 'asm6502.py'),
         '-C', os.path.join(ROOT, 'src', 'layout.cfg'),
         '-o', out, '-l', os.path.join(build, 'smb3mix.lst'),
         '--symbols', os.path.join(build, 'smb3mix.sym'),
         os.path.join(ROOT, 'src', 'main.asm')])

    built = open(out, 'rb').read()
    if sha1(built) == MIX_SHA1:             # (whatever header the user's copy has)
        print(f'OK: {os.path.relpath(out, ROOT)} matches the original (SHA-1 {sha1(built)})')
        if built[:16] != rom[:16]:
            print('    (your copy differs from it in the header alone)')
        return
    print(f'MISMATCH: {os.path.relpath(out, ROOT)} differs from the original')
    if len(built) != len(rom):
        print(f'  size {len(built)} vs {len(rom)}')
    shown = 0
    for i, (a, b) in enumerate(zip(built, rom)):
        if a != b:
            if i >= 16 and i < 16 + PRG_SIZE:
                bank = (i - 16) // 0x2000
                where = f'PRG bank {bank} +${(i - 16) % 0x2000:04X}'
            else:
                where = 'header' if i < 16 else 'CHR'
            print(f'  ${i:05X} ({where}): built ${a:02X}, original ${b:02X}')
            shown += 1
            if shown == 20:
                break
    sys.exit(1)


if __name__ == '__main__':
    main()
