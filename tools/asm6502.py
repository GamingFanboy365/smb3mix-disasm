#!/usr/bin/env python3
"""asm6502.py - a small two-pass 6502 assembler for this disassembly.

It takes a subset of ca65 syntax, and lays the output out with a linker
configuration in a subset of ld65's format, so that the sources stay close to
what ca65/ld65 accept. It needs nothing but Python 3.

Usage:
    asm6502.py -C layout.cfg -o out.nes [-l out.lst] [--nl out] main.asm

Source syntax
-------------
  ; comment
  label:                 global label (starts a new scope for @locals)
  @local:                cheap local label, scoped to the last global label
  NAME = expr            constant (may be redefined only to the same value)
  .segment "NAME"        switch output segment (segments come from the cfg)
  .org $A000             set the program counter inside a segment (optional;
                         the segment starts at its memory area's start)
  .byte e, "text", ...   bytes            .word / .addr e, ...   little-endian words
  .dbyt e, ...           big-endian words .res n[, fill]         reserve/fill
  .lobytes e, ...        low bytes of each value
  .hibytes e, ...        high bytes of each value
  .incbin "f"[, off[, len]]               .include "f"
  .assert expr, error, "message"          checked after the last pass
  .if expr / .else / .endif               conditional assembly

  Operands: #imm  zp  zp,x  zp,y  abs  abs,x  abs,y  (ind)  (zp,x)  (zp),y  A
  A "z:" or "a:" prefix forces zero page or absolute addressing ("LDA a:$0010").
  Without one, a value known (in the first pass) to be below $100 uses zero page.

  Expressions: $hex %bin decimal 'c', symbols, * (current PC), + - * / % & | ^
  << >> ~ ! && || == != < > <= >=, unary - < (low byte) > (high byte),
  parentheses, and .lobyte(e) .hibyte(e) .bankbyte(e) .defined(sym) .bank(label)
  (the 'bank' attribute of the memory area the label is in).
"""

import argparse
import os
import re
import sys

sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
from opcodes import ENCODE, MNEMONICS, MODE_SIZE  # noqa: E402


class AsmError(Exception):
    pass


# --------------------------------------------------------------------------
# Linker configuration (subset of ld65's format)
# --------------------------------------------------------------------------

def parse_cfg(path):
    """Parse MEMORY and SEGMENTS blocks. Returns (memories, segments).

    memories: name -> dict(start, size, fill, fillval, order)
    segments: name -> dict(load=memory name)
    File offsets follow from the order of the MEMORY areas (each area is
    `size` bytes long in the output when fill = yes)."""
    text = open(path).read()
    text = re.sub(r'#.*', '', text)
    blocks = dict(re.findall(r'(\w+)\s*\{(.*?)\}', text, re.S))
    memories, segments = {}, {}

    def attrs(body):
        out = {}
        for item in body.split(','):
            if '=' in item:
                k, v = item.split('=', 1)
                out[k.strip().lower()] = v.strip()
        return out

    def num(v):
        v = v.strip()
        return int(v[1:], 16) if v.startswith('$') else int(v, 0)

    for order, m in enumerate(re.finditer(r'(\w+)\s*:\s*([^;]*);', blocks.get('MEMORY', ''))):
        a = attrs(m.group(2))
        memories[m.group(1)] = dict(start=num(a.get('start', '0')), size=num(a['size']),
                                    fill=a.get('fill', 'no').lower() == 'yes',
                                    fillval=num(a.get('fillval', '0')), order=order,
                                    bank=num(a['bank']) if 'bank' in a else None)
    for m in re.finditer(r'(\w+)\s*:\s*([^;]*);', blocks.get('SEGMENTS', '')):
        a = attrs(m.group(2))
        if a['load'] not in memories:
            raise AsmError(f'{path}: segment {m.group(1)} loads into unknown memory {a["load"]}')
        segments[m.group(1)] = dict(load=a['load'])
    return memories, segments


# --------------------------------------------------------------------------
# Expressions
# --------------------------------------------------------------------------

TOKEN_RE = re.compile(r"""
    \s*(?:
      (?P<hex>\$[0-9A-Fa-f]+) |
      (?P<bin>%[01]+) |
      (?P<dec>[0-9]+) |
      (?P<chr>'(?:\\.|[^'])') |
      (?P<func>\.(?:lobyte|hibyte|bankbyte|defined|bank)\b) |
      (?P<sym>@?[A-Za-z_][A-Za-z0-9_]*) |
      (?P<op><<|>>|<=|>=|==|!=|<>|&&|\|\||[-+*/%&|^~!<>()=])
    )""", re.X)


