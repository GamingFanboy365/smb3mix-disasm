; Bank 24 ($18), mapped at $A000-$BFFF
; ROM file offset $30010

.segment "PRG24"

Objects_UpdateAll_Sub4:
	LDA $05DD
	LSR A
	BNE loc_24_A03A
	LDX #$00
	JSR Object_ClearVars
	LDA #$81
	STA $05D3
	LDA #$20
	STA $0508
	LDA #$28
	STA $070B
	LDA #$86
	STA $070C
	LDA #$00
	STA $070D
	LDA #$A8
	STA $91
	LDA #$60
	LDY World_Current
	CPY #$01
	BNE loc_24_A033
	LDA #$20
loc_24_A033:
	STA $0774
	INC $05DD
	RTS
loc_24_A03A:
	LDA #$02
	STA $0544
	LDA a:$00CE
	BNE loc_24_A04A
	JSR Objects_UpdateAll_Sub6
	JSR Objects_UpdateAll_Sub5
loc_24_A04A:
	JMP loc_24_A38E
Objects_UpdateAll_Sub5:
	LDA #$5E
	STA CHRBank_Regs+1
	LDA $7F
	JSR JumpTable_Dispatch
Objects_UpdateAll_Table:
	.word Objects_UpdateAll_Table_00
	.word Objects_UpdateAll_Table_01
	.word Objects_UpdateAll_Table_02
Objects_UpdateAll_Data3:
	.byte $94
	.res 20, $90
	.byte $96, $92
	.res 20, $FE
	.byte $93, $95
	.res 20, $91
	.byte $97
Objects_UpdateAll_Data4:
	.byte $00, $16, $16, $16, $16, $16, $16, $2C
Objects_UpdateAll_Table_00:
	LDA $0508
	BNE loc_24_A119
	LDA $0774
	CMP #$5A
	BCC loc_24_A119
	LDX PPU_BufferLen
	LDA $070B
	STA PPU_Buffer,X
	LDA $070C
	STA PPU_Buffer+1,X
	CLC
	ADC #$20
	STA $070C
	BCC loc_24_A0CD
	INC $070B
loc_24_A0CD:
	LDA #$16
	STA PPU_Buffer+2,X
	STA Temp_00
	LDY $070D
	LDA Objects_UpdateAll_Data4,Y
	TAY
loc_24_A0DB:
	LDA Objects_UpdateAll_Data3,Y
	STA PPU_Buffer+3,X
	INY
	INX
	DEC Temp_00
	BNE loc_24_A0DB
	LDA #$00
	STA PPU_Buffer+3,X
	INX
	INX
	INX
	STX PPU_BufferLen
	INC $070D
	LDA $070D
	CMP #$08
	BCC loc_24_A119
	LDA #$00
	LDY $05B6
	BNE loc_24_A105
	LDA #$78
loc_24_A105:
	STA $070D
	LDA #$28
	STA $070B
	LDA #$A7
	STA $070C
	LDA #$10
	STA $0508
	INC $7F
loc_24_A119:
	RTS
Objects_UpdateAll_Data5:
	.byte $BE, $D7, $9A, $D8, $CD, $AB, $CC, $FE, $CD, $D4, $CB, $CB, $D8, $D1, $DB, $D4
	.byte $EA, $FE, $FE, $FE, $C3, $D7, $D4, $FE, $BA, $D8, $DD, $D6, $FE, $D7, $D0, $CC
	.byte $FE, $D1, $D4, $D4, $DD, $FE, $FE, $FE, $CD, $CB, $D0, $DD, $CC, $D5, $DE, $CB
	.byte $DC, $D4, $D3, $EA, $FE, $FE, $FE, $FE, $FE, $FE, $FE, $FE, $BF, $DB, $D4, $D0
	.byte $CC, $D4, $FE, $D5, $D8, $DD, $D3, $FE, $CD, $D7, $D4, $FE, $FE, $FE, $FE, $FE
	.byte $BC, $D0, $D6, $D8, $D2, $FE, $C6, $D0, $DD, $D3, $FE, $CC, $DE, $FE, $81, $D4
	.byte $FE, $D2, $D0, $DD, $D2, $D7, $D0, $DD, $D6, $D4, $FE, $D7, $D8, $DC, $FE, $D1
	.byte $D0, $D2, $DA, $E9, $FE, $FE, $FE, $FE, $B7, $CE, $CB, $CB, $8C, $EA, $FE, $B7
	.byte $CE, $CB, $CB, $8C, $EA, $FE, $FE, $FE, $FE, $FE, $FE, $FE, $B6, $D4, $CD, $FE
	.byte $CD, $D7, $D4, $FE, $BC, $D0, $D6, $D8, $D2, $FE, $C6, $D0, $DD, $D3, $FE, $FE
	.byte $D1, $D0, $D2, $DA, $FE, $D5, $CB, $DE, $DC, $FE, $BB, $D8, $CD, $CD, $DB, $D4
	.byte $FE, $FE, $FE, $FE, $BA, $DE, $DE, $DF, $D0, $E9
	.res 54, $FE
Objects_UpdateAll_Table_01:
	LDA $0508
	BNE loc_24_A260
	LDY $070D
	LDA Objects_UpdateAll_Data5,Y
	LDY PPU_BufferLen
	STA PPU_Buffer+3,Y
	LDA $070B
	STA PPU_Buffer,Y
	LDA #$01
	STA PPU_Buffer+2,Y
	LSR A
	STA PPU_Buffer+4,Y
	TYA
	CLC
	ADC #$04
	STA PPU_BufferLen
	LDA $070C
	STA PPU_Buffer+1,Y
	INC $070D
	INC $070C
	AND #$1F
	CMP #$1A
	BNE loc_24_A25B
	LDA $070C
	ADC #$0B
	STA $070C
	BCC loc_24_A250
	INC $070B
loc_24_A250:
	CMP #$67
	BNE loc_24_A25B
	INC $7F
	LDA #$00
	STA $070D
loc_24_A25B:
	LDA #$04
	STA $0508
loc_24_A260:
	RTS
Objects_UpdateAll_Table_02:
	LDA Pad_PressedNow
	BPL loc_24_A273
	LDA $05B6
	BEQ loc_24_A26B
	RTS
loc_24_A26B:
	LDA #$00
	STA $0713
	INC a:Level_ExitRequest
loc_24_A273:
	RTS
Objects_UpdateAll_Data6:
	.byte $27, $27, $27, $26, $26, $26, $27
Objects_UpdateAll_Data7:
	.byte $02, $02, $03, $02, $02, $02, $02
Objects_UpdateAll_Data8:
	.byte $06, $02, $05, $06, $06, $02, $04
Objects_UpdateAll_Data9:
	.byte $00, $00, $22, $22, $2B, $25, $1B, $1B, $14, $14, $11, $11, $0C, $07
Objects_UpdateAll_Data10:
	.byte $09, $10, $10, $10, $20, $20, $20, $02, $10, $10, $20, $20, $03, $10, $10, $20
	.byte $20, $00, $16, $16, $EA, $F0, $F0, $F0, $00, $00, $00, $0B, $10, $10, $10, $20
	.byte $20, $20, $00, $00, $00, $0D, $10, $10, $20, $20, $20, $0E, $10, $10, $20, $20
	.byte $20
Objects_UpdateAll_Data11:
	.byte $D7, $CC, $D4, $DC, $CC, $D4, $DC, $CC, $C8, $D0, $C8, $D0, $CC, $C8, $D0, $C8
	.byte $D0, $C8, $C8, $D0, $D4, $D0, $D8, $E0, $D0, $D8, $E0, $D2, $D0, $D8, $E0, $D0
	.byte $D8, $E0, $CC, $C8, $D0, $D3, $D0, $D8, $D0, $D8, $E0, $D1, $D0, $D8, $D0, $D8
	.byte $E0
Objects_UpdateAll_Data12:
	.byte $06, $00, $30, $32, $39, $34, $2A, $24, $18, $1E, $14, $16, $10, $0C
Objects_UpdateAll_Data13:
	.byte $E1, $E3, $E5, $E7, $E9, $EB, $E1, $ED, $E5, $E7, $EF, $EB, $F1, $F3, $F5, $F7
	.byte $F9, $D5, $FD, $FF, $C1, $C3, $C5, $C7, $DB, $DD, $DF, $E1, $E3, $E5, $DB, $E7
	.byte $E9, $E1, $EB, $ED, $D5, $CB, $CD, $D7, $D9, $D3, $C9, $CB, $CD, $CF, $D1, $D3
	.byte $D9, $DB, $DD, $DF, $CB, $CD, $CF, $D1, $D3, $C1, $C3, $C5, $C7, $C9
Objects_UpdateAll_Data14:
	.byte $06, $04, $0A, $09, $09, $02, $04, $06
Objects_UpdateAll_Data15:
	.byte $FB, $FD, $FD, $FB, $FD, $FD, $FB, $FB
Objects_UpdateAll_Data16:
	.byte $03, $03, $83, $83, $C3, $43, $03, $03
Objects_UpdateAll_Data17:
	.byte $30, $40, $50, $60
Objects_UpdateAll_Data18:
	.byte $80, $00, $01, $B8, $80, $00, $01, $B0, $80, $00, $01, $A8, $70, $00, $01, $B8
	.byte $70, $00, $01, $B0, $70, $00, $01, $A8
Objects_UpdateAll_Data19:
	.byte $A1, $A3, $A5, $A7, $A9, $AB, $B9, $BB, $71, $BD, $BF, $71, $AD, $AF, $B1, $B3
	.byte $B5, $B7
Objects_UpdateAll_Data20:
	.byte $00, $06, $0C
loc_24_A38E:
	LDA #$2A
	STA CHRBank_Regs+4
	LDY #$17
loc_24_A395:
	LDA Objects_UpdateAll_Data18,Y
	STA Sprite_RAM+64,Y
	DEY
	BPL loc_24_A395
	LDY $064F
	LDX Objects_UpdateAll_Data20,Y
	LDY #$14
loc_24_A3A6:
	LDA Objects_UpdateAll_Data19,X
	STA Sprite_RAM+65,Y
	INX
	DEY
	DEY
	DEY
	DEY
	BPL loc_24_A3A6
	LDY World_Current
	LDA Objects_UpdateAll_Data6,Y
	STA CHRBank_Regs+5
	LDA $0774
	STA Temp_00
	LDA Objects_UpdateAll_Data7,Y
	STA Temp_01
	LDA Objects_UpdateAll_Data8,Y
	STA Temp_03
	STA Temp_04
	TYA
	ASL A
	ORA $0406
	PHA
	TAY
	LDX Objects_UpdateAll_Data9,Y
	LDY #$60
