#!/usr/bin/env python3
"""recomp.py - translate the disassembly's 6502 code into 68000 code.

    recomp.py PRG.json OUT.s

PRG.json comes from tools/asm6502.py --json (every instruction with its bank,
address, mode, resolved value and operand text; every .word; every label and
its bank). OUT.s is GNU as (Motorola syntax) for genesis/runtime.s to call.
The output is made from the user's ROM's code; it goes to build/, never to
the repository.

Conventions (see genesis/runtime.s):
  d0 = A, d1 = X, d2 = Y (bytes; the upper bytes of the words stay zero, as
       X and Y are used as word indexes)
  d3, d4, a0, a1 = scratch
  d5 = V, d6 = C (6502 sense), d7 = the last N/Z result: the flags' homes at
       block boundaries ($FF/$00 for V and C)
  a3 = page table: 256 longs, the 68000 address of each 6502 page (RAM and
       the currently mapped banks), for pointers
  a4 = 6502 stack (PHA/PLA), pointing one above the next free byte
  a6 = NES RAM + $80 (zero page,X as d8(a6,d1.w))
NES RAM $0000-$07FF is at $FF8000 and PRG RAM $6000-$7FFF at $FFE000, so a
RAM address N is the absolute short address $8000+N. JSR/RTS use the 68000
stack; PHA/PLA the 6502 stack; a PLA with nothing pushed in the routine is
taken as dropping a return address (PLA PLA: addq.l #4,sp), and an RTS after
two pushes as a jump to the pushed address + 1.

Flags are kept lazily within a block: each 6502 flag has a source (a register
holding the result, the 68000 CCR, a constant) and is brought to its home at
the block's end (and before a 68000 instruction would destroy it), and only
if a later instruction can read it.
"""

import glob
import json
import os
import re
import sys
from collections import defaultdict

FIXED = {62: 0x8000, 63: 0xE000}
HW_LO, HW_HI = 0x2000, 0x401F
DISPATCH = 0xFE5F

# The far calls' PHP and PLP, by address: between the two only MapPage_xxxx
# is called, so the 68000's stack can hold the flags across it (the 6502's
# still gets its bytes, as the game would leave them).
FAR_PHP, FAR_PLP = {(63, 0xFE85), (63, 0xFEA6)}, {(63, 0xFE93), (63, 0xFEB4)}
BRANCH = {'BPL': ('N', 0), 'BMI': ('N', 1), 'BVC': ('V', 0), 'BVS': ('V', 1),
          'BCC': ('C', 0), 'BCS': ('C', 1), 'BNE': ('Z', 0), 'BEQ': ('Z', 1)}
# flags each 6502 instruction reads / writes
READS = {'ADC': 'C', 'SBC': 'C', 'ROL': 'C', 'ROR': 'C', 'PHP': 'NZCV'}
WRITES = {
    'LDA': 'NZ', 'LDX': 'NZ', 'LDY': 'NZ', 'TAX': 'NZ', 'TAY': 'NZ', 'TXA': 'NZ', 'TYA': 'NZ',
    'TSX': 'NZ', 'PLA': 'NZ', 'INX': 'NZ', 'INY': 'NZ', 'DEX': 'NZ', 'DEY': 'NZ', 'INC': 'NZ',
    'DEC': 'NZ', 'AND': 'NZ', 'ORA': 'NZ', 'EOR': 'NZ', 'ADC': 'NZCV', 'SBC': 'NZCV',
    'CMP': 'NZC', 'CPX': 'NZC', 'CPY': 'NZC', 'ASL': 'NZC', 'LSR': 'NZC', 'ROL': 'NZC',
    'ROR': 'NZC', 'BIT': 'NZV', 'CLC': 'C', 'SEC': 'C', 'CLV': 'V', 'PLP': 'NZCV',
}
REG = {'A': 'd0', 'X': 'd1', 'Y': 'd2'}


def lab(bank, addr):
    return f'c{bank:02d}_{addr:04X}'


def ram_abs(addr):
    """Absolute short form of NES RAM address addr ($FF8000 + addr)."""
    return f'(-0x{0x8000 - addr:X}).w' if addr < 0x8000 else None


# 68000 instructions that change the X flag (a call may do anything)
X_WRITERS = re.compile(r'(add|addi|addq|addx|sub|subi|subq|subx|neg|negx|asl|asr|lsl|lsr|roxl|roxr|'
                       r'abcd|sbcd|nbcd)\.|(jsr|jbsr|bsr|jmp|rts|rte)\b')
# ... and those that leave the whole CCR alone
CCR_KEEPERS = re.compile(r's(cc|cs|vc|vs|ne|eq|pl|mi|t|f|hi|ls|ge|lt|gt|le)\s|(jb\w+|jbra|bra|lea|movea|pea|nop)\b|'
                         r'(addq|subq)\.[wl]\s+#\d+,(a\d|sp)$')


# What the runtime does natively: the translation of the block there starts
# with a jump to it. ReadPadBits talks to NES hardware only; the others are
# loops that take much of the frames that are nearly late (runtime.s has
# what each leaves behind: all that the 6502 code would).
NATIVE = {
    (63, 0xFF30): 'rt_ReadPadBits',     # ReadPadBits
    (62, 0x9AF4): 'rt_column_tiles',    # Level_DrawColumn: the column's tiles
    (62, 0x9B41): 'rt_column_attrs',    # Level_QueueColumnTiles: its attributes
    (26, 0xB2F7): 'rt_upload_column1',  # the column's tiles to the PPU, in the NMI
    (26, 0xB32C): 'rt_upload_column2',  # ... those of the lower nametable
    (26, 0xB361): 'rt_upload_attrs',    # ... and its attributes
    (8, 0xA0CA): 'rt_clear_sprites',    # every sprite put below the screen
    (8, 0xB559): 'rt_probe_search',     # Player_ProbeTile: which hit box holds X
}


# 6502 registers each instruction writes (for static_select)
WRITES_REG = {'LDA': 'A', 'LDX': 'X', 'LDY': 'Y', 'TAX': 'X', 'TAY': 'Y', 'TXA': 'A', 'TYA': 'A',
              'TSX': 'X', 'PLA': 'A', 'INX': 'X', 'INY': 'Y', 'DEX': 'X', 'DEY': 'Y',
              'ADC': 'A', 'SBC': 'A', 'AND': 'A', 'ORA': 'A', 'EOR': 'A',
              'ASL': 'A', 'LSR': 'A', 'ROL': 'A', 'ROR': 'A'}

# Hardware registers whose write only keeps the value somewhere (or
# nothing): translated inline
HW_STORE = {'2003': 'oam_addr+1', 'mmc3_8000': 'mmc3_select+1',
            'mmc3_C000': 'mmc3_irq_latch+1', 'mmc3_A001': None, 'mmc3_C001': None,
            # (the APU's registers that sound.s only keeps; the others start
            # counters or set flags, and stay calls)
            '4000': 'apu_regs+0x00', '4002': 'apu_period1+1', '4004': 'apu_regs+0x04',
            '4006': 'apu_period2+1', '4008': 'apu_regs+0x08', '400A': 'apu_regs+0x0A',
            '400C': 'apu_regs+0x0C', '400E': 'apu_regs+0x0E', '4010': 'apu_regs+0x10',
            '4011': 'apu_regs+0x11', '4012': 'apu_regs+0x12', '4013': 'apu_regs+0x13',
            '4017': 'apu_regs+0x17'}

# The main loop's waits for the frame (DrawPPUStringNow, and the title's
# Title_SetPPUString); test builds run an NMI held back there (runtime.s,
# rt_held_nmi), and others count the time to spare
WAIT_LOOPS = {(62, 0x954F), (24, 0xA54D)}

# Runtime routines that leave a1, NES RAM and the page table alone
KEEP_POINTER = {'rt_ppu_refill', 'rt_write_2000', 'rt_write_2001', 'rt_write_2003', 'rt_write_2005',
                'rt_write_2006', 'rt_read_2002', 'rt_write_mmc3_8000', 'rt_ppu_fill', 'rt_fix_pages'}


class Out(list):
    """The output lines; each is shown to the translator first, which keeps
    track of what the 68000 flags and a0 still hold."""
    def __init__(self, rc):
        super().__init__()
        self.rc = rc

    def append(self, line):
        self.rc.track(line)
        super().append(line)


