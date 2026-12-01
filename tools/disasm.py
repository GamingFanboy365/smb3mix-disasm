#!/usr/bin/env python3
"""disasm.py - trace Super Mario Bros. 3 Mix's PRG-ROM and write it out as
source for tools/asm6502.py.

    disasm.py baserom.nes info/disasm.cfg OUTDIR [--report report.txt]

The tracer follows code from the reset/NMI/IRQ vectors and from every entry
point listed in the configuration, through branches, JSRs and JMPs, the
game's inline jump tables (a JSR to the dispatch routine followed by a list of
addresses), and its far calls (a routine in another bank, called through the
fixed bank with the bank in A and the address in RAM). Anything it does not
reach is written as data.

MMC3 layout in the game (PRG mode 1): $8000-$9FFF is fixed to bank 62,
$E000-$FFFF to bank 63, and banks 0-61 are switched in at $A000 or $C000. Each
switchable bank is written for one of the two windows (the configuration's
`bank` lines). When code in one window calls into the other, which bank is
there is worked out from the page variables the code set beforehand, from the
configuration's `partner` lines, or else the address stays a number.

The configuration format is described in info/disasm.cfg.
"""

import argparse
import collections
import os
import sys

sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
from opcodes import OPCODES, MODE_SIZE, BRANCHES  # noqa: E402

BANK_SIZE = 0x2000
NBANKS = 64
FIXED = {62: 0x8000, 63: 0xE000}

READS = {'LDA', 'LDX', 'LDY', 'CMP', 'CPX', 'CPY', 'ADC', 'SBC', 'AND', 'ORA',
         'EOR', 'BIT'}
WRITES = {'STA', 'STX', 'STY'}
RMW = {'ASL', 'LSR', 'ROL', 'ROR', 'INC', 'DEC'}

# Hardware registers, named as in the NESdev wiki.
HW_NAMES = {
    0x2000: 'PPUCTRL', 0x2001: 'PPUMASK', 0x2002: 'PPUSTATUS', 0x2003: 'OAMADDR',
    0x2004: 'OAMDATA', 0x2005: 'PPUSCROLL', 0x2006: 'PPUADDR', 0x2007: 'PPUDATA',
    0x4000: 'SQ1_VOL', 0x4001: 'SQ1_SWEEP', 0x4002: 'SQ1_LO', 0x4003: 'SQ1_HI',
    0x4004: 'SQ2_VOL', 0x4005: 'SQ2_SWEEP', 0x4006: 'SQ2_LO', 0x4007: 'SQ2_HI',
    0x4008: 'TRI_LINEAR', 0x400A: 'TRI_LO', 0x400B: 'TRI_HI',
    0x400C: 'NOISE_VOL', 0x400E: 'NOISE_LO', 0x400F: 'NOISE_HI',
    0x4010: 'DMC_FREQ', 0x4011: 'DMC_RAW', 0x4012: 'DMC_START', 0x4013: 'DMC_LEN',
    0x4014: 'OAMDMA', 0x4015: 'SND_CHN', 0x4016: 'JOY1', 0x4017: 'JOY2',
}
# MMC3 registers (only meaningful as write targets).
MMC3_NAMES = {
    0x8000: 'MMC3_BANK_SELECT', 0x8001: 'MMC3_BANK_DATA', 0xA000: 'MMC3_MIRRORING',
    0xA001: 'MMC3_PRG_RAM_PROTECT', 0xC000: 'MMC3_IRQ_LATCH', 0xC001: 'MMC3_IRQ_RELOAD',
    0xE000: 'MMC3_IRQ_DISABLE', 0xE001: 'MMC3_IRQ_ENABLE',
}

# Byte classes
UNK, CODE, CODECONT, DATA = 0, 1, 2, 3


def h4(v):
    return f'${v:04X}'


def h2(v):
    return f'${v:02X}'


