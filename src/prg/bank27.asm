; Bank 27 ($1B), mapped at $A000-$BFFF
; ROM file offset $36010

.segment "PRG27"

MapTitleScreenBanks_Sub1:
	LDA $0711
	BEQ loc_27_A008
	DEC $0711
loc_27_A008:
	JSR Sprites_HideAll
	JMP loc_27_A00E
loc_27_A00E:
	LDA Map_State
	JSR JumpTable_Dispatch
MapTitleScreenBanks_Sub1_Table1:
	.word loc_27_A01C
	.word loc_27_A043
	.word loc_27_A094
	.word loc_27_A0F5
loc_27_A01C:
	LDA #$80
	STA $0711
	STA Player_Y
	LDY #$14
loc_27_A025:
	STA $799A,Y
	DEY
	BNE loc_27_A025
	LDA #$92
	STA CHRBank_Regs+1
	LDA #$1E
	STA $0711
	INC Map_State
	LDA $0787
	BNE loc_27_A042
	LDA #$F0
	STA Music_Request
loc_27_A042:
	RTS
loc_27_A043:
	LDA Music_Current
	BNE loc_27_A050
	LDA #$1E
	STA $0711
	INC Map_State
loc_27_A050:
	LDA $0787
	BEQ loc_27_A073
	LDA Pad_PressedNow
	AND #$90
	BEQ loc_27_A073
	LDA #$80
	STA Music_RequestB
	LDA #<Palette_ApplyWait
	STA FarCall_Target
	LDA #>Palette_ApplyWait
	STA FarCall_Target+1
	LDA #.bank(Palette_ApplyWait)
	JSR FarCall_MapA000
	INC Map_State
	JMP loc_27_A0A7
loc_27_A073:
	RTS
MapTitleScreenBanks_Sub1_Data1:
	.byte $0F, $0F, $30, $3C, $0F, $10, $35, $30, $0F, $00, $10, $30, $0F, $1B, $2C, $3C
	.byte $0F, $30, $16, $0F, $0F, $16, $25, $30, $0F, $30, $21, $0F, $0F, $30, $27, $0F
loc_27_A094:
	LDA $0711
	BEQ loc_27_A09F
	LSR A
	BNE loc_27_A0D2
	JMP loc_27_B9A4
loc_27_A09F:
	JSR MapTitleScreenBanks_Sub1_Sub4
	LDA $0402
	BNE loc_27_A0D2
loc_27_A0A7:
	LDA #$5E
	STA CHRBank_Regs+1
	LDY #$1F
loc_27_A0AE:
	LDA MapTitleScreenBanks_Sub1_Data1,Y
	STA $7C43,Y
	DEY
	BPL loc_27_A0AE
	JSR MapTitleScreenBanks_Sub1_Sub2
	LDA #$18
	STA Scroll_Y
	LDA #$01
	STA $0535
	LDA #$24
	LDY $0787
	BEQ loc_27_A0CC
	LDA #$D0
loc_27_A0CC:
	STA Music_Request
	INC Map_State
loc_27_A0D2:
	RTS
MapTitleScreenBanks_Sub1_Data2:
	.byte $83, $87, $89, $A3, $A7
MapTitleScreenBanks_Sub1_Data3:
	.byte $A9, $78, $83, $01, $38, $68, $97, $01, $38, $78, $81, $01, $30, $78, $85, $01
	.byte $40, $88, $91, $01, $30, $88, $93, $01, $38, $88, $95, $01, $40
loc_27_A0F5:
	LDA #$05
	STA CHRBank_Regs+3
	LDA #$7F
	STA CHRBank_Regs+4
	LDA #$00
	STA Temp_00
	LDA World_Current
	CMP #$06
	BNE loc_27_A10E
	LDA #$20
	STA Temp_00
loc_27_A10E:
	LDY #$1C
loc_27_A110:
	LDA MapTitleScreenBanks_Sub1_Data3,Y
	STA Sprite_RAM+159,Y
	TYA
	AND #$03
	CMP #$02
	BNE loc_27_A126
	LDA Sprite_RAM+159,Y
	CLC
	ADC Temp_00
	STA Sprite_RAM+159,Y
loc_27_A126:
	DEY
	BNE loc_27_A110
	JSR MapTitleScreenBanks_Sub1_Sub3
	LDA $0402
	BNE loc_27_A19F
	LDA $0711
	BEQ loc_27_A139
	JSR MapTitleScreenBanks_Sub1_Sub1
loc_27_A139:
	LDA Pad_PressedNow
	BPL loc_27_A182
	LDA #<Map_UpdateFromBank12
	STA FarCall_Target
	LDA #>Map_UpdateFromBank12
	STA FarCall_Target+1
	LDA #.bank(Map_UpdateFromBank12)
	JSR FarCall_MapC000
	LDY $0787
	BEQ loc_27_A17B
	LDA #$80
	STA Music_RequestB
	LDA #<Palette_ApplyWait
	STA FarCall_Target
	LDA #>Palette_ApplyWait
	STA FarCall_Target+1
	LDA #.bank(Palette_ApplyWait)
	JSR FarCall_MapA000
	LDA #<Map_RefreshAll
	STA FarCall_Target
	LDA #>Map_RefreshAll
	STA FarCall_Target+1
	LDA #$0C
	JSR FarCall_MapA000
	LDA #$01
	STA $7DD8
	JSR MapState_Copy
	LDA #$00
	STA $7957
loc_27_A17B:
	INC Level_ExitRequest
	LDA #$00
	STA Map_State
loc_27_A182:
	LDY #$01
	LDA Frame_Counter
	AND #$38
	BEQ loc_27_A18F
	LSR A
	LSR A
	AND #$02
	TAY
loc_27_A18F:
	LDA World_Current
	CMP #$06
	BNE loc_27_A199
	INY
	INY
	INY
loc_27_A199:
	LDA MapTitleScreenBanks_Sub1_Data2,Y
	STA Sprite_RAM+161
loc_27_A19F:
	RTS
Story_BlinkColors:
	.byte $0F, $16
MapTitleScreenBanks_Sub1_Sub1:
	LDA $0711
	LSR A
	AND #$01
	TAY
	LDA Story_BlinkColors,Y
	LDY PPU_BufferLen
	STA PPU_Buffer+3,Y
	LDA #$3F
	STA PPU_Buffer,Y
	LDA #$10
	STA PPU_Buffer+1,Y
	LDA #$01
	STA PPU_Buffer+2,Y
	LSR A
	STA PPU_Buffer+4,Y
	INY
	INY
	INY
	INY
	STY PPU_BufferLen
	RTS
	.byte $15, $0E, $07, $00
Story_TextPtrs:
	.word Story_Text0
	.word Story_Text1
	.word Story_Text2
	.word Story_Text3
	.word Story_Text4
	.word Story_Text5
	.word Story_Text6
	.word Story_Text7
	.word Story_Text0
Story_TextPtrs9:
	.word Story_Text9
	.word Story_Text10
Story_Text0:
	.byte $C1, $D4, $CC, $CD, $D8, $DD, $D6, $FE, $D0, $D5, $CD, $D4, $CB, $FE, $CD, $D7
	.byte $D4, $D8, $CB, $00, $CF, $D8, $D2, $CD, $DE, $CB, $D8, $DE, $CE, $CC, $FE, $D3
	.byte $D4, $D5, $D4, $D0, $CD, $FE, $DE, $D5, $00, $B1, $DE, $81, $CC, $D4, $CB, $9A
	.byte $FE, $DE, $CE, $CB, $FE, $D7, $D4, $CB, $DE, $D4, $CC, $00, $D3, $CB, $D4, $D0
	.byte $DC, $FE, $DE, $D5, $FE, $D0, $FE, $CC, $CD, $D0, $D8, $CB, $81, $D0, $8C, $FE
	.byte $00, $DB, $D4, $D0, $D3, $D8, $DD, $D6, $FE, $CD, $DE, $FE, $D0, $FE, $81, $DE
	.byte $CB, $DB, $D3, $E9, $00, $00, $C4, $DF, $DE, $DD, $FE, $D0, $81, $D0, $DA, $D4
	.byte $DD, $D8, $DD, $D6, $9A, $00, $CD, $D7, $D4, $8C, $FE, $81, $D4, $DD, $CD, $FE
	.byte $CD, $DE, $FE, $D0, $FE, $D2, $D0, $CF, $D4, $00, $DD, $D4, $D0, $CB, $D1, $8C
	.byte $FE, $D0, $DD, $D3, $9A, $FE, $CD, $DE, $FE, $CD, $D7, $D4, $D8, $CB, $00, $CC
	.byte $CE, $CB, $DF, $CB, $D8, $CC, $D4, $9A, $FE, $CC, $D0, $81, $00, $D4, $88, $D0
	.byte $D2, $CD, $DB, $8C, $FE, $81, $D7, $D0, $CD, $FE, $CD, $D7, $D4, $8C, $00, $D7
	.byte $D0, $D3, $FE, $CC, $D4, $D4, $DD, $FE, $D8, $DD, $FE, $CD, $D7, $D4, $D8, $CB
	.byte $00, $D3, $CB, $D4, $D0, $DC, $CC, $E9, $E9, $E9, $00, $FF
Story_Text1:
	.byte $B0, $D5, $CD, $D4, $CB, $FE, $D3, $D4, $D5, $D4, $D0, $CD, $D8, $DD, $D6, $FE
	.byte $CD, $D7, $D4, $00, $D4, $CF, $D8, $DB, $FE, $BA, $D8, $DD, $D6, $FE, $C6, $D0
	.byte $CB, $CD, $9A, $FE, $DE, $CE, $CB, $00, $D7, $D4, $CB, $DE, $D4, $CC, $FE, $D6
	.byte $CB, $DE, $CE, $DD, $D3, $FE, $CD, $D7, $D4, $00, $D0, $D8, $CB, $CC, $D7, $D8
	.byte $DF, $FE, $CD, $DE, $FE, $D5, $D8, $DD, $D3, $FE, $CD, $D7, $D4, $8C, $00, $D0
	.byte $CB, $D4, $FE, $D0, $CD, $FE, $CD, $D7, $D4, $FE, $D5, $DE, $DE, $CD, $FE, $DE
	.byte $D5, $FE, $D0, $00, $D3, $D0, $CB, $DA, $FE, $D5, $DE, $CB, $D4, $CC, $CD, $FE
	.byte $D2, $D0, $DB, $DB, $D4, $D3, $00, $B1, $DE, $DE, $AB, $CC, $FE, $C6, $DE, $DE
	.byte $D3, $CC, $E9, $00, $00, $B7, $DE, $DF, $D4, $D5, $CE, $DB, $DB, $8C, $FE, $DE
	.byte $CE, $CB, $FE, $D7, $D4, $CB, $DE, $D4, $CC, $00, $81, $D8, $DB, $DB, $FE, $CB
	.byte $D4, $DC, $D4, $DC, $D1, $D4, $CB, $00, $CD, $D7, $D0, $CD, $FE, $B1, $DE, $DE
	.byte $CC, $FE, $D3, $DE, $FE, $DD, $DE, $CD, $00, $D5, $D4, $D0, $CB, $FE, $D0, $DD
	.byte $8C, $CD, $D7, $D8, $DD, $D6, $FE, $D8, $DD, $00, $CD, $D7, $D4, $FE, $D3, $D0
	.byte $CB, $DA, $E9, $E9, $E9, $00, $FF