loc_24_A3D9:
	LDA Temp_00
	CLC
	ADC Objects_UpdateAll_Data10,X
	STA Sprite_RAM,Y
	LDA Temp_01
	STA Sprite_RAM+2,Y
	LDA Objects_UpdateAll_Data11,X
	STA Sprite_RAM+3,Y
	INX
	INY
	INY
	INY
	INY
	DEC Temp_03
	BPL loc_24_A3D9
	PLA
	TAY
	LDX Objects_UpdateAll_Data12,Y
	LDY #$64
loc_24_A3FD:
	LDA Objects_UpdateAll_Data13,X
	STA Sprite_RAM+1,Y
	INX
	INY
	INY
	INY
	INY
	DEC Temp_04
	BNE loc_24_A3FD
	LDY World_Current
	CPY #$05
	BEQ loc_24_A47B
	LDA #$FB
	STA Sprite_RAM+97
	LDA #$02
	STA Sprite_RAM+98
	CPY #$06
	BNE loc_24_A42A
	LDA #$03
	STA Sprite_RAM+110
	STA Sprite_RAM+114
	RTS
loc_24_A42A:
	CPY #$01
	BNE loc_24_A492
	LDA #$80
	STA Sprite_RAM+96
	LDA $7F
	STA Temp_03
	LDA #$10
	STA Temp_02
	LDY #$80
loc_24_A43D:
	LDA Temp_03
	BEQ loc_24_A457
	LDX #$03
	CMP #$00
	BNE loc_24_A44C
	LDA $070D
	LSR A
	TAX
loc_24_A44C:
	LDA Temp_02
	CMP #$20
	BCC loc_24_A457
	CMP Objects_UpdateAll_Data17,X
	BCC loc_24_A46F
loc_24_A457:
	LDA Temp_02
	STA Sprite_RAM,Y
	LDA #$D7
	STA Sprite_RAM+1,Y
	LDA Temp_01
	STA Sprite_RAM+2,Y
	LDA #$D0
	STA Sprite_RAM+3,Y
	INY
	INY
	INY
	INY
loc_24_A46F:
	LDA Temp_02
	CLC
	ADC #$10
	STA Temp_02
	CMP Temp_00
	BCC loc_24_A43D
	RTS
loc_24_A47B:
	LDY $D9
	LDA Temp_00
	CLC
	ADC Objects_UpdateAll_Data14,Y
	STA Sprite_RAM+96
	LDA Objects_UpdateAll_Data15,Y
	STA Sprite_RAM+97
	LDA Objects_UpdateAll_Data16,Y
	STA Sprite_RAM+98
loc_24_A492:
	RTS
Objects_UpdateAll_Sub6:
	LDA Frame_Counter
	AND #$07
	BNE loc_24_A4A3
	DEC $064F
	BPL loc_24_A4A3
	LDA #$02
	STA $064F
loc_24_A4A3:
	LDA World_Current
	JSR JumpTable_Dispatch
Objects_UpdateAll_Sub6_Table1:
	.word Title_BlinkFlag
	.word loc_24_A4E0
	.word Title_BlinkFlag
	.word Title_BlinkFlag
	.word loc_24_A522
	.word loc_24_A4C7
	.word Title_BlinkFlag
Objects_UpdateAll_Data21:
	.byte $01, $01, $01, $00, $00, $00, $00, $01
Objects_UpdateAll_Data22:
	.byte $00, $01, $02, $03, $04, $05, $00, $01
loc_24_A4C7:
	LDA Frame_Counter
	LSR A
	LSR A
	LSR A
	AND #$07
	TAY
	LDA Objects_UpdateAll_Data21,Y
	STA $0406
	LDA Objects_UpdateAll_Data22,Y
	STA $D9
	RTS
Objects_UpdateAll_Data23:
	.byte $01
Objects_UpdateAll_Data24:
	.byte $FF, $01
Objects_UpdateAll_Data25:
	.byte $70, $68
loc_24_A4E0:
	JSR Title_BlinkFlag
	LDA $0774
	CMP #$68
	BCS loc_24_A4EE
	INC $0774
	RTS
loc_24_A4EE:
	LDA Frame_Counter
	AND #$03
	BNE loc_24_A50A
	LDY $9A
	LDA $0774
	CLC
	ADC Objects_UpdateAll_Data23,Y
	STA $0774
	CMP Objects_UpdateAll_Data25,Y
	BNE loc_24_A50A
	TYA
	EOR #$01
	STA $9A
loc_24_A50A:
	RTS
Title_BlinkFlag_Data1:
	.byte $24, $08, $28, $28, $10, $00, $10
Title_BlinkFlag:
	LDY World_Current
	LDA Frame_Counter
	AND Title_BlinkFlag_Data1,Y
	BEQ loc_24_A51E
	LDA #$01
loc_24_A51E:
	STA $0406
	RTS
loc_24_A522:
	JSR Title_BlinkFlag
	TAY
	LDA Frame_Counter
	AND #$03
	BNE loc_24_A536
	LDA $0774
	CLC
	ADC Objects_UpdateAll_Data24,Y
	STA $0774
loc_24_A536:
	RTS
Title_SetPPUString:
	LDA $5E
	ASL A
	TAY
	LDA PPUStrings,Y
	STA $69
	LDA PPUStrings+1,Y
	STA $6A
	LDA #$01
	STA $1C
	LDA #$00
	STA Frame_SyncFlag
loc_24_A54D:
	LDA Frame_SyncFlag
	BPL loc_24_A54D
	LDA #$00
	STA $1C
	CLI
	RTS
IRQ_TitleScreen:
	STA MMC3_IRQ_ENABLE
	LDX #$04
loc_24_A55C:
	NOP
	DEX
	BNE loc_24_A55C
	LDA PPUSTATUS
	LDY #$0B
	LDA #$00
	STY PPUADDR
	STA PPUADDR
	LDA PPUDATA
	LDA PPUCTRL_Shadow
	ORA $13
	STA PPUCTRL
	LDA PPUSTATUS
	LDA $A3
	STA PPUSCROLL
	LDA #$EF
	STA PPUSCROLL
	STA MMC3_IRQ_DISABLE
	JMP loc_63_F8A9
TitleScreen_Sub3:
	LDY #$00
	LDA ($69),Y
	BNE loc_24_A591
	RTS
loc_24_A591:
	LDX PPUSTATUS
	STA PPUADDR
	INY
	LDA ($69),Y
	STA PPUADDR
	INY
	LDA ($69),Y
	ASL A
	PHA
	LDA PPUCTRL_Shadow
	ORA #$04
	BCS loc_24_A5AA
	AND #$FB
loc_24_A5AA:
	STA PPUCTRL
	STA PPUCTRL_Shadow
	PLA
	ASL A
	BCC loc_24_A5B6
	ORA #$02
	INY
loc_24_A5B6:
	LSR A
	LSR A
	TAX
loc_24_A5B9:
	BCS loc_24_A5BC
	INY
loc_24_A5BC:
	LDA ($69),Y
	STA PPUDATA
	DEX
	BNE loc_24_A5B9
	INY
	TYA
	CLC
	ADC $69
	STA $69
	LDA $6A
	ADC #$00
	STA $6A
	JMP TitleScreen_Sub3
TitleScreen:
	JSR Sprites_HideAll
	JSR PPU_ClearNametables
	LDA #$00
	STA PPUCTRL
	STA PPUMASK
	LDX #$F5
loc_24_A5E4:
	LDA #$00
	STA Temp_00,X
	DEX
	BNE loc_24_A5E4
	LDX #$15
loc_24_A5ED:
	LDA #$00
	STA $0510,X
	DEX
	BPL loc_24_A5ED
	LDA #$04
	STA $0734
	STA $0735
	LDA #$88
	STA Random_Bytes
	LDA #$28
	STA PPUCTRL
	STA PPUCTRL_Shadow
	LDA #$01
	ASL A
	TAY
	LDA PPUStrings,Y
	STA $69
	LDA PPUStrings+1,Y
	STA $6A
	JSR TitleScreen_Sub3
	LDA #$00
	STA PPUADDR
	STA PPUADDR
	LDA #$10
	STA PPUADDR
	STA PPUADDR
	LDA #$00
	STA PPUADDR
	STA PPUADDR
	LDA #$10
	STA PPUADDR
	STA PPUADDR
loc_24_A63A:
	LDA PPUSTATUS
	AND #$80
	BNE loc_24_A63A
	LDA #$A8
	STA PPUCTRL
	STA PPUCTRL_Shadow
	LDA #$1E
	STA $16
loc_24_A64C:
	JSR Title_SetPPUString
	JSR TitleScreen_Sub4
	LDA Title_State
	CMP #$0B
	BNE loc_24_A64C
	LDX #$80
	LDA #$00
loc_24_A65C:
	STA $75,X
	DEX
	BPL loc_24_A65C
	INC $7974
	LDA #$FF
	STA $795C
	STA $7966
	RTS
TitleScreen_Sub4:
	LDA #$00
	STA $AA
	STA $AB
	LDA Title_State
	JSR JumpTable_Dispatch
; Title screen states, by Title_State.
TitleScreen_Table:
	.word TitleScreen_Table_00
	.word loc_24_A6D0
	.word TitleScreen_Table_02
	.word TitleScreen_Table_03
	.word TitleScreen_Table_04
	.word loc_24_A6FB
	.word TitleScreen_Table_06
	.word loc_24_A6D0
	.word TitleScreen_Table_08
	.word TitleScreen_Table_09
	.word TitleScreen_Table_0A
	.word TitleScreen_Table_0B
	.word loc_24_A6FB
	.word TitleScreen_Table_0D
	.word TitleScreen_Table_0E
TitleScreen_Table_0B:
	RTS
TitleScreen_Table_00:
	LDA #$00
	STA Scroll_Y
	LDA #$00
	STA PPUCTRL
	STA PPUMASK
	STA $16
	LDA #$22
	STA $AD
loc_24_A6A9:
	LDA $AD
	ASL A
	TAY
	LDA PPUStrings,Y
	STA $69
	LDA PPUStrings+1,Y
	STA $6A
	JSR TitleScreen_Sub3
	DEC $AD
	LDA $AD
	CMP #$08
	BCS loc_24_A6A9
	LDA #$18
	STA $16
	JSR TitleScreen_Sub12
	LDA #$03
	STA $AD
	INC Title_State
	RTS
loc_24_A6D0:
	LDA Frame_Counter
	AND #$03
	BNE loc_24_A6F4
	LDA $AD
	STA $5E
	INC $AD
	CMP #$4A
	BCS loc_24_A6F5
	CMP #$06
	BCC loc_24_A6F4
loc_24_A6E4:
	INC Title_State
	LDA #$00
	STA DebugMenu_Cursor
	STA $B2
	STA $B3
	STA DebugMenu_World
	STA $B5
	STA $A6
