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
rt_pagetable:	.space 1024		| 256 longs: the 68000 address of each 6502 page
rt_irq_disabled: .space 2
rt_in_nmi:	.space 2
mmc3_select:	.space 2
mmc3_regs:	.space 8		| R0-R7
mmc3_mirror:	.space 2		| $A000: 0 vertical, 1 horizontal
mmc3_irq_latch:	.space 2
mmc3_irq_on:	.space 2
ppu_ctrl:	.space 2
ppu_mask:	.space 2
ppu_status:	.space 2
ppu_addr:	.space 2		| v (less what the write cache below has added)
ppu_wptr:	.space 4		| write cache: where the next $2007 write goes,
ppu_wbase:	.space 4		|   where it went when v was last brought up to date,
ppu_wstep:	.space 2		|   1 or 32,
ppu_wleft:	.space 2		|   and how many writes before the mapping changes
ppu_toggle:	.space 2		| the $2005/$2006 write latch
ppu_tmp:	.space 2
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
rt_game_frames:	.space 2		| NMIs that found it waiting: the game's own frames
	.globl	rt_irq_count, rt_hint_count
rt_irq_count:	.space 2		| IRQs passed on to the game
rt_hint_count:	.space 2		| line interrupts taken

| ---------------------------------------------------------------- start
	.text
	.globl	rt_start
rt_start:
	lea	NES_RAM+0x80, a6
	lea	NES_RAM+0x200, a4	| S = $FF
	lea	rt_pagetable, a3
	moveq	#0, d0
	moveq	#0, d1
	moveq	#0, d2
	moveq	#0, d5
	moveq	#0, d6
	moveq	#0, d7
	move.l	#prg62, rt_win_8000
	move.l	#prg00, rt_win_A000
	move.l	#prg01, rt_win_C000
	move.l	#prg63, rt_win_E000
	bsr	rt_build_pagetable
	move.w	#0x2300, sr		| interrupts on: line (4) and vertical (6)
	jmp	NES_RESET

| The page table: for each 6502 page, the 68000 address it reads.
rt_build_pagetable:
	movem.l	d0-d1/a0-a1, -(sp)
	lea	rt_pagetable, a0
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
	rts

| d3 = window (0-3): its 32 page entries from rt_win_xxxx.
rt_window_pages:
	movem.l	d0-d1/a0-a1, -(sp)
	lea	rt_win_8000, a1
	move.w	d3, d0
	lsl.w	#2, d0
	move.l	(a1,d0.w), d1		| base of the bank
	lea	rt_pagetable+0x200, a0	| page $80
	lsl.w	#5, d0			| window * 32 pages * 4 bytes
	adda.w	d0, a0
	moveq	#31, d0
5:	move.l	d1, (a0)+
	addi.l	#256, d1
	dbra	d0, 5b
	movem.l	(sp)+, d0-d1/a0-a1
	rts

rt_open_bus:
	.space	256

| ---------------------------------------------------------------- interrupts
	.globl	rt_vint