Story_Text2:
	.byte $B1, $DE, $81, $CC, $D4, $CB, $FE, $B9, $CB, $E9, $AB, $CC, $FE, $B1, $DE, $DE
	.byte $DC, $D4, $CB, $00, $81, $D4, $D0, $DF, $DE, $DD, $FE, $81, $D0, $CC, $FE, $DD
	.byte $DE, $FE, $DC, $D0, $CD, $D2, $D7, $00, $D5, $DE, $CB, $FE, $DE, $CE, $CB, $FE
	.byte $D7, $D4, $CB, $DE, $D4, $CC, $EA, $FE, $C3, $D7, $D4, $8C, $00, $D7, $D0, $CF
	.byte $D4, $FE, $DD, $DE, $81, $FE, $DB, $D0, $DD, $D3, $D4, $D3, $FE, $D8, $DD, $FE
	.byte $D0, $00, $DB, $D0, $DD, $D3, $FE, $81, $D7, $D4, $CB, $D4, $FE, $D3, $D8, $DD
	.byte $DE, $CC, $D0, $CE, $CB, $CC, $00, $CC, $CD, $D8, $DB, $DB, $FE, $CB, $DE, $D0
	.byte $DC, $E9, $00, $00, $C6, $D7, $D8, $DB, $D4, $FE, $DC, $D0, $DD, $8C, $FE, $D7
	.byte $D4, $CB, $D4, $FE, $D0, $CB, $D4, $00, $D5, $DE, $D4, $CC, $9A, $FE, $DE, $CE
	.byte $CB, $FE, $D7, $D4, $CB, $DE, $D4, $CC, $FE, $DC, $D0, $8C, $00, $CC, $D4, $D4
	.byte $DA, $FE, $CD, $D7, $D4, $FE, $D0, $D8, $D3, $FE, $DE, $D5, $00, $DE, $DD, $D4
	.byte $FE, $D3, $D8, $DD, $DE, $CC, $D0, $CE, $CB, $00, $DD, $D0, $DC, $D4, $D3, $FE
	.byte $C8, $DE, $CC, $D7, $D8, $EA, $00, $FF
Story_Text3:
	.byte $BE, $CE, $CB, $FE, $D7, $D4, $CB, $DE, $D4, $CC, $FE, $D7, $D0, $CF, $D4, $FE
	.byte $C8, $DE, $CC, $D7, $D8, $00, $CD, $DE, $FE, $CD, $D7, $D0, $DD, $DA, $FE, $D5
	.byte $DE, $CB, $FE, $CD, $D7, $D4, $FE, $D7, $D4, $DB, $DF, $00, $D8, $DD, $FE, $D5
	.byte $D8, $D6, $D7, $CD, $D8, $DD, $D6, $FE, $D0, $D6, $D0, $D8, $DD, $CC, $CD, $00
	.byte $B1, $DE, $81, $CC, $D4, $CB, $FE, $B9, $CB, $E9, $FE, $B1, $D8, $D3, $D3, $D8
	.byte $DD, $D6, $00, $D5, $D0, $CB, $D4, $81, $D4, $DB, $DB, $FE, $CD, $DE, $FE, $C8
	.byte $DE, $CC, $D7, $D8, $9A, $00, $DE, $CE, $CB, $FE, $D7, $D4, $CB, $DE, $D4, $CC
	.byte $FE, $DD, $DE, $81, $FE, $D5, $D8, $DD, $D3, $00, $CD, $D7, $D4, $DC, $CC, $D4
	.byte $DB, $CF, $D4, $CC, $FE, $D8, $DD, $FE, $D0, $DD, $FE, $D0, $CB, $D8, $D3, $00
	.byte $D3, $D4, $CC, $D4, $CB, $CD, $FE, $D5, $D8, $DB, $DB, $D4, $D3, $FE, $81, $D8
	.byte $CD, $D7, $00, $D0, $DD, $D2, $D8, $D4, $DD, $CD, $FE, $CB, $CE, $D8, $DD, $CC
	.byte $E9, $00, $00, $C3, $D7, $D4, $8C, $FE, $DC, $CE, $CC, $CD, $FE, $CB, $D4, $DC
	.byte $D0, $D8, $DD, $00, $D0, $DB, $D4, $CB, $CD, $FE, $D5, $DE, $CB, $FE, $D3, $D0
	.byte $DD, $D6, $D4, $CB, $00, $D5, $CB, $DE, $DC, $FE, $CD, $D7, $D4, $FE, $CC, $DA
	.byte $8C, $E9, $E9, $00, $FF
Story_Text4:
	.byte $B7, $D0, $CF, $D8, $DD, $D6, $FE, $CC, $CE, $D2, $D2, $D4, $CC, $CC, $D5, $CE
	.byte $DB, $DB, $8C, $00, $D3, $D4, $D5, $D4, $D0, $CD, $D4, $D3, $FE, $D6, $CE, $D0
	.byte $CB, $D3, $D8, $D0, $DD, $CC, $00, $DE, $D5, $FE, $CD, $D7, $D4, $FE, $D3, $D4
	.byte $CC, $D4, $CB, $CD, $FE, $BA, $D8, $DD, $D6, $00, $C3, $DE, $CD, $DE, $DC, $D4
	.byte $CC, $CE, $FE, $D0, $DD, $D3, $FE, $CD, $D7, $D4, $00, $CC, $D0, $DD, $D3, $FE
	.byte $CC, $D4, $CB, $DF, $D4, $DD, $CD, $FE, $B2, $DB, $8C, $D3, $D4, $9A, $00, $DE
	.byte $CE, $CB, $FE, $D7, $D4, $CB, $DE, $D4, $CC, $FE, $D7, $D0, $CF, $D4, $00, $D5
	.byte $DE, $DB, $DB, $DE, $81, $D4, $D3, $FE, $B1, $DE, $81, $CC, $D4, $CB, $FE, $B9
	.byte $CB, $E9, $00, $CD, $DE, $FE, $B8, $CC, $DB, $D4, $FE, $B3, $D4, $DB, $D5, $D8
	.byte $DD, $DE, $E9, $00, $00, $C1, $CE, $DC, $DE, $CB, $FE, $D7, $D0, $CC, $FE, $D8
	.byte $CD, $9A, $00, $B1, $DE, $81, $CC, $D4, $CB, $FE, $B9, $CB, $E9, $00, $D7, $D0
	.byte $CC, $FE, $D1, $CE, $D8, $DB, $CD, $FE, $D0, $00, $CB, $DE, $D2, $DA, $D4, $CD
	.byte $FE, $D7, $D4, $CB, $D4, $00, $CC, $DE, $DC, $D4, $81, $D7, $D4, $CB, $D4, $E9
	.byte $00, $FF
Story_Text5:
	.byte $BE, $CE, $CB, $FE, $D7, $D4, $CB, $DE, $D4, $CC, $FE, $D3, $D8, $CC, $D2, $DE
	.byte $CF, $D4, $CB, $00, $CD, $D7, $D4, $DC, $CC, $D4, $DB, $CF, $D4, $CC, $FE, $DE
	.byte $DD, $FE, $D0, $00, $DC, $D0, $CC, $CC, $D8, $CF, $D4, $FE, $CB, $DE, $D2, $DA
	.byte $D4, $CD, $FE, $D0, $D1, $DE, $CE, $CD, $00, $CD, $DE, $FE, $DB, $D0, $CE, $DD
	.byte $D2, $D7, $EA, $FE, $C6, $D0, $CC, $FE, $CD, $D7, $D8, $CC, $00, $CC, $DE, $DC
	.byte $D4, $FE, $DA, $D8, $DD, $D3, $FE, $DE, $D5, $FE, $CD, $CB, $D0, $DF, $EB, $EA
	.byte $00, $00, $B0, $D5, $CD, $D4, $CB, $FE, $D8, $CD, $FE, $CB, $CE, $DC, $D1, $DB
	.byte $D4, $CC, $FE, $CD, $DE, $00, $DB, $D8, $D5, $D4, $9A, $FE, $D8, $CD, $FE, $D2
	.byte $CB, $D0, $CC, $D7, $FE, $DB, $D0, $DD, $D3, $CC, $00, $DE, $DD, $FE, $D0, $FE
	.byte $DD, $D4, $D0, $CB, $D1, $8C, $FE, $DF, $DB, $D0, $DD, $D4, $CD, $E9, $00, $00
	.byte $BE, $CE, $CB, $FE, $D7, $D4, $CB, $DE, $D4, $CC, $FE, $D0, $CB, $D4, $00, $DD
	.byte $DE, $81, $FE, $D8, $DD, $FE, $CD, $D7, $D4, $00, $D6, $CB, $D4, $D0, $CD, $D4
	.byte $CB, $FE, $D6, $D0, $DB, $D0, $88, $8C, $E9, $00, $00, $FF
Story_Text6:
	.byte $C3, $D7, $D4, $8C, $FE, $DA, $D8, $D3, $DD, $D0, $DF, $DF, $D4, $D3, $FE, $8C
	.byte $DE, $CE, $CB, $00, $CC, $DF, $D4, $D2, $D8, $D0, $DB, $FE, $DE, $DD, $D4, $FE
	.byte $81, $D7, $D8, $DB, $D4, $00, $8C, $DE, $CE, $FE, $81, $D4, $CB, $D4, $FE, $CD
	.byte $CB, $D0, $CF, $D4, $CB, $CC, $D8, $DD, $D6, $00, $CD, $D7, $D4, $FE, $B6, $D0
	.byte $DB, $D0, $88, $D8, $D4, $CC, $E9, $FE, $C2, $D7, $D4, $FE, $D8, $CC, $00, $D0
	.byte $CD, $FE, $B1, $DE, $81, $CC, $D4, $CB, $AB, $CC, $FE, $B6, $D0, $DB, $D0, $88
	.byte $8C, $00, $D8, $DD, $FE, $CD, $D7, $D4, $FE, $D2, $D4, $DD, $CD, $D4, $CB, $FE
	.byte $DE, $D5, $FE, $CD, $D7, $D4, $00, $C4, $DD, $D8, $CF, $D4, $CB, $CC, $D4, $EA
	.byte $FE, $B8, $FE, $81, $D8, $DB, $DB, $00, $CD, $D0, $DA, $D4, $FE, $8C, $DE, $CE
	.byte $FE, $CD, $D7, $D4, $CB, $D4, $FE, $D8, $DD, $FE, $DC, $8C, $00, $CC, $CD, $D0
	.byte $CB, $FE, $CC, $D7, $D8, $DF, $E9, $00, $00, $B6, $DE, $FE, $D5, $DE, $CB, $CD
	.byte $D7, $9A, $00, $D7, $D4, $CB, $DE, $D4, $CC, $EA, $00, $FF