class Config:
    def __init__(self, path):
        self.base = {}
        self.entries = []          # (bank, addr, kind, name)
        self.names = {}            # (bank, addr) -> name
        self.comments = {}         # (bank, addr) -> comment
        self.partner = collections.defaultdict(list)   # bank -> [banks]
        self.dispatch = set()      # addresses of inline jump table routines
        self.noreturn = set()      # routines that never return to their caller
        self.farcall = {}          # addr -> (window, bank_reg, lo_ram, hi_ram)
        self.page_vars = {}        # ram address -> window
        self.page_set = {}         # routine address -> window it maps from page var
        self.data = []             # (bank, start, end, fmt)
        self.ram = {}              # address -> name
        self.tables = []           # (bank, addr, count, kind) pointer tables
        self.chr_incbin = True
        self.load(path)

    @staticmethod
    def num(s):
        s = s.strip()
        if s.startswith('$'):
            return int(s[1:], 16)
        if s.lower().startswith('0x'):
            return int(s, 16)
        if all(c in '0123456789abcdefABCDEF' for c in s) and any(c in 'abcdefABCDEF' for c in s):
            return int(s, 16)
        return int(s, 16) if len(s) == 4 else int(s)

    def load(self, path):
        for no, raw in enumerate(open(path), 1):
            line = raw.split('#', 1)[0].strip()
            if not line:
                continue
            w = line.split()
            k = w[0].lower()
            try:
                if k == 'bank':       # bank N BASE
                    self.base[int(w[1])] = int(w[2], 16)
                elif k == 'entry':    # entry BANK ADDR [name]
                    b, a = int(w[1]), int(w[2], 16)
                    self.entries.append((b, a))
                    if len(w) > 3:
                        self.names[(b, a)] = w[3]
                elif k == 'name':     # name BANK ADDR NAME
                    self.names[(int(w[1]), int(w[2], 16))] = w[3]
                elif k == 'comment':
                    self.comments[(int(w[1]), int(w[2], 16))] = line.split(None, 3)[3]
                elif k == 'partner':  # partner BANK OTHERBANK...
                    self.partner[int(w[1])] += [int(x) for x in w[2:]]
                elif k == 'dispatch':
                    self.dispatch.add(int(w[1], 16))
                elif k == 'noreturn':
                    self.noreturn.add(int(w[1], 16))
                elif k == 'farcall':  # farcall ADDR WINDOW LO HI
                    self.farcall[int(w[1], 16)] = (int(w[2], 16), int(w[3], 16), int(w[4], 16))
                elif k == 'pagevar':  # pagevar RAM WINDOW
                    self.page_vars[int(w[1], 16)] = int(w[2], 16)
                elif k == 'pageset':  # pageset ROUTINE WINDOW [WINDOW]
                    self.page_set[int(w[1], 16)] = [int(x, 16) for x in w[2:]]
                elif k == 'data':     # data BANK START END [fmt]
                    self.data.append((int(w[1]), int(w[2], 16), int(w[3], 16),
                                      w[4] if len(w) > 4 else 'byte'))
                elif k == 'ptrtable':  # ptrtable BANK ADDR COUNT [code]
                    self.tables.append((int(w[1]), int(w[2], 16), int(w[3]),
                                        w[4] if len(w) > 4 else 'data'))
                elif k == 'ram':      # ram ADDR NAME
                    self.ram[int(w[1], 16)] = w[2]
                else:
                    raise ValueError(f'unknown keyword {k}')
            except (IndexError, ValueError) as e:
                sys.exit(f'{path}:{no}: {e}')