class Undefined(Exception):
    pass


def tokenize(s):
    pos, out = 0, []
    s = s.rstrip()
    while pos < len(s):
        m = TOKEN_RE.match(s, pos)
        if not m or m.end() == pos:
            raise AsmError(f'bad expression near: {s[pos:]!r}')
        pos = m.end()
        kind = m.lastgroup
        val = m.group(kind)
        if kind == 'hex':
            out.append(('num', int(val[1:], 16)))
        elif kind == 'bin':
            out.append(('num', int(val[1:], 2)))
        elif kind == 'dec':
            out.append(('num', int(val)))
        elif kind == 'chr':
            body = val[1:-1]
            out.append(('num', ord(body[-1]) if body.startswith('\\') else ord(body)))
        elif kind == 'func':
            out.append(('func', val.lower()))
        elif kind == 'sym':
            out.append(('sym', val))
        else:
            out.append(('op', '!=' if val == '<>' else val))
    return out


BINARY = [
    ('||',), ('&&',), ('|',), ('^',), ('&',), ('==', '!=', '='),
    ('<', '>', '<=', '>='), ('<<', '>>'), ('+', '-'), ('*', '/', '%'),
]


class ExprParser:
    def __init__(self, tokens, resolve, pc, bank_of=None):
        self.t = tokens
        self.i = 0
        self.resolve = resolve
        self.pc = pc
        self.bank_of = bank_of

    def peek(self):
        return self.t[self.i] if self.i < len(self.t) else (None, None)

    def take(self):
        tok = self.peek()
        self.i += 1
        return tok

    def parse(self):
        v = self.binary(0)
        if self.i != len(self.t):
            raise AsmError(f'unexpected {self.peek()[1]!r} in expression')
        return v

    def binary(self, level):
        if level == len(BINARY):
            return self.unary()
        left = self.binary(level + 1)
        while True:
            kind, val = self.peek()
            if kind == 'op' and val in BINARY[level]:
                self.take()
                right = self.binary(level + 1)
                left = self.apply(val, left, right)
            else:
                return left

    @staticmethod
    def apply(op, a, b):
        if op == '+': return a + b
        if op == '-': return a - b
        if op == '*': return a * b
        if op == '/': return a // b
        if op == '%': return a % b
        if op == '&': return a & b
        if op == '|': return a | b
        if op == '^': return a ^ b
        if op == '<<': return a << b
        if op == '>>': return a >> b
        if op in ('==', '='): return int(a == b)
        if op == '!=': return int(a != b)
        if op == '<': return int(a < b)
        if op == '>': return int(a > b)
        if op == '<=': return int(a <= b)
        if op == '>=': return int(a >= b)
        if op == '&&': return int(bool(a) and bool(b))
        if op == '||': return int(bool(a) or bool(b))
        raise AsmError(op)

    def unary(self):
        kind, val = self.peek()
        if kind == 'op' and val in ('-', '~', '!', '<', '>', '+'):
            self.take()
            v = self.unary()
            return {'-': -v, '~': ~v, '!': int(not v), '<': v & 0xFF,
                    '>': (v >> 8) & 0xFF, '+': v}[val]
        return self.primary()

    def primary(self):
        kind, val = self.take()
        if kind == 'num':
            return val
        if kind == 'sym':
            return self.resolve(val)
        if kind == 'func':
            if self.take() != ('op', '('):
                raise AsmError(f'{val} needs parentheses')
            if val == '.defined':
                k, name = self.take()
                if k != 'sym':
                    raise AsmError('.defined needs a symbol')
                v = int(self.resolve(name, probe=True))
            elif val == '.bank':
                k, name = self.take()
                if k != 'sym':
                    raise AsmError('.bank needs a symbol')
                v = self.bank_of(name)
            else:
                v = self.binary(0)
                v = {'.lobyte': v & 0xFF, '.hibyte': (v >> 8) & 0xFF,
                     '.bankbyte': (v >> 16) & 0xFF}[val]
            if self.take() != ('op', ')'):
                raise AsmError('missing )')
            return v
        if (kind, val) == ('op', '*'):
            return self.pc
        if (kind, val) == ('op', '('):
            v = self.binary(0)
            if self.take() != ('op', ')'):
                raise AsmError('missing )')
            return v
        raise AsmError(f'unexpected {val!r} in expression')


