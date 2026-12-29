# Super Mario Bros. 3 Mix disassembly

A disassembly of **Super Mario Bros. 3 Mix** (rev 2B, the PRG1 patch applied to
*Super Mario Bros. 3 (USA) (Rev 1)*) that rebuilds the game byte for byte.

It's the groundwork for a native Sega Genesis / Mega Drive port. Emulating the
game there (for example with FamiDrive-MD) makes a ROM well over the console's
4 MB, and runs every frame through an emulated 6502 and PPU. With the game's code
and data fully understood, a port can translate only the code, keep the data
compact, drop the MMC3 banking and draw with the Genesis VDP directly.

**Status: every byte classified, every routine and table named.** The
source rebuilds the exact ROM, and with every bank that can be moved shifted
by a byte it still plays the same in the test scripts. Many names are
provisional, though: about 2,000 say whose code a routine or table is (`Obj_29_Sub3`,
`Objects_SharedSub12`) rather than what it does, objects are known by id, and
only part of RAM is named. See [NOTES.md](NOTES.md) for how the work is done,
what "complete" means here, and what is left to make the names better.

## Progress

"Complete" means every byte of the PRG-ROM is known to be code, data of a
known format, or free space, and every routine, table and RAM variable has a
real name, which is what a port needs. The numbers below are measured by the
tracer each time the source is regenerated (`tools/build.py --regen`).
Lookup tables are counted from their label to the next label (at most 256
bytes), since only their start is known for certain; they are listed apart.

<!-- progress:start (written by tools/disasm.py; do not edit by hand) -->
**Overall: 100.0%** (70% weight on mapped bytes, 30% on named labels)

| Measure | Done | Of | % |
|---|---:|---:|---:|
| PRG bytes mapped (code, typed data, lookup tables, free space) | 524,288 | 524,288 | 100.0% |
| ...of which traced code | 140,994 | | |
| ...of which free space ($FF fill) | 196,906 | | |
| ...of which lookup tables (read as table,X/Y; end taken at the next label) | 13,956 | | |
| Routines and tables with real names (branch targets inside routines not counted) | 5,395 | 5,395 | 100.0% |
| RAM addresses named | 151 | | |

Mapped bytes by bank:

| | | | | | | | |
|---|---|---|---|---|---|---|---|
| 00: 100% | 01: 100% | 02: 100% | 03: 100% | 04: 100% | 05: 100% | 06: 100% | 07: 100% |
| 08: 100% | 09: 100% | 10: 100% | 11: 100% | 12: 100% | 13: 100% | 14: 100% | 15: 100% |
| 16: 100% | 17: 100% | 18: 100% | 19: 100% | 20: 100% | 21: 100% | 22: 100% | 23: 100% |
| 24: 100% | 25: 100% | 26: 100% | 27: 100% | 28: 100% | 29: 100% | 30: 100% | 31: 100% |
| 32: 100% | 33: 100% | 34: 100% | 35: 100% | 36: 100% | 37: 100% | 38: 100% | 39: 100% |
| 40: 100% | 41: 100% | 42: 100% | 43: 100% | 44: 100% | 45: 100% | 46: 100% | 47: 100% |
| 48: 100% | 49: 100% | 50: 100% | 51: 100% | 52: 100% | 53: 100% | 54: 100% | 55: 100% |
| 56: 100% | 57: 100% | 58: 100% | 59: 100% | 60: 100% | 61: 100% | 62: 100% | 63: 100% |
<!-- progress:end -->

## Building (bring your own ROM)

No ROM or graphics are included. You need Python 3 and your own copy of the
game:

1. Make Super Mario Bros. 3 Mix rev 2B by applying `smb3mix-rev2B-prg1.ips` to
   *Super Mario Bros. 3 (USA) (Rev 1)*. Put the result at `baserom.nes` in the
   repository's root (it is gitignored). SHA-1:
   `9c69dff7714c8a661f6cc8c861cb3c6f3ffe7675`. (A copy whose 16-byte iNES
   header differs, but not the rest, works too.)
2. Run `python3 tools/build.py`.

The build reads the CHR-ROM from `baserom.nes`, assembles `src/main.asm` to
`build/smb3mix.nes`, and checks that the result matches the original.

## Layout

| Path | Contents |
|---|---|
| `src/main.asm` | Header, bank includes, CHR-ROM |
| `src/prg/bankNN.asm` | PRG-ROM banks 0-63 (8 KB each) |
| `src/layout.cfg` | Where each bank is mapped (ld65-style memory layout) |
| `src/hardware.inc`, `src/ram.inc` | Register and RAM names |
| `info/disasm.cfg` | What the tracer needs told: bank windows, entry points, names |
| `tools/asm6502.py` | The assembler (ca65-like syntax; Python only) |
| `tools/disasm.py` | The tracer that generates `src/prg/` from the ROM and `info/disasm.cfg` |
| `tools/build.py` | Build and verify (`--regen` regenerates `src/prg/` first) |

## License

CC0 1.0 (see LICENSE). Everything here was written for this project. Other
disassemblies and emulators were consulted only as references for facts, and
none of their text or code is included.