loc_24_A6F4:
	RTS
loc_24_A6F5:
	CMP #$4D
	BCC loc_24_A6F4
	BCS loc_24_A6E4
loc_24_A6FB:
	LDA Frame_Counter
	AND #$03
	BNE loc_24_A70D
	LDA $AD
	STA $5E
	DEC $AD
	CMP #$03
	BCS loc_24_A70D
	INC Title_State
loc_24_A70D:
	RTS
TitleScreen_Table_06:
	LDA #$00
	STA Scroll_Y
	LDA #$00
	STA PPUCTRL
	STA PPUMASK
	STA $16
	JSR Sprites_HideAll
	LDA #$C0
	STA NMI_Mode
	LDA #$80
	STA IRQ_Mode
	LDA #$4A
	STA $AD
loc_24_A72D:
	LDA $AD
	ASL A
	TAY
	LDA PPUStrings,Y
	STA $69
	LDA PPUStrings+1,Y
	STA $6A
	JSR TitleScreen_Sub3
	DEC $AD
	LDA $AD
	CMP #$2A
	BCS loc_24_A72D
	LDA #$1E
	STA $16
	JSR TitleScreen_Sub12
	LDA #$00
	STA CHRBank_Regs
	LDA #$02
	STA CHRBank_Regs+1
	LDA #$4A
	STA $AD
	LDA #$00
	STA Player_Character
	STA $072C
	STA $AC
	LDA #$01
	STA $0728
	LDA #$10
	STA $7B
	LDA #$08
	STA $7C
	LDA #$00
	STA $7D
	LDA #$80
	STA $7E,X
	STA $7F,X
	STA $80,X
	INC Title_State
	LDA #$0E
	STA Music_Request
	RTS
; No caller found.
Unused_24_A786:
	LDA #$08
	STA $AD
	INC Title_State
	RTS
loc_24_A78D:
	DEC $A7
	BPL loc_24_A7B9
	LDA #$04
	STA $A7
	LDY $AF
	LDA TitleScreen_Data2,Y
	STA PPU_Buffer+3
	LDA #$3F
	STA PPU_Buffer
	LDA #$0E
	STA PPU_Buffer+1
	LDA #$01
	STA PPU_Buffer+2
	LDA #$00
	STA PPU_Buffer+4
	INC $AF
	LDA $AF
	AND #$07
	STA $AF
loc_24_A7B9:
	RTS
TitleScreen_Sub5:
	LDX #$00
loc_24_A7BC:
	LDA TitleScreen_Data3+3,X
	STA $9C,X
	LDA TitleScreen_Data3,X
	STA $7B,X
	LDA #$A2
	STA $7E,X
	LDA #$01
	STA a:$0099,X
	TXA
	STA $A2
	LDA #$60
	STA $90,X
	TXA
	ASL A
	CLC
	ADC Frame_Counter
	AND #$03
	BNE loc_24_A7E8
	LDA $96,X
	CLC
	ADC #$01
	AND #$03
	STA $96,X
loc_24_A7E8:
	JSR Title_SetCharacterCHR
	INX
	CPX #$03
	BCC loc_24_A7BC
	RTS
TitleScreen_Data1:
	.byte $50, $78, $A0
TitleScreen_Sub6:
	LDA #$04
	STA Temp_07
	LDA #$00
	STA Temp_01
	LDX #$02
loc_24_A7FE:
	LDA TitleScreen_Data3+3,X
	STA $9C,X
	LDA #$01
	STA a:$0099,X
	TXA
	STA $A2
	LDA #$60
	STA $90,X
	LDA Slope_Ptr,X
	BEQ loc_24_A835
	JSR TitleScreen_Sub11
	LDA Slope_Ptr,X
	CLC
	ADC #$07
	STA Slope_Ptr,X
	LDA $7E,X
	CMP #$80
	PHP
	LDA #$05
	INC Temp_01
	PLP
	BCC loc_24_A864
	LDA #$00
	STA Slope_Ptr,X
	LDA a:$00AC
	ORA Temp_07
	STA a:$00AC
loc_24_A835:
	LDA a:$00AC
	AND Temp_07
	BEQ loc_24_A840
	LDA #$F0
	BNE loc_24_A843
loc_24_A840:
	LDA TitleScreen_Data1,X
loc_24_A843:
	CMP $7B,X
	BEQ loc_24_A862
	LDA $7B,X
	CLC
	ADC #$02
	STA $7B,X
	INC Temp_01
	LDA Frame_Counter
	AND #$01
	BNE loc_24_A866
	LDA $96,X
	CLC
	ADC #$01
	AND #$03
	STA $96,X
	JMP loc_24_A864
loc_24_A862:
	LDA #$04
loc_24_A864:
	STA $96,X
loc_24_A866:
	LSR Temp_07
	JSR Title_SetCharacterCHR
	DEX
	BPL loc_24_A7FE
	LDA Temp_01
	RTS
TitleScreen_Data2:
	.byte $27, $17, $07, $17, $27, $37, $37, $27
TitleScreen_Data3:
	.byte $C0, $80, $40
	.byte $00, $18, $30
; Button code on the title screen (Up Up Down Down Left Right Left Right B A, $FF ends it): sets Debug_Unlocked to $80. Holding A after that leads to the debug menu.
Title_DebugCode:
	.byte $08, $08, $04, $04, $02, $01, $02, $01, $40, $80, $FF
TitleScreen_Sub7:
	JSR TitleScreen_Sub5
	INC $A3
	JMP loc_24_A78D
TitleScreen_Table_02:
	JSR TitleScreen_Sub7
	LDA Pad_PressedNow
	AND #$10
	BEQ loc_24_A89D
	INC Title_State
loc_24_A89D:
	LDA Pad_PressedNow
	BEQ loc_24_A8D3
	LDY a:$00B0
	LDA Title_DebugCode,Y
	CMP #$FF
	BEQ loc_24_A8D3
	CMP Pad_PressedNow
	BEQ loc_24_A8B6
	LDA #$00
	STA a:$00B0
	BEQ loc_24_A8D3
loc_24_A8B6:
	INC a:$00B0
	INY
	LDA Title_DebugCode,Y
	CMP #$FF
	BNE loc_24_A8D3
	LDA #$40
	STA Sound_RequestSFX
	LDA #$32
	STA $0734
	STA $0735
	LDA #$80
	STA Debug_Unlocked
loc_24_A8D3:
	RTS
TitleScreen_Table_03:
	JSR TitleScreen_Sub7
	LDA a:$00A6
	JSR JumpTable_Dispatch
TitleScreen_Table_03_Table1:
	.word loc_24_A909
	.word loc_24_A913
	.word loc_24_A913
	.word loc_24_A913
	.word loc_24_A949
TitleScreen_Data4:
	.byte $20, $FC, $FC, $FC, $FC, $FC, $FC, $FC, $FC, $FC, $12, $00, $15, $04, $FC, $FF
	.byte $FC, $04, $0C, $0F, $13, $18, $FC, $FC, $FC, $FC, $FC, $FC, $FC, $FC, $FC, $FC
	.byte $FC, $00
loc_24_A909:
	LDA #$07
	STA $5E
	JSR Title_SetPPUString
	INC $A6
	RTS
loc_24_A913:
	LDA #$22
	STA PPU_Buffer
	LDA $A6
	SEC
	SBC #$01
	LSR A
	ROR A
	ROR A
	ROR A
	STA PPU_Buffer+1
	LDY #$21
loc_24_A926:
	LDA TitleScreen_Data4,Y
	STA PPU_Buffer+2,Y
	DEY
	BPL loc_24_A926
	LDA $A6
	CLC
	ADC #$1A
	STA PPU_Buffer+17
	JSR TitleScreen_Sub8
	LDA #$22
	STA PPU_BufferLen
	LDA #$57
	STA $5E
	JSR Title_SetPPUString
	INC $A6
	RTS
loc_24_A949:
	INC Title_State
	RTS
TitleScreen_Sub8:
	LDA $A6
	SEC
	SBC #$01
	JSR MapState_Point
	LDY #$A8
	LDA (Temp_00),Y
	STA Temp_04
	INY
	LDA (Temp_00),Y
	STA Temp_05
	INY
	LDA Temp_02
	CMP Temp_04
	BNE loc_24_A99D
	LDA Temp_03
	CMP Temp_05
	BNE loc_24_A99D
	LDA #$16
	STA PPU_Buffer+19
	LDY #$00
	LDA (Temp_00),Y
	INY
	CMP #$09
	BNE loc_24_A97C
	LDA #$FF
loc_24_A97C:
	CLC
	ADC #$1B
	STA PPU_Buffer+20
	LDA #$FC
	STA PPU_Buffer+21
	LDA #$8C
	STA PPU_Buffer+22
	LDA (Temp_00),Y
	INY
	PHA
	LDA (Temp_00),Y
	INY
	PHA
	PLA
	STA Temp_01
	PLA
	STA Temp_00
	JMP loc_24_A9B0
loc_24_A99D:
	LDA #$00
	LDY #$A8
	STA (Temp_00),Y
	INY
	STA (Temp_00),Y
	RTS
TitleScreen_Data5:
	.byte $00, $00, $00
TitleScreen_Data6:
	.byte $01, $0A, $64, $0F, $42, $3F
loc_24_A9B0:
	LDY #$00
	LDX #$02
loc_24_A9B4:
	LDA Temp_00
	SEC
	SBC TitleScreen_Data6,X
	STA Temp_00
	LDA Temp_01
	SBC TitleScreen_Data5,X
	STA Temp_01
	BCC loc_24_A9CB
	INC $0683
	JMP loc_24_A9B4
loc_24_A9CB:
	LDA Temp_00
	CLC
	ADC TitleScreen_Data6,X
	STA Temp_00
	LDA Temp_01
	ADC TitleScreen_Data5,X
	STA Temp_01
	LDA $0683
	CLC
	ADC #$1A
	STA PPU_Buffer+23,Y
	LDA #$00
	STA $0683
	INY
	DEX
	BPL loc_24_A9B4
	RTS
TitleScreen_Table_04:
	LDA $7DD9
	ASL A
	ASL A
	ASL A
	CLC
	ADC #$7F
	STA Sprite_RAM+252
	LDA #$F9
	STA Sprite_RAM+253
	LDA #$00
	STA Sprite_RAM+254
	LDA #$3E
	STA Sprite_RAM+255
	JSR TitleScreen_Sub7
	LDA Pad_PressedNow
	AND #$0C
	BEQ loc_24_AA2E
	LSR A
	LSR A
	LSR A
	TAY
	LDA $7DD9
	CLC
	ADC TitleScreen_Data8,Y
	BPL loc_24_AA20
	LDA #$02
