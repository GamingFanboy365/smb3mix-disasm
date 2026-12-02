#!/usr/bin/env python3
"""objshots.py - a contact sheet of every object, to tell them apart.

    objshots.py baserom.nes sheet.png [FIRST LAST]

From a state taken in World 1-1 (tools/levelscan.py's), each object id is put
in a free slot just ahead of Mario with Objects_State = 1 (init), the game is
run for a few frames, and the area around the object is cut from nesemu.py's
rough picture. The crops go on one sheet, 12 to a row, 3x, in id order (ids $00-
$B3 and $E0-$FF unless FIRST/LAST are given); a thin bar under each crop is
white when the object was still there afterwards and dark when it had gone.
The sheet is for looking at, not for committing (it shows game graphics).
"""

import copy
import os
import sys

sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
import levelscan  # noqa: E402
import nesemu  # noqa: E402

SLOT = 5
CROP = 40
SCALE = 3
FRAMES = 12


def run_frames(n, k):
    line = 0
    lc = 341 / 3
    nxt = n.cycles + lc
    target = n.frame + k
    while n.frame < target:
        n.step()
        if n.cycles >= nxt:
            n.scanline(line)
            line += 1
            nxt += lc
            if line == 262:
                line = 0
                n.frame += 1
        if n.nmi_pending:
            n.nmi_pending = False
            n.interrupt(0xFFFA)
        elif n.irq_pending and not (n.p & 4):
            n.irq_pending = False
            n.interrupt(0xFFFE)


def shot(base, oid):
    n = copy.deepcopy(base)
    r = n.ram
    px = r[0x75] * 256 + r[0x90] + 40
    py = r[0x87] * 256 + r[0xA2] - 8
    r[0x0657 + SLOT] = oid
    r[0x0647 + SLOT] = 1
    r[0x91 + SLOT], r[0x76 + SLOT] = px & 0xFF, px >> 8
    r[0xA3 + SLOT], r[0x88 + SLOT] = py & 0xFF, py >> 8
    r[0xBE + SLOT] = r[0xD0 + SLOT] = 0
    try:
        run_frames(n, FRAMES)
    except nesemu.Halt:
        return None, False
    alive = r[0x0647 + SLOT] != 0
    # draw only the sprites, over black, into a 512x480 picture
    path = '/dev/null'
    img = render_sprites(n)
    ox = (px - (n.scroll_x + ((n.ppuctrl & 1) << 8))) % 512
    oy = (py - 0x100 if py >= 0x100 else py) % 480
    cx = max(0, min(512 - CROP, ox - CROP // 2 + 8))
    cy = max(0, min(480 - CROP, oy - CROP // 2 + 8))
    crop = [img[y][cx * 3:(cx + CROP) * 3] for y in range(cy, cy + CROP)]
    return crop, alive


def render_sprites(n):
    """Sprites at their screen positions (256x240 in a 512x480 frame)."""
    W, H = 512, 480
    img = [bytearray(W * 3) for _ in range(H)]
    tall = n.ppuctrl & 0x20
    for i in range(63, -1, -1):
        y, tile, at, x = n.oam[i * 4:i * 4 + 4]
        if y >= 0xEF:
            continue
        for row in range(16 if tall else 8):
            rr = (15 if tall else 7) - row if at & 0x80 else row
            if tall:
                addr = (tile & 1) * 0x1000 + (tile & 0xFE) * 16 + (16 if rr >= 8 else 0) + (rr & 7)
            else:
                addr = (0x1000 if n.ppuctrl & 8 else 0) + tile * 16 + rr
            lo, hi = n.chr_byte(addr), n.chr_byte(addr + 8)
            for col in range(8):
                b = 7 - col if not at & 0x40 else col
                c = ((lo >> b) & 1) | (((hi >> b) & 1) << 1)
                if c:
                    rgb = nesemu.NES_RGB[n.palette[0x10 + (at & 3) * 4 + c] & 0x3F]
                    px, py = x + col, y + 1 + row
                    if px < W and py < H:
                        img[py][px * 3:px * 3 + 3] = bytes(rgb)
    return img


def main():
    rom = open(sys.argv[1], 'rb').read()
    out = sys.argv[2]
    if len(sys.argv) > 3:
        ids = list(range(int(sys.argv[3], 16), int(sys.argv[4], 16) + 1))
    else:
        ids = list(range(0x00, 0xB4)) + list(range(0xE0, 0x100))
    base = levelscan.in_level_state(rom)
    # clear the other objects so only the new one is drawn
    for s in range(8):
        base.ram[0x0647 + s] = 0
    cols = 12
    rows = (len(ids) + cols - 1) // cols
    cell = CROP * SCALE + 6
    W, H = cols * cell, rows * cell
    sheet = [bytearray(W * 3) for _ in range(H)]
    for k, oid in enumerate(ids):
        crop, alive = shot(base, oid)
        gx, gy = (k % cols) * cell, (k // cols) * cell
        if crop:
            for y in range(CROP * SCALE):
                src = crop[y // SCALE]
                row = bytearray()
                for x in range(CROP):
                    row += bytes(src[x * 3:x * 3 + 3]) * SCALE
                sheet[gy + y][gx * 3:(gx + CROP * SCALE) * 3] = row
        bar = (230, 230, 230) if alive else (90, 0, 0)
        for x in range(CROP * SCALE):
            for t in (1, 2):
                sheet[gy + CROP * SCALE + t][(gx + x) * 3:(gx + x) * 3 + 3] = bytes(bar)
    nesemu.write_png(out, W, H, [bytes(r) for r in sheet])
    print(f'{out}: {len(ids)} objects, {cols} to a row (first id ${ids[0]:02X})')


if __name__ == '__main__':
    main()
