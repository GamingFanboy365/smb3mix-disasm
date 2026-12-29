#!/usr/bin/env python3
"""nesemu.py - a small headless NES (6502 + MMC3) for code/data logging.

It runs the game without drawing anything, to find out what the static tracer
can't: which bytes run as code, which are read as data, where indirect jumps
go, and which bank was mapped when code reached into the other window. The
PPU is modelled only as far as the game's logic depends on it (VBlank and NMI,
VRAM reads and writes, sprite 0 hit, the MMC3 scanline counter); there is no
sound.

    nesemu.py baserom.nes script.txt build/cdl [--frames N]

The input script lists, one per line, `FRAME BUTTONS` (from that frame on,
hold BUTTONS: any of A B s(elect) S(tart) U D L R, or - for none) and
`FRAME poke ADDR VALUE` (write RAM at the start of that frame) and
`FRAME shot FILE.png` (save a rough picture of the nametables and sprites) and
`FRAME autoplay [SEED]` (as --autoplay FRAME, below). Lines starting
with # are comments.

With --autoplay FRAME the script's input stops mattering from FRAME on: the
emulator then picks buttons from the game's state each frame (on the world
map it steps along the paths and presses A to enter a level; in a level it
runs and jumps), which reaches far more of the game than fixed input.

Output (files beside the given prefix):
  PREFIX.bin   one byte per PRG byte: 1 opcode, 2 operand, 4 read as data,
               8 jumped to (JSR/JMP/branch/interrupt/RTS-trick target)
  PREFIX.txt   windows each bank ran from, and cross-window references:
               "xref BANK INSN_ADDR TARGET_BANK" for each instruction in one
               bank that reached an address in another bank's window
"""

import argparse
import collections
import os
import sys

sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
from opcodes import OPCODES, MODE_SIZE  # noqa: E402

F_OP, F_ARG, F_READ, F_ENTRY = 1, 2, 4, 8

# Base cycles per opcode (official opcodes; page-crossing extras ignored)
CYCLES = {}
for _op, (_m, _mode) in OPCODES.items():
    c = {'imp': 2, 'acc': 2, 'imm': 2, 'zp': 3, 'zpx': 4, 'zpy': 4, 'abs': 4, 'abx': 4,
         'aby': 4, 'ind': 5, 'izx': 6, 'izy': 5, 'rel': 2}[_mode]
    if _m in ('ASL', 'LSR', 'ROL', 'ROR', 'INC', 'DEC') and _mode != 'acc':
        c = {'zp': 5, 'zpx': 6, 'abs': 6, 'abx': 7}[_mode]
    if _m in ('STA',) and _mode in ('abx', 'aby'):
        c = 5
    if _m == 'STA' and _mode == 'izy':
        c = 6
    if _m == 'JSR' or _m == 'RTS' or _m == 'RTI':
        c = 6
    if _m == 'JMP':
        c = 3 if _mode == 'abs' else 5
    if _m in ('PHA', 'PHP'):
        c = 3
    if _m in ('PLA', 'PLP'):
        c = 4
    if _m == 'BRK':
        c = 7
    CYCLES[_op] = c

BUTTON_BITS = {'A': 0x01, 'B': 0x02, 's': 0x04, 'S': 0x08, 'U': 0x10, 'D': 0x20,
               'L': 0x40, 'R': 0x80}


# An approximation of the 2C02's colours (RGB), for screenshots only
NES_RGB = [
    (84, 84, 84), (0, 30, 116), (8, 16, 144), (48, 0, 136), (68, 0, 100), (92, 0, 48),
    (84, 4, 0), (60, 24, 0), (32, 42, 0), (8, 58, 0), (0, 64, 0), (0, 60, 0), (0, 50, 60),
    (0, 0, 0), (0, 0, 0), (0, 0, 0),
    (152, 150, 152), (8, 76, 196), (48, 50, 236), (92, 30, 228), (136, 20, 176),
    (160, 20, 100), (152, 34, 32), (120, 60, 0), (84, 90, 0), (40, 114, 0), (8, 124, 0),
    (0, 118, 40), (0, 102, 120), (0, 0, 0), (0, 0, 0), (0, 0, 0),
    (236, 238, 236), (76, 154, 236), (120, 124, 236), (176, 98, 236), (228, 84, 236),
    (236, 88, 180), (236, 106, 100), (212, 136, 32), (160, 170, 0), (116, 196, 0),
    (76, 208, 32), (56, 204, 108), (56, 180, 204), (60, 60, 60), (0, 0, 0), (0, 0, 0),
    (236, 238, 236), (168, 204, 236), (188, 188, 236), (212, 178, 236), (236, 174, 236),
    (236, 174, 212), (236, 180, 176), (228, 196, 144), (204, 210, 120), (180, 222, 120),
    (168, 226, 144), (152, 226, 180), (160, 214, 228), (160, 162, 160), (0, 0, 0), (0, 0, 0),
]


