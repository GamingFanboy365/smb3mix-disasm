| render.s - draws the NES picture with the Genesis VDP, from the PPU state
| the translated game leaves in RAM (runtime.s): the nametables (nes_vram),
| the palette (nes_pal), the sprites (nes_oam), the scroll and the MMC3's
| CHR banks. Original work for this port (CC0).
|
| How the NES picture maps onto the VDP:
|
| - Tiles. tools/mdbuild.py converts the whole CHR-ROM to Genesis tiles at
|   build time, twice: a background form (pixels 0-3) and a sprite form
|   (pixels 1-3 moved to 5-7). VRAM holds the NES's pattern tables as the
|   game's CHR banks make them, in 2 KB slots of 64 tiles, one per 1 KB
|   bank: slots 0-3 the background table in background form, 8-11 and
|   12-15 the $0000 and $1000 tables in sprite form (8x16 sprites take
|   their tiles from both), 16-19 the background table as the status bar
|   split (rt_hint) switches it. When a bank changes, its slot is copied
|   again from ROM by DMA, as the frame's DMA budget allows (only the
|   tiles that differ, for the levels' animated banks: mdbuild.py).
| - Palette. Each of the four palette lines holds a background palette in
|   colours 1-3 and a sprite palette in colours 5-7; colour 0 of line 0 is
|   the NES's backdrop (VDP register 7).
| - Background. Plane A shows the two nametables the mirroring uses, laid
|   out as the NES scrolls over them: side by side (64 x 32 cells) for
|   vertical mirroring, one above the other (32 x 64) for horizontal. Plane
|   B is the same plane, so it adds nothing. Every background cell has the
|   high priority bit; sprites behind the background have it clear.
| - What the game writes to the nametables reaches the plane through a
|   copy of it in RAM (ren_shadow): runtime.s notes each run of $2007
|   writes (ren_note_writes), and ren_idle, while the game waits for the
|   next frame (or ren_prepare, when it does not), converts the cells of
|   the run and queues a DMA for them. An attribute byte
|   only changes the palette bits of its cells, in place. While the NES
|   draws nothing (loading a screen) the runs are only counted, and both
|   nametables are converted once, after.
| - The status bar: the game's IRQ (run by rt_hint on the line interrupt)
|   moves the scroll and switches the background banks partway down the
|   screen. The rows it then shows are converted a second time, with the
|   split's tiles, into a second plane (ren_shadow2, at PLANE_SPLIT), and
|   the line interrupt points planes A and B at it and sets its scroll,
|   at the line the NES would (in levels, after a line of backdrop).
| - The NES's top CROP lines are not shown: the Genesis screen is 224
|   lines, the NES's 240 (the last 8 are not shown either). Where the NES
|   hides the background's leftmost 8 pixels (PPUMASK bit 1 clear), the
|   VDP's left column blank does the same (register 0, in ren_reg0, which
|   runtime.s also writes to turn the line interrupt on).
|
| Work is split between ren_prepare, after the NMI (the game has drawn its
| frame by then), and ren_vblank, at the very start of the next vertical
| interrupt, which only plays the prepared VDP writes and DMAs, within a
| byte budget: an AtGames handheld's VBlank is only 22 lines.

	.equ	NES_RAM, 0xFF8000
	.equ	VDP_DATA, 0xC00000
	.equ	VDP_CTRL, 0xC00004
	.equ	CROP, 8			| NES lines above the Genesis screen
	.equ	PLANE_MAIN, 0xC000	| VRAM: plane A (and B)
	.equ	PLANE_SPLIT, 0xE000	| ... the plane below the split
	.equ	SAT, 0xF000		| ... sprite attribute table
	.equ	HSCROLL, 0xFC00		| ... horizontal scroll table
	.equ	LOG_MAX, 128		| runs of $2007 writes noted between frames (a power of 2)
	.equ	IDLE_LATE, 3		| VBlanks after which runs no longer wait for ren_idle
	.equ	OPS_MAX, 64		| queued DMAs
	.equ	STAGE_SIZE, 2048
	.equ	BUDGET_ON, 3000		| DMA bytes a frame with the display on
	.equ	BUDGET_OFF, 9000	| ... and with it off (the NES's rendering off)
	.equ	OP_COST, 24		| the cost of setting up a DMA, in bytes' worth
	.equ	SLOTS, 20

| ---------------------------------------------------------------- RAM
| Large buffers below the stack ($FF4000-$FF6FFF, md.ld's ramlo).
	.section .bss.ren,"aw",@nobits
	.even
ren_shadow:	.space 4096		| plane A, as VRAM should have it
ren_shadow2:	.space 4096		| the split's plane
ren_stage:	.space STAGE_SIZE	| columns of cells, made contiguous for DMA
ren_ops:	.space OPS_MAX*12	| queued DMAs: VRAM address.w, increment.w, words.w,
					| (pad).w, source.l
ren_sat:	.space 64*8		| the sprite table
ren_cram:	.space 128		| the palette

| Variables, where absolute short addressing reaches them.
	.section .bss.render,"aw",@nobits
	.even
ren_log:	.space LOG_MAX*8	| a ring of runs: nes_vram offset.w, bytes.w, step.w, (pad).w
ren_log_head:	.space 2		| the oldest not yet converted (times 8)
ren_log_tail:	.space 2		| where the next goes (times 8)
	.globl	ren_idle_due, ren_idle_on, ren_idle_regs
ren_idle_due:	.space 2		| set: runs for ren_idle to convert
ren_idle_on:	.space 2		| set while ren_idle converts (an interrupt must not)
ren_idle_late:	.space 2		| VBlanks since the runs were last all converted
ren_idle_regs:	.space 12		| the game's a3, a4 and a6, while ren_idle uses them
ren_log_full:	.space 2		| set: a run was not noted (more than LOG_MAX)
ren_pal_dirty:	.space 2		| set: the palette was written
ren_pal_copy:	.space 32		| nes_pal as ren_cram was made from
ren_ops_head:	.space 2		| next op to play (times 12)
ren_ops_tail:	.space 2		| next free op (times 12)
ren_stage_n:	.space 2		| bytes of ren_stage in use
ren_mirror:	.space 2		| the mirroring the plane is laid out for (-1: none yet)
ren_pitch:	.space 2		| bytes per plane row: 64 (horizontal mirroring) or 128
ren_nt1:	.space 2		| where the second nametable starts in the plane, bytes
ren_bgbase:	.space 2		| cell bits: priority + the background table's first tile
ren_plane_rows:	.space 2		| rows of the plane: 64 or 32
ren_redraw:	.space 2		| set: convert both nametables again
ren_hold:	.space 2		| set: the display kept off until the queue empties
ren_attr_dirty:	.space 16		| attribute blocks written, by nametable and row of blocks
ren_attr_copy:	.space 128		| the attribute bytes ren_shadow's cells were made with
ren_attr_cols:	.space 2		| (ren_attr_flush: the columns of blocks marked)
ren_regs:	.space 4		| VDP register writes for ren_vblank: plane size, display
	.globl	ren_reg0
ren_reg0:	.space 2		| register 0: line interrupt (runtime.s), left column blank
ren_scroll_h:	.space 4		| horizontal scroll for planes A and B (negated)
ren_scroll_v:	.space 4		| vertical scroll for planes A and B
ren_sat_words:	.space 2		| words of ren_sat to send
ren_cram_due:	.space 2		| set: send ren_cram
ren_budget:	.space 2		| DMA bytes this frame
ren_spr0:	.space 2		| set: a sprite uses the $0000 table
ren_want:	.space SLOTS*2		| the 1 KB CHR bank each VRAM slot should hold ($FFFF: none)
ren_have:	.space SLOTS*2		| ... and the one it holds
ren_tgt_shadow:	.space 4		| where ren_convert_row puts cells: ren_shadow or ren_shadow2,
ren_tgt_plane:	.space 2		| the plane's VRAM address,
ren_tgt_base:	.space 2		| and the cells' bits (priority, first tile)
| The split (the line interrupt).
	.globl	ren_reg10, ren_in_hint
ren_reg10:	.space 2		| the line counter (VDP register 10) as last set
ren_in_hint:	.space 2		| set while the game's IRQ handler runs
	.globl	ren_latch_new
ren_latch_new:	.space 2		| set: the handler set a new line count
ren_hint_at:	.space 2		| the line the next line interrupt comes after
ren_hint_line:	.space 2		| ... and this one's
ren_split_k:	.space 2		| splits so far this frame, times 16
ren_split_2006:	.space 2		| ppu_2006_count as the handler started
ren_cur_v:	.space 2		| the vertical scroll in effect
ren_split_v:	.space 2		| ... and above the split, before ren_split_early
	.globl	ren_split_off
ren_split_off:	.space 2		| set: the handler turned the picture off (runtime.s)
ren_split_pred:	.space 4*16		| each split as last made: (set).w, (a blank line first).w, planes' registers.l,
					| vertical scroll.l, horizontal scroll.l (what the next
					| should be: moved on as it moved since the last)
ren_split_x:	.space 2*4		| ... and each split's horizontal scroll, as it was
ren_spl_want:	.space 8		| rows of the split's plane wanted: first.w, count.w (0: none),
					| and its background banks (two 2 KB banks, as words)
ren_spl_have:	.space 8		| ... and as converted

| ---------------------------------------------------------------- start
	.text
| Called once before the game starts.
	.globl	ren_init
ren_init:
	movem.l	d0/a0, -(sp)
	move.w	#-1, (ren_mirror).w
	lea	(ren_want).w, a0
	moveq	#SLOTS*2-1, d0
1:	move.w	#-1, (a0)+		| (ren_want and ren_have)
	dbra	d0, 1b
	lea	(ren_pal_copy).w, a0	| (no palette made yet)
	moveq	#7, d0
2:	move.l	#-1, (a0)+
	dbra	d0, 2b
	move.w	#0x8000, (ren_bgbase).w
	jbsr	ren_tgt_main
	move.l	#0x90018134, (ren_regs).w
	move.w	#0x8004, (ren_reg0).w
	.ifdef	PROFILE
	move.w	#0x8014, (ren_reg0).w	| (profile builds: line interrupts from the start)
	.endif
	move.w	#0x8F02, VDP_CTRL
	move.l	#0x82308406, VDP_CTRL	| planes A and B at PLANE_MAIN
	move.w	#0x8578, VDP_CTRL	| sprites at SAT
	movem.l	(sp)+, d0/a0
	rts

| ---------------------------------------------------------------- noting writes
| runtime.s calls this where a run of $2007 writes ends (the cache moves
| on): the writes since ppu_wbase, up to a5, a2 apart. A run in the
| nametables is noted in ren_log; one in the palette sets ren_pal_dirty.
| All registers are kept, the CCR aside.
	.globl	ren_note_writes, ren_note_scratch
| The same for a caller that leaves d3, d4 and a0 to it (rt_write_2006):
| a run in the nametables noted with nothing saved.
ren_note_scratch:
	move.l	(ppu_wbase).w, d4
	cmpa.l	d4, a5
	jbne	1f
	rts
1:	subi.l	#nes_vram, d4
	cmpi.l	#0x800, d4
	jbcc	ren_note_writes		| (the palette, or CHR)
	move.w	sr, -(sp)		| (an interrupt may note runs too)
	ori.w	#0x0700, sr
	move.w	(ren_log_tail).w, d3
	movea.w	d3, a0
	addq.w	#8, d3
	andi.w	#(LOG_MAX-1)*8, d3
	cmp.w	(ren_log_head).w, d3
	jbeq	2f
	move.w	d3, (ren_log_tail).w
	lea	ren_log(a0), a0
	move.w	d4, (a0)+		| where it starts
	move.l	a5, d3
	sub.l	(ppu_wbase).w, d3
	move.w	d3, (a0)+		| bytes it covers
	move.w	a2, (a0)		| step
	move.w	(sp)+, sr
	rts
2:	st	(ren_log_full).w
	move.w	(sp)+, sr
	rts

ren_note_writes:
	cmpa.l	(ppu_wbase).w, a5
	jbne	1f
	rts
1:	movem.l	d3-d4/a0, -(sp)
	move.l	(ppu_wbase).w, d3
	subi.l	#nes_vram, d3
	cmpi.l	#0x800, d3		| (unsigned) in the two nametables used
	jbcc	5f
	jbsr	ren_note_scratch
	movem.l	(sp)+, d3-d4/a0
	rts
5:	subi.l	#0x1000, d3		| (nes_pal follows nes_vram)
	cmpi.l	#32, d3
	jbcc	6f
	jbsr	ren_pal_fold
	st	(ren_pal_dirty).w
6:	movem.l	(sp)+, d3-d4/a0
	rts

| A run of palette writes: from index d3 (0-31, ppu_wbase) to a5, a2
| apart. The NES has one byte for $3F00 and $3F10 (and $3F04/$3F14, ...),
| nes_pal two: each the run wrote is copied to the other, the last written
| last (so the run is gone through backwards: the game writes $3F0C, then
| $3F1C). Only the run's first write counts when a2 is not 1 (the next is
| 32 on, the same byte again). All registers are kept, the CCR aside.
ren_pal_fold:
	movem.l	d3-d5/a0, -(sp)
	move.l	a5, d4
	sub.l	(ppu_wbase).w, d4	| bytes
	cmpa.w	#1, a2
	jbeq	1f
	moveq	#1, d4
1:	add.w	d3, d4			| where it ends
	cmpi.w	#32, d4
	jbls	2f
	moveq	#32, d4
2:	lea	(nes_pal).w, a0
3:	subq.w	#1, d4			| (the last first)
	cmp.w	d3, d4
	jblt	9f
	move.w	d4, d5
	andi.w	#3, d5
	jbne	3b
	move.w	d4, d5
	eori.w	#0x10, d5
	move.b	(a0,d4.w), (a0,d5.w)
	jbra	3b
9:	movem.l	(sp)+, d3-d5/a0
	rts

| ---------------------------------------------------------------- VBlank
| The start of the vertical interrupt: the VDP writes ren_prepare made
| ready, the DMAs it queued, then CHR slots, while the budget lasts.
| Uses d0-d7, a0-a1, a3-a4, a6 (rt_vint saves them).
	.globl	ren_vblank
ren_vblank:
	lea	VDP_CTRL, a6
	move.l	(ren_regs).w, (a6)		| plane size, display on or off
	move.w	(ren_reg0).w, (a6)
	move.l	#0x82308406, (a6)	| planes A and B at PLANE_MAIN (the split moved them)
	move.w	#0x8F02, (a6)
	move.l	#0x40000010, (a6)	| VSRAM 0: planes A and B
	move.l	(ren_scroll_v).w, -4(a6)
	move.w	(ren_scroll_v).w, (ren_cur_v).w
	move.w	(ren_reg10).w, (ren_hint_at).w	| (the line counter starts again)
	clr.w	(ren_split_k).w
	move.l	#0x7C000003, (a6)	| VRAM HSCROLL
	move.l	(ren_scroll_h).w, -4(a6)
	move.w	(ren_budget).w, d7
	tst.w	(ren_cram_due).w
	jbeq	1f
	clr.w	(ren_cram_due).w
	move.l	#ren_cram, d0
	moveq	#64, d1
	move.l	#0xC0000080, d2		| CRAM 0, by DMA
	moveq	#2, d3
	jbsr	ren_dma
	subi.w	#128+OP_COST, d7
1:	move.l	#ren_sat, d0		| the sprite table
	move.w	(ren_sat_words).w, d1
	move.l	#((0x4000 + (SAT & 0x3FFF)) << 16) + (SAT >> 14) + 0x80, d2
	moveq	#2, d3
	jbsr	ren_dma
	sub.w	(ren_sat_words).w, d7
	sub.w	(ren_sat_words).w, d7
	subi.w	#OP_COST, d7
| The queued plane DMAs, in order; the one the budget ends in is cut short
| (and goes on next frame).
	lea	ren_ops, a3
2:	move.w	(ren_ops_head).w, d4
	cmp.w	(ren_ops_tail).w, d4
	jbeq	8f
	lea	(a3,d4.w), a4
	subi.w	#OP_COST, d7
	jble	9f
	move.w	4(a4), d1		| words
	move.w	d7, d5
	lsr.w	#1, d5			| words the budget leaves
	cmp.w	d5, d1
	jbls	3f
	move.w	d5, d1			| (part of it)
3:	sub.w	d1, d7
	sub.w	d1, d7
	move.l	8(a4), d0		| source
	move.w	(a4), d2		| VRAM address
	jbsr	ren_vram_cmd
	move.w	2(a4), d3		| increment
	move.w	d1, -(sp)
	jbsr	ren_dma
	moveq	#0, d1
	move.w	(sp)+, d1
	sub.w	d1, 4(a4)
	jbne	4f
	addi.w	#12, (ren_ops_head).w	| done: the next
	cmpi.w	#OPS_MAX*12, (ren_ops_head).w
	jbne	2b
	clr.w	(ren_ops_head).w
	jbra	2b
4:	move.l	d1, d0			| cut short: the rest next frame
	add.l	d0, d0
	add.l	d0, 8(a4)
	mulu.w	2(a4), d1
	add.w	d1, (a4)
	jbra	9f
| CHR slots whose bank changed, in ren_slot_order, while 2 KB fits.
8:	lea	ren_slot_order(pc), a3
	lea	(ren_want).w, a0
	lea	(ren_have).w, a1
5:	move.w	(a3)+, d4		| slot * 2 (-1 ends the list)
	jbmi	9f
	move.w	(a0,d4.w), d0
	jbmi	5b			| (not wanted)
	cmp.w	(a1,d4.w), d0
	jbeq	5b
| An animated bank ($60-$67) to the next: only the tiles that differ. One
| a frame: the game steps two at once, often in a frame in which it also
| draws a column of the level, and both would make that frame late.
	move.w	(a1,d4.w), d1
	subi.w	#0x60, d1
	cmpi.w	#8, d1
	jbcc	55f
	move.w	d1, d2
	addq.w	#2, d2
	andi.w	#7, d2
	addi.w	#0x60, d2
	cmp.w	d2, d0
	jbne	55f
	move.w	d1, d2			| (bank even: slot 2; odd: slot 3)
	andi.w	#1, d2
	addq.w	#2, d2
	add.w	d2, d2
	cmp.w	d2, d4
	jbne	55f
	add.w	d1, d1
	lea	chr_anim, a4
	adda.w	(a4,d1.w), a4
	cmp.w	(a4), d7
	jblt	9f
	sub.w	(a4)+, d7
	move.w	d0, (a1,d4.w)
	ext.l	d0
	moveq	#11, d1
	lsl.l	d1, d0
	addi.l	#chr_bg, d0
	lsr.l	#1, d0			| the source, in words
	moveq	#0, d1
	move.w	d0, d1
	lsr.w	#8, d1
	swap	d1			| its middle byte, to be added to register 22's
	swap	d0
	andi.w	#0x7F, d0
	ori.w	#0x9700, d0
	move.w	#0x8F02, (a6)
	move.w	d0, (a6)
	move.w	(a4)+, d0		| runs - 1
51:	move.l	(a4)+, (a6)		| length
	move.l	(a4)+, d2
	add.l	d1, d2
	move.l	d2, (a6)		| source
	move.l	(a4)+, -(sp)		| (the command from RAM: see ren_dma)
	move.w	(sp)+, (a6)
	move.w	(sp)+, (a6)
	dbra	d0, 51b
	jbra	9f
55:	cmpi.w	#2048+OP_COST, d7
	jblt	9f
	subi.w	#2048+OP_COST, d7
	move.w	d0, (a1,d4.w)
	ext.l	d0
	moveq	#11, d1
	lsl.l	d1, d0			| 2 KB a bank
	cmpi.w	#8*2, d4		| slots 8-15: sprite form
	jbcs	6f
	cmpi.w	#16*2, d4
	jbcc	6f
	addi.l	#chr_spr, d0
	jbra	7f
6:	addi.l	#chr_bg, d0
7:	move.w	d4, d2
	moveq	#10, d1
	lsl.w	d1, d2			| slot * 2 KB
	jbsr	ren_vram_cmd
	move.w	#1024, d1
	moveq	#2, d3
	jbsr	ren_dma
	jbra	5b
9:	move.w	#0x8F02, (a6)
	rts

| The order CHR slots are copied in (times 2): the background, the
| sprites' usual table, the split's background, the sprites' other table.
ren_slot_order:
	.word	0, 2, 4, 6, 24, 26, 28, 30, 32, 34, 36, 38, 16, 18, 20, 22, -1

| d2.l = the VDP command for a VRAM write by DMA at address d2.w.
ren_vram_cmd:
	andi.l	#0xFFFF, d2
	lsl.l	#2, d2
	lsr.w	#2, d2
	swap	d2
	ori.l	#0x40000080, d2
	rts

| DMA from 68000 memory: d0.l = source, d1.w = words (not 0), d2.l = the
| VDP command (with the DMA bit), d3.w = the address increment; a6 =
| VDP_CTRL. d0, d4, d5 are changed.
ren_dma:
	tst.w	d1
	jbeq	9f
	move.w	d3, d4
	ori.w	#0x8F00, d4
	move.w	d4, (a6)
	move.l	#0x94009300, d4		| length
	move.b	d1, d4
	move.w	d1, d5
	lsr.w	#8, d5
	swap	d4
	move.b	d5, d4
	swap	d4
	move.l	d4, (a6)
	lsr.l	#1, d0			| source, in words
	move.l	#0x96009500, d4
	move.b	d0, d4
	lsr.l	#8, d0
	swap	d4
	move.b	d0, d4
	swap	d4
	move.l	d4, (a6)
	lsr.l	#8, d0
	andi.w	#0x7F, d0
	ori.w	#0x9700, d0
	move.w	d0, (a6)
	swap	d2
	move.w	d2, (a6)		| the command: its second word from RAM, as
	swap	d2			| the hardware wants for a DMA from 68000
	move.w	d2, -(sp)		| memory
	move.w	(sp)+, (a6)
9:	rts

| ---------------------------------------------------------------- the line interrupt
| rt_hint calls ren_split_early before the game's IRQ handler, and
| ren_split_late after it; or ren_hint_skip when it does not run it.
|
| The handler changes the scroll (and maybe the background banks) for the
| lines below; but it takes a few lines to run, so ren_split_early first
| makes the split as it was in the same place last frame (ren_split_pred),
| at once; ren_split_late then works out what the handler did, and makes
| it now if that differs (and keeps it for next frame).

| The line this interrupt came after; when the next comes. d0 kept.
	.globl	ren_split_early, ren_split_late, ren_hint_skip
ren_hint_skip:
	move.w	d0, -(sp)
	move.w	(ren_hint_at).w, d0
	move.w	d0, (ren_hint_line).w
	add.w	(ren_reg10).w, d0
	addq.w	#1, d0
	move.w	d0, (ren_hint_at).w
	move.w	(sp)+, d0
	rts

ren_split_early:
	movem.l	d0/a0-a1, -(sp)
	move.w	sr, -(sp)		| (the vertical interrupt also writes to the VDP)
	ori.w	#0x0700, sr
	move.w	(ren_cur_v).w, (ren_split_v).w
	clr.w	(ren_split_off).w
	lea	(ren_split_pred).w, a0
	adda.w	(ren_split_k).w, a0
	tst.w	(a0)
	jbeq	1f
	lea	VDP_CTRL, a1
	tst.w	2(a0)
	jbeq	2f
	moveq	#1, d0			| a blank line, and all of this behind it: the
	jbsr	ren_wait_line		| display off as it starts
	move.w	#0x8134, (a1)
2:	move.l	4(a0), (a1)		| planes
	move.l	#0x40000010, (a1)
	move.l	8(a0), -4(a1)		| vertical scroll
	move.l	#0x7C000003, (a1)
	move.l	12(a0), -4(a1)		| horizontal scroll
	move.w	10(a0), (ren_cur_v).w
	tst.w	2(a0)
	jbeq	1f
	moveq	#2, d0			| and on again for the next
	jbsr	ren_wait_line
	move.w	(ren_regs+2).w, (a1)
1:	move.w	(sp)+, sr
	move.w	(ppu_2006_count).w, (ren_split_2006).w
	clr.w	(ren_latch_new).w
	st	(ren_in_hint).w
	movem.l	(sp)+, d0/a0-a1
	jbra	ren_hint_skip

| Waits for the line d0 (1 or 2) after the line interrupt's, by the VDP's
| line counter; not if that is further off (an interrupt taken very late).
| a1 = VDP_CTRL. d0 changed.
ren_wait_line:
	add.w	(ren_hint_at).w, d0
	move.w	d1, -(sp)
1:	move.b	d0, d1
	sub.b	4(a1), d1		| lines to go
	jble	2f
	cmpi.b	#2, d1
	jbls	1b
2:	move.w	(sp)+, d1
	rts

| The split the handler made: the scroll from PPUSCROLL and PPUCTRL as it
| left them (and, if it wrote PPUADDR, the vertical position from that,
| as the NES's PPU takes it straight away); the plane: the main one, or
| the split's where the handler switched the background to other banks.
| In a level the handler has the picture off as it does all this, which
| takes it a line more on the NES: that line shows the backdrop alone.
| Uses d0-d7, a0-a1, a3-a4, a6 (rt_hint saves them).
ren_split_late:
	clr.w	(ren_in_hint).w
	move.w	(ren_hint_line).w, d7
	addq.w	#1, d7			| the first line it applies to
	tst.w	(ren_split_off).w
	jbeq	9f
	addq.w	#1, d7
9:
	moveq	#0, d0			| horizontal scroll
	move.b	(ppu_scroll_x+1).w, d0
	tst.w	(ren_mirror).w
	jbne	1f
	btst	#0, (ppu_ctrl+1).w
	jbeq	1f
	addi.w	#256, d0
1:	neg.w	d0
	andi.w	#0x3FF, d0
	move.w	d0, d6
	swap	d6
	move.w	d0, d6			| d6: horizontal scroll, A and B
	move.w	(ren_split_v).w, d5	| vertical: as it was, unless PPUADDR was written
	move.w	(ppu_2006_count).w, d0
	cmp.w	(ren_split_2006).w, d0
	jbeq	3f
	move.w	(ppu_tmp).w, d0		| v: fine Y in bits 12-14, nametable 10-11,
	move.w	d0, d1			| coarse Y 5-9
	rol.w	#4, d1
	andi.w	#7, d1
	move.w	d0, d2
	lsr.w	#2, d2
	andi.w	#0xF8, d2
	add.w	d2, d1			| y in the nametable
	tst.w	(ren_mirror).w
	jbeq	2f
	btst	#11, d0
	jbeq	2f
	addi.w	#240, d1		| (horizontal mirroring: the lower one)
2:	sub.w	d7, d1
	move.w	d1, d5
	andi.w	#0x3FF, d5
3:	move.w	d5, d4
	swap	d5
	move.w	d4, d5			| d5: vertical scroll, A and B
	move.l	#0x82308406, d4		| the plane: main, unless the banks differ
	moveq	#0, d0			| (only the background's are checked)
	btst	#4, (ppu_ctrl+1).w
	jbeq	4f
	moveq	#4, d0
4:	movem.l	d4-d6, -(sp)
	jbsr	ren_table_banks
	movem.l	(sp)+, d4-d6
	cmp.l	(ren_want).w, d1
	jbne	5f
	cmp.l	(ren_want+4).w, d2
	jbeq	6f
5:	move.l	#0x82388407, d4
	move.l	d1, (ren_want+32).w		| slots 16-19
	move.l	d2, (ren_want+36).w
	move.w	d5, d0			| the rows it shows: from line d7 to 223
	add.w	d7, d0
	lsr.w	#3, d0
	move.w	(ren_plane_rows).w, d2
	subq.w	#1, d2
	and.w	d2, d0
	move.w	d0, (ren_spl_want).w
	move.w	d5, d1
	addi.w	#223, d1
	lsr.w	#3, d1
	and.w	d2, d1
	sub.w	d0, d1
	jbcc	51f
	add.w	(ren_plane_rows).w, d1
51:	addq.w	#1, d1
	move.w	d1, (ren_spl_want+2).w
	move.w	(ren_want+32).w, (ren_spl_want+4).w	| (its banks)
	move.w	(ren_want+36).w, (ren_spl_want+6).w
6:	lea	(ren_split_pred).w, a0	| as made already?
	adda.w	(ren_split_k).w, a0
	addi.w	#16, (ren_split_k).w
	cmpi.w	#4*16, (ren_split_k).w
	jbcs	7f
	subi.w	#16, (ren_split_k).w	| (more than four: the last place again)
7:	tst.w	(a0)
	jbeq	8f
	cmp.l	4(a0), d4
	jbne	8f
	cmp.l	8(a0), d5
	jbne	8f
	cmp.l	12(a0), d6
	jbne	8f
	move.w	(ren_split_off).w, 2(a0)
	jbra	ren_split_next
8:	move.w	#1, (a0)		| no: made now, and kept
	move.w	(ren_split_off).w, 2(a0)
	move.l	d4, 4(a0)
	move.l	d5, 8(a0)
	move.w	d5, (ren_cur_v).w
	move.w	sr, -(sp)
	ori.w	#0x0700, sr
	lea	VDP_CTRL, a1
	move.l	d4, (a1)
	move.l	#0x40000010, (a1)
	move.l	d5, -4(a1)
	move.l	#0x7C000003, (a1)
	move.l	d6, -4(a1)
	move.w	(sp)+, sr
| The horizontal scroll to expect next frame: the title screen's ground
| moves a pixel a frame below its split. d6 = this frame's; a0 = the
| split's place in ren_split_pred.
ren_split_next:
	move.w	a0, d0
	subi.w	#ren_split_pred, d0
	lsr.w	#3, d0
	lea	(ren_split_x).w, a1
	adda.w	d0, a1
	move.w	d6, d0
	sub.w	(a1), d0		| how far it moved
	move.w	d6, (a1)
	move.w	d0, d1
	addq.w	#8, d1
	cmpi.w	#16, d1			| (a jump, or round the end: not a movement)
	jbhi	1f
	add.w	d0, d6
	andi.w	#0x3FF, d6
1:	move.w	d6, 12(a0)
	move.w	d6, 14(a0)
	rts

| ---------------------------------------------------------------- prepare
| After the NMI: everything the next VBlank sends, made ready. Uses d0-d7,
| a0-a1, a3-a4, a6 (rt_vint saves them).
	.globl	ren_prepare
ren_prepare:
	moveq	#0, d0			| the plane's layout, by the mirroring
	move.w	(mmc3_mirror).w, d0
	cmp.w	(ren_mirror).w, d0
	jbeq	1f
	tst.w	(ren_idle_on).w		| (not under ren_idle's feet: next frame)
	jbne	1f
	move.w	d0, (ren_mirror).w
	st	(ren_redraw).w
	move.w	#128, (ren_pitch).w		| vertical: side by side, 64 x 32
	move.w	#64, (ren_nt1).w
	move.w	#32, (ren_plane_rows).w
	move.w	#0x9001, (ren_regs).w
	tst.w	d0
	jbeq	1f
	move.w	#64, (ren_pitch).w		| horizontal: one above the other, 32 x 64
	move.w	#30*64, (ren_nt1).w
	move.w	#64, (ren_plane_rows).w
	move.w	#0x9010, (ren_regs).w
1:	move.l	(ppu_wbase).w, d3		| a run of palette writes the game has not ended
	subi.l	#nes_pal, d3		| yet (a $2006 write ends one) is noted now too
	cmpi.l	#32, d3
	jbcc	2f
	cmpa.l	(ppu_wbase).w, a5
	jbeq	2f
	jbsr	ren_pal_fold
	st	(ren_pal_dirty).w
2:	tst.w	(ren_pal_dirty).w
	jbeq	5f
	clr.w	(ren_pal_dirty).w
	jbsr	ren_palette
5:	jbsr	ren_nametables_due
	move.w	#0x8174, d0		| the display, on unless the NES draws nothing,
	move.w	#BUDGET_ON, (ren_budget).w
	move.b	(ppu_mask+1).w, d1
	andi.b	#0x18, d1
	jbeq	3f
	tst.w	(ren_hold).w		| or the plane is still being sent after a redraw
	jbeq	4f			| made while it drew nothing
	move.w	(ren_ops_head).w, d1
	cmp.w	(ren_ops_tail).w, d1
	jbne	3f
	clr.w	(ren_hold).w
	jbra	4f
3:	move.w	#0x8134, d0
	move.w	#BUDGET_OFF, (ren_budget).w
4:	move.w	d0, (ren_regs+2).w
	btst	#1, (ppu_mask+1).w		| the left column blank, as the NES shows its left
	jbeq	6f			| 8 pixels (one instruction each way: runtime.s
	bclr	#5, (ren_reg0+1).w		| sets the line interrupt bit, maybe from an IRQ)
	jbra	7f
6:	bset	#5, (ren_reg0+1).w
7:	jbsr	ren_sprites
	jbsr	ren_scroll
	jbsr	ren_chr
	rts

| The palette: nes_pal to CRAM words (see the top).
ren_palette:
	lea	(nes_pal).w, a0		| (the game writes it again unchanged, often)
	lea	(ren_pal_copy).w, a1
	moveq	#7, d3
1:	cmpm.l	(a0)+, (a1)+
	dbne	d3, 1b
	jbne	2f
	rts
2:	lea	(nes_pal).w, a0
	lea	(ren_pal_copy).w, a1
	moveq	#7, d3
3:	move.l	(a0)+, (a1)+
	dbra	d3, 3b
	lea	(nes_pal).w, a0
	lea	ren_cram, a1
	lea	nes_colors, a3
	moveq	#0, d0
	move.b	(a0), d0		| the backdrop
	add.w	d0, d0
	move.w	(a3,d0.w), d2
	moveq	#3, d3
1:	move.w	d2, (a1)+		| colour 0
	moveq	#0, d0
	move.b	1(a0), d0		| 1-3: background palette
	add.w	d0, d0
	move.w	(a3,d0.w), (a1)+
	moveq	#0, d0
	move.b	2(a0), d0
	add.w	d0, d0
	move.w	(a3,d0.w), (a1)+
	moveq	#0, d0
	move.b	3(a0), d0
	add.w	d0, d0
	move.w	(a3,d0.w), (a1)+
	clr.w	(a1)+			| 4
	moveq	#0, d0
	move.b	17(a0), d0		| 5-7: sprite palette
	add.w	d0, d0
	move.w	(a3,d0.w), (a1)+
	moveq	#0, d0
	move.b	18(a0), d0
	add.w	d0, d0
	move.w	(a3,d0.w), (a1)+
	moveq	#0, d0
	move.b	19(a0), d0
	add.w	d0, d0
	move.w	(a3,d0.w), (a1)+
	lea	16(a1), a1		| (8-15 unused)
	addq.l	#4, a0
	dbra	d3, 1b
	st	(ren_cram_due).w
	rts

| ---------------------------------------------------------------- nametables
| After the NMI: the runs it noted are left to ren_idle, called when the
| game has done its frame, so that a frame in which the game has much to
| do is not made longer still; but converted here and now when the whole
| plane is to be made, when the NES draws nothing (it is loading), and
| when the game has left ren_idle no time for a few frames.
ren_nametables_due:
	tst.w	(ren_idle_on).w		| (ren_idle has them in hand)
	jbne	2f
	move.b	(ppu_mask+1).w, d0
	andi.b	#0x18, d0
	jbeq	1f
	move.w	(ren_redraw).w, d0
	or.w	(ren_log_full).w, d0
	jbne	1f
	addq.w	#1, (ren_idle_late).w
	cmpi.w	#IDLE_LATE, (ren_idle_late).w
	jbcs	2f
1:	clr.w	(ren_idle_late).w
	clr.w	(ren_idle_due).w
	jbra	ren_nametables
2:	st	(ren_idle_due).w
	rts

| Called by the game's wait for the frame (tools/recomp.py) when
| ren_idle_due is set. All registers are kept but a2 and a5, the $2007
| cache, which an NMI in the meantime may move on. The interrupts' game
| code finds its registers in ren_idle_regs (runtime.s).
	.globl	ren_idle
ren_idle:
	movem.l	d0-d7/a0-a1/a3-a4/a6, -(sp)
	movem.l	a3-a4/a6, (ren_idle_regs).w
	clr.w	(ren_idle_due).w
	st	(ren_idle_on).w
	move.w	(ren_log_tail).w, d0	| what waits now, in bytes of ren_log
	sub.w	(ren_log_head).w, d0
	andi.w	#(LOG_MAX-1)*8, d0
	move.w	d0, -(sp)
	move.w	(ren_log_head).w, -(sp)
	jbsr	ren_nametables
	move.w	(ren_log_head).w, d0	| ... and what was done
	sub.w	(sp)+, d0
	andi.w	#(LOG_MAX-1)*8, d0
	cmp.w	(sp)+, d0
	jbcs	1f			| all that waited (an NMI may have noted more
	clr.w	(ren_idle_late).w		| since: that is not late yet)
1:	movem.l	(sp)+, d0-d7/a0-a1/a3-a4/a6
	clr.w	(ren_idle_on).w		| (after: an interrupt in between must still take
	rts				| the game's registers from ren_idle_regs)

| The runs noted since last time, converted into ren_shadow, with DMAs
| queued for them; or, after a change of layout or too many runs, both
| nametables converted and the whole plane queued.
ren_nametables:
	jbsr	ren_tgt_main
	move.w	(ren_log_full).w, d0
	clr.w	(ren_log_full).w
	move.b	(ppu_mask+1).w, d1		| the NES drawing nothing (loading a screen,
	andi.b	#0x18, d1		| a few frames' writes): the runs only
	jbne	2f			| noted, then one redraw, in the first frame
	move.w	(ren_log_tail).w, d1		| with none, or as it draws again (the display
	cmp.w	(ren_log_head).w, d1		| kept off, ren_hold, until it is sent)
	sne	d2
	move.w	d1, (ren_log_head).w
	or.b	d2, d0
	jbeq	1f
	st	(ren_redraw).w
	st	(ren_hold).w
	rts
1:	tst.w	(ren_redraw).w
	jbne	ren_redraw_all
	rts
2:	or.w	d0, (ren_redraw).w
	tst.w	(ren_redraw).w
	jbne	ren_redraw_all
	move.w	(ren_ops_head).w, d0	| nothing queued: the staging area is free again
	cmp.w	(ren_ops_tail).w, d0
	jbne	1f
	clr.w	(ren_stage_n).w
1:	move.w	(ren_log_head).w, d0
	cmp.w	(ren_log_tail).w, d0
	jbeq	3f
	lea	(ren_log).w, a0
	adda.w	d0, a0
	move.w	(a0)+, d3		| start
	move.w	(a0)+, d4		| bytes
	move.w	(a0), d5		| step
	addq.w	#8, d0
	andi.w	#(LOG_MAX-1)*8, d0
	move.w	d0, (ren_log_head).w
	jbsr	ren_run
	tst.w	(ren_redraw).w		| (the queue filled up)
	jbne	ren_redraw_all
	tst.w	(ren_idle_on).w		| ren_idle: only until the game has its next
	jbeq	1b			| frame to run ($10, which it waits for)
	tst.b	NES_RAM+0x10
	jbpl	1b
	rts				| (the rest, and the attributes, next time)
3:	jbsr	ren_attr_flush
	tst.w	(ren_redraw).w
	jbne	ren_redraw_all
	jbra	ren_split_rows

| Both nametables converted, and the whole plane queued (in place of
| whatever was queued).
ren_redraw_all:
	move.w	(ren_log_tail).w, (ren_log_head).w	| (whatever was noted is in nes_vram)
	clr.w	(ren_redraw).w
	move.w	sr, -(sp)		| (VBlank plays the queue: not half of this)
	ori.w	#0x0700, sr
	clr.w	(ren_ops_head).w
	clr.w	(ren_ops_tail).w
	move.w	(sp)+, sr
	clr.w	(ren_stage_n).w
	clr.l	(ren_attr_dirty).w		| (all of it, now)
	clr.l	(ren_attr_dirty+4).w
	clr.l	(ren_attr_dirty+8).w
	clr.l	(ren_attr_dirty+12).w
	lea	(nes_vram+0x3C0).w, a0	| the attribute bytes, as they will be made
	lea	(ren_attr_copy).w, a1
	moveq	#15, d0
1:	move.l	(a0)+, (a1)+
	dbra	d0, 1b
	lea	0x400-64(a0), a0
	moveq	#15, d0
2:	move.l	(a0)+, (a1)+
	dbra	d0, 2b
	moveq	#0, d0			| nametable 0, rows 0-29
	jbsr	ren_convert_nt
	moveq	#1, d0
	jbsr	ren_convert_nt
	move.w	#PLANE_MAIN, d0
	move.w	#2048, d1
	moveq	#2, d2
	move.l	#ren_shadow, d3
	jbsr	ren_queue
	clr.w	(ren_spl_have+2).w		| (the split's rows again)
	jbra	ren_split_rows

| The rows the split shows, converted into its plane when they or its
| banks change (a change of layout comes here through ren_redraw_all).
ren_split_rows:
	lea	(ren_spl_want).w, a0
	lea	(ren_spl_have).w, a1
	cmpm.l	(a0)+, (a1)+
	jbne	1f
	cmpm.l	(a0)+, (a1)+
	jbne	1f
	rts
1:	move.l	(ren_spl_want).w, (ren_spl_have).w
	move.l	(ren_spl_want+4).w, (ren_spl_have+4).w
	jbsr	ren_tgt_split
	move.w	(ren_spl_have).w, d7	| plane row
	move.w	(ren_spl_have+2).w, d6	| rows
	jbra	5f
2:	move.w	d7, d1
	tst.w	(ren_mirror).w
	jbeq	3f
	moveq	#0, d0			| horizontal: rows 0-29, 30-59 (60-63: none)
	cmpi.w	#60, d1
	jbcc	4f
	cmpi.w	#30, d1
	jbcs	21f
	moveq	#1, d0
	subi.w	#30, d1
21:	moveq	#0, d2
	moveq	#31, d3
	movem.w	d6-d7, -(sp)
	jbsr	ren_convert_row_queue
	movem.w	(sp)+, d6-d7
	jbra	4f
3:	cmpi.w	#30, d1			| vertical: rows 0-29 of both
	jbcc	4f
	moveq	#0, d0
	moveq	#0, d2
	moveq	#31, d3
	movem.w	d1/d6-d7, -(sp)
	jbsr	ren_convert_row_queue
	movem.w	(sp)+, d1/d6-d7
	moveq	#1, d0
	moveq	#0, d2
	moveq	#31, d3
	movem.w	d6-d7, -(sp)
	jbsr	ren_convert_row_queue
	movem.w	(sp)+, d6-d7
4:	addq.w	#1, d7
	cmp.w	(ren_plane_rows).w, d7
	jbne	5f
	moveq	#0, d7
5:	dbra	d6, 2b
	jbra	ren_tgt_main

| d0 = nametable (0-1): all of it converted into ren_shadow, an attribute
| byte's four cells at a time.
ren_convert_nt:
	moveq	#0, d1
	moveq	#0, d2
	jbsr	ren_cell_offset
	lea	ren_shadow, a1
	adda.w	d4, a1
	lea	(nes_vram).w, a0
	tst.w	d0
	jbeq	1f
	lea	0x400(a0), a0
1:	lea	0x3C0(a0), a3		| the attribute bytes
	move.w	(ren_bgbase).w, d6
	move.w	(ren_pitch).w, d5
	subi.w	#64, d5			| (from a row's end to the next's start)
	moveq	#0, d3			| row
2:	lea	ren_quarters(pc), a4
	btst	#1, d3
	jbeq	3f
	lea	1024(a4), a4		| (the lower halves of the blocks)
3:	lea	512(a4), a6
	moveq	#7, d2
4:	moveq	#0, d0
	move.b	(a3)+, d0
	add.w	d0, d0
	move.w	(a4,d0.w), d1		| the left pair's palette line
	add.w	d6, d1
	move.w	(a6,d0.w), d4		| the right pair's
	add.w	d6, d4
	moveq	#0, d0
	move.b	(a0)+, d0
	add.w	d1, d0
	move.w	d0, (a1)+
	moveq	#0, d0
	move.b	(a0)+, d0
	add.w	d1, d0
	move.w	d0, (a1)+
	moveq	#0, d0
	move.b	(a0)+, d0
	add.w	d4, d0
	move.w	d0, (a1)+
	moveq	#0, d0
	move.b	(a0)+, d0
	add.w	d4, d0
	move.w	d0, (a1)+
	dbra	d2, 4b
	adda.w	d5, a1
	moveq	#3, d0
	and.w	d3, d0
	cmpi.w	#3, d0
	jbeq	5f
	subq.l	#8, a3			| (the same attribute bytes for the next row)
5:	addq.w	#1, d3
	cmpi.w	#30, d3
	jbne	2b
	rts

| A run: d3 = nes_vram offset where it starts, d4 = bytes it covers, d5 =
| step (1 or 32). Its cells converted and queued.
ren_run:
	move.w	d3, d0
	lsr.w	#8, d0
	lsr.w	#2, d0			| nametable
	andi.w	#0x3FF, d3
	cmpi.w	#1, d5
	jbne	4f
| Along a row (and on into the next ones): each row's part of it; then
| the attribute bytes it reaches.
	add.w	d3, d4			| end (exclusive)
1:	cmp.w	d4, d3
	jbcc	9f
	cmpi.w	#0x3C0, d3
	jbcc	3f
	move.w	d3, d1
	lsr.w	#5, d1			| row
	move.w	d3, d2
	andi.w	#31, d2			| first column
	move.w	d1, d6
	addq.w	#1, d6
	lsl.w	#5, d6			| the next row's start
	cmp.w	d4, d6
	jbls	2f
	move.w	d4, d6			| (or the run's end)
2:	move.w	d6, d3
	subq.w	#1, d3
	andi.w	#31, d3			| last column
	movem.w	d0/d4/d6, -(sp)
	jbsr	ren_row_both
	movem.w	(sp)+, d0/d4/d6
	move.w	d6, d3
	tst.w	(ren_redraw).w
	jbeq	1b
	rts
3:	move.w	d3, -(sp)		| attribute bytes
	jbsr	ren_attr
	move.w	(sp)+, d3
	addq.w	#1, d3
	cmp.w	d4, d3
	jbcs	3b
9:	rts
| Every eighth byte (step 8): a column of attribute bytes (rt_upload_attrs).
4:	cmpi.w	#8, d5
	jbne	5f
	add.w	d3, d4
41:	move.w	d3, -(sp)
	jbsr	ren_attr
	move.w	(sp)+, d3
	addq.w	#8, d3
	cmp.w	d4, d3
	jbcs	41b
	rts
| Down a column (step 32): its cells in rows 0-29, then any attribute
| bytes past them.
5:	lsr.w	#5, d4			| writes
	move.w	d3, d1
	lsr.w	#5, d1			| first row
	move.w	d3, d2
	andi.w	#31, d2			| column
	move.w	d1, d6
	add.w	d4, d6			| end row (exclusive)
	cmpi.w	#30, d1
	jbcc	7f
	move.w	d6, d3
	cmpi.w	#30, d3
	jbls	6f
	moveq	#30, d3
6:	subq.w	#1, d3			| last row
	movem.w	d0/d2/d6, -(sp)
	jbsr	ren_col_both
	movem.w	(sp)+, d0/d2/d6
	moveq	#30, d1
7:	cmp.w	d6, d1			| rows 30 and 31: attribute bytes
	jbcc	9b
	cmpi.w	#32, d1
	jbcc	9b
	move.w	d1, d3
	lsl.w	#5, d3
	add.w	d2, d3
	movem.w	d1/d3, -(sp)
	jbsr	ren_attr
	movem.w	(sp)+, d1/d3
	addq.w	#1, d1
	jbra	7b

| An attribute byte written: d0 = nametable, d3 = its offset ($3C0-$3FF).
| Each 2 x 2 cell quarter of its block whose two bits changed (from
| ren_attr_copy, the bytes the cells were made with) gets its new palette
| line put straight into ren_shadow's cells; the block is then marked in
| ren_attr_dirty, for ren_attr_flush to send. The game writes a column of
| the level's attribute bytes as it scrolls, mostly the same as before.
| d3, a0 changed.
ren_attr:
	movem.l	d5-d6, -(sp)		| (the rest only if it changed)
	lea	(nes_vram).w, a0
	tst.w	d0
	jbeq	1f
	lea	0x400(a0), a0
1:	move.b	(a0,d3.w), d5		| the byte now
	subi.w	#0x3C0, d3
	lea	(ren_attr_copy).w, a0
	tst.w	d0
	jbeq	2f
	lea	64(a0), a0
2:	move.b	(a0,d3.w), d6		| as the cells have it
	move.b	d5, (a0,d3.w)
	eor.b	d5, d6			| the bits that changed
	jbne	1f
	movem.l	(sp)+, d5-d6
	rts
1:	movem.l	d1-d2/d4/d7/a1, -(sp)
	move.w	d3, d1
	lsr.w	#3, d1			| block row
	move.w	d3, d2
	andi.w	#7, d2			| block column
	move.w	d1, d4
	tst.w	d0
	jbeq	3f
	addq.w	#8, d4
3:	lea	(ren_attr_dirty).w, a0
	bset	d2, (a0,d4.w)
	lsl.w	#2, d1			| the block's first row and column of cells
	lsl.w	#2, d2
	jbsr	ren_cell_offset
	lea	ren_shadow, a1
	adda.w	d4, a1
	move.w	(ren_pitch).w, d7
	add.w	d7, d7			| (two rows of cells)
	moveq	#3, d4			| top left
	and.b	d6, d4
	jbeq	4f
	movea.l	a1, a0
	jbsr	ren_attr_quarter
4:	lsr.b	#2, d5
	lsr.b	#2, d6
	moveq	#3, d4			| top right
	and.b	d6, d4
	jbeq	5f
	lea	4(a1), a0
	jbsr	ren_attr_quarter
5:	cmpi.w	#28, d1			| (the last row of blocks: rows 30-31 are not cells)
	jbcc	9f
	lsr.b	#2, d5
	lsr.b	#2, d6
	moveq	#3, d4			| bottom left
	and.b	d6, d4
	jbeq	6f
	lea	(a1,d7.w), a0
	jbsr	ren_attr_quarter
6:	lsr.b	#2, d5
	lsr.b	#2, d6
	moveq	#3, d4			| bottom right
	and.b	d6, d4
	jbeq	9f
	lea	4(a1,d7.w), a0
	jbsr	ren_attr_quarter
9:	movem.l	(sp)+, d1-d2/d4/d7/a1
	movem.l	(sp)+, d5-d6
	rts

| A quarter's 2 x 2 cells, from a0, get the palette line in d5's bits 0-1.
| d4 changed.
ren_attr_quarter:
	moveq	#3, d4
	and.w	d5, d4
	ror.w	#3, d4			| the palette line, in bits 13-14
	andi.w	#0x9FFF, (a0)
	or.w	d4, (a0)+
	andi.w	#0x9FFF, (a0)
	or.w	d4, (a0)
	subq.l	#2, a0
	adda.w	(ren_pitch).w, a0
	andi.w	#0x9FFF, (a0)
	or.w	d4, (a0)+
	andi.w	#0x9FFF, (a0)
	or.w	d4, (a0)
	rts

| The cells of the marked attribute blocks queued: for each nametable and
| column of blocks, each run of marked blocks down it as four columns of
| cells (ren_shadow's, copied together for the DMA).
ren_attr_flush:
	lea	(ren_attr_dirty).w, a0	| (usually none)
	move.l	(a0)+, d0
	or.l	(a0)+, d0
	or.l	(a0)+, d0
	or.l	(a0)+, d0
	jbne	10f
	rts
10:	moveq	#0, d0			| nametable
1:	moveq	#0, d5			| column of blocks
	lea	(ren_attr_dirty).w, a0
	move.w	d0, d4
	lsl.w	#3, d4
	adda.w	d4, a0
	move.l	(a0)+, d4		| (none in this nametable: the next)
	or.l	(a0), d4
	jbeq	8f
	move.l	d4, d6			| the columns of blocks with one marked
	swap	d6
	or.w	d6, d4
	move.w	d4, d6
	lsr.w	#8, d6
	or.b	d6, d4
	move.b	d4, (ren_attr_cols).w
2:	btst	d5, (ren_attr_cols).w
	jbeq	9f
	moveq	#0, d6			| row of blocks
3:	lea	(ren_attr_dirty).w, a0
	move.w	d0, d4
	lsl.w	#3, d4
	adda.w	d4, a0
	btst	d5, (a0,d6.w)
	jbeq	7f
	move.w	d6, d7			| a run: rows of blocks d6 to d7
4:	bclr	d5, (a0,d7.w)
	addq.w	#1, d7
	cmpi.w	#8, d7
	jbeq	5f
	btst	d5, (a0,d7.w)
	jbne	4b
5:	move.w	d6, d1
	lsl.w	#2, d1			| first row
	move.w	d7, d3
	lsl.w	#2, d3
	subq.w	#1, d3			| last row
	cmpi.w	#29, d3
	jbls	51f
	moveq	#29, d3
51:	move.w	d5, d2
	lsl.w	#2, d2			| first column
	move.w	d7, d6			| (go on from the run's end)
	moveq	#3, d4
6:	movem.w	d0-d6, -(sp)
	jbsr	ren_col_copy
	movem.w	(sp)+, d0-d6
	addq.w	#1, d2
	dbra	d4, 6b
	cmpi.w	#8, d6
	jbcs	3b
	jbra	9f
7:	addq.w	#1, d6
	cmpi.w	#8, d6
	jbcs	3b
9:	addq.w	#1, d5
	cmpi.w	#8, d5
	jbcs	2b
8:	addq.w	#1, d0
	cmpi.w	#2, d0
	jbcs	1b
	rts

| ren_convert_col_queue (or, ren_col_copy, ren_copy_col_queue) on the
| main plane; and the cells the split shows, on its plane (one at a time:
| they are few). d0 = nametable, d1 = first row, d3 = last row, d2 =
| column.
ren_col_both:
	movem.w	d0-d3, -(sp)
	jbsr	ren_convert_col_queue
	movem.w	(sp)+, d0-d3
	jbra	ren_col_split
ren_col_copy:
	movem.w	d0-d3, -(sp)
	jbsr	ren_copy_col_queue
	movem.w	(sp)+, d0-d3
ren_col_split:
	move.w	(ren_spl_have+2).w, d5	| rows the split shows
	jbeq	9f
	jbsr	ren_in_split		| d4: row d1's place among them (as ren_in_split)
1:	cmp.w	d5, d4
	jbcs	2f
	move.w	(ren_plane_rows).w, d6	| not shown: on to where the count goes round
	sub.w	d4, d6
	add.w	d6, d1
	moveq	#0, d4
	cmp.w	d3, d1
	jbls	1b
	rts
2:	movem.w	d0-d5, -(sp)
	jbsr	ren_tgt_split
	move.w	d2, d3
	jbsr	ren_convert_row_queue
	jbsr	ren_tgt_main
	movem.w	(sp)+, d0-d5
	addq.w	#1, d1
	addq.w	#1, d4
	cmp.w	d3, d1
	jbls	1b
9:	rts

| Carry set if the split shows row d1 of nametable d0. d4 changed.
ren_in_split:
	move.w	d1, d4			| the row's place in the plane's rows
	tst.w	(ren_mirror).w
	jbeq	1f
	tst.w	d0
	jbeq	1f
	addi.w	#30, d4
1:	sub.w	(ren_spl_have).w, d4	| (rows from the split's first, round the plane)
	jbcc	2f
	add.w	(ren_plane_rows).w, d4
2:	cmp.w	(ren_spl_have+2).w, d4
	rts

| ren_convert_row, then a DMA queued for those cells.
ren_convert_row_queue:
	movem.w	d0-d3, -(sp)
	jbsr	ren_convert_row
	movem.w	(sp)+, d0-d3
	jbsr	ren_cell_offset		| d4 = the first cell's offset in the plane
	move.w	d3, d1
	sub.w	d2, d1
	addq.w	#1, d1			| words
	move.w	d4, d0
	add.w	(ren_tgt_plane).w, d0
	moveq	#2, d2
	move.l	(ren_tgt_shadow).w, d3
	add.l	d4, d3
	jbra	ren_queue

| The targets of ren_convert_row: the main plane, or the split's.
ren_tgt_main:
	move.l	#ren_shadow, (ren_tgt_shadow).w
	move.w	#PLANE_MAIN, (ren_tgt_plane).w
	move.w	(ren_bgbase).w, (ren_tgt_base).w
	rts
ren_tgt_split:
	move.l	#ren_shadow2, (ren_tgt_shadow).w
	move.w	#PLANE_SPLIT, (ren_tgt_plane).w
	move.w	(ren_bgbase).w, (ren_tgt_base).w
	addi.w	#16*64, (ren_tgt_base).w	| (slots 16-19)
	rts

| ren_update_row_queue on the main plane; and if cells changed and the
| split shows that row, ren_convert_row_queue for the same cells on the
| split's (whose rows hold the same tiles as the main plane's).
ren_row_both:
	jbsr	ren_update_row_queue
	jbeq	9f			| (none changed)
	tst.w	(ren_spl_have+2).w
	jbeq	9f
	jbsr	ren_in_split
	jbcc	9f
	jbsr	ren_tgt_split
	jbsr	ren_convert_row_queue
	jbra	ren_tgt_main
9:	rts

| ren_convert_row_queue for only the cells whose tiles changed: the game
| writes the same tiles again often (the status bar's, every other
| frame), and a cell's palette line is kept right by ren_attr. A cell's
| low byte is its NES tile (the tables' first tiles are multiples of
| 256), so that is compared; then the cells from the first changed to
| the last, if any, converted and queued. Arguments as
| ren_convert_row_queue's; returned: Z set if none changed, else d0-d1
| kept and d2-d3 the cells converted.
ren_update_row_queue:
	jbsr	ren_cell_offset
	movea.l	(ren_tgt_shadow).w, a1
	lea	1(a1,d4.w), a1		| the first cell's low byte
	lea	(nes_vram).w, a0
	tst.w	d0
	jbeq	1f
	lea	0x400(a0), a0
1:	move.w	d1, d4
	lsl.w	#5, d4
	add.w	d2, d4
	adda.w	d4, a0			| its tile
	sub.w	d2, d3			| cells - 1
	moveq	#-1, d5			| the first changed (none yet)
2:	move.b	(a0)+, d4
	cmp.b	(a1), d4
	jbeq	4f
	tst.w	d5
	jbpl	3f
	move.w	d2, d5
3:	move.w	d2, d6			| the last
4:	addq.l	#2, a1
	addq.w	#1, d2
	dbra	d3, 2b
	tst.w	d5
	jbmi	9f
	move.w	d5, d2
	move.w	d6, d3
	movem.w	d0-d3, -(sp)
	jbsr	ren_convert_row_queue
	movem.w	(sp)+, d0-d3
	moveq	#1, d4			| (Z clear)
	rts
9:	moveq	#0, d4			| (Z set)
	rts

| d0 = nametable, d1 = row, d2 = column: d4 = the cell's offset in the
| plane (and in ren_shadow), bytes.
ren_cell_offset:
	move.w	d1, d4
	mulu.w	(ren_pitch).w, d4
	add.w	d2, d4
	add.w	d2, d4
	tst.w	d0
	jbeq	1f
	add.w	(ren_nt1).w, d4
1:	rts

| Cells of a nametable row converted into ren_shadow: d0 = nametable,
| d1 = row (0-29), d2 = first column, d3 = last. Each pair of columns
| shares a palette line, so it is looked up (ren_quarters) once a pair.
| d0-d6, a0-a1, a3-a4 changed.
ren_convert_row:
	jbsr	ren_cell_offset
	movea.l	(ren_tgt_shadow).w, a1
	adda.w	d4, a1
	lea	(nes_vram).w, a0
	tst.w	d0
	jbeq	1f
	lea	0x400(a0), a0
1:	move.w	d1, d4
	lsr.w	#2, d4
	lsl.w	#3, d4
	lea	0x3C0(a0), a3		| the row's attribute bytes
	adda.w	d4, a3
	move.w	d1, d4
	lsl.w	#5, d4
	add.w	d2, d4
	adda.w	d4, a0			| the first cell's tile
	lea	ren_quarters(pc), a4
	btst	#1, d1
	jbeq	2f
	lea	1024(a4), a4		| (the lower halves of the blocks)
2:	move.w	(ren_tgt_base).w, d6
	sub.w	d2, d3
	addq.w	#1, d3			| cells
	jbra	4f
3:	moveq	#0, d0
	move.b	(a0)+, d0		| tile
	add.w	d5, d0
	move.w	d0, (a1)+
	addq.w	#1, d2
	btst	#0, d2
	jbne	5f
4:	move.w	d2, d4			| a pair's palette line
	lsr.w	#2, d4
	moveq	#0, d1
	move.b	(a3,d4.w), d1
	add.w	d1, d1
	btst	#1, d2
	jbeq	41f
	addi.w	#512, d1
41:	move.w	(a4,d1.w), d5
	add.w	d6, d5
5:	dbra	d3, 3b
	rts

| An attribute byte's four quarters' palette lines, in bits 13-14: by
| quarter (top left, top right, bottom left, bottom right), 256 words each.
ren_quarters:
	.set	q, 0
	.rept	4
	.set	a, 0
	.rept	256
	.word	((a >> (2 * q)) & 3) << 13
	.set	a, a + 1
	.endr
	.set	q, q + 1
	.endr

| Cells of a nametable column converted into ren_shadow, and queued (from
| ren_stage, where they are made contiguous): d0 = nametable, d1 = first
| row, d3 = last, d2 = column. ren_copy_col_queue: the same, but the cells
| as ren_shadow has them already. d0-d7, a0-a1, a3-a4, a6 changed.
ren_copy_col_queue:
	moveq	#1, d6
	jbra	10f
ren_convert_col_queue:
	moveq	#0, d6
10:	move.w	d3, d7
	sub.w	d1, d7			| cells - 1
	move.w	d7, d4
	addq.w	#1, d4
	add.w	d4, d4
	add.w	(ren_stage_n).w, d4
	cmpi.w	#STAGE_SIZE, d4
	jbls	1f
	st	(ren_redraw).w		| (no room: everything again)
	rts
1:	lea	ren_stage, a4
	adda.w	(ren_stage_n).w, a4
	move.w	d4, (ren_stage_n).w
	jbsr	ren_cell_offset
	movem.w	d4/d7, -(sp)		| (for the DMA)
	move.l	a4, -(sp)
	lea	ren_shadow, a1
	adda.w	d4, a1
	move.w	(ren_pitch).w, d3
	tst.w	d6
	jbeq	1f
11:	move.w	(a1), (a4)+		| (copied)
	adda.w	d3, a1
	dbra	d7, 11b
	jbra	6f
1:	lea	(nes_vram).w, a0
	tst.w	d0
	jbeq	2f
	lea	0x400(a0), a0
2:	move.w	d2, d4
	lsr.w	#2, d4
	lea	0x3C0(a0), a3		| the column's attribute bytes (8 apart)
	adda.w	d4, a3
	move.w	d1, d4
	lsl.w	#5, d4
	add.w	d2, d4
	adda.w	d4, a0			| the first cell's tile
	lea	ren_quarters(pc), a6
	btst	#1, d2
	jbeq	21f
	lea	512(a6), a6		| (the right halves of the blocks)
21:	move.w	(ren_bgbase).w, d6
	addq.w	#1, d7			| cells
	jbra	4f
3:	moveq	#0, d0
	move.b	(a0), d0		| tile
	lea	32(a0), a0
	add.w	d5, d0
	move.w	d0, (a1)
	adda.w	d3, a1
	move.w	d0, (a4)+
	addq.w	#1, d1
	btst	#0, d1
	jbne	5f
4:	move.w	d1, d4			| a pair's palette line
	lsr.w	#2, d4
	lsl.w	#3, d4
	moveq	#0, d2
	move.b	(a3,d4.w), d2
	add.w	d2, d2
	btst	#1, d1
	jbeq	41f
	addi.w	#1024, d2
41:	move.w	(a6,d2.w), d5
	add.w	d6, d5
5:	dbra	d7, 3b
6:	move.l	(sp)+, d3		| source
	movem.w	(sp)+, d0-d1		| plane offset, cells - 1
	addq.w	#1, d1
	addi.w	#PLANE_MAIN, d0
	move.w	(ren_pitch).w, d2
	jbra	ren_queue

| A DMA queued: d0.w = VRAM address, d1.w = words, d2.w = increment,
| d3.l = source. It joins the last one queued where it carries straight
| on from it. A full queue sets ren_redraw. d0-d4, a0 changed.
ren_queue:
	move.w	sr, -(sp)		| (VBlank plays the queue, maybe over ren_idle)
	ori.w	#0x0700, sr
	move.w	(ren_ops_tail).w, d4
	cmp.w	(ren_ops_head).w, d4
	jbeq	2f			| (empty)
	subi.w	#12, d4
	jbcc	1f
	move.w	#(OPS_MAX-1)*12, d4
1:	lea	ren_ops, a0
	adda.w	d4, a0
	cmp.w	2(a0), d2		| the same increment,
	jbne	2f
	move.l	8(a0), d4		| the source carrying on
	add.w	4(a0), d4
	add.w	4(a0), d4
	cmp.l	d4, d3
	jbne	2f
	move.w	4(a0), d4		| and the address
	mulu.w	d2, d4
	add.w	(a0), d4
	cmp.w	d4, d0
	jbne	2f
	add.w	d1, 4(a0)
	move.w	(sp)+, sr
	rts
2:	move.w	(ren_ops_tail).w, d4
	lea	ren_ops, a0
	adda.w	d4, a0
	addi.w	#12, d4
	cmpi.w	#OPS_MAX*12, d4
	jbne	3f
	moveq	#0, d4
3:	cmp.w	(ren_ops_head).w, d4
	jbne	4f
	st	(ren_redraw).w		| (full)
	move.w	(sp)+, sr
	rts
4:	move.w	d0, (a0)+
	move.w	d2, (a0)+
	move.w	d1, (a0)+
	clr.w	(a0)+
	move.l	d3, (a0)
	move.w	d4, (ren_ops_tail).w
	move.w	(sp)+, sr
	rts

| ---------------------------------------------------------------- sprites
| nes_oam to the sprite table: the sprites the NES shows, in its order
| (the first on top, as on the NES), linked one to the next.
ren_sprites:
	lea	(nes_oam).w, a0
	lea	ren_sat, a1
	lea	ren_attr_bits(pc), a3
	clr.w	(ren_spr0).w
	btst	#5, (ppu_ctrl+1).w
	jbeq	ren_sprites_8x8
| 8 x 16, as the game has them: the tile's bit 0 picks the table, through
| ren_tile_8x16; the tiles' bits are ANDed together in d3, to see if any
| used the $0000 table.
	lea	ren_tile_8x16(pc), a4
	move.w	#0x0100, d6		| size: 1 x 2 cells; and the sprites so far
	moveq	#-1, d3
	move.w	#128+1-CROP, d5
	moveq	#-0x12, d4		| ($EE)
	moveq	#63, d7
1:	cmp.b	(a0), d4		| Y past $EE: not shown
	jbcs	2f
	moveq	#0, d0
	move.b	(a0)+, d0		| Y
	add.w	d5, d0
	move.w	d0, (a1)+
	addq.w	#1, d6
	move.w	d6, (a1)+		| size, link to the next
	moveq	#0, d0
	move.b	(a0)+, d0		| tile
	and.b	d0, d3
	add.w	d0, d0
	move.w	(a4,d0.w), d1
	moveq	#0, d0
	move.b	(a0)+, d0		| attributes
	add.w	d0, d0
	add.w	(a3,d0.w), d1
	move.w	d1, (a1)+
	moveq	#0, d0
	move.b	(a0)+, d0		| X
	addi.w	#128, d0
	move.w	d0, (a1)+
	dbra	d7, 1b
	jbra	3f
2:	addq.l	#4, a0
	dbra	d7, 1b
3:	btst	#0, d3
	jbne	4f
	st	(ren_spr0).w
4:	andi.w	#0xFF, d6
	jbra	7f

| 8 x 8: one cell, the table from PPUCTRL.
ren_sprites_8x8:
	moveq	#0, d6			| sprites so far
	moveq	#0, d5			| size: one cell
	moveq	#63, d7
2:	moveq	#0, d0
	move.b	(a0)+, d0		| Y
	cmpi.b	#0xEF, d0
	jbcc	4f			| (not shown)
	addi.w	#128+1-CROP, d0
	move.w	d0, (a1)+
	addq.w	#1, d6
	move.w	d6, d0
	or.w	d5, d0
	move.w	d0, (a1)+		| size, link to the next
	moveq	#0, d0
	move.b	(a0)+, d0		| tile
	moveq	#0, d1
	move.b	(a0)+, d1		| attributes
	add.w	d1, d1
	move.w	(a3,d1.w), d1
	tst.w	d5
	jbeq	5f
	move.w	d0, d2			| 8 x 16: bit 0 picks the table
	lsr.w	#1, d2
	jbcs	3f
	st	(ren_spr0).w
	andi.w	#0xFE, d0
	addi.w	#8*64, d0		| slots 8-11: the $0000 table
	jbra	6f
3:	andi.w	#0xFE, d0
	addi.w	#12*64, d0		| slots 12-15: the $1000 table
	jbra	6f
5:	btst	#3, (ppu_ctrl+1).w		| 8 x 8
	jbne	51f
	st	(ren_spr0).w
	addi.w	#8*64, d0
	jbra	6f
51:	addi.w	#12*64, d0
6:	add.w	d1, d0
	move.w	d0, (a1)+
	moveq	#0, d0
	move.b	(a0)+, d0		| X
	addi.w	#128, d0
	move.w	d0, (a1)+
	dbra	d7, 2b
	jbra	7f
4:	addq.l	#3, a0
	dbra	d7, 2b
7:	tst.w	d6
	jbne	8f
	clr.l	(a1)+			| none: one out of sight, linked to nothing
	clr.l	(a1)+
	moveq	#1, d6
	jbra	9f
8:	andi.w	#0xFF00, -6(a1)		| the last links to nothing
9:	lsl.w	#2, d6
	btst	#4, (ppu_mask+1).w		| (sprites off: none shown)
	jbne	10f
	lea	ren_sat, a1
	clr.l	(a1)+
	clr.l	(a1)
	moveq	#4, d6
10:	move.w	d6, (ren_sat_words).w
	rts

| An 8 x 16 sprite's tile as a Genesis tile: the $0000 table's are in
| slots 8-11, the $1000 table's in slots 12-15.
ren_tile_8x16:
	.set	t, 0
	.rept	256
	.word	(t & 0xFE) + 8 * 64 + (t & 1) * 4 * 64
	.set	t, t + 1
	.endr

| A NES sprite's attribute byte as the bits of a Genesis sprite's: behind
| the background = low priority; flips; palette line.
ren_attr_bits:
	.set	a, 0
	.rept	256
	.word	(((a & 0x20) ^ 0x20) << 10) + ((a & 3) << 13) + ((a & 0x80) << 5) + ((a & 0x40) << 5)
	.set	a, a + 1
	.endr

| ---------------------------------------------------------------- scroll
| The scroll at the top of the frame: as the NES's (PPUSCROLL and the
| nametable bits of PPUCTRL), over the plane's layout.
ren_scroll:
	moveq	#0, d0
	move.b	(ppu_scroll_x+1).w, d0
	moveq	#0, d1
	move.b	(ppu_scroll_y+1).w, d1
	move.b	(ppu_ctrl+1).w, d2
	tst.w	(ren_mirror).w
	jbne	1f
	btst	#0, d2			| vertical mirroring: x 0-511
	jbeq	2f
	addi.w	#256, d0
	jbra	2f
1:	btst	#1, d2			| horizontal: y 0-479
	jbeq	2f
	addi.w	#240, d1
2:	neg.w	d0
	andi.w	#0x3FF, d0
	move.w	d0, d2
	swap	d0
	move.w	d2, d0
	move.l	d0, (ren_scroll_h).w
	addq.w	#CROP, d1
	move.w	d1, d2
	swap	d1
	move.w	d2, d1
	move.l	d1, (ren_scroll_v).w
	rts

| ---------------------------------------------------------------- CHR
| The bank each slot should hold, from the MMC3's registers as the frame
| starts (the NMI has set them).
ren_chr:
	lea	(ren_want).w, a1
	moveq	#0, d0			| slots 0-3: the background table (its tiles in
	btst	#4, (ppu_ctrl+1).w		| background form)
	jbeq	1f
	moveq	#4, d0
1:	jbsr	ren_table_banks
	move.l	d1, (a1)
	move.l	d2, 4(a1)
	move.l	#-1, 8(a1)		| (4-7: unused)
	move.l	#-1, 12(a1)
	moveq	#4, d0			| slots 12-15: $1000 in sprite form
	jbsr	ren_table_banks
	move.l	d1, 24(a1)
	move.l	d2, 28(a1)
	moveq	#-1, d1			| slots 8-11: $0000 in sprite form, if used
	moveq	#-1, d2
	tst.w	(ren_spr0).w
	jbeq	2f
	moveq	#0, d0
	jbsr	ren_table_banks
2:	move.l	d1, 16(a1)
	move.l	d2, 20(a1)
	rts

| d0 = 0 for the $0000 table, 4 for $1000: its four 1 KB banks, as words,
| in d1 (first two) and d2 (last two), by the MMC3's registers. d3, d4
| changed.
ren_table_banks:
	move.w	d0, d4
	btst	#7, (mmc3_select+1).w	| (inverted: R2-R5 at $0000)
	jbeq	1f
	eori.w	#4, d4
1:	lea	(mmc3_regs).w, a0
	tst.w	d4
	jbne	2f
	moveq	#0, d1			| R0 and R1: 2 KB each
	move.b	(a0), d1
	andi.w	#0xFE, d1
	move.w	d1, d3
	addq.w	#1, d3
	swap	d1
	move.w	d3, d1
	moveq	#0, d2
	move.b	1(a0), d2
	andi.w	#0xFE, d2
	move.w	d2, d3
	addq.w	#1, d3
	swap	d2
	move.w	d3, d2
	rts
2:	moveq	#0, d1			| R2-R5: 1 KB each
	move.b	2(a0), d1
	swap	d1
	move.b	3(a0), d1
	moveq	#0, d2
	move.b	4(a0), d2
	swap	d2
	move.b	5(a0), d2
	rts