Story_Text7:
	.byte $B2, $DE, $DD, $D6, $CB, $D0, $CD, $CE, $DB, $D0, $CD, $D8, $DE, $DD, $CC, $9A
	.byte $00, $D7, $D4, $CB, $DE, $D4, $CC, $EA, $FE, $C8, $DE, $CE, $FE, $D7, $D0, $CF
	.byte $D4, $00, $D3, $D4, $D5, $D4, $D0, $CD, $D4, $D3, $FE, $B1, $DE, $81, $CC, $D4
	.byte $CB, $FE, $D0, $DD, $D3, $00, $CB, $D4, $CC, $CD, $DE, $CB, $D4, $D3, $FE, $DF
	.byte $D4, $D0, $D2, $D4, $FE, $CD, $DE, $00, $CD, $D7, $D4, $FE, $BA, $D8, $DD, $D6
	.byte $D3, $DE, $DC, $EA, $00, $00, $B7, $DE, $81, $D4, $CF, $D4, $CB, $9A, $FE, $D2
	.byte $DE, $DC, $D4, $CD, $CC, $00, $D5, $CB, $DE, $DC, $FE, $CD, $D7, $D4, $FE, $D6
	.byte $CB, $D4, $D0, $CD, $D4, $CB, $00, $B6, $D0, $DB, $D0, $88, $8C, $FE, $D7, $D0
	.byte $CF, $D4, $FE, $CC, $D7, $DE, $81, $DD, $00, $CE, $DF, $9A, $FE, $D2, $D0, $CE
	.byte $CC, $D8, $DD, $D6, $00, $CC, $CD, $CB, $D0, $DD, $D6, $D4, $FE, $D4, $D5, $D5
	.byte $D4, $D2, $CD, $CC, $00, $D8, $DD, $FE, $CC, $DE, $DC, $D4, $FE, $D0, $CB, $D4
	.byte $D0, $CC, $E9, $E9, $E9, $00, $FF
Story_Text9:
	.byte $B2, $DE, $DD, $D6, $CB, $D0, $CD, $CE, $DB, $D0, $CD, $D8, $DE, $DD, $CC, $EA
	.byte $00, $C8, $DE, $CE, $FE, $D3, $D4, $D5, $D4, $D0, $CD, $D4, $D3, $FE, $B2, $DE
	.byte $CE, $DD, $CD, $00, $B1, $DB, $D4, $D2, $DA, $FE, $D8, $DD, $FE, $C6, $DE, $CB
	.byte $DB, $D3, $FE, $C9, $D4, $CB, $DE, $EA, $00, $00, $B7, $DE, $81, $D4, $CF, $D4
	.byte $CB, $9A, $FE, $CC, $D4, $D4, $DC, $CC, $FE, $8C, $DE, $CE, $00, $DC, $D8, $CC
	.byte $CC, $D4, $D3, $FE, $D0, $FE, $D5, $D4, $81, $FE, $C2, $CD, $D0, $CB, $00, $B2
	.byte $DE, $D8, $DD, $CC, $FE, $D5, $DE, $CB, $FE, $D5, $CE, $DB, $DB, $00, $D2, $DE
	.byte $DC, $DF, $DB, $D4, $CD, $D8, $DE, $DD, $E9, $E9, $E9, $00, $FF
Story_Text10:
	.byte $B2, $DE, $DD, $D6, $CB, $D0, $CD, $CE, $DB, $D0, $CD, $D8, $DE, $DD, $CC, $EA
	.byte $00, $C8, $DE, $CE, $FE, $D3, $D4, $D5, $D4, $D0, $CD, $D4, $D3, $FE, $B2, $DE
	.byte $CE, $DD, $CD, $00, $B1, $DB, $D4, $D2, $DA, $FE, $D8, $DD, $FE, $C6, $DE, $CB
	.byte $DB, $D3, $FE, $C9, $D4, $CB, $DE, $00, $D0, $DD, $D3, $FE, $D6, $DE, $CD, $FE
	.byte $D4, $CF, $D4, $CB, $8C, $FE, $C2, $CD, $D0, $CB, $00, $B2, $DE, $D8, $DD, $FE
	.byte $D8, $DD, $FE, $CD, $D7, $D4, $FE, $D6, $D0, $DC, $D4, $EA, $00, $00, $C8, $DE
	.byte $CE, $FE, $D0, $CB, $D4, $FE, $D0, $FE, $C2, $CE, $DF, $D4, $CB, $00, $BF, $DB
	.byte $D0, $8C, $D4, $CB, $EA, $00, $00, $FF
Story_LineAddrLo:
	.byte $AA, $8A, $6A, $4A, $2A, $06, $E6, $C6, $A6, $86, $66, $46, $26, $06
Story_LineAddrHi:
	.byte $22, $22, $22, $22, $22, $22, $21, $21, $21, $21, $21, $21, $21, $21
Text_WorldClear:
	.byte $C6, $DE, $CB, $DB, $D3, $FE, $F0, $FE, $B2, $DB, $D4, $D0, $CB, $EA, $FF
Text_TheEnd:
	.byte $C3, $B7, $B4, $FE, $B4, $BD, $B3, $FF
MapTitleScreenBanks_Sub2:
	LDA World_Current
	ASL A
	TAX
	LDA $0787
	BNE loc_27_A98E
	CPX #$12
	BNE loc_27_A9B0
loc_27_A98E:
	TXA
	PHA
	LDA #<Map_RefreshTiles
	STA FarCall_Target
	LDA #>Map_RefreshTiles
	STA FarCall_Target+1
	LDA #$0C
	JSR FarCall_MapA000
	PLA
	TAX
	LDA $7C1B
	CMP #$01
	BNE loc_27_A9B0
	LDA $045F
	CMP $0460
	BNE loc_27_A9B0
	LDX #$14
loc_27_A9B0:
	LDA Story_TextPtrs,X
	STA Temp_00
	LDA Story_TextPtrs+1,X
	STA Temp_01
	LDY #$00
	LDX #$0D
loc_27_A9BE:
	LDA Story_LineAddrLo,X
	STA Temp_03
loc_27_A9C3:
	LDA PPUSTATUS
	LDA Story_LineAddrHi,X
	STA PPUADDR
	LDA Temp_03
	STA PPUADDR
	LDA (Temp_00),Y
	INY
	CMP #$00
	BEQ loc_27_A9E3
	CMP #$FF
	BEQ loc_27_A9E6
	STA PPUDATA
	INC Temp_03
	BNE loc_27_A9C3
loc_27_A9E3:
	DEX
	BPL loc_27_A9BE
loc_27_A9E6:
	LDA World_Current
	CMP #$09
	BNE loc_27_A9F7
	LDA Temp_00
	CMP Story_TextPtrs9
	BNE loc_27_A9F7
	JSR MapTitleScreenBanks_Sub2_Sub1
loc_27_A9F7:
	LDY #$00
	LDA $0787
	BEQ loc_27_AA0C
	LDA #<Text_TheEnd
	STA Temp_00
	LDA #>Text_TheEnd
	STA Temp_01
	LDA #$CC
	STA Temp_03
	BNE loc_27_AA18
loc_27_AA0C:
	LDA #<Text_WorldClear
	STA Temp_00
	LDA #>Text_WorldClear
	STA Temp_01
	LDA #$C9
	STA Temp_03
loc_27_AA18:
	LDA PPUSTATUS
	LDA #$29
	STA PPUADDR
	LDA Temp_03
	STA PPUADDR
	LDA (Temp_00),Y
	INY
	CMP #$F0
	BNE loc_27_AA3C
	LDA World_Current
	CMP #$09
	BNE loc_27_AA37
	LDA #$F0
	BNE loc_27_AA40
loc_27_AA37:
	CLC
	ADC #$F1
	BNE loc_27_AA40
loc_27_AA3C:
	CMP #$FF
	BEQ loc_27_AA47
loc_27_AA40:
	STA PPUDATA
	INC Temp_03
	BNE loc_27_AA18
loc_27_AA47:
	RTS
MapTitleScreenBanks_Sub2_Sub1:
	LDX #$00
	LDA Story_LineAddrHi,X
	STA PPUADDR
	LDA Story_LineAddrLo,X
	STA PPUADDR
	LDA #$7B
	STA PPUDATA
	LDA #$FE
	STA PPUDATA
	LDA $7C1B
	STA Temp_01
	LDA $045F
	STA Temp_00
	JSR MapTitleScreenBanks_Sub2_Sub1_Sub1
	LDA #$FE
	STA PPUDATA
	LDA #$7A
	STA PPUDATA
	LDA #$FE
	STA PPUDATA
	LDA #$01
	STA Temp_01
	LDA $0460
	STA Temp_00
	JSR MapTitleScreenBanks_Sub2_Sub1_Sub1
	RTS
; Decimal place values (three-byte numbers) for turning a number into digits.
Number_PlaceValuesHi:
	.byte $00, $00, $00
Number_PlaceValues:
	.byte $01, $0A, $64, $0F, $42, $3F
MapTitleScreenBanks_Sub2_Sub1_Sub1:
	LDX #$02
loc_27_AA94:
	LDA Temp_00
	SEC
	SBC Number_PlaceValues,X
	STA Temp_00
	LDA Temp_01
	SBC Number_PlaceValuesHi,X
	STA Temp_01
	BCC loc_27_AAAB
	INC $0683
	JMP loc_27_AA94
loc_27_AAAB:
	LDA Temp_00
	CLC
	ADC Number_PlaceValues,X
	STA Temp_00
	LDA Temp_01
	ADC Number_PlaceValuesHi,X
	STA Temp_01
	LDA $0683
	CLC
	ADC #$70
	STA PPUDATA
	LDA #$00
	STA $0683
	INY
	DEX
	BPL loc_27_AA94
	RTS
Palettes_TS0:
	.byte $0F, $0F, $30, $3C, $0F, $36, $27, $37, $0F, $21, $2A, $37, $0F, $30, $16, $37
	.byte $0F, $0F, $30, $3C, $0F, $36, $27, $2A, $0F, $12, $1A, $2A, $0F, $30, $16, $2A
	.byte $0F, $0F, $30, $3C, $0F, $36, $27, $21, $0F, $21, $10, $37, $0F, $21, $10, $37
	.byte $0F, $0F, $30, $3C, $0F, $36, $27, $3A, $0F, $12, $2A, $3A, $0F, $30, $16, $3A
	.byte $0F, $0F, $30, $3C, $0F, $36, $27, $28, $0F, $12, $2A, $28, $0F, $30, $16, $28
	.byte $0F, $0F, $30, $3C, $0F, $36, $27, $37, $0F, $21, $2A, $37, $0F, $30, $16, $37
	.byte $0F, $0F, $30, $3C, $0F, $36, $19, $2A, $0F, $12, $1A, $2A, $0F, $30, $07, $16
	.byte $0F, $0F, $30, $3C, $0F, $36, $27, $17, $0F, $06, $27, $17, $0F, $35, $25, $17
	.byte $FF, $16, $36, $0F, $FF, $30, $16, $0F, $FF, $17, $27, $0F, $FF, $30, $16, $0F
	.byte $FF, $16, $36, $0F, $FF, $30, $1A, $0F, $FF, $17, $27, $0F, $FF, $30, $16, $0F
	.byte $FF, $16, $36, $0F, $FF, $30, $27, $0F, $FF, $17, $27, $0F, $FF, $30, $16, $0F
	.byte $0F, $0F, $30, $3C, $0F, $27, $17, $00, $0F, $02, $27, $00, $0F, $30, $16, $00