class Tracer:
    def __init__(self, prg, cfg):
        self.prg = prg
        self.cfg = cfg
        self.base = dict(cfg.base)
        self.base.update(FIXED)
        self.cls = [bytearray(BANK_SIZE) for _ in range(NBANKS)]
        self.labels = collections.defaultdict(dict)   # bank -> addr -> kind
        self.refs = collections.defaultdict(list)     # (bank, addr) -> [(bank, addr, how)]
        self.operand_target = {}                      # (bank, insn addr) -> (bank, target)
        self.unresolved = collections.Counter()       # (from bank, target) -> count
        self.conflicts = []
        self.inline_tables = {}                       # (bank, addr) -> number of words
        self.queue = collections.deque()
        self.pending = set()
        self.done_entries = set()

    # -- memory helpers -----------------------------------------------------
    def window(self, addr):
        return addr & 0xE000

    def in_bank(self, bank, addr):
        b = self.base.get(bank)
        return b is not None and b <= addr < b + BANK_SIZE

    def byte(self, bank, addr):
        return self.prg[bank * BANK_SIZE + addr - self.base[bank]]

    def resolve(self, addr, bank, state):
        """Which bank holds `addr` when code in `bank` runs with `state`."""
        if addr < 0x8000:
            return None
        if 0x8000 <= addr < 0xA000:
            return 62
        if addr >= 0xE000:
            return 63
        if self.in_bank(bank, addr):
            return bank
        win = self.window(addr)
        if state is not None:
            known = state.get(('page', win))
            if known is not None and self.base.get(known) == win:
                return known
        cands = [p for p in self.cfg.partner.get(bank, []) if self.base.get(p) == win]
        if len(cands) == 1:
            return cands[0]
        return None

    # -- tracing ------------------------------------------------------------
    def add_entry(self, bank, addr, state=None, kind='code', via=None):
        if bank is None or not self.in_bank(bank, addr):
            return
        key = (bank, addr)
        if via is not None:
            self.refs[key].append(via)
        if kind:
            prev = self.labels[bank].get(addr)
            rank = {'sub': 3, 'code': 2, 'branch': 1}
            if prev is None or rank.get(kind, 0) > rank.get(prev, 0):
                self.labels[bank][addr] = kind
        if key in self.done_entries or key in self.pending:
            return
        self.pending.add(key)
        self.queue.append((bank, addr, dict(state or {})))

    def add_data_label(self, bank, addr, via=None):
        if bank is None or not self.in_bank(bank, addr):
            return
        if addr not in self.labels[bank]:
            self.labels[bank][addr] = 'data'
        if via is not None:
            self.refs[(bank, addr)].append(via)

    def run(self):
        while self.queue:
            bank, addr, state = self.queue.popleft()
            self.pending.discard((bank, addr))
            if (bank, addr) in self.done_entries:
                continue
            self.done_entries.add((bank, addr))
            self.trace(bank, addr, state)

    def decode(self, bank, addr):
        if not self.in_bank(bank, addr):
            return None
        op = self.byte(bank, addr)
        if op not in OPCODES:
            return None
        mnem, mode = OPCODES[op]
        size = MODE_SIZE[mode]
        if not self.in_bank(bank, addr + size - 1):
            return None
        val = None
        if size == 2:
            val = self.byte(bank, addr + 1)
        elif size == 3:
            val = self.byte(bank, addr + 1) | self.byte(bank, addr + 2) << 8
        return mnem, mode, size, val

    def trace(self, bank, addr, state):
        cls = self.cls[bank]
        base = self.base[bank]
        while True:
            off = addr - base
            if not 0 <= off < BANK_SIZE:
                self.conflicts.append((bank, addr, 'runs off the end of the bank'))
                return
            if cls[off] == CODE:
                return                    # joined already-traced code
            if cls[off] == CODECONT:
                self.conflicts.append((bank, addr, 'jumps into the middle of an instruction'))
                self.split_overlap(bank, addr)
            d = self.decode(bank, addr)
            if d is None:
                self.conflicts.append((bank, addr, f'invalid opcode ${self.byte(bank, addr):02X}'))
                return
            mnem, mode, size, val = d
            if mnem == 'BRK':
                self.conflicts.append((bank, addr, 'BRK'))
                return
            # Bytes already taken by other code would make this overlap.
            for i in range(1, size):
                if cls[off + i] == CODE:
                    self.conflicts.append((bank, addr, 'instruction overlaps code that follows'))
                    self.overlaps.add((bank, addr))
                    break
            cls[off] = CODE
            for i in range(1, size):
                if cls[off + i] != CODE:
                    cls[off + i] = CODECONT
            nxt = addr + size
            self.step_state(state, mnem, mode, val)
            via = (bank, addr, mnem)

            if mode == 'rel':
                target = (nxt + (val - 256 if val > 127 else val)) & 0xFFFF
                tb = self.resolve(target, bank, state)
                self.operand_target[(bank, addr)] = (tb, target)
                self.add_entry(tb, target, state, 'branch', via)
            elif mnem in ('JSR', 'JMP') and mode == 'abs':
                tb = self.resolve(val, bank, state)
                self.operand_target[(bank, addr)] = (tb, val)
                if tb is None:
                    self.unresolved[(bank, val)] += 1
                if mnem == 'JSR':
                    if val in self.cfg.dispatch and tb == 63:
                        self.add_entry(tb, val, None, 'sub', via)
                        self.inline_table(bank, nxt, state)
                        return
                    if val in self.cfg.farcall and tb == 63:
                        self.far_call(bank, addr, val, state)
                    self.add_entry(tb, val, state, 'sub', via)
                    if val in self.cfg.noreturn:
                        return
                    self.after_call(state, val)
                else:
                    self.add_entry(tb, val, state, 'code', via)
                    return
            elif mnem == 'JMP' and mode == 'ind':
                tb = self.resolve(val, bank, state)
                if tb is not None:
                    self.operand_target[(bank, addr)] = (tb, val)
                    self.add_data_label(tb, val, via)
                return
            elif mode in ('abs', 'abx', 'aby') and val >= 0x8000:
                if mnem in WRITES or mnem in RMW:
                    pass                      # mapper register write
                else:
                    tb = self.resolve(val, bank, state)
                    if tb is not None:
                        self.operand_target[(bank, addr)] = (tb, val)
                        self.add_data_label(tb, val, via)
                    else:
                        self.unresolved[(bank, val)] += 1
            if mnem in ('RTS', 'RTI'):
                return
            addr = nxt

    overlaps = set()

    def split_overlap(self, bank, addr):
        """`addr` is inside an instruction already traced: remember it, the
        writer emits the bytes before `addr` as data."""
        self.overlaps.add((bank, addr))

    # -- simple constant tracking -------------------------------------------
    def step_state(self, st, mnem, mode, val):
        regs = {'LDA': 'A', 'LDX': 'X', 'LDY': 'Y'}
        if mnem in regs:
            st[regs[mnem]] = val if mode == 'imm' else (
                st.get(('mem', val)) if mode in ('zp', 'abs') else None)
        elif mnem in ('STA', 'STX', 'STY') and mode in ('zp', 'abs'):
            r = st.get(mnem[2])
            st[('mem', val)] = r
            if val in self.cfg.page_vars:
                st[('pagevar', self.cfg.page_vars[val])] = r
        elif mnem in ('TAX', 'TAY'):
            st[mnem[2]] = st.get('A')
        elif mnem in ('TXA', 'TYA'):
            st['A'] = st.get(mnem[1])
        elif mnem in ('INX', 'DEX', 'INY', 'DEY'):
            r = mnem[2]
            if st.get(r) is not None:
                st[r] = (st[r] + (1 if mnem[0] == 'I' else -1)) & 0xFF
        elif mnem in ('ADC', 'SBC', 'AND', 'ORA', 'EOR', 'ASL', 'LSR', 'ROL', 'ROR', 'PLA', 'TSX'):
            if mode in ('acc', 'imp', 'imm', 'zp', 'zpx', 'abs', 'abx', 'aby', 'izx', 'izy', 'zpy'):
                if mnem == 'TSX':
                    st['X'] = None
                elif mode == 'acc' or mnem not in ('ASL', 'LSR', 'ROL', 'ROR') or mode == 'acc':
                    st['A'] = None
        elif mode in ('zpx', 'abx', 'aby', 'zpy', 'izy', 'izx') and mnem in WRITES:
            pass

    def after_call(self, st, routine):
        windows = self.cfg.page_set.get(routine)
        if windows:
            for w in windows:
                st[('page', w)] = st.get(('pagevar', w))
        for r in 'AXY':
            st[r] = None

    def far_call(self, bank, addr, routine, st):
        win, lo, hi = self.cfg.farcall[routine]
        tbank = st.get('A')
        lo_v, hi_v = st.get(('mem', lo)), st.get(('mem', hi))
        if tbank is None or lo_v is None or hi_v is None:
            self.unresolved[(bank, f'farcall@{addr:04X}')] += 1
            return
        target = lo_v | hi_v << 8
        if self.base.get(tbank) != win:
            self.conflicts.append((bank, addr, f'far call to bank {tbank} at {target:04X}, '
                                               f'but that bank is not set for ${win:04X}'))
            return
        self.farcalls.append((bank, addr, tbank, target))
        self.add_entry(tbank, target, {('page', win): tbank}, 'sub', (bank, addr, 'far'))

    farcalls = []

    def inline_table(self, bank, addr, state):
        """Words after a JSR to the dispatch routine, up to the first one that
        is not the address of code in this bank or a fixed bank."""
        n = 0
        a = addr
        starts = set()
        while self.in_bank(bank, a + 1):
            off = a - self.base[bank]
            if self.cls[bank][off] in (CODE, CODECONT) or self.cls[bank][off + 1] in (CODE, CODECONT):
                break
            if a in starts or (a != addr and a in self.labels[bank]):
                break
            w = self.byte(bank, a) | self.byte(bank, a + 1) << 8
            tb = self.resolve(w, bank, state)
            if tb is None or not self.looks_like_code(tb, w):
                break
            starts.add(w)
            n += 1
            a += 2
        self.inline_tables[(bank, addr)] = n
        for i in range(n):
            o = addr + 2 * i - self.base[bank]
            self.cls[bank][o] = DATA
            self.cls[bank][o + 1] = DATA
        for i in range(n):
            a = addr + 2 * i
            w = self.byte(bank, a) | self.byte(bank, a + 1) << 8
            tb = self.resolve(w, bank, state)
            self.add_entry(tb, w, state, 'code', (bank, a, 'table'))

    def looks_like_code(self, bank, addr, depth=24):
        """A quick check that a few instructions from `addr` decode."""
        a = addr
        for _ in range(depth):
            if not self.in_bank(bank, a):
                return False
            off = a - self.base[bank]
            if self.cls[bank][off] == CODE:
                return True
            if self.cls[bank][off] in (DATA, CODECONT):
                return False
            d = self.decode(bank, a)
            if d is None or d[0] == 'BRK':
                return False
            mnem, mode, size, val = d
            if mnem in ('RTS', 'RTI', 'JMP'):
                return True
            a += size
        return True


