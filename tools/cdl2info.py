#!/usr/bin/env python3
"""cdl2info.py - turn nesemu.py's code/data log into info/cdl.txt.

    cdl2info.py PREFIX [PREFIX...] info/cdl.txt [--base info/disasm.cfg]

Several logs (one per run) are merged.

info/cdl.txt holds only addresses (no game data), so it can be committed:
  window BANK ADDR...          windows the bank's code ran from
  entry BANK ADDR              a jump/call/branch/interrupt target that ran
  xref BANK INSN TARGETBANK    the instruction at INSN reached into TARGETBANK
  code BANK START END          a run of bytes that ran as code
  read BANK START END          a run of bytes read as data (not as code)
It also reports banks whose code ran from a window other than the one
info/disasm.cfg gives them.
"""

import argparse
import collections
import os
import sys

sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
F_OP, F_ARG, F_READ, F_ENTRY = 1, 2, 4, 8


def main():
    ap = argparse.ArgumentParser()
    ap.add_argument('prefix', nargs='+')
    ap.add_argument('out')
    ap.add_argument('--base', default=None)
    args = ap.parse_args()
    cdl = None
    windows = collections.defaultdict(set)
    xrefs = []
    for prefix in args.prefix:
        data = open(prefix + '.bin', 'rb').read()
        cdl = bytearray(data) if cdl is None else bytearray(a | b for a, b in zip(cdl, data))
        for line in open(prefix + '.txt'):
            w = line.split()
            if w and w[0] == 'window':
                windows[int(w[1])] |= {int(x, 16) for x in w[2:]}
            elif w and w[0] == 'xref':
                xrefs.append((int(w[1]), int(w[2], 16), int(w[3])))
    base = {}
    if args.base:
        import disasm
        base = disasm.Config(args.base).base
        base.update(disasm.FIXED)
    out = ['# Code/data log from tools/nesemu.py runs (see info/emu/), converted by',
           '# tools/cdl2info.py. Addresses only; no game data.', '']
    for b in sorted(windows):
        out.append(f'window {b} ' + ' '.join(f'{x:04X}' for x in sorted(windows[b])))
        if base and b in base and base[b] not in windows[b]:
            print(f'bank {b}: ran from {sorted(hex(x) for x in windows[b])}, '
                  f'configured at {base[b]:04X}')
    nbanks = len(cdl) // 0x2000
    for b in range(nbanks):
        if b not in windows:
            continue
        if len(windows[b]) != 1:
            print(f'bank {b} ran from more than one window; entries use {min(windows[b]):04X}')
        win = min(windows[b])
        for o in range(0x2000):
            c = cdl[b * 0x2000 + o]
            if c & F_ENTRY and c & F_OP:
                out.append(f'entry {b} {win + o:04X}')
    for b in range(nbanks):
        if b not in windows:
            continue
        win = min(windows[b])
        o = 0
        while o < 0x2000:
            if cdl[b * 0x2000 + o] & (F_OP | F_ARG):
                e = o
                while e + 1 < 0x2000 and cdl[b * 0x2000 + e + 1] & (F_OP | F_ARG):
                    e += 1
                out.append(f'code {b} {win + o:04X} {win + e:04X}')
                o = e + 1
            else:
                o += 1
    for b, a, tb in sorted(set(xrefs)):
        out.append(f'xref {b} {a:04X} {tb}')
    for b in range(nbanks):
        win = min(windows[b]) if b in windows else base.get(b, 0)
        o = 0
        while o < 0x2000:
            c = cdl[b * 0x2000 + o]
            if c & F_READ and not c & (F_OP | F_ARG):
                e = o
                while e + 1 < 0x2000 and cdl[b * 0x2000 + e + 1] & F_READ and \
                        not cdl[b * 0x2000 + e + 1] & (F_OP | F_ARG):
                    e += 1
                out.append(f'read {b} {win + o:04X} {win + e:04X}')
                o = e + 1
            else:
                o += 1
    open(args.out, 'w').write('\n'.join(out) + '\n')
    n_entry = sum(1 for line in out if line.startswith('entry'))
    print(f'{args.out}: {n_entry} entries, {len(set(xrefs))} cross-window references')


if __name__ == '__main__':
    main()