def split_args(s):
    """Split on commas that are outside quotes and parentheses."""
    out, cur, depth, quote = [], '', 0, None
    for ch in s:
        if quote:
            cur += ch
            if ch == quote:
                quote = None
            continue
        if ch in '"\'':
            quote = ch
        elif ch == '(':
            depth += 1
        elif ch == ')':
            depth -= 1
        elif ch == ',' and depth == 0:
            out.append(cur.strip())
            cur = ''
            continue
        cur += ch
    if cur.strip():
        out.append(cur.strip())
    return out


def strip_comment(line):
    i, n = 0, len(line)
    while i < n:
        ch = line[i]
        if ch == "'" and i + 2 < n and line[i + 2] == "'":
            i += 3                      # character constant such as ';'
            continue
        if ch == '"':
            j = line.find('"', i + 1)
            i = n if j < 0 else j + 1
            continue
        if ch == ';':
            return line[:i]
        i += 1
    return line


# --------------------------------------------------------------------------
# Assembler
# --------------------------------------------------------------------------

LABEL_RE = re.compile(r'^\s*(@?[A-Za-z_][A-Za-z0-9_]*):(?!:)\s*(.*)$')
EQU_RE = re.compile(r'^\s*([A-Za-z_][A-Za-z0-9_]*)\s*(?:=|\.set\b)\s*(.+)$')