Palettes_TS1:
	.byte $3C, $0F, $30, $3C, $3C, $0F, $36, $27, $3C, $0F, $2A, $1A, $3C, $0F, $31, $21
	.byte $36, $0F, $30, $3C, $36, $0F, $36, $27, $36, $0F, $2A, $1A, $36, $0F, $31, $12
	.byte $37, $0F, $30, $3C, $37, $0F, $36, $27, $37, $0F, $2A, $1A, $37, $0F, $31, $12
	.byte $3B, $0F, $30, $3C, $3B, $0F, $36, $27, $3B, $0F, $2A, $1A, $3B, $0F, $31, $21
	.byte $21, $0F, $30, $3C, $21, $0F, $36, $27, $21, $0F, $2A, $1A, $21, $0F, $31, $12
	.byte $0F, $0F, $30, $3C, $0F, $0F, $36, $27, $0F, $30, $0F, $0F, $0F, $01, $31, $12
	.byte $0F, $0F, $30, $3C, $0F, $0F, $21, $12, $0F, $0F, $2A, $1A, $0F, $0F, $2C, $1C
	.byte $0F, $0F, $30, $3C, $0F, $06, $36, $27, $0F, $0B, $2A, $1A, $0F, $0F, $10, $00
	.byte $FF, $16, $36, $0F, $FF, $0F, $30, $16, $FF, $0F, $30, $2A, $FF, $0F, $36, $27
	.byte $FF, $16, $36, $0C, $FF, $0C, $30, $16, $FF, $0C, $30, $2A, $FF, $0C, $36, $27
	.byte $FF, $16, $36, $0C, $FF, $0C, $30, $06, $FF, $0C, $30, $0A, $FF, $0C, $21, $11
	.byte $FF, $16, $36, $0F, $FF, $1A, $27, $0F, $FF, $30, $36, $0F, $FF, $16, $30, $0F
Palettes_TS2:
	.byte $0F, $0F, $30, $3C, $0F, $07, $36, $27, $0F, $00, $30, $10, $0F, $0C, $3C, $2C
	.byte $0F, $0F, $30, $3C, $0F, $07, $36, $27, $0F, $00, $30, $10, $0F, $07, $36, $27
	.byte $0F, $0F, $30, $3C, $0F, $07, $36, $27, $0F, $00, $30, $10, $0F, $1B, $3B, $2B
	.byte $0F, $0F, $30, $3C, $0F, $07, $36, $27, $0F, $0B, $3B, $1B, $0F, $02, $21, $12
	.byte $0F, $0F, $30, $3C, $0F, $07, $36, $27, $0F, $06, $27, $16, $0F, $00, $30, $10
	.byte $0F, $0F, $30, $3C, $0F, $16, $2C, $27, $0F, $00, $10, $30, $0F, $0F, $30, $0F
	.byte $0F, $0F, $30, $3C, $0F, $07, $30, $27, $0F, $30, $0F, $0F, $0F, $30, $0F, $0F
	.byte $0F, $0F, $30, $3C, $0F, $0F, $06, $07, $0F, $0F, $07, $08, $0F, $0F, $00, $0F
	.byte $FF, $16, $27, $0C, $FF, $06, $30, $16, $FF, $0F, $30, $2C, $FF, $07, $36, $27
	.byte $FF, $16, $36, $0F, $FF, $07, $30, $16, $FF, $0F, $36, $16, $FF, $1A, $30, $27
	.byte $FF, $16, $36, $0F, $FF, $0F, $36, $16, $FF, $0F, $30, $27, $FF, $0F, $30, $2A
	.byte $FF, $16, $36, $0F, $FF, $0F, $36, $16, $FF, $0F, $36, $10, $FF, $0F, $27, $17
Palettes_TS3:
	.byte $3C, $0F, $30, $3C, $3C, $0F, $36, $27, $3C, $0F, $2A, $1A, $3C, $0F, $2A, $12
	.byte $22, $0F, $30, $3C, $22, $0F, $36, $27, $22, $0F, $27, $17, $22, $0F, $27, $2C
	.byte $0F, $0F, $30, $3C, $0F, $06, $36, $27, $0F, $0F, $1A, $0A, $0F, $0F, $24, $14
	.byte $3C, $0F, $30, $3C, $3C, $0F, $36, $27, $3C, $0F, $27, $17, $3C, $0F, $00, $0F
	.byte $0F, $0F, $30, $3C, $0F, $06, $36, $27, $0F, $1C, $3C, $2A, $0F, $1C, $3C, $12
	.byte $0F, $0F, $30, $3C, $0F, $06, $36, $27, $0F, $06, $27, $16, $0F, $11, $31, $21
	.byte $0F, $0F, $30, $3C, $0F, $06, $36, $27, $0F, $0F, $2A, $1A, $0F, $0F, $2A, $12
	.byte $0F, $0F, $30, $3C, $0F, $06, $36, $27, $0F, $3C, $30, $2A, $0F, $3C, $30, $12
	.byte $FF, $16, $36, $0F, $FF, $0F, $30, $16, $FF, $0F, $30, $2A, $FF, $0F, $36, $27
	.byte $FF, $16, $36, $0F, $FF, $0C, $30, $16, $FF, $0C, $30, $2A, $FF, $0C, $36, $27
	.byte $FF, $16, $36, $0F, $FF, $0C, $30, $16, $FF, $0C, $39, $11, $FF, $0C, $36, $27
	.byte $FF, $16, $36, $0F, $FF, $0F, $30, $16, $FF, $0F, $30, $2A, $FF, $16, $29, $30
Palettes_TS4:
	.byte $3C, $0F, $30, $3C, $3C, $0F, $36, $27, $3C, $0F, $2A, $1A, $3C, $0F, $30, $21
	.byte $37, $0F, $30, $3C, $37, $0F, $36, $27, $37, $0F, $2B, $1A, $37, $0F, $30, $21
	.byte $02, $0F, $30, $3C, $02, $0F, $25, $24, $02, $0F, $3A, $24, $02, $0F, $26, $24
	.byte $0F, $0F, $30, $3C, $0F, $30, $0F, $0F, $0F, $30, $0F, $0F, $0F, $30, $0F, $0F
	.byte $0F, $0F, $30, $3C, $0F, $0F, $27, $17, $0F, $29, $19, $0F, $0F, $0F, $31, $21
	.byte $02, $0F, $30, $3C, $02, $0F, $23, $30, $02, $0F, $21, $30, $02, $0F, $13, $30
	.byte $21, $0F, $30, $3C, $21, $0F, $27, $17, $21, $29, $19, $0F, $21, $0F, $31, $21
	.byte $0F, $0F, $30, $3C, $0F, $0F, $27, $17, $0F, $0F, $27, $17, $0F, $0F, $25, $17
	.byte $FF, $16, $36, $0F, $FF, $0F, $30, $16, $FF, $0F, $30, $2A, $FF, $0F, $36, $27
	.byte $FF, $16, $36, $0F, $FF, $01, $30, $16, $FF, $01, $30, $2A, $F1, $0F, $36, $27
	.byte $FF, $16, $36, $0F, $FF, $1A, $27, $0F, $FF, $30, $36, $0F, $FF, $16, $30, $0F
	.byte $FF, $16, $36, $0F, $FF, $1A, $27, $0F, $FF, $30, $36, $0F, $FF, $16, $30, $0F
Palettes_TS5:
	.byte $0F, $0F, $30, $3C, $0F, $0F, $36, $27, $0F, $0F, $2A, $1B, $0F, $1C, $2C, $38
	.byte $00, $0F, $30, $3C, $00, $0F, $36, $27, $00, $0F, $2A, $1B, $00, $10, $20, $20
	.byte $08, $0F, $30, $3C, $08, $0F, $36, $27, $08, $0F, $2A, $1B, $08, $18, $28, $38
	.byte $0F, $0F, $30, $3C, $0F, $0F, $36, $27, $0F, $0F, $2A, $1B, $0F, $1C, $2C, $38
	.byte $0F, $0F, $30, $3C, $0F, $0F, $36, $27, $0F, $0F, $2A, $1B, $0F, $1C, $2C, $38
	.byte $0F, $0F, $30, $3C, $0F, $0F, $36, $27, $0F, $0F, $2A, $1B, $0F, $1C, $2C, $38
	.byte $0F, $0F, $30, $3C, $0F, $0F, $36, $27, $0F, $0F, $2A, $1B, $0F, $1C, $2C, $38
	.byte $0F, $0F, $30, $3C, $0F, $0F, $36, $27, $0F, $0F, $00, $0C, $0F, $0C, $0F, $00
	.byte $FF, $16, $36, $0F, $FF, $0F, $30, $16, $FF, $0F, $30, $2A, $FF, $0F, $36, $27
	.byte $FF, $16, $36, $0F, $FF, $1A, $27, $0F, $FF, $30, $36, $0F, $FF, $16, $30, $0F
	.byte $FF, $16, $36, $0F, $FF, $1A, $27, $0F, $FF, $30, $36, $0F, $FF, $16, $30, $0F
	.byte $FF, $16, $36, $0F, $FF, $06, $19, $28, $FF, $06, $10, $28, $FF, $16, $30, $0F
Palettes_TS6:
	.byte $12, $0F, $30, $3C, $12, $0F, $36, $27, $12, $0F, $01, $2C, $12, $0F, $25, $10
	.byte $12, $0F, $30, $3C, $12, $0F, $36, $27, $12, $0F, $01, $2C, $12, $0F, $30, $10
	.byte $12, $0F, $30, $3C, $12, $0F, $36, $27, $12, $0F, $01, $00, $12, $0F, $21, $12
	.byte $22, $0F, $30, $3C, $22, $0F, $36, $27, $22, $0F, $30, $37, $22, $0F, $25, $10
	.byte $36, $0F, $30, $3C, $36, $0F, $27, $17, $36, $0F, $2B, $1A, $36, $0F, $3C, $12
	.byte $36, $0F, $30, $3C, $36, $0F, $27, $17, $36, $0F, $2B, $1A, $36, $0F, $3C, $12
	.byte $36, $0F, $30, $3C, $36, $0F, $27, $17, $36, $0F, $2B, $1A, $36, $0F, $3C, $12
	.byte $36, $0F, $30, $3C, $36, $0F, $27, $17, $36, $0F, $2B, $1A, $36, $0F, $3C, $12
	.byte $FF, $16, $36, $0F, $FF, $0F, $30, $16, $FF, $0F, $30, $2A, $FF, $0F, $30, $27
	.byte $FF, $16, $36, $0F, $FF, $2A, $27, $0F, $FF, $17, $27, $0F, $FF, $16, $30, $0F
	.byte $FF, $16, $36, $0F, $FF, $17, $27, $36, $FF, $2A, $30, $0F, $FF, $0F, $30, $16
	.byte $FF, $16, $36, $0F, $FF, $30, $16, $0F, $FF, $2A, $3B, $0F, $FF, $17, $36, $26
Palettes_TS7:
	.byte $3C, $0F, $30, $3C, $3C, $0F, $36, $27, $3C, $0F, $30, $2A, $3C, $0F, $2A, $12
	.byte $22, $0F, $30, $3C, $22, $0F, $36, $27, $22, $0F, $30, $2A, $22, $0F, $38, $28
	.byte $0F, $0F, $30, $3C, $0F, $0F, $36, $27, $0F, $0F, $12, $02, $0F, $0F, $38, $28
	.byte $0F, $0F, $30, $3C, $0F, $0F, $36, $27, $0F, $0F, $30, $2A, $0F, $0F, $2A, $12
	.byte $00, $0F, $30, $3C, $00, $0F, $36, $27, $00, $0F, $2A, $1A, $00, $0F, $21, $12
	.byte $0F, $0F, $30, $3C, $0F, $06, $36, $27, $0F, $06, $27, $16, $0F, $07, $17, $12
	.byte $0F, $0F, $30, $3C, $0F, $06, $36, $27, $0F, $0F, $2A, $1A, $0F, $0F, $2A, $12
	.byte $0F, $0F, $30, $3C, $0F, $06, $36, $27, $0F, $3C, $30, $2A, $0F, $3C, $30, $12
	.byte $FF, $16, $36, $0F, $FF, $0F, $30, $16, $FF, $0F, $30, $2A, $FF, $0F, $36, $27
	.byte $FF, $16, $36, $0F, $FF, $0C, $30, $16, $FF, $0C, $30, $2A, $FF, $0C, $36, $27
	.byte $FF, $16, $36, $0F, $FF, $0C, $30, $16, $FF, $0C, $30, $10, $FF, $0C, $37, $27
	.byte $FF, $16, $36, $0F, $FF, $1A, $27, $0F, $FF, $30, $36, $0F, $FF, $16, $30, $0F