class Recomp:
    def __init__(self, data, prg):
        self.prg = prg                          # the PRG-ROM, for what the tables run on into
        self.labels = data['labels']
        self.insns = defaultdict(dict)          # bank -> pc -> insn
        for i in data['insns']:
            if i['bank'] is not None:
                self.insns[i['bank']][i['pc']] = i
        self.words = defaultdict(dict)          # bank -> pc -> word
        for w in data['words']:
            if w['bank'] is not None:
                self.words[w['bank']][w['pc']] = w
        self.past_table = self.find_past_tables()
        self.label_at = defaultdict(set)        # (bank, addr) of every label
        for name, (bank, v) in self.labels.items():
            if bank is not None:
                self.label_at[(bank, v)].add(name)
        self.routine_entries = set()
        for i in data['insns']:
            if i['mnem'] == 'JSR' and i['bank'] is not None:
                m = re.match(r'([A-Za-z_]\w*)', i['expr'] or '')
                if m and m.group(1) in self.labels and self.labels[m.group(1)][0] is not None:
                    self.routine_entries.add((self.labels[m.group(1)][0], i['value']))
        for w in data['words']:
            m = re.match(r'([A-Za-z_]\w*)', w['expr'] or '')
            if m and m.group(1) in self.labels and self.labels[m.group(1)][0] is not None:
                self.routine_entries.add((self.labels[m.group(1)][0], w['value']))
        for _, targets in self.past_table.values():
            self.routine_entries.update(t for t in targets if t)
        self.outside_entries = set(self.routine_entries)
        for (bank, v), names in self.label_at.items():
            if any(not n.startswith('loc_') for n in names):
                self.outside_entries.add((bank, v))
        for i in data['insns']:
            if i['mnem'] in BRANCH or i['bank'] is None:
                continue
            for name in re.findall(r'[A-Za-z_]\w*', i['expr'] or ''):
                if name in self.labels and self.labels[name][0] is not None:
                    lb = tuple(self.labels[name])
                    if not (i['mnem'] == 'JMP' and i['mode'] == 'abs' and lb[0] == i['bank']):
                        self.outside_entries.add(lb)
        for w in data['words']:
            for name in re.findall(r'[A-Za-z_]\w*', w['expr'] or ''):
                if name in self.labels and self.labels[name][0] is not None:
                    self.outside_entries.add(tuple(self.labels[name]))
        self.want = None                        # what the block being translated wants in a1 (see block_wants)
        self.cur_hoist = {}                     # pointers the block reads from rt_ptr_slots (see find_hoists)
        self.hoist_in, self.hoist_pre = {}, {}
        self.out = Out(self)
        self.pair_ends = set()                  # PLPs whose flags are on the 68000's stack (flag_pair)
        self.tables = {}                        # the jump tables' lines, by (bank, address) (dispatch)
        self.flags = None
        self.a0 = None                          # the absolute address lea'd into a0, while known
        self.p1 = None                          # the zero-page pointer a1 holds (page and low byte)
        self.reads_now = self.writes_now = frozenset()
        self.defined = set()
        self.live_now = frozenset()
        self.drop_pending = False
        self.marks = False                      # --marks: a comment before each 6502 instruction
        self.warnings = []
        self.entries = defaultdict(set)         # bank -> code addresses reachable indirectly

    def find_past_tables(self):
        """{(bank, table): (256 bytes, 128 targets)} for each inline jump
        table (JSR JumpTable_Dispatch): what the 6502 routine reads for
        each A, those past the table's end too, and the code it then jumps
        to ((bank, address), or None if that is none known). The game does
        call it so: the map's objects with $FF, for which the index wraps
        round and the address's high byte is the JSR's own operand's, $FE."""
        known = {tuple(l) for l in self.labels.values() if l[0] is not None}
        found = {}
        for bank in self.insns:
            for pc, i in self.insns[bank].items():
                if i['mnem'] != 'JSR' or i['value'] != DISPATCH:
                    continue
                table = pc + 3
                raw = []
                for y in range(256):            # (Y = 2A + 1, 2A + 2, from the byte before the table)
                    a = table - 1 + (y + 1 & 0xFF)
                    raw.append(self.prg[bank * 0x2000 + (a & 0x1FFF)]
                               if a & 0xE000 == table & 0xE000 else None)
                targets = []
                for n in range(0, 256, 2):
                    t = None
                    if raw[n] is not None and raw[n + 1] is not None:
                        v = raw[n] | raw[n + 1] << 8
                        tb = (63 if v >= 0xE000 else 62 if 0x8000 <= v < 0xA000 else
                              bank if v & 0xE000 == table & 0xE000 else None)
                        if tb is not None and v in self.insns[tb] and ((tb, v) in known or n == 254):
                            t = (tb, v)
                    targets.append(t)
                if targets[127] and targets[127] not in known:
                    known.add(targets[127])
                    self.labels[f'loc_{targets[127][0]:02d}_{targets[127][1]:04X}'] = list(targets[127])
                found[(bank, table)] = ([b or 0 for b in raw], targets)
        return found

    # -- operand helpers ----------------------------------------------------
    def sym_bank(self, insn):
        """The bank of the label an operand names (None: none, or varies)."""
        expr = insn['expr'] or ''
        m = re.match(r'[#<>(]*\s*(?:\.bank\()?([A-Za-z_][A-Za-z0-9_]*)', expr)
        if not m or m.group(1) not in self.labels:
            return None
        return self.labels[m.group(1)][0]

    def rom_bank(self, bank, insn, addr):
        if addr >= 0xE000:
            return 63
        if addr < 0xA000:
            return 62
        b = self.sym_bank(insn)
        if b is not None and b not in (62, 63):
            return b
        return None                              # the window's bank at run time

    def target_bank(self, bank, insn):
        """Bank of a JSR/JMP target."""
        v = insn['value']
        if v >= 0xE000:
            return 63
        if 0x8000 <= v < 0xA000:
            return 62
        b = self.sym_bank(insn)
        if b is not None:
            return b
        return bank if v // 0x2000 == self.base(bank) // 0x2000 else None

    def base(self, bank):
        if bank in FIXED:
            return FIXED[bank]
        insn = next(iter(self.insns[bank].values()), None) or next(iter(self.words[bank].values()), None)
        return (insn['pc'] if insn else 0xA000) & 0xE000

    # -- emitting -------------------------------------------------------------
    def emit(self, s, clobbers=True, takes_carry=False):
        """One 68000 line. Lazy C and V it would destroy are saved first when
        they may still be read (takes_carry: this line itself consumes the
        carry in X, so the instruction's own read of C does not count)."""
        if s.startswith('lea ') and s.endswith(',a0') and s == self.a0:
            return                              # a0 holds it already
        self.save_ccr_flags(s, takes_carry)
        self.out.append('\t' + s)

    @staticmethod
    def writes_x(s):
        return bool(X_WRITERS.match(s) or re.search(r',(ccr|sr)$', s))

    @staticmethod
    def keeps_ccr(s):
        return bool(CCR_KEEPERS.match(s))

    def save_ccr_flags(self, s, takes_carry=False):
        """Before line s: save C and V that s would destroy and are wanted."""
        st = self.flags
        if st is None or self.keeps_ccr(s):
            return
        if st['V'][0] == 'ccr' and self.wanted('V'):
            self.out.append('\tsvs d5')
            st['V'] = ('home',)
        c = st['C'][0]
        if self.wanted('C', takes_carry) and (c == 'cmpc' or (c in ('ccr', 'x') and self.writes_x(s))):
            self.carry_home()

    def carry_home(self):
        """The carry, held in the CCR's C or in X, to d6 ($FF set, $00 clear)."""
        st = self.flags
        if st['C'][0] in ('ccr', 'cmpc'):
            self.out.append('\t' + ('scc d6' if st['C'][1] else 'scs d6'))
        else:                                   # in X: d6 = 0 - 0 - X
            inv = st['C'][1]
            if st['V'][0] == 'ccr' and self.wanted('V'):
                self.out.append('\tsvs d5')
                st['V'] = ('home',)
            self.out.append('\tsubx.b d6,d6')
            if inv:
                self.out.append('\tnot.b d6')
        st['C'] = ('home',)

    def loses_pointer(self, s):
        """Whether 68000 line s may change a1 or the pointer a1 was made from."""
        m = re.match(r'(\w+)(?:\.[bwl])?\s*(.*)$', s)
        mn, ops = m.group(1), m.group(2)
        if mn in ('jsr', 'jbsr') and ops in KEEP_POINTER:
            return False
        if mn in ('jsr', 'jbsr', 'bsr', 'jmp', 'rts', 'rte'):
            return True
        if mn in ('cmp', 'cmpi', 'cmpa', 'tst', 'btst', 'pea') or mn.startswith('jb') or not ops:
            return False
        dest = re.split(r',(?![^()]*\))', ops)[-1]
        if dest in ('a1', '(a1)+', '-(a1)'):
            return True
        if re.fullmatch(r'[ad]\d|sp|ccr|sr', dest) or dest in ('(a5)', '-(a4)'):
            return False
        if re.fullmatch(r'\(.*\)\.[wl]', dest):         # an absolute address
            return dest in (ram_abs(self.p1), ram_abs(self.p1 + 1))
        r = self.store_range(dest)
        if r:                                   # indexed from a known base
            return r[0] <= self.p1 + 1 and self.p1 <= r[1]
        return True                             # through a register: could be anywhere

    def store_range(self, dest):
        """The NES RAM addresses (first, last) a store to dest can reach when
        dest is a known base indexed by X or Y (which are bytes), or None."""
        m = re.fullmatch(r'(-?\d+)\(a6,d[12]\.w\)', dest)
        if m:
            lo = 0x80 + int(m.group(1))
            return lo, lo + 255
        m = re.fullmatch(r'(-?\d+)?\(a0,d[12]\.w\)', dest)
        if m and self.a0:
            k = self.lea_key(self.a0)
            if k and k[0] == 'ram':
                lo = k[1] + int(m.group(1) or 0)
                return lo, lo + 255
        return None

    @staticmethod
    def lea_key(s):
        """Where `lea X,a0` (s) points: ('ram', NES address) or (ROM bank
        symbol, offset); None for other forms."""
        m = re.fullmatch(r'lea \(-0x([0-9A-F]+)\)\.w,a0', s)
        if m:
            return 'ram', 0x8000 - int(m.group(1), 16)
        m = re.fullmatch(r'lea \((prg\d\d)\+0x([0-9A-F]+)\)\.l,a0', s)
        if m:
            return m.group(1), int(m.group(2), 16)
        return None

    def indexed(self, lea, idx):
        """The operand for a table (lea: the `lea X,a0` for it) indexed by
        idx: through a0 as it is when it holds the same kind of base within
        a byte's displacement of X, else after the lea."""
        k, cur = self.lea_key(lea), self.a0 and self.lea_key(self.a0)
        if k and cur and k[0] == cur[0] and -128 <= k[1] - cur[1] <= 127:
            d = k[1] - cur[1]
            return f'{d}(a0,{idx}.w)' if d else f'(a0,{idx}.w)'
        self.emit(lea, clobbers=False)
        return f'(a0,{idx}.w)'

    @staticmethod
    def want_touched(w, zp):
        """Whether what a block wrote before using a pointer (w: its
        want_info) may have changed the pointer at zp."""
        if {ram_abs(zp), ram_abs(zp + 1)} & w['written']:
            return True
        return any(lo <= zp + 1 and zp <= hi for lo, hi in w.get('ranges', ()))

    def track(self, line):
        """What line leaves in the flags and a0."""
        s = line.strip()
        if line.startswith('|'):
            return
        if not line.startswith('\t'):
            self.a0 = None
            if not re.fullmatch(r'\d+:', s):
                self.p1 = None                  # a label: reached from elsewhere
            return
        if s.startswith(('.', '|')):
            return
        if self.want is not None:
            self.note_loss(s)
        if self.p1 is not None and self.loses_pointer(s):
            self.p1 = None
        if s.startswith('lea ') and s.endswith(',a0') and not re.search(r'\b[ad]\d\b|\bsp\b|pc\)', s[4:-3]):
            self.a0 = s
        elif re.search(r',a0$|\(a0\)\+|-\(a0\)|^(jsr|jbsr|bsr|jmp|rts)\b', s):
            self.a0 = None
        st = self.flags
        if st is None or self.keeps_ccr(s):
            return
        x = self.writes_x(s)
        if st['C'][0] == 'cmpc':
            st['C'] = ('lost',)
        elif st['C'][0] == 'ccr':
            st['C'] = ('lost',) if x else ('x', st['C'][1])
        elif st['C'][0] == 'x' and x:
            st['C'] = ('lost',)
        if st['V'][0] == 'ccr':
            st['V'] = ('lost',)
        if st['N'] == ('cmp',):
            st['N'] = st['Z'] = ('lost',)

    def define(self, flag, state):
        """The current 6502 instruction gives C or V a new value."""
        self.flags[flag] = state
        self.defined.add(flag)

    def wanted(self, flag, takes_carry=False):
        """Whether the value C or V has now may still be read: by the
        current instruction (unless this line is the one consuming it), or
        after it, unless the instruction gives the flag a new value."""
        if flag in self.defined:
            return flag in self.live_now
        if flag in self.writes_now:
            return flag in self.reads_now and not takes_carry
        return flag in self.live_now or (flag in self.reads_now and not takes_carry)

    def set_nz(self, reg):
        self.flags['N'] = self.flags['Z'] = ('reg', reg)

    def ccr_has_nz(self, reg):
        """Whether the last 68000 instruction emitted (Scc aside, which leaves
        the CCR alone) set N and Z from reg's low byte."""
        for line in reversed(self.out):
            s = line.strip()
            if line.startswith('|'):
                continue
            if not line.startswith('\t') or s.startswith(('jsr', 'jmp', 'bsr', 'jb', '.')):
                return False                  # a label, call or directive
            m = re.match(r's(cs|cc|vs|vc|ne|eq|t|f)\s+d\d$', s)
            if m:
                continue
            m = re.match(r'(move|add|sub|and|or|eor|addq|subq|addi|subi|andi|ori|eori|'
                         r'lsl|lsr|asl|asr|rol|ror|roxl|roxr|neg|not|clr|tst)\.b\s+(\S+)$', s)
            if not m:
                return False
            ops = m.group(2).split(',')
            if ops[-1] == reg:
                return True
            return m.group(1) == 'move' and ops[0] == reg and not ops[-1].startswith('a')
        return False

    def materialize(self, need='NZCV'):
        st = self.flags
        if 'V' in need:
            if st['V'][0] == 'ccr':
                self.out.append('\tsvs d5')
            elif st['V'][0] == 'const':
                self.out.append('\t' + ('st d5' if st['V'][1] else 'sf d5'))
            elif st['V'][0] == 'bit6':
                self.out.append(f'\tbtst #6,{st["V"][1]}')
                self.out.append('\tsne d5')
            st['V'] = ('home',)
        if 'C' in need:
            if st['C'][0] in ('ccr', 'x', 'cmpc'):
                self.carry_home()
            elif st['C'][0] == 'const':
                self.out.append('\t' + ('st d6' if st['C'][1] else 'sf d6'))
            elif st['C'][0] == 'lost':
                self.warnings.append(f'{self.where}: carry lost before the block ends')
            st['C'] = ('home',)
        if 'N' in need or 'Z' in need:
            n, z = st['N'], st['Z']
            if n[0] in ('cmp', 'lost') or z[0] in ('cmp', 'lost'):
                self.warnings.append(f'{self.where}: N/Z wanted after they were let go')
            if n == z and n[0] == 'reg' and n[1] != 'd7':
                self.out.append(f'\tmove.b {n[1]},d7')
            elif n[0] == 'bit' or z[0] == 'bit':
                # BIT left M in d7: N is right; Z needs A&M (one byte can't
                # hold both, so N is lost if Z is kept)
                if 'Z' in need and z[0] == 'bit':
                    self.out.append('\tand.b d0,d7')
                    if 'N' in need and n[0] == 'bit':
                        self.warnings.append(f'{self.where}: BIT flags N and Z both needed later')
            st['N'] = st['Z'] = ('reg', 'd7')

    # -- operands -------------------------------------------------------------
    def load(self, bank, insn, dest):
        """Emit code that puts the operand's byte into dest (a data register)."""
        m, v = insn['mode'], insn['value']
        if m == 'imm':
            self.emit(f'move.b #0x{v & 0xFF:02X},{dest}')
            return
        if m in ('zp', 'abs') and (v < 0x800 or 0x6000 <= v < 0x8000):
            self.emit(f'move.b {ram_abs(v)},{dest}')
            return
        if m == 'zpx':
            self.emit(f'move.b {v - 0x80}(a6,d1.w),{dest}')
            return
        if m == 'zpy':
            self.emit(f'move.b {v - 0x80}(a6,d2.w),{dest}')
            return
        if m in ('abx', 'aby') and (v < 0x800 or 0x6000 <= v < 0x8000):
            ea = self.indexed(f'lea {ram_abs(v)},a0', 'd1' if m == 'abx' else 'd2')
            self.emit(f'move.b {ea},{dest}')
            return
        if m in ('abs', 'abx', 'aby') and HW_LO <= v <= HW_HI:
            if m == 'abs' and v == 0x2002:
                # (inline: the VBlank flag and the write latch cleared)
                self.emit('move.b (ppu_status+1).w,d3')
                self.emit('andi.b #0x7F,(ppu_status+1).w')
                self.emit('clr.w (ppu_toggle).w')
            elif m == 'abs':
                self.emit(f'jsr rt_read_{v:04X}', clobbers=True)
            else:
                self.emit(f'move.w #0x{v:04X},d4')
                self.emit(f'add.w {"d1" if m == "abx" else "d2"},d4')
                self.emit('jsr rt_read_indexed')
            if dest != 'd3':
                self.emit(f'move.b d3,{dest}')
            return
        if m in ('abs', 'abx', 'aby') and v >= 0x8000:
            rb = self.rom_bank(bank, insn, v)
            idx = {'abs': None, 'abx': 'd1', 'aby': 'd2'}[m]
            nxt = (v & 0xE000) + 0x2000
            if idx and nxt <= 0xE000 and v + 255 >= nxt:
                # a table near a window's end, read past it: the index decides
                # which bank (ExtraObj_SharedData1 is bank 62's last byte at
                # $9FFF, read with Y from 1, so from the $A000 window's bank)
                t = nxt - v
                self.emit(f'cmpi.b #0x{t:02X},{idx}')
                self.emit('jbcc 8f')
                if rb is not None:
                    self.emit(f'lea (prg{rb:02d}+0x{v - (FIXED.get(rb) or (v & 0xE000)):X}).l,a0', clobbers=False)
                else:
                    self.emit(f'movea.l (rt_win_{v & 0xE000:04X}).w,a0', clobbers=False)
                    self.emit(f'lea 0x{v & 0x1FFF:X}(a0),a0', clobbers=False)
                self.emit('jbra 9f')
                self.out.append('8:')
                if nxt == 0xE000:
                    self.emit(f'lea (prg63-0x{t:X}).l,a0', clobbers=False)
                else:
                    self.emit(f'movea.l (rt_win_{nxt:04X}).w,a0', clobbers=False)
                    self.emit(f'lea -0x{t:X}(a0),a0', clobbers=False)
                self.out.append('9:')
                self.emit(f'move.b (a0,{idx}.w),{dest}')
                self.warnings.append(f'{self.where}: indexed read past the ${nxt:04X} window edge')
                return
            if rb is not None:
                addr = f'prg{rb:02d}+0x{v - (FIXED.get(rb) or (v & 0xE000)):X}'
                if idx is None:
                    self.emit(f'move.b ({addr}).l,{dest}')
                else:
                    ea = self.indexed(f'lea ({addr}).l,a0', idx)
                    self.emit(f'move.b {ea},{dest}')
            else:
                win = v & 0xE000
                self.emit(f'movea.l (rt_win_{win:04X}).w,a0', clobbers=False)
                off = v - win
                if idx is None:
                    self.emit(f'move.b 0x{off:X}(a0),{dest}')
                else:
                    self.emit(f'lea 0x{off:X}(a0),a0', clobbers=False)
                    self.emit(f'move.b (a0,{idx}.w),{dest}')
            return
        if m == 'izy':
            self.pointer(v)
            self.emit(f'move.b (a1,d2.w),{dest}')
            return
        if m == 'izx':
            self.emit(f'move.b {v - 0x80}(a6,d1.w),d3')
            self.emit('ext.w d3')
            self.warnings.append(f'{self.where}: (zp,X) used')
            self.emit('jsr rt_izx_pointer')
            self.emit(f'move.b (a0),{dest}')
            return
        raise ValueError(f'{self.where}: cannot read {m} ${v:04X}')

    def pointer(self, zp):
        """a1: where the pointer at zp points, for (zp),Y as (a1,d2.w) (a
        page's next one follows it, as the page table has them). a1 keeps
        it until something may change it (see track)."""
        slot = self.cur_hoist.get(zp)
        if self.want is not None:
            if slot is not None:
                self.want['lost'] = True        # (it comes from its slot)
            elif not self.want_touched(self.want, zp):
                self.want['zp'] = zp
            self.want = None
        if self.p1 != zp:
            if slot is not None:
                self.emit(f'movea.l (rt_ptr_slots+{4 * slot}).w,a1')
                self.p1 = zp
            else:
                self.load_pointer(zp)

    def find_hoists(self, bank, insns, blocks, block_of, succ, preds):
        """Loops that read through more than one pointer, so that a1 cannot
        keep them all: those of their pointers the loop cannot change are
        worked out once, before it, into rt_ptr_slots, and read from there
        in it (see pointer). A loop here is the blocks from a branch's
        target back to the branch, entered only at the first, from one block
        that runs on into it; with no call, jump or return in it, nothing
        written to a bank register or through a pointer, and every write to
        RAM at a known address or from a known base. Sets self.hoist_in
        (block: {zp: slot}) and self.hoist_pre (block: [(zp, slot)])."""
        self.hoist_in, self.hoist_pre = {}, {}
        starts = [b[0] for b in blocks]
        index = {b: k for k, b in enumerate(starts)}
        taken = set()
        for b in blocks:
            last = insns[b[-1]]
            if last['mnem'] not in BRANCH or last['value'] not in index:
                continue
            h = last['value']
            if h > b[0] or h in taken:
                continue
            body = starts[index[h]:index[b[0]] + 1]
            inside = set(body)
            if inside & taken:
                continue
            outside_preds = [p for p in preds.get(h, ()) if p not in inside]
            if len(outside_preds) != 1 or h in self.outside:
                continue
            pre = outside_preds[0]
            pre_last = insns[blocks[index[pre]][-1]]
            if pre_last['mnem'] in BRANCH or pre_last['mnem'] in ('JMP', 'RTS', 'RTI', 'BRK', 'JSR') \
                    or pre_last['pc'] + pre_last['size'] != h or (bank, pre) in NATIVE \
                    or self.fill_loop(insns, pre) or self.delay_loop(insns, pre):
                continue
            if any(x in self.outside or any(p not in inside for p in preds.get(x, ())) for x in body[1:]):
                continue
            used, written, ok = [], [], True
            for x in body:
                for pc in blocks[index[x]]:
                    i = insns[pc]
                    mn, m, v = i['mnem'], i['mode'], i['value']
                    if mn in ('JSR', 'JMP', 'RTS', 'RTI', 'BRK', 'PLP', 'TXS'):
                        ok = False
                    if m == 'izy' and v not in used:
                        used.append(v)
                    stores = mn in ('STA', 'STX', 'STY') or (
                        mn in ('INC', 'DEC', 'ASL', 'LSR', 'ROL', 'ROR') and m != 'acc')
                    if mn == 'PHA' or mn == 'PHP':
                        written.append((0x100, 0x1FF))
                    if not stores:
                        continue
                    if m in ('zp', 'abs'):
                        if v >= 0x8000:
                            ok = False
                        elif v < 0x800 or 0x6000 <= v < 0x8000:
                            written.append((v, v))
                    elif m in ('zpx', 'zpy'):
                        written.append((v, v + 255))
                    elif m in ('abx', 'aby') and (v < 0x800 or 0x6000 <= v < 0x8000):
                        written.append((v, v + 255))
                    elif m in ('abx', 'aby') and HW_LO <= v <= HW_HI:
                        pass
                    else:
                        ok = False              # through a pointer, or to ROM
            if not ok or len(used) < 2:
                continue
            keep = [zp for zp in used if not any(lo <= zp + 1 and zp <= hi for lo, hi in written)]
            if not keep:
                continue
            slots = {zp: k for k, zp in enumerate(keep[:4])}
            for x in body:
                self.hoist_in[x] = slots
            self.hoist_pre[pre] = sorted(slots.items(), key=lambda t: t[1])
            taken |= inside

    def static_select(self):
        """The MMC3 register (0-7) a $8001 write at self.pc goes to, if
        this block selected it with a constant: the last $8000 write before
        it in the block stored a register last loaded with an immediate (and
        nothing called out in between)."""
        insns = self.cur_insns
        pcs = []
        x = self.block_of[self.cur_pc]
        while x < self.cur_pc and x in insns:
            pcs.append(x)
            x += insns[x]['size']
        sel_reg = None
        for x in reversed(pcs):
            i = insns[x]
            if i['mnem'] in ('JSR', 'BRK', 'RTI', 'RTS', 'JMP'):
                return None
            if sel_reg is None:
                if i['mnem'] in ('STA', 'STX', 'STY') and i['mode'] == 'abs' and \
                        (i['value'] & 0xE001) == 0x8000:
                    sel_reg = i['mnem'][2]
                continue
            if sel_reg in WRITES_REG.get(i['mnem'], ''):
                if i['mnem'] == 'LD' + sel_reg and i['mode'] == 'imm':
                    return i['value'] & 7
                return None
        return None

    def flag_pair(self, pc):
        """Whether the PHP at pc has its PLP further on in its block, with
        nothing in between that uses the 6502's stack or the I flag: the
        flags then stay on the 68000's stack (the 6502's gets no byte, only
        its room). The PLP's address is noted in pair_ends."""
        x = pc + 1
        while x in self.cur_insns and self.block_of.get(x) == self.block_of[pc]:
            mn = self.cur_insns[x]['mnem']
            if mn == 'PLP':
                self.pair_ends.add(x)
                return True
            if mn in BRANCH or mn in ('JSR', 'JMP', 'RTS', 'RTI', 'BRK', 'PHA', 'PLA', 'PHP',
                                      'TXS', 'TSX', 'SEI', 'CLI'):
                return False
            x += self.cur_insns[x]['size']
        return False

    def load_pointer(self, zp):
        self.emit('moveq #0,d3')
        self.emit(f'move.b {ram_abs(zp + 1)},d3')
        self.emit('add.w d3,d3')
        self.emit('add.w d3,d3')
        self.emit('movea.l (a3,d3.w),a1')
        # (the page table may be behind a bank switch: then rt_fix_pages
        # finds the right one and reads it; checked after reading, so an
        # interrupt between the two cannot leave the entry wrong)
        self.emit('tst.w (rt_pages_dirty).w')
        self.emit('jbeq 1f')
        self.emit('jsr rt_fix_pages')
        self.out.append('1:')
        self.emit('moveq #0,d3')
        self.emit(f'move.b {ram_abs(zp)},d3')
        self.emit('adda.w d3,a1')
        self.p1 = zp

    def note_loss(self, s):
        """While a block has not used a pointer yet: whether line s ends
        what can be said of the one it will use (a call, or a store through
        a register), or which absolute address it writes."""
        m = re.match(r'(\w+)(?:\.[bwl])?\s*(.*)$', s)
        mn, ops = m.group(1), m.group(2)
        if mn in ('jsr', 'jbsr') and ops in KEEP_POINTER:
            return
        if mn in ('jsr', 'jbsr', 'bsr', 'jmp', 'rts', 'rte'):
            self.want['lost'] = True
            self.want = None
            return
        if mn in ('cmp', 'cmpi', 'cmpa', 'tst', 'btst', 'pea') or mn.startswith('jb') or not ops:
            return
        dest = re.split(r',(?![^()]*\))', ops)[-1]
        if re.fullmatch(r'[ad]\d|sp|ccr|sr', dest) or dest in ('(a5)', '-(a4)', 'a1'):
            return
        if re.fullmatch(r'\(.*\)\.[wl]', dest):
            self.want['written'].add(dest)
            return
        r = self.store_range(dest)
        if r:
            self.want.setdefault('ranges', []).append(r)
            return
        self.want['lost'] = True
        self.want = None

    def store(self, bank, insn, src):
        m, v = insn['mode'], insn['value']
        if m in ('zp', 'abs') and (v < 0x800 or 0x6000 <= v < 0x8000):
            self.emit(f'move.b {src},{ram_abs(v)}')
            return
        if m == 'zpx':
            self.emit(f'move.b {src},{v - 0x80}(a6,d1.w)')
            return
        if m == 'zpy':
            self.emit(f'move.b {src},{v - 0x80}(a6,d2.w)')
            return
        if m in ('abx', 'aby') and (v < 0x800 or 0x6000 <= v < 0x8000):
            ea = self.indexed(f'lea {ram_abs(v)},a0', 'd1' if m == 'abx' else 'd2')
            self.emit(f'move.b {src},{ea}')
            return
        if m in ('abs', 'abx', 'aby') and (HW_LO <= v <= HW_HI or v >= 0x8000):
            if m != 'abs':
                if v >= 0x8000:
                    self.warnings.append(f'{self.where}: indexed write to ROM ${v:04X}')
                    return
                self.emit(f'move.b {src},d3')
                self.emit(f'move.w #0x{v:04X},d4')
                self.emit(f'add.w {"d1" if m == "abx" else "d2"},d4')
                self.emit('jsr rt_write_indexed')
                return
            if v == 0x2007:
                # the PPU's data port, inline: a5 is where the byte goes and
                # a2 the step, while ppu_wleft says the cache still holds
                self.emit('subq.w #1,(ppu_wleft).w')
                self.emit('jbpl 1f')
                self.emit('jsr rt_ppu_refill')
                self.out.append('1:')
                self.emit(f'move.b {src},(a5)')
                self.emit('adda.l a2,a5')
                return
            reg = f'{v:04X}' if v < 0x8000 else f'mmc3_{(v & 0xE000) | (v & 1):04X}'
            if reg == 'mmc3_8001' and m == 'abs':
                sel = self.static_select()
                if sel is not None and sel < 6:
                    # a CHR bank, with the select known: only kept (for drawing)
                    self.emit(f'move.b {src},(mmc3_regs+{sel}).w')
                    return
                if sel is not None:
                    # a PRG bank, with the select known: unless it is the
                    # one there, R6 ($C000) or R7 ($A000) switched
                    self.emit(f'cmp.b (mmc3_regs+{sel}).w,{src}')
                    self.emit('jbeq 1f')
                    if src != 'd3':
                        self.emit(f'move.b {src},d3')
                    self.emit(f'jsr rt_map_r{sel}')
                    self.out.append('1:')
                    return
            if reg in HW_STORE:
                # (registers that only keep the value, inline; None: ignored)
                if HW_STORE[reg]:
                    self.emit(f'move.b {src},({HW_STORE[reg]}).w')
                return
            if src != 'd3':
                self.emit(f'move.b {src},d3')
            self.emit(f'jsr rt_write_{reg}')
            return
        if m == 'izy':
            self.pointer(v)
            self.emit(f'move.b {src},(a1,d2.w)')
            return
        raise ValueError(f'{self.where}: cannot write {m} ${v:04X}')

    def rmw(self, bank, insn, op):
        """INC/DEC/ASL/LSR/ROL/ROR on memory: value through d3 (d4 is the
        carry's scratch register)."""
        if op in ('INC', 'DEC') and self.step_in_place(bank, insn, op):
            return
        self.load(bank, insn, 'd3')
        self.shift_or_step(op, 'd3')
        self.store(bank, insn, 'd3')

    def step_in_place(self, bank, insn, op):
        """INC/DEC of RAM as one 68000 instruction on the byte itself, when
        nothing reads N and Z after it, or only the branch that follows
        does (which then goes by the CCR). False: not done."""
        m, v = insn['mode'], insn['value']
        ram = v < 0x800 or 0x6000 <= v < 0x8000
        nxt_pc = self.cur_pc + insn['size']
        nxt = self.insns[bank].get(nxt_pc)
        if not ({'N', 'Z'} & self.live_now):
            by_ccr = False
        elif nxt and nxt['mnem'] in BRANCH and BRANCH[nxt['mnem']][0] in 'NZ' and \
                nxt_pc not in self.starts and not ({'N', 'Z'} & self.live_at[nxt_pc]) and \
                self.flags['V'][0] != 'bit6':
            by_ccr = True
        else:
            return False
        if m in ('zp', 'abs') and ram:
            ea = ram_abs(v)
        elif m == 'zpx':
            ea = f'{v - 0x80}(a6,d1.w)'
        elif m == 'abx' and ram:
            ea = self.indexed(f'lea {ram_abs(v)},a0', 'd1')
        else:
            return False
        self.emit(f'{"addq" if op == "INC" else "subq"}.b #1,{ea}')
        self.flags['N'] = self.flags['Z'] = ('cmp',) if by_ccr else ('lost',)
        return True

    def shift_or_step(self, op, r):
        nz = 'N' in self.live_now or 'Z' in self.live_now
        if op in ('INC', 'DEC'):
            self.emit(f'{"addq" if op == "INC" else "subq"}.b #1,{r}')
        elif op in ('ROL', 'ROR'):
            self.carry_to_x()
            self.emit(f'{"roxl" if op == "ROL" else "roxr"}.b #1,{r}', takes_carry=True)
            self.define('C', ('ccr', False))
        else:
            self.emit(f'{"lsl" if op == "ASL" else "lsr"}.b #1,{r}')
            self.define('C', ('ccr', False))
        if r in ('d0', 'd1', 'd2'):
            self.set_nz(r)
        elif nz:
            self.emit(f'move.b {r},d7')
            self.set_nz('d7')
        else:
            self.flags['N'] = self.flags['Z'] = ('lost',)

    def carry_to_x(self, invert=False):
        """Put the 6502 carry (or its inverse, for SBC) into the 68000 X flag."""
        c = self.flags['C']
        if c[0] in ('ccr', 'x') and c[1] == invert:
            return                              # X holds it already
        if c[0] == 'const':
            bit = c[1] ^ invert
            self.emit('ori #0x10,ccr' if bit else 'andi #0xEF,ccr')
            return
        if c[0] in ('ccr', 'x', 'cmpc'):
            self.carry_home()
        if self.flags['C'][0] == 'lost':
            self.warnings.append(f'{self.where}: carry read after it was lost')
        self.emit('move.b d6,d4')
        if invert:
            self.emit('not.b d4')
        self.emit('add.b d4,d4')

    # -- one bank ----------------------------------------------------------
    def translate_bank(self, bank):
        insns = self.insns[bank]
        if not insns:
            return
        self.pair_ends = set()
        pcs = sorted(insns)
        # blocks: starts at labels, branch targets and after control transfers
        starts = set()
        for pc in pcs:
            i = insns[pc]
            if (bank, pc) in self.label_at:
                starts.add(pc)
            if i['mode'] == 'rel':
                starts.add(i['value'])
                starts.add(pc + 2)
            if i['mnem'] in ('JMP', 'RTS', 'RTI', 'BRK', 'JSR'):
                starts.add(pc + i['size'])
        # flag liveness: blocks, their successors in this bank, and backward
        # dataflow (a JSR defines every flag: the callee's RTS brings them all
        # home; an RTS, RTI or jump elsewhere uses every flag)
        order = pcs
        block_of = {}
        blocks = []
        for pc in order:
            if pc in starts or not blocks:
                blocks.append([pc])
            else:
                blocks[-1].append(pc)
            block_of[pc] = blocks[-1][0]
        ALL = frozenset('NZCV')
        succ = {}
        for b in blocks:
            last = insns[b[-1]]
            nxt = b[-1] + last['size']
            ss, exits = [], False
            mn = last['mnem']
            if mn in BRANCH:
                t = last['value']
                if t in insns:
                    ss.append(t)
                else:
                    exits = True
            if mn == 'JMP' and last['mode'] == 'abs' and last['value'] in insns and \
                    self.target_bank(bank, last) == bank:
                ss.append(last['value'])
            elif mn in ('JMP', 'RTS', 'RTI', 'BRK'):
                exits = True
            elif mn == 'JSR' and last['value'] == DISPATCH:
                exits = True
            elif nxt in insns:
                ss.append(nxt)
            else:
                exits = True
            succ[b[0]] = (ss, exits)
        live_in = {b[0]: frozenset() for b in blocks}
        live_out = {}
        changed = True
        while changed:
            changed = False
            for b in reversed(blocks):
                ss, exits = succ[b[0]]
                out = set(ALL) if exits else set()
                for t in ss:
                    out |= live_in[block_of[t]] if t in block_of else ALL
                live_out[b[0]] = frozenset(out)
                live = set(out)
                for pc in reversed(b):
                    i = insns[pc]
                    if i['mnem'] == 'JSR':
                        live = set(ALL)          # the callee may read any flag
                        continue
                    live -= set(WRITES.get(i['mnem'], ''))
                    live |= set(READS.get(i['mnem'], ''))
                    if i['mnem'] in BRANCH:
                        live.add(BRANCH[i['mnem']][0])
                    if i['mnem'] in ('RTS', 'RTI', 'PHP'):
                        live |= ALL
                if frozenset(live) != live_in[b[0]]:
                    live_in[b[0]] = frozenset(live)
                    changed = True
        # live after each instruction
        live_at = {}
        for b in blocks:
            live = set(live_out[b[0]])
            for pc in reversed(b):
                live_at[pc] = frozenset(live)
                i = insns[pc]
                if i['mnem'] == 'JSR':
                    live = set(ALL)
                    continue
                live -= set(WRITES.get(i['mnem'], ''))
                live |= set(READS.get(i['mnem'], ''))
                if i['mnem'] in BRANCH:
                    live.add(BRANCH[i['mnem']][0])
                if i['mnem'] in ('RTS', 'RTI', 'PHP'):
                    live |= ALL
        self.live_out = live_out
        self.live_at = live_at
        self.starts = starts
        # 6502 stack depth at each instruction (pushes since the routine began)
        depth = self.stack_depths(bank, pcs, insns, starts)
        self.out.append(f'\n| ---- bank {bank} ----')
        self.out.append(f'\t.section .text.b{bank:02d},"ax"')
        # a1 keeps a (zp),Y pointer; where a block's predecessors all
        # leave the same one there, the block starts with it (found by
        # translating again until that settles; blocks that can be entered
        # from elsewhere start with none)
        preds = defaultdict(list)
        for b in blocks:
            for t in succ[b[0]][0]:
                if t in block_of:
                    preds[block_of[t]].append(b[0])
        self.outside = {pc for pc in pcs if (bank, pc) in self.outside_entries}
        self.preds = preds
        self.find_hoists(bank, insns, blocks, block_of, succ, preds)
        n_out, n_warn = len(self.out), len(self.warnings)
        self.succ = succ
        before = {}
        self.wants = {}
        for attempt in range(12):
            exits, used = self.emit_bank(bank, pcs, insns, starts, live_at, live_out, block_of, depth, before)
            wants, self.wants = self.wants, self.block_wants()
            if attempt and wants == self.wants and exits == before and \
                    all(self.common_exit(pc, exits) == p for pc, p in used.items()):
                return                          # every block began with what its predecessors left
                                                # (and the pass knew what each block would use and
                                                # leave, for loading ahead of a loop)
            del self.out[n_out:]
            del self.warnings[n_warn:]
            before = exits
        # (it did not settle: nothing kept from block to block)
        self.wants = {}
        self.emit_bank(bank, pcs, insns, starts, live_at, live_out, block_of, depth, None)

    def block_wants(self):
        """The pointer each block uses before anything may change it, either
        itself or (using none) in a block it goes on to: where those differ,
        the one a branch back (a loop) leads to."""
        info = self.want_info
        wants = {b: w['zp'] for b, w in info.items() if w.get('zp') is not None}
        changed = True
        while changed:
            changed = False
            for b, w in info.items():
                if b in wants or w.get('lost') or w.get('zp') is not None or not w.get('done'):
                    continue
                nexts = {wants.get(t) for t in self.succ[b][0]} - {None}
                if len(nexts) > 1:
                    nexts = {wants.get(t) for t in self.succ[b][0] if t <= b} - {None}
                if len(nexts) == 1:
                    zp = nexts.pop()
                    if zp is not None and not self.want_touched(w, zp):
                        wants[b] = zp
                        changed = True
        return wants

    def preload(self, nxt, block, before, exits):
        """At the end of a block that runs on into nxt: load the pointer nxt
        uses when every other way into it already brings it (a loop's
        first time round)."""
        zp = self.wants.get(nxt)
        if zp is None or self.p1 == zp or nxt in self.outside:
            return
        known = {**before, **exits}
        others = [p for p in self.preds.get(nxt, ()) if p != block]
        if others and all(known.get(p) == zp for p in others):
            self.load_pointer(zp)

    def common_exit(self, pc, exits):
        """The pointer every predecessor of block pc leaves in a1 (or None)."""
        ps = self.preds.get(pc)
        if not ps or pc in self.outside:
            return None
        vals = {exits.get(p) for p in ps}
        return vals.pop() if len(vals) == 1 else None

    def emit_bank(self, bank, pcs, insns, starts, live_at, live_out, block_of, depth, before):
        """Translate the bank's code once. A block begins with a1 holding
        what all its predecessors leave there: as this pass left it for
        those already done, as the pass before did for the rest (before;
        None: nothing is kept). Returns where each block leaves a1 and what
        each block began with."""
        exits, used = {}, {}
        self.want_info = {}
        self.want = None
        self.p1 = self.a0 = None
        self.flags = None
        pending_rts_jump = 0
        skip = set()
        for pc in pcs:
            i = insns[pc]
            if pc in skip:
                continue
            self.where = f'bank {bank} ${pc:04X}'
            self.cur_pc, self.cur_insns, self.block_of = pc, insns, block_of
            if pc in starts:
                self.cur_hoist = self.hoist_in.get(pc, {})
            if pc in starts or self.flags is None:
                self.flags = {f: ('home',) for f in 'NZCV'}
                self.out.append(f'\t.globl {lab(bank, pc)}')     # (relax keeps those the runtime names)
                self.out.append(f'{lab(bank, pc)}:')
                if (bank, pc) in WAIT_LOOPS:
                    self.out.append('\t.ifdef LOCKSTEP')
                    self.out.append('\tjsr rt_held_nmi')
                    self.out.append('\t.else')
                    self.out.append('\taddq.l #1,(rt_idle_spins).l')   # (time to spare, for measuring)
                    self.out.append('\t.endif')
                    # the drawing left for when the game has time (render.s),
                    # unless the frame it waits for has come. In this order:
                    # VBlank sets both, so if it comes between the two tests
                    # the first has already said no
                    self.out.append('\ttst.w (ren_idle_due).w')
                    self.out.append('\tjbeq 1f')
                    self.out.append(f'\ttst.b {ram_abs(0x10)}')
                    self.out.append('\tjbmi 1f')
                    self.out.append('\tjsr ren_idle')
                    self.out.append('1:')
                self.p1 = None
                if pc in starts and before is not None:
                    self.p1 = self.common_exit(pc, {**before, **exits})
                    used[pc] = self.p1
                if pc in starts:
                    self.want = self.want_info[pc] = {'written': set()}
            nxt = pc + i['size']
            self.live_now = live_at[pc]
            self.writes_now = frozenset(WRITES.get(i['mnem'], ''))
            self.defined = set()
            self.reads_now = frozenset(READS.get(i['mnem'], '')) | (
                frozenset(BRANCH[i['mnem']][0]) if i['mnem'] in BRANCH else frozenset())
            self.block_live_out = live_out[block_of[pc]]
            ends = nxt in starts or nxt not in insns or i['mnem'] in ('JMP', 'RTS', 'RTI', 'BRK')
            loop = self.delay_loop(insns, pc) if pc in starts else None
            fill = self.fill_loop(insns, pc) if pc in starts else None
            if fill:
                # STA $2007, DEX or DEY, BNE back: the runtime writes A
                # X or Y times (0: 256)
                reg = fill
                skip.update(range(pc + 1, pc + 6))
                self.emit('moveq #0,d3')
                self.emit(f'move.b {reg},d3')
                self.emit('jbne 1f')
                self.emit('move.w #256,d3')
                self.out.append('1:')
                self.emit('jsr rt_ppu_fill')
                self.emit(f'moveq #0,{reg}')
                self.set_nz(reg)
                self.materialize(''.join(sorted(live_out[block_of[pc]])))
                if before is not None and pc + 6 in starts:
                    self.preload(pc + 6, block_of[pc], before, exits)
                self.want_info.setdefault(block_of[pc], {'written': set()})['done'] = True
                self.want = None
                exits[block_of[pc]] = self.p1
                continue
            if (bank, pc) in NATIVE:
                self.emit(f'jmp {NATIVE[(bank, pc)]}')    # the runtime does it natively
                self.flags = None
                continue
            if loop:
                # a delay loop (NOPs, DEX or DEY, back while not zero or not
                # negative) only spends NES time: the register's last value
                end, reg, kind = loop
                skip.update(range(pc + 1, end))
                if kind == 'BNE':
                    self.emit(f'moveq #0,{reg}')
                else:                           # BPL: to $FF, or one less if that is negative
                    self.emit(f'subq.b #1,{reg}')
                    self.emit('jbmi 1f')
                    self.emit(f'st {reg}')
                    self.out.append('1:')
                self.set_nz(reg)
                self.materialize(''.join(sorted(live_out[block_of[pc]])))
                exits[block_of[pc]] = self.p1
                continue
            if ends and i['mnem'] == 'JMP':
                exits[block_of[pc]] = self.p1     # (as the jump leaves)
            try:
                if self.marks:
                    self.out.append(f'|@{bank}:{pc:04X}')
                self.translate(bank, pc, i, depth.get(pc, 0))
            except ValueError as e:
                self.warnings.append(str(e))
                self.out.append(f'\tjsr rt_crash  | {e}')
            if ends and i['mnem'] not in ('JMP', 'RTS', 'RTI', 'BRK') and i['mnem'] not in BRANCH:
                if i['mnem'] == 'JSR' and i['value'] == DISPATCH:
                    continue
                self.materialize(''.join(sorted(live_out[block_of[pc]])))
                for zp, slot in self.hoist_pre.get(block_of[pc], ()):
                    # (a loop's pointers it cannot change, worked out once)
                    self.load_pointer(zp)
                    self.emit(f'move.l a1,(rt_ptr_slots+{4 * slot}).w')
                if before is not None and nxt in starts:
                    self.preload(nxt, block_of[pc], before, exits)
            if ends:
                self.want_info.setdefault(block_of[pc], {'written': set(), 'lost': True})['done'] = True
                self.want = None
            if ends and i['mnem'] != 'JMP':
                exits[block_of[pc]] = self.p1
        return exits, used

    @staticmethod
    def fill_loop(insns, pc):
        """The register counted if a PPU fill loop starts at pc."""
        i = insns.get(pc)
        if not (i and i['mnem'] == 'STA' and i['mode'] == 'abs' and i['value'] == 0x2007):
            return None
        d, b = insns.get(pc + 3), insns.get(pc + 4)
        if d and b and d['mnem'] in ('DEX', 'DEY') and b['mnem'] == 'BNE' and b['value'] == pc:
            return REG[d['mnem'][2]]
        return None

    @staticmethod
    def delay_loop(insns, pc):
        """(end, register, branch) if a delay loop starts at pc."""
        k = pc
        while k in insns and insns[k]['mnem'] == 'NOP':
            k += 1
        if k in insns and insns[k]['mnem'] in ('DEX', 'DEY') and k + 1 in insns and \
                insns[k + 1]['mnem'] in ('BNE', 'BPL') and insns[k + 1]['value'] == pc:
            return k + 3, REG[insns[k]['mnem'][2]], insns[k + 1]['mnem']
        return None

    def stack_depths(self, bank, pcs, insns, starts):
        """Bytes pushed on the 6502 stack since the routine began, at each
        instruction, followed along branches from each label (depth 0)."""
        depth = {}
        seen = set()
        firsts = [pc for pc in pcs if (bank, pc) in self.routine_entries]
        rest = [pc for pc in pcs if (bank, pc) in self.label_at and (bank, pc) not in self.routine_entries]
        for seeds in (firsts, rest):
            todo = [(pc, 0) for pc in seeds if pc not in depth]
            self._walk_depth(bank, insns, todo, depth, seen)
        return depth

    def _walk_depth(self, bank, insns, todo, depth, seen):
        while todo:
            pc, d = todo.pop()
            while pc in insns and (pc, d) not in seen:
                seen.add((pc, d))
                if pc in depth and depth[pc] != d:
                    if (bank, pc) not in self.label_at:
                        self.warnings.append(f'bank {bank} ${pc:04X}: stack depth {depth[pc]} or {d}')
                    break
                depth[pc] = d
                i = insns[pc]
                mn = i['mnem']
                if mn in ('PHA', 'PHP'):
                    d += 1
                elif mn in ('PLA', 'PLP'):
                    d -= 1
                if mn == 'JSR' and i['value'] == DISPATCH:
                    break
                if i['mode'] == 'rel':
                    todo.append((i['value'], d))
                if mn in ('JMP', 'RTS', 'RTI', 'BRK'):
                    if mn == 'JMP' and i['mode'] == 'abs' and i['value'] in insns:
                        todo.append((i['value'], d))
                    break
                pc += i['size']

    def branch(self, bank, insn):
        flag, want = BRANCH[insn['mnem']]
        target = lab(bank, insn['value'])
        st = self.flags
        n_moves = ({'N', 'Z'} & self.block_live_out) and not (
            st['N'] == st['Z'] and st['N'][0] == 'reg' and st['N'][1] == 'd7')
        if flag == 'C' and st['C'][0] in ('ccr', 'cmpc') and 'C' not in self.block_live_out and not n_moves:
            # the carry is still the CCR's C (CMP, SBC, shifts...): branch on it
            self.materialize(''.join(sorted(self.block_live_out)))
            set_when = want ^ st['C'][1]
            self.out.append(f'\t{"jbcs" if set_when else "jbcc"} {target}')
            return
        if flag == 'C' and st['C'][0] == 'x' and 'C' not in self.block_live_out and not n_moves:
            # subx.b d6,d6 leaves 0 - X in d6, so N is X
            inv = st['C'][1]
            self.materialize(''.join(sorted(self.block_live_out)))
            self.out.append('\tsubx.b d6,d6')
            self.out.append(f'\t{"jbmi" if want ^ inv else "jbpl"} {target}')
            return
        if flag in 'NZ' and st[flag] == ('cmp',):
            self.materialize(''.join(sorted(self.block_live_out - {'N', 'Z'})))
            cc = {('N', 0): 'jbpl', ('N', 1): 'jbmi', ('Z', 0): 'jbne', ('Z', 1): 'jbeq'}[(flag, want)]
            self.out.append(f'\t{cc} {target}')
            return
        # the flags read after the branch (either way) go home first; the
        # one tested is tested where it is
        if flag in 'NZ' and self.flags[flag][0] != 'bit':
            self.materialize(''.join(sorted(self.block_live_out)))
        else:                                 # C and V are tested at home
            self.materialize(''.join(sorted(self.block_live_out | {flag})))
        src = self.flags[flag]
        if flag in 'NZ':
            if src[0] == 'bit' and flag == 'Z':
                self.out.append('\tmove.b d0,d4')
                self.out.append('\tand.b d7,d4')
            else:
                reg = src[1] if src[0] == 'reg' else 'd7'
                if not self.ccr_has_nz(reg):
                    self.out.append(f'\ttst.b {reg}')
            cc = {('N', 0): 'jbpl', ('N', 1): 'jbmi', ('Z', 0): 'jbne', ('Z', 1): 'jbeq'}[(flag, want)]
            self.out.append(f'\t{cc} {target}')
            return
        if src[0] == 'const':
            if src[1] == want:
                self.out.append(f'\tjbra {target}')
            return
        reg = 'd6' if flag == 'C' else 'd5'
        self.out.append(f'\ttst.b {reg}')
        self.out.append(f'\t{"jbne" if want else "jbeq"} {target}')

    def translate(self, bank, pc, i, depth):
        mn, m, v = i['mnem'], i['mode'], i['value']
        st = self.flags
        if mn in BRANCH:
            self.branch(bank, i)
            return
        if mn in ('LDA', 'LDX', 'LDY'):
            r = REG[mn[2]]
            self.load(bank, i, r)
            self.set_nz(r)
        elif mn in ('STA', 'STX', 'STY'):
            self.store(bank, i, REG[mn[2]])
        elif mn in ('TAX', 'TAY', 'TXA', 'TYA'):
            s, d = REG[mn[1]], REG[mn[2]]
            self.emit(f'move.b {s},{d}')
            self.set_nz(d)
        elif mn in ('INX', 'INY', 'DEX', 'DEY'):
            r = REG[mn[2]]
            self.emit(f'{"addq" if mn[0] == "I" else "subq"}.b #1,{r}')
            self.set_nz(r)
        elif mn in ('AND', 'ORA', 'EOR'):
            op = {'AND': 'and', 'ORA': 'or', 'EOR': 'eor'}[mn]
            if m == 'imm':
                self.emit(f'{op}i.b #0x{v & 0xFF:02X},d0')
            else:
                self.load(bank, i, 'd3')
                self.emit(f'{op}.b d3,d0')
            self.set_nz('d0')
        elif mn == 'ADC':
            c = st['C']
            if m == 'imm':
                self.emit(f'move.b #0x{v & 0xFF:02X},d3')
            else:
                self.load(bank, i, 'd3')
            if c == ('const', 0):
                self.emit('add.b d3,d0')
            else:
                self.carry_to_x()
                self.emit('addx.b d3,d0', takes_carry=True)
            self.define('C', ('ccr', False))
            self.define('V', ('ccr',))
            self.set_nz('d0')
        elif mn == 'SBC':
            c = st['C']
            if m == 'imm':
                self.emit(f'move.b #0x{v & 0xFF:02X},d3')
            else:
                self.load(bank, i, 'd3')
            if c == ('const', 1):
                self.emit('sub.b d3,d0')
            else:
                self.carry_to_x(invert=True)
                self.emit('subx.b d3,d0', takes_carry=True)
            self.define('C', ('ccr', True))
            self.define('V', ('ccr',))
            self.set_nz('d0')
        elif mn in ('CMP', 'CPX', 'CPY'):
            r = {'CMP': 'd0', 'CPX': 'd1', 'CPY': 'd2'}[mn]
            nxt = self.insns[bank].get(pc + i['size'])
            if nxt and nxt['mnem'] in BRANCH and pc + i['size'] not in self.starts and \
                    not ({'N', 'Z'} & self.live_at[pc + i['size']]) and st['V'][0] != 'bit6':
                # only the branch reads N and Z: compare, and branch on the CCR
                if m == 'imm':
                    self.emit(f'cmpi.b #0x{v & 0xFF:02X},{r}')
                else:
                    self.load(bank, i, 'd3')
                    self.emit(f'cmp.b d3,{r}')
                self.define('C', ('cmpc', True))       # (CMP leaves X alone)
                st['N'] = st['Z'] = ('cmp',)
                return
            if m == 'imm':
                self.emit(f'move.b {r},d7')
                self.emit(f'subi.b #0x{v & 0xFF:02X},d7')
            else:
                self.load(bank, i, 'd3')
                self.emit(f'move.b {r},d7')
                self.emit('sub.b d3,d7')
            self.define('C', ('ccr', True))
            self.set_nz('d7')
        elif mn == 'BIT':
            self.load(bank, i, 'd4')
            self.emit('btst #6,d4')
            self.out.append('\tsne d5')
            self.define('V', ('home',))
            self.out.append('\tmove.b d4,d7')
            st['N'] = st['Z'] = ('bit', 'd7')
        elif mn in ('ASL', 'LSR', 'ROL', 'ROR'):
            if m == 'acc':
                self.shift_or_step(mn, 'd0')
            else:
                self.rmw(bank, i, mn)
        elif mn in ('INC', 'DEC'):
            self.rmw(bank, i, mn)
        elif mn == 'CLC':
            self.define('C', ('const', 0))
        elif mn == 'SEC':
            self.define('C', ('const', 1))
        elif mn == 'CLV':
            self.define('V', ('const', 0))
        elif mn in ('CLI', 'SEI'):
            self.emit(f'move.b #{1 if mn == "SEI" else 0},(rt_irq_disabled).w', clobbers=False)
        elif mn in ('CLD', 'SED', 'NOP'):
            pass
        elif mn == 'PHA':
            self.emit('move.b d0,-(a4)', clobbers=True)
        elif mn == 'PLA':
            nxt = self.insns[bank].get(pc + 1)
            prv = self.insns[bank].get(pc - 1)
            if depth <= 0 and nxt and nxt['mnem'] == 'PLA' and not (prv and prv['mnem'] == 'PLA'
                                                                     and self.drop_pending):
                # PLA PLA with nothing pushed and the first value unused: the
                # pair drops a return address (return to the caller's caller)
                self.out.append('\taddq.l #4,sp')
                self.drop_pending = True
                return
            if self.drop_pending and prv and prv['mnem'] == 'PLA':
                self.drop_pending = False
                return
            self.drop_pending = False
            self.emit('move.b (a4)+,d0')
            self.set_nz('d0')
        elif mn == 'PHP':
            self.materialize()
            if self.flag_pair(pc):
                self.emit('movem.w d5-d7,-(sp)', clobbers=False)
                self.emit('subq.l #1,a4', clobbers=False)
            else:
                self.emit('jsr rt_php', clobbers=False)
                if (bank, pc) in FAR_PHP:
                    self.emit('movem.w d5-d7,-(sp)', clobbers=False)
        elif mn == 'PLP':
            if (bank, pc) in FAR_PLP or pc in self.pair_ends:
                self.emit('addq.l #1,a4', clobbers=False)
                self.emit('movem.w (sp)+,d5-d7', clobbers=False)
            else:
                self.emit('jsr rt_plp', clobbers=False)
            for f in 'NZCV':
                st[f] = ('home',)
        elif mn == 'TXS':
            self.emit('jsr rt_txs')
        elif mn == 'TSX':
            self.emit('jsr rt_tsx')
            self.set_nz('d1')
        elif mn == 'JSR':
            if v == DISPATCH:
                self.dispatch(bank, pc + 3)
                return
            self.materialize()
            tb = self.target_bank(bank, i)
            if tb is None:
                self.emit(f'move.w #0x{v:04X},d4')
                self.emit('jsr rt_call_window')
            elif v not in self.insns[tb]:
                self.warnings.append(f'{self.where}: JSR to ${v:04X} in bank {tb}, not code')
                self.emit('jsr rt_crash')
            else:
                self.emit(f'jsr {lab(tb, v)}', clobbers=False)
                self.entries[tb].add(v)
            for f in 'NZCV':
                st[f] = ('home',)
        elif mn == 'JMP':
            self.materialize(''.join(sorted(self.block_live_out)))
            if m == 'ind':
                self.emit(f'move.b {ram_abs(v)},d4')
                self.emit('lsl.w #8,d4')
                self.emit(f'move.b {ram_abs(v + 1)},d4')
                self.emit('ror.w #8,d4')
                self.emit('jmp rt_jump_indirect', clobbers=False)
            else:
                tb = self.target_bank(bank, i)
                if tb is None:
                    self.emit(f'move.w #0x{v:04X},d4')
                    self.emit('jmp rt_jump_window')
                elif v not in self.insns[tb]:
                    self.warnings.append(f'{self.where}: JMP to ${v:04X} in bank {tb}, not code')
                    self.emit('jsr rt_crash')
                else:
                    self.emit(f'jmp {lab(tb, v)}', clobbers=False)
                    self.entries[tb].add(v)
        elif mn == 'RTS':
            self.materialize()
            if depth >= 2:
                # an RTS after pushing an address: a jump to it + 1
                self.emit('move.b (a4)+,d4')
                self.emit('lsl.w #8,d4')
                self.emit('move.b (a4)+,d4')
                self.emit('ror.w #8,d4')
                self.emit('addq.w #1,d4')
                self.emit('jmp rt_jump_indirect', clobbers=False)
            else:
                self.emit('rts', clobbers=False)
        elif mn == 'RTI':
            self.materialize()
            self.emit('rts', clobbers=False)
        elif mn == 'BRK':
            self.emit('jsr rt_crash')
        else:
            raise ValueError(f'{self.where}: no translation for {mn} {m}')

    def dispatch(self, bank, table):
        """JSR JumpTable_Dispatch + inline table: jump to entry A."""
        self.materialize()
        entries = []
        x = table
        while x in self.words[bank]:
            w = self.words[bank][x]
            entries.append(w)
            x += 2
            if x in self.insns[bank] or (bank, x) in self.label_at:
                break
        # as the 6502 routine leaves things: Temp_00/01 = the JSR's return
        # address (table - 1), Temp_02/03 = the entry, Y = 2A + 2, A = the
        # entry's high byte
        ret = table - 1
        self.out.append('\tmoveq #0,d4')
        self.out.append('\tmove.b d0,d4')
        self.out.append('\tadd.b d4,d4')
        self.out.append(f'\tmove.b #0x{ret & 0xFF:02X},{ram_abs(0)}')
        self.out.append(f'\tmove.b #0x{ret >> 8:02X},{ram_abs(1)}')
        self.out.append(f'\tlea ({lab(bank, table)}_w).l,a0')
        self.out.append(f'\tmove.b (a0,d4.w),{ram_abs(2)}')
        self.out.append('\tmove.b 1(a0,d4.w),d0')
        self.out.append(f'\tmove.b d0,{ram_abs(3)}')
        self.out.append('\tmove.b d0,d7')
        self.out.append('\tmove.b d4,d2')
        self.out.append('\taddq.b #2,d2')
        self.out.append('\tadd.w d4,d4')
        self.out.append(f'\tlea ({lab(bank, table)}_t).l,a0')
        self.out.append('\tmovea.l (a0,d4.w),a0')
        self.out.append('\tjmp (a0)')
        raw, targets = self.past_table[(bank, table)]
        lines = self.tables[(bank, table)] = []         # (a block may be translated twice)
        lines.append(f'{lab(bank, table)}_w:')
        for n in range(0, 256, 16):
            lines.append('\t.byte ' + ','.join(f'0x{b:02X}' for b in raw[n:n + 16]))
        lines.append(f'{lab(bank, table)}_t:')
        for w in entries:
            v = w['value']
            m = re.match(r'([A-Za-z_]\w*)', w['expr'])
            tb = self.labels[m.group(1)][0] if m and m.group(1) in self.labels else None
            if tb is None:
                tb = 63 if v >= 0xE000 else 62 if v >= 0x8000 and v < 0xA000 else bank
            if v == 0 or v not in self.insns[tb]:
                lines.append('\t.long rt_crash')
            else:
                lines.append(f'\t.long {lab(tb, v)}')
                self.entries[tb].add(v)
        for t in targets[len(entries):]:        # (past its end)
            lines.append(f'\t.long {lab(*t)}' if t else '\t.long rt_crash')

    def entry_tables(self):
        """For jumps to an address known only at run time: per bank, the
        sorted 6502 addresses of every label in code and its 68000 address."""
        self.out.append('\n\t.section .rodata.entries,"a"')
        self.out.append('\t.globl rt_entry_tables')
        self.out.append('\t.even')
        self.out.append('rt_entry_tables:')
        for bank in range(64):
            self.out.append(f'\t.long et_{bank:02d}')
        for bank in range(64):
            addrs = sorted({a for (b, a) in self.label_at if b == bank and a in self.insns[bank]})
            self.out.append(f'et_{bank:02d}:')
            self.out.append(f'\t.word {len(addrs)}')
            for a in addrs:
                self.out.append(f'\t.word 0x{a:04X}')
                self.out.append(f'\t.long {lab(bank, a)}')


