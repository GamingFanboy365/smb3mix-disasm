# Making Genesis / Mega Drive software work on AtGames handhelds

A general guide for any Genesis / Mega Drive project (homebrew, ports, hacks)
that should run on AtGames' Genesis handhelds as well as on a real console. The
handheld's VDP and timing differ from a Mega Drive's in ways that most
emulators don't imitate, so software that is fine everywhere else can glitch on
it.

The measurements below were taken on an AtGames Genesis handheld with the
hardware test ROM in the FamiDrive-MD project (`tools/hwtest/`), which also
shows the same values for other clones. This guide restates those findings and
what to do about them in general terms. It contains no code from that project.

## What differs

| | Mega Drive (NTSC) | AtGames handheld |
|---|---|---|
| Lines a frame | 262 | 246 |
| VBlank length | 38 lines | 22 lines |
| Visible lines | 224 | 224 |
| Frame rate | 59.92 Hz | about 61.7 Hz (3% faster) |
| V counter in VBlank | $E0-$EA, then back to $E5-$FF | $E0, then $F3-$FF, then **$7E or $7F for VBlank's last 9 lines** |
| VBlank flag (status bit 3) | on at V $E0, off at V $FF | on at V $E0, **off only at V $01 or $02** |
| V counter read as it changes | always clean | can return a mix of old and new (shows one ahead for a moment: 7F, 81, 80) |
| 68000 work a frame | 100% | about 120% |
| VRAM writes / DMA | normal speed, slower with display on | far faster, display on or off |
| YM2612 busy flag | set for a while after a write | never set |
| VBlank interrupt | at V $E0 | at V $E0 |
| Line (H) interrupts | normal | normal (counting works) |

## What breaks, and the rule for each

**1. Reading the V counter once.** A read that lands as the counter changes can
return a value that is neither the old nor the new one. Read it until two reads
in a row agree:

```asm
; Out: d0.b = V counter, read until it is stable
ReadVCounter:
        move.b  ($C00008).l,d0
.again: move.b  ($C00008).l,d1
        cmp.b   d0,d1
        beq.s   .done
        move.b  d1,d0
        bra.s   .again
.done:  rts
```

**2. Taking V $00-$DF to mean "on screen".** For VBlank's last 9 lines the
handheld's V counter reads $7E or $7F, values from the middle of the screen.
Code that polls the V counter to find a screen line (raster effects, "wait until
line N", timing a split) will think it is halfway down the screen during
VBlank. Check the VBlank flag first: if it is on, it's VBlank, whatever V says.
A V value of $10-$CF read with the VBlank flag on is one of those odd values.

**3. Waiting for the VBlank flag to go off to find the top of the screen.** The
flag stays on until V $01/$02, a line or two into the visible screen. To start
work at the top of the frame, use the VBlank interrupt (which arrives at V $E0
on both) and count from there, or wait for V to wrap from the bottom with the
flag taken into account.

**4. Assuming 262 lines (or a 38-line VBlank).** Anything that converts
between time and lines with the constant 262 is off by 16 lines a frame. If
you need the line count, measure it at startup (below) and use the measured
value; on a Mega Drive the measurement comes out at 262 (give or take 2), so
use exactly 262 then and behave as before.

**5. Budgeting VBlank time for DMA.** VBlank is 22 lines instead of 38, but the
handheld's DMA is so much faster (1 KB in about a line, against 6 lines with
the display off on a Mega Drive) that a transfer sized for a Mega Drive's
VBlank fits easily. Size VBlank transfers for the Mega Drive and they work on
both. Don't size them for the handheld.

**6. Cycle-counted delays.** The 68000 gets about 20% more done in a frame, and
VDP writes take far less time. Delay loops tuned to land on a particular line
or to wait out the VDP will come out wrong. Time things from interrupts or the
(stable, flag-checked) V counter instead.

**7. Relying on the YM2612 busy flag as a delay.** It never shows busy. Polling
it before each write is still correct; just don't use the polling as timing.

**8. Speed.** Everything tied to the VBlank interrupt (game logic, music
tempo) runs about 3% fast. That is usually acceptable. To correct it, detect
the handheld (measured line count of 246) and skip one sound-driver tick in
about every 33 frames, or drive music from a YM2612 timer instead of VBlank.
Don't slow down game logic unless the project needs exact speed.

## Measuring the line count at startup

Most software never needs this. Projects that time raster effects from the V
counter do. The method that worked on the handheld:

1. Turn the display on (blank it with a black palette if needed) so the VBlank
   flag behaves as it does in play. Turn VBlank interrupts off and line
   interrupts on, every 100 lines.
2. Run a loop that takes the same time on each pass. In one frame, from the
   start of VBlank to the next, count the passes, and note the pass on which
   each V value was last read (the end of that value's line). Only take a V
   value once two reads agree (rule 1), and keep values read with the VBlank
   flag on apart from the same values read with it off (rule 2).
3. The two line interrupts in that frame are exactly 100 lines apart, so the
   passes between them give passes per line. Lines a frame = passes in the
   frame / passes per line. (Don't use the gap from one frame's last line
   interrupt to the next frame's first: emulators reload the line counter in
   VBlank differently.)
4. If the result is 262 give or take 2 and no odd V values came up, treat the
   console as a Mega Drive: 262 lines, and the usual V-to-line formula. Anything
   else (including no sensible result at all) is a clone: use the measured line
   count, and the per-value lines from step 2 as a lookup table from V counter
   to line.

Doing it this way changes nothing on a Mega Drive, which matters: the fix
mustn't change how the software behaves on the console it was made for.

## Testing

- Emulators act like a Mega Drive, not like the handheld. Genesis Plus GX
  (libretro) can be changed in its source to imitate the handheld's frame
  (246 lines), its V counter values in VBlank ($E0, $F4-$FF, then $7E/$7F for
  the last 9 lines) and its late VBlank-flag clear. Do that in a test build of
  the emulator and run the project on it in automated checks, failing the
  check if a glitch from rules 1-4 comes back. (It won't imitate the mixed
  reads or the speed differences; only hardware does.)
- On new or unknown clone hardware, run a hardware test ROM that reports lines
  a frame, every V counter value in VBlank, when the VBlank flag turns on and
  off, torn V reads, CPU loops a frame, VRAM/DMA speed and YM timing, next to a
  Mega Drive's values. Whatever differs is what needs handling.
- Test on a real handheld before release when possible.

## Checklist

- [ ] Every V counter read is repeated until two reads agree.
- [ ] Every "which line is it" check looks at the VBlank flag first.
- [ ] Nothing waits for the VBlank flag to clear to find the top of the screen.
- [ ] No constant 262 (or 38-line VBlank) in timing code, or it comes from a
      startup measurement that gives exactly 262 on a Mega Drive.
- [ ] No cycle-counted delay loops timed against the raster or the VDP.
- [ ] VBlank DMA budget sized for a Mega Drive.
- [ ] Runs clean on an emulator changed to act like the handheld.