def write_png(path, width, height, rows):
    """rows: list of bytes objects (RGB triples)."""
    import struct
    import zlib

    def chunk(tag, data):
        c = struct.pack('>I', len(data)) + tag + data
        return c + struct.pack('>I', zlib.crc32(tag + data) & 0xFFFFFFFF)
    raw = b''.join(b'\x00' + r for r in rows)
    png = b'\x89PNG\r\n\x1a\n' + chunk(b'IHDR', struct.pack('>IIBBBBB', width, height, 8, 2, 0, 0, 0))
    png += chunk(b'IDAT', zlib.compress(raw, 6)) + chunk(b'IEND', b'')
    open(path, 'wb').write(png)


class Halt(Exception):
    pass


class NES:
    # CPU cycles per scanline are multiplied by this: tools/lockstep.py runs a
    # faster NES (4), which never lags, as the reference for the port.
    speed = 1

    def __init__(self, rom, script):
        hdr = rom[:16]
        prg_size = hdr[4] * 0x4000
        chr_size = hdr[5] * 0x2000
        self.prg = rom[16:16 + prg_size]
        self.chr = rom[16 + prg_size:16 + prg_size + chr_size]
        self.nbanks = prg_size // 0x2000
        self.ram = bytearray(0x800)
        self.wram = bytearray(0x2000)
        self.cdl = bytearray(prg_size)
        self.windows = collections.defaultdict(set)     # bank -> windows it ran in
        self.xrefs = collections.defaultdict(set)       # (bank, insn) -> target banks
        # MMC3
        self.bank_select = 0
        self.regs = [0, 2, 4, 5, 6, 7, 0, 1]
        self.irq_latch = 0
        self.irq_counter = 0
        self.irq_reload = False
        self.irq_enabled = False
        self.irq_pending = False
        self.map = [0, 0, 0, 0]                          # bank in each 8 KB window
        self.update_map()
        # PPU
        self.ppuctrl = 0
        self.ppumask = 0
        self.ppustatus = 0
        self.oamaddr = 0
        self.oam = bytearray(256)
        self.vram = bytearray(0x800)
        self.palette = bytearray(32)
        self.w = 0
        self.v = 0
        self.t = 0
        self.readbuf = 0
        self.mirroring = 0
        self.scroll_x = self.scroll_y = 0
        # The picture, drawn a scanline at a time while self.picture is a
        # list: draw_line appends each line's 256 NES colours to it.
        self.picture = None
        self.line = 0
        self.fine_x = 0
        self.pic_t = 0              # the scroll as the PPU keeps it: to be,
        self.pic_v = 0              # and as the lines go
        # input
        self.script = script
        self.buttons = 0
        self.shift = 0
        self.strobe = 0
        # CPU
        self.a = self.x = self.y = 0
        self.sp = 0xFD
        self.p = 0x24
        self.cycles = 0
        self.frame = 0
        self.nmi_pending = False
        self.pc = self.read16(0xFFFC)
        self.mark_entry(self.pc)
        self.autoplay_from = None
        self.rnd = None
        self.map_dir = 'R'
        self.level_dir = 'R'
        self.level_frames = 0

    # -- mapper ---------------------------------------------------------------
    def update_map(self):
        last = self.nbanks - 1
        r6, r7 = self.regs[6] % self.nbanks, self.regs[7] % self.nbanks
        if self.bank_select & 0x40:
            self.map = [last - 1, r7, r6, last]
        else:
            self.map = [r6, r7, last - 1, last]

    def rom_index(self, addr):
        bank = self.map[(addr >> 13) & 3]
        return bank, bank * 0x2000 + (addr & 0x1FFF)

    # -- memory ---------------------------------------------------------------
    def read(self, addr):
        if addr < 0x2000:
            return self.ram[addr & 0x7FF]
        if addr >= 0x8000:
            bank, i = self.rom_index(addr)
            self.cdl[i] |= F_READ
            return self.prg[i]
        if addr >= 0x6000:
            return self.wram[addr - 0x6000]
        if addr < 0x4000:
            return self.ppu_read(addr & 7)
        if addr == 0x4016:
            v = self.shift & 1
            self.shift = (self.shift >> 1) | 0x80
            return v | 0x40
        if addr == 0x4017:
            return 0x40
        if addr == 0x4015:
            return 0
        return 0

    def read16(self, addr):
        return self.read(addr) | self.read((addr + 1) & 0xFFFF) << 8

    def write(self, addr, v):
        if addr < 0x2000:
            self.ram[addr & 0x7FF] = v
        elif addr >= 0x8000:
            self.mapper_write(addr, v)
        elif addr >= 0x6000:
            self.wram[addr - 0x6000] = v
        elif addr < 0x4000:
            self.ppu_write(addr & 7, v)
        elif addr == 0x4014:
            base = v << 8
            for i in range(256):
                self.oam[(self.oamaddr + i) & 0xFF] = self.read(base + i)
            self.cycles += 513
        elif addr == 0x4016:
            if self.strobe and not (v & 1):
                self.shift = self.buttons
            self.strobe = v & 1
            if self.strobe:
                self.shift = self.buttons

    def mapper_write(self, addr, v):
        even = not (addr & 1)
        r = addr & 0xE000
        if r == 0x8000:
            if even:
                self.bank_select = v
            else:
                self.regs[self.bank_select & 7] = v
            self.update_map()
        elif r == 0xA000:
            if even:
                self.mirroring = v & 1
        elif r == 0xC000:
            if even:
                self.irq_latch = v
            else:
                self.irq_counter = 0
                self.irq_reload = True
        else:
            if even:
                self.irq_enabled = False
                self.irq_pending = False
            else:
                self.irq_enabled = True

    # -- PPU ------------------------------------------------------------------
    def ppu_addr(self, a):
        a &= 0x3FFF
        if a < 0x2000:
            return ('chr', a)
        if a >= 0x3F00:
            i = a & 0x1F
            if i in (0x10, 0x14, 0x18, 0x1C):
                i -= 0x10
            return ('pal', i)
        a &= 0xFFF
        if self.mirroring:          # horizontal
            i = (a & 0x3FF) | ((a & 0x800) >> 1)
        else:                       # vertical
            i = a & 0x7FF
        return ('nt', i)

    def ppu_read(self, reg):
        if reg == 2:
            v = self.ppustatus
            self.ppustatus &= 0x7F
            self.w = 0
            return v
        if reg == 4:
            return self.oam[self.oamaddr]
        if reg == 7:
            kind, i = self.ppu_addr(self.v)
            if kind == 'pal':
                v = self.palette[i]
            else:
                v = self.readbuf
                self.readbuf = self.vram[i] if kind == 'nt' else self.chr_byte(i)
            self.v = (self.v + (32 if self.ppuctrl & 4 else 1)) & 0x7FFF
            return v
        return 0

    def chr_byte(self, a):
        # MMC3 CHR banking (1 KB units)
        inv = (self.bank_select & 0x80) >> 5
        slot = (a >> 10) ^ inv
        if slot < 4:
            bank = (self.regs[slot >> 1] & 0xFE) + (slot & 1)
        else:
            bank = self.regs[slot - 2]
        return self.chr[(bank * 0x400 + (a & 0x3FF)) % max(1, len(self.chr))] if self.chr else 0

    def ppu_write(self, reg, v):
        if reg == 0:
            if not (self.ppuctrl & 0x80) and (v & 0x80) and (self.ppustatus & 0x80):
                self.nmi_pending = True
            self.ppuctrl = v
            self.t = (self.t & 0x73FF) | ((v & 3) << 10)
            self.pic_t = (self.pic_t & 0x73FF) | ((v & 3) << 10)
        elif reg == 1:
            self.ppumask = v
        elif reg == 3:
            self.oamaddr = v
        elif reg == 4:
            self.oam[self.oamaddr] = v
            self.oamaddr = (self.oamaddr + 1) & 0xFF
        elif reg == 5:
            if self.w == 0:
                self.scroll_x = v
                self.fine_x = v & 7
                self.pic_t = (self.pic_t & 0x7FE0) | (v >> 3)
            else:
                self.scroll_y = v
                self.pic_t = (self.pic_t & 0x0C1F) | ((v & 7) << 12) | ((v & 0xF8) << 2)
            self.w ^= 1
        elif reg == 6:
            if self.w == 0:
                self.t = (self.t & 0x00FF) | ((v & 0x3F) << 8)
            else:
                self.t = (self.t & 0x7F00) | v
                self.v = self.t
                self.pic_t = self.pic_v = self.t
            self.w ^= 1
        elif reg == 7:
            kind, i = self.ppu_addr(self.v)
            if kind == 'pal':
                self.palette[i] = v
            elif kind == 'nt':
                self.vram[i] = v
            self.v = (self.v + (32 if self.ppuctrl & 4 else 1)) & 0x7FFF

    def draw_line(self, line):
        """One line of the picture, with the scroll, banks, palette and
        PPUMASK as they are now; at most eight sprites, as on the NES.
        Called halfway along the line: a change made during a line shows on
        it if it comes in its first half."""
        mask = self.ppumask
        out = [0] * 256                 # palette index: 0 the backdrop
        v = self.pic_v
        if mask & 0x08:
            base = 0x1000 if self.ppuctrl & 0x10 else 0
            fy = v >> 12
            row = []
            for _ in range(33):
                tile = self.vram[self.ppu_addr(0x2000 | (v & 0xFFF))[1]]
                attr = self.vram[self.ppu_addr(0x23C0 | (v & 0xC00) | ((v >> 4) & 0x38)
                                               | ((v >> 2) & 7))[1]]
                pal = ((attr >> (((v >> 4) & 4) | (v & 2))) & 3) << 2
                lo = self.chr_byte(base + tile * 16 + fy)
                hi = self.chr_byte(base + tile * 16 + fy + 8)
                for b in range(7, -1, -1):
                    c = ((lo >> b) & 1) | (((hi >> b) & 1) << 1)
                    row.append(pal | c if c else 0)
                v = v ^ 0x41F if v & 0x1F == 0x1F else v + 1
            out = row[self.fine_x:self.fine_x + 256]
            if not mask & 0x02:
                out[:8] = [0] * 8
        if mask & 0x10:
            height = 16 if self.ppuctrl & 0x20 else 8
            done = [False] * 256        # the first sprite with a pixel there has it,
            found = 0                   # though the background then hide it
            for n in range(0, 256, 4):
                y, tile, at, x = self.oam[n:n + 4]
                r = line - y - 1
                if y >= 0xEF or not 0 <= r < height:
                    continue
                found += 1
                if found > 8:
                    break
                if at & 0x80:
                    r = height - 1 - r
                if height == 16:
                    addr = (tile & 1) * 0x1000 + (tile & 0xFE) * 16 + (r & 8) * 2 + (r & 7)
                else:
                    addr = (0x1000 if self.ppuctrl & 8 else 0) + tile * 16 + r
                lo, hi = self.chr_byte(addr), self.chr_byte(addr + 8)
                for col in range(8):
                    b = col if at & 0x40 else 7 - col
                    c = ((lo >> b) & 1) | (((hi >> b) & 1) << 1)
                    px = x + col
                    if c and px < 256 and not done[px] and (px >= 8 or mask & 0x04):
                        done[px] = True
                        if not (at & 0x20 and out[px]):
                            out[px] = 0x10 | (at & 3) << 2 | c
        self.picture.append(bytes(self.palette[i] & 0x3F for i in out))

    def next_line(self):
        """Dots 256-257: the scroll goes down a line, and back to the left."""
        if self.ppumask & 0x18:
            v = self.pic_v
            if v & 0x7000 != 0x7000:
                v += 0x1000
            else:
                v &= 0x0FFF
                y = (v >> 5) & 31
                if y == 29:
                    y, v = 0, v ^ 0x0800
                else:
                    y = (y + 1) & 31
                v = (v & 0x7C1F) | (y << 5)
            self.pic_v = (v & 0x7BE0) | (self.pic_t & 0x041F)

    def scanline(self, line):
        self.line = line + 1            # (the line that starts)
        rendering = self.ppumask & 0x18
        if line == 241:
            self.ppustatus |= 0x80
            if self.ppuctrl & 0x80:
                self.nmi_pending = True
        elif line == 261:
            self.ppustatus &= 0x1F
        if self.picture is None:
            self.clock_irq(line)
        elif line == 261 and rendering:
            self.pic_v = self.pic_t

    def clock_irq(self, line):
        if (line < 240 or line == 261) and self.ppumask & 0x18:
            if line == (self.oam[0] + 1) and line < 240:
                self.ppustatus |= 0x40
            if self.irq_counter == 0 or self.irq_reload:
                self.irq_counter = self.irq_latch
                self.irq_reload = False
            else:
                self.irq_counter -= 1
            if self.irq_counter == 0 and self.irq_enabled:
                self.irq_pending = True

    def screenshot(self, path):
        """All four nametables (512x480) with the sprites drawn where the
        current scroll puts the screen. Rough: one CHR setting for the whole
        picture, no mid-frame changes."""
        W, H = 512, 480
        img = [bytearray(W * 3) for _ in range(H)]
        bgbase = 0x1000 if self.ppuctrl & 0x10 else 0
        for ty in range(60):
            for tx in range(64):
                nt = (ty // 30) * 2 + (tx // 32)
                cx, cy = tx % 32, ty % 30
                ntaddr = 0x2000 + nt * 0x400
                kind, ti = self.ppu_addr(ntaddr + cy * 32 + cx)
                tile = self.vram[ti]
                kind, ai = self.ppu_addr(ntaddr + 0x3C0 + (cy // 4) * 8 + cx // 4)
                attr = self.vram[ai]
                shift = ((cy % 4) // 2) * 4 + ((cx % 4) // 2) * 2
                pal = (attr >> shift) & 3
                for row in range(8):
                    lo = self.chr_byte(bgbase + tile * 16 + row)
                    hi = self.chr_byte(bgbase + tile * 16 + row + 8)
                    line = img[ty * 8 + row]
                    for col in range(8):
                        c = ((lo >> (7 - col)) & 1) | (((hi >> (7 - col)) & 1) << 1)
                        rgb = NES_RGB[self.palette[(pal * 4 + c) if c else 0] & 0x3F]
                        o = (tx * 8 + col) * 3
                        line[o:o + 3] = bytes(rgb)
        tall = self.ppuctrl & 0x20
        sx = self.scroll_x + ((self.ppuctrl & 1) << 8)
        sy = self.scroll_y + ((self.ppuctrl & 2) and 240)
        for n in range(63, -1, -1):
            y, tile, at, x = self.oam[n * 4:n * 4 + 4]
            if y >= 0xEF:
                continue
            for row in range(16 if tall else 8):
                r = (15 if tall else 7) - row if at & 0x80 else row
                if tall:
                    base = (tile & 1) * 0x1000 + (tile & 0xFE) * 16
                    addr = base + (16 if r >= 8 else 0) + (r & 7)
                else:
                    addr = (0x1000 if self.ppuctrl & 8 else 0) + tile * 16 + r
                lo, hi = self.chr_byte(addr), self.chr_byte(addr + 8)
                py = (sy + y + 1 + row) % H
                for col in range(8):
                    b = 7 - col if not at & 0x40 else col
                    c = ((lo >> b) & 1) | (((hi >> b) & 1) << 1)
                    if c:
                        rgb = NES_RGB[self.palette[0x10 + (at & 3) * 4 + c] & 0x3F]
                        px = (sx + x + col) % W
                        img[py][px * 3:px * 3 + 3] = bytes(rgb)
        write_png(path, W, H, [bytes(r) for r in img])

    # -- CDL ------------------------------------------------------------------
    def mark_entry(self, addr):
        if addr >= 0x8000:
            bank, i = self.rom_index(addr)
            self.cdl[i] |= F_ENTRY

    # -- CPU ------------------------------------------------------------------
    def push(self, v):
        self.ram[0x100 + self.sp] = v
        self.sp = (self.sp - 1) & 0xFF

    def pull(self):
        self.sp = (self.sp + 1) & 0xFF
        return self.ram[0x100 + self.sp]

    def interrupt(self, vector):
        self.push(self.pc >> 8)
        self.push(self.pc & 0xFF)
        self.push((self.p | 0x20) & ~0x10)
        self.p |= 0x04
        self.pc = self.read16(vector)
        self.mark_entry(self.pc)
        self.cycles += 7

    def setnz(self, v):
        self.p = (self.p & 0x7D) | (v & 0x80) | (0 if v else 0x02)
        return v

    def operand_addr(self, mode, lo, hi):
        """Effective address from the instruction's operand bytes."""
        if mode == 'zp':
            return lo
        if mode == 'zpx':
            return (lo + self.x) & 0xFF
        if mode == 'zpy':
            return (lo + self.y) & 0xFF
        if mode == 'abs':
            return lo | hi << 8
        if mode == 'abx':
            return ((lo | hi << 8) + self.x) & 0xFFFF
        if mode == 'aby':
            return ((lo | hi << 8) + self.y) & 0xFFFF
        if mode == 'izx':
            z = (lo + self.x) & 0xFF
            return self.ram[z] | self.ram[(z + 1) & 0xFF] << 8
        if mode == 'izy':
            return ((self.ram[lo] | self.ram[(lo + 1) & 0xFF] << 8) + self.y) & 0xFFFF
        if mode == 'ind':
            a = lo | hi << 8
            return self.read(a) | self.read((a & 0xFF00) | ((a + 1) & 0xFF)) << 8
        raise Halt(mode)

    def step(self):
        pc = self.pc
        if pc < 0x8000:
            raise Halt(f'executing RAM at ${pc:04X}')
        bank, i = self.rom_index(pc)
        op = self.prg[i]
        if op not in OPCODES:
            raise Halt(f'unofficial opcode ${op:02X} at ${pc:04X} (bank {bank})')
        mnem, mode = OPCODES[op]
        size = MODE_SIZE[mode]
        cdl = self.cdl
        cdl[i] |= F_OP
        for k in range(1, size):
            cdl[i + k] |= F_ARG
        self.windows[bank].add(pc & 0xE000)
        self.cycles += CYCLES[op]
        nxt = (pc + size) & 0xFFFF

        # Cross-window references: absolute operands into a switchable window
        # other than the one this instruction runs from.
        if size == 3 and mode != 'ind':
            raw = self.prg[i + 1] | self.prg[i + 2] << 8
            if 0xA000 <= raw < 0xE000 and (raw & 0xE000) != (pc & 0xE000) and \
                    mnem not in ('STA', 'STX', 'STY'):
                self.xrefs[(bank, pc)].add(self.map[(raw >> 13) & 3])

        if mode == 'imm':
            val = self.prg[i + 1]
        elif mode in ('imp', 'acc', 'rel'):
            val = None
        elif mnem in ('JMP', 'JSR'):
            val = None
        else:
            ea = self.operand_addr(mode, self.prg[i + 1],
                                   self.prg[i + 2] if size == 3 else 0)

        p = self.p
        if mnem == 'LDA':
            self.a = self.setnz(val if mode == 'imm' else self.read(ea))
        elif mnem == 'LDX':
            self.x = self.setnz(val if mode == 'imm' else self.read(ea))
        elif mnem == 'LDY':
            self.y = self.setnz(val if mode == 'imm' else self.read(ea))
        elif mnem == 'STA':
            self.write(ea, self.a)
        elif mnem == 'STX':
            self.write(ea, self.x)
        elif mnem == 'STY':
            self.write(ea, self.y)
        elif mode == 'rel':
            off = self.prg[i + 1]
            cond = {'BPL': not p & 0x80, 'BMI': p & 0x80, 'BVC': not p & 0x40, 'BVS': p & 0x40,
                    'BCC': not p & 0x01, 'BCS': p & 0x01, 'BNE': not p & 0x02,
                    'BEQ': p & 0x02}[mnem]
            if cond:
                nxt = (nxt + (off - 256 if off > 127 else off)) & 0xFFFF
                self.cycles += 1
                self.mark_entry(nxt)
        elif mnem == 'JSR':
            target = self.prg[i + 1] | self.prg[i + 2] << 8
            ret = (pc + 2) & 0xFFFF
            self.push(ret >> 8)
            self.push(ret & 0xFF)
            nxt = target
            self.mark_entry(nxt)
        elif mnem == 'JMP':
            if mode == 'abs':
                nxt = self.prg[i + 1] | self.prg[i + 2] << 8
            else:
                nxt = self.operand_addr('ind', self.prg[i + 1], self.prg[i + 2])
            self.mark_entry(nxt)
        elif mnem == 'RTS':
            lo = self.pull()
            nxt = ((self.pull() << 8 | lo) + 1) & 0xFFFF
            # a return to just after a JSR is ordinary; anything else is a jump
            if nxt >= 0x8000:
                b2, i2 = self.rom_index((nxt - 3) & 0xFFFF)
                if self.prg[i2] != 0x20:
                    self.mark_entry(nxt)
        elif mnem == 'RTI':
            self.p = (self.pull() & 0xEF) | 0x20
            lo = self.pull()
            nxt = self.pull() << 8 | lo
        elif mnem in ('ADC', 'SBC'):
            m = val if mode == 'imm' else self.read(ea)
            if mnem == 'SBC':
                m ^= 0xFF
            s = self.a + m + (p & 1)
            r = s & 0xFF
            ov = (~(self.a ^ m) & (self.a ^ r) & 0x80)
            self.p = (p & 0x3C) | (0x01 if s > 0xFF else 0) | (0x40 if ov else 0) | \
                (r & 0x80) | (0 if r else 0x02)
            self.a = r
        elif mnem in ('AND', 'ORA', 'EOR'):
            m = val if mode == 'imm' else self.read(ea)
            self.a = self.setnz(self.a & m if mnem == 'AND' else
                                self.a | m if mnem == 'ORA' else self.a ^ m)
        elif mnem in ('CMP', 'CPX', 'CPY'):
            m = val if mode == 'imm' else self.read(ea)
            r = {'CMP': self.a, 'CPX': self.x, 'CPY': self.y}[mnem]
            d = (r - m) & 0xFF
            self.p = (p & 0x7C) | (1 if r >= m else 0) | (d & 0x80) | (0 if d else 0x02)
        elif mnem == 'BIT':
            m = self.read(ea)
            self.p = (p & 0x3D) | (m & 0xC0) | (0 if self.a & m else 0x02)
        elif mnem in ('ASL', 'LSR', 'ROL', 'ROR'):
            m = self.a if mode == 'acc' else self.read(ea)
            c = p & 1
            if mnem == 'ASL':
                nc, r = m >> 7, (m << 1) & 0xFF
            elif mnem == 'LSR':
                nc, r = m & 1, m >> 1
            elif mnem == 'ROL':
                nc, r = m >> 7, ((m << 1) | c) & 0xFF
            else:
                nc, r = m & 1, (m >> 1) | (c << 7)
            self.p = (p & 0xFE) | nc
            self.setnz(r)
            if mode == 'acc':
                self.a = r
            else:
                self.write(ea, r)
        elif mnem in ('INC', 'DEC'):
            r = (self.read(ea) + (1 if mnem == 'INC' else -1)) & 0xFF
            self.write(ea, self.setnz(r))
        elif mnem == 'INX':
            self.x = self.setnz((self.x + 1) & 0xFF)
        elif mnem == 'DEX':
            self.x = self.setnz((self.x - 1) & 0xFF)
        elif mnem == 'INY':
            self.y = self.setnz((self.y + 1) & 0xFF)
        elif mnem == 'DEY':
            self.y = self.setnz((self.y - 1) & 0xFF)
        elif mnem == 'TAX':
            self.x = self.setnz(self.a)
        elif mnem == 'TAY':
            self.y = self.setnz(self.a)
        elif mnem == 'TXA':
            self.a = self.setnz(self.x)
        elif mnem == 'TYA':
            self.a = self.setnz(self.y)
        elif mnem == 'TSX':
            self.x = self.setnz(self.sp)
        elif mnem == 'TXS':
            self.sp = self.x
        elif mnem == 'PHA':
            self.push(self.a)
        elif mnem == 'PHP':
            self.push(p | 0x30)
        elif mnem == 'PLA':
            self.a = self.setnz(self.pull())
        elif mnem == 'PLP':
            self.p = (self.pull() & 0xEF) | 0x20
        elif mnem in ('CLC', 'SEC', 'CLI', 'SEI', 'CLV', 'CLD', 'SED'):
            bit = {'C': 0x01, 'I': 0x04, 'V': 0x40, 'D': 0x08}[mnem[2]]
            self.p = (p | bit) if mnem[0] == 'S' else (p & ~bit)
        elif mnem == 'NOP':
            pass
        elif mnem == 'BRK':
            raise Halt(f'BRK at ${pc:04X} (bank {bank})')
        else:
            raise Halt(f'unhandled {mnem}')
        self.pc = nxt

    # -- main loop ------------------------------------------------------------
    def run(self, frames):
        line = 0
        line_cycles = 341 / 3 * self.speed
        next_line = line_cycles
        events = collections.defaultdict(list)
        for f, kind, a, b in self.script:
            events[f].append((kind, a, b))
        self.apply_events(events, 0)
        # A picture's line also stops at dots 128 (it is drawn), 256 (the
        # scroll moves on) and 260 (the MMC3 counts it); without one, all is
        # done at the line's end.
        dots = [128, 256, 260]
        part = 0
        while self.frame < frames:
            self.step()
            while (self.picture is not None and part < 3
                   and self.cycles >= next_line - (341 - dots[part]) / 3 * self.speed):
                if part == 0 and line < 240:
                    self.draw_line(line)
                elif part == 1 and line < 240:
                    self.next_line()
                elif part == 2:
                    self.clock_irq(line)
                part += 1
            if self.cycles >= next_line:
                self.scanline(line)
                part = 0
                line += 1
                next_line += line_cycles
                if line == 262:
                    line = 0
                    self.frame += 1
                    self.apply_events(events, self.frame)
                    if self.autoplay_from is not None and self.frame >= self.autoplay_from:
                        self.autoplay_step()
            if self.nmi_pending:
                self.nmi_pending = False
                self.interrupt(0xFFFA)
            elif self.irq_pending and not (self.p & 0x04):
                self.irq_pending = False
                self.interrupt(0xFFFE)

    def autoplay_step(self):
        """Choose this frame's buttons from the game's state: on the world
        map (Level_Tileset $070A = 0) step along the paths and press A to
        enter; in a level, run and jump."""
        rnd = self.rnd
        f = self.frame - self.autoplay_from
        if self.ram[0x070A] == 0:                 # world map
            phase = f % 100
            if phase == 0:
                self.map_dir = rnd.choice('RRDDUULR')
            if phase < 6:
                self.buttons = BUTTON_BITS[self.map_dir]
            elif 70 <= phase < 76:
                self.buttons = BUTTON_BITS['A']
            else:
                self.buttons = 0
            self.level_frames = 0
        else:
            self.level_frames += 1
            if self.level_frames % 600 == 1:
                self.level_dir = rnd.choice('RRRRL')
            b = BUTTON_BITS[self.level_dir] | BUTTON_BITS['B']
            phase = self.level_frames % 50
            if phase < 22:
                b |= BUTTON_BITS['A']             # jump (held for height)
            if rnd.random() < 0.02:
                b |= BUTTON_BITS[rnd.choice('UD')]
            if self.level_frames > 2400 and self.level_frames % 1200 < 200:
                b = BUTTON_BITS[rnd.choice('LRUD')] | BUTTON_BITS['A']   # unstick
            self.buttons = b

    def apply_events(self, events, frame):
        for kind, a, b in events.get(frame, ()):
            if kind == 'buttons':
                self.buttons = a
            elif kind == 'poke':
                self.write(a, b)
            elif kind == 'shot':
                self.screenshot(a)
            elif kind == 'autoplay':
                import random
                self.autoplay_from = frame
                self.rnd = random.Random(a)


def parse_script(path):
    out = []
    for raw in open(path):
        line = raw.split('#', 1)[0].strip()
        if not line:
            continue
        w = line.split()
        f = int(w[0])
        if len(w) > 1 and w[1].lower() == 'shot':
            out.append((f, 'shot', w[2], None))
        elif len(w) > 1 and w[1].lower() == 'autoplay':
            out.append((f, 'autoplay', int(w[2]) if len(w) > 2 else 1, None))
        elif len(w) > 1 and w[1].lower() == 'poke':
            out.append((f, 'poke', int(w[2], 16), int(w[3], 16)))
        else:
            bits = 0
            for ch in (w[1] if len(w) > 1 else '-'):
                bits |= BUTTON_BITS.get(ch, 0)
            out.append((f, 'buttons', bits, None))
    return out


def merge_write(prefix, nes):
    """Merge this run's log into PREFIX.bin / PREFIX.txt (several runs add up)."""
    binp, txtp = prefix + '.bin', prefix + '.txt'
    cdl = bytearray(nes.cdl)
    if os.path.exists(binp):
        old = open(binp, 'rb').read()
        if len(old) == len(cdl):
            for k in range(len(cdl)):
                cdl[k] |= old[k]
    windows = collections.defaultdict(set, {b: set(w) for b, w in nes.windows.items()})
    xrefs = collections.defaultdict(set, {k: set(v) for k, v in nes.xrefs.items()})
    if os.path.exists(txtp):
        for line in open(txtp):
            w = line.split()
            if not w:
                continue
            if w[0] == 'window':
                windows[int(w[1])] |= {int(x, 16) for x in w[2:]}
            elif w[0] == 'xref':
                xrefs[(int(w[1]), int(w[2], 16))].add(int(w[3]))
    open(binp, 'wb').write(cdl)
    with open(txtp, 'w') as f:
        for b in sorted(windows):
            f.write(f'window {b} ' + ' '.join(f'{x:04X}' for x in sorted(windows[b])) + '\n')
        for (b, a) in sorted(xrefs):
            for tb in sorted(xrefs[(b, a)]):
                f.write(f'xref {b} {a:04X} {tb}\n')
    return cdl


def main():
    ap = argparse.ArgumentParser()
    ap.add_argument('rom')
    ap.add_argument('script')
    ap.add_argument('prefix')
    ap.add_argument('--frames', type=int, default=600)
    ap.add_argument('--ramdump', help='write the 2 KB of RAM here at the end')
    ap.add_argument('--autoplay', type=int, metavar='FRAME',
                    help='from FRAME on, choose input from the game state (map: walk the '
                         'paths and enter levels; level: run and jump)')
    ap.add_argument('--seed', type=int, default=1, help='random seed for --autoplay')
    args = ap.parse_args()
    rom = open(args.rom, 'rb').read()
    nes = NES(rom, parse_script(args.script))
    if args.autoplay is not None:
        import random
        nes.autoplay_from = args.autoplay
        nes.rnd = random.Random(args.seed)
    err = None
    try:
        nes.run(args.frames)
    except Halt as e:
        err = str(e)
    if args.ramdump:
        open(args.ramdump, 'wb').write(bytes(nes.ram) + bytes(nes.wram))
    os.makedirs(os.path.dirname(os.path.abspath(args.prefix)), exist_ok=True)
    cdl = merge_write(args.prefix, nes)
    code = sum(1 for c in cdl if c & (F_OP | F_ARG))
    print(f'frames {nes.frame}, cycles {nes.cycles}; code bytes logged so far {code}'
          + (f'; stopped: {err}' if err else ''))


if __name__ == '__main__':
    main()
