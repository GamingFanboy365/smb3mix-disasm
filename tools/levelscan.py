#!/usr/bin/env python3
"""levelscan.py - find where each level's data ends by running the game's
own loader on it in tools/nesemu.py.

    levelscan.py baserom.nes info/levels.txt

The world map's tables (bank 12) give every level: its tileset, its layout
(in the tileset's $A000 bank) and its object list (in bank 6, at $C000).
Object lists are a header byte and 3-byte records up to $FF. Layouts are a
9-byte header and generator records whose length depends on the tileset and
the generator, so instead of decoding them here, the game's loader (bank 62,
$9644) is run on each layout, from a state taken in a real level, and every
byte it reads through Level_LayoutPtr is noted. The last one is the $FF that
ends the layout.

Levels link to other areas (pipes, bonus rooms) through their headers, and
those are followed too.

info/levels.txt gets one line per level (addresses only, no game data):
  level WORLD INDEX TILESET LAYOUTBANK LAYOUTSTART LAYOUTEND OBJSTART OBJEND
  area from BANK LAYOUT TILESET LAYOUTBANK LAYOUTSTART LAYOUTEND OBJSTART OBJEND
(an area is reached from the level or area whose layout is BANK:LAYOUT)
  orphan BANK TILESET LAYOUTSTART LAYOUTEND
(a layout found between known ones: the loader's chain from the gap's
start ends exactly at the next known layout)
"""

import collections
import copy
import os
import sys

sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
import nesemu  # noqa: E402

MAP_BANK = 12
TABLES = dict(rowts=0xB397, col=0xB3AB, obj=0xB3BF, lay=0xB3D3)
LOADER = 0x9644
SENTINEL = 0xFFE8          # $FF fill in bank 63; the loader's RTS returns here + 1
OBJ_BANK = 6


def map_levels(prg):
    bk = prg[MAP_BANK * 0x2000:(MAP_BANK + 1) * 0x2000]
    rd = lambda a: bk[a - 0xA000]
    w = lambda a: rd(a) | rd(a + 1) << 8
    out = []
    for world in range(8):
        rowts, col, obj, lay = (w(TABLES[k] + 2 * world) for k in ('rowts', 'col', 'obj', 'lay'))
        for i in range(col - rowts):
            out.append((world + 1, i, rd(rowts + i) & 15, w(lay + 2 * i), w(obj + 2 * i)))
    return out


def object_extent(prg, start):
    b = prg[OBJ_BANK * 0x2000:(OBJ_BANK + 1) * 0x2000]
    p = start + 1
    while b[p - 0xC000] != 0xFF:
        p += 3
    return p


def in_level_state(rom):
    """A machine state taken during World 1-1 (from info/emu/world1-style input)."""
    script = [(0, 'buttons', 0, None), (300, 'buttons', 8, None), (306, 'buttons', 0, None),
              (500, 'buttons', 8, None), (506, 'buttons', 0, None), (700, 'buttons', 8, None),
              (706, 'buttons', 0, None), (900, 'buttons', 1, None), (906, 'buttons', 0, None),
              (1100, 'buttons', 1, None), (1106, 'buttons', 0, None), (1460, 'buttons', 0x80, None),
              (1470, 'buttons', 0, None), (1560, 'buttons', 1, None), (1566, 'buttons', 0, None)]
    n = nesemu.NES(rom, script)
    n.run(1900)
    if n.ram[0x070A] == 0:
        sys.exit('levelscan: not in a level at frame 1900')
    return n


def run_loader(base, prg, tileset, layout):
    n = copy.deepcopy(base)
    b62 = prg[62 * 0x2000:63 * 0x2000]
    page_c, page_a = b62[0x3B0 + tileset], b62[0x3C4 + tileset]
    n.ram[0x070A] = tileset
    n.ram[0x0061], n.ram[0x0062] = layout & 0xFF, layout >> 8
    n.ram[0x03C7] = 0
    n.ram[0x071F], n.ram[0x0720] = page_c, page_a
    n.regs[6], n.regs[7] = page_c, page_a
    n.update_map()
    n.push((SENTINEL - 1) >> 8)
    n.push((SENTINEL - 1) & 0xFF)
    n.pc = LOADER
    reads = []
    orig_read = n.read

    def read(addr):
        v = orig_read(addr)
        if n.cur_izy_61 and 0xA000 <= addr < 0xC000:
            reads.append(addr)
        return v
    n.read = read
    n.cur_izy_61 = False
    orig_op = n.operand_addr

    def operand_addr(mode, lo, hi):
        n.cur_izy_61 = mode == 'izy' and lo == 0x61
        return orig_op(mode, lo, hi)
    n.operand_addr = operand_addr
    for _ in range(3_000_000):
        if n.pc == SENTINEL:
            break
        n.cur_izy_61 = False
        try:
            n.step()
        except nesemu.Halt:
            return None
    else:
        return None
    return page_a, reads