def d3_unread(lines, j):
    """Whether d3, as set before line j, is not read from there on (it is
    the translator's scratch register: nothing keeps it past a label or a
    call into translated code)."""
    for line in lines[j:j + 16]:
        if not line.startswith('\t') or line.startswith('\t.globl'):
            return True                          # a label
        s = line.strip()
        if s.startswith('|') or s.startswith('.globl'):
            continue
        if s.startswith('.') or re.match(r'(jsr|jbsr|bsr)\s+rt_', s):
            return False                         # (runtime routines take d3)
        if re.match(r'(jsr|jbsr|bsr|jmp|jbra|bra|rts|rte)\b', s):
            return True
        m = re.fullmatch(r'(?:move\.b|moveq) (.+),d3', s)
        if m and 'd3' not in m.group(1):
            return True                          # set again
        if 'd3' in s:
            return False
    return False


def peephole(lines):
    """The finished lines, with what a single 6502 instruction's translation
    cannot see: runs of one-bit shifts as one shift, an operand loaded to d3
    only to be used once as the operand itself, and small constants loaded
    with moveq. (Each leaves the flags as the lines it replaces did.)"""
    out = []
    i, n = 0, len(lines)
    while i < n:
        line = lines[i]
        m = re.fullmatch(r'\t(ls[lr])\.b #1,(d\d)', line)
        if m:
            k = 1
            while k < 8 and i + k < n and lines[i + k] == line:
                k += 1
            out.append(f'\t{m.group(1)}.b #{k},{m.group(2)}')
            i += k
            continue
        m = re.fullmatch(r'\tmove\.b (.+),d3', line)
        if m and 'd3' not in m.group(1) and i + 1 < n:
            m2 = re.fullmatch(r'\t(or|and|add|sub|cmp)\.b d3,(d[0-24-7])', lines[i + 1])
            if m2 and d3_unread(lines, i + 2):
                out.append(f'\t{m2.group(1)}.b {m.group(1)},{m2.group(2)}')
                i += 2
                continue
        m = re.fullmatch(r'\tmove\.b #0x([0-7][0-9A-F]),(d[0-4])', line)
        if m:
            line = f'\tmoveq #0x{m.group(1)},{m.group(2)}'
        out.append(line)
        i += 1
    return out