# --------------------------------------------------------------------------
# Writer
# --------------------------------------------------------------------------

class Writer:
    def __init__(self, tracer, cfg, prg):
        self.t = tracer
        self.cfg = cfg
        self.prg = prg
        self.names = {}
        self.make_names()

    def make_names(self):
        prefix = {'sub': 'sub', 'code': 'loc', 'branch': 'loc', 'data': 'dat'}
        for bank, labs in self.t.labels.items():
            for addr, kind in labs.items():
                name = self.cfg.names.get((bank, addr))
                if name is None:
                    name = f'{prefix[kind]}_{bank:02d}_{addr:04X}'
                self.names[(bank, addr)] = name
        for (bank, addr), name in self.cfg.names.items():
            if self.t.in_bank(bank, addr):
                self.names[(bank, addr)] = name
                self.t.labels[bank].setdefault(addr, 'code')

    def label_of(self, bank, addr):
        return self.names.get((bank, addr))

    def addr_expr(self, tb, addr, from_bank):
        if tb is not None:
            n = self.label_of(tb, addr)
            if n:
                return n
        return h4(addr)

    def ram_expr(self, addr, mnem):
        if addr in HW_NAMES:
            return HW_NAMES[addr]
        if addr in MMC3_NAMES and (mnem in WRITES or mnem in RMW):
            return MMC3_NAMES[addr]
        if addr in self.cfg.ram:
            return self.cfg.ram[addr]
        return None

    def operand(self, bank, addr, mnem, mode, size, val):
        if mode == 'imp':
            return ''
        if mode == 'acc':
            return 'A'
        if mode == 'imm':
            return '#' + h2(val)
        if mode == 'rel':
            tb, target = self.t.operand_target.get((bank, addr), (None, None))
            if target is None:
                target = (addr + 2 + (val - 256 if val > 127 else val)) & 0xFFFF
            return self.addr_expr(tb if tb == bank else None, target, bank)
        if size == 2:
            name = self.ram_expr(val, mnem)
            v = name or h2(val)
            return {'zp': v, 'zpx': f'{v},X', 'zpy': f'{v},Y', 'izx': f'({v},X)',
                    'izy': f'({v}),Y'}[mode]
        # absolute forms
        tgt = self.t.operand_target.get((bank, addr))
        if val >= 0x8000 and tgt is not None:
            v = self.addr_expr(tgt[0], val, bank)
        else:
            v = self.ram_expr(val, mnem) or h4(val)
            if val < 0x100 and mode != 'ind' and mnem not in ('JMP', 'JSR'):
                v = 'a:' + v          # absolute addressing of a zero page address
        return {'abs': v, 'abx': f'{v},X', 'aby': f'{v},Y', 'ind': f'({v})'}[mode]

    def write_bank(self, bank, path):
        base = self.t.base[bank]
        data = self.prg[bank * BANK_SIZE:(bank + 1) * BANK_SIZE]
        cls = self.t.cls[bank]
        labels = self.t.labels.get(bank, {})
        out = []
        out.append(f'; Bank {bank} (${bank:02X}), mapped at ${base:04X}-${base + BANK_SIZE - 1:04X}')
        out.append(f'; ROM file offset ${16 + bank * BANK_SIZE:05X}')
        out.append('')
        out.append(f'.segment "PRG{bank:02d}"')
        out.append('')
        inl = {a: n for (b, a), n in self.t.inline_tables.items() if b == bank}
        overlaps = {a for (b, a) in self.t.overlaps if b == bank}

        def label_line(a):
            n = self.label_of(bank, a)
            if n:
                c = self.cfg.comments.get((bank, a))
                if c:
                    out.append(f'; {c}')
                out.append(f'{n}:')

        pending_data = []

        def flush_data():
            # pending_data: contiguous (addr, byte) pairs. Runs of 16 or more
            # equal bytes become .res; the rest .byte rows of up to 16.
            vals = [b for _, b in pending_data]
            i, row = 0, []
            while i < len(vals):
                j = i
                while j < len(vals) and vals[j] == vals[i]:
                    j += 1
                if j - i >= 16:
                    if row:
                        out.append('\t.byte ' + ', '.join(h2(b) for b in row))
                        row = []
                    out.append(f'\t.res {j - i}, {h2(vals[i])}')
                    i = j
                    continue
                row.append(vals[i])
                i += 1
                if len(row) == 16:
                    out.append('\t.byte ' + ', '.join(h2(b) for b in row))
                    row = []
            if row:
                out.append('\t.byte ' + ', '.join(h2(b) for b in row))
            pending_data.clear()

        off = 0
        while off < BANK_SIZE:
            a = base + off
            if a in labels or (bank, a) in self.cfg.names:
                flush_data()
                label_line(a)
            if inl.get(a):
                flush_data()
                for i in range(inl[a]):
                    o = off + 2 * i
                    if i and base + o in labels:
                        label_line(base + o)
                    if base + o + 1 in labels:
                        out.append(f'{self.label_of(bank, base + o + 1)} = * + 1')
                    w = data[o] | data[o + 1] << 8
                    tb = self.t.resolve(w, bank, None)
                    lab = self.label_of(tb, w) if tb is not None else None
                    out.append(f'\t.word {lab or h4(w)}')
                off += 2 * inl[a]
                continue
            if cls[off] == CODE:
                flush_data()
                mnem, mode = OPCODES[data[off]]
                size = MODE_SIZE[mode]
                # labels that point inside this instruction
                inner = [base + off + i for i in range(1, size)
                         if (base + off + i) in labels]
                if inner and any(x in overlaps or cls[x - base] == CODE for x in inner):
                    # overlapping code: emit the first bytes as data
                    stop = min(x for x in inner) - base
                    for i in range(off, stop):
                        pending_data.append((base + i, data[i]))
                    flush_data()
                    off = stop
                    continue
                for x in inner:
                    out.append(f'{self.label_of(bank, x)} = * + {x - a}')
                val = None
                if size == 2:
                    val = data[off + 1]
                elif size == 3:
                    val = data[off + 1] | data[off + 2] << 8
                opnd = self.operand(bank, a, mnem, mode, size, val)
                out.append(f'\t{mnem} {opnd}'.rstrip())
                off += size
                continue
            pending_data.append((a, data[off]))
            off += 1
            # a label inside the data starts a new row
        flush_data()
        out.append('')
        with open(path, 'w') as f:
            f.write('\n'.join(out))


