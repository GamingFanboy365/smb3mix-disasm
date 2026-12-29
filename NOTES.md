# Working notes

How the disassembly gets done and checked, for whoever picks it up next.
README.md has the build and the progress figures.

## Rules

- **CC0, written here.** Everything in this repository is original work released
  under CC0. Other disassemblies (such as the public Super Mario Bros. 3 one)
  and emulators (such as FamiDrive-MD) may be read as references for facts:
  what a routine does, where a table is. Never copy their text, labels,
  comments or code into this repository, and never add their files to it
  (keep them outside the repository, or in `reference/`, which is gitignored).
- **Bring your own ROM.** Never commit ROMs, IPS patches, CHR graphics or build
  output. The build reads the CHR-ROM from the user's `baserom.nes`.
- **Byte-exact, always.** Every change must still rebuild the original ROM
  (`python3 tools/build.py` prints `OK`). Commit only when it does.
- Commit and push at each milestone; updates go to `main`.

## What "complete" means

The disassembly exists for a native Genesis / Mega Drive port, so a byte-exact
rebuild isn't enough. Complete means:

1. Every PRG byte is classified: code, data of a known format and length, or
   free space.
2. Every reference is symbolic: no ROM address appears as a bare number in an
   operand or a pointer table, so code and data can move (the source would
   still build correctly if a byte were inserted).
3. Every routine, table and RAM variable has a meaningful name, and the data
   formats (levels, objects, music, maps) are documented.

README's progress section measures 1 and 3; 2 is checked by the shift test
(below): build with an extra byte in each bank and compare behaviour.

## How the source is made (for now)

`tools/disasm.py` traces code from the vectors, the inline jump tables after
`JSR $FE5F`, Mix's far-call routines (`$FE74` maps a bank at $A000, `$FE95` at
$C000, with the bank in A and the target in $67/$68), and the entry points in
`info/disasm.cfg`, then writes `src/prg/`. While the tracer is improving, the
generated files are rebuilt from the configuration: add knowledge to
`info/disasm.cfg` (entry points, names, data ranges), not to `src/prg/`. Once
the code is fully traced, the source becomes the place to edit, and the
generator retires.

## Running the game (code/data log)

`tools/nesemu.py` is a small headless NES (6502, MMC3, just enough PPU) that
plays the game from an input script (`info/emu/*.txt`) and logs which PRG
bytes ran as code, which were read as data, where jumps went, and which bank
each reach into the other window found. `tools/cdl2info.py` turns the log into
`info/cdl.txt` (addresses only), which the tracer uses for entry points and to
resolve cross-window references; it also checks the bank windows in
`info/disasm.cfg` against where code actually ran. Scripts can save rough
screenshots (`FRAME shot file.png`) to see where the game is.

    python3 tools/nesemu.py baserom.nes info/emu/world1.txt build/cdl --frames 5000
    python3 tools/cdl2info.py build/cdl info/cdl.txt --base info/disasm.cfg
    python3 tools/build.py --regen

Several runs into the same `build/cdl` prefix add up, and `cdl2info.py`
merges any number of logs.

Starting from the debug menu leaves the game in a state the normal game
never reaches, and furb_cli shows the same results as nesemu.py: after
Compl World, Mario cannot walk on the map; after World End, clearing or
losing the stage leads to the next world's map, and a moment later the
game runs off into RAM (nesemu.py stops: "executing RAM"; furb_cli shows
the screen breaking up and the title screen coming back). So these are the
game's own behaviour under the debug menu, not emulator faults.

`tools/emu_scripts.py` writes the scripts in `info/emu/`. Most of them use
the game's debug menu: on the title screen enter Up Up Down Down Left Right
Left Right B A, press Start and hold A through the next screen. Its Compl
World item picks the world a game starts in, so `worldN.txt` plays World N
directly; `ending.txt`, `ending2.txt` and `soundtest.txt` run its other
items. `furb_cli` (an accurate emulator the owner supplied, run only as an
outside reference) agrees with `nesemu.py` on the World 1 map, apart from
scratch RAM, the stack and sound state.

## Shift test (can the source move?)