rt_vint:
	movem.l	d0-d7/a0-a6, -(sp)
	.ifdef	LOCKSTEP			| test builds: where VBlank found the 68000, 256 frames' worth
	move.w	0xFF1FFE, d0
	lea	0xFF2000, a0
	move.l	66(sp), (a0,d0.w)		| the interrupted PC (after the 60 saved bytes, the JSR's 4 and SR's 2)
	addq.w	#4, d0
	andi.w	#0x3FF, d0
	move.w	d0, 0xFF1FFE
	cmpi.l	#rt_text_end, 66(sp)
	jbcs	7f				| (the runtime's own code uses them as it likes)
	move.l	4(sp), d0			| translated code's X and Y must be bytes
	or.l	8(sp), d0
	andi.l	#0xFFFFFF00, d0
	jbeq	7f
	move.w	#5, rt_stack_check
	bra	rt_crash
7:
	.endif
	bsr	rt_read_pad
	ori.w	#0x80, ppu_status	| the NES's VBlank flag
	tst.w	rt_in_nmi
	jbne	1f			| still in the last frame's NMI
	btst	#7, ppu_ctrl+1
	jbeq	1f			| NMI off
	move.w	#1, rt_in_nmi
	jbsr	rt_clean_regs
	move.w	rt_irq_disabled, -(sp)	| restored after: RTI gives the interrupted code its I flag back
	tst.b	NES_RAM+0x1C
	jbne	4f
	addq.w	#1, rt_lag_frames
	jbra	2f
4:	addq.w	#1, rt_game_frames
2:
	.ifdef	LOCKSTEP			| test builds: NES RAM as the NMI begins, for tools/lockstep.py
	lea	NES_RAM, a0
	lea	0xFF1000, a1
	move.w	#511, d0
3:	move.l	(a0)+, (a1)+
	dbra	d0, 3b
	.endif
	.ifdef	LOCKSTEP			| test builds: the NMI must leave the 68000 stack as it found it
	move.l	#0x4E4D4931, -(sp)
	move.l	a4, -(sp)
	jsr	NES_NMI
	move.l	(sp)+, d0
	cmpi.l	#0x4E4D4931, (sp)+
	jbeq	5f
	move.w	#1, rt_stack_check
	bra	rt_crash
5:	cmpa.l	d0, a4
	jbeq	6f
	move.w	#2, rt_stack_check		| (or the 6502 stack)
	bra	rt_crash
6:
	.else
	jsr	NES_NMI
	.endif
	move.w	(sp)+, rt_irq_disabled
	clr.w	rt_in_nmi
1:	movem.l	(sp)+, d0-d7/a0-a6
	rts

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
	movem.l	d0-d7/a0-a7, rt_crash_regs	| for a debugger: the registers as it stopped
	move.l	(sp), rt_crash_pc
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

| a0 = the translated code at d4.w in the bank its window holds now.
rt_find_code:
	movem.l	d0-d3/a1, -(sp)
	move.w	d4, d0
	rol.w	#3, d0
	andi.w	#7, d0			| window: 4-7 for $8000-$FFFF
	moveq	#62, d1
	cmpi.w	#4, d0
	jbeq	2f
	moveq	#63, d1
	cmpi.w	#7, d0
	jbeq	2f
	moveq	#0, d1
	move.b	mmc3_regs+7, d1		| $A000: R7
	cmpi.w	#5, d0
	jbeq	1f
	move.b	mmc3_regs+6, d1		| $C000: R6
1:	andi.w	#63, d1
2:	lsl.w	#2, d1
	lea	rt_entry_tables, a1
	movea.l	(a1,d1.w), a1		| the bank's table: count, then (addr.w, code.l)
	move.w	(a1)+, d1		| count
	moveq	#0, d2			| binary search over [d2, d1)
3:	cmp.w	d1, d2
	jbge	6f
	move.w	d2, d3
	add.w	d1, d3
	lsr.w	#1, d3
	move.w	d3, d0
	mulu.w	#6, d0
	cmp.w	(a1,d0.w), d4
	jbeq	5f
	jbcs	4f			| d4 < entry
	move.w	d3, d2
	addq.w	#1, d2
	jbra	3b
4:	move.w	d3, d1
	jbra	3b
5:	movea.l	2(a1,d0.w), a0
	movem.l	(sp)+, d0-d3/a1
	rts
6:	movem.l	(sp)+, d0-d3/a1
	bra	rt_crash

| ---------------------------------------------------------------- flags and stack
	.globl	rt_php, rt_plp, rt_txs, rt_tsx
rt_php:
	moveq	#0x20, d4
	tst.b	d6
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
	move.w	ppu_status, d3
	andi.w	#0x7F, ppu_status
	clr.w	ppu_toggle
	rts
rt_read_2007:
	bsr	ppu_sync
	move.w	ppu_readbuf, d3
	movem.l	d4/a0, -(sp)
	bsr	ppu_vram_ptr		| a0 = byte at v (or 0 if CHR)
	move.b	(a0), d4
	move.w	d4, ppu_readbuf
	bsr	ppu_increment
	movem.l	(sp)+, d4/a0
	rts

| Register writes take the value in d3.
	.globl	rt_write_2000, rt_write_2001, rt_write_2003, rt_write_2005, rt_write_2006, rt_write_2007
rt_write_2000:
	bsr	ppu_sync		| (the step may change)
	move.b	d3, ppu_ctrl+1
	rts
rt_write_2001:
	move.b	d3, ppu_mask+1
	rts
rt_write_2003:
	move.b	d3, oam_addr+1
	rts
rt_write_2005:
	tst.w	ppu_toggle
	jbne	1f
	move.b	d3, ppu_scroll_x+1
	move.w	#1, ppu_toggle
	rts
1:	move.b	d3, ppu_scroll_y+1
	clr.w	ppu_toggle
	rts
rt_write_2006:
	tst.w	ppu_toggle
	jbne	1f
	move.b	d3, ppu_tmp		| high byte
	move.w	#1, ppu_toggle
	rts
1:	bsr	ppu_sync
	move.b	d3, ppu_tmp+1
	move.w	ppu_tmp, ppu_addr
	andi.w	#0x3FFF, ppu_addr
	clr.w	ppu_toggle
	rts
| Runs of nametable writes (the game clears and fills whole screens this
| way) take the fast path: the cache says where the byte goes.
rt_write_2007:
	.ifdef	LOCKSTEP
	addq.w	#1, 0xFF1FF2
	.endif
	subq.w	#1, ppu_wleft
	jbmi	9f
	move.l	a0, -(sp)
	movea.l	ppu_wptr, a0
	move.b	d3, (a0)
	adda.w	ppu_wstep, a0
	move.l	a0, ppu_wptr
	movea.l	(sp)+, a0
	rts
9:	.ifdef	LOCKSTEP
	addq.w	#1, 0xFF1FF0
	.endif
	bsr	ppu_sync		| v up to date, the cache empty
	movem.l	d4-d5/a0, -(sp)
	move.w	ppu_addr, d4
	cmpi.w	#0x2000, d4
	jbcs	8f
	cmpi.w	#0x3F00, d4
	jbcc	8f
	bsr	ppu_vram_ptr		| a nametable: fill the cache
	move.l	a0, ppu_wptr
	move.l	a0, ppu_wbase
	move.w	d4, d5			| the end of this 1 KB (or $3F00)
	ori.w	#0x03FF, d5
	addq.w	#1, d5
	cmpi.w	#0x3F00, d5
	jbls	1f
	move.w	#0x3F00, d5
1:	sub.w	d4, d5			| bytes left in it
	moveq	#1, d4
	btst	#2, ppu_ctrl+1
	jbeq	2f
	moveq	#32, d4
	addi.w	#31, d5
	lsr.w	#5, d5
2:	move.w	d4, ppu_wstep
	move.w	d5, ppu_wleft
	movem.l	(sp)+, d4-d5/a0
	bra	rt_write_2007
8:	bsr	ppu_vram_ptr		| CHR or the palette: one at a time
	move.b	d3, (a0)
	bsr	ppu_increment
	movem.l	(sp)+, d4-d5/a0
	rts

| v brought up to date with the writes the cache took; the cache emptied.
ppu_sync:
	move.l	d4, -(sp)
	move.l	ppu_wptr, d4
	sub.l	ppu_wbase, d4
	add.w	d4, ppu_addr
	andi.w	#0x3FFF, ppu_addr
	move.l	ppu_wptr, ppu_wbase
	clr.w	ppu_wleft
	move.l	(sp)+, d4
	rts

ppu_increment:
	move.w	d4, -(sp)
	moveq	#1, d4
	btst	#2, ppu_ctrl+1
	jbeq	1f
	moveq	#32, d4
1:	add.w	d4, ppu_addr
	andi.w	#0x3FFF, ppu_addr
	move.w	(sp)+, d4
	rts

| a0 = where the PPU address v lives here: nametables (mirrored), the
| palette, or a scratch byte for CHR (CHR-ROM is not written).
ppu_vram_ptr:
	movem.l	d4-d5, -(sp)
	move.w	ppu_addr, d4
	cmpi.w	#0x2000, d4
	jbcs	3f
	cmpi.w	#0x3F00, d4
	jbcc	4f
	andi.w	#0x0FFF, d4		| $2000-$2FFF (and $3000-$3EFF)
	tst.w	mmc3_mirror
	jbne	1f
	andi.w	#0x07FF, d4		| vertical: $2000=$2800, $2400=$2C00
	jbra	2f
1:	move.w	d4, d5			| horizontal: $2000=$2400, $2800=$2C00
	andi.w	#0x03FF, d4
	andi.w	#0x0800, d5
	lsr.w	#1, d5
	or.w	d5, d4
2:	lea	nes_vram, a0
	adda.w	d4, a0
	movem.l	(sp)+, d4-d5
	rts
3:	lea	rt_open_bus, a0		| CHR
	movem.l	(sp)+, d4-d5
	rts
4:	andi.w	#0x1F, d4		| palette: $3F10/14/18/1C are $3F00/04/08/0C
	move.w	d4, d5
	andi.w	#0x13, d5
	cmpi.w	#0x10, d5
	jbne	5f
	andi.w	#0x0F, d4
5:	lea	nes_pal, a0
	adda.w	d4, a0
	movem.l	(sp)+, d4-d5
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
	lea	nes_oam, a1
	moveq	#63, d4
1:	move.l	(a0)+, (a1)+
	dbra	d4, 1b
	movem.l	(sp)+, d4/a0-a1
	rts

| ---------------------------------------------------------------- MMC3
	.globl	rt_write_mmc3_8000, rt_write_mmc3_8001, rt_write_mmc3_A000, rt_write_mmc3_A001
	.globl	rt_write_mmc3_C000, rt_write_mmc3_C001, rt_write_mmc3_E000, rt_write_mmc3_E001
rt_write_mmc3_8000:
	move.b	d3, mmc3_select+1
	rts
rt_write_mmc3_8001:
	movem.l	d4/a0, -(sp)
	moveq	#7, d4
	and.w	mmc3_select, d4
	lea	mmc3_regs, a0
	move.b	d3, (a0,d4.w)
	cmpi.w	#6, d4
	jbcs	2f			| CHR banks: kept for drawing
	moveq	#0, d3			| PRG: R6 at $C000, R7 at $A000 (mode 1)
	move.b	(a0,d4.w), d3
	andi.w	#63, d3
	mulu.w	#0x2000, d3
	addi.l	#prg00, d3
	lea	rt_win_C000, a0
	cmpi.w	#6, d4
	jbeq	1f
	lea	rt_win_A000, a0
1:	move.l	d3, (a0)
	move.w	#2, d3			| window 2 ($C000) or 1 ($A000)
	cmpi.w	#6, d4
	jbeq	3f
	moveq	#1, d3
3:	bsr	rt_window_pages
2:	movem.l	(sp)+, d4/a0
	rts
rt_write_mmc3_A000:
	bsr	ppu_sync		| (the mapping changes)
	moveq	#1, d4
	and.b	d3, d4
	move.w	d4, mmc3_mirror
	rts
rt_write_mmc3_A001:
	rts
| The MMC3's scanline IRQ, on the Genesis line interrupt (line counter =
| the latch: the first comes latch+1 lines into the screen, as on the NES,
| counted from the top of the screen as the AtGames handhelds need).
rt_write_mmc3_C000:
	move.b	d3, mmc3_irq_latch+1
	rts
