#!/usr/bin/env python3
"""z80drv.py - the Z80 sample player for the Genesis port (CC0).

    z80drv.py OUT.s     (and OUT.inc: its addresses, for sound.s)

Writes the Z80's program, as bytes, for genesis/sound.s to copy into the
Z80's RAM. It plays the NES DMC's samples on the YM2612's DAC: the 68000
copies the game's sample bytes into the Z80's RAM once (sound.s), and to
start one writes its place, length and speed to the block at CMD, then
CMD = 1 (2 stops it). The Z80 decodes the DMC's 1-bit deltas as the APU
does: each bit moves the 7-bit level up 2 (1) or down 2 (0), but never out
of 0-127, two bits to an output sample, through a table: TABLE + 256 * the
two bits, at the level, holds the level after them.

The Z80 writes only the DAC's data port; the DAC's register ($2A) is
selected once here, and sound.s selects it again after its own YM2612
writes. It never reads the 68000's side of the bus, so the VDP's DMA and
the 68000 can't hold it up.

Only the instructions it uses are assembled here (a few lines each).
"""

import sys

CMD = 0x1F80        # 0: nothing new; 1: play; 2: stop
SRC = 0x1F82        # the sample's first byte, in Z80 RAM
CNT = 0x1F84        # its length in bytes
DLY = 0x1F86        # the delay loop's count (from the DMC's rate)
STACK = 0x1F00      # (grows down into $1E80-$1EFF, which the table leaves free)
TABLE = 0x1C00      # 4 pages; only entries 0-127 of each are used
# The DAC is written 2 * the level: against the pulses on the PSG (at
# Genesis Plus GX's mix), about the step the NES's mixer gives a level
# around the middle of its range.
SAMPLES = 0x0100    # where sound.s puts the samples (up to TABLE)

R = {'b': 0, 'c': 1, 'd': 2, 'e': 3, 'h': 4, 'l': 5, '(hl)': 6, 'a': 7}
CC = {'nz': 0, 'z': 1, 'nc': 2, 'c': 3}


class Asm:
    def __init__(self):
        self.out = bytearray()
        self.labels = {}
        self.fix = []           # (place, label, kind)

    def b(self, *xs):
        self.out += bytes(x & 0xFF for x in xs)

    def w(self, v):
        self.b(v, v >> 8)

    def label(self, name):
        self.labels[name] = len(self.out)

    def rel(self, op, target):
        self.b(op, 0)
        self.fix.append((len(self.out) - 1, target, 'rel'))

    # the instructions used
    def di(self): self.b(0xF3)
    def im1(self): self.b(0xED, 0x56)
    def exx(self): self.b(0xD9)
    def ld_sp(self, nn): self.b(0x31); self.w(nn)
    def ld_r_n(self, r, n): self.b(0x06 + 8 * R[r], n)
    def ld_r_r(self, d, s): self.b(0x40 + 8 * R[d] + R[s])
    def ld_a_mem(self, nn): self.b(0x3A); self.w(nn)
    def ld_mem_a(self, nn): self.b(0x32); self.w(nn)
    def ld_hl_mem(self, nn): self.b(0x2A); self.w(nn)
    def ld_bc_mem(self, nn): self.b(0xED, 0x4B); self.w(nn)
    def inc_hl(self): self.b(0x23)
    def dec_bc(self): self.b(0x0B)
    def dec_r(self, r): self.b(0x05 + 8 * R[r])
    def or_r(self, r): self.b(0xB0 + R[r])
    def xor_r(self, r): self.b(0xA8 + R[r])
    def and_n(self, n): self.b(0xE6, n)
    def add_a_n(self, n): self.b(0xC6, n)
    def add_a_a(self): self.b(0x87)
    def cp_n(self, n): self.b(0xFE, n)
    def srl(self, r): self.b(0xCB, 0x38 + R[r])
    def jr(self, t, cc=None): self.rel(0x18 if cc is None else 0x20 + 8 * CC[cc], t)
    def djnz(self, t): self.rel(0x10, t)

    def link(self):
        for at, t, kind in self.fix:
            d = self.labels[t] - (at + 1)
            assert -128 <= d < 128, t
            self.out[at] = d & 0xFF
        return bytes(self.out)