Palettes_TS8:
	.byte $0F, $0F, $30, $3C, $0F, $06, $36, $27, $0F, $0B, $3B, $1B, $0F, $0F, $0C, $0F
	.byte $0F, $0F, $30, $3C, $0F, $06, $36, $27, $0F, $0B, $3B, $1B, $0F, $0F, $31, $21
	.byte $0F, $0F, $30, $3C, $0F, $06, $36, $27, $0F, $00, $20, $10, $0F, $0F, $0C, $0F
	.byte $36, $0F, $30, $3C, $36, $0F, $27, $17, $36, $0F, $2B, $1A, $36, $0F, $3C, $12
	.byte $36, $0F, $30, $3C, $36, $0F, $27, $17, $36, $0F, $2B, $1A, $36, $0F, $3C, $12
	.byte $36, $0F, $30, $3C, $36, $0F, $27, $17, $36, $0F, $2B, $1A, $36, $0F, $3C, $12
	.byte $36, $0F, $30, $3C, $36, $0F, $27, $17, $36, $0F, $2B, $1A, $36, $0F, $3C, $12
	.byte $36, $0F, $30, $3C, $36, $0F, $27, $17, $36, $0F, $2B, $1A, $36, $0F, $3C, $12
	.byte $FF, $16, $36, $0F, $FF, $0C, $30, $16, $FF, $0C, $30, $2A, $FF, $0C, $36, $27
	.byte $FF, $16, $36, $0F, $FF, $2A, $27, $0F, $FF, $17, $27, $0F, $FF, $16, $30, $0F
	.byte $FF, $16, $36, $0F, $FF, $17, $27, $36, $FF, $2A, $30, $0F, $FF, $0F, $30, $16
	.byte $FF, $16, $36, $0F, $FF, $30, $16, $0F, $FF, $2A, $3B, $0F, $FF, $17, $36, $26
Palettes_TS9:
	.byte $22, $0F, $30, $3C, $22, $0F, $36, $27, $22, $0F, $27, $17, $22, $0F, $36, $14
	.byte $36, $0F, $30, $3C, $36, $0F, $36, $27, $36, $0F, $2A, $1A, $36, $0F, $31, $21
	.byte $0F, $0F, $30, $3C, $0F, $0F, $30, $00, $0F, $0F, $1A, $0A, $0F, $0F, $31, $21
	.byte $0F, $0F, $30, $3C, $0F, $0F, $36, $27, $0F, $0F, $27, $17, $0F, $0F, $31, $21
	.byte $08, $0F, $30, $3C, $08, $0F, $36, $27, $08, $0F, $27, $17, $08, $0F, $36, $14
	.byte $37, $0F, $30, $3C, $37, $0F, $36, $27, $37, $0F, $27, $17, $37, $0F, $31, $21
	.byte $0F, $0F, $30, $3C, $0F, $0F, $36, $27, $0F, $30, $0F, $0F, $0F, $30, $0F, $0F
	.byte $22, $0F, $30, $3C, $22, $0F, $36, $27, $22, $0F, $2A, $1A, $22, $0F, $31, $12
	.byte $FF, $16, $36, $0F, $FF, $0F, $30, $16, $FF, $0F, $30, $2A, $FF, $0F, $36, $27
	.byte $FF, $16, $36, $0F, $FF, $0F, $30, $16, $FF, $0F, $36, $14, $FF, $0F, $36, $27
	.byte $FF, $16, $36, $0F, $FF, $06, $19, $28, $FF, $06, $10, $28, $FF, $16, $30, $0F
	.byte $FF, $16, $36, $0F, $FF, $0C, $30, $16, $FF, $0C, $30, $2C, $FF, $0C, $30, $00
Palettes_TS10:
	.byte $3C, $0F, $30, $3C, $3C, $0F, $36, $27, $3C, $0F, $30, $10, $3C, $0F, $27, $17
	.byte $12, $0F, $30, $3C, $12, $0F, $36, $27, $12, $0F, $30, $10, $12, $0F, $2B, $1B
	.byte $37, $0F, $30, $3C, $37, $0F, $36, $27, $37, $0F, $30, $10, $37, $0F, $2C, $1C
	.byte $3B, $0F, $30, $3C, $3B, $0F, $36, $27, $3B, $0F, $30, $10, $3B, $0F, $28, $18
	.byte $31, $0F, $30, $3C, $31, $0F, $36, $27, $31, $0F, $30, $10, $31, $0F, $21, $12
	.byte $0F, $0F, $30, $3C, $0F, $0F, $0C, $0F, $0F, $0F, $30, $10, $0F, $0F, $27, $17
	.byte $0F, $0F, $30, $3C, $0F, $0F, $36, $27, $0F, $0F, $30, $10, $0F, $0F, $27, $17
	.byte $0C, $0F, $20, $2C, $0C, $0F, $26, $17, $0C, $0F, $20, $0F, $0C, $0F, $1C, $0C
	.byte $FF, $16, $36, $0F, $FF, $0F, $30, $16, $FF, $0F, $30, $21, $FF, $0F, $36, $27
	.byte $FF, $16, $36, $0F, $FF, $0C, $30, $31, $FF, $0C, $30, $2A, $FF, $17, $36, $27
	.byte $FF, $16, $36, $0F, $FF, $0F, $30, $16, $FF, $0F, $30, $2A, $FF, $0F, $36, $27
	.byte $FF, $16, $36, $0F, $FF, $06, $19, $28, $FF, $06, $10, $28, $FF, $16, $30, $0F
Palettes_TS11:
	.byte $3C, $0F, $30, $3C, $3C, $0F, $36, $27, $3C, $0F, $2A, $1A, $3C, $0F, $31, $21
	.byte $36, $0F, $30, $3C, $36, $0F, $36, $27, $36, $0F, $2A, $1A, $36, $0F, $31, $12
	.byte $37, $0F, $30, $3C, $37, $0F, $36, $27, $37, $0F, $2A, $1A, $37, $0F, $31, $12
	.byte $3B, $0F, $30, $3C, $3B, $0F, $36, $27, $3B, $0F, $2A, $1A, $3B, $0F, $31, $21
	.byte $21, $0F, $30, $3C, $21, $0F, $36, $27, $21, $0F, $2A, $1A, $21, $0F, $31, $12
	.byte $0F, $0F, $30, $3C, $0F, $0F, $36, $27, $0F, $30, $0F, $0F, $0F, $01, $31, $12
	.byte $0F, $0F, $30, $3C, $0F, $0F, $21, $12, $0F, $0F, $2A, $1A, $0F, $0F, $2C, $1C
	.byte $0F, $0F, $30, $3C, $0F, $06, $36, $27, $0F, $0B, $2A, $1A, $0F, $0F, $10, $00
	.byte $FF, $16, $36, $0F, $FF, $0F, $30, $16, $FF, $0F, $30, $2A, $FF, $0F, $36, $27
	.byte $FF, $16, $36, $0C, $FF, $0C, $30, $16, $FF, $0C, $30, $2A, $FF, $0C, $36, $27
	.byte $FF, $16, $36, $0C, $FF, $0C, $30, $06, $FF, $0C, $30, $0A, $FF, $0C, $21, $11
	.byte $FF, $16, $36, $0F, $FF, $1A, $27, $0F, $FF, $30, $36, $0F, $FF, $16, $30, $0F
Palettes_TS12:
	.byte $31, $0F, $30, $3C, $31, $0F, $30, $27, $31, $0F, $30, $2A, $31, $0F, $30, $12
	.byte $0F, $0F, $30, $3C, $0F, $06, $0F, $27, $0F, $0F, $0F, $2A, $0F, $0F, $30, $12
	.byte $0F, $0F, $30, $3C, $0F, $0F, $25, $24, $0F, $0F, $3A, $24, $0F, $0F, $26, $24
	.byte $0F, $0F, $30, $3C, $0F, $0F, $27, $38, $0F, $0F, $2A, $38, $0F, $0F, $26, $38
	.byte $0F, $0F, $30, $3C, $0F, $0F, $27, $30, $0F, $0F, $2A, $30, $0F, $0F, $12, $30
	.byte $0F, $0F, $30, $3C, $0F, $0F, $23, $30, $0F, $0F, $21, $30, $0F, $0F, $13, $30
	.byte $0F, $0F, $30, $3C, $0F, $0F, $27, $38, $0F, $0F, $2A, $38, $0F, $0F, $26, $38
	.byte $0F, $0F, $30, $3C, $0F, $0F, $27, $17, $0F, $0F, $27, $17, $0F, $0F, $25, $17
	.byte $FF, $16, $36, $0F, $FF, $0F, $30, $16, $FF, $0F, $30, $2A, $FF, $0F, $36, $27
	.byte $FF, $16, $36, $0F, $FF, $0F, $30, $16, $FF, $0F, $30, $30, $FF, $0F, $36, $27
	.byte $FF, $16, $36, $0F, $FF, $06, $30, $16, $FF, $00, $30, $2C, $FF, $17, $30, $27
	.byte $FF, $16, $36, $0F, $FF, $0C, $30, $16, $FF, $0C, $39, $11, $FF, $0C, $36, $27
Palettes_TS13:
	.byte $30, $0F, $30, $3C, $30, $0F, $36, $27, $30, $0F, $2A, $1A, $30, $0F, $12, $21
	.byte $00, $0F, $30, $3C, $00, $0F, $36, $27, $00, $0F, $2A, $1A, $00, $0F, $0F, $21
	.byte $3C, $0F, $30, $3C, $3C, $0F, $36, $27, $3C, $0F, $2A, $1A, $3C, $0F, $30, $12
	.byte $30, $0F, $30, $3C, $30, $0F, $36, $27, $30, $0F, $37, $01, $30, $0F, $37, $21
	.byte $30, $0F, $30, $3C, $30, $0F, $36, $27, $30, $0F, $12, $21, $30, $0F, $12, $21
	.byte $0F, $0F, $30, $3C, $0F, $0F, $23, $30, $0F, $0F, $21, $30, $0F, $0F, $13, $30
	.byte $0F, $0F, $30, $3C, $0F, $0F, $27, $38, $0F, $0F, $2A, $38, $0F, $0F, $26, $38
	.byte $0F, $0F, $30, $3C, $0F, $0F, $27, $17, $0F, $0F, $27, $17, $0F, $0F, $25, $17
	.byte $FF, $16, $36, $0F, $FF, $0F, $30, $16, $FF, $0F, $30, $2A, $FF, $0F, $36, $27
	.byte $FF, $16, $36, $0F, $FF, $0F, $30, $16, $FF, $0F, $30, $12, $FF, $0F, $36, $27
	.byte $FF, $16, $36, $0F, $FF, $1A, $27, $0F, $FF, $30, $36, $0F, $FF, $16, $30, $0F
	.byte $FF, $16, $36, $0F, $FF, $1A, $27, $0F, $FF, $30, $36, $0F, $FF, $16, $30, $0F