class Assembler:
    def __init__(self, cfg_path):
        self.memories, self.segments = parse_cfg(cfg_path)
        self.symbols = {}
        self.sym_origin = {}
        self.zp_choice = {}
        self.sym_seg = {}

    # -- symbol handling ---------------------------------------------------
    def qualify(self, name):
        if name.startswith('@'):
            if self.scope is None:
                raise AsmError(f'local label {name} before any global label')
            return f'{self.scope}{name}'
        return name

    def resolve(self, name, probe=False):
        q = self.qualify(name)
        if q in self.symbols:
            return True if probe else self.symbols[q]
        if probe:
            return False
        if self.final_pass:
            raise AsmError(f'undefined symbol {name}')
        raise Undefined(name)

    def define(self, name, value, where):
        q = self.qualify(name)
        old = self.pass_defs.get(q)
        if old is not None and old != value:
            raise AsmError(f'symbol {q} redefined ({where}; first at {self.sym_origin[q]})')
        if q not in self.sym_origin:
            self.sym_origin[q] = where
        if self.symbols.get(q) != value:
            self.changed = True
        self.symbols[q] = value
        self.pass_defs[q] = value

    def bank_of(self, name):
        """The bank of the memory area the label was defined in (ld65's
        'bank' attribute), as ca65's .bank() gives it."""
        q = self.qualify(name)
        seg = self.sym_seg.get(q)
        if seg is None:
            if self.final_pass:
                raise AsmError(f'.bank: {name} is not a label in a segment')
            raise Undefined(name)
        bank = self.memories[self.segments[seg]['load']]['bank']
        if bank is None:
            raise AsmError(f'.bank: memory area of {name} has no bank attribute')
        return bank

    def eval(self, expr):
        try:
            return ExprParser(tokenize(expr), self.resolve, self.pc, self.bank_of).parse()
        except Undefined:
            if self.final_pass:
                raise
            return None

    # -- output ------------------------------------------------------------
    def emit(self, data):
        if self.seg is None:
            raise AsmError('code or data outside any .segment')
        mem = self.memories[self.segments[self.seg]['load']]
        start = self.pc - mem['start']
        if start < 0 or start + len(data) > mem['size']:
            raise AsmError(f'segment {self.seg} overflows its memory area '
                           f'(${self.pc:04X}+{len(data)} outside ${mem["start"]:04X}-'
                           f'${mem["start"] + mem["size"] - 1:04X})')
        buf = self.out[self.segments[self.seg]['load']]
        for i, b in enumerate(data):
            if buf[start + i] is not None and self.final_pass:
                raise AsmError(f'${self.pc + i:04X} in {self.seg} written twice')
            buf[start + i] = b & 0xFF
        if self.listing is not None:
            self.listing.append((self.cur_loc, self.pc, bytes(b & 0xFF for b in data), self.cur_line))
        self.pc += len(data)

    def skip(self, n):
        self.pc += n

    # -- passes ------------------------------------------------------------
    def assemble(self, path, max_passes=8):
        self.final_pass = False
        for n in range(max_passes):
            self.changed = False
            self.run_pass(path)
            if not self.changed and n > 0:
                break
        else:
            raise AsmError('addresses did not settle')
        self.final_pass = True
        self.run_pass(path)
        for loc, expr, msg in self.asserts:
            if not self.eval_at(expr, loc):
                raise AsmError(f'{loc}: assertion failed: {msg}')

    def eval_at(self, expr, loc):
        try:
            return self.eval(expr)
        except AsmError as e:
            raise AsmError(f'{loc}: {e}')

    def run_pass(self, path):
        self.seg = None
        self.pc = 0
        self.scope = None
        self.pass_defs = {}
        self.seg_pc = {}
        self.asserts = []
        self.cond = []
        self.out = {name: [None] * m['size'] for name, m in self.memories.items()}
        self.listing = [] if self.final_pass else None
        self.insns = []
        self.words = []
        self.cur_line = ''
        self.cur_loc = ''
        self.include(path)
        if self.cond:
            raise AsmError('.if without .endif')
        if self.seg is not None:
            self.seg_pc[self.seg] = self.pc

    def include(self, path):
        base = os.path.dirname(path)
        with open(path, encoding='utf-8') as f:
            lines = f.read().split('\n')
        for no, raw in enumerate(lines, 1):
            loc = f'{path}:{no}'
            self.cur_line = raw
            self.cur_loc = loc
            try:
                self.line(strip_comment(raw), base, loc)
            except AsmError as e:
                if str(e).startswith(path) or ':' in str(e).split(' ')[0]:
                    raise
                raise AsmError(f'{loc}: {e}')
            except Undefined as e:
                raise AsmError(f'{loc}: undefined symbol {e}')

    def active(self):
        return all(self.cond)

    def line(self, line, base, loc):
        if not line.strip():
            return
        stripped = line.strip()
        word = stripped.split(None, 1)[0].lower()
        # conditionals are processed even when inactive
        if word == '.if':
            self.cond.append(bool(self.eval_at(stripped[3:].strip(), loc)) if self.active() else False)
            return
        if word == '.else':
            if not self.cond:
                raise AsmError('.else without .if')
            parent = all(self.cond[:-1])
            self.cond[-1] = parent and not self.cond[-1]
            return
        if word == '.endif':
            if not self.cond:
                raise AsmError('.endif without .if')
            self.cond.pop()
            return
        if not self.active():
            return

        m = EQU_RE.match(line)
        if m and m.group(1).upper() not in MNEMONICS:
            v = self.eval(m.group(2))
            if v is not None:
                self.define(m.group(1), v, loc)
            elif self.final_pass:
                raise AsmError(f'cannot evaluate {m.group(2)}')
            return
        m = LABEL_RE.match(line)
        if m:
            name = m.group(1)
            if not name.startswith('@'):
                self.scope = name
            if self.seg is None:
                raise AsmError(f'label {name} outside any .segment')
            self.define(name, self.pc, loc)
            self.sym_seg[self.qualify(name)] = self.seg
            line = m.group(2)
            if not line.strip():
                return
            stripped = line.strip()
        head, _, rest = stripped.partition(' ')
        if head.startswith('.'):
            self.directive(head.lower(), rest.strip(), base, loc)
        else:
            self.instruction(head.upper(), rest.strip())

    def directive(self, d, args, base, loc):
        if d == '.segment':
            name = args.strip().strip('"')
            if name not in self.segments:
                raise AsmError(f'unknown segment {name}')
            if self.seg is not None:
                self.seg_pc[self.seg] = self.pc
            self.seg = name
            self.pc = self.seg_pc.get(name, self.memories[self.segments[name]['load']]['start'])
        elif d == '.org':
            v = self.eval(args)
            if v is None:
                raise AsmError('.org needs a known value')
            self.pc = v
        elif d in ('.byte', '.byt', '.db'):
            data = []
            for a in split_args(args):
                if a.startswith('"'):
                    data.extend(a[1:-1].encode('latin-1'))
                else:
                    v = self.eval(a)
                    if v is not None and not -128 <= v <= 255 and self.final_pass:
                        raise AsmError(f'byte value out of range: {a} = {v}')
                    data.append(0 if v is None else v)
            self.emit(data)
        elif d in ('.word', '.addr', '.dw'):
            data = []
            for i, a in enumerate(split_args(args)):
                v = self.eval(a) or 0
                if not -0x8000 <= v <= 0xFFFF and self.final_pass:
                    raise AsmError(f'word value out of range: {a}')
                data += [v & 0xFF, (v >> 8) & 0xFF]
                if self.final_pass:
                    mem = self.memories[self.segments[self.seg]['load']]
                    self.words.append({'bank': mem['bank'], 'pc': self.pc + 2 * i, 'value': v, 'expr': a})
            self.emit(data)
        elif d == '.dbyt':
            data = []
            for a in split_args(args):
                v = self.eval(a) or 0
                data += [(v >> 8) & 0xFF, v & 0xFF]
            self.emit(data)
        elif d in ('.lobytes', '.hibytes'):
            data = []
            for a in split_args(args):
                v = self.eval(a) or 0
                data.append(v & 0xFF if d == '.lobytes' else (v >> 8) & 0xFF)
            self.emit(data)
        elif d == '.res':
            parts = split_args(args)
            n = self.eval(parts[0])
            if n is None:
                raise AsmError('.res needs a known size')
            if len(parts) > 1:
                self.emit([self.eval(parts[1]) or 0] * n)
            else:
                self.skip(n)
        elif d == '.incbin':
            parts = split_args(args)
            fname = os.path.join(base, parts[0].strip('"'))
            if not os.path.exists(fname):
                raise AsmError(f'missing file {fname} (run the extract step: see README)')
            data = open(fname, 'rb').read()
            off = self.eval(parts[1]) if len(parts) > 1 else 0
            size = self.eval(parts[2]) if len(parts) > 2 else len(data) - off
            if off + size > len(data):
                raise AsmError(f'{fname} is shorter than {off}+{size} bytes')
            self.emit(data[off:off + size])
        elif d == '.include':
            path = os.path.join(base, args.strip().strip('"'))
            saved = (self.cur_line, self.cur_loc)
            self.include(path)
            self.cur_line, self.cur_loc = saved
        elif d == '.assert':
            parts = split_args(args)
            self.asserts.append((loc, parts[0], parts[2].strip('"') if len(parts) > 2 else parts[0]))
        elif d in ('.setcpu', '.feature', '.p02', '.list', '.nolist'):
            pass
        else:
            raise AsmError(f'unknown directive {d}')

    def instruction(self, mnem, operand):
        if mnem not in MNEMONICS:
            raise AsmError(f'unknown instruction {mnem}')
        op = operand.strip()
        force = None
        mode = None
        expr = None
        if op == '' or op.upper() == 'A':
            mode = 'acc' if (mnem, 'acc') in ENCODE else 'imp'
            if (mnem, mode) not in ENCODE:
                raise AsmError(f'{mnem} needs an operand')
        elif op.startswith('#'):
            mode, expr = 'imm', op[1:]
        else:
            if op[:2].lower() in ('a:', 'z:'):
                force, op = op[0].lower(), op[2:].strip()
            idx = None
            m = re.match(r'^(.*),\s*([xXyY])$', op)
            if m and not (op.startswith('(') and op.rstrip().endswith(')')):
                op, idx = m.group(1).strip(), m.group(2).lower()
            if op.startswith('(') and idx is None:
                inner = op[1:-1] if op.endswith(')') else None
                if inner is not None and re.search(r',\s*[xX]$', inner) and self._balanced(inner):
                    mode, expr = 'izx', re.sub(r',\s*[xX]$', '', inner)
                elif inner is not None and self._balanced(inner) and mnem == 'JMP':
                    mode, expr = 'ind', inner
                else:
                    expr = op
            elif op.startswith('(') and idx == 'y' and op.endswith(')') and self._balanced(op[1:-1]) \
                    and mnem != 'JMP':
                mode, expr = 'izy', op[1:-1]
            else:
                expr = op
            if mode is None:
                if mnem in ('BPL', 'BMI', 'BVC', 'BVS', 'BCC', 'BCS', 'BNE', 'BEQ'):
                    mode = 'rel'
                else:
                    # The choice between zero page and absolute is made once, in the
                    # first pass, so that addresses settle (a forward reference
                    # gets absolute addressing, as in ca65).
                    key = self.cur_loc
                    if key not in self.zp_choice:
                        v = self.eval(expr)
                        self.zp_choice[key] = v is not None and 0 <= v < 0x100
                    use_zp = force == 'z' or (force is None and self.zp_choice[key])
                    zp_mode = {None: 'zp', 'x': 'zpx', 'y': 'zpy'}[idx]
                    abs_mode = {None: 'abs', 'x': 'abx', 'y': 'aby'}[idx]
                    if use_zp and (mnem, zp_mode) in ENCODE:
                        mode = zp_mode
                    else:
                        if force == 'z':
                            raise AsmError(f'{mnem} has no zero page mode {zp_mode}')
                        mode = abs_mode
        if (mnem, mode) not in ENCODE:
            raise AsmError(f'{mnem} does not take addressing mode {mode}')
        size = MODE_SIZE[mode]
        data = [ENCODE[(mnem, mode)]]
        full = None
        if size > 1:
            v = self.eval(expr)
            if v is None:
                v = 0
            full = v
            if mode == 'rel':
                d = v - (self.pc + 2)
                if self.final_pass and not -128 <= d <= 127:
                    raise AsmError(f'branch out of range ({d})')
                v = d & 0xFF
            elif size == 2:
                if self.final_pass and not -128 <= v <= 255:
                    raise AsmError(f'operand out of range: {expr} = {v}')
                v &= 0xFF
            data.append(v & 0xFF)
            if size == 3:
                if self.final_pass and not 0 <= v <= 0xFFFF:
                    raise AsmError(f'operand out of range: {expr} = {v}')
                data.append((v >> 8) & 0xFF)
        if self.final_pass:
            mem = self.memories[self.segments[self.seg]['load']]
            self.insns.append({'bank': mem['bank'], 'pc': self.pc, 'mnem': mnem, 'mode': mode,
                               'value': full, 'expr': expr, 'size': size})
        self.emit(data)

    @staticmethod
    def _balanced(s):
        depth = 0
        for ch in s:
            depth += ch == '('
            depth -= ch == ')'
            if depth < 0:
                return False
        return depth == 0

    # -- final image --------------------------------------------------------
    def image(self):
        out = bytearray()
        for name, mem in sorted(self.memories.items(), key=lambda kv: kv[1]['order']):
            buf = self.out[name]
            if not mem['fill']:
                while buf and buf[-1] is None:
                    buf = buf[:-1]
            out += bytes(mem['fillval'] if b is None else b for b in buf)
        return bytes(out)