def progress(t, cfg, prg, writer):
    """Measure how complete the disassembly is.

    Mapped: PRG bytes whose role is known - traced code, data in a range the
    configuration gives a format for, or free space (runs of 32 or more $FF
    bytes that nothing refers to).
    Named: labels and RAM addresses with a real name rather than a generated
    one (sub_/loc_/dat_ followed by bank and address)."""
    typed = [bytearray(BANK_SIZE) for _ in range(NBANKS)]
    for b, start, end, fmt in cfg.data:
        base = t.base[b]
        for a in range(start, end + 1):
            if base <= a < base + BANK_SIZE:
                typed[b][a - base] = 1
    for (b, a), n in t.inline_tables.items():
        for i in range(2 * n):
            typed[b][a - t.base[b] + i] = 1
    mapped = 0
    code = 0
    free = 0
    per_bank = []
    for b in range(NBANKS):
        c = t.cls[b]
        data = prg[b * BANK_SIZE:(b + 1) * BANK_SIZE]
        labels = t.labels.get(b, {})
        known = bytearray(BANK_SIZE)
        for i in range(BANK_SIZE):
            if c[i] in (CODE, CODECONT):
                known[i] = 1
                code += 1
            elif typed[b][i]:
                known[i] = 1
        i = 0
        while i < BANK_SIZE:
            j = i
            while j < BANK_SIZE and data[j] == 0xFF and not known[j] and \
                    (j == i or t.base[b] + j not in labels):
                j += 1
            if j - i >= 32 and t.base[b] + i not in labels:
                for k in range(i, j):
                    known[k] = 1
                free += j - i
            i = max(j, i + 1)
        n = sum(known)
        mapped += n
        per_bank.append(n * 100.0 / BANK_SIZE)
    total_labels = sum(len(v) for v in t.labels.values())
    named = sum(1 for (b, a) in writer.names if (b, a) in cfg.names and a in t.labels.get(b, {}))
    named_ram = len(cfg.ram)
    return dict(mapped=mapped, total=NBANKS * BANK_SIZE, code=code, free=free,
                labels=total_labels, named=named, ram_named=named_ram, per_bank=per_bank)