def relax(lines, outside):
    """Lets the assembler take the short branch forms: a branch to a global
    symbol is always assembled long (a branch over a JMP to its absolute
    address), as is any JMP or JSR. So the labels are kept local, but those
    named in outside (the game's vectors, used by the runtime); and JSR and
    JMP to translated code become jbsr and jbra, which become BSR and BRA
    within a bank (and stay JSR and JMP across banks)."""
    out = []
    for line in lines:
        m = re.fullmatch(r'\t\.globl (c\d\d_[0-9A-F]{4})', line)
        if m and m.group(1) not in outside:
            continue
        m = re.fullmatch(r'\t(jsr|jmp) (c\d\d_[0-9A-F]{4})', line)
        if m:
            line = f'\t{"jbsr" if m.group(1) == "jsr" else "jbra"} {m.group(2)}'
        out.append(line)
    return out


def main():
    args = [a for a in sys.argv[1:] if not a.startswith('--')]
    data = json.load(open(args[0]))
    # (the assembler's own output, beside its JSON)
    prg = open(os.path.join(os.path.dirname(args[0]), 'prg-check.nes'), 'rb').read()[16:16 + 64 * 0x2000]
    r = Recomp(data, prg)
    r.marks = '--marks' in sys.argv
    r.out.append('| Made by tools/recomp.py from the disassembly; not for the repository.')
    for bank in sorted(r.insns):
        r.translate_bank(bank)
    r.entry_tables()
    here = os.path.dirname(os.path.abspath(__file__))
    outside = set()                         # translated labels the runtime names
    for f in glob.glob(os.path.join(here, '..', 'genesis', '*.s')):
        outside |= set(re.findall(r'\bc\d\d_[0-9A-F]{4}\b', open(f).read()))
    tables = ['\n\t.section .rodata.dispatch,"a"', '\t.even']
    for _, lines in sorted(r.tables.items()):
        tables += lines
    open(args[1], 'w').write('\n'.join(relax(peephole(r.out), outside) + tables) + '\n')
    n = sum(len(v) for v in r.insns.values())
    print(f'{args[1]}: {n} instructions translated, {len(r.out)} lines, {len(r.warnings)} warnings')
    for w in r.warnings[:40]:
        print('  ' + w)


if __name__ == '__main__':
    main()