Palettes_TS18:
	.byte $0F, $0F, $30, $3C, $0F, $17, $36, $27, $0F, $1A, $3B, $2A, $0F, $12, $31, $21
	.byte $0F, $0F, $30, $3C, $0F, $17, $36, $27, $0F, $12, $31, $21, $0F, $1A, $3A, $2A
	.byte $0F, $0F, $30, $3C, $0F, $0F, $36, $27, $0F, $0F, $2A, $1C, $0F, $0F, $21, $1C
	.byte $37, $0F, $30, $3C, $37, $0F, $30, $27, $37, $0F, $3A, $1A, $37, $0F, $36, $27
	.byte $0F, $0F, $30, $3C, $0F, $10, $30, $3C, $0F, $0B, $1B, $3B, $0F, $00, $10, $30
	.byte $3C, $0F, $30, $3C, $3C, $0F, $30, $3B, $3C, $0F, $37, $27, $3C, $12, $31, $21
	.byte $06, $0F, $30, $3C, $06, $17, $36, $26, $06, $0F, $2B, $1A, $06, $0F, $21, $12
	.byte $07, $0F, $30, $3C, $07, $17, $36, $26, $07, $0F, $2B, $1A, $07, $0F, $21, $12
	.byte $FF, $16, $36, $12, $FF, $1A, $36, $0C, $FF, $12, $31, $21, $FF, $16, $30, $27
	.byte $FF, $16, $36, $12, $FF, $30, $36, $1A, $FF, $17, $36, $1A, $FF, $16, $30, $27
	.byte $FF, $16, $36, $0F, $FF, $30, $36, $1A, $FF, $17, $36, $27, $FF, $16, $30, $27
	.byte $FF, $16, $36, $12, $FF, $1A, $36, $12, $FF, $16, $30, $27, $FF, $12, $31, $21
Palettes_TS16:
	.byte $0F, $0F, $30, $3C, $0F, $16, $30, $36, $0F, $16, $30, $21, $0F, $17, $30, $27
	.byte $0F, $0F, $30, $3C, $0F, $30, $21, $36, $0F, $36, $1A, $2A, $0F, $36, $17, $27
	.byte $0F, $0F, $30, $3C, $0F, $17, $27, $36, $0F, $2A, $21, $36, $0F, $16, $30, $36
	.byte $0F, $0F, $30, $3C, $0F, $30, $16, $36, $0F, $30, $16, $21, $0F, $30, $17, $27
	.byte $0F, $0F, $30, $3C, $0F, $30, $16, $36, $0F, $30, $16, $21, $0F, $30, $17, $27
	.byte $0F, $0F, $30, $3C, $0F, $30, $16, $36, $0F, $30, $16, $21, $0F, $30, $17, $27
	.byte $0F, $0F, $30, $3C, $0F, $30, $16, $36, $0F, $30, $16, $21, $0F, $30, $17, $27
	.byte $0F, $0F, $30, $3C, $0F, $30, $16, $36, $0F, $30, $16, $21, $0F, $30, $17, $27
	.byte $FF, $16, $36, $0F, $FF, $17, $27, $36, $FF, $2A, $21, $0F, $FF, $0F, $30, $16
	.byte $FF, $16, $30, $0F, $FF, $17, $27, $36, $FF, $2A, $21, $0F, $FF, $0F, $30, $16
	.byte $FF, $16, $36, $0F, $FF, $17, $27, $36, $FF, $2A, $21, $0F, $FF, $0F, $30, $16
	.byte $FF, $16, $36, $0F, $FF, $17, $27, $36, $FF, $2A, $21, $0F, $FF, $0F, $16, $16
Palettes_TS15:
	.byte $0F, $0F, $30, $3C, $0F, $0F, $36, $27, $0F, $00, $20, $10, $0F, $01, $13, $03
	.byte $0F, $0F, $30, $3C, $0F, $0F, $36, $27, $0F, $00, $20, $10, $0F, $06, $27, $16
	.byte $0F, $0F, $30, $3C, $0F, $0F, $36, $27, $0F, $00, $2A, $1A, $0F, $01, $31, $12
	.byte $00, $0F, $30, $3C, $00, $0F, $0F, $0F, $00, $0F, $0F, $0F, $00, $0F, $0F, $0F
	.byte $21, $0F, $30, $3C, $21, $0F, $36, $27, $21, $0F, $2A, $1A, $21, $0F, $31, $12
	.byte $0F, $0F, $30, $3C, $0F, $0F, $36, $27, $0F, $30, $0F, $0F, $0F, $01, $31, $12
	.byte $0F, $0F, $30, $3C, $0F, $0F, $21, $12, $0F, $0F, $2A, $1A, $0F, $0F, $2C, $1C
	.byte $0F, $0F, $30, $3C, $0F, $06, $36, $27, $0F, $0B, $2A, $1A, $0F, $0F, $10, $00
	.byte $FF, $16, $36, $0F, $FF, $0F, $30, $16, $FF, $0F, $30, $2A, $FF, $0F, $36, $27
	.byte $FF, $16, $36, $0C, $FF, $0C, $30, $16, $FF, $0C, $30, $2A, $FF, $0C, $36, $27
	.byte $FF, $16, $36, $0C, $FF, $0F, $0F, $0F, $FF, $0F, $0F, $0F, $FF, $0F, $0F, $0F
	.byte $FF, $16, $36, $0F, $FF, $07, $30, $16, $FF, $0F, $36, $16, $FF, $1A, $30, $27
LoadLevelPalettes_SharedData1:
	.byte $FF, $17, $36, $0F, $FF, $17, $36, $0F, $FF, $17, $36, $0F, $FF, $17, $36, $0F
Tileset_Palettes:
LoadLevelPalettes_Data1 = * + 1
	.word Palettes_TS0
	.word Palettes_TS1
	.word Palettes_TS2
	.word Palettes_TS3
	.word Palettes_TS4
	.word Palettes_TS5
	.word Palettes_TS6
	.word Palettes_TS7
	.word Palettes_TS8
	.word Palettes_TS9
	.word Palettes_TS10
	.word Palettes_TS11
	.word Palettes_TS12
	.word Palettes_TS13
	.word Palettes_TS3
	.word Palettes_TS15
	.word Palettes_TS16
	.word Palettes_TS16
	.word Palettes_TS18
	.word Palettes_TS16
LoadLevelPalettes_Data2:
	.byte $0F, $16, $30, $36, $0F, $16, $30, $21, $0F, $1A, $30, $36, $0F, $1A, $30, $31
	.byte $0F, $16, $30, $36, $0F, $16, $30, $21
LoadLevelPalettes_Data3:
	.byte $16, $1A, $16, $00, $00, $00
LoadLevelPalettes_Data4:
	.byte $00, $01, $02, $03, $04, $05, $06, $07, $08, $FF
LoadLevelPalettes_Data5:
	.byte $16
LoadLevelPalettes_Data6:
	.byte $36
LoadLevelPalettes_Data7:
	.byte $0F, $FF, $16, $36, $0F, $FF, $27, $36, $16, $FF, $17, $36, $0F, $FF, $21, $31
	.byte $02, $FF, $30, $36, $0F, $FF, $30, $36, $0F, $FF, $30, $36, $0F, $FF, $16, $36
	.byte $0F
LoadLevelPalettes:
	LDA Level_Tileset
	ASL A
	TAY
	LDA Tileset_Palettes,Y
	STA Temp_00
	LDA LoadLevelPalettes_Data1,Y
	STA Temp_01
	LDY $1A
	BEQ loc_27_B83E
	LDA Tileset_Palettes,Y
	STA Temp_00
	LDA LoadLevelPalettes_Data1,Y
	STA Temp_01
	LDY #$1F
loc_27_B82F:
	LDA (Temp_00),Y
	STA $7C43,Y
	DEY
	BPL loc_27_B82F
	LDA #$00
	STA $1A
	JMP loc_27_B910
loc_27_B83E:
	LDA Level_PaletteIndex
	ASL A
	ASL A
	ASL A
	ASL A
	TAY
	LDX #$00
loc_27_B848:
	LDA (Temp_00),Y
	STA $7C43,X
	INY
	INX
	CPX #$10
	BNE loc_27_B848
	LDA $0739
	ASL A
	ASL A
	ASL A
	ASL A
	TAY
	LDA $0787
	BEQ loc_27_B86C
	BMI loc_27_B86C
	LDA #<LoadLevelPalettes_SharedData1
	STA Temp_00
	LDA #>LoadLevelPalettes_SharedData1
	STA Temp_01
	LDY #$00
loc_27_B86C:
	LDA $1E
	CMP #$03
	BNE loc_27_B879
	LDA #$05
	STA $7C46
	BNE loc_27_B882
loc_27_B879:
	CMP #$04
	BNE loc_27_B882
	LDA #$13
	STA $7C46
loc_27_B882:
	LDA (Temp_00),Y
	STA $7C43,X
	INY
	INX
	CPX #$20
	BNE loc_27_B882
	LDA $7C43
	STA $7C53
	STA $7C57
	STA $7C5B
	STA $7C5F
	LDA $0787
	BNE loc_27_B910
	LDA Level_Tileset
	CMP #$13
	BNE loc_27_B8C3
	LDY Player_Current
	LDA Player_Character,Y
	ASL A
	ASL A
	ASL A
	TAY
	LDX #$00
loc_27_B8B4:
	LDA LoadLevelPalettes_Data2,Y
	STA $7C47,X
	INY
	INX
	CPX #$08
	BNE loc_27_B8B4
	JMP loc_27_B910
loc_27_B8C3:
	CMP #$12
	BNE loc_27_B8D6
	LDX Player_Current
	LDA Player_Character,X
	TAX
	LDA LoadLevelPalettes_Data3,X
	STA $7C54
	BNE loc_27_B910
loc_27_B8D6:
	CMP #$10
	BCS loc_27_B910
	LDX Player_Current
	LDY #$08
	LDA Player_SavedPower,X
loc_27_B8E2:
	CMP LoadLevelPalettes_Data4,Y
	BEQ loc_27_B8EC
	DEY
	BPL loc_27_B8E2
	BMI loc_27_B910
loc_27_B8EC:
	TYA
	ASL A
	ASL A
	TAY
	LDA LoadLevelPalettes_Data7,Y
	STA $7C56
	LDA LoadLevelPalettes_Data6,Y
	STA $7C55
	LDA LoadLevelPalettes_Data5,Y
	STA $7C54
	CMP #$16
	BNE loc_27_B910
	LDA Player_Character,X
	TAX
	LDA LoadLevelPalettes_Data3,X
	STA $7C54
loc_27_B910:
	LDA Level_Tileset
	BNE loc_27_B92B
	LDA $7DD8
	BEQ loc_27_B92B
	LDA World_Current
	CMP #$09
	BEQ loc_27_B92B
	LDA #$15
	STA $7C59
	LDA #$24
	STA $7C5D
loc_27_B92B:
	RTS
MapTitleScreenBanks_Sub1_Sub2:
	CLC
loc_27_B92D:
	LDA #$3F
	STA $07B0
	LDA #$00
	STA $07B1
	STA $07D3
	LDA #$20
	STA $07B2
	LDY #$1F
loc_27_B941:
	PHP
	LDA $7C43,Y
	BCS loc_27_B94E
	SEC
	SBC #$30
	BCS loc_27_B94E
	LDA #$0F
loc_27_B94E:
	PLP
	STA $07B3,Y
	DEY
	BPL loc_27_B941
	LDA #$0B
	STA $0402
	LDA #$04
	STA $0401
	LDA #$06
	STA $5E
	RTS
MapTitleScreenBanks_Sub1_Sub3:
	LDA $0401
	BEQ loc_27_B96C
	DEC $0401
loc_27_B96C:
	LDA $0402
	BEQ loc_27_B9A3
	LDA $0401
	BNE loc_27_B9A3
	LDA #$04
	STA $0401
	DEC $0402
	BNE loc_27_B980
