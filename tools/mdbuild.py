#!/usr/bin/env python3
"""mdbuild.py - build the Genesis ROM of the port.

    mdbuild.py [OUT]        (default build/smb3mix-md.bin)

Assembles genesis/*.s with the distribution's GNU binutils for the 68000
(m68k-linux-gnu-as, -ld, -objcopy), links them with genesis/md.ld, and
writes the header checksum. The result is built on the user's machine from
their own ROM (once the port reads it); it is not committed.
"""

import glob
import os
import struct
import subprocess
import sys

ROOT = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))
TOOLS = {'as': 'm68k-linux-gnu-as', 'ld': 'm68k-linux-gnu-ld', 'objcopy': 'm68k-linux-gnu-objcopy'}


def run(args):
    r = subprocess.run(args, capture_output=True, text=True)
    if r.returncode:
        sys.exit(' '.join(args[:1]) + ' failed:\n' + r.stderr)


def main():
    out = sys.argv[1] if len(sys.argv) > 1 else os.path.join(ROOT, 'build', 'smb3mix-md.bin')
    obj_dir = os.path.join(ROOT, 'build', 'md-obj')
    os.makedirs(obj_dir, exist_ok=True)
    objs = []
    for src in sorted(glob.glob(os.path.join(ROOT, 'genesis', '*.s'))):
        obj = os.path.join(obj_dir, os.path.basename(src)[:-2] + '.o')
        run([TOOLS['as'], '-m68000', '--register-prefix-optional', '-o', obj, src])
        objs.append(obj)
    elf = os.path.join(obj_dir, 'smb3mix-md.elf')
    run([TOOLS['ld'], '-T', os.path.join(ROOT, 'genesis', 'md.ld'), '-o', elf] + objs)
    run([TOOLS['objcopy'], '-O', 'binary', elf, out])
    rom = bytearray(open(out, 'rb').read())
    if len(rom) % 2:
        rom.append(0)
    total = sum(struct.unpack('>%dH' % ((len(rom) - 0x200) // 2), bytes(rom[0x200:]))) & 0xFFFF
    rom[0x18E:0x190] = struct.pack('>H', total)
    open(out, 'wb').write(rom)
    print(f'{out}: {len(rom)} bytes, checksum ${total:04X}')


if __name__ == '__main__':
    main()
