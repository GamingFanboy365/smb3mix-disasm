#!/usr/bin/env python3
"""emu_scripts.py - write the input scripts for tools/nesemu.py (info/emu/).

    emu_scripts.py info/emu

Each script reaches the game's debug menu (the button code on the title
screen, then A held through the next screen) and uses it:

  worldN.txt    Compl World = N, Start: plays World N from its map, wandering
                the map and entering levels with varied input (seeded, so the
                same script comes out every time)
  ending.txt, ending2.txt   the two Ending items
  soundtest.txt             Sound Test, stepping through the sounds
  worldendN.txt World End = N: starts World N's last stage, then lets
                nesemu.py's autoplay play on (the stage, then the map)

Starting a world with Compl World leaves Mario unable to walk on the map
(seen in furb_cli as well), so worldN.txt only covers the map screens of
worlds 2-9; worldendN.txt is what reaches their stages.

The menu's items, top to bottom: Sound Test, World End, Ending, Ending 2,
Get Star, Compl World, Start. Up/Down move the cursor, Left/Right change the
value, Start chooses.
"""

import os
import random
import sys

MENU_OPEN = 960            # the frame by which the menu is up


def menu_prefix():
    lines = ['0 -']
    f = 250
    for k in 'UUDDLRLRBA':                 # the button code
        lines += [f'{f} {k}', f'{f + 4} -']
        f += 10
    f += 20
    for _ in range(3):                     # Start, then hold A into the menu
        lines += [f'{f} S', f'{f + 4} A', f'{f + 150} -']
        f += 200
    return lines


def taps(keys, f, gap=12):
    out = []
    for k in keys:
        out += [f'{f} {k}', f'{f + 4} -']
        f += gap
    return out, f


def play(rnd, f, end):
    """Wander the map and play levels with varied input until frame `end`."""
    out = []
    while f < end:
        # Map: one step (mostly right, the way paths usually lead from
        # START), wait for the walk to finish, then try to enter.
        d = rnd.choice('RRRRDDUL')
        out += [f'{f} {d}', f'{f + 6} -', f'{f + 70} A', f'{f + 76} -']
        f += 220
        stop = min(end, f + rnd.randint(600, 1500))
        d = rnd.choice('RRRL')
        while f < stop:
            out.append(f'{f} {d}{rnd.choice(["", "B", "A", "BA", "DB", "U"])}')
            f += rnd.randint(10, 45)
        out.append(f'{f} -')
        f += 60
    return out


def world_script(n, frames):
    rnd = random.Random(1000 + n)
    lines = menu_prefix()
    t, f = taps('D' * 5 + 'R' * n + 'D', MENU_OPEN)   # Compl World = n, then Start item
    lines += t
    lines += [f'{f} S', f'{f + 4} -']                 # start the game
    f += 150
    lines += [f'{f} A', f'{f + 4} -']                 # character select: player 1
    f += 250
    lines += play(rnd, f, frames)
    return lines


def world_end_script(n, frames):
    """World End = n starts World n+1's last stage; autoplay takes over
    from there (the stage, then the map once Mario dies or finishes)."""
    lines = menu_prefix()
    t, f = taps('D' + 'R' * n, MENU_OPEN)
    lines += t
    lines += [f'{f} S', f'{f + 4} -']
    f += 194
    lines += [f'{f} A', f'{f + 4} -']        # character select: player 1
    lines += [f'{f + 200} autoplay {500 + n}']
    return lines


def item_script(down, extra, frames):
    lines = menu_prefix()
    t, f = taps('D' * down, MENU_OPEN)
    lines += t
    lines += [f'{f} S', f'{f + 4} -']
    f += 60
    while f < frames - 20:                 # keep pressing through text and scenes
        lines += [f'{f} {extra}', f'{f + 4} -']
        f += 90
    return lines


def sound_script(frames):
    lines = menu_prefix()
    f = MENU_OPEN
    while f < frames - 40:                 # next sound, choose it, let it play
        lines += [f'{f} R', f'{f + 4} -', f'{f + 10} S', f'{f + 14} -']
        f += 120
    return lines


def write(path, header, lines):
    lines = sorted(set(lines), key=lambda l: (int(l.split()[0]), l))
    with open(path, 'w') as out:
        out.write('\n'.join(header + lines) + '\n')


def main():
    outdir = sys.argv[1] if len(sys.argv) > 1 else 'info/emu'
    os.makedirs(outdir, exist_ok=True)
    frames = 9000
    for n in range(9):
        name = f'world{n + 1}.txt'
        write(os.path.join(outdir, name),
              [f'# World {n + 1} from the debug menu, then varied play (tools/emu_scripts.py).',
               f'# Run: python3 tools/nesemu.py baserom.nes info/emu/{name} build/cdl-w{n + 1} '
               f'--frames {frames}'],
              world_script(n, frames))
    for n in range(9):
        name = f'worldend{n + 1}.txt'
        write(os.path.join(outdir, name),
              [f'# World {n + 1}\'s last stage from the debug menu (World End), then autoplay',
               f'# (tools/emu_scripts.py). Run: python3 tools/nesemu.py baserom.nes '
               f'info/emu/{name} build/cdl-we{n + 1} --frames {frames}'],
              world_end_script(n, frames))
    for name, down in (('ending.txt', 2), ('ending2.txt', 3)):
        write(os.path.join(outdir, name),
              [f'# The debug menu\'s {name[:-4]} item (tools/emu_scripts.py).',
               f'# Run: python3 tools/nesemu.py baserom.nes info/emu/{name} build/cdl-{name[:-4]} '
               f'--frames 6000'],
              item_script(down, 'A', 6000))
    write(os.path.join(outdir, 'soundtest.txt'),
          ['# The debug menu\'s Sound Test, stepping through the sounds (tools/emu_scripts.py).',
           '# Run: python3 tools/nesemu.py baserom.nes info/emu/soundtest.txt build/cdl-sound '
           '--frames 6000'],
          sound_script(6000))


if __name__ == '__main__':
    main()