loc_27_B980:
	LDY #$1F
loc_27_B982:
	LDA $07B3,Y
	CMP #$0F
	BNE loc_27_B991
	LDA $7C43,Y
	AND #$0F
	JMP loc_27_B999
loc_27_B991:
	CMP $7C43,Y
	BEQ loc_27_B99C
	CLC
	ADC #$10
loc_27_B999:
	STA $07B3,Y
loc_27_B99C:
	DEY
	BPL loc_27_B982
	LDA #$06
	STA $5E
loc_27_B9A3:
	RTS
loc_27_B9A4:
	LDA $0403
	BNE loc_27_B9AD
	SEC
	JMP loc_27_B92D
loc_27_B9AD:
	RTS
MapTitleScreenBanks_Sub1_Sub4:
	LDA $0403
	BNE loc_27_B9E4
	LDA $0401
	BEQ loc_27_B9BB
	DEC $0401
loc_27_B9BB:
	LDA $0402
	BEQ loc_27_B9E4
	LDA $0401
	BNE loc_27_B9E3
	LDA #$04
	STA $0401
	DEC $0402
	LDY #$1F
loc_27_B9CF:
	LDA $07B3,Y
	SEC
	SBC #$10
	BPL loc_27_B9D9
	LDA #$0F
loc_27_B9D9:
	STA $07B3,Y
	DEY
	BPL loc_27_B9CF
	LDA #$06
	STA $5E
loc_27_B9E3:
	RTS
loc_27_B9E4:
	LDA #$00
	STA $0403
	RTS
Level_UpdateExtras_Data31:
	.byte $65, $67, $65, $67
Level_UpdateExtras_Data32:
	.byte $00, $00, $C0, $C0
Level_UpdateExtras_Data33:
	.byte $00, $80, $C0, $40
Level_UpdateExtras_Data34:
	.byte $00
Level_UpdateExtras_Data35:
	.byte $06, $06, $00, $00
loc_27_B9FB:
	RTS
Level_UpdateExtras_Sub21:
	LDX #$01
	STX Object_Slot
	JSR Level_UpdateExtras_Sub22
	DEC Object_Slot
	DEX
Level_UpdateExtras_Sub22:
	LDA $7C0D,X
	BEQ loc_27_B9FB
	CMP #$03
	BCC loc_27_BA12
	JMP loc_27_BEA7
loc_27_BA12:
	LDA $05DE
	BEQ loc_27_BA34
	LDA Objects_Frozen
	BNE loc_27_BA34
	LDA $7C11,X
	CLC
	ADC $7952
	STA $7C11,X
	LDA $7C0F,X
	CLC
	ADC $7953
	STA $7C0F,X
	BCC loc_27_BA34
	INC $05DA,X
loc_27_BA34:
	LDY Objects_Frozen
	BEQ loc_27_BA3B
	JMP loc_27_BB0A
loc_27_BA3B:
	LDA $7C13,X
	LDY Gravity_Inverted
	BEQ loc_27_BA46
	JSR Math_Negate
loc_27_BA46:
	STA Temp_00
	LDY #$00
	ASL A
	ASL A
	ASL A
	ASL A
	CLC
	ADC $05E1,X
	STA $05E1,X
	PHP
	LDA Temp_00
	LSR A
	LSR A
	LSR A
	LSR A
	CMP #$08
	BCC loc_27_BA63
	ORA #$F0
	DEY
loc_27_BA63:
	PLP
	ADC $7C0F,X
	STA $7C0F,X
	TYA
	ADC $05DA,X
	STA $05DA,X
	LDA $7C0D,X
	CMP #$02
	BNE loc_27_BAE8
	JSR Level_UpdateExtras_Sub26
	LDA $7C15,X
	ASL A
	ASL A
	ASL A
	ASL A
	CLC
	ADC $79F0,X
	STA $79F0,X
	PHP
	LDY #$00
	LDA $7C15,X
	LSR A
	LSR A
	LSR A
	LSR A
	CMP #$08
	BCC loc_27_BA9A
	ORA #$F0
	DEY
loc_27_BA9A:
	PLP
	ADC $7C11,X
	STA $7C11,X
	TYA
	ADC $05E5,X
	STA $05E5,X
	JSR Level_UpdateExtras_Sub27
	LDA $7C15,X
	BMI loc_27_BAB9
	LDA Temp_0E
	CMP #$60
	BPL loc_27_BB19
	JMP loc_27_BABF
loc_27_BAB9:
	LDA Temp_0E
	CMP #$A0
	BMI loc_27_BB19
loc_27_BABF:
	LDA $7C11,X
	CLC
	ADC #$08
	STA Temp_0E
	LDA $05E5,X
	ADC #$00
	STA Temp_0F
	LDA Temp_0E
	CMP Scroll_X
	LDA Temp_0F
	SBC Scroll_XHi
	BNE loc_27_BB1E
	LDA $7C11,X
	SEC
	SBC Scroll_X
	STA Temp_01
	CLC
	ADC #$03
	STA Temp_0D
	JMP loc_27_BB28
loc_27_BAE8:
	INC $7C19,X
	LDA $7C11,X
	CLC
	ADC $7C15,X
	STA $7C11,X
	LDA $05E5,X
	ADC #$00
	STA $05E5,X
	LDA $7C13,X
	CMP #$40
	BEQ loc_27_BB0A
	CLC
	ADC #$04
	STA $7C13,X
loc_27_BB0A:
	LDA $7C11,X
	SEC
	SBC Scroll_X
	STA Temp_01
	CLC
	ADC #$0B
	CMP #$13
	BCS loc_27_BB1F
loc_27_BB19:
	LDA #$00
	STA $7C0D,X
loc_27_BB1E:
	RTS
loc_27_BB1F:
	ADC #$F8
	STA Temp_0D
	LDA $7C13,X
	BMI loc_27_BB36
loc_27_BB28:
	LDA $7C0F,X
	CMP Camera_Y
	LDA $05DA,X
	SBC $0535
	BMI loc_27_BB1E
loc_27_BB36:
	TXA
	ASL A
	ASL A
	CLC
	ADC Objects_SpriteOffset+6
	TAY
	LDA Temp_01
	STA Sprite_RAM+3,Y
	LDA $7C0F,X
	SEC
	SBC Camera_Y
	CMP #$C0
	BCS loc_27_BB19
	STA Sprite_RAM,Y
	ADC #$0E
	STA Temp_0C
	LDA Gravity_Inverted
	BEQ loc_27_BB61
	LDA Temp_0C
	SEC
	SBC #$0E
	STA Temp_0C
loc_27_BB61:
	LDA $7C15,X
	LSR A
	AND #$40
	STA Temp_02
	LDA $7C0D,X
	CMP #$02
	BNE loc_27_BBA5
	LDA Player_Power
	CMP #$06
	BNE Level_UpdateExtras_Sub23
	LDA $055B
	LSR A
	LSR A
	AND #$03
	TAX
	LDA Level_UpdateExtras_Data35,X
	BIT Temp_02
	BVC loc_27_BB87
	EOR #$06
loc_27_BB87:
	CLC
	ADC Temp_01
	STA Sprite_RAM+3,Y
	LDA Level_UpdateExtras_Data34,X
	CLC
	ADC Sprite_RAM,Y
	STA Sprite_RAM,Y
	LDA #$4D
	STA Sprite_RAM+1,Y
	LDA Temp_02
	EOR Level_UpdateExtras_Data33,X
	SEC
	JMP loc_27_BBB9
loc_27_BBA5:
	LDA $055B
	LSR A
	LSR A
	AND #$03
	TAX
	LDA Level_UpdateExtras_Data31,X
	STA Sprite_RAM+1,Y
	LDA Temp_02
	EOR Level_UpdateExtras_Data32,X
	CLC
loc_27_BBB9:
	LDX $057E
	BEQ loc_27_BBC0
	ORA #$20
loc_27_BBC0:
	STA Sprite_RAM+2,Y
	LDX Object_Slot
	LDA Objects_Frozen
	BNE loc_27_BBD4
	JSR Level_UpdateExtras_Sub24
	JMP loc_27_BD76
Level_UpdateExtras_Sub23:
	LDA #$03
	STA $7C0D,X
loc_27_BBD4:
	RTS
Level_UpdateExtras_Sub24:
	LDA Level_IsVertical
	BEQ loc_27_BC01
	LDA Temp_0C
	CLC
	ADC Camera_Y
	STA Temp_05
	AND #$F0
	STA Temp_02
	LDA $0535
	ADC #$60
	STA Temp_01
	LDA $7C11,X
	ADC #$04
	STA Temp_0D
	LSR A
	LSR A
	LSR A
	LSR A
	ORA Temp_02
	STA Temp_00
	LDY #$00
	JMP loc_27_BC5F
loc_27_BC01:
	LDA $0581
	BEQ loc_27_BC19
	LDA Temp_0C
	CMP #$A0
	BCC loc_27_BC1B
	SBC #$10
	STA Temp_05
	AND #$F0
	STA Temp_02
	LDA #$01
	JMP loc_27_BC2A
loc_27_BC19:
	LDA Temp_0C
loc_27_BC1B:
	CLC
	ADC Camera_Y
	STA Temp_05
	AND #$F0
	STA Temp_02
	LDA $0535
	ADC #$00
loc_27_BC2A:
	STA Temp_03
	BEQ loc_27_BC38
	CMP #$02
	BCS loc_27_BC7D
	LDA Temp_02
	CMP #$B0
	BCS loc_27_BC7D
loc_27_BC38:
	LDA Temp_0D
	CLC
	ADC Scroll_X
	STA Temp_04
	LDA Scroll_XHi
	ADC #$00
	STA Temp_06
	ASL A
	TAY
	LDA TileMem_ScreenPtrs,Y
	STA Temp_00
	LDA Temp_03
	AND #$01
	CLC
	ADC TileMem_ScreenPtrs+1,Y
	STA Temp_01
	LDA Temp_04
	LSR A
	LSR A
	LSR A
	LSR A
	ORA Temp_02
	TAY
loc_27_BC5F:
	LDA (Temp_00),Y
	JSR Slope_LookupTile
	PHA
	ASL A
	ROL A
	ROL A
	AND #$03
	TAY
	STY Temp_01
	PLA
	STA Temp_00
	CMP $7CE3,Y
	BCC loc_27_BC7D
	CMP $7CE7,Y
	BCC loc_27_BCD1
	JMP loc_27_BC83
loc_27_BC7D:
	LDA #$00
	STA $7C17,X
	RTS
loc_27_BC83:
	LDA Temp_00
	LDY $0559
	BEQ loc_27_BC96
	CMP #$37
	BEQ loc_27_BCC6
	CMP #$AB
	BEQ loc_27_BCC6
	CMP #$F9
	BEQ loc_27_BCC6
loc_27_BC96:
	INC $7C17,X
	LDA $7C17,X
	CMP #$02
	BNE loc_27_BCA7
loc_27_BCA0:
	JMP loc_27_BD67
Level_UpdateExtras_Data36:
	.byte $FE
Level_UpdateExtras_Data37:
	.byte $FF, $02, $00
loc_27_BCA7:
	LDA $7C0D,X
	CMP #$02
	BEQ loc_27_BCA0
	LDA Gravity_Inverted
	ASL A
	TAY
	LDA $7C0F,X
	CLC
	ADC Level_UpdateExtras_Data36,Y
	STA $7C0F,X
	LDA $05DA,X
	ADC Level_UpdateExtras_Data37,Y
	STA $05DA,X