loc_24_AA20:
	CMP #$03
	BCC loc_24_AA26
	LDA #$00
loc_24_AA26:
	STA $7DD9
	LDA #$02
	STA Sound_RequestSFX6
loc_24_AA2E:
	LDA $A5
	BNE loc_24_AA4B
	LDA Pad_PressedNow
	AND #$10
	BEQ loc_24_AA69
	LDA Pad_HeldNow
	AND #$C0
	CMP #$C0
	BEQ loc_24_AA8F
	LDA #$01
	STA Sound_RequestSFX
	LDA #$40
	STA $A5
	BNE loc_24_AA69
loc_24_AA4B:
	DEC $A5
	BNE loc_24_AA69
	LDA #$06
	STA $AD
	LDA Debug_Unlocked
	CMP #$80
	BNE loc_24_AA67
	LDA Pad_HeldNow
	AND #$80
	BEQ loc_24_AA67
	LDA #$0C
	STA a:Title_State
	BNE loc_24_AA69
loc_24_AA67:
	INC Title_State
loc_24_AA69:
	RTS
TitleScreen_Data7:
	.byte $07, $04, $0C, $0F, $13, $18, $FC, $FC, $00
TitleScreen_Sub9:
	LDA $7DD9
	ASL A
	TAY
	LDA #$00
	CLC
	ADC MapState_Offsets,Y
	STA Temp_00
	LDA #$7E
	ADC MapState_Offsets+1,Y
	STA Temp_01
	LDY #$A8
	LDA (Temp_00),Y
	INY
	ORA (Temp_00),Y
	RTS
loc_24_AA8F:
	JSR TitleScreen_Sub9
	BNE loc_24_AA95
	RTS
loc_24_AA95:
	LDY #$A9
	LDA #$00
loc_24_AA99:
	STA (Temp_00),Y
	DEY
	CPY #$FF
	BNE loc_24_AA99
	LDA #$10
	STA Sound_RequestSFX1
	LDA #$22
	STA PPU_Buffer
	LDA $7DD9
	LSR A
	ROR A
	ROR A
	ROR A
	ORA #$10
	STA PPU_Buffer+1
	LDY #$08
loc_24_AAB8:
	LDA TitleScreen_Data7,Y
	STA PPU_Buffer+2,Y
	DEY
	BPL loc_24_AAB8
	LDA #$57
	STA $5E
	JMP Title_SetPPUString
TitleScreen_Table_0A:
	LDA $7C29
	BNE loc_24_AB29
	JSR TitleScreen_Sub9
	BEQ loc_24_AB29
	LDY #$00
	LDA (Temp_00),Y
	INY
	STA World_Current
	STA $7981
	STA $7982
	INY
	INY
	LDX #$00
loc_24_AAE4:
	LDA (Temp_00),Y
	INY
	STA $7D4E,X
	INX
	CPX #$80
	BCC loc_24_AAE4
	LDX #$00
loc_24_AAF1:
	LDA (Temp_00),Y
	INY
	STA $7DCE,X
	INX
	CPX #$0A
	BCC loc_24_AAF1
	LDA (Temp_00),Y
	INY
	STA $7DD8
	LDX #$00
loc_24_AB04:
	LDA (Temp_00),Y
	INY
	STA $7C2D,X
	INX
	CPX #$09
	BCC loc_24_AB04
	LDX #$00
loc_24_AB11:
	LDA (Temp_00),Y
	INY
	STA $7C39,X
	INX
	CPX #$03
	BCC loc_24_AB11
	LDX #$00
loc_24_AB1E:
	LDA (Temp_00),Y
	INY
	STA $7C3D,X
	INX
	CPX #$03
	BCC loc_24_AB1E
loc_24_AB29:
	LDA #$00
	STA Player_SavedPower
	STA Player_SavedPower+1
	STA $7C29
	INC $072C
	INC Title_State
	LDA #$FF
	STA $7D4C
	STA $7D4D
loc_24_AB41:
	RTS
TitleScreen_Table_08:
	JSR TitleScreen_Sub6
	BNE loc_24_AB41
	LDA #$58
	STA $5E
	INC Title_State
TitleScreen_Table_09:
	JSR TitleScreen_Sub6
	LDX $072C
	LDA a:$00AC
	AND TitleScreen_Data9,X
	CMP TitleScreen_Data9,X
	BNE loc_24_AB99
	LDA Temp_01
	BNE loc_24_AB99
	LDA #$80
	STA Music_RequestB
	LDA #$00
	STA World_Current
	INC Title_State
	LDX $072C
	LDY $0734
loc_24_AB74:
	TYA
	STA $0734,X
	LDA #$00
	STA Player_SavedPower,X
	DEX
	BPL loc_24_AB74
	LDA $03C1
	STA World_Current
	LDA #$00
	LDX Debug_Unlocked
	CPX #$80
	BNE loc_24_AB91
	LDA #$32
loc_24_AB91:
	LDX #$08
loc_24_AB93:
	STA $7C2D,X
	DEX
	BPL loc_24_AB93
loc_24_AB99:
	LDA Pad_Pressed+1
	AND #$10
	BEQ loc_24_ABD2
	LDA $072C
	BEQ loc_24_ABB7
	LDA #$58
	STA $5E
	LDY #$88
	LDA #$F8
	STA Sprite_RAM,Y
	STA Sprite_RAM+4,Y
	DEC $072C
	BEQ loc_24_ABD2
loc_24_ABB7:
	LDA #$01
	STA Sound_RequestSFX
	LDA #$59
	STA $5E
	INC $072C
	LDA #$01
	STA $0728
	LDA Player_Character
	CMP #$01
	BNE loc_24_ABD2
	DEC $0728
loc_24_ABD2:
	LDA #$00
	STA Temp_00
	LDY #$80
loc_24_ABD8:
	LDX Temp_00
	TXA
	CLC
	ADC #$01
	ROR A
	ROR A
	ROR A
	STA Temp_07
	AND $AC
	BEQ loc_24_ABF2
	LDA #$F8
	STA Sprite_RAM,Y
	STA Sprite_RAM+4,Y
	JMP loc_24_AC7B
loc_24_ABF2:
	LDA Pad_Pressed,X
	BPL loc_24_AC0B
	LDA Player_Character,X
	TAX
	LDA #$A1
	STA Slope_Ptr,X
	LDA #$01
	STA Sound_RequestSFX1
	LDA $AC
	ORA Temp_07
	STA $AC
	BNE loc_24_AC4A
loc_24_AC0B:
	AND #$03
	BEQ loc_24_AC4A
	TAX
	LDA TitleScreen_Table_09_Data1,X
	STA Temp_02
	LDX Temp_00
	LDA Player_Character,X
	CLC
	ADC Temp_02
	STA Temp_01
	JSR TitleScreen_Sub10
	LDA $072C
	BEQ loc_24_AC40
	TXA
	EOR #$01
	TAX
	LDA Player_Character,X
	PHA
	TXA
	EOR #$01
	TAX
	PLA
	CMP Temp_01
	BNE loc_24_AC40
	CLC
	ADC Temp_02
	STA Temp_01
	JSR TitleScreen_Sub10
loc_24_AC40:
	LDA Temp_01
	STA Player_Character,X
	LDA #$10
	STA Sound_RequestSFX
loc_24_AC4A:
	LDA #$70
	STA Sprite_RAM,Y
	STA Sprite_RAM+4,Y
	LDA Temp_00
	TAX
	ASL A
	CLC
	ADC #$FB
	STA Sprite_RAM+1,Y
	LDA #$FF
	STA Sprite_RAM+5,Y
	LDA Temp_00
	STA Sprite_RAM+2,Y
	STA Sprite_RAM+6,Y
	LDX Temp_00
	LDA Player_Character,X
	TAX
	LDA TitleScreen_Data1,X
	STA Sprite_RAM+3,Y
	CLC
	ADC #$08
	STA Sprite_RAM+7,Y
loc_24_AC7B:
	TYA
	CLC
	ADC #$08
	TAY
	INC Temp_00
	LDA Temp_00
	SEC
	SBC #$01
	CMP $072C
	BPL loc_24_AC8F
	JMP loc_24_ABD8
loc_24_AC8F:
	RTS
TitleScreen_Sub10:
	LDA Temp_01
	BPL loc_24_AC98
	LDA #$02
	BNE loc_24_AC9E
loc_24_AC98:
	CMP #$03
	BCC loc_24_AC9E
	LDA #$00
loc_24_AC9E:
	STA Temp_01
TitleScreen_Table_09_Data1:
	RTS
TitleScreen_Data8:
	.byte $01, $FF, $40, $80
TitleScreen_Data9:
	.byte $40, $C0
Title_SetCharacterCHR_Data1:
	.byte $00, $06, $0C, $12, $18, $1E, $24, $2A, $30
Title_SetCharacterCHR_Data2:
	.byte $01, $03, $F1
Title_SetCharacterCHR_Data3:
	.byte $05, $07, $F1, $0B, $0D, $F1, $0F, $29, $F1, $2D, $2F, $F1, $19, $1B, $F1, $0B
	.byte $0D, $F1, $0F, $29, $F1, $25, $25, $F1, $27, $27, $F1, $19, $1B, $F1, $1D, $21
	.byte $F1, $29, $2B, $F1, $01, $03, $3F, $29, $2B, $F1, $01, $03, $05, $29, $2B, $F1
	.byte $01, $03, $07
Title_SetCharacterCHR_Data4:
	.byte $00, $00, $00, $00, $00, $03, $03, $03, $03, $A0, $1C, $A9, $F8, $99, $00, $02
	.byte $99, $20, $02, $99, $40, $02, $99, $60, $02, $99, $80, $02, $99, $A0, $02, $99
	.byte $C0, $02, $99, $E0, $02, $88, $88, $88, $88, $10, $E2, $60
Title_DrawCharacter:
	LDA $81,X
	PHA
	ASL A
	ASL A
	ASL A
	ASL A
	STA Temp_0B
	LDY #$00
	PLA
	LSR A
	LSR A
	LSR A
	LSR A
	CMP #$08
	BCC loc_24_AD29
	DEY
	ORA #$F0
loc_24_AD29:
	STA Temp_0A
	STY Temp_0C
	LDA $87,X
	CLC
	ADC Temp_0B
	STA $87,X
	LDA $7B,X
	ADC Temp_0A
	STA $7B,X
	LDA $75,X
	ADC Temp_0C
	STA $75,X
	RTS
TitleScreen_Sub11:
	LDA Slope_Ptr,X
	BMI Title_DrawCharacterB
	CMP #$40
	BMI Title_DrawCharacterB
	LDA #$40
	STA Slope_Ptr,X
