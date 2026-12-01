# Super Mario Bros. 3 Mix disassembly

A disassembly of **Super Mario Bros. 3 Mix** (rev 2B, the PRG1 patch applied to
*Super Mario Bros. 3 (USA) (Rev 1)*) that rebuilds the game byte for byte.

It's the groundwork for a native Sega Genesis / Mega Drive port. Emulating the
game there (for example with FamiDrive-MD) makes a ROM well over the console's
4 MB, and runs every frame through an emulated 6502 and PPU. With the game's code
and data fully understood, a port can translate only the code, keep the data
compact, drop the MMC3 banking and draw with the Genesis VDP directly.

**Status: work in progress.** The source rebuilds the exact ROM, but much of
it is still unexplored. See [NOTES.md](NOTES.md) for how the work is done and
what "complete" means here.

## Building (bring your own ROM)

No ROM or graphics are included. You need Python 3 and your own copy of the
game:

1. Make Super Mario Bros. 3 Mix rev 2B by applying `smb3mix-rev2B-prg1.ips` to
   *Super Mario Bros. 3 (USA) (Rev 1)*. Put the result at `baserom.nes` in the
   repository's root (it is gitignored). SHA-1:
   `9c69dff7714c8a661f6cc8c861cb3c6f3ffe7675`.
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