def update_readme(path, p):
    mapped_pct = p['mapped'] * 100.0 / p['total']
    named_pct = p['named'] * 100.0 / p['labels'] if p['labels'] else 0.0
    overall = 0.7 * mapped_pct + 0.3 * named_pct
    rows = []
    for b0 in range(0, NBANKS, 8):
        rows.append('| ' + ' | '.join(f'{b:02d}: {p["per_bank"][b]:.0f}%'
                                      for b in range(b0, b0 + 8)) + ' |')
    section = [
        '<!-- progress:start (written by tools/disasm.py; do not edit by hand) -->',
        f'**Overall: {overall:.1f}%** (70% weight on mapped bytes, 30% on named labels)',
        '',
        '| Measure | Done | Of | % |',
        '|---|---:|---:|---:|',
        f'| PRG bytes mapped (code, typed data, free space) | {p["mapped"]:,} | {p["total"]:,} | {mapped_pct:.1f}% |',
        f'| ...of which traced code | {p["code"]:,} | | |',
        f'| ...of which free space ($FF fill) | {p["free"]:,} | | |',
        f'| Labels with real names | {p["named"]:,} | {p["labels"]:,} | {named_pct:.1f}% |',
        f'| RAM addresses named | {p["ram_named"]:,} | | |',
        '',
        'Mapped bytes by bank:',
        '',
        '| | | | | | | | |',
        '|---|---|---|---|---|---|---|---|',
    ] + rows + ['<!-- progress:end -->']
    text = open(path).read()
    start = text.find('<!-- progress:start')
    end = text.find('<!-- progress:end -->')
    if start < 0 or end < 0:
        sys.exit(f'{path} has no progress markers')
    end += len('<!-- progress:end -->')
    text = text[:start] + '\n'.join(section) + text[end:]
    open(path, 'w').write(text)