rt_write_mmc3_C001:
	rts
rt_write_mmc3_E000:
	clr.w	mmc3_irq_on
	move.w	#0x8004, VDP_CTRL	| line interrupts off
	rts
rt_write_mmc3_E001:
	move.w	#1, mmc3_irq_on
	move.w	d4, -(sp)
	move.w	mmc3_irq_latch, d4
	ori.w	#0x8A00, d4
	move.w	d4, VDP_CTRL		| line counter
	move.w	#0x8014, VDP_CTRL	| line interrupts on
	move.w	(sp)+, d4
	rts

	.globl	rt_hint
rt_hint:
	addq.w	#1, rt_hint_count
	tst.w	mmc3_irq_on
	jbeq	1f
	tst.b	rt_irq_disabled
	jbne	1f
	movem.l	d0-d7/a0-a6, -(sp)
	.ifdef	LOCKSTEP
	cmpi.l	#rt_text_end, 66(sp)
	jbcs	7f
	move.l	4(sp), d0
	or.l	8(sp), d0
	andi.l	#0xFFFFFF00, d0
	jbeq	7f
	move.w	#6, rt_stack_check
	bra	rt_crash
7:
	.endif
	move.w	rt_irq_disabled, -(sp)	| RTI gives the interrupted code its I flag back
	move.b	#1, rt_irq_disabled	| (the 6502 sets I as it takes the IRQ)
	jbsr	rt_clean_regs
	addq.w	#1, rt_irq_count
	.ifdef	LOCKSTEP
	move.l	#0x49525131, -(sp)
	move.l	a4, -(sp)
	jsr	NES_IRQ
	move.l	(sp)+, d0
	cmpi.l	#0x49525131, (sp)+
	jbeq	5f
	move.w	#3, rt_stack_check
	bra	rt_crash
