| boot.s - Genesis start-up for the Super Mario Bros. 3 Mix port.
| Vector table, header, TMSS, VDP set-up, and the frame loop.
| GNU as, Motorola syntax with optional register prefixes (see mdbuild.py).

	.section .text.vectors,"ax"
	.long	0x00FF8000		| initial stack pointer (just below NES RAM at $FF8000)
	.long	Start			| reset
	.rept	23
	.long	Exception		| vectors 2-24: bus error .. spurious interrupt
	.endr
	.long	Exception		| level 1
	.long	Exception		| level 2 (external)
	.long	Exception		| level 3
	.long	HInt			| level 4: horizontal interrupt
	.long	Exception		| level 5
	.long	VInt			| level 6: vertical interrupt
	.long	Exception		| level 7
	.rept	32
	.long	Exception		| traps, reserved
	.endr

	.section .text.header,"ax"
	.ascii	"SEGA MEGA DRIVE "		| system
	.ascii	"(C)BYOR 2026.DEC"		| copyright
	.ascii	"SUPER MARIO BROS. 3 MIX (BYOR BUILD)            "	| domestic name (48)
	.ascii	"SUPER MARIO BROS. 3 MIX (BYOR BUILD)            "	| overseas name (48)
	.ascii	"GM 00000000-00"		| serial
	.word	0				| checksum (mdbuild.py fills it)
	.ascii	"J               "		| I/O support
	.long	0x00000000, RomEnd - 1		| ROM range
	.long	0x00FF0000, 0x00FFFFFF		| RAM range
	.ascii	"            "		| no external RAM
	.ascii	"            "		| modem
	.ascii	"                                        "	| notes (40)
	.ascii	"JUE             "		| regions

	.text
	.equ	VDP_DATA, 0xC00000
	.equ	VDP_CTRL, 0xC00004
	.equ	VDP_HV,   0xC00008
	.equ	VERSION,  0xA10001
	.equ	TMSS,     0xA14000
	.equ	Z80_BUSREQ, 0xA11100
	.equ	Z80_RESET,  0xA11200

	.globl	Start
Start:
	move.w	#0x2700, sr		| interrupts off
	move.b	VERSION, d0		| TMSS: write "SEGA" on revisions that need it
	andi.b	#0x0F, d0
	beq.s	1f
	move.l	#0x53454741, TMSS
1:
	move.w	#0x100, Z80_BUSREQ	| hold the Z80 until the sound driver is loaded
	move.w	#0x100, Z80_RESET
	lea	0xFF0000, a0		| clear work RAM
	move.w	#0x3FFF, d0
2:	clr.l	(a0)+
	dbra	d0, 2b
	lea	VdpRegs(pc), a0		| VDP registers
	move.w	#(VdpRegsEnd - VdpRegs) / 2 - 1, d0
3:	move.w	(a0)+, VDP_CTRL
	dbra	d0, 3b
	bsr	Vdp_ClearVram
	move.l	#0xC0000000, VDP_CTRL	| CRAM 0: background colour
	move.w	#0x0E20, VDP_DATA	| (blue-ish, to show it runs)
	move.w	#0x8174, VDP_CTRL	| display on, VInt on, DMA on, V28
	jmp	rt_start		| runtime.s: runs the game (and turns interrupts on)

| Waits for the next vertical interrupt (counted in VIntCount). Frames are
| timed by the interrupt only, never by polling the VBlank flag or the V
| counter: on AtGames handhelds the frame is 246 lines, the V counter reads
| screen values during VBlank, and the VBlank flag stays on into the screen
| (see NOTES.md, "Later: the Genesis port").
WaitVBlank:
	move.w	VIntCount, d0
1:	cmp.w	VIntCount, d0
	beq.s	1b
	rts

VInt:
	addq.w	#1, VIntCount
	jsr	rt_vint			| runtime.s: the NES's VBlank and NMI
	rte

HInt:
	jsr	rt_hint			| runtime.s: the MMC3's scanline IRQ
	rte

Exception:
	move.w	#0x2700, sr
	move.l	#0xC0000000, VDP_CTRL
	move.w	#0x000E, VDP_DATA	| red: something went wrong
4:	bra.s	4b

Vdp_ClearVram:
	move.l	#0x40000000, VDP_CTRL	| VRAM write at 0
	move.w	#0x7FFF, d0
5:	move.w	#0, VDP_DATA
	dbra	d0, 5b
	rts

VdpRegs:
	.word	0x8004			| 0: no HInt yet, normal colour
	.word	0x8134			| 1: display off, VInt on, DMA on, V28
	.word	0x8230			| 2: plane A at 0xC000
	.word	0x8334			| 3: window at 0xD000
	.word	0x8407			| 4: plane B at 0xE000
	.word	0x857C			| 5: sprites at 0xF800
	.word	0x8600
	.word	0x8700			| 7: background colour: palette 0, colour 0
	.word	0x8800
	.word	0x8900
	.word	0x8AFF			| 10: HInt line counter
	.word	0x8B00			| 11: full-screen scroll
	.word	0x8C00			| 12: H32 (256 pixels wide), like the NES
	.word	0x8D3F			| 13: H scroll table at 0xFC00
	.word	0x8E00
	.word	0x8F02			| 15: auto-increment 2
	.word	0x9001			| 16: planes 64 x 32 tiles
	.word	0x9100
	.word	0x9200
VdpRegsEnd:

	.bss
	.globl	VIntCount, FrameCount
VIntCount:	.space 2
FrameCount:	.space 2