def write_cfg(path, base):
    lines = ['# Memory layout of Super Mario Bros. 3 Mix for tools/asm6502.py',
             '# (written by tools/disasm.py; the format is a subset of ld65\'s)', '',
             'MEMORY {', '    HEADER: start = $0000, size = $0010, fill = yes;']
    for b in range(NBANKS):
        lines.append(f'    PRG{b:02d}: start = ${base[b]:04X}, size = $2000, fill = yes, fillval = $FF;')
    lines.append('    CHR:   start = $0000, size = $40000, fill = yes;')
    lines.append('}')
    lines.append('')
    lines.append('SEGMENTS {')
    lines.append('    HEADER: load = HEADER;')
    for b in range(NBANKS):
        lines.append(f'    PRG{b:02d}: load = PRG{b:02d};')
    lines.append('    CHR: load = CHR;')
    lines.append('}')
    open(path, 'w').write('\n'.join(lines) + '\n')


def main():
    ap = argparse.ArgumentParser()
    ap.add_argument('rom')
    ap.add_argument('config')
    ap.add_argument('outdir')
    ap.add_argument('--report')
    ap.add_argument('--readme', help='update the progress section of this README')
    args = ap.parse_args()
    rom = open(args.rom, 'rb').read()
    prg = rom[16:16 + NBANKS * BANK_SIZE]
    cfg = Config(args.config)
    for b in range(NBANKS):
        if b not in cfg.base and b not in FIXED:
            sys.exit(f'bank {b} has no base address in {args.config}')
    t = Tracer(prg, cfg)
    vec = lambda o: prg[63 * BANK_SIZE + o] | prg[63 * BANK_SIZE + o + 1] << 8
    for name, o in (('NMI', 0x1FFA), ('RESET', 0x1FFC), ('IRQ', 0x1FFE)):
        cfg.names.setdefault((63, vec(o)), name)
        t.add_entry(63, vec(o), {}, 'sub')
    for b, a in cfg.entries:
        t.add_entry(b, a, {}, 'sub')
    for b, a, count, kind in cfg.tables:
        pass
    t.run()
    w = Writer(t, cfg, prg)
    os.makedirs(os.path.join(args.outdir, 'prg'), exist_ok=True)
    for b in range(NBANKS):
        w.write_bank(b, os.path.join(args.outdir, 'prg', f'bank{b:02d}.asm'))
    write_cfg(os.path.join(args.outdir, 'layout.cfg'), t.base)
    if args.readme:
        update_readme(args.readme, progress(t, cfg, prg, w))
    if args.report:
        with open(args.report, 'w') as f:
            tot_code = 0
            for b in range(NBANKS):
                c = t.cls[b]
                code = sum(1 for x in c if x in (CODE, CODECONT))
                ff = prg[b * BANK_SIZE:(b + 1) * BANK_SIZE].count(0xFF)
                tot_code += code
                f.write(f'bank {b:2d} @{t.base[b]:04X}: code {code:5d} bytes  labels {len(t.labels.get(b, {})):4d}\n')
            f.write(f'total code bytes {tot_code}\n\nconflicts:\n')
            for c in t.conflicts:
                f.write(f'  bank {c[0]} {c[1]:04X}: {c[2]}\n')
            f.write('\nunresolved cross-window references (from bank, target): count\n')
            for (b, a), n in sorted(t.unresolved.items(), key=lambda kv: (kv[0][0], str(kv[0][1]))):
                f.write(f'  {b:2d} {a if isinstance(a, str) else h4(a)}: {n}\n')
            f.write('\nfar calls:\n')
            for c in t.farcalls:
                f.write(f'  bank {c[0]} {c[1]:04X} -> bank {c[2]} {c[3]:04X}\n')


if __name__ == '__main__':
    main()