Title_DrawCharacterB:
	TXA
	PHA
	CLC
	ADC #$03
	TAX
	JSR Title_DrawCharacter
	PLA
	TAX
	RTS
	.byte $07, $06, $05, $04, $03, $02, $01, $01, $01
Title_SetCharacterCHR_Data5:
	.byte $10, $08, $00
Title_SetCharacterCHR_Data6:
	.byte $97, $9C, $A1
Title_SetCharacterCHR_Data7:
	.byte $00, $1E, $3C
Title_SetCharacterCHR:
	LDY $96,X
	LDA Title_SetCharacterCHR_Data4,Y
	CMP #$04
	BCS loc_24_AD82
	STA Temp_00
	LDY $99,X
	LDA Title_SetCharacterCHR_Data6,Y
	CLC
	ADC Title_SetCharacterCHR_Data7,X
	CLC
	ADC Temp_00
loc_24_AD82:
	STA CHRBank_Regs+2,X
	LDA #$00
	STA Temp_0B
	LDA $99,X
	BNE loc_24_AD96
	LDA $A8,X
	AND #$10
	BEQ loc_24_AD96
	ASL A
	STA Temp_0B
loc_24_AD96:
	LDA $7E,X
	STA Temp_0E
	LDA $7B,X
	STA Temp_0F
	LDA $90,X
	STA Temp_0D
	LDA $9F,X
	STA Temp_0C
	LDY $96,X
	LDA Title_SetCharacterCHR_Data1,Y
	STA Temp_00
	LDA $9C,X
	PHA
	TAX
	LDY #$02
loc_24_ADB3:
	TYA
	PHA
	LDY Temp_00
	LDA Title_SetCharacterCHR_Data2,Y
	STA Sprite_RAM+13,X
	LDA Title_SetCharacterCHR_Data3,Y
	STA Sprite_RAM+1,X
	PLA
	TAY
	LDA Temp_0D
	ORA $A2
	ORA Temp_0B
	STA Sprite_RAM+2,X
	STA Sprite_RAM+14,X
	ASL Temp_0C
	BCS loc_24_ADE0
	LDA Temp_0E
	STA Sprite_RAM+12,X
	CLC
	ADC #$10
	STA Sprite_RAM,X
loc_24_ADE0:
	LDA Temp_0F
	CLC
	ADC Title_SetCharacterCHR_Data5,Y
	STA Sprite_RAM+3,X
	STA Sprite_RAM+15,X
	INX
	INX
	INX
	INX
	INC Temp_00
	DEY
	BPL loc_24_ADB3
	PLA
	TAX
	LDA Temp_0D
	AND #$40
	BEQ loc_24_AE25
	LDA Sprite_RAM+1,X
	PHA
	LDA Sprite_RAM+5,X
	STA Sprite_RAM+1,X
	PLA
	STA Sprite_RAM+5,X
	LDA Sprite_RAM+11,X
	CLC
	ADC #$E8
	STA Sprite_RAM+11,X
	STA Sprite_RAM+23,X
	LDA Sprite_RAM+13,X
	PHA
	LDA Sprite_RAM+17,X
	STA Sprite_RAM+13,X
	PLA
	STA Sprite_RAM+17,X
loc_24_AE25:
	LDA Sprite_RAM+1,X
	CMP Sprite_RAM+5,X
	BNE loc_24_AE40
	LDA Sprite_RAM+14,X
	AND #$BF
	STA Sprite_RAM+2,X
	STA Sprite_RAM+14,X
	ORA #$40
	STA Sprite_RAM+6,X
	STA Sprite_RAM+18,X
loc_24_AE40:
	LDY $A2
	LDA a:$0096,Y
	CMP #$FF
	BNE loc_24_AE69
	LDA Sprite_RAM,X
	STA Sprite_RAM+20,X
	LDA #$F8
	LDY Temp_0D
	BEQ loc_24_AE57
	LDA #$10
loc_24_AE57:
	CLC
	ADC Sprite_RAM+15,X
	STA Sprite_RAM+23,X
	LDA #$1B
	STA Sprite_RAM+21,X
	LDA Sprite_RAM+14,X
	STA Sprite_RAM+22,X
loc_24_AE69:
	LDY #$05
loc_24_AE6B:
	LDA Sprite_RAM+1,X
	CMP #$F1
	BNE loc_24_AE79
	LDA #$F8
	STA Sprite_RAM,X
	BNE loc_24_AE88
loc_24_AE79:
	LDA $A2
	ASL A
	ASL A
	ASL A
	ASL A
	ASL A
	ASL A
	CLC
	ADC Sprite_RAM+1,X
	STA Sprite_RAM+1,X
loc_24_AE88:
	INX
	INX
	INX
	INX
	DEY
	BPL loc_24_AE6B
	LDX $A2
	RTS
Unused_24_AEA4_Data1:
	.byte $00, $00, $00, $00, $00, $FF
Unused_24_AEA4_Data2:
	.byte $00, $08, $10, $00, $08, $F8
Unused_24_AEA4_Data3:
	.byte $80, $40, $20, $80, $40, $20
; No caller found.
Unused_24_AEA4:
	LDA #$00
	STA $9F,X
	LDY #$02
	LDA $90,X
	AND #$40
	BEQ loc_24_AEB2
	LDY #$05
loc_24_AEB2:
	LDA $7B,X
	CLC
	ADC Unused_24_AEA4_Data2,Y
	LDA $75,X
	ADC Unused_24_AEA4_Data1,Y
	BEQ loc_24_AEC6
	LDA $9F,X
	ORA Unused_24_AEA4_Data3,Y
	STA $9F,X
loc_24_AEC6:
	DEY
	BMI loc_24_AECD
	CPY #$02
	BNE loc_24_AEB2
loc_24_AECD:
	RTS
	.byte $E8, $E8
	JSR Title_DrawCharacter
	DEX
	DEX
	RTS
; No caller found.
Unused_24_AED6:
	LDA $86,X
	BMI loc_24_AEE2
	CMP #$60
	BMI loc_24_AEE2
	LDA #$60
	STA $86,X
loc_24_AEE2:
	INX
	INX
	JSR Title_DrawCharacterB
	DEX
	DEX
	RTS
Ending_SceneLevels:
Ending_SceneOffset_Data1 = * + 1
	.word Area_45_AB11_Layout
Ending_SceneOffset_Data2:
	.byte $0F
Ending_SceneOffset_Data3:
	.byte $A6
	.word Lvl_W7_03_Layout
	.byte $8E, $DA
	.word Lvl_W6_01_Layout
	.byte $87, $40
	.word Lvl_W5_03_Layout
	.byte $89, $84
	.word Lvl_W4_01_Layout
	.byte $81, $84
	.word Lvl_W3_06_Layout
	.byte $01, $62
	.word Lvl_W2_00_Layout
	.byte $84, $84
	.word Lvl_W1_00_Layout
	.byte $81, $40
	.word Area_21_B3DB_Layout
	.byte $82, $00
Ending_Text:
	.byte $B0, $DD, $D3, $FE, $CC, $DE, $FE, $CD, $D7, $D4, $FE, $DF, $CB, $D8, $DD, $D2
	.byte $D4, $CC, $CC, $FE, $81, $D0, $CC, $FE, $CC, $D0, $CF, $D4, $D3, $00, $D0, $DD
	.byte $D3, $FE, $DF, $D4, $D0, $D2, $D4, $FE, $CB, $D4, $CC, $CD, $DE, $CB, $D4, $D3
	.byte $FE, $CD, $DE, $FE, $CD, $D7, $D4, $00, $BC, $CE, $CC, $D7, $CB, $DE, $DE, $DC
	.byte $FE, $BA, $D8, $DD, $D6, $D3, $DE, $DC, $FE, $D0, $DD, $D3, $FE, $D6, $D0, $DB
	.byte $D0, $88, $8C, $EA, $FF
Ending_TextPointer_Data1_00:
	.byte $C2, $DF, $D4, $D2, $D8, $D0, $DB, $FE, $CD, $D7, $D0, $DD, $DA, $CC, $FE, $CD
	.byte $DE, $FE, $BC, $B5, $B6, $B6, $FE, $D5, $DE, $CB, $00, $CD, $D7, $D4, $FE, $CE
	.byte $CC, $D4, $D5, $CE, $DB, $FE, $CC, $DF, $CB, $D8, $CD, $D4, $FE, $D0, $CB, $D2
	.byte $D7, $D8, $CF, $D4, $CC, $E9, $00, $D7, $CD, $CD, $DF, $FB, $FA, $FA, $DC, $D5
	.byte $D6, $D6, $E9, $DD, $D4, $CD, $FF
Ending_TextPointer_Data1_01:
	.byte $C2, $DF, $D4, $D2, $D8, $D0, $DB, $FE, $CD, $D7, $D0, $DD, $DA, $CC, $FE, $CD
	.byte $DE, $FE, $C5, $B6, $BC, $CE, $CC, $D8, $D2, $FE, $D5, $DE, $CB, $00, $CD, $D7
	.byte $D4, $FE, $BC, $B8, $B3, $B8, $CC, $FE, $DC, $CE, $CC, $D8, $D2, $FE, $81, $D0
	.byte $CC, $FE, $D1, $D0, $CC, $D4, $D3, $FE, $DE, $DD, $E9, $00, $D7, $CD, $CD, $DF
	.byte $FB, $FA, $FA, $CF, $D6, $DC, $CE, $CC, $D8, $D2, $E9, $D2, $DE, $DC, $FF
Ending_TextPointer_Data1_02:
	.byte $C3, $D7, $D0, $DD, $DA, $CC, $FE, $CD, $DE, $FE, $DC, $8C, $FE, $D1, $CB, $DE
	.byte $CD, $D7, $D4, $CB, $FE, $AB, $C9, $8C, $D3, $D4, $DB, $CC, $DA, $D8, $AB, $00
	.byte $D5, $DE, $CB, $FE, $CD, $D7, $D4, $FE, $81, $DE, $CB, $DA, $FE, $D7, $D4, $FE
	.byte $D3, $D8, $D3, $FE, $DE, $DD, $FE, $DD, $D4, $81, $00, $CC, $DF, $CB, $D8, $CD
	.byte $D4, $CC, $EA, $FF
Ending_TextPointer_Data1_03:
	.byte $C3, $D7, $D0, $DD, $DA, $CC, $FE, $CD, $DE, $FE, $DC, $8C, $FE, $CC, $D8, $CC
	.byte $CD, $D4, $CB, $FE, $AB, $BB, $D0, $D3, $8C, $00, $BF, $D4, $DE, $DD, $8C, $AB
	.byte $FE, $D5, $DE, $CB, $FE, $CD, $D7, $D4, $FE, $DF, $DB, $D0, $8C, $CD, $D7, $CB
	.byte $DE, $CE, $D6, $D7, $00, $D0, $DD, $D3, $FE, $D1, $CE, $D6, $FE, $D5, $D8, $DD
	.byte $D3, $D8, $DD, $D6, $FE, $DC, $D8, $CC, $CC, $D8, $DE, $DD, $EA, $FF