5:	cmpa.l	d0, a4
	jbeq	6f
	move.w	#4, rt_stack_check
	bra	rt_crash
6:
	.else
	jsr	NES_IRQ
	.endif
	move.w	(sp)+, rt_irq_disabled
	movem.l	(sp)+, d0-d7/a0-a6
1:	rts

| ---------------------------------------------------------------- controllers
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
8:	move.w	d2, pad_now
	rts

	.globl	rt_write_4016, rt_read_indexed, rt_write_indexed
rt_write_4016:
	btst	#0, d3
	jbeq	1f
	move.w	#1, pad_strobe
	rts
1:	tst.w	pad_strobe
	jbeq	2f
	move.w	pad_now, pad_shift	| strobe falls: latch the buttons
	clr.w	pad_strobe
2:	rts

| d4.w = address ($4016 or $4017): the next button bit in d3.
rt_read_indexed:
	cmpi.w	#0x4016, d4
	jbne	2f
	moveq	#0, d3
	move.w	pad_shift, d4
	btst	#7, d4			| buttons go out A first
	jbeq	1f
	moveq	#1, d3
1:	add.b	d4, d4
	move.w	d4, pad_shift
	rts
2:	moveq	#0, d3			| pad 2: none
	rts

| d3 = value, d4.w = address.
rt_write_indexed:
	cmpi.w	#0x2007, d4
	jbeq	rt_write_2007
	cmpi.w	#0x2006, d4
	jbeq	rt_write_2006
	rts

| ---------------------------------------------------------------- APU (silent for now)
	.globl	rt_write_4000, rt_write_4001, rt_write_4002, rt_write_4003
	.globl	rt_write_4004, rt_write_4005, rt_write_4006, rt_write_4007
	.globl	rt_write_4008, rt_write_400A, rt_write_400B, rt_write_400C
	.globl	rt_write_400E, rt_write_400F, rt_write_4010, rt_write_4012
	.globl	rt_write_4013, rt_write_4015, rt_write_4017
rt_write_4000:
rt_write_4001:
rt_write_4002:
rt_write_4003:
rt_write_4004:
rt_write_4005:
rt_write_4006:
rt_write_4007:
rt_write_4008:
rt_write_400A:
rt_write_400B:
rt_write_400C:
rt_write_400E:
rt_write_400F:
rt_write_4010:
rt_write_4012:
rt_write_4013:
rt_write_4015:
rt_write_4017:
	rts

| The end of the runtime's code (translated code follows it).
	.text
	.globl	rt_text_end
rt_text_end:
