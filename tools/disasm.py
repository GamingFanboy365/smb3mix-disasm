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
import re
import fnmatch
import bisect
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
        self.ram_plain = collections.defaultdict(list)  # bank -> name patterns written as numbers there
        self.ram_in = {}           # (bank, address) -> name used in that bank only (None: a number)
        self.ram_part = {}         # address inside a multi-byte variable -> NAME+n
        self.romconst = {}         # ROM address -> name, for operands whose bank varies
        self.romconst_banks = set()  # the banks laid out alike, which those names stand for
        self.callbank = {}         # (bank, target) -> bank the target is in
        self.tables = []           # (bank, addr, count, kind) pointer tables
        self.jumptables = []       # (bank, addr, count, adjust) tables of code addresses
        self.table_bank = {}       # (bank, table entry addr) -> bank the entry points into
        self.wordtables = []       # (bank, addr, count, target bank) tables of data pointers
        self.offtables = []        # (bank, addr, count, base) words of offsets from base
        self.ppustrings = []       # (bank, addr, count) tables of PPU update string pointers
        self.splittables = []      # (bank, lo addr, hi addr, count, target bank) split data pointer tables
        self.ptrs = []             # (bank, addr, target bank) single data pointers
        self.immptrs = []          # (bank, lo insn, hi insn, target bank) pointers loaded as immediates
        self.chr_incbin = True
        self.xref = collections.defaultdict(set)   # (bank, insn) -> banks (code/data log)
        self.cdl_entries = []
        self.cdl_windows = {}
        self.cdl_code = []
        self.load(path)

    def load_cdl(self, path):
        for raw in open(path):
            w = raw.split('#', 1)[0].split()
            if not w:
                continue
            if w[0] == 'entry':
                self.cdl_entries.append((int(w[1]), int(w[2], 16)))
            elif w[0] == 'xref':
                self.xref[(int(w[1]), int(w[2], 16))].add(int(w[3]))
            elif w[0] == 'window':
                self.cdl_windows[int(w[1])] = [int(x, 16) for x in w[2:]]
            elif w[0] == 'code':
                self.cdl_code.append((int(w[1]), int(w[2], 16), int(w[3], 16)))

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
                elif k == 'jumptable':  # jumptable BANK ADDR COUNT: words of code addresses
                    self.jumptables.append((int(w[1]), int(w[2], 16), int(w[3]), 0))
                elif k == 'rtstable':  # rtstable BANK ADDR COUNT: words of code addresses - 1
                    self.jumptables.append((int(w[1]), int(w[2], 16), int(w[3]), 1))
                elif k == 'wordtable':  # wordtable BANK ADDR COUNT TARGETBANK: data pointers
                    self.wordtables.append((int(w[1]), int(w[2], 16), int(w[3]), int(w[4])))
                elif k == 'offtable':  # offtable BANK ADDR COUNT BASE: words of offsets from BASE (same bank)
                    self.offtables.append((int(w[1]), int(w[2], 16), int(w[3]), int(w[4], 16)))
                elif k == 'ppustrings':  # ppustrings BANK ADDR COUNT: its entries are PPU update strings
                    self.ppustrings.append((int(w[1]), int(w[2], 16), int(w[3])))
                elif k == 'splittable':  # splittable BANK LO HI COUNT TARGETBANK: low bytes at LO, high at HI
                    self.splittables.append((int(w[1]), int(w[2], 16), int(w[3], 16), int(w[4]), int(w[5])))
                elif k == 'ptr':  # ptr BANK ADDR TARGETBANK: a word at ADDR pointing into TARGETBANK
                    self.ptrs.append((int(w[1]), int(w[2], 16), int(w[3])))
                elif k == 'immptr':  # immptr BANK LOINSN HIINSN TARGETBANK: LDA #lo / LDA (or ADC) #hi make a pointer
                    self.immptrs.append((int(w[1]), int(w[2], 16), int(w[3], 16), int(w[4])))
                elif k == 'tablebank':  # tablebank BANK ENTRYADDR TARGETBANK
                    self.table_bank[(int(w[1]), int(w[2], 16))] = int(w[3])
                elif k == 'ptrtable':  # ptrtable BANK ADDR COUNT [code]
                    self.tables.append((int(w[1]), int(w[2], 16), int(w[3]),
                                        w[4] if len(w) > 4 else 'data'))
                elif k == 'callbank':  # callbank BANK TARGET TBANK: BANK's references to TARGET are in TBANK
                    self.callbank[(int(w[1]), int(w[2], 16))] = int(w[3])
                elif k == 'romconstbanks':  # romconstbanks BANK...: banks the romconst names apply to
                    self.romconst_banks |= {int(x) for x in w[1:]}
                elif k == 'romconst':  # romconst ADDR NAME: a ROM address used in several banks
                    self.romconst[int(w[1], 16)] = w[2]
                elif k == 'ramplain':  # ramplain BANK PATTERN...: RAM names (fnmatch) not used in that bank
                    self.ram_plain[int(w[1])] += w[2:]
                elif k == 'ramin':    # ramin BANK ADDR NAME|-: a RAM name for one bank only
                    self.ram_in[(int(w[1]), int(w[2], 16))] = None if w[3] == '-' else w[3]
                elif k == 'ram':      # ram ADDR NAME [SIZE]
                    a = int(w[1], 16)
                    self.ram[a] = w[2]
                    for i in range(1, int(w[3]) if len(w) > 3 else 1):
                        self.ram_part[a + i] = f'{w[2]}+{i}'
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
        self.code_tables = {}                         # (bank, addr) -> number of entries
        self.items = collections.defaultdict(dict)    # bank -> addr -> table item
        self.item_table = {}                          # (bank, addr) -> table key
        self.trimmed = []
        self.corrected = []
        self.indexed_reads = set()                    # (bank, addr) read as table,X/Y
        self.imm_symbol = {}                          # (bank, insn) -> ('<'|'>', bank, addr)
        self.imm_pairs = set()     # zero page pointers stored from immediates (see forward_pointer_uses)
        self.jsr_ptrs = []                            # pointer bytes set before a JSR
        self.discovered = []                          # entries found by discover()
        self.ptr_tables = set()                       # (bank, lo, hi, user bank) data pointer tables
        self.cur_insn = None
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

    def routine_pointers(self, bank, addr, limit=40):
        """Zero page pointers a routine reads through ((zp),Y, (zp,X), JMP
        (zp)) in its first instructions, before storing to them."""
        out, stored = set(), set()
        a = addr
        for _ in range(limit):
            d = self.decode(bank, a)
            if d is None:
                break
            mnem, mode, size, val = d
            if mode in ('izy', 'izx') and val not in stored:
                out.add(val)
            if mnem in WRITES and mode == 'zp':
                stored.add(val)
            if mnem in ('RTS', 'RTI', 'JMP', 'BRK'):
                if mnem == 'JMP' and mode == 'ind' and val < 0xFF and val not in stored:
                    out.add(val)
                break
            a += size
        return out

    def resolve_jsr_pointers(self):
        for bank, tb, routine, snap, st in self.jsr_ptrs:
            for zp in self.routine_pointers(tb, routine):
                self.note_pointer_table(bank, zp, snap)
                lo, hi = snap.get(('mem', zp)), snap.get(('mem', zp + 1))
                lo_src, hi_src = snap.get(('memsrc', zp)), snap.get(('memsrc', zp + 1))
                if None in (lo, hi, lo_src, hi_src):
                    continue
                target = lo | hi << 8
                rb = self.resolve(target, bank, st)
                if rb is None or (rb != bank and rb not in FIXED):
                    continue
                self.add_data_label(rb, target, (bank, routine, 'ptr'))
                self.imm_symbol.setdefault(lo_src, ('<', rb, target))
                self.imm_symbol.setdefault(hi_src, ('>', rb, target))

    def note_pointer_table(self, bank, zp, st):
        lo_t, hi_t = st.get(('memtab', zp)), st.get(('memtab', zp + 1))
        if lo_t and hi_t and lo_t[0] == hi_t[0] == bank:
            tb = self.resolve(lo_t[1], bank, st)
            if tb is not None and tb == self.resolve(hi_t[1], bank, st):
                self.ptr_tables.add((tb, lo_t[1], hi_t[1], bank))

    def type_pointer_tables(self):
        """Tables of data pointers found by note_pointer_table: entries are
        taken while they point into the table's bank or a fixed bank,
        stopping at the next label or at code."""
        for tb, lo, hi, user in sorted(self.ptr_tables):
            step = 2 if hi == lo + 1 else 1
            base = self.base[tb]
            items = self.items[tb]
            i = 0
            while i < 256:
                la, ha = lo + i * step, hi + i * step
                if not (self.in_bank(tb, la) and self.in_bank(tb, ha)):
                    break
                if i > 0 and (la in self.labels[tb] or ha in self.labels[tb]):
                    break
                if step == 1 and lo < hi and la >= hi:
                    break
                if any(self.cls[tb][x - base] != UNK for x in (la, ha)) or la in items or ha in items:
                    break
                target = self.byte(tb, la) | self.byte(tb, ha) << 8
                rb = self.resolve(target, user, {})
                if rb is None or (rb != tb and rb not in FIXED) or rb == tb and target in (la, ha):
                    break
                self.add_data_label(rb, target)
                if step == 2:
                    items[la] = ('word', rb, target, 0)
                else:
                    items[la] = ('lo', rb, target, 0)
                    items[ha] = ('hi', rb, target, 0)
                for x in ((la, la + 1) if step == 2 else (la, ha)):
                    self.cls[tb][x - base] = DATA
                i += 1

    def forward_pointer_uses(self, limit=48):
        """A pointer stored from immediates and read through further on,
        after paths join (where the tracer no longer knows its value): follow
        the traced code from the store, without entering subroutines, until
        the pointer is read through (then it's a pointer) or changed."""
        for bank, start, zp, ls, hs, target, pages in sorted(self.imm_pairs):
            if ls in self.imm_symbol or hs in self.imm_symbol:
                continue
            seen, todo, hit = set(), [(start, 0)], None
            while todo and hit is None:
                a, n = todo.pop()
                if a in seen or n > limit or not self.in_bank(bank, a) or \
                        self.cls[bank][a - self.base[bank]] != CODE:
                    continue
                seen.add(a)
                d = self.decode(bank, a)
                if d is None:
                    continue
                mnem, mode, size, val = d
                if mode in ('izy', 'izx') and val == zp or mode == 'ind' and val == zp:
                    hit = (bank, a, mnem)
                    break
                if mnem in WRITES | {'INC', 'DEC', 'ASL', 'LSR', 'ROL', 'ROR'} and \
                        mode in ('zp', 'zpx') and val in (zp, zp + 1) or \
                        mnem in ('JSR', 'RTS', 'RTI', 'BRK') or mode == 'ind':
                    continue
                nxt = a + size
                if mode == 'rel':
                    todo.append(((nxt + (val - 256 if val > 127 else val)) & 0xFFFF, n + 1))
                    if mnem != 'BRA':
                        todo.append((nxt, n + 1))
                elif mnem == 'JMP':
                    todo.append((val, n + 1))
                else:
                    todo.append((nxt, n + 1))
            if hit is None:
                continue
            tb = self.resolve(target, bank, dict(pages))
            if tb is None or (tb != bank and tb not in FIXED):
                continue
            self.add_data_label(tb, target, hit)
            self.imm_symbol[ls] = ('<', tb, target)
            self.imm_symbol[hs] = ('>', tb, target)

    def pointer_use(self, bank, zp, st, via):
        """An instruction reads through the pointer at zp: if both its bytes
        were stored from immediates, those make an address - written as
        #<label / #>label when it lies in this bank or a fixed bank."""
        self.note_pointer_table(bank, zp, st)
        lo, hi = st.get(('mem', zp)), st.get(('mem', zp + 1))
        lo_src, hi_src = st.get(('memsrc', zp)), st.get(('memsrc', zp + 1))
        if lo is None or hi is None or lo_src is None or hi_src is None:
            return
        target = lo | hi << 8
        tb = self.resolve(target, bank, st)
        if tb is None or (tb != bank and tb not in FIXED):
            return
        self.add_data_label(tb, target, via)
        self.imm_symbol[lo_src] = ('<', tb, target)
        self.imm_symbol[hi_src] = ('>', tb, target)

    def other_code_bank(self, wrong, addr):
        """The context said `wrong`, but `addr` isn't code there: the one
        other bank for that window with a subroutine known at `addr`."""
        win = self.window(addr)
        cands = [b for b, base in self.base.items()
                 if base == win and b != wrong and self.labels.get(b, {}).get(addr) == 'sub']
        if len(cands) == 1:
            self.corrected.append((wrong, addr, cands[0]))
            return cands[0]
        return None

    def resolve_at(self, insn, addr, bank, state, call=True):
        """resolve() for an operand of the instruction at `insn`, using the
        code/data log's record of which bank it reached, if there is one.
        `callbank` rules apply to data reads (call=False) too, except at
        addresses named by romconst, whose bank varies."""
        cb = self.cfg.callbank.get((bank, addr))
        if not call and (addr in self.cfg.romconst or addr - 1 in self.cfg.romconst):
            cb = None
        if cb is not None and self.in_bank(cb, addr):
            return cb
        seen = self.cfg.xref.get((bank, insn))
        if seen and len(seen) == 1:
            tb = next(iter(seen))
            if self.in_bank(tb, addr):
                return tb
        return self.resolve(addr, bank, state)

    def resolve(self, addr, bank, state, mapped=None):
        """Which bank holds `addr` when code in `bank` runs with `state`.
        `mapped` is a bank just mapped by a far call, which takes precedence
        over the calling bank."""
        if addr < 0x8000:
            return None
        if 0x8000 <= addr < 0xA000:
            return 62
        if addr >= 0xE000:
            return 63
        if mapped is not None and self.in_bank(mapped, addr):
            return mapped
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
        # Only bank mapping carries into a jump target: other paths may reach
        # it with different registers and flags.
        st = {k: v for k, v in (state or {}).items() if not isinstance(k, str)}
        self.queue.append((bank, addr, st))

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

    def discover(self, max_rounds=20):
        """Find code the trace didn't reach: a JSR or JMP in untraced bytes
        whose target is a subroutine already found (in the same bank or a
        fixed bank) is very likely real code. Trace from each one whose code
        checks out, and repeat until nothing new turns up."""
        for _ in range(max_rounds):
            subs = {(b, a) for b, labs in self.labels.items() for a, k in labs.items()
                    if k == 'sub'}
            found = []
            for bank in range(NBANKS):
                if bank not in self.base:
                    continue
                base = self.base[bank]
                cls = self.cls[bank]
                data = self.prg[bank * BANK_SIZE:(bank + 1) * BANK_SIZE]
                for off in range(BANK_SIZE - 2):
                    if data[off] not in (0x20, 0x4C) or cls[off] != UNK:
                        continue
                    if cls[off + 1] != UNK or cls[off + 2] != UNK:
                        continue
                    target = data[off + 1] | data[off + 2] << 8
                    tb = self.resolve(target, bank, None)
                    if tb is None or (tb, target) not in subs:
                        continue
                    if self.validate(bank, base + off):
                        found.append((bank, base + off))
            # Subroutines in the fixed banks that several untraced JSRs call
            # (and whose code checks out) are taken as real.
            calls = collections.Counter()
            for bank in range(NBANKS):
                if bank not in self.base:
                    continue
                cls = self.cls[bank]
                data = self.prg[bank * BANK_SIZE:(bank + 1) * BANK_SIZE]
                for off in range(BANK_SIZE - 2):
                    if data[off] == 0x20 and cls[off] == UNK and cls[off + 1] == UNK \
                            and cls[off + 2] == UNK:
                        target = data[off + 1] | data[off + 2] << 8
                        if target >= 0xE000 or 0x8000 <= target < 0xA000:
                            calls[target] += 1
            new_subs = []
            for target, n in calls.items():
                tb = 62 if target < 0xA000 else 63
                if n >= 3 and (tb, target) not in subs and \
                        self.cls[tb][target - self.base[tb]] == UNK and self.validate(tb, target):
                    new_subs.append((tb, target))
            if not found and not new_subs:
                return
            for bank, addr in found:
                self.add_entry(bank, addr, {}, None)
                self.discovered.append((bank, addr, None))
            for bank, addr in new_subs:
                self.add_entry(bank, addr, {}, 'sub')
                self.discovered.append((bank, addr, 'sub'))
            self.run()

    def validate(self, bank, addr, limit=4000):
        """Follow code from `addr` within its bank without recording it; true
        if it decodes everywhere and never runs into data, a BRK, or the
        middle of traced instructions."""
        seen = set()
        todo = [addr]
        steps = 0
        base = self.base[bank]
        cls = self.cls[bank]
        while todo:
            a = todo.pop()
            while True:
                if a in seen:
                    break
                if not self.in_bank(bank, a):
                    if 0x8000 <= a and (a < 0xA000 or a >= 0xE000):
                        break             # into a fixed bank: fine
                    return False
                off = a - base
                if cls[off] == CODE:
                    break
                if cls[off] in (CODECONT, DATA):
                    return False
                d = self.decode(bank, a)
                if d is None or d[0] == 'BRK':
                    return False
                mnem, mode, size, val = d
                for i in range(1, size):
                    if cls[off + i] in (CODE, DATA):
                        return False
                seen.add(a)
                steps += 1
                if steps > limit:
                    return True
                nxt = a + size
                if mode == 'rel':
                    todo.append((nxt + (val - 256 if val > 127 else val)) & 0xFFFF)
                if mnem in ('RTS', 'RTI') or (mnem == 'JMP'):
                    if mnem == 'JMP' and mode == 'abs' and self.in_bank(bank, val):
                        todo.append(val)
                    break
                if mnem == 'JSR' and val in self.cfg.dispatch:
                    break
                a = nxt
        return True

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
        if bank not in FIXED:
            # This bank is mapped while its code runs; anything it calls in
            # the other window inherits that.
            state[('page', base)] = bank
        recent = []                       # instructions of this straight run
        while True:
            off = addr - base
            if not 0 <= off < BANK_SIZE:
                self.conflicts.append((bank, addr, 'runs off the end of the bank'))
                return
            if cls[off] == CODE:
                return                    # joined already-traced code
            if cls[off] == DATA:
                if not self.trim_table(bank, addr):
                    self.conflicts.append((bank, addr, 'runs into a table'))
                    return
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
            self.cur_insn = (bank, addr)
            self.step_state(state, mnem, mode, val)
            via = (bank, addr, mnem)
            recent.append((addr, mnem, mode, val))
            if mode in ('izy', 'izx') or (mode == 'ind' and val < 0xFF):
                self.pointer_use(bank, val, state, via)
            if mnem in ('STA', 'STX', 'STY') and mode == 'zp':
                for z in (val - 1, val):
                    lo, hi = state.get(('mem', z)), state.get(('mem', z + 1))
                    ls, hs = state.get(('memsrc', z)), state.get(('memsrc', z + 1))
                    if None not in (lo, hi, ls, hs) and (lo | hi << 8) >= 0x8000:
                        self.imm_pairs.add((bank, nxt, z, ls, hs, lo | hi << 8,
                                            tuple(sorted((k, v) for k, v in state.items()
                                                         if isinstance(k, tuple) and k[0] in ('page', 'pagevar')))))

            if mode == 'rel':
                target = (nxt + (val - 256 if val > 127 else val)) & 0xFFFF
                tb = self.resolve_at(addr, target, bank, state)
                self.operand_target[(bank, addr)] = (tb, target)
                known = self.branch_known(state, mnem)
                flag, taken_if = self.BRANCH_FLAGS[mnem]
                taken_state = dict(state)
                taken_state[flag] = taken_if
                self.add_entry(tb, target, taken_state, 'branch', via)
                if known is True:
                    return                # always taken: nothing falls through
                state[flag] = not taken_if    # falling through: the flag is known
                if known is None:
                    # The code after the branch may also be reached from
                    # elsewhere: register values end with this basic block.
                    for r in 'AXY':
                        state[r] = None
            elif mnem in ('JSR', 'JMP') and mode == 'abs':
                tb = self.resolve_at(addr, val, bank, state)
                win = val & 0xE000
                if tb is not None and win in (0xA000, 0xC000) and tb != bank and \
                        state.get(('page', win)) == tb and state.get(('pagesrc', win)):
                    self.imm_symbol.setdefault(state[('pagesrc', win)], ('bank', tb, val))
                if tb is not None and tb != bank and tb not in FIXED and \
                        (bank, val) not in self.cfg.callbank and \
                        not self.looks_like_code(tb, val):
                    tb = self.other_code_bank(tb, val)
                if tb is None and 0xA000 <= val < 0xE000:
                    # unknown bank: the one bank for that window with a
                    # subroutine already known at the target
                    tb = self.other_code_bank(None, val)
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
                    snap = {k: v for k, v in state.items()
                            if isinstance(k, tuple) and k[0] in ('mem', 'memsrc', 'memtab') and
                            isinstance(k[1], int) and k[1] < 0x100}
                    if snap and tb is not None:
                        self.jsr_ptrs.append((bank, tb, val, snap, dict(state)))
                    self.add_entry(tb, val, state, 'sub', via)
                    if val in self.cfg.noreturn:
                        return
                    self.after_call(state, val)
                else:
                    if val in self.cfg.farcall and tb == 63:
                        self.far_call(bank, addr, val, state)   # a tail call
                    self.add_entry(tb, val, state, 'code', via)
                    return
            elif mnem == 'JMP' and mode == 'ind':
                tb = self.resolve_at(addr, val, bank, state)
                if tb is not None:
                    self.operand_target[(bank, addr)] = (tb, val)
                    self.add_data_label(tb, val, via)
                elif val < 0x100:
                    self.jump_through_zp(bank, recent, val, state)
                return
            elif mode in ('abs', 'abx', 'aby') and val >= 0x8000:
                if mnem in WRITES or mnem in RMW:
                    pass                      # mapper register write
                else:
                    tb = self.resolve_at(addr, val, bank, state, call=False)
                    if tb is not None:
                        self.operand_target[(bank, addr)] = (tb, val)
                        self.add_data_label(tb, val, via)
                        if mode in ('abx', 'aby'):
                            self.indexed_reads.add((tb, val))
                    else:
                        self.unresolved[(bank, val)] += 1
            if mnem == 'RTS':
                self.rts_dispatch(bank, recent, state)
            if mnem in ('RTS', 'RTI'):
                return
            addr = nxt

    overlaps = set()

    def split_overlap(self, bank, addr):
        """`addr` is inside an instruction already traced: remember it, the
        writer emits the bytes before `addr` as data."""
        self.overlaps.add((bank, addr))

    # -- simple constant tracking -------------------------------------------
    NO_FLAGS = {'STA', 'STX', 'STY', 'JMP', 'PHA', 'PHP', 'TXS', 'NOP', 'BPL', 'BMI', 'BVC',
                'BVS', 'BCC', 'BCS', 'BNE', 'BEQ'}

    def step_state(self, st, mnem, mode, val):
        # Flags whose value is known, for branches that always go one way.
        if mnem in ('CLC', 'SEC'):
            st['flag_C'] = mnem == 'SEC'
        elif mnem == 'CLV':
            st['flag_V'] = False
        elif mnem in ('CLI', 'SEI', 'CLD', 'SED'):
            pass
        elif mnem not in self.NO_FLAGS:
            for f in ('flag_Z', 'flag_N', 'flag_C', 'flag_V'):
                st.pop(f, None)
        known_a = st.get('A')
        self._step_regs(st, mnem, mode, val)
        if mnem in ('EOR', 'AND', 'ORA') and mode == 'imm' and known_a is not None:
            st['A'] = {'EOR': known_a ^ val, 'AND': known_a & val, 'ORA': known_a | val}[mnem]
        # (not INX/DEX/INY/DEY: those count loops)
        result = {'LDA': 'A', 'LDX': 'X', 'LDY': 'Y', 'TAX': 'X', 'TAY': 'Y', 'TXA': 'A',
                  'TYA': 'A', 'EOR': 'A', 'AND': 'A', 'ORA': 'A'}.get(mnem)
        if result and st.get(result) is not None and mnem not in self.NO_FLAGS:
            st['flag_Z'] = st[result] == 0
            st['flag_N'] = st[result] >= 0x80

    BRANCH_FLAGS = {'BNE': ('flag_Z', False), 'BEQ': ('flag_Z', True),
                    'BPL': ('flag_N', False), 'BMI': ('flag_N', True),
                    'BCC': ('flag_C', False), 'BCS': ('flag_C', True),
                    'BVC': ('flag_V', False), 'BVS': ('flag_V', True)}

    def branch_known(self, st, mnem):
        """True if the branch is always taken, False if never, None if unknown."""
        flag, taken_if = self.BRANCH_FLAGS[mnem]
        v = st.get(flag)
        return None if v is None else (v == taken_if)

    def _step_regs(self, st, mnem, mode, val):
        regs = {'LDA': 'A', 'LDX': 'X', 'LDY': 'Y'}
        if mnem in regs:
            # Only immediates count: memory can change behind the code's back
            # (an interrupt handler, or a wait loop polling a variable).
            st[regs[mnem]] = val if mode == 'imm' else None
            st['src_' + regs[mnem]] = self.cur_insn if mode == 'imm' else None
            st['tab_' + regs[mnem]] = (self.cur_insn[0], val) if mode in ('abx', 'aby') and \
                val >= 0x8000 else None
        elif mnem in ('STA', 'STX', 'STY') and mode == 'abs' and val in (0x8000, 0x8001):
            # Direct MMC3 bank switching (PRG mode 1: register 6 is $C000,
            # register 7 is $A000).
            r = st.get(mnem[2])
            if val == 0x8000:
                st['mmc3_sel'] = None if r is None else r & 7
            elif st.get('mmc3_sel') in (6, 7):
                win = 0xC000 if st['mmc3_sel'] == 6 else 0xA000
                st[('page', win)] = r
        elif mnem in ('STA', 'STX', 'STY') and mode in ('zp', 'abs'):
            r = st.get(mnem[2])
            st[('mem', val)] = r
            st[('memsrc', val)] = st.get('src_' + mnem[2])
            st[('memtab', val)] = st.get('tab_' + mnem[2])
            if val in self.cfg.page_vars:
                st[('pagevar', self.cfg.page_vars[val])] = r
                st[('pagevarsrc', self.cfg.page_vars[val])] = st.get('src_' + mnem[2])
        elif mnem in ('TAX', 'TAY'):
            st[mnem[2]] = st.get('A')
        elif mnem in ('TXA', 'TYA'):
            st['A'] = st.get(mnem[1])
        elif mnem in ('INX', 'DEX', 'INY', 'DEY'):
            st[mnem[2]] = None            # loop counters: don't follow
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
                st[('pagesrc', w)] = st.get(('pagevarsrc', w))
        for r in 'AXY':
            st[r] = None
        for k in [k for k in st if isinstance(k, tuple) and k[0] == 'mem'
                  and k[1] not in self.cfg.page_vars]:
            del st[k]

    def far_call(self, bank, addr, routine, st):
        win, lo, hi = self.cfg.farcall[routine]
        tbank = st.get('A')
        lo_v, hi_v = st.get(('mem', lo)), st.get(('mem', hi))
        if tbank is None or lo_v is None or hi_v is None:
            self.unresolved[(bank, f'farcall@{addr:04X}')] += 1
            return
        target = lo_v | hi_v << 8
        # The routine maps `tbank` at `win`, then jumps to the target, which
        # can be in that bank, in the fixed banks, or in the other window.
        st2 = dict(st)
        st2[('page', win)] = tbank
        st2[('pagevar', win)] = tbank
        tb = self.cfg.callbank.get((bank, target))
        if tb is None or not self.in_bank(tb, target):
            tb = self.resolve(target, bank, st2, mapped=tbank)
        if self.base.get(tbank) != win:
            self.conflicts.append((bank, addr, f'far call maps bank {tbank} at ${win:04X}, '
                                               f'which the configuration puts elsewhere'))
        self.farcalls.append((bank, addr, tbank, target, tb))
        if tb is not None:
            for ram, part in ((lo, '<'), (hi, '>')):
                src = st.get(('memsrc', ram))
                if src is not None:
                    self.imm_symbol[src] = (part, tb, target)
            if tb == tbank and st.get('src_A') is not None:
                self.imm_symbol[st['src_A']] = ('bank', tb, target)
        if tb is None:
            self.unresolved[(bank, f'farcall {target:04X}')] += 1
            return
        self.add_entry(tb, target, st2, 'sub', (bank, addr, 'far'))

    farcalls = []

    def table_source(self, recent, before, reg_store=None):
        """The ROM table an `LDA table,X/Y` in `recent` (before index `before`)
        reads, or None."""
        for i in range(before - 1, max(-1, before - 6), -1):
            a, mnem, mode, val = recent[i]
            if mnem == 'LDA' and mode in ('abx', 'aby') and val >= 0x8000:
                return val
            if mnem in ('LDA', 'PLA', 'TXA', 'TYA', 'JSR') or mnem in BRANCHES:
                return None
        return None

    def rts_dispatch(self, bank, recent, state):
        """LDA hi,X / PHA / LDA lo,X / PHA / RTS: jump to (hi:lo)+1."""
        pushes = [i for i in range(max(0, len(recent) - 12), len(recent))
                  if recent[i][1] == 'PHA']
        if len(pushes) < 2:
            return
        hi = self.table_source(recent, pushes[-2])
        lo = self.table_source(recent, pushes[-1])
        if hi is None or lo is None:
            return
        self.code_table(bank, lo, hi, 1, state)

    def jump_through_zp(self, bank, recent, zp, state):
        """LDA lo,X / STA zp / LDA hi,X / STA zp+1 / JMP (zp)."""
        lo = hi = None
        for i in range(len(recent) - 1, max(-1, len(recent) - 14), -1):
            a, mnem, mode, val = recent[i]
            if mnem == 'STA' and mode == 'zp' and val in (zp, zp + 1):
                src = self.table_source(recent, i)
                if val == zp and lo is None:
                    lo = src if src is not None else -1
                elif val == zp + 1 and hi is None:
                    hi = src if src is not None else -1
        if lo is None or hi is None or lo < 0 or hi < 0:
            return
        self.code_table(bank, lo, hi, 0, state)

    def code_table(self, bank, lo, hi, adjust, state, count=None):
        """A table of code addresses: low bytes at `lo`, high bytes at `hi`
        (a table of words when hi = lo + 1). Each entry is the address minus
        `adjust` (1 for tables used with RTS). Without `count`, entries are
        read while they look like code and don't run into other labels."""
        tb = self.resolve(lo, bank, state)
        if tb is None or tb != self.resolve(hi, bank, state):
            self.unresolved[(bank, f'table {lo:04X}/{hi:04X}')] += 1
            return
        step = 2 if hi == lo + 1 else 1
        key = (tb, lo)
        if key in self.code_tables:
            return
        self.code_tables[key] = None
        base = self.base[tb]
        cls = self.cls[tb]
        items = self.items[tb]
        entries = []
        i = 0
        while count is None or i < count:
            la, ha = lo + i * step, hi + i * step
            if not (self.in_bank(tb, la) and self.in_bank(tb, ha)):
                break
            if count is None:
                if i > 0 and (la in self.labels[tb] or ha in self.labels[tb]):
                    break
                if step == 1 and lo < hi and la >= hi:
                    break
                if any(cls[x - base] != UNK for x in (la, ha)) or la in items or ha in items:
                    break
            raw = self.byte(tb, la) | self.byte(tb, ha) << 8
            if raw == 0 and adjust == 0 and step == 2:
                entries.append((la, ha, None, 0))      # an unused slot
                i += 1
                continue
            target = (raw + adjust) & 0xFFFF
            ttb = self.cfg.table_bank.get((tb, la))
            if ttb is None or not self.in_bank(ttb, target):
                ttb = self.resolve(target, bank, state)
            if count is None and (ttb is None or not self.looks_like_code(ttb, target)):
                break
            entries.append((la, ha, ttb, target))
            i += 1
            if i >= 256:
                break
        self.add_data_label(tb, lo)
        if step == 1:
            self.add_data_label(tb, hi)
        for la, ha, ttb, target in entries:
            if step == 2:
                items[la] = ('word', ttb, target, adjust)
            else:
                items[la] = ('lo', ttb, target, adjust)
                items[ha] = ('hi', ttb, target, adjust)
            self.item_table[(tb, la)] = key
            self.item_table[(tb, ha)] = key
            for x in ((la, la + 1) if step == 2 else (la, ha)):
                cls[x - base] = DATA
        self.code_tables[key] = len(entries)
        while entries and entries[-1][2] is None:     # nulls only count between entries
            la, ha = entries[-1][0], entries[-1][1]
            entries.pop()
            for x in (la, ha):
                if items.get(x, ('', None))[1] is None and x in items:
                    del items[x]
                    cls[x - base] = UNK
        for la, ha, ttb, target in entries:
            if ttb is not None:
                self.add_entry(ttb, target, state, 'code', (tb, la, 'table'))

    def trim_table(self, bank, addr):
        """Code runs into a code table found by reading entries until they
        stopped looking like code: the table really ends before `addr`. Drop
        that entry and the ones after it. False if `addr` isn't in such a table."""
        key = self.item_table.get((bank, addr))
        if key is None or key[0] != bank:
            return False
        lo = key[1]
        entries = sorted(a for (b, a), k in self.item_table.items() if k == key)
        items = self.items[bank]
        if items.get(lo, ('word',))[0] == 'word':
            cut = [a for a in entries if a >= addr - 1 and a >= lo]
            cut = [a for a in cut if (a - lo) % 2 == 0 and a + 1 >= addr]
            drop = set()
            for a in cut:
                drop |= {a, a + 1}
        else:
            # split table: entry i has its low byte at lo+i and high at hi+i
            his = [a for a in entries if items[a][0] == 'hi']
            los = [a for a in entries if items[a][0] == 'lo']
            if not his or not los:
                return False
            hi = min(his)
            i = min(addr - lo if addr < hi else addr - hi, len(los))
            drop = {lo + k for k in range(i, len(los))} | {hi + k for k in range(i, len(his))}
        for a in drop:
            if a in items:
                del items[a]
            self.item_table.pop((bank, a), None)
            o = a - self.base[bank]
            if self.cls[bank][o] == DATA:
                self.cls[bank][o] = UNK
        self.trimmed.append((bank, lo, addr))
        return (bank, addr) not in self.item_table

    def inline_table(self, bank, addr, state):
        """Words after a JSR to the dispatch routine."""
        self.code_table(bank, addr, addr + 1, 0, state)

    def looks_like_code(self, bank, addr, depth=24):
        """A quick check that a few instructions from `addr` decode."""
        a = addr
        prev = None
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
            if mnem == 'JSR' and (val in self.cfg.dispatch or val in self.cfg.noreturn):
                return True               # a table follows, or nothing returns here
            # a branch right after loading a constant that decides it is
            # always taken (LDX #0 / BEQ): it ends the run like a JMP
            if mode == 'rel' and prev and prev[1] == 'imm' and prev[0][:2] == 'LD' and \
                    (mnem == 'BEQ' and prev[2] == 0 or mnem == 'BNE' and prev[2] != 0 or
                     mnem == 'BPL' and prev[2] < 0x80 or mnem == 'BMI' and prev[2] >= 0x80):
                return True
            prev = (mnem, mode, val)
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
        # A data label just after a named table (the high bytes of a table of
        # words, read as Table+1,Y) is written as that name plus an offset.
        self.aliases = set()
        for bank, labs in self.t.labels.items():
            for addr, kind in labs.items():
                if kind != 'data' or (bank, addr) in self.cfg.names:
                    continue
                for k in (1, 2, 3):
                    nm = self.cfg.names.get((bank, addr - k))
                    if nm and not nm.startswith(('sub_', 'loc_', 'dat_')):
                        self.names[(bank, addr)] = f'{nm}+{k}'
                        self.aliases.add((bank, addr))
                        break

    def label_of(self, bank, addr):
        return self.names.get((bank, addr))

    def addr_expr(self, tb, addr, from_bank):
        if tb is not None:
            n = self.label_of(tb, addr)
            if n:
                return n
        elif addr >= 0x8000 and addr in self.cfg.romconst:
            return self.cfg.romconst[addr]       # a pointer whose bank varies
        return h4(addr)

    def ram_expr(self, addr, mnem, bank=None):
        if (bank, addr) in self.cfg.ram_in:
            return self.cfg.ram_in[(bank, addr)]    # None: written as a number
        if addr in HW_NAMES:
            return HW_NAMES[addr]
        if addr in MMC3_NAMES and (mnem in WRITES or mnem in RMW):
            return MMC3_NAMES[addr]
        n = self.cfg.ram.get(addr) or self.cfg.ram_part.get(addr)
        if n and bank in self.cfg.ram_plain and \
                any(fnmatch.fnmatchcase(n.split('+')[0], pat) for pat in self.cfg.ram_plain[bank]):
            return None
        return n

    def operand(self, bank, addr, mnem, mode, size, val):
        if mode == 'imp':
            return ''
        if mode == 'acc':
            return 'A'
        if mode == 'imm':
            sym = self.t.imm_symbol.get((bank, addr))
            if sym:
                part, tb, target = sym
                lab = self.label_of(tb, target)
                if lab and part == 'bank':
                    return f'#.bank({lab})'
                if lab:
                    return f'#{part}{lab}'
            return '#' + h2(val)
        if mode == 'rel':
            tb, target = self.t.operand_target.get((bank, addr), (None, None))
            if target is None:
                target = (addr + 2 + (val - 256 if val > 127 else val)) & 0xFFFF
            return self.addr_expr(tb if tb == bank else None, target, bank)
        if size == 2:
            name = self.ram_expr(val, mnem, bank)
            v = name or h2(val)
            return {'zp': v, 'zpx': f'{v},X', 'zpy': f'{v},Y', 'izx': f'({v},X)',
                    'izy': f'({v}),Y'}[mode]
        # absolute forms
        tgt = self.t.operand_target.get((bank, addr))
        rc = self.cfg.romconst
        lab = self.label_of(tgt[0], val) if tgt is not None and tgt[0] is not None else None
        if val >= 0x8000 and mnem in READS and \
                (lab is None or tgt[0] != bank and tgt[0] in self.cfg.romconst_banks and
                 re.match(r'(sub|loc|dat)_\d\d_', lab)) \
                and (val in rc or (val - 1) in rc):
            v = rc[val] if val in rc else f'{rc[val - 1]}+1'
        elif val >= 0x8000 and tgt is not None:
            v = self.addr_expr(tgt[0], val, bank)
        else:
            v = self.ram_expr(val, mnem, bank) or h4(val)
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
        items = self.t.items.get(bank, {})
        overlaps = {a for (b, a) in self.t.overlaps if b == bank}

        def label_line(a):
            n = self.label_of(bank, a)
            if n and (bank, a) not in self.aliases:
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
            if a in items:
                flush_data()
                kind, tb, target, adjust = items[a]
                expr = self.addr_expr(tb, target, bank)
                if isinstance(adjust, tuple):      # offset from a base label
                    expr = f'{expr} - {self.addr_expr(adjust[0], adjust[1], bank)}'
                elif adjust:
                    expr += f' - {adjust}' if not expr.startswith('$') else ''
                    if expr.startswith('$'):
                        expr = h4((target - adjust) & 0xFFFF)
                if kind == 'word':
                    if base + off + 1 in labels and (bank, base + off + 1) not in self.aliases:
                        out.append(f'{self.label_of(bank, base + off + 1)} = * + 1')
                    out.append(f'\t.word {expr}')
                    off += 2
                else:
                    out.append(f'\t.{"lobytes" if kind == "lo" else "hibytes"} {expr}')
                    off += 1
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
                    if (bank, x) not in self.aliases:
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


