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

import json
import re
import sys
from collections import defaultdict

FIXED = {62: 0x8000, 63: 0xE000}
HW_LO, HW_HI = 0x2000, 0x401F
DISPATCH = 0xFE5F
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


class Recomp:
    def __init__(self, data):
        self.labels = data['labels']
        self.insns = defaultdict(dict)          # bank -> pc -> insn
        for i in data['insns']:
            if i['bank'] is not None:
                self.insns[i['bank']][i['pc']] = i
        self.words = defaultdict(dict)          # bank -> pc -> word
        for w in data['words']:
            if w['bank'] is not None:
                self.words[w['bank']][w['pc']] = w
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
        self.out = []
        self.drop_pending = False
        self.warnings = []
        self.entries = defaultdict(set)         # bank -> code addresses reachable indirectly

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
    def emit(self, s, clobbers=True):
        """One 68000 line. clobbers: it changes the CCR, so lazy C/V held in
        the CCR are saved first when they may still be read."""
        if clobbers:
            self.save_ccr_flags()
        self.out.append('\t' + s)

    def save_ccr_flags(self):
        st = self.flags
        if st['C'][0] == 'ccr' and 'C' in self.live_now:
            self.out.append('\t' + ('scc d6' if st['C'][1] else 'scs d6'))
            st['C'] = ('home',)
        if st['V'][0] == 'ccr' and 'V' in self.live_now:
            self.out.append('\tsvs d5')
            st['V'] = ('home',)
        if st['C'][0] == 'ccr':
            st['C'] = ('lost',)
        if st['V'][0] == 'ccr':
            st['V'] = ('lost',)

    def set_nz(self, reg):
        self.flags['N'] = self.flags['Z'] = ('reg', reg)

    def ccr_has_nz(self, reg):
        """Whether the last 68000 instruction emitted (Scc aside, which leaves
        the CCR alone) set N and Z from reg's low byte."""
        for line in reversed(self.out):
            s = line.strip()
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
        if 'C' in need:
            if st['C'][0] == 'ccr':
                self.out.append('\t' + ('scc d6' if st['C'][1] else 'scs d6'))
            elif st['C'][0] == 'const':
                self.out.append('\t' + ('st d6' if st['C'][1] else 'sf d6'))
            elif st['C'][0] == 'lost':
                self.warnings.append(f'{self.where}: carry lost before the block ends')
            st['C'] = ('home',)
        if 'V' in need:
            if st['V'][0] == 'ccr':
                self.out.append('\tsvs d5')
            elif st['V'][0] == 'const':
                self.out.append('\t' + ('st d5' if st['V'][1] else 'sf d5'))
            elif st['V'][0] == 'bit6':
                self.out.append(f'\tbtst #6,{st["V"][1]}')
                self.out.append('\tsne d5')
            st['V'] = ('home',)
        if 'N' in need or 'Z' in need:
            n, z = st['N'], st['Z']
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
            self.emit(f'lea {ram_abs(v)},a0', clobbers=False)
            self.emit(f'move.b (a0,{"d1" if m == "abx" else "d2"}.w),{dest}')
            return
        if m in ('abs', 'abx', 'aby') and HW_LO <= v <= HW_HI:
            if m == 'abs':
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
            if rb is not None:
                addr = f'prg{rb:02d}+0x{v - (FIXED.get(rb) or (v & 0xE000)):X}'
                if idx is None:
                    self.emit(f'move.b ({addr}).l,{dest}')
                else:
                    self.emit(f'lea ({addr}).l,a0', clobbers=False)
                    self.emit(f'move.b (a0,{idx}.w),{dest}')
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
            self.pointer(v, 'd2')
            self.emit(f'move.b (a0,d3.w),{dest}')
            return
        if m == 'izx':
            self.emit(f'move.b {v - 0x80}(a6,d1.w),d3')
            self.emit('ext.w d3')
            self.warnings.append(f'{self.where}: (zp,X) used')
            self.emit('jsr rt_izx_pointer')
            self.emit(f'move.b (a0),{dest}')
            return
        raise ValueError(f'{self.where}: cannot read {m} ${v:04X}')

    def pointer(self, zp, index):
        """a0/d3: page base and offset for (zp),index."""
        self.emit('moveq #0,d3')
        self.emit(f'move.b {ram_abs(zp + 1)},d3')
        self.emit('add.w d3,d3')
        self.emit('add.w d3,d3')
        self.emit('movea.l (a3,d3.w),a0', clobbers=False)
        self.emit('moveq #0,d3')
        self.emit(f'move.b {ram_abs(zp)},d3')
        self.emit(f'add.w {index}.w,d3' if False else f'add.w {index},d3')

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
            self.emit(f'lea {ram_abs(v)},a0', clobbers=False)
            self.emit(f'move.b {src},(a0,{"d1" if m == "abx" else "d2"}.w)')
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
            if src != 'd3':
                self.emit(f'move.b {src},d3')
            reg = f'{v:04X}' if v < 0x8000 else f'mmc3_{(v & 0xE000) | (v & 1):04X}'
            self.emit(f'jsr rt_write_{reg}')
            return
        if m == 'izy':
            self.pointer(v, 'd2')
            self.emit(f'move.b {src},(a0,d3.w)')
            return
        raise ValueError(f'{self.where}: cannot write {m} ${v:04X}')

    def rmw(self, bank, insn, op):
        """INC/DEC/ASL/LSR/ROL/ROR on memory: value through d3 (d4 is the
        carry's scratch register)."""
        self.load(bank, insn, 'd3')
        self.shift_or_step(op, 'd3')
        self.store(bank, insn, 'd3')

    def shift_or_step(self, op, r):
        if op == 'INC':
            self.emit(f'addq.b #1,{r}')
            if r not in ('d0', 'd1', 'd2'):
                self.emit(f'move.b {r},d7')
            self.set_nz(r if r in ('d0', 'd1', 'd2') else 'd7')
            return
        if op == 'DEC':
            self.emit(f'subq.b #1,{r}')
            if r not in ('d0', 'd1', 'd2'):
                self.emit(f'move.b {r},d7')
            self.set_nz(r if r in ('d0', 'd1', 'd2') else 'd7')
            return
        if op in ('ROL', 'ROR'):
            self.carry_to_x()
            self.emit(f'{"roxl" if op == "ROL" else "roxr"}.b #1,{r}')
        else:
            self.emit(f'{"lsl" if op == "ASL" else "lsr"}.b #1,{r}')
        self.flags['C'] = ('ccr', False)
        if r in ('d0', 'd1', 'd2'):
            self.set_nz(r)
        else:
            self.out.append(f'\tscs d6')        # keep C: the store clobbers the CCR
            self.flags['C'] = ('home',)
            self.out.append(f'\tmove.b {r},d7')
            self.set_nz('d7')

    def carry_to_x(self, invert=False):
        """Put the 6502 carry (or its inverse, for SBC) into the 68000 X flag."""
        self.save_ccr_flags()
        c = self.flags['C']
        if c[0] == 'const':
            bit = c[1] ^ invert
            self.out.append('\tori #0x10,ccr' if bit else '\tandi #0xEF,ccr')
            return
        if c[0] == 'ccr':
            self.materialize('C')
        if c[0] == 'lost':
            self.warnings.append(f'{self.where}: carry read after it was lost')
        if invert:
            self.out.append('\tmove.b d6,d4')
            self.out.append('\tnot.b d4')
            self.out.append('\tadd.b d4,d4')
        else:
            self.out.append('\tmove.b d6,d4')
            self.out.append('\tadd.b d4,d4')

    # -- one bank ----------------------------------------------------------
    def translate_bank(self, bank):
        insns = self.insns[bank]
        if not insns:
            return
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
        # 6502 stack depth at each instruction (pushes since the routine began)
        depth = self.stack_depths(bank, pcs, insns, starts)
        self.out.append(f'\n| ---- bank {bank} ----')
        self.out.append(f'\t.section .text.b{bank:02d},"ax"')
        self.flags = None
        pending_rts_jump = 0
        for pc in pcs:
            i = insns[pc]
            self.where = f'bank {bank} ${pc:04X}'
            if pc in starts or self.flags is None:
                self.flags = {f: ('home',) for f in 'NZCV'}
                if (bank, pc) in self.label_at:
                    self.out.append(f'\t.globl {lab(bank, pc)}')
                self.out.append(f'{lab(bank, pc)}:')
            nxt = pc + i['size']
            self.live_now = live_at[pc]
            self.block_live_out = live_out[block_of[pc]]
            ends = nxt in starts or nxt not in insns or i['mnem'] in ('JMP', 'RTS', 'RTI', 'BRK')
            try:
                self.translate(bank, pc, i, depth.get(pc, 0))
            except ValueError as e:
                self.warnings.append(str(e))
                self.out.append(f'\tjsr rt_crash  | {e}')
            if ends and i['mnem'] not in ('JMP', 'RTS', 'RTI', 'BRK') and i['mnem'] not in BRANCH:
                if i['mnem'] == 'JSR' and i['value'] == DISPATCH:
                    continue
                self.materialize(''.join(sorted(live_out[block_of[pc]])))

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
        if 'C' in READS.get(mn, '') and st['C'][0] == 'ccr':
            self.materialize('C')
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
                self.emit('addx.b d3,d0')
            st['C'] = ('ccr', False)
            st['V'] = ('ccr',)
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
                self.emit('subx.b d3,d0')
            st['C'] = ('ccr', True)
            st['V'] = ('ccr',)
            self.set_nz('d0')
        elif mn in ('CMP', 'CPX', 'CPY'):
            r = {'CMP': 'd0', 'CPX': 'd1', 'CPY': 'd2'}[mn]
            if m == 'imm':
                self.emit(f'move.b {r},d7')
                self.emit(f'subi.b #0x{v & 0xFF:02X},d7')
            else:
                self.load(bank, i, 'd3')
                self.emit(f'move.b {r},d7')
                self.emit('sub.b d3,d7')
            st['C'] = ('ccr', True)
            self.set_nz('d7')
        elif mn == 'BIT':
            self.load(bank, i, 'd4')
            self.emit('btst #6,d4')
            self.out.append('\tsne d5')
            st['V'] = ('home',)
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
            st['C'] = ('const', 0)
        elif mn == 'SEC':
            st['C'] = ('const', 1)
        elif mn == 'CLV':
            st['V'] = ('const', 0)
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
            self.emit('jsr rt_php', clobbers=False)
        elif mn == 'PLP':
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
        self.out.append(f'\tlea {lab(bank, table)}_w(pc),a0')
        self.out.append(f'\tmove.b (a0,d4.w),{ram_abs(2)}')
        self.out.append('\tmove.b 1(a0,d4.w),d0')
        self.out.append(f'\tmove.b d0,{ram_abs(3)}')
        self.out.append('\tmove.b d0,d7')
        self.out.append('\tmove.b d4,d2')
        self.out.append('\taddq.b #2,d2')
        self.out.append('\tadd.w d4,d4')
        self.out.append(f'\tlea {lab(bank, table)}_t(pc),a0')
        self.out.append('\tmovea.l (a0,d4.w),a0')
        self.out.append('\tjmp (a0)')
        self.out.append(f'{lab(bank, table)}_w:')
        for w in entries:
            self.out.append(f'\t.byte 0x{w["value"] & 0xFF:02X},0x{(w["value"] >> 8) & 0xFF:02X}')
        self.out.append('\t.even')
        self.out.append(f'{lab(bank, table)}_t:')
        for w in entries:
            v = w['value']
            m = re.match(r'([A-Za-z_]\w*)', w['expr'])
            tb = self.labels[m.group(1)][0] if m and m.group(1) in self.labels else None
            if tb is None:
                tb = 63 if v >= 0xE000 else 62 if v >= 0x8000 and v < 0xA000 else bank
            if v == 0 or v not in self.insns[tb]:
                self.out.append('\t.long rt_crash')
            else:
                self.out.append(f'\t.long {lab(tb, v)}')
                self.entries[tb].add(v)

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


def main():
    data = json.load(open(sys.argv[1]))
    r = Recomp(data)
    r.out.append('| Made by tools/recomp.py from the disassembly; not for the repository.')
    for bank in sorted(r.insns):
        r.translate_bank(bank)
    r.entry_tables()
    open(sys.argv[2], 'w').write('\n'.join(r.out) + '\n')
    n = sum(len(v) for v in r.insns.values())
    print(f'{sys.argv[2]}: {n} instructions translated, {len(r.out)} lines, {len(r.warnings)} warnings')
    for w in r.warnings[:40]:
        print('  ' + w)


if __name__ == '__main__':
    main()
