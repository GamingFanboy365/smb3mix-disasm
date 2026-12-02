#!/usr/bin/env python3
"""shifttest.py - check that the source can move: shift code, compare play.

    shifttest.py baserom.nes SCRIPT FRAMES [BANK...]

Makes a copy of src/ in which every bank (or the banks given) gets one extra
byte just before its first code label - moving all its code and the data
after it by one - and one byte less of its last $FF fill, so it still fits.
Both ROMs are then played with nesemu.py from the same input script, and
what is on screen (nametables, palette, sprites) is compared every frame.
If every reference in the source is a label, the two play the same; the
first frame that differs points at a raw address (or at data whose place is
fixed by design, such as DMC samples, which are not on screen).

Prints the banks shifted and the first differing frame, if any.
"""

import hashlib
import os
import re
import shutil
import subprocess
import sys
import tempfile

ROOT = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))
sys.path.insert(0, os.path.join(ROOT, 'tools'))
import nesemu  # noqa: E402


def shift_source(src, dst, banks):
    shutil.copytree(src, dst)
    done = []
    for b in banks:
        path = os.path.join(dst, 'prg', f'bank{b:02d}.asm')
        lines = open(path).read().split('\n')
        first = next((i for i, l in enumerate(lines)
                      if re.match(r'^(sub|loc)_\d+_[0-9A-F]{4}:|^[A-Z]\w*:$', l) and
                      i + 1 < len(lines) and re.match(r'^\t[A-Z]{3}\b', lines[i + 1])), None)
        fills = [i for i, l in enumerate(lines) if re.match(r'^\t\.res (\d+), \$FF$', l)
                 and int(re.match(r'^\t\.res (\d+)', l).group(1)) >= 2]
        if first is None or not fills or fills[-1] < first:
            continue
        last = fills[-1]
        n = int(re.match(r'^\t\.res (\d+)', lines[last]).group(1))
        lines[last] = f'\t.res {n - 1}, $FF'
        lines.insert(first, '\t.byte $EA\t; shifttest')
        open(path, 'w').write('\n'.join(lines))
        done.append(b)
    return done


def build(srcdir, out):
    r = subprocess.run([sys.executable, os.path.join(ROOT, 'tools', 'asm6502.py'),
                        '-C', os.path.join(srcdir, 'layout.cfg'), '-o', out,
                        os.path.join(srcdir, 'main.asm')], capture_output=True, text=True)
    if r.returncode:
        sys.exit('build failed: ' + r.stderr.strip())


def screens(rom, script, frames):
    n = nesemu.NES(rom, nesemu.parse_script(script))
    hashes = []
    orig = n.apply_events

    def ap(events, frame):
        orig(events, frame)
        h = hashlib.md5(bytes(n.vram) + bytes(n.palette) + bytes(n.oam)).hexdigest()
        hashes.append(h)
    n.apply_events = ap
    try:
        n.run(frames)
    except nesemu.Halt as e:
        hashes.append(f'halt: {e}')
    return hashes


def main():
    baserom, script, frames = sys.argv[1], sys.argv[2], int(sys.argv[3])
    banks = [int(x) for x in sys.argv[4:]] or list(range(64))
    rom = open(baserom, 'rb').read()
    tmp = tempfile.mkdtemp(prefix='shifttest-')
    src = os.path.join(tmp, 'src')
    os.makedirs(os.path.join(tmp, 'build', 'extracted'))
    shutil.copy(os.path.join(ROOT, 'build', 'extracted', 'chr.bin'),
                os.path.join(tmp, 'build', 'extracted', 'chr.bin'))
    done = shift_source(os.path.join(ROOT, 'src'), src, banks)
    out = os.path.join(tmp, 'shifted.nes')
    build(src, out)
    shifted = open(out, 'rb').read()
    print(f'shifted banks: {done}')
    print(f'bytes that differ from the original: {sum(a != b for a, b in zip(rom, shifted))}')
    a, b = screens(rom, script, frames), screens(shifted, script, frames)
    for i, (x, y) in enumerate(zip(a, b)):
        if x != y:
            print(f'first differing frame: {i} ({x[:12]} vs {y[:12]})')
            break
    else:
        print(f'same screens for all {min(len(a), len(b))} frames')
    shutil.rmtree(tmp)


if __name__ == '__main__':
    main()