Ending_TextPointer_Data1_04:
	.byte $C3, $D7, $D0, $DD, $DA, $CC, $FE, $CD, $DE, $FE, $DC, $8C, $FE, $C8, $DE, $CE
	.byte $C3, $CE, $D1, $D4, $FE, $CF, $D8, $D4, $81, $D4, $CB, $CC, $00, $D0, $DD, $D3
	.byte $FE, $CC, $CE, $D1, $CC, $D2, $CB, $D8, $D1, $D4, $CB, $CC, $FE, $81, $D7, $DE
	.byte $FE, $D7, $D0, $CF, $D4, $00, $D2, $D7, $D4, $D4, $CB, $D4, $D3, $FE, $DC, $D4
	.byte $FE, $DE, $DD, $FE, $D0, $DB, $DB, $FE, $CD, $D7, $D8, $CC, $FE, $CD, $D8, $DC
	.byte $D4, $EA, $FF
Ending_TextPointer_Data1_05:
	.byte $B0, $DD, $D3, $FE, $DE, $D5, $FE, $D2, $DE, $CE, $CB, $CC, $D4, $9A, $FE, $D0
	.byte $FE, $CF, $D4, $CB, $8C, $FE, $CC, $DF, $D4, $D2, $D8, $D0, $DB, $00, $CD, $D7
	.byte $D0, $DD, $DA, $CC, $FE, $CD, $DE, $FE, $8C, $DE, $CE, $9A, $FE, $CD, $D7, $D4
	.byte $FE, $DF, $DB, $D0, $8C, $D4, $CB, $EA, $FF
Ending_TextPointer_Data1_06:
	.byte $C2, $CE, $DF, $D4, $CB, $FE, $BC, $D0, $CB, $D8, $DE, $FE, $B1, $CB, $DE, $CC
	.byte $E9, $FE, $F3, $BC, $D8, $88, $00, $D1, $8C, $FE, $C2, $DE, $CE, $CD, $D7, $D1
	.byte $D8, $CB, $D3, $FE, $F2, $F0, $F1, $F4, $FF
Ending_TextOffsets:
Ending_TextPointer_Data1 = * + 1
	.word Ending_Text - Ending_Text
	.word Ending_TextPointer_Data1_00 - Ending_Text
	.word Ending_TextPointer_Data1_01 - Ending_Text
	.word Ending_TextPointer_Data1_02 - Ending_Text
	.word Ending_TextPointer_Data1_03 - Ending_Text
	.word Ending_TextPointer_Data1_04 - Ending_Text
	.word Ending_TextPointer_Data1_05 - Ending_Text
	.word Ending_TextPointer_Data1_06 - Ending_Text
Ending_WorldNames:
	.byte $C6, $BE, $C1, $BB, $B3, $FE, $F1, $00, $BC, $CE, $CC, $D7, $CB, $DE, $DE, $DC
	.byte $FE, $BA, $D8, $DD, $D6, $D3, $DE, $DC, $FF, $C6, $BE, $C1, $BB, $B3, $FE, $F2
	.byte $00, $FE, $FE, $FE, $FE, $FE, $C2, $CE, $D1, $D2, $DE, $DD, $FE, $FE, $FE, $FE
	.byte $FE, $FF, $C6, $BE, $C1, $BB, $B3, $FE, $F3, $00, $FE, $FE, $B1, $DE, $DE, $AB
	.byte $CC, $FE, $C6, $DE, $DE, $D3, $CC, $FE, $FE, $FE, $FF, $C6, $BE, $C1, $BB, $B3
	.byte $FE, $F4, $00, $FE, $B3, $D8, $DD, $DE, $CC, $D0, $CE, $CB, $FE, $BB, $D0, $DD
	.byte $D3, $FE, $FE, $FF, $C6, $BE, $C1, $BB, $B3, $FE, $F5, $00, $B1, $D8, $CB, $D0
	.byte $D1, $CE, $CD, $DE, $FE, $BA, $D8, $DD, $D6, $D3, $DE, $DC, $FF, $C6, $BE, $C1
	.byte $BB, $B3, $FE, $F6, $00, $FE, $FE, $B8, $CC, $DB, $D4, $FE, $B3, $D4, $DB, $D5
	.byte $D8, $DD, $DE, $FE, $FE, $FF, $C6, $BE, $C1, $BB, $B3, $FE, $F7, $00, $FE, $B6
	.byte $CB, $D4, $D0, $CD, $D4, $CB, $FE, $B6, $D0, $DB, $D0, $88, $8C, $FE, $FF, $C6
	.byte $BE, $C1, $BB, $B3, $FE, $F8, $00, $FE, $B1, $DE, $81, $CC, $D4, $CB, $AB, $CC
	.byte $FE, $B6, $D0, $DB, $D0, $88, $8C, $FF, $00
TitleScreen_Sub15_Data1:
	.byte $19, $32, $4B, $64, $7D, $96, $AF
Ending_LinePPU:
	.byte $21
Ending_SceneOffset_Data4:
	.byte $2B, $41, $2B, $61, $2B, $81, $2B
TitleScreen_Sub15_Data2:
	.byte $2C
TitleScreen_Sub15_Data3:
	.byte $2B, $48, $2B, $61, $2B, $81, $2B
TitleScreen_Sub15_Data4:
	.byte $80
TitleScreen_Sub15_Data5:
	.byte $00, $E0, $01, $40, $03, $50, $05, $E0, $06, $70, $08, $F0, $0A, $FF, $FF
Ending_SceneOffset_Data5:
	.byte $00, $80
Ending_SceneOffset_Data6:
	.byte $00, $01
; Y = ($0787 - 1) * 4: the scene's record in Ending_SceneLevels.
Ending_SceneOffset:
	LDA $0787
	SEC
	SBC #$01
	ASL A
	ASL A
	TAY
	RTS
loc_24_B24E:
	LDA $0787
	BPL loc_24_B256
	JMP loc_24_B84B
loc_24_B256:
	JSR Ending_SceneOffset
	LDA Ending_SceneLevels,Y
	STA Level_LayoutPtr
	LDA Ending_SceneOffset_Data1,Y
	STA Level_LayoutPtr+1
	LDA #<Objects_C008
	STA Level_ObjectsPtr
	LDA #>Objects_C008
	STA Level_ObjectsPtr+1
	LDA Ending_SceneOffset_Data2,Y
	AND #$7F
	STA Level_Tileset
	LDX Player_Current
	LDA Player_Offset10,X
	TAX
	LDA #$80
	STA $7962,X
	LDA Ending_SceneOffset_Data3,Y
	LSR A
	LSR A
	LSR A
	LSR A
	STA $7963,X
	LDA Ending_SceneOffset_Data2,Y
	AND #$80
	ASL A
	ROL A
	TAY
	LDA Ending_SceneOffset_Data5,Y
	STA $7964,X
	LDA Ending_SceneOffset_Data6,Y
	STA $7965,X
	LDA #$00
	STA $795C,X
	STA $795B
	JMP loc_62_88BD
loc_24_B2A8:
	LDA #$00
	STA $05F0
	LDA Ending_LinePPU
	STA $05F1
	LDA Ending_SceneOffset_Data4
	STA $05F2
	LDA #$00
	STA $05F3
loc_24_B2BE:
	JSR Title_ClampVar96
	LDA Music_Current
	CMP #$0F
	BEQ loc_24_B2CD
	LDA #$0F
	STA Music_Request
loc_24_B2CD:
	JSR DrawPPUStringNow
	JSR Level_UpdateCHRBanks
	JSR Scroll_SetDrawPos
	JSR Ending_TextPointer
	JSR Ending_SceneOffset
	LDA Scroll_X
	SEC
	SBC #$01
	STA Scroll_X
	LDA Scroll_XHi
	SBC #$00
	STA Scroll_XHi
	PHA
	LDA Ending_SceneOffset_Data3,Y
	AND #$0F
	STA Temp_00
	PLA
	CMP Temp_00
	BEQ loc_24_B300
	LDA #$01
	STA $5B
	JSR Title_ScrollDraw
	JMP loc_24_B2BE
loc_24_B300:
	INC $0787
	LDA #<Palette_ApplyWait
	STA FarCall_Target
	LDA #>Palette_ApplyWait
	STA FarCall_Target+1
	LDA #.bank(Palette_ApplyWait)
	JSR FarCall_MapA000
	JSR DrawPPUStringNow
	LDA $0787
	CMP #$09
	BCC loc_24_B31D
	INC $073A
loc_24_B31D:
	JMP loc_24_B24E
Ending_TextPointer:
	LDA $0787
	BPL loc_24_B32F
	LDA #<Ending_WorldNames
	STA Temp_00
	LDA #>Ending_WorldNames
	STA Temp_01
	BNE loc_24_B346
loc_24_B32F:
	LDA $0787
	SEC
	SBC #$01
	ASL A
	TAY
	LDA #<Ending_Text
	CLC
	ADC Ending_TextOffsets,Y
	STA Temp_00
	LDA #>Ending_Text
	ADC Ending_TextPointer_Data1,Y
	STA Temp_01
loc_24_B346:
	LDY $05F0
	LDA (Temp_00),Y
	BNE loc_24_B36C
	INC $05F3
	LDA $05F3
	ASL A
	LDX $0787
	BPL loc_24_B35C
	CLC
	ADC #$08
loc_24_B35C:
	TAX
	LDA Ending_LinePPU,X
	STA $05F1
	INX
	LDA Ending_LinePPU,X
	STA $05F2
	BNE loc_24_B3A6
loc_24_B36C:
	CMP #$FF
	BEQ loc_24_B3A9
	PHA
	LDY PPU_BufferLen
	LDA $05F2
	STA PPU_Buffer,Y
	LDA $05F1
	STA PPU_Buffer+1,Y
	LDA #$01
	STA PPU_Buffer+2,Y
	PLA
	STA PPU_Buffer+3,Y
	LDA #$00
	STA PPU_Buffer+4,Y
	TYA
	CLC
	ADC #$05
	STA PPU_BufferLen
	LDA $05F1
	CLC
	ADC #$01
	STA $05F1
	LDA $05F2
	ADC #$00
	STA $05F2
loc_24_B3A6:
	INC $05F0
loc_24_B3A9:
	RTS
Title_ClampVar96_Data1:
	.byte $22, $42, $32
Title_ClampVar96_Data2:
	.byte $40, $80, $C0
Title_ClampVar96_Data3:
	.byte $01, $FF