`tools/shifttest.py baserom.nes SCRIPT FRAMES [BANK...]` builds a copy of
the source with one extra byte before each chosen bank's first code label
(and one byte less of its last $FF fill), plays it and the original from the
same input in nesemu.py, and compares the screens every frame. Banks without
$FF fill (0 and 62) cannot be shifted this way and are skipped. So far:
28 of the 31 banks that can be shifted play the same for 2400 frames of World
1 (bank 10 too, once its dispatch table at $C570 was declared). Bank 63
differs because the game itself reads its code bytes as tile data: bank 62's
$9B49 looks up a tile-memory row pointer at $8000,Y, and for a map position
off the map's edge the index runs past that table and the pointer lands in
bank 63 around $F000 - so those bytes must stay put (a port must keep them,
or handle that edge). Banks 28 and 26 play the same too, since bank 28's third song set and bank
26's tables of data pointers were found: all 32 banks that can be shifted,
except 63 (above), play the same for 2400 frames of World 1. The tracer now
finds tables of data pointers by itself: where code loads a zero page pointer
from a table (table,X and table+1,X, or two split tables) and then reads
through it, the table's entries are written as labels while they point into
its bank or a fixed bank.

With every bank that can be shifted moved at once, the World 1, World End
4, ending and ending2 scripts all play the same for 2400 frames. Getting
there took symbolic level, palette and text pointers that were loaded as
immediates (the tracer now follows a pointer stored from immediates to a
read through it past a join; `immptr`, `ptr` and `offtable` in
`info/disasm.cfg` cover the rest) and complete generator dispatch tables.

## Found bugs and quirks in Mix

- Bank 30's object code at $C8FC (far-called from bank 7, so bank 30 is at
  $C000) does a plain `JSR $DF19`, which lands in bank 30's own $FF fill;
  elsewhere bank 30 reaches bank 0's routine at $DF19 with a far call, so
  that was evidently meant. The path presumably never runs. The source writes
  the operand as bank 0's routine (`callbank 30 DF19 0`); the bytes are the
  same either way.
- Starting a world from the debug menu leaves the game in states it never
  reaches otherwise (see "Running the game" above).

## Levels

The world map's tables in bank 12 list every level by world: map row and
tileset, column, object list and layout (`Map_RowTileset`, `Map_Columns`,
`Map_ObjectPtrs`, `Map_LayoutPtrs`, each a table of per-world lists). A
layout sits in its tileset's $A000 bank (`Tileset_BankA000`); every object
list is in bank 6 ($C000): a header byte, then 3-byte records, ended by $FF.
A layout is a 9-byte header (bytes 0-3: the other area's layout and object
list, the low nibble of byte 6 its tileset) and then generator records up to
$FF, whose lengths depend on the tileset and generator.

Rather than decode every generator, `tools/levelscan.py` runs the game's own
loader (bank 62, $9644) in nesemu.py on each layout and notes the last byte
it reads, and follows the header links to the areas behind pipes and doors.
Its output, `info/levels.txt` (addresses only), gives 85 map levels and 109
linked areas; adjacent layouts meet exactly, which checks the method. The
tracer names and types them all (`Lvl_W1_00_Layout`, `Area_15_A700_Objects`,
...) and writes every pointer to them as a label.

## Objects

Objects (enemies, items, platforms...) live in 8 slots of parallel arrays
after the player's (`Objects_X`, `Objects_ID`, `Objects_State`, ...). Their
code is grouped by id, 36 ids per bank: $00-$23 bank 1, $24-$47 bank 2,
$48-$6B bank 3, $6C-$8F bank 4, $90-$B3 bank 5, and $E0-$FF bank 41 (32
ids). `Object_Run` (bank 0) maps an object's bank at $A000, sets
`Object_GroupIndex` and the CHR bank, and runs the routine for its state
(`Object_StateRoutines`). Each such bank starts with the group's init routines
($A000, run when Objects_State is 1) and main routines ($A048, run while it
is 2), followed by tables of per-object attributes; the routines are named
`Obj_<id>_Init` / `Obj_<id>_Main`, and `Object_DoNothing` fills unused ids.

## Music