def name_generators(t, cfg):
    """The level generators: each tileset bank's LevelGen_Bnn_Variable and
    _Fixed dispatch on a generator id; their entries are named by kind and
    id (LevelGen_V04_B13: variable-size generator 4 of the tileset in bank
    13), and a comment lists every tileset and id that uses a shared one."""
    uses = collections.defaultdict(list)
    for (b, a), n in sorted(cfg.names.items()):
        m = re.match(r'LevelGen_B(\d+)_(Variable|Fixed)$', n)
        if not m:
            continue
        x = a
        for _ in range(40):
            d = t.decode(b, x)
            if d is None:
                break
            if d[0] == 'JSR' and d[3] in cfg.dispatch:
                x += 3
                i = 0
                while x in t.items[b] and t.items[b][x][0] == 'word':
                    it = t.items[b][x]
                    if it[1] is not None:
                        uses[(it[1], it[2])].append((int(m.group(1)), m.group(2)[0], i))
                    x += 2
                    i += 1
                break
            x += d[2]
    taken = set(cfg.names.values())
    for (tb, ta), us in sorted(uses.items(), key=lambda kv: kv[1][0]):
        if (tb, ta) in cfg.names or tb in FIXED:
            continue
        bank, kind, i = us[0]
        name = f'LevelGen_{kind}{i:02X}_B{bank}'
        if name in taken:
            continue
        taken.add(name)
        cfg.names[(tb, ta)] = name
        if len(us) > 1:
            cfg.comments.setdefault((tb, ta), 'Level generator ' + ', '.join(
                f'{k}{j:02X} of bank {b2}' for b2, k, j in us) + '.')