Title_ClampVar96_Data4:
	.byte $10, $F0
Title_ClampVar96:
	LDX #$00
loc_24_B3B6:
	LDA $96,X
	CMP #$06
	BCS loc_24_B3CE
	LDA #$06
	STA $96,X
	LDA Title_ClampVar96_Data1,X
	STA $7E,X
	LDA #$01
	STA $93,X
	TXA
	ASL A
	ASL A
	STA Slope_Ptr,X
loc_24_B3CE:
	LDA TitleScreen_Data3+3,X
	STA $9C,X
	LDA Title_ClampVar96_Data2,X
	STA $7B,X
	LDY a:$0093,X
	LDA Slope_Ptr,X
	CLC
	ADC Title_ClampVar96_Data3,Y
	STA Slope_Ptr,X
	CMP Title_ClampVar96_Data4,Y
	BNE loc_24_B3F0
	LDA a:$0093,X
	EOR #$01
	STA a:$0093,X
loc_24_B3F0:
	JSR Title_DrawCharacterB
	LDA #$02
	STA a:$0099,X
	TXA
	STA $A2
	LDA #$00
	STA $90,X
	TXA
	ASL A
	CLC
	ADC Frame_Counter
	AND #$03
	BNE loc_24_B415
	LDA $96,X
	CLC
	ADC #$01
	CMP #$09
	BCC loc_24_B413
	LDA #$06
loc_24_B413:
	STA $96,X
loc_24_B415:
	JSR Title_SetCharacterCHR
	INX
	CPX #$03
	BCC loc_24_B3B6
	RTS
TitleScreen_Sub12:
	LDA Music_Current
	BNE loc_24_B428
	LDA #$E0
	STA Music_Request
loc_24_B428:
	RTS
TitleScreen_Table_0D:
	LDA #$80
	STA Music_RequestB
	LDA #$00
	STA PPUCTRL
	STA PPUMASK
	STA $16
	LDA PPUSTATUS
	JSR Sprites_HideAll
	LDA #$C0
	STA NMI_Mode
	LDA #$80
	STA IRQ_Mode
	JSR PPU_ClearNametables
	LDA #$A8
	STA PPUCTRL
	STA PPUCTRL_Shadow
	LDA #$1E
	STA $16
	LDA #$56
	STA $AD
loc_24_B45A:
	LDA $AD
	ASL A
	TAY
	LDA PPUStrings,Y
	STA $69
	LDA PPUStrings+1,Y
	STA $6A
	JSR TitleScreen_Sub3
	DEC $AD
	LDA $AD
	CMP #$4E
	BCS loc_24_B45A
	INC Title_State
	RTS
TitleScreen_Data10:
	.byte $10, $38, $48, $50, $78, $88, $98
TitleScreen_Data11:
	.byte $01, $FF
TitleScreen_Data12:
	.byte $1A, $1B, $1C, $1D, $1E, $1F, $20, $21, $22, $23, $00, $01, $02, $03, $04, $05
TitleScreen_Data13:
	.byte $01, $FF
TitleScreen_Data14:
	.byte $01, $02, $04, $08, $10, $20, $01, $02, $03, $04, $05, $06, $07, $08, $09, $0A
	.byte $0B, $0C, $0D, $0E, $0F, $10, $20, $30, $40, $50, $60, $70, $80, $90, $A0, $B0
	.byte $C0, $D0, $E0, $F0, $14, $1C, $24, $2C, $34, $3C, $44, $4C, $54, $5C, $64, $6C
	.byte $74, $7C, $84, $8C, $01, $02, $04, $08, $10, $20, $40, $80, $01, $02, $04, $08
	.byte $10, $20, $40, $80, $90, $A0, $B0, $01, $02, $04, $08, $10, $20, $80, $01, $02
	.byte $04, $08, $10, $80
TitleScreen_Table_0E:
	LDY DebugMenu_Cursor
	LDA TitleScreen_Data10,Y
	STA Sprite_RAM
	LDA #$F9
	STA Sprite_RAM+1
	LDA #$00
	STA Sprite_RAM+2
	LDA #$08
	STA Sprite_RAM+3
	LDA Pad_PressedNow
	AND #$0C
	BEQ loc_24_B518
	LSR A
	LSR A
	LSR A
	TAY
	LDA DebugMenu_Cursor
	CLC
	ADC TitleScreen_Data11,Y
	BPL loc_24_B510
	LDA #$00
loc_24_B510:
	CMP #$07
	BCC loc_24_B516
	LDA #$06
loc_24_B516:
	STA DebugMenu_Cursor
loc_24_B518:
	JSR TitleScreen_Sub15
	LDA DebugMenu_Cursor
	JSR JumpTable_Dispatch
TitleScreen_Table_0E_Table1:
	.word loc_24_B5EB
	.word loc_24_B786
	.word loc_24_B7E1
	.word loc_24_B802
	.word loc_24_B6F0
	.word loc_24_B757
	.word loc_24_B826
TitleScreen_Sub13:
	PHA
	PHA
	LDY PPU_BufferLen
	LDA Temp_00
	STA PPU_Buffer,Y
	LDA Temp_01
	STA PPU_Buffer+1,Y
	LDA #$02
	STA PPU_Buffer+2,Y
	PLA
	AND #$F0
	LSR A
	LSR A
	LSR A
	LSR A
	TAX
	LDA TitleScreen_Data12,X
	STA PPU_Buffer+3,Y
	PLA
	AND #$0F
	TAX
	LDA TitleScreen_Data12,X
	STA PPU_Buffer+4,Y
	LDA #$00
	STA PPU_Buffer+5,Y
	TYA
	CLC
	ADC #$05
	STA PPU_BufferLen
	RTS
TitleScreen_Sub14:
	PHA
	LDY PPU_BufferLen
	LDA Temp_00
	STA PPU_Buffer,Y
	LDA Temp_01
	STA PPU_Buffer+1,Y
	LDA #$01
	STA PPU_Buffer+2,Y
	PLA
	STA PPU_Buffer+3,Y
	LDA #$00
	STA PPU_Buffer+4,Y
	TYA
	CLC
	ADC #$04
	STA PPU_BufferLen
	RTS
TitleScreen_Data15:
	.byte $82, $86, $8B, $90, $94, $98, $9C, $00
TitleScreen_Sub15:
	LDA Frame_Counter
	AND #$07
	TAY
	LDA #$20
	STA Temp_09
	LDA TitleScreen_Data15,Y
	STA Temp_0A
	TYA
	JSR JumpTable_Dispatch
TitleScreen_Sub15_Table1:
	.word loc_24_B5C0
	.word loc_24_B5C6
	.word loc_24_B5CC
	.word loc_24_B5D2
	.word loc_24_B5D8
	.word loc_24_B5DE
	.word loc_24_B5E4
	.word loc_24_B5EA
loc_24_B5B5:
	LDY Temp_09
	STY Temp_00
	LDY Temp_0A
	STY Temp_01
	JMP TitleScreen_Sub13
loc_24_B5C0:
	LDA $04EE
	JMP loc_24_B5B5
loc_24_B5C6:
	LDA Music_Segment
	JMP loc_24_B5B5
loc_24_B5CC:
	LDA $04FE
	JMP loc_24_B5B5
loc_24_B5D2:
	LDA Music_Sq1Pos
	JMP loc_24_B5B5
loc_24_B5D8:
	LDA Music_TriPos
	JMP loc_24_B5B5
loc_24_B5DE:
	LDA Music_NoisePos
	JMP loc_24_B5B5
loc_24_B5E4:
	LDA Music_DMCPos
	JMP loc_24_B5B5
loc_24_B5EA:
	RTS
loc_24_B5EB:
	LDA Pad_PressedNow
	AND #$03
	BEQ loc_24_B5F4
	JMP loc_24_B673
loc_24_B5F4:
	LDA Pad_PressedNow
	AND #$80
	BEQ loc_24_B5FD
	JMP loc_24_B693
loc_24_B5FD:
	LDA Pad_PressedNow
	AND #$10
	BEQ loc_24_B61F
	LDA Music_CurrentB
	CMP #$40
	BEQ loc_24_B61C
	LDA #$00
	STA $7A23
	LDA #$20
	STA Temp_00
	LDA #$5A
	STA Temp_01
	LDA #$FC
	JSR TitleScreen_Sub14
loc_24_B61C:
	JMP loc_24_B6A1
loc_24_B61F:
	LDA Pad_PressedNow
	AND #$40
	BEQ loc_24_B64B
	LDA Music_Current
	CMP #$0A
	BEQ loc_24_B634
	CMP #$09
	BEQ loc_24_B634
	CMP #$10
	BCC loc_24_B64B
loc_24_B634:
	LDA Music_CurrentB
	BNE loc_24_B64B
	LDA #$40
	STA Music_RequestB
	LDA #$20
	STA Temp_00
	LDA #$5A
	STA Temp_01
	LDA #$07
	JSR TitleScreen_Sub14
loc_24_B64B:
	LDA Pad_PressedNow
	AND #$20
	BEQ loc_24_B670
	LDA $04EF
	EOR #$18
	STA $04EF
	LDA #$20
	STA Temp_00
	LDA #$5C
	STA Temp_01
	LDA $04EF
	AND #$08
	LSR A
	LSR A
	LSR A
	TAY
	LDA TitleScreen_Data16,Y
	JSR TitleScreen_Sub14
loc_24_B670:
	RTS
TitleScreen_Data16:
	.byte $FC, $08
loc_24_B673:
	LSR A
	TAY
	LDA $B2
	CLC
	ADC TitleScreen_Data13,Y
	BPL loc_24_B67F
	LDA #$53
loc_24_B67F:
	CMP #$54
	BCC loc_24_B685
	LDA #$00
loc_24_B685:
	STA $B2
	LDY #$20
	STY Temp_00
	LDY #$50
	STY Temp_01
	JSR TitleScreen_Sub13
	RTS
loc_24_B693:
	LDA $B2
	CLC
	ADC #$10
	CMP #$54
	BCC loc_24_B685
	AND #$0F
	JMP loc_24_B685
loc_24_B6A1:
	LDY $B2
	LDA TitleScreen_Data14,Y
	CPY #$4E
	BCC loc_24_B6AE
	STA Sound_RequestSFX6
	RTS
loc_24_B6AE:
	CPY #$47
	BCC loc_24_B6B6
	STA Sound_RequestSFX3
	RTS
loc_24_B6B6:
	CPY #$3C
	BCC loc_24_B6BE
	STA Sound_RequestSFX
	RTS
loc_24_B6BE:
	CPY #$34
	BCC loc_24_B6C6
	STA Sound_RequestSFX1
	RTS