def main():
    ap = argparse.ArgumentParser(description=__doc__.split('\n')[0])
    ap.add_argument('source')
    ap.add_argument('-C', '--config', required=True)
    ap.add_argument('-o', '--output', required=True)
    ap.add_argument('-l', '--listing')
    ap.add_argument('--symbols', help='write "name = $value" lines for every label')
    ap.add_argument('--json', help='write every instruction (bank, address, mode, value, operand) '
                                   'and label (bank, value), for tools/recomp.py')
    args = ap.parse_args()
    asm = Assembler(args.config)
    try:
        asm.assemble(args.source)
    except AsmError as e:
        sys.exit(f'error: {e}')
    with open(args.output, 'wb') as f:
        f.write(asm.image())
    if args.listing:
        with open(args.listing, 'w') as f:
            for loc, pc, data, src in asm.listing:
                f.write(f'{pc:04X}  {data[:4].hex(" ").upper():12s} {src}\n')
    if args.json:
        import json
        labels = {}
        for name, v in asm.symbols.items():
            seg = asm.sym_seg.get(name)
            bank = asm.memories[asm.segments[seg]['load']]['bank'] if seg else None
            labels[name] = [bank, v]
        json.dump({'insns': asm.insns, 'words': asm.words, 'labels': labels}, open(args.json, 'w'))
    if args.symbols:
        with open(args.symbols, 'w') as f:
            for name, v in sorted(asm.symbols.items(), key=lambda kv: (kv[1], kv[0])):
                f.write(f'{name} = ${v:04X}\n')


if __name__ == '__main__':
    main()
