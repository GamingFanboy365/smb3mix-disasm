| runtime.s - what the recompiled 6502 code (tools/recomp.py) calls:
| the NES hardware it expects (PPU registers, MMC3, controllers, APU),
| bank windows, jumps to addresses known only at run time, and the
| flag/stack helpers. Original work for this port (CC0).
|
| Register conventions are recomp.py's: d0 A, d1 X, d2 Y, d5 V, d6 C,
| d7 N/Z result, a3 page table, a4 6502 stack, a6 NES RAM + $80.
| Routines here keep d0-d2, d5-d7, a3, a4, a6; d3, d4, a0, a1 are scratch.

	.equ	NES_RAM, 0xFF8000
	.equ	NES_WRAM, 0xFFE000
	.equ	VDP_DATA, 0xC00000
	.equ	VDP_CTRL, 0xC00004
	.equ	PAD1_DATA, 0xA10003
	.equ	PAD1_CTRL, 0xA10009

	.equ	NES_NMI, c63_F488		| the game's vectors
	.equ	NES_RESET, c63_FF48
	.equ	NES_IRQ, c63_F781
	.equ	CROP, 8			| render.s: NES lines above the Genesis screen

| ---------------------------------------------------------------- RAM
| Placed by md.ld at $FF8800-$FFDFFF (the NES's unused addresses), so
| the translated code can reach these with absolute short addressing.
	.section .bss.rt,"aw",@nobits
	.even
	.globl	rt_win_8000, rt_win_A000, rt_win_C000, rt_win_E000, rt_irq_disabled
rt_win_8000:	.space 4		| 68000 address of the bank mapped at $8000
rt_win_A000:	.space 4		| ... $A000
rt_win_C000:	.space 4		| ... $C000
rt_win_E000:	.space 4		| ... $E000
rt_pagetable:	.space 8*1024		| page tables, 256 longs each: the 68000 address of each
					| 6502 page, for eight pairs of banks at $A000 and $C000
					| (a3 is at the one for the pair mapped: rt_fix_pages)
rt_irq_disabled: .space 2
rt_in_nmi:	.space 2
	.globl	mmc3_regs, mmc3_select, mmc3_irq_latch, ppu_mask, oam_addr, ppu_status, ppu_toggle
	.globl	mmc3_mirror, mmc3_irq_on, ppu_ctrl, ppu_scroll_x, ppu_scroll_y, ppu_wbase
mmc3_select:	.space 2
mmc3_regs:	.space 8		| R0-R7
mmc3_mirror:	.space 2		| $A000: 0 vertical, 1 horizontal
ppu_nt_base:	.space 16		| where nametables $2000/$2400/$2800/$2C00 are, by the mirroring
mmc3_irq_latch:	.space 2
mmc3_irq_on:	.space 2
ppu_ctrl:	.space 2
ppu_mask:	.space 2
ppu_status:	.space 2
ppu_addr:	.space 2		| v (less what the write cache below has added)
| The $2007 write cache: a5 is where the next write goes and a2 the step
| (1 or 32) in every translated routine, with
ppu_wbase:	.space 4		|   where a5 was when v was last brought up to date,
	.globl	ppu_wleft
ppu_wleft:	.space 2		|   and how many writes before the mapping changes
ppu_toggle:	.space 2		| the $2005/$2006 write latch
	.globl	ppu_tmp, ppu_2006_count
ppu_tmp:	.space 2
ppu_2006_count:	.space 2		| $2006 address writes completed
ppu_scroll_x:	.space 2
ppu_scroll_y:	.space 2
ppu_readbuf:	.space 2
oam_addr:	.space 2
pad_now:	.space 2		| NES buttons, A B Select Start Up Down Left Right in bits 7-0
pad_shift:	.space 2
pad_strobe:	.space 2
	.globl	nes_vram, nes_pal, nes_oam
nes_vram:	.space 4096		| four nametables (two used, by mirroring)
nes_pal:	.space 32
nes_oam:	.space 256
	.globl	rt_crash_pc, rt_lag_frames
rt_crash_pc:	.space 4
	.globl	rt_crash_regs, rt_stack_check
rt_stack_check:	.space 2		| test builds: which interrupt left a stack changed
rt_crash_regs:	.space 64		| d0-d7, a0-a7
rt_lag_frames:	.space 2		| NMIs that found the main loop still busy ($1C = 0)
	.globl	rt_game_frames
rt_nmi_2006:	.space 2		| ppu_2006_count after the last NMI, and any IRQ's writes since
rt_game_frames:	.space 2		| NMIs that found it waiting: the game's own frames
	.globl	rt_irq_count, rt_hint_count
rt_irq_count:	.space 2		| IRQs passed on to the game
rt_hint_count:	.space 2		| line interrupts taken
rt_nmi_held:	.space 2		| test builds: an NMI waits for the main loop
prof_lines:	.space 2		| profile builds: lines until the MMC3's IRQ
	.globl	rt_pages_dirty, rt_ptr_slots
rt_ptr_slots:	.space 16		| pointers a loop reads but cannot change, worked out before it
					| (recomp.py's find_hoists); the NMI and IRQ keep them
rt_pages_dirty:	.space 2		| set: a bank switch since the page table was last put right
rt_table_keys:	.space 16		| each page table's banks: R6 ($C000), R7 ($A000)
rt_table_next:	.space 2		| the table last made, times 2: the next one after it is reused
rt_code_cache:	.space 2048		| rt_find_code's last finds: 256 of (6502 address.w, unused.w, code.l)
	.globl	rt_idle_spins
rt_idle_spins:	.space 4		| turns of the main loop's wait for the frame (92 cycles each)

| ---------------------------------------------------------------- start
	.text
	.globl	rt_start
rt_start:
	lea	NES_RAM+0x80, a6
	lea	NES_RAM+0x200, a4	| S = $FF
	lea	(rt_pagetable).w, a3
	lea	rt_open_bus, a5		| the $2007 cache, empty
	move.l	a5, (ppu_wbase).w
	movea.w	#1, a2
	moveq	#0, d0
	moveq	#0, d1
	moveq	#0, d2
	moveq	#0, d5
	moveq	#0, d6
	moveq	#0, d7
	move.l	#prg62, (rt_win_8000).w
	move.l	#prg00, (rt_win_A000).w
	move.l	#prg01, (rt_win_C000).w
	move.l	#prg63, (rt_win_E000).w
	move.b	#1, (mmc3_regs+6).w		| (as the windows say)
	move.b	#0, (mmc3_regs+7).w
	clr.w	(rt_pages_dirty).w
	bsr	rt_build_pagetable
	jbsr	ren_init
	jbsr	ppu_set_mirroring
	.ifdef	PROFILE			| profile builds: a line interrupt every 4 lines (every
	move.w	#0x8A03, VDP_CTRL	| line slows the game enough to move its IRQs)
	move.w	#0x8014, VDP_CTRL
	.endif
	move.w	#0x2300, sr		| interrupts on: line (4) and vertical (6)
	jmp	NES_RESET

| The page table: for each 6502 page, the 68000 address it reads.
rt_build_pagetable:
	movem.l	d0-d1/a0-a1, -(sp)
	lea	(rt_pagetable).w, a0
	moveq	#0, d0			| pages $00-$1F: 2 KB of RAM, mirrored
1:	move.l	d0, d1
	andi.l	#7, d1
	lsl.l	#8, d1
	addi.l	#NES_RAM, d1
	move.l	d1, (a0)+
	addq.w	#1, d0
	cmpi.w	#0x20, d0
	jbne	1b
2:	move.l	#rt_open_bus, (a0)+	| $20-$5F: registers (read through the page table only by mistake)
	addq.w	#1, d0
	cmpi.w	#0x60, d0
	jbne	2b
3:	move.l	d0, d1			| $60-$7F: PRG RAM
	subi.l	#0x60, d1
	lsl.l	#8, d1
	addi.l	#NES_WRAM, d1
	move.l	d1, (a0)+
	addq.w	#1, d0
	cmpi.w	#0x80, d0
	jbne	3b
	movem.l	(sp)+, d0-d1/a0-a1
	moveq	#3, d3			| $80-$FF: the four bank windows
4:	bsr.s	rt_window_pages
	dbra	d3, 4b
	movem.l	d0/a0-a1, -(sp)		| the other seven tables: as the first, for no banks yet
	lea	(rt_pagetable).w, a0
	lea	(rt_pagetable+1024).w, a1
	move.w	#7*256-1, d0
5:	move.l	(a0)+, (a1)+
	dbra	d0, 5b
	lea	(rt_table_keys).w, a0
	move.w	#0x0100, (a0)+		| (the first: R6 = 1, R7 = 0, as rt_start maps)
	moveq	#6, d0
6:	move.w	#0xFFFF, (a0)+
	dbra	d0, 6b
	clr.w	(rt_table_next).w
	movem.l	(sp)+, d0/a0-a1
	rts

| d3 = window (0-3): its 32 page entries from rt_win_xxxx.
rt_window_pages:
	movem.l	d0/a0-a1, -(sp)
	move.w	d3, d0
	lsl.w	#2, d0
	lea	(rt_win_8000).w, a1
	movea.l	(a1,d0.w), a1		| base of the bank
	lea	(rt_pagetable+0x200).w, a0	| page $80
	lsl.w	#5, d0			| window * 32 pages * 4 bytes
	adda.w	d0, a0
	jbsr	rt_fill_pages
	movem.l	(sp)+, d0/a0-a1
	rts

| 32 page entries at a0 for the bank at a1 (both changed).
rt_fill_pages:
	.rept	32
	move.l	a1, (a0)+
	lea	256(a1), a1
	.endr
	rts

rt_open_bus:
	.space	256

| ---------------------------------------------------------------- interrupts
	.globl	rt_vint
rt_vint:
	movem.l	d0-d7/a0-a1/a3-a4/a6, -(sp)
	jbsr	ren_vblank		| render.s: first the VDP's updates, while VBlank lasts
	.ifdef	LOCKSTEP			| test builds: where VBlank found the 68000, 256 frames' worth
	move.w	0xFF1FFE, d0
	lea	0xFF2000, a0
	move.l	58(sp), (a0,d0.w)		| the interrupted PC (after the 52 saved bytes, the JSR's 4 and SR's 2)
	addq.w	#4, d0
	andi.w	#0x3FF, d0
	move.w	d0, 0xFF1FFE
	cmpi.l	#rt_text_end, 58(sp)
	jbcs	7f				| (the runtime's own code uses them as it likes)
	move.l	4(sp), d0			| translated code's X and Y must be bytes
	or.l	8(sp), d0
	andi.l	#0xFFFFFF00, d0
	jbeq	7f
	move.w	#5, (rt_stack_check).w
	bra	rt_crash
7:
	.endif
	.ifdef	PROFILE
	move.w	(mmc3_irq_latch).w, (prof_lines).w
	addq.w	#1, (prof_lines).w
	.endif
	bsr	rt_read_pad
	ori.w	#0x80, (ppu_status).w	| the NES's VBlank flag
	movem.l	40(sp), a3-a4/a6	| the game's again, for the NMI handler
	tst.w	(ren_idle_on).w
	jbeq	8f
	movem.l	(ren_idle_regs).w, a3-a4/a6	| (render.s had them)
8:
	jbsr	rt_nmi
	jbsr	apu_frame		| sound.s: the APU's frame, on the sound chips
	jbsr	ren_prepare		| render.s: the next frame's updates, made ready
	movem.l	(sp)+, d0-d7/a0-a1/a3-a4/a6
	rts

| The NES's NMI, unless it is off or the last one is still running.
rt_nmi:
	tst.w	(rt_in_nmi).w
	jbne	1f			| still in the last frame's NMI
	btst	#7, (ppu_ctrl+1).w
	jbeq	1f			| NMI off
	.ifdef	LOCKSTEP			| test builds: the NMI waits for the main loop to wait for
	tst.w	(rt_nmi_held).w		| it (rt_held_nmi), as on tools/lockstep.py's NES, which
	jbmi	8f			| has time to spare
	move.w	#1, (rt_nmi_held).w
	tst.b	NES_RAM+0x1C
	jbne	1f
	addq.w	#1, (rt_lag_frames).w
	rts
8:	clr.w	(rt_nmi_held).w
	bsr	rt_lockstep_pad		| (the buttons tools/lockstep.py gives this game frame)
	.else				| other builds: an NMI while the game is still busy with
	tst.b	NES_RAM+0x1C		| its frame is taken in the game's map and levels
	jbne	9f			| (NMI_Mode $C0), whose handler copes, as the NES can be
	cmpi.b	#0xC0, NES_RAM+0x100	| late there too; elsewhere it waits for the next
	jbne	8f			| VBlank. The port is late where the NES never is: the
	move.w	(ppu_2006_count).w, d0	| first frames of the title and of the player select
	cmp.w	(rt_nmi_2006).w, d0		| screen, drawn with the NMI on, whose handler would
	jbeq	9f			| set PPUADDR between the game's $2006 and $2007 writes
8:	addq.w	#1, (rt_lag_frames).w	| and lose rows. So it waits too when the main loop has
	rts				| written $2006 since the last NMI (rt_nmi_2006)
9:
	.endif
	move.w	#1, (rt_in_nmi).w
	jbsr	rt_push_slots
	jbsr	rt_clean_regs
	move.w	(rt_irq_disabled).w, -(sp)	| restored after: RTI gives the interrupted code its I flag back
	move.b	#1, (rt_irq_disabled).w	| (the 6502 sets I as it takes the NMI)
	tst.b	NES_RAM+0x1C
	jbne	4f
	addq.w	#1, (rt_lag_frames).w
	jbra	2f
4:
	.ifdef	LOCKSTEP			| test builds: NES RAM as the NMI begins, for tools/lockstep.py,
	.ifndef	PROFILE			| at $FF1000 for an even game frame, $FF3800 for an odd one (a
	lea	NES_RAM, a0		| held NMI can run late in one of its frames, and the next on
	lea	0xFF1000, a1		| time); made before rt_game_frames counts it, so that it is
	btst	#0, (rt_game_frames+1).w	| whole once the count shows
	jbne	3f
	lea	0xFF3800, a1
3:	move.w	#511, d0
7:	move.l	(a0)+, (a1)+
	dbra	d0, 7b
	.endif
	.endif
	addq.w	#1, (rt_game_frames).w
2:
	.ifdef	LOCKSTEP			| test builds: the NMI must leave the 68000 stack as it found it
	move.l	#0x4E4D4931, -(sp)
	move.l	a4, -(sp)
	jsr	NES_NMI
	move.l	(sp)+, d0
	cmpi.l	#0x4E4D4931, (sp)+
	jbeq	5f
	move.w	#1, (rt_stack_check).w
	bra	rt_crash
5:	cmpa.l	d0, a4
	jbeq	6f
	move.w	#2, (rt_stack_check).w		| (or the 6502 stack)
	bra	rt_crash
6:
	.else
	jsr	NES_NMI
	.endif
	st	(rt_pages_dirty).w		| (the handler's bank switches may have reused the table
	move.w	(sp)+, (rt_irq_disabled).w	| the interrupted code's a3 is at)
	jbsr	rt_pop_slots
	move.w	(ppu_2006_count).w, (rt_nmi_2006).w
	clr.w	(rt_in_nmi).w
1:	rts

	.ifdef	LOCKSTEP
| Test builds: the buttons of the game frame the NMI starts, from the four
| tools/lockstep.py leaves at $FF1FF8 (by game frame, round them), rather
| than the pad: a Genesis frame can hold two game frames (a held NMI run
| late in it, then its own), and the pad only one state.
rt_lockstep_pad:
	move.w	(rt_game_frames).w, d0
	andi.w	#3, d0
	lea	0xFF1FF8, a0
	moveq	#0, d2
	move.b	(a0,d0.w), d2
	move.w	d2, (pad_now).w
	rts

| Test builds: called as the main loop waits for the frame; an NMI held
| back (rt_nmi) runs now, as if VBlank came now.
	.globl	rt_held_nmi
rt_held_nmi:
	tst.w	(rt_nmi_held).w
	jbne	1f
	rts
1:	move.w	sr, -(sp)
	.ifndef	PROFILE			| (profile builds: the line interrupt still samples)
	move.w	#0x2600, sr		| (the line interrupt waits, as in VBlank)
	.endif
	movem.l	d0-d7/a0-a1/a3-a4/a6, -(sp)
	move.w	#-1, (rt_nmi_held).w	| (now)
	jbsr	rt_nmi
	movem.l	(sp)+, d0-d7/a0-a1/a3-a4/a6
	move.w	(sp)+, sr
	rts
	.endif

| rt_ptr_slots onto the stack, under the return address, and back: an
| interrupt handler's loops may use them. d0-d3/a0 are changed (the
| handlers' callers have saved them).
rt_push_slots:
	movea.l	(sp)+, a0
	movem.l	(rt_ptr_slots).w, d0-d3
	movem.l	d0-d3, -(sp)
	jmp	(a0)
rt_pop_slots:
	movea.l	(sp)+, a0
	movem.l	(sp)+, d0-d3
	movem.l	d0-d3, (rt_ptr_slots).w
	jmp	(a0)

| An interrupt can find the runtime's own code using d0-d2 for other
| things (a bank's address, say); the NES handler is given them as bytes,
| as A, X and Y always are in translated code. (The interrupted code gets
| its own back from the stack afterwards.)
rt_clean_regs:
	andi.l	#0xFF, d0
	andi.l	#0xFF, d1
	andi.l	#0xFF, d2
	rts

| ---------------------------------------------------------------- crash
	.globl	rt_crash
rt_crash:
	move.w	#0x2700, sr
	movem.l	d0-d7/a0-a7, (rt_crash_regs).w	| for a debugger: the registers as it stopped
	move.l	(sp), (rt_crash_pc).w
	move.l	#0xC0000000, VDP_CTRL
	move.w	#0x000E, VDP_DATA	| red
1:	bra.s	1b

	.globl	rt_izx_pointer
rt_izx_pointer:
	bra	rt_crash

| ---------------------------------------------------------------- jumps
| d4.w = 6502 address in a bank window: its translated code.
	.globl	rt_jump_indirect, rt_jump_window, rt_call_window
rt_jump_indirect:
rt_jump_window:
	jbsr	rt_find_code
	jmp	(a0)
rt_call_window:
	jbsr	rt_find_code
	jmp	(a0)			| (the JSR into rt_call_window left the return address)

| a0 = the translated code at d4.w in the bank its window holds now. Its
| callers jump to a block's start next, where d3, d4, a1 hold nothing, so
| the cache's hit (rt_code_cache) changes them and saves nothing. An entry
| is found at (address ^ bank) & $FF, so one there with the address is the
| bank's too, and only the address is kept in it.
rt_find_code:
	cmpi.w	#0xA000, d4		| d3 = the bank at the address's window
	jbcs	1f
	cmpi.w	#0xE000, d4
	jbcc	2f
	moveq	#63, d3
	cmpi.w	#0xC000, d4
	jbcc	3f
	and.b	(mmc3_regs+7).w, d3		| $A000: R7
	jbra	4f
3:	and.b	(mmc3_regs+6).w, d3		| $C000: R6
	jbra	4f
1:	moveq	#62, d3
	jbra	4f
2:	moveq	#63, d3
4:	eor.b	d4, d3
	andi.w	#0xFF, d3
	lsl.w	#3, d3
	lea	(rt_code_cache).w, a1
	adda.w	d3, a1
	cmp.w	(a1), d4
	jbne	5f
	movea.l	4(a1), a0
	rts
5:	movem.l	d0-d2, -(sp)		| not there: the bank's table, by binary search
	lsr.w	#3, d3
	eor.b	d4, d3			| (the bank again)
	andi.w	#63, d3
	lsl.w	#2, d3
	lea	rt_entry_tables, a0
	movea.l	(a0,d3.w), a0		| the bank's table: count, then (addr.w, code.l)
	move.w	(a0)+, d1		| count
	moveq	#0, d2			| over [d2, d1)
6:	cmp.w	d1, d2
	jbge	9f
	move.w	d2, d3
	add.w	d1, d3
	lsr.w	#1, d3
	move.w	d3, d0			| (6 bytes an entry)
	add.w	d0, d0
	add.w	d3, d0
	add.w	d0, d0
	cmp.w	(a0,d0.w), d4
	jbeq	8f
	jbcs	7f			| d4 < entry
	move.w	d3, d2
	addq.w	#1, d2
	jbra	6b
7:	move.w	d3, d1
	jbra	6b
8:	movea.l	2(a0,d0.w), a0
	move.w	d4, (a1)
	move.l	a0, 4(a1)
	movem.l	(sp)+, d0-d2
	rts
9:	movem.l	(sp)+, d0-d2
	bra	rt_crash

| ---------------------------------------------------------------- flags and stack
	.globl	rt_php, rt_plp, rt_txs, rt_tsx
rt_php:
	moveq	#0x30, d4		| (bits 5 and 4 are pushed set)
	tst.b	(rt_irq_disabled).w
	jbeq	1f
	ori.b	#0x04, d4
1:	tst.b	d6
	jbeq	1f
	ori.b	#0x01, d4
1:	tst.b	d5
	jbeq	2f
	ori.b	#0x40, d4
2:	tst.b	d7
	jbne	3f
	ori.b	#0x02, d4
3:	bpl.s	4f
	ori.b	#0x80, d4
4:	move.b	d4, -(a4)
	rts
rt_plp:
	move.b	(a4)+, d4
	btst	#2, d4
	sne	(rt_irq_disabled).w
	btst	#0, d4
	sne	d6
	btst	#6, d4
	sne	d5
	moveq	#1, d7			| N/Z: zero if Z, negative if N
	btst	#1, d4
	jbeq	1f
	moveq	#0, d7
1:	btst	#7, d4
	jbeq	2f
	move.b	#0x80, d7
2:	rts
rt_txs:
	moveq	#0, d4
	move.b	d1, d4
	lea	NES_RAM+0x101, a4
	adda.w	d4, a4
	rts
rt_tsx:
	move.l	a4, d4
	subi.l	#NES_RAM+0x101, d4
	move.b	d4, d1
	rts

| ---------------------------------------------------------------- PPU
| Register reads return the value in d3.
	.globl	rt_read_2002, rt_read_2007
rt_read_2002:
	move.w	(ppu_status).w, d3
	andi.w	#0x7F, (ppu_status).w
	clr.w	(ppu_toggle).w
	rts
rt_read_2007:
	bsr	ppu_sync
	move.w	(ppu_readbuf).w, d3
	movem.l	d4/a0, -(sp)
	bsr	ppu_vram_ptr		| a0 = byte at v (or 0 if CHR)
	move.b	(a0), d4
	move.w	d4, (ppu_readbuf).w
	bsr	ppu_increment
	movem.l	(sp)+, d4/a0
	rts

| Register writes take the value in d3.
	.globl	rt_write_2000, rt_write_2001, rt_write_2003, rt_write_2005, rt_write_2006, rt_write_2007
rt_write_2000:
	move.b	(ppu_ctrl+1).w, d4
	eor.b	d3, d4
	btst	#2, d4
	jbeq	1f
	bsr	ppu_sync		| (the step changes)
1:	move.b	d3, (ppu_ctrl+1).w
	rts
rt_write_2001:
	move.b	d3, (ppu_mask+1).w
	tst.w	(ren_in_hint).w		| the IRQ handler turning the picture off for a
	jbeq	1f			| while: render.s makes the split a line later
	btst	#3, d3
	jbne	1f
	btst	#4, d3
	jbne	1f
	st	(ren_split_off).w
1:	rts
rt_write_2003:
	move.b	d3, (oam_addr+1).w
	rts
rt_write_2005:
	tst.w	(ppu_toggle).w
	jbne	1f
	move.b	d3, (ppu_scroll_x+1).w
	move.w	#1, (ppu_toggle).w
	rts
1:	move.b	d3, (ppu_scroll_y+1).w
	clr.w	(ppu_toggle).w
	rts
rt_write_2006:
	tst.w	(ppu_toggle).w
	jbne	1f
	move.b	d3, (ppu_tmp).w		| high byte
	move.w	#1, (ppu_toggle).w
	rts
1:	move.b	d3, (ppu_tmp+1).w
	jbsr	ren_note_scratch	| (render.s: the run of writes that ends here)
	clr.w	(ppu_toggle).w
	addq.w	#1, (ppu_2006_count).w	| (render.s: a split that moves v)
	move.w	(ppu_tmp).w, d4		| the cache made ready for the writes to come
	andi.w	#0x3FFF, d4		| (the game sets v to write there, mostly):
	move.w	d4, (ppu_addr).w	| a nametable here, with d3, d4 and a0 (the
	cmpi.w	#0x2000, d4		| translated code's scratch) alone, as ppu_point
	jbcs	6f
	cmpi.w	#0x3F00, d4
	jbcc	5f
	moveq	#0x0C, d3
	and.b	(ppu_tmp).w, d3		| (which of the four, times 4)
	lea	(ppu_nt_base).w, a0
	movea.l	(a0,d3.w), a0
	move.w	d4, d3
	andi.w	#0x03FF, d3
	adda.w	d3, a0
	movea.l	a0, a5
	move.l	a0, (ppu_wbase).w
	neg.w	d3
	addi.w	#0x400, d3		| bytes left in it
	cmpi.w	#0x3C00, d4
	jbcs	2f
	subi.w	#0x100, d3		| (to $3F00)
2:	btst	#2, (ppu_ctrl+1).w
	jbne	3f
	movea.w	#1, a2
	move.w	d3, (ppu_wleft).w
	rts
3:	movea.w	#32, a2
	addi.w	#31, d3
	lsr.w	#5, d3
	move.w	d3, (ppu_wleft).w
	rts
5:	movem.l	d4-d6/a0, -(sp)		| the palette
	moveq	#0, d6
	jbra	ppu_point
6:	move.l	a5, (ppu_wbase).w	| CHR: v set for the scroll, not to write there.
	clr.w	(ppu_wleft).w		| The cache is emptied; a write would refill it
	rts
| Runs of nametable writes (the game clears and fills whole screens this
| way) take the fast path: the cache says where the byte goes.
rt_write_2007:
	subq.w	#1, (ppu_wleft).w
	jbpl	1f
	jbsr	rt_ppu_refill
1:	move.b	d3, (a5)
	adda.l	a2, a5
	rts

| Called by a $2007 write (translated code does the rest inline) when the
| cache is used up: v brought up to date, then a5/a2/ppu_wleft set for
| this write and the ones after it that go to the same nametable (or the
| palette, step 1). CHR is written one at a time. All else is kept, the
| CCR aside.
	.globl	rt_ppu_refill
rt_ppu_refill:
	.ifdef	LOCKSTEP
	addq.w	#1, 0xFF1FF0
	.endif
	jbsr	ren_note_writes		| (render.s: the run of writes that ends here)
	movem.l	d4-d6/a0, -(sp)
	move.l	a5, d4			| v brought up to date (ppu_sync)
	sub.l	(ppu_wbase).w, d4
	add.w	(ppu_addr).w, d4
	andi.w	#0x3FFF, d4
	move.w	d4, (ppu_addr).w
	moveq	#1, d6			| (this write among those the cache takes)
| The cache set for v = d4 (also in ppu_addr): a5 where it lives, a2 the
| step, ppu_wleft the writes it takes, less d6. d4-d6/a0 are restored from
| the stack.
ppu_point:
	movea.w	#1, a2			| step 1 ...
	btst	#2, (ppu_ctrl+1).w
	jbeq	1f
	movea.w	#32, a2			| ... or 32
1:	cmpi.w	#0x2000, d4
	jbcs	8f
	cmpi.w	#0x3F00, d4
	jbcc	7f
	move.w	d4, d5			| a nametable: to the end of its 1 KB (or $3F00),
	andi.w	#0x0C00, d5		| through ppu_nt_base (as ppu_nt_ptr)
	lsr.w	#8, d5
	lea	(ppu_nt_base).w, a0
	movea.l	(a0,d5.w), a0
	move.w	d4, d5
	andi.w	#0x03FF, d5
	adda.w	d5, a0
	movea.l	a0, a5
	move.l	a0, (ppu_wbase).w
	neg.w	d5
	addi.w	#0x400, d5		| bytes left in it
	cmpi.w	#0x3C00, d4
	jbcs	2f
	subi.w	#0x100, d5		| (to $3F00)
2:	cmpa.w	#1, a2
	jbeq	3f
	addi.w	#31, d5
	lsr.w	#5, d5
3:	sub.w	d6, d5
	move.w	d5, (ppu_wleft).w
	movem.l	(sp)+, d4-d6/a0
	rts
7:	cmpa.w	#1, a2
	jbne	8f
	andi.w	#0x1F, d4		| the palette, step 1: to the end of its 32 bytes
	lea	(nes_pal).w, a0		| (render.s folds the backdrop's mirrors, $3F10
	adda.w	d4, a0			| and the like, as it notes the run)
	movea.l	a0, a5
	move.l	a0, (ppu_wbase).w
	moveq	#32, d5
	sub.w	d4, d5
	sub.w	d6, d5
	move.w	d5, (ppu_wleft).w
	movem.l	(sp)+, d4-d6/a0
	rts
8:	jbsr	ppu_vram_ptr		| CHR, or the palette by 32s: one write at a time
	movea.l	a0, a5
	move.l	a0, (ppu_wbase).w
	moveq	#1, d5
	sub.w	d6, d5
	move.w	d5, (ppu_wleft).w
	movem.l	(sp)+, d4-d6/a0
	rts

| d3.w (1-256) writes of d0 to $2007, for a translated fill loop: as many
| at a time as the cache takes. d3 is changed; all else is kept, the CCR
| aside.
	.globl	rt_ppu_fill
rt_ppu_fill:
	move.w	d4, -(sp)
1:	move.w	(ppu_wleft).w, d4		| writes the cache still takes
	jbgt	2f
	subq.w	#1, (ppu_wleft).w		| none: one the usual way
	jbsr	rt_ppu_refill
	move.b	d0, (a5)
	adda.l	a2, a5
	subq.w	#1, d3
	jbne	1b
	jbra	9f
2:	cmp.w	d3, d4
	jbls	3f
	move.w	d3, d4			| d4: as many as both allow
3:	sub.w	d4, (ppu_wleft).w
	sub.w	d4, d3
	subq.w	#1, d4
	cmpa.w	#1, a2
	jbne	5f
4:	move.b	d0, (a5)+
	dbra	d4, 4b
	jbra	6f
5:	move.b	d0, (a5)
	adda.l	a2, a5
	dbra	d4, 5b
6:	tst.w	d3
	jbne	1b
9:	move.w	(sp)+, d4
	rts

| v brought up to date with the writes the cache took; the cache emptied
| (the next write refills it).
ppu_sync:
	cmpa.l	(ppu_wbase).w, a5
	jbne	1f
	clr.w	(ppu_wleft).w		| (nothing written since)
	rts
1:	jbsr	ren_note_writes		| (render.s: the run of writes that ends here)
	move.l	d4, -(sp)
	move.l	a5, d4
	sub.l	(ppu_wbase).w, d4
	add.w	d4, (ppu_addr).w
	andi.w	#0x3FFF, (ppu_addr).w
	move.l	a5, (ppu_wbase).w
	clr.w	(ppu_wleft).w
	move.l	(sp)+, d4
	rts

ppu_increment:
	move.w	d4, -(sp)
	moveq	#1, d4
	btst	#2, (ppu_ctrl+1).w
	jbeq	1f
	moveq	#32, d4
1:	add.w	d4, (ppu_addr).w
	andi.w	#0x3FFF, (ppu_addr).w
	move.w	(sp)+, d4
	rts

| a0 = where the PPU address v lives here: nametables (mirrored), the
| palette, or a scratch byte for CHR (CHR-ROM is not written).
ppu_vram_ptr:
	move.w	d4, -(sp)
	move.w	(ppu_addr).w, d4
	cmpi.w	#0x2000, d4
	jbcs	3f
	cmpi.w	#0x3F00, d4
	jbcc	4f
	jbsr	ppu_nt_ptr
	move.w	(sp)+, d4
	rts
3:	lea	rt_open_bus, a0		| CHR
	move.w	(sp)+, d4
	rts
4:	andi.w	#0x1F, d4		| palette: $3F10/14/18/1C are $3F00/04/08/0C
	move.w	d4, -(sp)
	andi.w	#0x13, d4
	cmpi.w	#0x10, d4
	movem.w	(sp)+, d4		| (flags kept)
	jbne	5f
	andi.w	#0x0F, d4
5:	lea	(nes_pal).w, a0
	adda.w	d4, a0
	move.w	(sp)+, d4
	rts

| a0 = where nametable address d4 ($2000-$3EFF) is: through ppu_nt_base,
| the four nametables' places by the mirroring. d4 is changed.
ppu_nt_ptr:
	move.w	d4, -(sp)
	andi.w	#0x0C00, d4		| nametable 0-3, times 4
	lsr.w	#8, d4
	lea	(ppu_nt_base).w, a0
	movea.l	(a0,d4.w), a0
	move.w	(sp)+, d4
	andi.w	#0x03FF, d4
	adda.w	d4, a0
	rts

| ppu_nt_base for the mirroring in mmc3_mirror.
ppu_set_mirroring:
	move.l	#nes_vram, (ppu_nt_base).w
	move.l	#nes_vram+0x400, (ppu_nt_base+12).w
	tst.w	(mmc3_mirror).w
	jbne	1f
	move.l	#nes_vram+0x400, (ppu_nt_base+4).w	| vertical: $2000=$2800, $2400=$2C00
	move.l	#nes_vram, (ppu_nt_base+8).w
	rts
1:	move.l	#nes_vram, (ppu_nt_base+4).w	| horizontal: $2000=$2400, $2800=$2C00
	move.l	#nes_vram+0x400, (ppu_nt_base+8).w
	rts

| ---------------------------------------------------------------- OAM DMA
	.globl	rt_write_4014
rt_write_4014:
	movem.l	d4/a0-a1, -(sp)
	moveq	#0, d4
	move.b	d3, d4
	lsl.w	#8, d4
	andi.w	#0x07FF, d4
	lea	NES_RAM, a0
	adda.w	d4, a0
	lea	(nes_oam).w, a1
	.rept	64
	move.l	(a0)+, (a1)+
	.endr
	movem.l	(sp)+, d4/a0-a1
	rts

| ---------------------------------------------------------------- MMC3
	.globl	rt_write_mmc3_8000, rt_write_mmc3_8001, rt_write_mmc3_A000, rt_write_mmc3_A001
	.globl	rt_write_mmc3_C000, rt_write_mmc3_C001, rt_write_mmc3_E000, rt_write_mmc3_E001
rt_write_mmc3_8000:
	move.b	d3, (mmc3_select+1).w
	rts
| The game maps banks often, many times the one already there: those
| writes cost nothing; a new one rewrites its window's 32 page entries.
rt_write_mmc3_8001:
	move.l	a0, -(sp)
	moveq	#7, d4
	and.w	(mmc3_select).w, d4
	lea	(mmc3_regs).w, a0
	cmp.b	(a0,d4.w), d3
	jbeq	2f			| no change
	subq.w	#6, d4
	jbcs	3f			| CHR banks: kept for drawing
	st	(rt_pages_dirty).w		| PRG: R6 at $C000, R7 at $A000 (mode 1); the
	move.b	d3, 6(a0,d4.w)		| page entries are put right when next needed
	andi.w	#63, d3			| (rt_fix_pages: dirty set before and after, so
	add.w	d3, d3			| that an interrupt in between cannot leave it
	add.w	d3, d3			| clear with the entries wrong)
	lea	rt_bank_base, a0
	tst.w	d4
	jbeq	1f
	move.l	(a0,d3.w), (rt_win_A000).w
	st	(rt_pages_dirty).w
	movea.l	(sp)+, a0
	rts
1:	move.l	(a0,d3.w), (rt_win_C000).w
	st	(rt_pages_dirty).w
2:	movea.l	(sp)+, a0
	rts
3:	addq.w	#6, d4
	move.b	d3, (a0,d4.w)
	movea.l	(sp)+, a0
	rts

| d3 = bank: a $8001 write with R7 ($A000) or R6 ($C000) selected, for
| translated code that knows the select and has seen the bank change. As
| rt_write_mmc3_8001: dirty set before and after. d3 and a0 are changed.
	.globl	rt_map_r6, rt_map_r7
rt_map_r7:
	st	(rt_pages_dirty).w
	move.b	d3, (mmc3_regs+7).w
	andi.w	#63, d3
	add.w	d3, d3
	add.w	d3, d3
	lea	rt_bank_base, a0
	move.l	(a0,d3.w), (rt_win_A000).w
	st	(rt_pages_dirty).w
	rts
rt_map_r6:
	st	(rt_pages_dirty).w
	move.b	d3, (mmc3_regs+6).w
	andi.w	#63, d3
	add.w	d3, d3
	add.w	d3, d3
	lea	rt_bank_base, a0
	move.l	(a0,d3.w), (rt_win_C000).w
	st	(rt_pages_dirty).w
	rts

| Translated code calls this to read the page table while rt_pages_dirty is
| set, with d3 = 4 * the page: a3 is put at the table for the banks that R6
| and R7 name now (one of eight kept: the game goes round a few pairs of
| banks, and a table already made costs only the search), and a1 = the
| page's address from it. A pair with no table takes the place of the
| oldest, whose windows are filled again where the bank differs. The banks
| come from the registers, not rt_win_xxxx: a switch sets the two one after
| the other, and an interrupt between them must not fill one bank under
| the other's name. (Interrupts wait meanwhile, as they could do the same;
| and a1 is read before they are let in again, as a handler's own switches
| could reuse the table.) All registers but a1 and a3 are kept.
	.globl	rt_fix_pages
rt_fix_pages:
	move.w	sr, -(sp)
	ori.w	#0x0700, sr
	move.l	d4, -(sp)
	clr.w	(rt_pages_dirty).w
	move.w	(mmc3_regs+6).w, d4
	andi.w	#0x3F3F, d4
	lea	(rt_table_keys).w, a1
	.set	n, 0
	.rept	8
	cmp.w	(a1)+, d4
	jbeq	rt_fix_hit+8*n
	.set	n, n+1
	.endr
	movem.l	d3/a0-a1, -(sp)		| none: the next table round is made this pair's
	move.w	(rt_table_next).w, d3
	addq.w	#2, d3
	andi.w	#14, d3
	move.w	d3, (rt_table_next).w
	lea	(rt_table_keys).w, a0
	move.w	(a0,d3.w), -(sp)	| (the pair it had)
	move.w	d4, (a0,d3.w)
	lsl.w	#8, d3
	add.w	d3, d3			| (1024 bytes a table)
	lea	(rt_pagetable).w, a3
	adda.w	d3, a3
	move.w	(sp)+, d3
	eor.w	d4, d3			| a byte not zero: that window's bank differs
	move.w	d3, -(sp)
	tst.b	d3
	jbeq	1f
	moveq	#0, d3			| $A000: R7
	move.b	d4, d3
	lea	0x280(a3), a0
	jbsr	2f
1:	move.w	(sp)+, d3
	andi.w	#0xFF00, d3
	jbeq	3f
	move.w	d4, d3			| $C000: R6
	lsr.w	#8, d3
	lea	0x300(a3), a0
	jbsr	2f
3:	movem.l	(sp)+, d3/a0-a1
	jbra	rt_fix_done
2:	add.w	d3, d3			| bank d3's 32 entries at a0
	add.w	d3, d3
	lea	rt_bank_base, a1
	movea.l	(a1,d3.w), a1
	jbra	rt_fill_pages
	.balign	8
rt_fix_hit:
	.set	n, 0
	.rept	8
	lea	(rt_pagetable+1024*n).w, a3	| (8 bytes each: rt_fix_hit+8*n)
	jbra	rt_fix_done
	.balign	8
	.set	n, n+1
	.endr
rt_fix_done:
	.ifdef	LOCKSTEP			| test builds: the table's windows must be the banks'
	move.l	d3, -(sp)
	moveq	#0, d3
	move.b	d4, d3
	add.w	d3, d3
	add.w	d3, d3
	lea	rt_bank_base, a1
	movea.l	(a1,d3.w), a1
	cmpa.l	0x280(a3), a1
	jbne	6f
	lea	31*256(a1), a1
	cmpa.l	0x2FC(a3), a1
	jbne	6f
	move.w	d4, d3
	lsr.w	#8, d3
	add.w	d3, d3
	add.w	d3, d3
	lea	rt_bank_base, a1
	movea.l	(a1,d3.w), a1
	cmpa.l	0x300(a3), a1
	jbne	6f
	lea	31*256(a1), a1
	cmpa.l	0x37C(a3), a1
	jbeq	7f
6:	move.w	#7, (rt_stack_check).w
	bra	rt_crash
7:	move.l	(sp)+, d3
	.endif
	move.l	(sp)+, d4
	movea.l	(a3,d3.w), a1
	move.w	(sp)+, sr
	rts

| Where each of the 64 PRG banks is.
rt_bank_base:
	.irp	n, 00,01,02,03,04,05,06,07,08,09,10,11,12,13,14,15,16,17,18,19,20,21,22,23,24,25,26,27,28,29,30,31
	.long	prg\n
	.endr
	.irp	n, 32,33,34,35,36,37,38,39,40,41,42,43,44,45,46,47,48,49,50,51,52,53,54,55,56,57,58,59,60,61,62,63
	.long	prg\n
	.endr
rt_write_mmc3_A000:
	bsr	ppu_sync		| (the mapping changes)
	moveq	#1, d4
	and.b	d3, d4
	move.w	d4, (mmc3_mirror).w
	jbsr	ppu_set_mirroring
	rts
rt_write_mmc3_A001:
	rts
| The MMC3's scanline IRQ, on the Genesis line interrupt (line counter =
| the latch: the first comes latch+1 lines into the screen, as on the NES,
| counted from the top of the screen as the AtGames handhelds need; less
| CROP, as the Genesis screen starts CROP lines into the NES's). Once on,
| the line interrupt stays on, and rt_hint ignores it while mmc3_irq_on is
| clear: the VDP keeps a line interrupt that comes while it is off pending,
| and turning it back on delivers that at once, lines early (which then
| ran the handler early every frame, and missed the true line).
rt_write_mmc3_C000:
	move.b	d3, (mmc3_irq_latch+1).w
	st	(ren_latch_new).w		| (render.s: a new count, from now)
	rts
rt_write_mmc3_C001:
	rts
rt_write_mmc3_E000:
	clr.w	(mmc3_irq_on).w		| (the line interrupt stays on: see below)
	rts
rt_write_mmc3_E001:
	move.w	#1, (mmc3_irq_on).w
	.ifdef	PROFILE
	rts
	.endif
	move.w	d4, -(sp)
	move.w	(mmc3_irq_latch).w, d4
	tst.w	(ren_in_hint).w		| a count from the top of the frame (not one the
	jbeq	2f			| IRQ handler sets for the lines after it): the
	tst.w	(ren_latch_new).w		| Genesis screen starts CROP lines into the
	jbne	1f			| NES's (render.s)
2:	subq.w	#CROP, d4
	jbcc	1f
	moveq	#0, d4
1:	move.w	d4, (ren_reg10).w
	ori.w	#0x8A00, d4
	move.w	d4, VDP_CTRL		| line counter
	ori.w	#0x10, (ren_reg0).w		| line interrupts on (render.s keeps register 0)
	move.w	(ren_reg0).w, VDP_CTRL
	move.w	(sp)+, d4
	rts

	.globl	rt_hint
rt_hint:
	.ifdef	PROFILE			| profile builds: where the line found the 68000;
	movem.l	d0/a0, -(sp)		| and the MMC3's counter, by line
	move.w	0xFF2FFE, d0
	lea	0xFF3000, a0
	move.l	14(sp), (a0,d0.w)	| (after the 8 saved bytes, the JSR's 4 and SR's 2)
	addq.w	#4, d0
	andi.w	#0x7FF, d0
	move.w	d0, 0xFF2FFE
	subq.w	#4, (prof_lines).w
	jbgt	8f
	move.w	(mmc3_irq_latch).w, d0	| (the lines over carried into the next count)
	addq.w	#1, d0
	add.w	d0, (prof_lines).w
	movem.l	(sp)+, d0/a0
	jbra	9f
8:	movem.l	(sp)+, d0/a0
	rts
9:
	.endif
	addq.w	#1, (rt_hint_count).w
	tst.w	(mmc3_irq_on).w
	jbeq	1f
	btst	#3, (ppu_mask+1).w		| the MMC3 counts only lines the PPU draws: with the
	jbne	2f			| background and sprites both off (the game loading a
	btst	#4, (ppu_mask+1).w		| level, which takes the port more than a frame) the
	jbeq	1f			| NES has no IRQ to give
2:	tst.b	(rt_irq_disabled).w
	jbne	1f
	jbsr	ren_split_early		| render.s: the split as it was last frame, at once
	movem.l	d0-d7/a0-a1/a3-a4/a6, -(sp)
	.ifdef	LOCKSTEP
	cmpi.l	#rt_text_end, 58(sp)
	jbcs	7f
	move.l	4(sp), d0
	or.l	8(sp), d0
	andi.l	#0xFFFFFF00, d0
	jbeq	7f
	move.w	#6, (rt_stack_check).w
	bra	rt_crash
7:
	.endif
	tst.w	(ren_idle_on).w
	jbeq	8f
	movem.l	(ren_idle_regs).w, a3-a4/a6	| the game's, which render.s had
8:	move.w	(ppu_2006_count).w, d0
	sub.w	d0, (rt_nmi_2006).w		| (the handler's own $2006 writes do not count)
	move.w	(rt_irq_disabled).w, -(sp)	| RTI gives the interrupted code its I flag back
	move.b	#1, (rt_irq_disabled).w	| (the 6502 sets I as it takes the IRQ)
	jbsr	rt_push_slots
	jbsr	rt_clean_regs
	addq.w	#1, (rt_irq_count).w
	.ifdef	PROFILE
	move.w	#0x2300, sr		| (line interrupts still sample)
	.endif
	.ifdef	LOCKSTEP
	move.l	#0x49525131, -(sp)
	move.l	a4, -(sp)
	jsr	NES_IRQ
	move.l	(sp)+, d0
	cmpi.l	#0x49525131, (sp)+
	jbeq	5f
	move.w	#3, (rt_stack_check).w
	bra	rt_crash
5:	cmpa.l	d0, a4
	jbeq	6f
	move.w	#4, (rt_stack_check).w
	bra	rt_crash
6:
	.else
	jsr	NES_IRQ
	.endif
	jbsr	rt_pop_slots
	move.w	(ppu_2006_count).w, d0
	add.w	d0, (rt_nmi_2006).w
	st	(rt_pages_dirty).w		| (as after the NMI)
	move.w	(sp)+, (rt_irq_disabled).w
	jbsr	ren_split_late		| render.s: the split as the handler left it
	movem.l	(sp)+, d0-d7/a0-a1/a3-a4/a6
	rts
1:	jbra	ren_hint_skip		| render.s: (the line counted)

| ---------------------------------------------------------------- the game's
| Loops of the game's own, done natively (tools/recomp.py, NATIVE): each is
| jumped to where the 6502 code's loop starts and jumps to where it goes on,
| leaving A, X, Y, the flags still of use and NES RAM as that code would.

| an = where the pointer at zero page zp points. d3 and a1 are changed (and
| a3, as rt_fix_pages says).
	.macro	zp_pointer zp, an
	moveq	#0, d3
	move.b	(NES_RAM+\zp+1).l, d3
	add.w	d3, d3
	add.w	d3, d3
	movea.l	(a3,d3.w), a1
	tst.w	(rt_pages_dirty).w
	jbeq	1f
	jbsr	rt_fix_pages
1:	moveq	#0, d3
	move.b	(NES_RAM+\zp).l, d3
	lea	(a1,d3.w), \an
	.endm

| 62:$9AF4, in Level_DrawColumn: the 27 blocks of a level column, 16 bytes
| apart from (Temp_0E) + Temp_01, each made two tiles by the tileset's
| tables at (Temp_0A) and, 256 bytes on, (Temp_0C), into $037B on. Temp_00
| is 26 and Temp_01 the column (0-15), so Temp_0F goes up once and the last
| ADC leaves C and V clear.
	.globl	rt_column_tiles, rt_column_attrs, rt_clear_sprites, rt_probe_search
rt_column_tiles:
	zp_pointer 0x0A, a0
	zp_pointer 0x0E, a1
	moveq	#0, d3
	move.b	NES_RAM+0x01, d3
	adda.w	d3, a1
	moveq	#0, d3			| the block
	move.w	#0x0100, d4		| ... and in the second table
	.set	n, 0
	.rept	27
	move.b	16*n(a1), d3
	move.b	d3, d4
	move.b	(a0,d3.w), 0x37B-0x80+2*n(a6)
	move.b	(a0,d4.w), 0x37C-0x80+2*n(a6)
	.set	n, n+1
	.endr
	move.l	d3, d2			| Y = the last block
	moveq	#54, d1			| X
	moveq	#0, d0
	move.b	#0xFF, 0x00-0x80(a6)
	addq.b	#1, 0x0F-0x80(a6)
	move.b	0x01-0x80(a6), d0
	addi.b	#0xB0, d0		| (27 * 16)
	move.b	d0, 0x01-0x80(a6)
	moveq	#0, d5
	moveq	#0, d6
	moveq	#-1, d7			| (DEC Temp_00's)
	jmp	c62_9B14

| 62:$9B41, in Level_QueueColumnTiles: the palettes (bits 7-6) of the
| blocks of the two columns that share attribute bytes, 27 each, into $25
| on, then the 14 attribute bytes, into $03B3 on. Temp_00 is the first
| column, Temp_01 0; $5B says which edge of the screen.
rt_column_attrs:
	moveq	#0, d2
	move.b	0x00-0x80(a6), d2
	jbsr	rt_column_ptr
	moveq	#-0x40, d4
	.set	n, 0
	.rept	27
	move.b	16*n(a1), d0
	and.b	d4, d0
	move.b	d0, 0x25-0x80+n(a6)
	.set	n, n+1
	.endr
	moveq	#0, d1
	move.b	0x5B-0x80(a6), d1
	moveq	#0, d2
	move.b	0x23-0x80(a6,d1.w), d2
	btst	#0, d2
	jbne	1f
	lea	prg62+0x1B28, a0	| (Level_QueueColumnTiles_Data1)
	add.b	(a0,d1.w), d2
1:	move.b	d2, 0x00-0x80(a6)
	jbsr	rt_column_ptr
	moveq	#-0x40, d4
	.set	n, 0
	.rept	27
	move.b	16*n(a1), d0
	and.b	d4, d0
	move.b	d0, 0x40-0x80+n(a6)
	.set	n, n+1
	.endr
	addq.b	#1, 0x0F-0x80(a6)
	move.b	#54, 0x01-0x80(a6)
	.set	n, 0
	.set	x, 0
	.rept	14
	move.b	0x25-0x80+x(a6), d0
	lsr.b	#2, d0
	or.b	0x40-0x80+x(a6), d0
	lsr.b	#2, d0
	or.b	0x26-0x80+x(a6), d0
	lsr.b	#2, d0
	or.b	0x41-0x80+x(a6), d0
	.set	x, x+2
	.if	n == 7
	andi.b	#0x0F, d0		| (the last row of the screen is half of one)
	.set	x, x-1
	.endif
	move.b	d0, 0x3B3-0x80+n(a6)
	.set	n, n+1
	.endr
	moveq	#27, d1
	moveq	#14, d2
	moveq	#0, d5
	st	d6			| (CPY's)
	moveq	#0, d7
	jmp	c62_9BB1

| d2 = a block's column in the level: Temp_0E/0F = where its screen is
| (TileMem_ScreenPtrs), a1 = where its first row is. d0, d3 are changed.
rt_column_ptr:
	moveq	#0, d0
	move.b	d2, d0
	andi.b	#0xF0, d0
	lsr.b	#3, d0
	lea	prg62, a0
	move.b	(a0,d0.w), 0x0E-0x80(a6)
	move.b	1(a0,d0.w), 0x0F-0x80(a6)
	zp_pointer 0x0E, a1
	moveq	#0x0F, d3
	and.b	d2, d3
	adda.w	d3, a1
	rts

| \n writes to $2007 from NES RAM \src on, through the write cache: at once
| if it takes them all, the step being 32; interrupts wait, as the IRQ's
| handler moves the cache. d0 = the last of them. d3, d4, a0 are changed.
	.macro	upload_column src, n
	move.w	sr, -(sp)
	ori.w	#0x0700, sr
	subq.w	#1, (ppu_wleft).w
	jbpl	1f
	jbsr	rt_ppu_refill
1:	cmpi.w	#\n-1, (ppu_wleft).w
	jblt	2f
	cmpa.w	#32, a2
	jbne	2f
	subi.w	#\n-1, (ppu_wleft).w
	.set	n, 0
	.rept	\n
	move.b	\src-0x80+n(a6), 32*n(a5)
	.set	n, n+1
	.endr
	lea	32*\n(a5), a5
	jbra	4f
2:	lea	NES_RAM+\src, a0		| (one at a time)
	moveq	#\n-1, d3
	jbra	31f
3:	subq.w	#1, (ppu_wleft).w
	jbpl	31f
	jbsr	rt_ppu_refill
31:	move.b	(a0)+, (a5)
	adda.l	a2, a5
	dbra	d3, 3b
4:	move.w	(sp)+, sr
	move.b	\src-0x80+\n-1(a6), d0
	.endm

| 26:$B2F7 and $B32C: a column's 30 tiles from $037B, X = 0; then the 24
| for the nametable below, X = 30.
	.globl	rt_upload_column1, rt_upload_column2, rt_upload_attrs
rt_upload_column1:
	upload_column 0x37B, 30
	moveq	#30, d1
	st	d6			| (CPX's)
	moveq	#0, d7
	jmp	c26_B31E
rt_upload_column2:
	upload_column 0x399, 24
	moveq	#54, d1
	st	d6
	moveq	#0, d7
	jmp	c26_B34C

| 26:$B361: a column's 14 attribute bytes from $03B3, 8 bytes apart from
| ($03B1 $03B2) and then, after 8, in the other nametable. For the address
| Level_QueueColumnTiles gives ($23C0-$23C7) they are written at once and
| noted as two runs (render.s) of step 8; else as the 6502 code does.
rt_upload_attrs:
	move.w	sr, -(sp)
	ori.w	#0x0700, sr
	tst.w	(ppu_toggle).w
	jbne	5f
	cmpi.b	#0x23, 0x3B1-0x80(a6)
	jbne	5f
	moveq	#0, d2
	move.b	0x3B2-0x80(a6), d2
	cmpi.b	#0xC0, d2
	jbcs	5f
	cmpi.b	#0xC8, d2
	jbcc	5f
	jbsr	ren_note_scratch	| (the run before)
	movea.w	#8, a2
	movea.l	(ppu_nt_base).w, a5
	lea	0x300(a5), a5
	adda.w	d2, a5
	move.l	a5, (ppu_wbase).w
	.set	n, 0
	.rept	8
	move.b	0x3B3-0x80+n(a6), 8*n(a5)
	.set	n, n+1
	.endr
	lea	64(a5), a5
	jbsr	ren_note_scratch
	movea.l	(ppu_nt_base+8).w, a5
	lea	0x300(a5), a5
	adda.w	d2, a5
	move.l	a5, (ppu_wbase).w
	.set	n, 0
	.rept	6
	move.b	0x3BB-0x80+n(a6), 8*n(a5)
	.set	n, n+1
	.endr
	lea	48(a5), a5
	jbsr	ren_note_scratch
	move.l	a5, (ppu_wbase).w	| the cache empty, v after the last write
	clr.w	(ppu_wleft).w
	move.w	d2, d4
	addi.w	#0x2B28, d4
	move.w	d4, (ppu_tmp).w
	moveq	#1, d3
	btst	#2, (ppu_ctrl+1).w
	jbeq	1f
	moveq	#32, d3
1:	add.w	d3, d4
	move.w	d4, (ppu_addr).w
	addi.w	#14, (ppu_2006_count).w
	move.b	#0x2B, 0x3B1-0x80(a6)
	addi.b	#0x30, d2		| Y
4:	move.w	(sp)+, sr
	moveq	#14, d1
	moveq	#0, d5
	st	d6			| (CPX's)
	moveq	#0, d7
	jmp	c26_B387
5:	moveq	#0, d1
	moveq	#0, d2
	move.b	0x3B2-0x80(a6), d2
6:	move.b	0x3B1-0x80(a6), d3
	jbsr	rt_write_2006
	move.b	d2, d3
	jbsr	rt_write_2006
	lea	NES_RAM+0x3B3, a0
	subq.w	#1, (ppu_wleft).w
	jbpl	7f
	jbsr	rt_ppu_refill
7:	move.b	(a0,d1.w), (a5)
	adda.l	a2, a5
	addq.b	#8, d2
	jbcc	8f
	eori.b	#0x08, 0x3B1-0x80(a6)
	move.b	0x3B2-0x80(a6), d2
8:	addq.b	#1, d1
	cmpi.b	#14, d1
	jbne	6b
	jbra	4b

| 8:$A0CA: A into the Y of all 64 sprites ($0200, every fourth byte).
rt_clear_sprites:
	.set	n, 0
	.rept	64
	move.b	d0, 0x200-0x80+4*n(a6)
	.set	n, n+1
	.endr
	move.l	#0xFC, d2		| Y = $1C - 4 * 8
	moveq	#-1, d7
	jmp	c08_A0E8

| 8:$B559: Y down to the first for which $0601,X - $B52C,Y is below
| $B51C,Y (on at $B56B, with the difference in A), or to none ($B568).
rt_probe_search:
	lea	NES_RAM+0x601, a0
	move.b	(a0,d1.w), d3
	lea	prg08+0x152C, a0
1:	move.b	d3, d0
	sub.b	(a0,d2.w), d0
	svs	d5
	cmp.b	-16(a0,d2.w), d0
	jbcs	2f
	subq.b	#1, d2
	jbpl	1b
	st	d6
	move.b	d2, d7
	jmp	c08_B568
2:	clr.b	d6
	moveq	#-1, d7			| (CMP's N or not: ADC follows)
	jmp	c08_B56B

| ---------------------------------------------------------------- controllers
| ReadPadBits, done natively: Y = pad; Temp_00 = its eight buttons (A in
| bit 7 ... Right in bit 0), Temp_01 = 0 (no expansion port); X = 0 and
| Z set, as the 6502 routine leaves them (A as its last read would).
| The 6502 routine clocks the bits out of $4016 one at a time.
	.globl	rt_ReadPadBits
rt_ReadPadBits:
	moveq	#0, d3
	tst.b	d2
	jbne	1f			| pad 2: none on this port
	move.b	(pad_now+1).w, d3
1:	move.b	d3, NES_RAM+0
	clr.b	NES_RAM+1
	clr.w	(pad_shift).w
	moveq	#0, d1
	moveq	#0x10, d0
	moveq	#0, d7
	moveq	#0, d6
	rts

| The Genesis 3-button pad, read once a frame, as NES buttons:
| B = NES A (jump), A = NES B (run), C = Select, Start = Start.
rt_read_pad:
	move.b	#0x40, PAD1_CTRL
	move.b	#0x40, PAD1_DATA	| TH high: C B Right Left Down Up
	nop
	nop
	move.b	PAD1_DATA, d0
	move.b	#0x00, PAD1_DATA	| TH low: Start A 0 0 Down Up
	nop
	nop
	move.b	PAD1_DATA, d1
	not.b	d0			| pressed = 1
	not.b	d1
	moveq	#0, d2
	btst	#4, d0			| B -> NES A
	jbeq	1f
	bset	#7, d2
1:	btst	#4, d1			| A -> NES B
	jbeq	2f
	bset	#6, d2
2:	btst	#5, d0			| C -> Select
	jbeq	3f
	bset	#5, d2
3:	btst	#5, d1			| Start
	jbeq	4f
	bset	#4, d2
4:	btst	#0, d0			| Up
	jbeq	5f
	bset	#3, d2
5:	btst	#1, d0			| Down
	jbeq	6f
	bset	#2, d2
6:	btst	#2, d0			| Left
	jbeq	7f
	bset	#1, d2
7:	btst	#3, d0			| Right
	jbeq	8f
	bset	#0, d2
8:	move.w	d2, (pad_now).w
	rts

	.globl	rt_write_4016, rt_read_indexed, rt_write_indexed
rt_write_4016:
	btst	#0, d3
	jbeq	1f
	move.w	#1, (pad_strobe).w
	rts
1:	tst.w	(pad_strobe).w
	jbeq	2f
	move.w	(pad_now).w, (pad_shift).w	| strobe falls: latch the buttons
	clr.w	(pad_strobe).w
2:	rts

| d4.w = address ($4016 or $4017): the next button bit in d3.
rt_read_indexed:
	cmpi.w	#0x4016, d4
	jbne	2f
	moveq	#0, d3
	move.w	(pad_shift).w, d4
	btst	#7, d4			| buttons go out A first
	jbeq	1f
	moveq	#1, d3
1:	add.b	d4, d4
	move.w	d4, (pad_shift).w
	rts
2:	moveq	#0, d3			| pad 2: none
	rts

| d3 = value, d4.w = address.
rt_write_indexed:
	cmpi.w	#0x2007, d4
	jbeq	rt_write_2007
	cmpi.w	#0x2006, d4
	jbeq	rt_write_2006
	jbra	apu_write_indexed	| (sound.s: the APU's, and $4016)

| ---------------------------------------------------------------- APU
| The APU's registers ($4000-$4015, $4017) are sound.s's.

| The end of the runtime's code (translated code follows it).
	.text
	.globl	rt_text_end
rt_text_end:
