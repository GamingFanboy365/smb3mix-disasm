| sound.s - the NES's sound chip (the 2A03's APU) on the Genesis's sound
| chips. Original work for this port (CC0).
|
| The game's sound engine writes the APU's registers ($4000-$4017) as the
| NES's NMI runs. The write routines here only keep the values (and, for
| the writes that start a note, load the length counter as the APU does);
| once a frame, apu_frame (called at the end of the vertical interrupt,
| runtime.s's rt_vint) runs the APU's frame sequencer and sets the chips
| from the result:
|
| - the two pulse channels play on the SN76489 (PSG) tone channels 0 and 1.
|   The PSG is clocked at twice the NES CPU's rate, so the PSG's divider
|   for a pulse period t is t + 1, exactly. Periods over 1022 (below 110 Hz)
|   are beyond its 10 bits and play an octave higher. The PSG's square is
|   50% duty only: a narrower duty is played as quieter, by its loudness.
| - the triangle plays on the YM2612's channel 1 (algorithm 7: four sines
|   added, at the levels of a triangle's first four harmonics), keyed on
|   while the triangle runs and off when it stops.
| - the noise plays on the PSG's noise channel, clocked by tone channel 2
|   (kept silent): the NES's noise period p (CPU cycles a shift) is a tone
|   divider of p / 16. It is always the PSG's white noise; the NES's short
|   ("metallic") mode, which this game does not use, sounds the same here.
| - the DMC's samples play on the YM2612's DAC, from the Z80
|   (tools/z80drv.py's program): the game's sample bytes are copied into
|   the Z80's RAM at the start, and a sample the game starts ($4015 bit 4)
|   is found there by its NES address and played at its rate, decoded as
|   the APU decodes it. How long it plays is counted here in frames, so
|   that bit 4 restarts only a sample that has ended, as on the NES.
|
| Envelopes, sweeps, length counters and the triangle's linear counter
| run as on the NES, four quarter-frame and two half-frame clocks a frame;
| the chips play each channel as it is after the frame's first quarter-
| frame clock (a sound started by a write is heard from then).
|
| The 68000 writes the YM2612 itself, with the Z80 stopped for the time
| (its bus taken), and selects the DAC's register again afterwards: the Z80
| only writes the DAC's data. Until the Z80's program is in (the first
| frame), boot.s holds its bus. Nothing here reads back into the
| game ($4015 is never read by it), so sound cannot change what it does.
|
| The write routines are called by translated code with the value in d3
| and may use d3, d4, a0 and a1 (runtime.s's conventions).

	.equ	PSG, 0xC00011
	.equ	YM_ADDR1, 0xA04000		| YM2612 part I: register, then data at +1
	.equ	YM_ADDR2, 0xA04002		| part II
	.equ	Z80_RAM, 0xA00000
	.equ	Z80_BUS, 0xA11100
	.equ	Z80_RST, 0xA11200
	.include "z80drv.inc"		| (made by tools/z80drv.py: the Z80's addresses)
	.equ	TRI_TL, 12			| the triangle's level (0.75 dB steps down from full):
					| as loud as a full 50% pulse, as on the NES

| Bits of apu_flags: pending restarts and reloads, done at the next clock.
	.equ	F_ENV1, 0			| pulse 1's envelope restarts
	.equ	F_ENV2, 1			| pulse 2's
	.equ	F_LINEAR, 2			| the triangle's linear counter reloads
	.equ	F_ENVN, 3			| the noise's envelope restarts
	.equ	F_SWEEP1, 4			| pulse 1's sweep divider reloads
	.equ	F_SWEEP2, 5			| pulse 2's

	.section .bss.apu,"aw",@nobits
	.even
	.globl	apu_regs, apu_period1, apu_period2
apu_regs:	.space 24		| $4000-$4017 as last written
apu_period1:	.space 2		| pulse 1's 11-bit period (the sweep changes it too)
apu_period2:	.space 2		| pulse 2's
apu_length:	.space 4		| length counters: pulse 1, pulse 2, triangle, noise
apu_env:	.space 6		| envelopes (decay level, divider): pulse 1, pulse 2, noise
apu_sweepdiv:	.space 2		| sweep dividers: pulse 1, pulse 2
apu_linear:	.space 1		| the triangle's linear counter
apu_flags:	.space 1		| F_ bits above
dmc_frames:	.space 1		| frames until the DMC's sample ends (0: not playing)
z80_on:		.space 1		| set once the Z80 runs its program
psg_div:	.space 6		| PSG tone dividers last set, channels 0-2
psg_att:	.space 4		| PSG attenuations last set, channels 0-3 (3: noise)
fm_period:	.space 2		| the triangle period the YM2612 was last set for
fm_keyed:	.space 1		| the triangle's FM channel is keyed on
apu_ready:	.space 1		| the chips are set up

	.text
| ---------------------------------------------------------------- register writes
	.globl	rt_write_4000, rt_write_4001, rt_write_4002, rt_write_4003
	.globl	rt_write_4004, rt_write_4005, rt_write_4006, rt_write_4007
	.globl	rt_write_4008, rt_write_400A, rt_write_400B, rt_write_400C
	.globl	rt_write_400E, rt_write_400F, rt_write_4010, rt_write_4012
	.globl	rt_write_4013, rt_write_4015, rt_write_4017
rt_write_4000:
	move.b	d3, (apu_regs+0x00).w
	rts
rt_write_4001:
	move.b	d3, (apu_regs+0x01).w
	bset	#F_SWEEP1, (apu_flags).w
	rts
rt_write_4002:
	move.b	d3, (apu_period1+1).w
	rts
rt_write_4003:
	move.b	d3, (apu_regs+0x03).w
	moveq	#7, d4
	and.b	d3, d4
	move.b	d4, (apu_period1).w
	bset	#F_ENV1, (apu_flags).w
	moveq	#0, d4
	bra.s	apu_load_length
rt_write_4004:
	move.b	d3, (apu_regs+0x04).w
	rts
rt_write_4005:
	move.b	d3, (apu_regs+0x05).w
	bset	#F_SWEEP2, (apu_flags).w
	rts
rt_write_4006:
	move.b	d3, (apu_period2+1).w
	rts
rt_write_4007:
	move.b	d3, (apu_regs+0x07).w
	moveq	#7, d4
	and.b	d3, d4
	move.b	d4, (apu_period2).w
	bset	#F_ENV2, (apu_flags).w
	moveq	#1, d4
	bra.s	apu_load_length
rt_write_4008:
	move.b	d3, (apu_regs+0x08).w
	rts
rt_write_400A:
	move.b	d3, (apu_regs+0x0A).w
	rts
rt_write_400B:
	move.b	d3, (apu_regs+0x0B).w
	bset	#F_LINEAR, (apu_flags).w
	moveq	#2, d4
	bra.s	apu_load_length
rt_write_400C:
	move.b	d3, (apu_regs+0x0C).w
	rts
rt_write_400E:
	move.b	d3, (apu_regs+0x0E).w
	rts
rt_write_400F:
	move.b	d3, (apu_regs+0x0F).w
	bset	#F_ENVN, (apu_flags).w
	moveq	#3, d4
| A write to $4003/$4007/$400B/$400F: channel d4's length counter is loaded
| from the top five bits of d3, if the channel is on ($4015).
apu_load_length:
	btst	d4, (apu_regs+0x15).w
	beq.s	1f
	lsr.b	#3, d3
	andi.w	#0x1F, d3
	lea	(apu_length).w, a0
	move.b	apu_lengths(pc,d3.w), (a0,d4.w)
1:	rts
apu_lengths:				| the APU's length counter values, in half frames
	.byte	10, 254, 20, 2, 40, 4, 80, 6, 160, 8, 60, 10, 14, 12, 26, 14
	.byte	12, 16, 24, 18, 48, 20, 96, 22, 192, 24, 72, 26, 16, 28, 32, 30

| $4015: a channel turned off has its length counter cleared at once (so a
| write of 0 and then $0F, as the game makes, silences everything).
rt_write_4015:
	move.b	d3, (apu_regs+0x15).w
	tst.b	(z80_on).w
	beq.s	4f
	btst	#4, d3
	bne.s	5f
	tst.b	(dmc_frames).w		| bit 4 clear: the sample stops
	beq.s	4f
	clr.b	(dmc_frames).w
	jbsr	z80_stop
	move.b	#2, (Z80_CMD).l
	jbsr	z80_go
	bra.s	4f
5:	tst.b	(dmc_frames).w		| set: a sample that has ended starts again
	bne.s	4f
	jbsr	dmc_start
4:
	not.b	d3
	andi.b	#15, d3			| (the channels turned off)
	beq.s	3f
	lea	(apu_length).w, a0
1:	lsr.b	#1, d3
	bcc.s	2f
	clr.b	(a0)
2:	addq.w	#1, a0
	tst.b	d3
	bne.s	1b
3:	rts

| The DMC starts: its address ($C000 + 64 * $4012) is looked for among
| the samples copied to the Z80 (one from bank 10 counts only while bank
| 10 is at $C000, where the game plays it from); its length is 16 * $4013
| + 1 bytes, its rate from $4010. d3 is kept; d4, a0 and a1 are used.
dmc_start:
	move.w	d3, -(sp)
	moveq	#0, d4
	move.b	(apu_regs+0x12).w, d4
	lsl.w	#6, d4
	addi.w	#0xC000, d4
	lea	dmc_regions(pc), a0
1:	move.w	(a0), d3
	jbeq	9f			| (none: not played)
	cmp.w	d3, d4
	bcs.s	2f
	cmp.w	2(a0), d4
	bcc.s	2f
	move.b	4(a0), d3
	bmi.s	3f
	cmp.b	(mmc3_regs+6).w, d3
	beq.s	3f
2:	addq.w	#8, a0
	bra.s	1b
3:	sub.w	(a0), d4
	add.w	6(a0), d4		| the Z80's address
	jbsr	z80_stop
	lea	(Z80_RAM).l, a1
	move.b	d4, Z80_SRC-Z80_RAM(a1)
	lsr.w	#8, d4
	move.b	d4, Z80_SRC+1-Z80_RAM(a1)
	moveq	#0, d4
	move.b	(apu_regs+0x13).w, d4
	lsl.w	#4, d4
	addq.w	#1, d4
	move.b	d4, Z80_CNT-Z80_RAM(a1)
	move.w	d4, d3
	lsr.w	#8, d3
	move.b	d3, Z80_CNT+1-Z80_RAM(a1)
	moveq	#15, d3
	and.b	(apu_regs+0x10).w, d3
	lea	dmc_delays, a0
	move.b	(a0,d3.w), Z80_DLY-Z80_RAM(a1)
	move.b	#1, Z80_CMD-Z80_RAM(a1)
	jbsr	z80_go
	add.w	d3, d3			| frames: 8 bits a byte at the rate's period
	lea	dmc_periods(pc), a0	| (NES CPU cycles), 29781 cycles a frame
	mulu	(a0,d3.w), d4
	lsl.l	#3, d4
	divu	#29781, d4
	addq.b	#1, d4
	move.b	d4, (dmc_frames).w
9:	move.w	(sp)+, d3
	rts
dmc_periods:
	.word	428, 380, 340, 320, 286, 254, 226, 214, 190, 160, 142, 128, 106, 84, 72, 54

| The samples copied to the Z80's RAM: NES start and end (the end past the
| longest sample the game starts there), bank 10 at $C000 needed (10) or
| any ($FF), and where in the Z80's RAM. apu_init_chips copies them.
dmc_regions:
	.word	0xE000, 0xE241
	.byte	0xFF, 0
	.word	Z80_SAMPLES
	.word	0xE980, 0xF481
	.byte	0xFF, 0
	.word	Z80_SAMPLES+0x250
	.word	0xD880, 0xDE41
	.byte	10, 0
	.word	Z80_SAMPLES+0xD60
	.word	0

| The Z80 stopped (its bus taken, waited for) and let go again; d3, d4 and
| the address registers are kept.
	.globl	z80_stop, z80_go
z80_stop:
	move.w	#0x100, (Z80_BUS).l
1:	btst	#0, (Z80_BUS).l
	bne.s	1b
	rts
z80_go:
	move.w	#0, (Z80_BUS).l
	rts

| The DMC's other registers and the frame counter's are only kept.
rt_write_4010:
	move.b	d3, (apu_regs+0x10).w
	rts
rt_write_4011:
	move.b	d3, (apu_regs+0x11).w
	rts
rt_write_4012:
	move.b	d3, (apu_regs+0x12).w
	rts
rt_write_4013:
	move.b	d3, (apu_regs+0x13).w
	rts
rt_write_4017:
	move.b	d3, (apu_regs+0x17).w
apu_write_none:
	rts

| Indexed writes (STA $4000,X): d3 = value, d4.w = address. runtime.s's
| rt_write_indexed passes on what is not the PPU's.
	.globl	apu_write_indexed
apu_write_indexed:
	subi.w	#0x4000, d4
	cmpi.w	#0x17, d4
	bhi.s	apu_write_none
	add.w	d4, d4
	move.w	apu_write_table(pc,d4.w), d4
	jmp	apu_write_table(pc,d4.w)
apu_write_table:
	.word	rt_write_4000 - apu_write_table, rt_write_4001 - apu_write_table
	.word	rt_write_4002 - apu_write_table, rt_write_4003 - apu_write_table
	.word	rt_write_4004 - apu_write_table, rt_write_4005 - apu_write_table
	.word	rt_write_4006 - apu_write_table, rt_write_4007 - apu_write_table
	.word	rt_write_4008 - apu_write_table, apu_write_none - apu_write_table
	.word	rt_write_400A - apu_write_table, rt_write_400B - apu_write_table
	.word	rt_write_400C - apu_write_table, apu_write_none - apu_write_table
	.word	rt_write_400E - apu_write_table, rt_write_400F - apu_write_table
	.word	rt_write_4010 - apu_write_table, rt_write_4011 - apu_write_table
	.word	rt_write_4012 - apu_write_table, rt_write_4013 - apu_write_table
	.word	apu_write_none - apu_write_table, rt_write_4015 - apu_write_table
	.word	apu_write_pad - apu_write_table, rt_write_4017 - apu_write_table
apu_write_pad:
	jmp	rt_write_4016

| ---------------------------------------------------------------- once a frame
| Called at the end of rt_vint, which has saved d0-d7, a0, a1, a3, a4 and
| a6 for it; a2 and a5 (the $2007 cache) must be kept.
|
| The frame's first quarter-frame clock (with the restarts the writes asked
| for), then the chips are set, then the frame's other three quarter-frame
| clocks and its two half-frame clocks. Envelopes and the linear counter do
| not depend on lengths and sweeps, nor these on them, so each is clocked
| on its own, and the clocks of one kind together where the result is
| plain. (This runs every frame, so it is written out in full.)

| The first quarter-frame clock of an envelope (\env: its level, then its
| divider; \reg: its register, bit 5 loop and bits 0-3 the period).
	.macro	env_first reg, env, flag
	move.b	(\reg).w, d0
	bclr	#\flag, d7
	beq.s	1f
	move.b	#15, (\env).w		| restart: level 15, the divider from the period
	bra.s	3f
1:	subq.b	#1, (\env+1).w		| the divider counts down to 0; then it reloads and
	bcc.s	4f			| the level goes one down (or round to 15, looping)
	tst.b	(\env).w
	beq.s	2f
	subq.b	#1, (\env).w
	bra.s	3f
2:	btst	#5, d0
	beq.s	3f
	move.b	#15, (\env).w
3:	moveq	#15, d1
	and.b	d0, d1
	move.b	d1, (\env+1).w
4:
	.endm

| The other three: just the divider, unless it reaches 0 in them.
	.macro	env_rest reg, env
	move.b	(\env+1).w, d1
	subq.b	#3, d1
	bcs.s	1f
	move.b	d1, (\env+1).w
	bra.s	2f
1:	move.b	(\reg).w, d0
	lea	(\env).w, a0
	bsr	apu_env_clock3
2:
	.endm

| Two half-frame clocks of a length counter, unless halted (bit \bit of \reg).
	.macro	length2 reg, bit, n
	btst	#\bit, (\reg).w
	bne.s	2f
	move.b	(apu_length+\n).w, d1
	subq.b	#2, d1
	bcc.s	1f
	moveq	#0, d1
1:	move.b	d1, (apu_length+\n).w
2:
	.endm

| Two half-frame clocks of a sweep. While it is off only its divider
| counts, which is plain; while on, apu_sweep does each clock.
	.macro	sweep2 reg, period, div, flag, extra
	move.b	(\reg).w, d0
	bmi.s	8f
	move.b	(\div).w, d1
	bclr	#\flag, d7
	bne.s	2f			| reloaded, then one down;
	subq.b	#2, d1			| two down;
	bcc.s	5f
	addq.b	#1, d1			| or (from 1) to 0 and reloaded;
	beq.s	4f
2:	moveq	#0x70, d1		| or (from 0) reloaded and one down
	and.b	d0, d1
	beq.s	5f
	lsr.b	#4, d1
	subq.b	#1, d1
	bra.s	5f
4:	moveq	#0x70, d1
	and.b	d0, d1
	lsr.b	#4, d1
5:	move.b	d1, (\div).w
	bra.s	9f
8:	lea	(\period).w, a0
	lea	(\div).w, a1
	moveq	#\flag, d1
	moveq	#\extra, d2
	bsr	apu_sweep
	bsr	apu_sweep
9:
	.endm

	.globl	apu_frame
apu_frame:
	tst.b	(apu_ready).w
	bne.s	1f
	bsr	apu_init_chips
1:	tst.b	(dmc_frames).w
	beq.s	1f
	subq.b	#1, (dmc_frames).w
1:	move.b	(apu_flags).w, d7	| (the flags in d7, but for apu_output)
	env_first apu_regs+0x00, apu_env+0, F_ENV1
	env_first apu_regs+0x04, apu_env+2, F_ENV2
	env_first apu_regs+0x0C, apu_env+4, F_ENVN
	move.b	(apu_regs+0x08).w, d0	| the linear counter: reloaded while the flag is set
	btst	#F_LINEAR, d7		| (which stays while the control bit, 7, is set),
	beq.s	2f			| or else counted down to 0
	moveq	#0x7F, d1
	and.b	d0, d1
	move.b	d1, (apu_linear).w
	tst.b	d0
	bmi.s	3f
	bclr	#F_LINEAR, d7
	bra.s	3f
2:	tst.b	(apu_linear).w
	beq.s	3f
	subq.b	#1, (apu_linear).w
3:	move.b	d7, (apu_flags).w
	bsr	apu_output
	move.b	(apu_flags).w, d7
	env_rest apu_regs+0x00, apu_env+0
	env_rest apu_regs+0x04, apu_env+2
	env_rest apu_regs+0x0C, apu_env+4
	btst	#F_LINEAR, d7		| (with the flag still set, it holds its reload)
	bne.s	5f
	move.b	(apu_linear).w, d1
	subq.b	#3, d1
	bcc.s	4f
	moveq	#0, d1
4:	move.b	d1, (apu_linear).w
5:	length2 apu_regs+0x00, 5, 0
	length2 apu_regs+0x04, 5, 1
	length2 apu_regs+0x08, 7, 2
	length2 apu_regs+0x0C, 5, 3
	sweep2	apu_regs+0x01, apu_period1, apu_sweepdiv+0, F_SWEEP1, -1
	sweep2	apu_regs+0x05, apu_period2, apu_sweepdiv+1, F_SWEEP2, 0
	move.b	d7, (apu_flags).w
	rts

| Three quarter-frame clocks of an envelope whose divider reaches 0 in them:
| a0 = its level and divider, d0 = its register. (A level at 0, not
| looping, stays there until a restart, which also reloads the divider.)
apu_env_clock3:
	tst.b	(a0)
	bne.s	1f
	btst	#5, d0
	beq.s	5f
1:	moveq	#2, d2
2:	subq.b	#1, 1(a0)
	bcc.s	4f
	moveq	#15, d1
	and.b	d0, d1
	move.b	d1, 1(a0)
	tst.b	(a0)
	beq.s	3f
	subq.b	#1, (a0)
	bra.s	4f
3:	btst	#5, d0
	beq.s	4f
	move.b	#15, (a0)
4:	dbra	d2, 2b
5:	rts

| A sweep's half-frame clock, while on: a0 = the period, a1 = the divider,
| d0 = the register ($4001 or $4005: bits 4-6 the divider's period, bit 3
| negate, bits 0-2 the shift), d1 = its reload flag (in d7), d2 = what
| negating adds (pulse 1 negates by one's complement: one lower).
apu_sweep:
	subq.b	#1, (a1)
	bcc.s	5f			| the divider had not reached 0
	moveq	#7, d3			| it had: the period changes, if the shift is not
	and.b	d0, d3			| 0 and the channel is not muted
	beq.s	4f
	move.w	(a0), d4
	cmpi.w	#8, d4
	bcs.s	4f
	lsr.w	d3, d4			| the change
	btst	#3, d0
	beq.s	2f
	neg.w	d4
	add.w	d2, d4
	add.w	d4, (a0)
	bra.s	4f
2:	add.w	(a0), d4
	cmpi.w	#0x7FF, d4
	bhi.s	4f
	move.w	d4, (a0)
4:	bclr	d1, d7			| reloaded
	bra.s	6f
5:	bclr	d1, d7			| (or when its flag is set)
	beq.s	7f
6:	moveq	#0x70, d3
	and.b	d0, d3
	lsr.b	#4, d3
	move.b	d3, (a1)
7:	rts

| ---------------------------------------------------------------- the chips
| A pulse channel on PSG tone channel \ch: silent if its length counter is
| out, its period under 8, or (adding) its sweep would take it over $7FF.
| a0 = apu_pulse_att, a1 = the PSG. The divider and the attenuation are
| written only when they change.
	.macro	pulse_out reg, period, len, env, ch
	moveq	#15, d4
	tst.b	(\len).w
	beq.s	7f
	move.w	(\period).w, d3
	cmpi.w	#8, d3
	bcs.s	7f
	move.b	(\reg+1).w, d5
	btst	#3, d5
	bne.s	1f
	moveq	#7, d1
	and.b	d5, d1
	move.w	d3, d2
	lsr.w	d1, d2
	add.w	d3, d2
	cmpi.w	#0x7FF, d2
	bhi.s	7f
1:	moveq	#0, d0			| the attenuation, by duty and volume: constant,
	move.b	(\reg).w, d0
	btst	#4, d0
	bne.s	2f
	andi.b	#0xC0, d0		| or the envelope's
	or.b	(\env).w, d0
2:	move.b	(a0,d0.w), d4
	addq.w	#1, d3			| the PSG's divider: the period + 1
	cmpi.w	#1023, d3
	bls.s	3f
	lsr.w	#1, d3			| (an octave up, beyond the PSG's range;
	cmpi.w	#1024, d3		| and 2048, from the highest period, to 1023)
	bne.s	3f
	subq.w	#1, d3
3:	cmp.w	(psg_div+2*\ch).w, d3
	beq.s	7f
	move.w	d3, (psg_div+2*\ch).w
	moveq	#15, d1			| %1cc0dddd: the low four bits,
	and.b	d3, d1
	ori.b	#0x80+(\ch<<5), d1
	move.b	d1, (a1)
	lsr.w	#4, d3			| then %00dddddd: the high six
	move.b	d3, (a1)
7:	cmp.b	(psg_att+\ch).w, d4	| %1cc1aaaa
	beq.s	8f
	move.b	d4, (psg_att+\ch).w
	ori.b	#0x90+(\ch<<5), d4
	move.b	d4, (a1)
8:
	.endm

apu_output:
	lea	(PSG).l, a1
	lea	apu_pulse_att(pc), a0
	pulse_out apu_regs+0x00, apu_period1, apu_length+0, apu_env+0, 0
	pulse_out apu_regs+0x04, apu_period2, apu_length+1, apu_env+2, 1
| The noise: its rate on tone channel 2 (which stays silent), its volume
| on channel 3, as a 50% pulse's.
	moveq	#15, d4
	tst.b	(apu_length+3).w
	beq.s	7f
	move.b	(apu_regs+0x0C).w, d1
	moveq	#15, d0
	and.b	d1, d0
	btst	#4, d1
	bne.s	1f
	move.b	(apu_env+4).w, d0
1:	ori.w	#0x80, d0
	move.b	(a0,d0.w), d4
	moveq	#15, d3
	and.b	(apu_regs+0x0E).w, d3
	add.w	d3, d3
	move.w	apu_noise_div(pc,d3.w), d3
	cmp.w	(psg_div+4).w, d3
	beq.s	7f
	move.w	d3, (psg_div+4).w
	moveq	#15, d1
	and.b	d3, d1
	ori.b	#0xC0, d1
	move.b	d1, (a1)
	lsr.w	#4, d3
	move.b	d3, (a1)
7:	cmp.b	(psg_att+3).w, d4
	jbeq	apu_triangle
	move.b	d4, (psg_att+3).w
	ori.b	#0xF0, d4
	move.b	d4, (a1)
	jbra	apu_triangle
apu_noise_div:				| the NES's noise periods (4-4068 CPU cycles) / 16
	.word	1, 1, 1, 2, 4, 6, 8, 10, 13, 16, 24, 32, 48, 64, 127, 254

| PSG attenuation (2 dB steps, 15 off) by a pulse's $4000 value (duty in
| bits 6-7, volume in bits 0-3): the volume's level, less the duty's
| loudness against a 50% square (the square root of d(1-d) over 0.25:
| 12.5% -3.6 dB, 25% and 75% -1.2 dB). Bits 4-5 make no difference.
	.macro	att_row a:vararg
	.rept	4
	.byte	\a
	.endr
	.endm
apu_pulse_att:
	att_row	15, 14, 11, 9, 8, 7, 6, 5, 5, 4, 4, 3, 3, 2, 2, 2	| 12.5%
	att_row	15, 12, 9, 8, 6, 5, 5, 4, 3, 3, 2, 2, 2, 1, 1, 1	| 25%
	att_row	15, 12, 9, 7, 6, 5, 4, 3, 3, 2, 2, 1, 1, 1, 0, 0	| 50% (and the noise)
	att_row	15, 12, 9, 8, 6, 5, 5, 4, 3, 3, 2, 2, 2, 1, 1, 1	| 75%

| The triangle, on YM2612 channel 1: keyed on while it runs (length and
| linear counters not 0, period 2 or more; under 2 it is too high to hear).
apu_triangle:
	tst.b	(apu_length+2).w
	jbeq	8f
	tst.b	(apu_linear).w
	jbeq	8f
	moveq	#7, d3
	and.b	(apu_regs+0x0B).w, d3
	lsl.w	#8, d3
	move.b	(apu_regs+0x0A).w, d3
	cmpi.w	#2, d3
	jbcs	8f
	cmp.w	(fm_period).w, d3
	beq.s	5f
	move.w	d3, (fm_period).w
| Its frequency is 1789773 / (32 (t + 1)) Hz; the YM2612 plays fnum *
| 2^block * 7670453 / (288 * 2^20) Hz, so fnum * 2^block = 2202010 / (t + 1)
| (the two clocks are 7/30 apart). The block is the smallest that brings
| fnum under 2048.
	addq.w	#1, d3
	cmpi.w	#34, d3
	bcs.s	1f
	move.l	#2202010, d4
	divu	d3, d4			| (under 65536 from t + 1 = 34 on)
	andi.l	#0xFFFF, d4
	bra.s	2f
1:	move.l	#2202010/16, d4
	divu	d3, d4
	andi.l	#0xFFFF, d4
	lsl.l	#4, d4
2:	moveq	#0, d3			| the block
3:	cmpi.l	#2048, d4
	bcs.s	4f
	lsr.l	#1, d4
	addq.b	#1, d3
	bra.s	3b
4:	cmpi.b	#7, d3
	bls.s	6f
	moveq	#7, d3			| (above the YM2612's range: its highest)
	move.w	#2047, d4
6:	lsl.b	#3, d3
	move.w	d4, d1
	lsr.w	#8, d1
	or.b	d3, d1
	moveq	#0xA4-0x100, d0		| block and fnum's top three bits first,
	bsr.s	fm_write
	move.b	d4, d1			| then fnum's low eight
	moveq	#0xA0-0x100, d0
	bsr.s	fm_write
5:	tst.b	(fm_keyed).w
	bne.s	9f
	st	(fm_keyed).w
	moveq	#0x28, d0
	move.b	#0xF0, d1		| key on, channel 1
	bra.s	fm_write
8:	tst.b	(fm_keyed).w
	beq.s	9f
	clr.b	(fm_keyed).w
	moveq	#0x28, d0
	moveq	#0x00, d1		| key off
	bra.s	fm_write
9:	rts

| YM2612 part I: register d0, value d1 (a0 is used). Waits for the chip's
| busy flag first, though not for ever.
fm_write:
	tst.b	(z80_on).w
	beq.s	fm_write_held
	jbsr	z80_stop
	bsr.s	fm_write_held
	moveq	#63, d7			| the DAC's register again, for the Z80
1:	btst	#7, (a0)
	dbeq	d7, 1b
	move.b	#0x2A, (a0)
	jbra	z80_go
fm_write_held:
	lea	(YM_ADDR1).l, a0
	moveq	#63, d7
1:	btst	#7, (a0)
	dbeq	d7, 1b
	move.b	d0, (a0)
	move.b	d1, 1(a0)
	rts

| The chips, set up once (from the first frame): the PSG silent, its
| noise white and clocked by tone channel 2; the YM2612's six channels
| keyed off, its DAC, LFO and timers off, and channel 1 the triangle.
apu_init_chips:
	bsr	z80_load		| (first: the Z80's reset resets the YM2612 too)
	lea	(PSG).l, a1
	move.b	#0x9F, (a1)		| attenuation 15 on all four
	move.b	#0xBF, (a1)
	move.b	#0xDF, (a1)
	move.b	#0xFF, (a1)
	move.b	#0xE7, (a1)		| white noise, rate from tone channel 2
	moveq	#-1, d0
	move.l	d0, (psg_div).w
	move.w	d0, (psg_div+4).w
	move.l	#0x0F0F0F0F, (psg_att).w
	move.w	d0, (fm_period).w
	clr.b	(fm_keyed).w
	lea	apu_fm_setup(pc), a1
1:	move.b	(a1)+, d0
	beq.s	2f
	move.b	(a1)+, d1
	bsr	fm_write
	bra.s	1b
2:	jbsr	z80_stop		| channel 6 (the DAC) in both speakers
	lea	(YM_ADDR2).l, a0
	moveq	#63, d7
3:	btst	#7, (YM_ADDR1).l
	dbeq	d7, 3b
	move.b	#0xB6, (a0)
	move.b	#0xC0, 1(a0)
	jbsr	z80_go
	st	(apu_ready).w
	rts

| The Z80's program, its table and the samples into its RAM (its bus is
| still boot.s's), then the Z80 started. (Its reset resets the YM2612.)
z80_load:
	move.l	a2, -(sp)
	lea	(Z80_CMD).l, a1		| the command block cleared (no command)
	moveq	#7, d0
1:	clr.b	(a1)+
	dbf	d0, 1b
	lea	(Z80_RAM).l, a1
	lea	z80_prog, a0
	move.w	#Z80_PROG_LEN-1, d0
1:	move.b	(a0)+, (a1)+
	dbf	d0, 1b
	lea	z80_table, a0
	lea	(Z80_TABLE).l, a1
	moveq	#3, d1
2:	moveq	#127, d0
1:	move.b	(a0)+, (a1)+
	dbf	d0, 1b
	lea	128(a1), a1
	dbf	d1, 2b
	lea	dmc_regions(pc), a2
3:	moveq	#0, d0
	move.w	(a2), d0
	beq.s	5f
	lea	prg63-0xE000, a0	| (bank 63 at $E000, or bank 10 at $C000)
	tst.b	4(a2)
	bmi.s	4f
	lea	prg10-0xC000, a0
4:	adda.l	d0, a0
	lea	(Z80_RAM).l, a1
	adda.w	6(a2), a1
	move.w	2(a2), d1
	sub.w	d0, d1
	subq.w	#1, d1
1:	move.b	(a0)+, (a1)+
	dbf	d1, 1b
	addq.w	#8, a2
	bra.s	3b
5:	move.w	#0, (Z80_RST).l		| reset, the bus let go, reset over: it runs
	move.w	#0, (Z80_BUS).l
	moveq	#31, d0
1:	dbf	d0, 1b
	move.w	#0x100, (Z80_RST).l
	st	(z80_on).w
	movea.l	(sp)+, a2
	rts

| (register, value) pairs, ending at register 0.
apu_fm_setup:
	.byte	0x22, 0x00		| LFO off
	.byte	0x27, 0x00		| timers off, channel 3 normal
	.byte	0x2B, 0x80		| DAC on (channel 6: the Z80's samples)
	.byte	0x28, 0x00, 0x28, 0x01, 0x28, 0x02	| all six channels keyed off
	.byte	0x28, 0x04, 0x28, 0x05, 0x28, 0x06
	.byte	0x30, 0x01, 0x34, 0x03, 0x38, 0x05, 0x3C, 0x07	| channel 1's operators: harmonics
	.byte	0x40, TRI_TL, 0x44, TRI_TL+25, 0x48, TRI_TL+37, 0x4C, TRI_TL+45	| 1, 3, 5 and 7,
					| at a triangle's levels (1/9, 1/25 and 1/49 of the first)
	.byte	0x50, 0x1F, 0x54, 0x1F, 0x58, 0x1F, 0x5C, 0x1F	| fastest attack
	.byte	0x60, 0x00, 0x64, 0x00, 0x68, 0x00, 0x6C, 0x00	| no decay: held at full
	.byte	0x70, 0x00, 0x74, 0x00, 0x78, 0x00, 0x7C, 0x00
	.byte	0x80, 0x0F, 0x84, 0x0F, 0x88, 0x0F, 0x8C, 0x0F	| fastest release
	.byte	0x90, 0x00, 0x94, 0x00, 0x98, 0x00, 0x9C, 0x00	| no SSG-EG
	.byte	0xB0, 0x07		| algorithm 7 (each operator heard), no feedback
	.byte	0xB4, 0xC0		| both speakers
	.byte	0
	.even