def program():
    z = Asm()
    z.di()
    z.im1()
    z.ld_sp(STACK)
    z.ld_r_n('c', 0)            # the level (the APU starts at 0)
    z.ld_r_n('a', 0x2A)         # the DAC's register
    z.ld_mem_a(0x4000)
    z.label('idle')
    z.ld_a_mem(CMD)
    z.or_r('a')
    z.jr('idle', 'z')
    z.label('cmd')              # a command: taken, and done
    z.ld_r_r('b', 'a')
    z.xor_r('a')
    z.ld_mem_a(CMD)
    z.ld_r_n('a', 0x2A)
    z.ld_mem_a(0x4000)
    z.ld_r_r('a', 'b')
    z.cp_n(1)
    z.jr('idle', 'nz')          # 2: stop (the level stays, as the APU's does)
    z.exx()                     # the other set: hl = the next byte, bc = bytes left
    z.ld_hl_mem(SRC)
    z.ld_bc_mem(CNT)
    z.exx()
    z.ld_a_mem(DLY)
    z.ld_r_r('d', 'a')
    z.label('byte')
    z.exx()
    z.ld_r_r('a', 'b')
    z.or_r('c')
    z.jr('done', 'z')
    z.dec_bc()
    z.ld_r_r('a', '(hl)')
    z.inc_hl()
    z.exx()
    z.ld_r_r('e', 'a')
    z.ld_r_n('b', 4)            # four output samples a byte, two bits each
    z.label('out')
    z.ld_r_r('a', 'e')
    z.and_n(3)
    z.add_a_n(TABLE >> 8)
    z.ld_r_r('h', 'a')
    z.ld_r_r('l', 'c')
    z.ld_r_r('c', '(hl)')       # the level after the two bits
    z.srl('e')
    z.srl('e')
    z.ld_r_r('a', 'c')
    z.add_a_a()
    z.ld_mem_a(0x4001)
    z.ld_r_r('a', 'd')
    z.label('wait')
    z.dec_r('a')
    z.jr('wait', 'nz')
    z.djnz('out')
    z.ld_a_mem(CMD)             # a new command between bytes
    z.or_r('a')
    z.jr('cmd', 'nz')
    z.jr('byte')
    z.label('done')
    z.exx()
    z.jr('idle')
    return z.link()


def table():
    t = bytearray(4 * 256)
    for pair in range(4):
        for level in range(128):
            v = level
            for bit in (pair & 1, pair >> 1):
                if bit and v <= 125:
                    v += 2
                elif not bit and v >= 2:
                    v -= 2
            t[pair * 256 + level] = v
    return bytes(t)


# Z80 T-states: an output sample takes 103 + 16 * the delay count (with a
# byte's own work spread over its four); the APU's rate r takes
# 2 * PERIODS[r] NES CPU cycles for two bits, and the Z80 runs at exactly
# twice the NES CPU's clock.
PERIODS = [428, 380, 340, 320, 286, 254, 226, 214, 190, 160, 142, 128, 106, 84, 72, 54]


def delays():
    return [max(1, round((4 * p - 103) / 16)) for p in PERIODS]


def main():
    prog = program()
    assert len(prog) <= SAMPLES
    lines = ['| The Z80 sample player (tools/z80drv.py), and its table.',
             '\t.section .rodata.z80,"a"', '\t.globl z80_prog, z80_table, dmc_delays', 'z80_prog:']
    for i in range(0, len(prog), 16):
        lines.append('\t.byte ' + ', '.join(f'0x{x:02X}' for x in prog[i:i + 16]))
    lines += ['\t.even', 'z80_table:']
    t = table()
    for p in range(4):
        for i in range(0, 128, 16):
            lines.append('\t.byte ' + ', '.join(f'0x{x:02X}' for x in t[p * 256 + i:p * 256 + i + 16]))
    lines += ['dmc_delays:', '\t.byte ' + ', '.join(str(d) for d in delays()), '\t.even']
    open(sys.argv[1], 'w').write('\n'.join(lines) + '\n')
    # (and, beside it, the addresses for sound.s, as seen from the 68000)
    inc = ['| From tools/z80drv.py.', f'\t.equ Z80_CMD, 0xA0{CMD:04X}', f'\t.equ Z80_SRC, 0xA0{SRC:04X}',
           f'\t.equ Z80_CNT, 0xA0{CNT:04X}', f'\t.equ Z80_DLY, 0xA0{DLY:04X}',
           f'\t.equ Z80_TABLE, 0xA0{TABLE:04X}', f'\t.equ Z80_SAMPLES, 0x{SAMPLES:04X}',
           f'\t.equ Z80_PROG_LEN, {len(prog)}']
    open(sys.argv[1][:-2] + '.inc', 'w').write('\n'.join(inc) + '\n')


if __name__ == '__main__':
    main()