loc_27_BCC6:
	LDA #$D0
loc_27_BCC8:
	STA $7C13,X
	LDA #$03
	STA $7C19,X
	RTS
loc_27_BCD1:
	LDA $0559
	BNE loc_27_BCDF
	LDA Temp_05
	AND #$0F
	CMP #$05
	BCC loc_27_BCC6
	RTS
loc_27_BCDF:
	LDA Temp_05
	AND #$0F
	STA Temp_05
	LDA Temp_04
	AND #$0F
	STA Temp_04
	LDY Temp_01
	TYA
	ASL A
	TAX
	LDA Slope_ListPtrs,X
	STA Temp_02
	LDA Slope_ListPtrs+1,X
	STA Temp_03
	LDX Object_Slot
	LDA Temp_00
	SEC
	SBC $7CE3,Y
	TAY
	LDA (Temp_02),Y
	TAY
	LDA Slope_RowOffset,Y
	CMP #$80
	BEQ loc_27_BD67
	STA Temp_06
	LDA $7C0D,X
	CMP #$02
	BEQ loc_27_BD67
	LDA #<Slope_Heights
	STA Slope_Ptr
	TYA
	LSR A
	LSR A
	LSR A
	LSR A
	CLC
	ADC #>Slope_Heights
	STA Slope_Ptr+1
	TYA
	ASL A
	ASL A
	ASL A
	ASL A
	CLC
	ADC Temp_04
	TAY
	LDA Gravity_Inverted
	BNE loc_27_BD53
	LDA (Slope_Ptr),Y
	AND #$0F
	STA Temp_01
	LDA Temp_05
	CMP #$0C
	BCS loc_27_BD42
	CMP Temp_01
	BCC loc_27_BD75
loc_27_BD42:
	LDA Temp_06
	BEQ loc_27_BD72
	LDY #$B0
	EOR $7C15,X
	BMI loc_27_BD4F
	LDY #$E0
loc_27_BD4F:
	TYA
	JMP loc_27_BCC8
loc_27_BD53:
	LDA (Slope_Ptr),Y
	LSR A
	LSR A
	LSR A
	LSR A
	STA Temp_01
	LDA Temp_05
	CMP #$04
	BCC loc_27_BD42
	CMP Temp_01
	BCS loc_27_BD75
	BCC loc_27_BD42
loc_27_BD67:
	LDA Sound_RequestSFX1
	ORA #$02
	STA Sound_RequestSFX1
	JMP Level_UpdateExtras_Sub23
loc_27_BD72:
	JMP loc_27_BCC6
loc_27_BD75:
	RTS
loc_27_BD76:
	LDY #$04
loc_27_BD78:
	LDA Objects_OffscreenH,Y
	ORA Objects_OffscreenV,Y
	BNE loc_27_BDA5
	LDX Objects_State,Y
	LDA Level_UpdateExtras_Sub24_Data1,X
	BNE loc_27_BDA5
	LDX Objects_ID,Y
	CPX #$E0
	BCC loc_27_BD94
	TXA
	SEC
	SBC #$2C
	TAX
loc_27_BD94:
	LDA ObjBox_ByID,X
	STA Temp_00
	AND #$20
	BNE loc_27_BDA5
	LDA Objects_TimerHold,Y
	BNE loc_27_BDA5
	JSR Level_UpdateExtras_Sub25
loc_27_BDA5:
	DEY
	BPL loc_27_BD78
	LDX Object_Slot
loc_27_BDAA:
	RTS
Level_UpdateExtras_Data38:
	.byte $18, $18, $28, $18, $18, $18, $18, $18, $18, $18, $20, $18, $18, $28, $18, $18
Level_UpdateExtras_Data39:
	.byte $10, $10, $10, $10, $10, $10, $10, $10, $10, $10, $10, $10, $10, $18, $10, $10
Level_UpdateExtras_Data40:
	.byte $18, $05, $09, $4E, $E1, $E0, $E2, $0E, $E3, $E4, $E5, $E7, $E8, $EE, $EF, $F2
	.byte $F5, $32, $5A, $5F, $5E, $5B, $5C, $5D, $2F, $0A, $4A, $AF, $67, $49, $F5, $52
	.byte $BA, $23, $1A, $41
Level_UpdateExtras_Sub25:
	LDA $0468,Y
	EOR $057D
	BNE loc_27_BDAA
	LDA Temp_00
	AND #$0F
	TAX
	STX Temp_01
	LDA Temp_0C
	SEC
	SBC a:Objects_ScreenY,Y
	CMP Level_UpdateExtras_Data38,X
	LDX Object_Slot
	BCS loc_27_BDAA
	LDA Temp_0D
	SEC
	SBC a:Objects_ScreenX,Y
	LDX Temp_01
	CMP Level_UpdateExtras_Data39,X
	LDX Object_Slot
	BCS loc_27_BE88
	LDA $7C0D,X
	CMP #$02
	BEQ loc_27_BE27
	JSR Level_UpdateExtras_Sub23
	JMP loc_27_BE2D
loc_27_BE27:
	LDA Temp_00
	BMI loc_27_BE88
	BPL loc_27_BE4E
loc_27_BE2D:
	LDA Player_Power
	CMP #$04
	BNE loc_27_BE48
	LDA Objects_ID,Y
	LDX #$23
loc_27_BE38:
	CMP Level_UpdateExtras_Data40,X
	BEQ loc_27_BE40
	DEX
	BPL loc_27_BE38
loc_27_BE40:
	PHP
	LDX Object_Slot
	PLP
	BEQ loc_27_BE89
	BNE loc_27_BE4E
loc_27_BE48:
	LDA Temp_00
	AND #$40
	BNE loc_27_BE89
loc_27_BE4E:
	LDA Sound_RequestSFX1
	ORA #$08
	STA Sound_RequestSFX1
	LDA $7C23,Y
	BEQ loc_27_BE62
	SEC
	SBC #$01
	STA $7C23,Y
	RTS
loc_27_BE62:
	LDA Player_Power
	CMP #$04
	BEQ loc_27_BE8C
	LDA #$CC
	STA a:Objects_YVel,Y
	LDA $7C15,X
	ASL A
	LDA #$0C
	BCC loc_27_BE77
	LDA #$F4
loc_27_BE77:
	STA a:Objects_XVel,Y
	TYA
	TAX
	LDA #$05
	JSR ScorePopup_Spawn
	LDX Object_Slot
	LDA #$06
	STA Objects_State,Y
loc_27_BE88:
	RTS
loc_27_BE89:
	JMP loc_27_BD67
loc_27_BE8C:
	LDA #$FE
	STA Objects_TimerHold,Y
	LDA Objects_State,Y
	CMP #$05
	BNE loc_27_BEA2
	LDA #$03
	STA Objects_State,Y
	LDA #$00
	STA a:Objects_XVel,Y
loc_27_BEA2:
	RTS
Level_UpdateExtras_Data41:
	.byte $45, $41, $43, $47
loc_27_BEA7:
	LDY Objects_Frozen
	BNE loc_27_BEBB
	INC $7C0D,X
	LDA $7C0D,X
	CMP #$10
	BNE loc_27_BEBB
loc_27_BEB5:
	LDA #$00
	STA $7C0D,X
	RTS
loc_27_BEBB:
	TXA
	CLC
	ADC Frame_Counter
	AND #$01
	ASL A
	ASL A
	ASL A
	ADC #$18
	TAY
	LDA $7C11,X
	SBC #$04
	SEC
	SBC Scroll_X
	STA Sprite_RAM+3,Y
	CLC
	ADC #$08
	STA Sprite_RAM+7,Y
	LDA $7C0F,X
	SEC
	SBC Camera_Y
	CMP #$D0
	BCS loc_27_BEB5
	STA Sprite_RAM,Y
	STA Sprite_RAM+4,Y
	LDA $7C0D,X
	LSR A
	LSR A
	TAX
	LDA Level_UpdateExtras_Data41,X
	STA Sprite_RAM+1,Y
	STA Sprite_RAM+5,Y
	LDA #$01
	LDX $057D
	BEQ loc_27_BF01
	ORA #$20
loc_27_BF01:
	STA Sprite_RAM+2,Y
	ORA #$C0
	STA Sprite_RAM+6,Y
	LDX Object_Slot
	RTS
Level_UpdateExtras_Data42:
	.byte $FF, $01
Level_UpdateExtras_Data43:
	.byte $D0, $30
Level_UpdateExtras_Data44:
	.byte $FF, $01
Level_UpdateExtras_Data45:
	.byte $E0, $20
Level_UpdateExtras_Sub26:
	LDA $04E3
	AND #$04
	BNE loc_27_BF23
	LDA Sound_RequestSFX3
	ORA #$04
	STA Sound_RequestSFX3
loc_27_BF23:
	LDA $05E3,X
	PHA
	AND #$01
	TAY
	LDA $7C15,X
	CMP Level_UpdateExtras_Data43,Y
	BEQ loc_27_BF39
	CLC
	ADC Level_UpdateExtras_Data42,Y
	STA $7C15,X
loc_27_BF39:
	JSR Level_UpdateExtras_Sub27
	LDA Temp_0E
	STA Temp_00
	CPY #$00
	BEQ loc_27_BF53
	CMP #$0C
	BMI loc_27_BF5F
	LDA $05E3,X
	AND #$FE
	STA $05E3,X
	JMP loc_27_BF5F
loc_27_BF53:
	CMP #$FC
	BPL loc_27_BF5F
	LDA $05E3,X
	ORA #$01
	STA $05E3,X
loc_27_BF5F:
	PLA
	STA Temp_0E
	AND #$40
	BEQ loc_27_BF74
	LDA $7C15,X
	EOR Temp_0E
	BPL loc_27_BF9A
	LDA Temp_0E
	AND #$3F
	STA $05E3,X
loc_27_BF74:
	JSR Level_UpdateExtras_Sub28
	LDA Temp_0E
	SEC
	SBC #$02
	BNE loc_27_BF83
	LDA #$00
	STA $7C13,X
loc_27_BF83:
	ASL A
	ROL A
	AND #$01
	EOR Gravity_Inverted
	TAY
	LDA $7C13,X
	CMP Level_UpdateExtras_Data45,Y
	BEQ loc_27_BF9A
	CLC
	ADC Level_UpdateExtras_Data44,Y
	STA $7C13,X
loc_27_BF9A:
	LDA $7C19,X
	BEQ loc_27_BFA3
	DEC $7C19,X
	RTS
loc_27_BFA3:
	LDA Temp_0E
	SEC
	SBC #$02
	CMP #$04
	BCS loc_27_BFBA
	LDA Temp_00
	CLC
	ADC #$03
	CMP #$06
	BCS loc_27_BFBA
	LDA #$00
	STA $7C0D,X
loc_27_BFBA:
	RTS
Level_UpdateExtras_Sub27:
	LDA $7C11,X
	SEC
	SBC Player_X
	STA Temp_0E
	LDA $05E5,X
	SBC Player_XHi
	LSR A
	ROR Temp_0E
	LSR A
	ROR Temp_0E
	ASL A
	AND #$40
	STA Temp_0F
	RTS
Level_UpdateExtras_Sub28:
	LDA $7C0F,X
	SEC
	SBC Player_Y
	STA Temp_0E
	LDA $05DA,X
	SBC Player_YHi
	STA Temp_0F
	LSR A
	ROR Temp_0E
	LSR A
	ROR Temp_0E
	RTS
	.res 22, $FF