loc_24_B6C6:
	CPY #$06
	BCC loc_24_B6CE
	STA Music_Request
	RTS
loc_24_B6CE:
	STA Music_RequestB
	RTS
TitleScreen_Data17:
	.byte $0D
TitleScreen_Data18:
	.byte $0E
TitleScreen_Data19:
	.byte $0D
TitleScreen_Data20:
	.byte $04
TitleScreen_Data21:
	.byte $FC
TitleScreen_Data22:
	.byte $FC, $01, $00, $12, $04, $FC, $FC, $1B, $12, $07, $0E, $11, $13, $00, $0B, $0B
	.byte $FC, $FC, $FC, $00, $06, $0C, $12, $18, $1E
loc_24_B6F0:
	LDA Pad_PressedNow
	AND #$03
	BEQ loc_24_B756
	LSR A
	TAY
	LDA $B3
	CLC
	ADC TitleScreen_Data13,Y
	BPL loc_24_B702
	LDA #$03
loc_24_B702:
	CMP #$04
	BCC loc_24_B708
	LDA #$00
loc_24_B708:
	STA $B3
	ASL A
	PHA
	ASL A
	STA Temp_00
	PLA
	CLC
	ADC Temp_00
	TAX
	LDY PPU_BufferLen
	LDA #$21
	STA PPU_Buffer,Y
	LDA #$F0
	STA PPU_Buffer+1,Y
	LDA #$06
	STA PPU_Buffer+2,Y
	LDA TitleScreen_Data17,X
	STA PPU_Buffer+3,Y
	LDA TitleScreen_Data18,X
	STA PPU_Buffer+4,Y
	LDA TitleScreen_Data19,X
	STA PPU_Buffer+5,Y
	LDA TitleScreen_Data20,X
	STA PPU_Buffer+6,Y
	LDA TitleScreen_Data21,X
	STA PPU_Buffer+7,Y
	LDA TitleScreen_Data22,X
	STA PPU_Buffer+8,Y
	LDA #$00
	STA PPU_Buffer+9,Y
	TYA
	CLC
	ADC #$09
	STA PPU_BufferLen
loc_24_B756:
	RTS
loc_24_B757:
	LDA Pad_PressedNow
	AND #$03
	BEQ loc_24_B785
	LSR A
	TAY
	LDA DebugMenu_World
	CLC
	ADC TitleScreen_Data13,Y
	BPL loc_24_B769
	LDA #$00
loc_24_B769:
	CMP #$09
	BCC loc_24_B76F
	LDA #$08
loc_24_B76F:
	STA DebugMenu_World
	CMP #$08
	BNE loc_24_B777
	LDA #$FF
loc_24_B777:
	LDY #$22
	STY Temp_00
	LDY #$30
	STY Temp_01
	CLC
	ADC #$1B
	JSR TitleScreen_Sub14
loc_24_B785:
	RTS
loc_24_B786:
	LDA Pad_PressedNow
	AND #$03
	BEQ loc_24_B7B4
	LSR A
	TAY
	LDA $B5
	CLC
	ADC TitleScreen_Data13,Y
	BPL loc_24_B798
	LDA #$00
loc_24_B798:
	CMP #$09
	BCC loc_24_B79E
	LDA #$08
loc_24_B79E:
	STA $B5
	CMP #$08
	BNE loc_24_B7A6
	LDA #$FF
loc_24_B7A6:
	LDY #$20
	STY Temp_00
	LDY #$F0
	STY Temp_01
	CLC
	ADC #$1B
	JSR TitleScreen_Sub14
loc_24_B7B4:
	LDA Pad_PressedNow
	AND #$10
	BEQ loc_24_B7E0
	LDX #$00
	STX Player_Current
	LDA #$01
	STA $073A
	STA $072C
	LDA $B5
	CMP #$07
	BNE loc_24_B7CD
loc_24_B7CD:
	CMP #$08
	BCC loc_24_B7D4
	CLC
	ADC #$01
loc_24_B7D4:
	STA $7981,X
	STA World_Current
	JSR TitleScreen_Sub16
	JMP loc_62_88BD
loc_24_B7E0:
	RTS
loc_24_B7E1:
	LDA Pad_PressedNow
	AND #$10
	BEQ loc_24_B801
	JSR TitleScreen_Sub16
	LDX #$00
	STX Player_Current
	LDA #$01
	STA $072C
	LDA #$07
	STA $7981,X
	LDA #$01
	STA $0787
	JMP loc_62_8EE8
loc_24_B801:
	RTS
loc_24_B802:
	LDA Pad_PressedNow
	AND #$10
	BEQ loc_24_B825
	JSR TitleScreen_Sub16
	LDX #$00
	STX Player_Current
	LDA #$01
	STA $072C
	LDA #$09
	STA $7981,X
	STA World_Current
	LDA #$80
	STA $0787
	JMP loc_62_8EE8
loc_24_B825:
	RTS
loc_24_B826:
	LDA Pad_PressedNow
	AND #$10
	BEQ loc_24_B84A
	LDA #$01
	STA $7C29
	LDA DebugMenu_World
	CMP #$08
	BCC loc_24_B83A
	CLC
	ADC #$01
loc_24_B83A:
	STA $7981
	STA $7982
	STA World_Current
	JSR TitleScreen_Sub16
	LDA #$06
	STA Title_State
loc_24_B84A:
	RTS
loc_24_B84B:
	LDA #<Area_23_B58A_Layout
	STA Level_LayoutPtr
	LDA #>Area_23_B58A_Layout
	STA Level_LayoutPtr+1
	LDA #<Objects_EndingScene
	STA Level_ObjectsPtr
	LDA #>Objects_EndingScene
	STA Level_ObjectsPtr+1
	LDA #$0A
	STA Level_Tileset
	LDX Player_Current
	LDA Player_Offset10,X
	TAX
	LDA #$80
	STA $7962,X
	LDA #$00
	STA $7963,X
	LDA #$80
	STA $7964,X
	LDA #$01
	STA $7965,X
	LDA #$00
	STA $795C,X
	STA $795B
	STA $05F4
	STA $05F5
	STA $05F6
	JMP loc_62_88BD
loc_24_B88F:
	JMP loc_24_B9B9
loc_24_B892:
	LDA #$FF
	STA $90
	STA $75
	LDA #$20
	STA $A2
	LDA #$04
	STA CHRBank_Regs+3
	LDA TitleScreen_Sub15_Data2
	STA $05F1
	LDA TitleScreen_Sub15_Data3
	STA $05F2
	LDA #$00
	STA $05F3
loc_24_B8B2:
	LDA #$01
	STA $04BF
	LDA Scroll_Y
	STA Camera_Y
	LDA Music_Current
	CMP #$C0
	BEQ loc_24_B8C8
	LDA #$C0
	STA Music_Request
loc_24_B8C8:
	JSR DrawPPUStringNow
	JSR Level_UpdateCHRBanks
	JSR Scroll_SetDrawPos
	JSR Sprites_HideAll
	JSR Title_UpdateObjects
	JSR Ending_TextPointer
	LDA Scroll_XHi
	CMP #$0B
	BCS loc_24_B88F
	CMP #$0A
	BNE loc_24_B907
	LDA Scroll_X
	CMP #$40
	BCC loc_24_B907
	BNE loc_24_B8EF
	JSR TitleScreen_Sub15_Sub1
loc_24_B8EF:
	LDA Frame_Counter
	AND #$03
	BNE loc_24_B907
	LDA $05F5
	CMP #$04
	BCS loc_24_B907
	CLC
	ADC #$5A
	STA $5E
	JSR Title_SetPPUString
	INC $05F5
loc_24_B907:
	LDA Frame_Counter
	AND #$01
	BNE loc_24_B951
	LDA Scroll_X
	CLC
	ADC #$01
	STA Scroll_X
	LDA Scroll_XHi
	ADC #$00
	STA Scroll_XHi
	CMP #$0B
	BNE loc_24_B921
	JSR TitleScreen_Sub15_Sub2
loc_24_B921:
	LDA $05F4
	ASL A
	TAY
	LDA TitleScreen_Sub15_Data4,Y
	CMP Scroll_X
	BNE loc_24_B951
	LDA TitleScreen_Sub15_Data5,Y
	CMP Scroll_XHi
	BNE loc_24_B951
	INC $05F4
	LDA TitleScreen_Sub15_Data2
	STA $05F1
	LDA TitleScreen_Sub15_Data3
	STA $05F2
	LDA #$00
	STA $05F3
	TYA
	LSR A
	TAY
	LDA TitleScreen_Sub15_Data1,Y
	STA $05F0
loc_24_B951:
	LDA #$00
	STA $5B
	JSR Title_ScrollDraw
	JMP loc_24_B8B2
TitleScreen_Sub15_Sub1:
	LDA #$E1
	JSR Title_SpawnObject
	LDA Scroll_X
	CLC
	ADC #$FF
	STA $91,X
	LDA Scroll_XHi
	ADC #$00
	STA $76,X
	LDA #$40
	STA $A3,X
	LDA #$01
	STA $88,X
	RTS
TitleScreen_Sub15_Sub2:
	LDA #$09
	JSR Title_SpawnObject
	LDA Scroll_X
	CLC
	ADC #$70
	STA $91,X
	LDA Scroll_XHi
	ADC #$00
	STA $76,X
	LDA #$90
	STA $A3,X
	LDA #$00
	STA $88,X
	LDA #$0E
	STA $9A,X
	LDA #$5E
	STA $5E
	JSR Title_SetPPUString
	LDA #$80
	STA $05F7
	RTS
Title_SpawnObject:
	LDX #$00
	STA $0657,X
	LDA #<Object_ClearVars
	STA FarCall_Target
	LDA #>Object_ClearVars
	STA FarCall_Target+1
	LDA #.bank(Object_ClearVars)
	JSR FarCall_MapC000
	LDA #$02
	STA $0647,X
	RTS
loc_24_B9B9:
	LDA $9A
	CMP #$0F
	BNE loc_24_B9FF
	LDA #$80
	STA $05D3
	LDA #$92
	STA CHRBank_Regs+1
	LDA $05F7
	BNE loc_24_B9E5
	LDA a:Pad_Pressed
	ORA a:Pad_Pressed+1
	AND #$90
	BEQ loc_24_B9FF
	LDA #$01
	STA $073A
	LDA #$09
	STA $0787
	JMP loc_24_B24E
loc_24_B9E5:
	DEC $05F7
	AND #$1F
	BNE loc_24_B9FF
	LDA $05F7
	LSR A
	LSR A
	LSR A
	LSR A
	LSR A
	CLC
	ADC #$5F
	STA $5E
	STA $0110
	JSR Title_SetPPUString
loc_24_B9FF:
	JMP loc_24_B8B2
	.res 1534, $FF