The sound engine (bank 63, with its tables in bank 28 mapped at $A000) plays
songs as runs of segments. Song set 1: `Music_FirstSegment`,
`Music_LastSegment`, `Music_LoopSegment` and `Music_SongBank` (the bank mapped
at $C000 for the song's data, banks 31-37), segments through
`Music_SegmentPtrs` ($A95A). Song set 2 (`MusicB_*`, $A34C-$A38F; banks 36
and 39) and set 3 (`MusicC_SegmentBank`, one segment each) go through
`MusicB_SegmentPtrs` ($A09E). Song set 3 (`MusicC_*`, $A91F-$A95A, by the
high nibble of Music_Request) goes through `MusicC_SegmentPtrs` ($A5F9). A segment header is 7 bytes in bank 28: the
note-length table offset, a pointer to the segment's data (in the song's
bank), and the offsets of the triangle, square 1, noise and DMC streams from
it (square 2's starts at the pointer). The tracer names every header
(`MusicSeg_002`, ...) and its data, writes the pointers as labels, and types
each music bank from its first segment to the end of its contents; the
streams within are not split yet.

## MMC3 layout

PRG mode 1: $8000-$9FFF is fixed to bank 62, $E000-$FFFF to bank 63, and banks
0-61 are switched in at $A000 (register 7, page variable $0720) or $C000
(register 6, page variable $071F). `JSR $FFCA` maps the bank in $0720,
`JSR $FFD9` the one in $071F, `JSR $FFC7` both.

Banks 0-29 are reworked versions of the original game's banks 0-29 at the same
windows; banks 62 and 63 correspond to its fixed banks 30 and 31. Banks 30-45
are new; banks 46-61 are empty ($FF).

## Where it stands, and what is next

README's progress section has the numbers: every PRG byte is classified
(goal 1) and every routine and table has a name (goal 3, as measured; the
count leaves out branch targets inside routines). Every cross-window
reference resolves, and with every bank that can be shifted moved at once,
the World 1, World End 4, ending and ending2 scripts play the same (goal 2,
as far as those scripts reach).

What the 100% does not mean:

- About 2,000 names are placement names from `name_by_owner` (owner or
  system plus a number: `Obj_29_Sub3`, `Objects_SharedSub12`), and about
  700 are entries of a named table (`Map_ObjTableA_03`). They are true about
  where the code or data belongs, not about what it does.
- Some hand-made names are cautious (`Tileset_PropA`, `Mode12_Update`,
  `Event576_Update`, `Effect42F_Spawn`): what the thing is for is not yet
  confirmed. Objects are known by id (`Obj_72_Main`), except where named.
- RAM: about 150 addresses are named; many variables are still numbers.
- Code commented "No caller found" (about 50 entries) and tables typed as
  plain bytes still need their callers and readers.

Next, roughly in order: give objects their real names (an id list helps),
replace placement names starting with the most used, name RAM, split the
music streams, and run more of the game in nesemu.py (bonus games, battle
mode, later worlds) to confirm the cautious names and find callers.

## Names

Names come from `info/disasm.cfg` (`name`, `ram`, and `ramin` for a RAM
name that holds in one bank only, where the same zero page bytes mean
something else elsewhere). On top of those, `name_by_owner` in the tracer
names a routine or table after its owner when every reference to it comes
from one owner's code: first each object (`Obj_29_Sub1`, `Obj_29_Data2`),
then each named routine, following its code until another named routine
(`Objects_UpdateAll_Sub1`). Such names say whose code it is, not what it
does; naming a routine by hand also renames what belongs only to it. What
several owners of one system share is named after the system
(`Objects_SharedSub12`, `LevelGen_SharedData3`), and the level generators
are named by kind and id (`LevelGen_V04_B13`: variable-size generator 4
of the tileset in bank 13). Owner and system names are provisional: they
place a routine, a better name says what it does. The README's count
leaves out branch targets inside routines (`loc_` labels).

## Later: the Genesis port

The port compiles the game natively instead of emulating it (an emulator
build of Mix exceeds 4 MB and spends its time emulating the 6502 and PPU).
Requirements carried over from the owner's other Genesis work:

- **Bring your own ROM**: the port's build reads game data from the user's ROM.
- **AtGames handhelds must work** (the general guide is being written in the
  FamiDrive-MD project). Their VDP differs from a Mega Drive's: a
  frame is 246 lines, not 262; during VBlank the V counter reads $E0, then
  $F3/$F4-$FF, then $7E/$7F (values that belong to the visible screen) for
  VBlank's last 9 lines; the VBlank flag stays set until V $01/$02; and a read
  of the V counter as it changes can return a mix of old and new value. So the
  port must read the V counter until two reads agree, measure the frame's line
  count at startup instead of assuming 262, and map counter values to lines with
  a measured table. Write this code fresh for the port and test it on an
  AtGames-like setup (Genesis Plus GX can be changed to behave like one).
  The port's runtime (`genesis/`) follows four rules from this: frames are
  timed by the vertical interrupt only (never by polling the VBlank flag or
  the V counter); any V counter read is repeated until two agree and mapped
  through a table measured at startup; VBlank is only 22 lines there, so
  the DMA budget a frame (CHR tile uploads when the game switches banks) is
  about half a Mega Drive's and uploads must be prioritised and spread over
  frames; and the status bar split uses line interrupts counted from the
  top of the screen.
- Testing: `tools/mdharness.py` runs the port headless in the Genesis Plus
  GX libretro core (Ubuntu's `libretro-genesisplusgx`), and with
  `--core atgames` in a copy changed to act like an AtGames handheld, built
  by `tools/gpgx_atgames.py` from Ubuntu's source package (`apt-get source
  libretro-genesisplusgx`, with deb-src enabled) into `build/cores/`. The
  port must behave the same on both.
- What lockstep covers: it compares NES RAM, not the picture, for as many
  game frames as both sides ran, so the two counts must be compared too: a
  port that stops looks like a pass. It did, on World 9's map: the game
  calls JumpTable_Dispatch with $FF there, past the table, which is
  harmless on the NES (recomp.py now makes the tables as long as the
  index can reach). The world2-9 scripts only see those worlds' maps;
  world1 plays 1-1, and the worldend ones play in each world's last
  stages. nesemu.py itself stops early in worldend1, 3 and 7 and in
  world8, where the game runs into RAM (from the debug menu's start).
- Aim: a steady 60 frames a second. Where it stands on the AtGames core:
  4 to 8 late frames in each of eight scripts of 2,500-3,400 frames
  (world1, worldend2, 4 and 6, rand1-4), all but one or two of them while
  a screen or level loads, where the NES itself is late once or twice.
  Found on the way, as one scrolls through a level: the game's loops that
  build a column of tiles and its attributes and send them to the PPU
  took 30,000 cycles in one frame, so runtime.s does them natively
  (recomp.py's NATIVE); and the wait for the next frame must test
  ren_idle_due before $10, as VBlank sets both: the other way round,
  ren_idle could start just as the game's frame should.
  What made the difference before, found with a
  copy of the core that counts the 68000's cycles by address (kept out
  of the repository): the assembler takes a branch to a global symbol
  in its long form, so recomp.py keeps the translated labels local;
  palette writes go through the write cache, as nametable writes do;
  the second $2006 write readies the cache; the renderer's attribute
  work touches only what changed; recomp.py reuses a0 for tables near the
  one it points at; and the nametable runs an NMI notes are converted in
  the game's wait for the next frame (ren_idle), a run at a time until
  the next NMI, not in the NMI's own time. They can so be drawn a frame
  or two late when the game is busy, and never make it late.
- The picture against the NES's: with `picture` set to a list, nesemu.py
  draws its frames line by line (scroll, banks and PPUMASK as they are at
  each line, eight sprites a line), and the port's frames can be compared
  with them pixel by pixel through mdbuild.py's `md_color`. In World 1
  (title, menu, map, 1-1) what differs is what comes a frame or two
  sooner or later, and one line of the title's split. The game's IRQ
  handler has three forms, whose changes reach the picture at NES lines
  194 (title), 193 (map) and 194 with 193 left blank (levels, the picture
  being off as it sets PPUADDR); the stages at the end of worlds 2, 4, 5,
  6, 8 and 9 use the same. The Genesis shows NES lines 8-231 (its picture
  is 224 lines high; most TVs hid the rest).
- A late frame (the game still busy at VBlank): the NES would take the
  NMI anyway, and in the map and levels (NMI_Mode $C0) the game's
  handler copes, as the NES can be late there too; so the port takes it
  there. Anywhere else it waits for the next VBlank: the port is late
  where the NES never is, such as the title screen's first frame, drawn
  with the NMI on, where the handler's PPUADDR write cut into the logo
  (a row went missing). It also waits in $C0 when the main loop has
  written $2006 since the last NMI: the player select screen is drawn so.
- Sound: `genesis/sound.s` keeps the game's APU register writes and, once
  a frame, runs the APU's envelopes, sweeps and counters and sets the
  Genesis's chips: the pulses on PSG tone channels 0 and 1 (the PSG's
  divider is the NES period + 1, as its clock is twice the NES CPU's), the
  noise on the PSG's noise channel, the triangle on a YM2612 channel made
  of four sines at a triangle's harmonic levels. The DMC's samples play on
  the YM2612's DAC from a small Z80 program (`tools/z80drv.py`, assembled
  by that script): the samples are copied into the Z80's RAM at the start,
  and the Z80 decodes them as the APU does.
  `tools/mdharness.py --wav` saves what the core plays, for checking.