def layout_chain(base, prg, ts, p, end):
    """Layouts one after another from p, if they end exactly at `end`."""
    chain = []
    while p < end:
        res = run_loader(base, prg, ts, p)
        if res is None or not res[1] or max(res[1]) >= end or min(res[1]) < p:
            return None
        chain.append((p, max(res[1])))
        p = max(res[1]) + 1
    return chain if p == end else None


def main():
    rom = open(sys.argv[1], 'rb').read()
    prg = rom[16:16 + 0x80000]
    base = in_level_state(rom)
    lines = ['# Every level reached from the world maps (written by tools/levelscan.py):',
             '# world, index on that map, tileset, layout bank and first/last byte of its',
             '# layout, first/last byte of its object list (bank 6). Addresses only.']
    bad = 0
    # Levels from the maps, then the areas their headers link to (pipes, bonus
    # rooms): header bytes 0-1 = the other area's layout, 2-3 its objects, and
    # the low nibble of byte 6 its tileset.
    todo = [(f'{world} {i}', ts, lay, obj) for world, i, ts, lay, obj in map_levels(prg)]
    seen = set()
    while todo:
        who, ts, lay, obj = todo.pop(0)
        if lay < 0xA000 or lay >= 0xC000:
            lines.append(f'# {who}: no level (tileset {ts}, layout ${lay:04X})')
            continue
        if (ts, lay) in seen:
            continue
        seen.add((ts, lay))
        res = run_loader(base, prg, ts, lay)
        oend = object_extent(prg, obj) if 0xC000 <= obj < 0xE000 else None
        if res is None or not res[1]:
            lines.append(f'# {who}: loader did not finish (layout ${lay:04X})')
            bad += 1
            continue
        bank, reads = res
        end = max(reads)
        kind = 'level' if not who.startswith('from') else 'area '
        lines.append(f'{kind} {who} {ts} {bank} {lay:04X} {end:04X} '
                     + (f'{obj:04X} {oend:04X}' if oend else '- -'))
        hb = prg[bank * 0x2000:(bank + 1) * 0x2000]
        h = lambda k: hb[lay - 0xA000 + k]
        alt_lay, alt_obj, alt_ts = h(0) | h(1) << 8, h(2) | h(3) << 8, h(6) & 0x0F
        if 0xA000 <= alt_lay < 0xC000 and alt_ts and (alt_ts, alt_lay) not in seen:
            todo.append((f'from {bank} {lay:04X}', alt_ts, alt_lay, alt_obj))
    # Layouts nothing above reaches (doors and the like lead to them through
    # other tables): in a gap between two known layouts of the same bank,
    # run the loader from the gap's start, and keep the chain of layouts it
    # finds only if they end exactly where the next known layout begins.
    b62 = prg[62 * 0x2000:63 * 0x2000]
    ts_of_bank = {}
    for t in range(16):
        ts_of_bank.setdefault(b62[0x3C4 + t], t)
    known = collections.defaultdict(list)
    for l in lines:
        w = l.split()
        if w and w[0] in ('level', 'area'):
            bank, st, en = (int(w[4]), int(w[5], 16), int(w[6], 16)) if w[0] == 'level' else \
                           (int(w[5]), int(w[6], 16), int(w[7], 16))
            known[bank].append((st, en))
    found = 0
    for bank, spans in known.items():
        ts = ts_of_bank.get(bank)
        if ts is None:
            continue
        spans = sorted(set(spans))
        # also the edges: after the block tables ($A000-$A3FF), and up to the
        # bank's trailing $FF fill
        d = prg[bank * 0x2000:(bank + 1) * 0x2000]
        end = 0x2000
        while end and d[end - 1] == 0xFF:
            end -= 1
        # (the last layout's closing $FF is the first byte of that fill)
        spans = [(0xA3FF, 0xA3FF)] + spans + [(0xA000 + end + 1, 0xA000 + end + 1)]
        for (s0, e0), (s1, e1) in zip(spans, spans[1:]):
            if e0 + 1 >= s1:
                continue
            chain = layout_chain(base, prg, ts, e0 + 1, s1)
            if chain is None:
                # the gap may start with something else (code or tables
                # before a bank's first layout): try later starts whose
                # first four bytes look like a header (no linked area, or a
                # layout pointer in $A000-$BFFF and objects in $C000-$DFFF)
                for st in range(e0 + 2, s1 - 9):
                    o = st - 0xA000
                    lay, obj = d[o] | d[o + 1] << 8, d[o + 2] | d[o + 3] << 8
                    if not (lay == obj == 0 or 0xA000 <= lay < 0xC000 and 0xC000 <= obj < 0xE000):
                        continue
                    chain = layout_chain(base, prg, ts, st, s1)
                    if chain is not None:
                        break
            for st, en in chain or []:
                lines.append(f'orphan {bank} {ts} {st:04X} {en:04X}')
                found += 1
    print(f'{found} more layouts found between known ones')
    open(sys.argv[2], 'w').write('\n'.join(lines) + '\n')
    print(f'{sys.argv[2]}: {sum(1 for l in lines if l.startswith("level"))} levels, '
          f'{sum(1 for l in lines if l.startswith("area"))} linked areas, {bad} failed')


if __name__ == '__main__':
    main()