def name_by_owner(t, cfg):
    """Routines and tables that only one owner's code uses get the owner's
    name: first each object (from its Init/Main routines, within its bank,
    through far calls and inline dispatch tables: Obj_29_Sub1, Obj_29_Data2),
    then every named routine (stopping at other named routines, so each
    label goes to its nearest named owner: Objects_UpdateAll_Sub1). These
    names say whose code it is; what it does is still to be named."""
    far = {(c[0], c[1]): (c[4], c[3]) for c in t.farcalls if c[4] is not None}

    def flood(entries, stop, enter_shared):
        code, data = set(), set()
        todo, seen = list(entries), set()
        while todo:
            b, a = todo.pop()
            if (b, a) in seen or not t.in_bank(b, a) or t.cls[b][a - t.base[b]] != CODE:
                continue
            if (b, a) in stop and (b, a) not in entries:
                continue
            seen.add((b, a))
            code.add((b, a))
            d = t.decode(b, a)
            if d is None:
                continue
            mnem, mode, size, val = d
            nxt = a + size
            tgt = t.operand_target.get((b, a))
            if mode == 'rel' and tgt:
                todo.append((b, tgt[1]))
            if mnem in ('JSR', 'JMP') and mode == 'abs':
                if tgt and tgt[0] is not None and (enter_shared or (tgt[0] not in FIXED and tgt[0] != 0)):
                    todo.append((tgt[0], val))
                if (b, a) in far:
                    todo.append(far[(b, a)])
                if mnem == 'JSR' and val in cfg.dispatch:
                    x = nxt
                    while x in t.items[b] and t.items[b][x][0] == 'word':
                        it = t.items[b][x]
                        if it[1] is not None:
                            todo.append((it[1], it[2]))
                        x += 2
                    continue
            elif tgt and tgt[0] is not None and mode != 'rel':
                data.add((tgt[0], tgt[1]))
            if mnem in ('RTS', 'RTI', 'JMP', 'BRK'):
                continue
            todo.append((b, nxt))
        return code, data

    def assign(groups):
        code_owner = collections.defaultdict(set)
        data_owner = collections.defaultdict(set)
        for prefix, (code, data) in groups.items():
            for k in code:
                code_owner[k].add(prefix)
            for k in data:
                data_owner[k].add(prefix)

        def only(o, b, a):
            for via in t.refs.get((b, a), []):
                if code_owner.get((via[0], via[1])) != {o}:
                    return False
            return True
        counts = collections.Counter()
        for (b, a), n in cfg.names.items():           # continue existing numbering
            m = re.match(r'(.+)_(Sub|Data)(\d+)$', n)
            if m:
                counts[(m.group(1), m.group(2))] = max(counts[(m.group(1), m.group(2))], int(m.group(3)))
        for b in sorted(t.labels):
            for a in sorted(t.labels[b]):
                if (b, a) in cfg.names:
                    continue
                kind = t.labels[b][a]
                own = (data_owner if kind == 'data' else code_owner).get((b, a), set())
                if kind not in ('data', 'sub') or len(own) != 1:
                    continue
                o = next(iter(own))
                if kind == 'data' and t.cls[b][a - t.base[b]] == CODE:
                    continue
                if not only(o, b, a):
                    continue
                part = 'Data' if kind == 'data' else 'Sub'
                counts[(o, part)] += 1
                cfg.names[(b, a)] = f'{o}_{part}{counts[(o, part)]}'
        return code_owner, data_owner

    # objects
    objs = collections.defaultdict(list)
    for (b, a), n in cfg.names.items():
        m = re.match(r'Obj_([0-9A-F]{2})_(Init|Main)$', n)
        if m:
            objs[f'Obj_{m.group(1)}'].append((b, a))
    oc, od = assign({p: flood(e, set(), False) for p, e in objs.items()})
    # every named routine, stopping at the others
    named = {(b, a): n for (b, a), n in cfg.names.items()
             if a in t.labels.get(b, {}) and t.in_bank(b, a) and t.cls[b][a - t.base[b]] == CODE}
    stop = set(named)
    nc, nd = assign({n: flood([k], stop, True) for k, n in named.items()})
    # Shared by several owners of one system (all LevelGen_..., all
    # Player_..., all objects): named after the system.
    def system(o):
        w = o.split('_')[0]
        return {'Obj': 'Objects', 'Object': 'Objects'}.get(w, w)
    counts = collections.Counter()
    for b in sorted(t.labels):
        for a in sorted(t.labels[b]):
            if (b, a) in cfg.names:
                continue
            kind = t.labels[b][a]
            if kind not in ('data', 'sub'):
                continue
            if kind == 'data' and t.cls[b][a - t.base[b]] == CODE:
                continue
            owners = set()
            for via in t.refs.get((b, a), []):
                owners |= nc.get((via[0], via[1]), set()) | oc.get((via[0], via[1]), set())
                if not (nc.get((via[0], via[1])) or oc.get((via[0], via[1]))):
                    owners.add(None)
            if not owners or None in owners:
                continue
            systems = {system(o) for o in owners}
            if len(systems) != 1:
                continue
            sysname = systems.pop()
            part = 'SharedData' if kind == 'data' else 'SharedSub'
            counts[(sysname, part)] += 1
            cfg.names[(b, a)] = f'{sysname}_{part}{counts[(sysname, part)]}'
    # Inline dispatch tables (after JSR JumpTable_Dispatch) take the name of
    # the routine that dispatches through them.
    for (b, a), owners in list(nc.items()) + list(oc.items()):
        if len(owners) != 1:
            continue
        d = t.decode(b, a)
        if d and d[0] == 'JSR' and d[3] in cfg.dispatch and (b, a + 3) not in cfg.names \
                and a + 3 in t.labels.get(b, {}):
            o = next(iter(owners))
            n = f'{o}_Table' if o != 'Obj' else None
            if n and n not in cfg.names.values():
                cfg.names[(b, a + 3)] = n
    # Labels reached only through one named table of pointers: the table's
    # name and the entry.
    pointed = collections.defaultdict(list)
    for b, its in t.items.items():
        for la, (kind, tb, target, adj) in its.items():
            if kind in ('word', 'lo') and tb is not None:
                pointed[(tb, target)].append((b, la, kind))
    for (tb, ta), srcs in sorted(pointed.items()):
        if (tb, ta) in cfg.names or ta not in t.labels.get(tb, {}) or \
                any(t.in_bank(v[0], v[1]) and t.cls[v[0]][v[1] - t.base[v[0]]] == CODE
                    for v in t.refs.get((tb, ta), [])):
            continue
        tables = set()
        for b, la, kind in srcs:
            base = max((x for x in t.labels.get(b, {}) if x <= la), default=None)
            if base is None or (b, base) not in cfg.names:
                tables.add(None)
                continue
            step = 2 if kind == 'word' else 1
            tables.add((cfg.names[(b, base)], (la - base) // step))
        if len(tables) == 1 and None not in tables:
            n, i = tables.pop()
            name = f'{n}_{i:02X}'
            if name not in cfg.names.values():
                cfg.names[(tb, ta)] = name
    # Last: a label every reference to which comes from inside one routine
    # (the nearest routine entry before the referring code, if it is
    # named) takes that routine's name. Inline dispatch tables count as
    # referred to from the JSR before them.
    entries = {b: sorted(a for a, k in t.labels[b].items()
                         if k == 'sub' or (b, a) in cfg.names and t.in_bank(b, a) and
                         t.cls[b][a - t.base[b]] == CODE) for b in t.labels}

    def enclosing(b, a):
        e = entries.get(b, [])
        i = bisect.bisect_right(e, a) - 1
        if i < 0:
            return None
        return cfg.names.get((b, e[i]))
    counts = collections.Counter()
    for (b, a), n in cfg.names.items():
        m = re.match(r'(.+)_(Data|Sub|Table)(\d+)$', n)
        if m:
            counts[(m.group(1), m.group(2))] = max(counts[(m.group(1), m.group(2))], int(m.group(3)))
    for b in sorted(t.labels):
        for a in sorted(t.labels[b]):
            if (b, a) in cfg.names or t.labels[b][a] not in ('data', 'sub'):
                continue
            vias = [(v[0], v[1]) for v in t.refs.get((b, a), []) if t.in_bank(v[0], v[1]) and
                    t.cls[v[0]][v[1] - t.base[v[0]]] == CODE]
            d = t.decode(b, a - 3) if t.in_bank(b, a - 3) else None
            if not vias and d and d[0] == 'JSR' and d[3] in cfg.dispatch:
                vias = [(b, a - 3)]
            owners = {enclosing(vb, va) for vb, va in vias}
            if len(owners) != 1 or None in owners:
                continue
            o = owners.pop()
            part = 'Sub' if t.labels[b][a] == 'sub' else ('Table' if t.cls[b][a - t.base[b]] == DATA and
                                                           a in t.items[b] and t.items[b][a][0] == 'word' else 'Data')
            counts[(o, part)] += 1
            name = f'{o}_{part}{counts[(o, part)]}'
            if name not in cfg.names.values():
                cfg.names[(b, a)] = name
    # for the report: how many unnamed labels each unnamed routine would
    # name if it were named (labels reached from it and no other routine)
    subs = [(b, a) for b in t.labels for a, k in t.labels[b].items()
            if k == 'sub' and (b, a) not in cfg.names]
    stop2 = stop | set(subs)
    reach = {k: flood([k], stop2, True) for k in subs}
    cnt = collections.Counter()
    for k, (code, data) in reach.items():
        for x in data:
            cnt[x] += 1
    t.name_gain = sorted(((sum(1 for x in reach[k][1] if cnt[x] == 1 and x[1] in t.labels.get(x[0], {})
                                and x not in cfg.names), k) for k in subs), reverse=True)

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
    for b, its in t.items.items():
        for a, (kind, _, _, _) in its.items():
            for i in range(2 if kind == 'word' else 1):
                typed[b][a - t.base[b] + i] = 1
    mapped = 0
    code = 0
    free = 0
    per_bank = []
    known_all = []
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
            if (j - i >= 32 or j == BANK_SIZE) and t.base[b] + i not in labels:
                for k in range(i, j):
                    known[k] = 1
                free += j - i
            i = max(j, i + 1)
        n = sum(known)
        mapped += n
        known_all.append(known)
    # Tables read with an index (LDA table,X/Y) and nothing else typed: from
    # the label to the next label or code, at most 256 bytes.
    tables = 0
    for b, a in t.indexed_reads:
        if b not in t.base:
            continue
        base = t.base[b]
        o = a - base
        if not 0 <= o < BANK_SIZE:
            continue
        labels = t.labels.get(b, {})
        k = o
        while k < BANK_SIZE and k - o < 256:
            if k > o and (base + k) in labels:
                break
            if t.cls[b][k] in (CODE, CODECONT) or typed[b][k] or known_all[b][k]:
                break
            k += 1
        for i in range(o, k):
            if not known_all[b][i]:
                known_all[b][i] = 1
                tables += 1
    mapped += tables
    per_bank = [sum(k) * 100.0 / BANK_SIZE for k in known_all]
    # Branch targets inside routines (still loc_ labels) are not counted:
    # the goal is a name for every routine, table and variable.
    total_labels = sum(1 for b, v in t.labels.items() for a in v
                       if (b, a) in cfg.names or not writer.label_of(b, a).startswith('loc_'))
    # a label counts as named when the source writes it with a real name
    # (its own, or an offset from a named label such as Table+1)
    gen = re.compile(r'(sub|loc|dat)_\d\d_[0-9A-F]{4}')
    named = sum(1 for b, v in t.labels.items() for a in v
                if ((b, a) in cfg.names or not writer.label_of(b, a).startswith('loc_'))
                and not gen.match(writer.label_of(b, a)))
    t.unnamed_counted = sorted((b, a, writer.label_of(b, a)) for b, v in t.labels.items() for a in v
                               if not writer.label_of(b, a).startswith('loc_') and gen.match(writer.label_of(b, a)))
    named_ram = len(cfg.ram)
    return dict(mapped=mapped, total=NBANKS * BANK_SIZE, code=code, free=free, tables=tables,
                labels=total_labels, named=named, ram_named=named_ram, per_bank=per_bank,
                known=known_all)


def update_readme(path, p):
    # percentages round down, so nothing reads 100% before it is
    floor1 = lambda x: int(x * 10) / 10
    mapped_pct = floor1(p['mapped'] * 100.0 / p['total'])
    named_pct = floor1(p['named'] * 100.0 / p['labels']) if p['labels'] else 0.0
    overall = 0.7 * mapped_pct + 0.3 * named_pct
    rows = []
    for b0 in range(0, NBANKS, 8):
        rows.append('| ' + ' | '.join(f'{b:02d}: {int(p["per_bank"][b])}%'
                                      for b in range(b0, b0 + 8)) + ' |')
    section = [
        '<!-- progress:start (written by tools/disasm.py; do not edit by hand) -->',
        f'**Overall: {overall:.1f}%** (70% weight on mapped bytes, 30% on named labels)',
        '',
        '| Measure | Done | Of | % |',
        '|---|---:|---:|---:|',
        f'| PRG bytes mapped (code, typed data, lookup tables, free space) | {p["mapped"]:,} | {p["total"]:,} | {mapped_pct:.1f}% |',
        f'| ...of which traced code | {p["code"]:,} | | |',
        f'| ...of which free space ($FF fill) | {p["free"]:,} | | |',
        f'| ...of which lookup tables (read as table,X/Y; end taken at the next label) | {p["tables"]:,} | | |',
        f'| Routines and tables with real names (branch targets inside routines not counted) | {p["named"]:,} | {p["labels"]:,} | {named_pct:.1f}% |',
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


def apply_levels(t, cfg, prg, path):
    """Use info/levels.txt (tools/levelscan.py): name and type every level's
    layout and object list, make the map's pointer lists (bank 12) and each
    layout header's link to its other area into words of labels."""
    LAYOUT_NAMES = {}
    entries = []
    for raw in open(path):
        w = raw.split('#', 1)[0].split()
        if not w:
            continue
        if w[0] == 'level':           # level WORLD IDX TS BANK START END OBJ OEND
            world, idx, ts, bank = int(w[1]), int(w[2]), int(w[3]), int(w[4])
            name = f'Lvl_W{world}_{idx:02d}'
            rest = w[5:9]
        elif w[0] == 'orphan':          # orphan BANK TS START END
            bank, ts = int(w[1]), int(w[2])
            name = None
            rest = [w[3], w[4], '-', '-']
        else:                           # area from BANK LAYOUT TS BANK START END OBJ OEND
            ts, bank = int(w[4]), int(w[5])
            name = None
            rest = w[6:10]
        lay, lend = int(rest[0], 16), int(rest[1], 16)
        obj = int(rest[2], 16) if rest[2] != '-' else None
        oend = int(rest[3], 16) if rest[3] != '-' else None
        if name is None:
            name = f'Area_{bank:02d}_{lay:04X}'
        entries.append((name, ts, bank, lay, lend, obj, oend))
    for name, ts, bank, lay, lend, obj, oend in entries:
        key = (bank, lay)
        if key not in LAYOUT_NAMES:
            LAYOUT_NAMES[key] = name
            cfg.names.setdefault((bank, lay), f'{name}_Layout')
            t.add_data_label(bank, lay)
            cfg.data.append((bank, lay, lend, 'layout'))
            # header bytes 0-3: the other area's layout and objects
            hb = prg[bank * BANK_SIZE:(bank + 1) * BANK_SIZE]
            alt_l = hb[lay - 0xA000] | hb[lay - 0xA000 + 1] << 8
            alt_o = hb[lay - 0xA000 + 2] | hb[lay - 0xA000 + 3] << 8
            alt_ts = hb[lay - 0xA000 + 6] & 0x0F
            b62 = prg[62 * BANK_SIZE:63 * BANK_SIZE]
            alt_bank = b62[0x3C4 + alt_ts] if alt_ts < 20 else None
            if alt_bank is not None and t.in_bank(alt_bank, alt_l) and alt_ts:
                t.add_data_label(alt_bank, alt_l)
                t.items[bank][lay] = ('word', alt_bank, alt_l, 0)
            if t.in_bank(6, alt_o):
                t.add_data_label(6, alt_o)
                t.items[bank][lay + 2] = ('word', 6, alt_o, 0)
                # the object list: a header byte, 3-byte records, $FF
                ob = prg[6 * BANK_SIZE:7 * BANK_SIZE]
                q = alt_o + 1
                while q < 0xE000 and ob[q - 0xC000] != 0xFF:
                    q += 3
                if q < 0xE000:
                    cfg.data.append((6, alt_o, q, 'objects'))
                    cfg.names.setdefault((6, alt_o), f'Objects_{alt_o:04X}')
        if obj is not None and (6, obj) not in cfg.names:
            cfg.names[(6, obj)] = f'{name}_Objects'
            t.add_data_label(6, obj)
            cfg.data.append((6, obj, oend, 'objects'))
    # The map's lists in bank 12: per world, row/tileset bytes, columns,
    # object pointers and layout pointers.
    mb = prg[12 * BANK_SIZE:13 * BANK_SIZE]
    rd = lambda a: mb[a - 0xA000]
    wd = lambda a: rd(a) | rd(a + 1) << 8
    b62 = prg[62 * BANK_SIZE:63 * BANK_SIZE]
    tabnames = {0xB383: 'Map_ScreenStarts', 0xB397: 'Map_RowTileset', 0xB3AB: 'Map_Columns',
                0xB3BF: 'Map_ObjectPtrs', 0xB3D3: 'Map_LayoutPtrs'}
    for tab, nm in tabnames.items():
        cfg.names[(12, tab)] = nm
        for world in range(10):
            target = wd(tab + 2 * world)
            t.add_data_label(12, target)
            t.items[12][tab + 2 * world] = ('word', 12, target, 0)
            if world < 9:
                cfg.names.setdefault((12, target), f'{nm}_W{world + 1}')
    for world in range(8):
        rowts, col, objp, layp = (wd(tab + 2 * world) for tab in (0xB397, 0xB3AB, 0xB3BF, 0xB3D3))
        n = col - rowts
        cfg.data.append((12, rowts, col + n - 1, 'byte'))
        for i in range(n):
            ts = rd(rowts + i) & 15
            o, l = wd(objp + 2 * i), wd(layp + 2 * i)
            if t.in_bank(6, o):
                t.add_data_label(6, o)
                t.items[12][objp + 2 * i] = ('word', 6, o, 0)
            lb = b62[0x3C4 + ts]
            if t.in_bank(lb, l):
                t.add_data_label(lb, l)
                t.items[12][layp + 2 * i] = ('word', lb, l, 0)
            cfg.data.append((12, objp + 2 * i, objp + 2 * i + 1, 'word'))
            cfg.data.append((12, layp + 2 * i, layp + 2 * i + 1, 'word'))
    cfg.data.append((12, 0xB383, 0xB3E6, 'word'))


def apply_music(t, cfg, prg):
    """The sound engine's songs (bank 28): per song a music bank (mapped at
    $C000) and a run of segments; per segment a 7-byte header in bank 28
    (note lengths, data pointer, channel offsets) reached through a pointer
    table. Name and type them, and write the pointers as labels."""
    b = prg[28 * BANK_SIZE:29 * BANK_SIZE]
    rd = lambda a: b[a - 0xA000]
    first = [rd(0xAF9A + i) for i in range(16)]
    last = [rd(0xAFAA + i) for i in range(16)]
    bank = [rd(0xAFCA + i) for i in range(16)]
    cfg.names.setdefault((28, 0xAF9A), 'Music_FirstSegment')
    cfg.names.setdefault((28, 0xAFAA), 'Music_LastSegment')
    cfg.names.setdefault((28, 0xAFBA), 'Music_LoopSegment')
    for a in (0xAF9A, 0xAFAA, 0xAFBA, 0xAFCA):
        cfg.data.append((28, a, a + 15, 'byte'))
    # Set 1 (bank 28 $AF9A...): segments through $A95A. Set 2 ($A34C first,
    # $A35B last, $A36A loop, $A381 bank) and set 3 (one segment each, banks
    # at $A379+n): segments through $A09E.
    sets = []
    s1 = {}
    for song in range(16):
        if 31 <= bank[song] <= 39:
            for seg in range(first[song] + 1, last[song] + 2):
                s1[seg] = bank[song]
    sets.append((0xA95A, s1, 'MusicSeg'))
    f2 = [rd(0xA34C + i) for i in range(15)]
    l2 = [rd(0xA35B + i) for i in range(15)]
    b2 = [rd(0xA381 + i) for i in range(15)]
    s2 = {}
    for song in range(15):
        if 31 <= b2[song] <= 39 and f2[song] <= l2[song]:
            for seg in range(f2[song] + 1, l2[song] + 2):
                s2.setdefault(seg, b2[song])
    for seg in range(1, 9):
        bk3 = rd(0xA379 + seg)
        if 31 <= bk3 <= 39:
            s2.setdefault(seg, bk3)
    sets.append((0xA09E, s2, 'MusicSegB'))
    # Set 3 (by the high nibble of Music_Request): $A91F first, $A92E last,
    # $A93D loop, $A94C bank; segments through $A5F9.
    f3 = [rd(0xA91F + i) for i in range(15)]
    l3 = [rd(0xA92E + i) for i in range(15)]
    b3 = [rd(0xA94C + i) for i in range(15)]
    s3 = {}
    for song in range(15):
        if 31 <= b3[song] <= 39 and f3[song] <= l3[song]:
            for seg in range(f3[song] + 1, l3[song] + 2):
                s3.setdefault(seg, b3[song])
    if s3:
        sets.append((0xA5F9, s3, 'MusicSegC'))
    for a, nm in ((0xA91F, 'MusicC_FirstSegment'), (0xA92E, 'MusicC_LastSegment'),
                  (0xA93D, 'MusicC_LoopSegment'), (0xA94C, 'MusicC_SongBank')):
        cfg.names.setdefault((28, a), nm)
        cfg.data.append((28, a, a + 14, 'byte'))
    for a, n, nm in ((0xA34C, 15, 'MusicB_FirstSegment'), (0xA35B, 15, 'MusicB_LastSegment'),
                     (0xA36A, 15, 'MusicB_LoopSegment'), (0xA379, 8, 'MusicC_SegmentBank'),
                     (0xA381, 15, 'MusicB_SongBank')):
        cfg.names.setdefault((28, a), nm)
        cfg.data.append((28, a, a + n - 1, 'byte'))
    data_ptrs = collections.defaultdict(set)
    for table, seg_bank, prefix in sets:
        cfg.names.setdefault((28, table), {'MusicSeg': 'Music_SegmentPtrs', 'MusicSegB': 'MusicB_SegmentPtrs',
                                           'MusicSegC': 'MusicC_SegmentPtrs'}[prefix])
        # every slot up to the highest segment used points at a header in
        # bank 28, whether or not its song (and so its data bank) is known
        for seg in range(1, max(seg_bank) + 1):
            slot = table + 2 * seg
            hdr = rd(slot) | rd(slot + 1) << 8
            if t.in_bank(28, hdr) and t.in_bank(28, hdr + 6) and slot not in t.items[28]:
                t.items[28][slot] = ('word', 28, hdr, 0)
                cfg.data.append((28, slot, slot + 1, 'word'))
                cfg.names.setdefault((28, hdr), f'{prefix}_{seg:03d}')
                t.add_data_label(28, hdr)
                cfg.data.append((28, hdr, hdr + 6, 'music header'))
        # further slots no song reaches, while they still point at what
        # looks like a header (data pointer into $C000-$DFFF)
        seg = max(seg_bank) + 1
        while True:
            slot = table + 2 * seg
            if slot + 1 >= 0xC000 or slot in t.items[28] or (seg > 0 and slot in t.labels[28]):
                break
            hdr = rd(slot) | rd(slot + 1) << 8
            if not (t.in_bank(28, hdr) and t.in_bank(28, hdr + 6) and 0xC0 <= rd(hdr + 2) < 0xE0
                    and hdr not in t.items[28]):
                break
            t.items[28][slot] = ('word', 28, hdr, 0)
            cfg.data.append((28, slot, slot + 1, 'word'))
            cfg.names.setdefault((28, hdr), f'{prefix}_{seg:03d}')
            t.add_data_label(28, hdr)
            cfg.data.append((28, hdr, hdr + 6, 'music header'))
            seg += 1
        for seg, mb in sorted(seg_bank.items()):
            slot = table + 2 * seg
            hdr = rd(slot) | rd(slot + 1) << 8
            if not t.in_bank(28, hdr) or not t.in_bank(28, hdr + 6):
                continue
            t.items[28][slot] = ('word', 28, hdr, 0)
            cfg.data.append((28, slot, slot + 1, 'word'))
            cfg.names.setdefault((28, hdr), f'{prefix}_{seg:03d}')
            t.add_data_label(28, hdr)
            cfg.data.append((28, hdr, hdr + 6, 'music header'))
            ptr = rd(hdr + 1) | rd(hdr + 2) << 8
            if t.in_bank(mb, ptr):
                t.items[28][hdr + 1] = ('word', mb, ptr, 0)
                t.add_data_label(mb, ptr)
                cfg.names.setdefault((mb, ptr), f'{prefix}_{seg:03d}_Data')
                data_ptrs[mb].add(ptr)
    # Music data in each bank: from the first segment's data to the end of
    # the bank's contents (before its trailing $FF fill).
    for mb, ptrs in data_ptrs.items():
        d = prg[mb * BANK_SIZE:(mb + 1) * BANK_SIZE]
        end = BANK_SIZE
        while end > 0 and d[end - 1] == 0xFF:
            end -= 1
        base = t.base[mb]
        cfg.data.append((mb, min(ptrs), base + end - 1, 'music'))


def write_cfg(path, base):
    lines = ['# Memory layout of Super Mario Bros. 3 Mix for tools/asm6502.py',
             '# (written by tools/disasm.py; the format is a subset of ld65\'s)', '',
             'MEMORY {', '    HEADER: start = $0000, size = $0010, fill = yes;']
    for b in range(NBANKS):
        lines.append(f'    PRG{b:02d}: start = ${base[b]:04X}, size = $2000, fill = yes, fillval = $FF, '
                     f'bank = ${b:02X};')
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
    ap.add_argument('--cdl', help='code/data log facts (info/cdl.txt)')
    ap.add_argument('--levels', help='level extents (info/levels.txt, from tools/levelscan.py)')
    args = ap.parse_args()
    rom = open(args.rom, 'rb').read()
    prg = rom[16:16 + NBANKS * BANK_SIZE]
    cfg = Config(args.config)
    if args.cdl and os.path.exists(args.cdl):
        cfg.load_cdl(args.cdl)
        for b, wins in cfg.cdl_windows.items():
            want = FIXED.get(b, cfg.base.get(b))
            if want not in wins:
                sys.exit(f'{args.cdl}: bank {b} ran from {wins}, but {args.config} puts it at '
                         f'{want:04X}')
    for b in range(NBANKS):
        if b not in cfg.base and b not in FIXED:
            sys.exit(f'bank {b} has no base address in {args.config}')
    def seeded_tracer():
        tr = Tracer(prg, cfg)
        for b, a, n, adj in cfg.jumptables:
            tr.code_table(b, a, a + 1, adj, {}, count=n)
        for name, o in (('NMI', 0x1FFA), ('RESET', 0x1FFC), ('IRQ', 0x1FFE)):
            cfg.names.setdefault((63, vec(o)), name)
            tr.add_entry(63, vec(o), {}, 'sub')
        for b, a in cfg.entries:
            tr.add_entry(b, a, {}, 'sub')
        for b, a in cfg.cdl_entries:
            tr.add_entry(b, a, {}, 'code')
        tr.run()
        return tr

    vec = lambda o: prg[63 * BANK_SIZE + o] | prg[63 * BANK_SIZE + o + 1] << 8
    # Phase 1 finds candidates by discovery; phase 2 traces everything the
    # evidence gives first, then takes each candidate only if its code checks
    # out against that complete trace (a candidate found early can sit inside
    # an instruction traced later).
    first = seeded_tracer()
    first.discover()
    t = seeded_tracer()
    for b, a, kind in first.discovered:
        if t.cls[b][a - t.base[b]] == UNK and t.validate(b, a):
            t.add_entry(b, a, {}, kind)
            t.run()
    t.discover()
    t.resolve_jsr_pointers()
    t.forward_pointer_uses()
    t.type_pointer_tables()
    for b, a, n, basea in cfg.offtables:
        t.add_data_label(b, basea, (b, a, 'base'))
        for i in range(n):
            target = basea + (t.byte(b, a + 2 * i) | t.byte(b, a + 2 * i + 1) << 8)
            t.add_data_label(b, target, (b, a, 'off'))
            t.items[b][a + 2 * i] = ('word', b, target, (b, basea))
        cfg.data.append((b, a, a + 2 * n - 1, 'word'))
    for b, lo, hi, n, tb in cfg.splittables:
        t.add_data_label(b, lo)
        t.add_data_label(b, hi)
        for i in range(n):
            target = t.byte(b, lo + i) | t.byte(b, hi + i) << 8
            t.add_data_label(tb, target, (b, lo, 'ptr'))
            t.items[b][lo + i] = ('lo', tb, target, 0)
            t.items[b][hi + i] = ('hi', tb, target, 0)
    for b, a, tb in cfg.ptrs:
        target = t.byte(b, a) | t.byte(b, a + 1) << 8
        t.add_data_label(tb, target, (b, a, 'ptr'))
        t.items[b][a] = ('word', tb, target, 0)
    for b, lo, hi, tb in cfg.immptrs:
        assert t.byte(b, lo) in (0xA9, 0x69) and t.byte(b, hi) in (0xA9, 0x69), (b, hex(lo))
        target = t.byte(b, lo + 1) | t.byte(b, hi + 1) << 8
        t.add_data_label(tb, target, (b, lo, 'ptr'))
        t.imm_symbol[(b, lo)] = ('<', tb, target)
        t.imm_symbol[(b, hi)] = ('>', tb, target)
    if args.levels and os.path.exists(args.levels):
        apply_levels(t, cfg, prg, args.levels)
    apply_music(t, cfg, prg)
    for b, a, n, tb in cfg.wordtables:
        for i in range(n):
            slot = a + 2 * i
            o = slot - t.base[b]
            target = prg[b * BANK_SIZE + o] | prg[b * BANK_SIZE + o + 1] << 8
            eb = cfg.table_bank.get((b, slot), tb)
            if t.in_bank(eb, target):
                t.add_data_label(eb, target)
                t.items[b][slot] = ('word', eb, target, 0)
            else:
                t.items[b][slot] = ('word', None, target, 0)   # e.g. a RAM address
        cfg.data.append((b, a, a + 2 * n - 1, 'word'))
    # PPU update strings: address (2 bytes), then a count byte (bit 6: one
    # tile repeated, so one data byte; low 6 bits: count), data; $00 ends.
    for b, a, n in cfg.ppustrings:
        for i in range(n):
            it = t.items[b].get(a + 2 * i)
            if not it or it[1] is None:
                continue
            eb, p = it[1], it[2]
            start = p
            while t.in_bank(eb, p) and t.byte(eb, p) != 0 and t.in_bank(eb, p + 2):
                c = t.byte(eb, p + 2)
                p += 3 + (1 if c & 0x40 else c & 0x3F)
            if t.in_bank(eb, p):
                cfg.data.append((eb, start, p, 'ppustring'))
    name_generators(t, cfg)
    name_by_owner(t, cfg)
    dup = collections.Counter(cfg.names.values())
    dup = sorted(n for n, k in dup.items() if k > 1)
    if dup:
        sys.exit('names used twice in the configuration: ' + ', '.join(dup))
    w = Writer(t, cfg, prg)
    os.makedirs(os.path.join(args.outdir, 'prg'), exist_ok=True)
    for b in range(NBANKS):
        w.write_bank(b, os.path.join(args.outdir, 'prg', f'bank{b:02d}.asm'))
    write_cfg(os.path.join(args.outdir, 'layout.cfg'), t.base)
    with open(os.path.join(args.outdir, 'ram.inc'), 'w') as f:
        f.write('; RAM variables (written by tools/disasm.py from the "ram" lines of\n'
                '; info/disasm.cfg; names are added as they are worked out)\n\n')
        for a, n in sorted(cfg.ram.items()):
            f.write(f'{n:<24}= ${a:04X}\n')
        inbank = sorted({(n, a) for (b, a), n in cfg.ram_in.items() if n}, key=lambda x: x[1])
        if inbank:
            f.write('\n; RAM names used in one bank only (the same addresses mean other things elsewhere)\n')
            for n, a in inbank:
                f.write(f'{n:<24}= ${a:04X}\n')
        if cfg.romconst:
            f.write('\n; ROM addresses whose bank varies (the same layout in several banks)\n')
            for a, n in sorted(cfg.romconst.items()):
                f.write(f'{n:<24}= ${a:04X}\n')
    prog = progress(t, cfg, prg, w)
    if args.readme:
        update_readme(args.readme, prog)
    if args.report:
        with open(args.report, 'w') as f:
            tot_code = 0
            for b in range(NBANKS):
                c = t.cls[b]
                code = sum(1 for x in c if x in (CODE, CODECONT))
                ff = prg[b * BANK_SIZE:(b + 1) * BANK_SIZE].count(0xFF)
                tot_code += code
                f.write(f'bank {b:2d} @{t.base[b]:04X}: code {code:5d} bytes  labels {len(t.labels.get(b, {})):4d}\n')
            f.write(f'total code bytes {tot_code}\n\n')
            f.write('code that ran in the emulator but is not traced:\n')
            for b, start, end in cfg.cdl_code:
                miss = [a for a in range(start, end + 1)
                        if t.in_bank(b, a) and t.cls[b][a - t.base[b]] not in (CODE, CODECONT)]
                if miss:
                    f.write(f'  bank {b} {start:04X}-{end:04X}: {len(miss)} bytes, first {miss[0]:04X}\n')
            f.write('\nconflicts:\n')
            for c in t.conflicts:
                f.write(f'  bank {c[0]} {c[1]:04X}: {c[2]}\n')
            f.write('\nunresolved cross-window references (from bank, target): count\n')
            for (b, a), n in sorted(t.unresolved.items(), key=lambda kv: (kv[0][0], str(kv[0][1]))):
                f.write(f'  {b:2d} {a if isinstance(a, str) else h4(a)}: {n}\n')
            f.write('\nunmapped runs, largest first (bank, start-end: bytes):\n')
            runs = []
            for b, known in enumerate(prog['known']):
                i = 0
                while i < BANK_SIZE:
                    if known[i]:
                        i += 1
                        continue
                    j = i
                    while j < BANK_SIZE and not known[j]:
                        j += 1
                    if j - i >= 1:
                        runs.append((j - i, b, t.base[b] + i, t.base[b] + j - 1))
                    i = j
            for n, b, s0, e0 in sorted(runs, key=lambda r: (-r[0], r[1], r[2])):
                f.write(f'  {b:2d} {s0:04X}-{e0:04X}: {n}\n')
            f.write('\nroutines and tables still without a real name:\n')
            for b, a, n in getattr(t, 'unnamed_counted', []):
                f.write(f'  bank {b} {a:04X}: {n}\n')
            f.write('\nunnamed routines by the tables only they read (naming one names those too):\n')
            for g, (b, a) in getattr(t, 'name_gain', [])[:60]:
                if g:
                    f.write(f'  {g:3d}  bank {b} {a:04X}\n')
            f.write('\nfar calls:\n')
            for c in t.farcalls:
                f.write(f'  bank {c[0]} {c[1]:04X}: maps bank {c[2]}, calls {c[3]:04X} in bank {c[4]}\n')


if __name__ == '__main__':
    main()
