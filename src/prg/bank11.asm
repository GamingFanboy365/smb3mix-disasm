; Bank 11 ($0B), mapped at $A000-$BFFF
; ROM file offset $16010

.segment "PRG11"

Blocks_B11:
	.byte $00, $01, $02, $03, $04, $05, $06, $07
Map_PlacePlayers_Data1:
	.byte $02, $04, $03, $FF, $03, $04, $03, $05
Map_ObjTableA:
Map_LoadObjects_Data1 = * + 1
	.word Map_ObjTableA_00
	.word Map_LoadObjects_Data1_00
	.word Map_LoadObjects_Data1_01
	.word Map_LoadObjects_Data1_02
	.word Map_LoadObjects_Data1_03
	.word Map_LoadObjects_Data1_04
	.word Map_LoadObjects_Data1_05
	.word Map_LoadObjects_Data1_06
	.byte $00, $00, $BC, $A0
Map_ObjTableB:
Map_LoadObjects_Data2 = * + 1
	.word Map_ObjTableB_00
	.word Map_LoadObjects_Data2_00
	.word Map_LoadObjects_Data2_01
	.word Map_LoadObjects_Data2_02
	.word Map_LoadObjects_Data2_03
	.word Map_LoadObjects_Data2_04
	.word Map_LoadObjects_Data2_05
	.word Map_LoadObjects_Data2_06
	.byte $00, $00, $0D, $A1
Map_ObjTableC:
Map_LoadObjects_Data3 = * + 1
	.word Map_ObjTableC_00
	.word Map_LoadObjects_Data3_00
	.word Map_LoadObjects_Data3_01
	.word Map_LoadObjects_Data3_02
	.word Map_LoadObjects_Data3_03
	.word Map_LoadObjects_Data3_04
	.word Map_LoadObjects_Data3_05
	.word Map_LoadObjects_Data3_06
	.byte $00, $00, $5E, $A1
Map_ObjTableD:
Map_SharedData19 = * + 1
	.word Map_ObjTableD_00
	.word Map_SharedData19_00
	.word Map_SharedData19_01
	.word Map_SharedData19_02
	.word Map_SharedData19_03
	.word Map_SharedData19_04
	.word Map_SharedData19_05
	.word Map_SharedData19_06
	.byte $00, $00, $AF, $A1
Map_ObjTableE:
Map_LoadObjects_Data4 = * + 1
	.word Map_ObjTableE_00
	.word Map_LoadObjects_Data4_00
	.word Map_LoadObjects_Data4_01
	.word Map_LoadObjects_Data4_02
	.word Map_LoadObjects_Data4_03
	.word Map_LoadObjects_Data4_04
	.word Map_LoadObjects_Data4_05
	.word Map_LoadObjects_Data4_06
	.byte $00, $00, $00, $A2
Map_ObjTableA_00:
	.byte $60, $40, $80, $80, $80, $40, $60, $00, $F0
Map_LoadObjects_Data1_00:
	.byte $60, $80, $80, $80, $60, $60, $00, $00, $00
Map_LoadObjects_Data1_01:
	.byte $A0, $80, $60, $50, $40, $60, $70, $80, $60
Map_LoadObjects_Data1_02:
	.byte $40, $60, $80, $80, $60, $80, $40, $00, $00
Map_LoadObjects_Data1_03:
	.byte $60, $40, $40, $A0, $20, $40, $80, $00, $00
Map_LoadObjects_Data1_04:
	.byte $40, $60, $80, $20, $60, $60, $00, $00, $00
Map_LoadObjects_Data1_05:
	.byte $30, $50, $50, $50, $50, $70, $70, $90, $50
Map_LoadObjects_Data1_06:
	.byte $50, $70, $50, $70, $00, $00, $00, $00, $00, $80, $60, $00, $00, $00, $00, $00
	.byte $00, $F0
Map_ObjTableB_00:
	.byte $01, $00, $00, $01, $00, $00, $01, $00, $00
Map_LoadObjects_Data2_00:
	.byte $00, $00, $00, $01, $00, $01, $00, $00, $00
Map_LoadObjects_Data2_01:
	.byte $00, $00, $00, $00, $00, $01, $01, $00, $01
Map_LoadObjects_Data2_02:
	.byte $00, $00, $00, $00, $00, $01, $01, $00, $00
Map_LoadObjects_Data2_03:
	.byte $00, $00, $01, $01, $01, $00, $01, $00, $00
Map_LoadObjects_Data2_04:
	.byte $00, $00, $00, $01, $00, $00, $00, $00, $00
Map_LoadObjects_Data2_05:
	.byte $00, $00, $00, $00, $00, $00, $01, $01, $01
Map_LoadObjects_Data2_06:
	.byte $00, $00, $00, $00, $00, $00, $00, $00, $00, $01, $00, $00, $00, $00, $00, $00
	.byte $00, $00
Map_ObjTableC_00:
	.byte $00, $40, $60, $60, $E0, $A0, $40, $00, $00
Map_LoadObjects_Data3_00:
	.byte $40, $80, $C0, $00, $A0, $40, $00, $00, $00
Map_LoadObjects_Data3_01:
	.byte $40, $60, $A0, $20, $80, $20, $10, $80, $70
Map_LoadObjects_Data3_02:
	.byte $40, $60, $E0, $C0, $80, $00, $60, $00, $00
Map_LoadObjects_Data3_03:
	.byte $40, $C0, $00, $00, $20, $60, $00, $00, $00
Map_LoadObjects_Data3_04:
	.byte $40, $80, $C0, $00, $E0, $40, $00, $00, $00
Map_LoadObjects_Data3_05:
	.byte $40, $C0, $E0, $A0, $20, $E0, $C0, $A0, $80
Map_LoadObjects_Data3_06:
	.byte $80, $C0, $40, $80, $00, $00, $00, $00, $00, $60, $C0, $00, $00, $00, $00, $00
	.byte $00, $00
Map_ObjTableD_00:
	.byte $03, $04, $04, $04, $03, $05, $05, $00, $00
Map_SharedData19_00:
	.byte $04, $03, $03, $04, $06, $06, $00, $00, $00
Map_SharedData19_01:
	.byte $03, $04, $01, $01, $03, $03, $01, $04, $01
Map_SharedData19_02:
	.byte $04, $04, $03, $03, $07, $07, $07, $00, $00
Map_SharedData19_03:
	.byte $04, $03, $04, $03, $03, $08, $08, $00, $00
Map_SharedData19_04:
	.byte $04, $03, $04, $03, $09, $09, $00, $00, $00
Map_SharedData19_05:
	.byte $02, $02, $02, $04, $04, $03, $03, $03, $02
Map_SharedData19_06:
	.byte $03, $03, $03, $04, $00, $00, $00, $00, $00, $0B, $0B, $00, $00, $00, $00, $00
	.byte $00, $00
Map_ObjTableE_00:
	.byte $00, $00, $00, $00, $00, $02, $07, $00, $00
Map_LoadObjects_Data4_00:
	.byte $00, $00, $00, $00, $02, $07, $00, $00, $00
Map_LoadObjects_Data4_01:
	.byte $00, $00, $05, $09, $00, $00, $00, $00, $00
Map_LoadObjects_Data4_02:
	.byte $00, $00, $07, $09, $03, $03, $07, $00, $00
Map_LoadObjects_Data4_03:
	.byte $00, $00, $0B, $07, $09, $04, $05, $00, $00
Map_LoadObjects_Data4_04:
	.byte $00, $00, $00, $0D, $02, $04, $00, $00, $00
Map_LoadObjects_Data4_05:
	.byte $00, $00, $00, $00, $00, $00, $00, $00, $00
Map_LoadObjects_Data4_06:
	.byte $00, $00, $00, $00, $06, $00, $00, $00, $00, $06, $06, $00, $00, $00, $00, $00
	.byte $00, $00, $03, $04, $05, $01, $03, $05, $01, $01, $00, $00, $00, $00, $00, $00
	.byte $00, $00
; Points Temp_08-0F at the current world's five tables of map objects (Map_ObjTableA-E).
Map_LoadObjects:
	LDA World_Current
	ASL A
	TAX
	LDA Map_ObjTableA,X
	STA Temp_0A
	LDA Map_LoadObjects_Data1,X
	STA Temp_0B
	LDA Map_ObjTableB,X
	STA Temp_0C
	LDA Map_LoadObjects_Data2,X
	STA Temp_0D
	LDA Map_ObjTableC,X
	STA Temp_0E
	LDA Map_LoadObjects_Data3,X
	STA Temp_0F
	LDA Map_ObjTableD,X
	STA Temp_08
	LDA Map_SharedData19,X
	STA Temp_09
	LDA Map_ObjTableE,X
	STA Temp_06
	LDA Map_LoadObjects_Data4,X
	STA Temp_07
	LDY #$08
	LDX World_Current
loc_11_A255:
	LDA (Temp_0A),Y
	STA $059B,Y
	LDA (Temp_0C),Y
	STA $05AD,Y
	LDA (Temp_0E),Y
	STA $05A4,Y
	LDA (Temp_08),Y
	STA $05B6,Y
	LDA (Temp_06),Y
	STA $05BF,Y
	CPY #$08
	BCS loc_11_A281
	LDA $05B6,Y
	CMP #$02
	BEQ loc_11_A2A5
	LDA $7DCE,X
	AND BitMask,Y
	BNE loc_11_A2A0
loc_11_A281:
	LDA $7957
	BEQ loc_11_A2A5
	LDA $05B6,Y
	CMP #$0B
	BEQ loc_11_A2A5
	SEC
	SBC #$03
	CMP #$02
	BCS loc_11_A29B
	LDA $7DD8
	BEQ loc_11_A2A0
	BNE loc_11_A2A5
loc_11_A29B:
	LDA $7DD8
	BEQ loc_11_A2A5
loc_11_A2A0:
	LDA #$00
	STA $05B6,Y
loc_11_A2A5:
	DEY
	BPL loc_11_A255
	RTS
Map_PlacePlayers:
	JSR Map_PlacePlayers_Sub2
	LDX World_Current
	LDA Map_PlacePlayers_Data1,X
	STA $7CF1
	LDA $7974
	BNE loc_11_A2C7
	LDY World_Current
	LDX Player_Current
	JSR Map_PlacePlayers_Sub1
	LDX #$FF
	BNE loc_11_A2D4
loc_11_A2C7:
	LDY World_Current
	LDX $072C
	DEX
loc_11_A2CE:
	JSR Map_PlacePlayers_Sub1
	DEX
	BPL loc_11_A2CE
loc_11_A2D4:
	STX $0478
	LDA #$00
	STA $7976
	STA $7977
	RTS
Map_PlacePlayers_Sub1:
	LDA Map_PositionTable,Y
	STA $797B,X
	STA $7983,X
	LDA #$20
	STA $797F,X
	STA $7987,X
	LDA #$01
	STA $7998,X
	LDA #$00
	STA $797D,X
	STA $7985,X
	STA $7989,X
	STA $798B,X
	STA $798D,X
	STA $798F,X
	STA $0722,X
	STA $0724,X
	RTS
Map_PlacePlayers_Data2:
	.byte $00, $03, $06, $09, $0C, $0F, $12, $15
Map_PlacePlayers_Data3:
	.byte $00, $01, $02, $00, $01, $02, $00, $01, $02, $00, $01, $02, $00, $01, $02, $00
Map_PlacePlayers_Sub2:
	LDY World_Current
	LDA Random_Bytes+1
	AND #$0F
	TAX
	LDA Map_PlacePlayers_Data3,X
	CLC
	ADC Map_PlacePlayers_Data2,Y
	STA $073F
	RTS
	.byte $00, $F0, $02, $FE, $F0, $00, $50, $70, $70, $70, $70, $70, $90, $90, $90, $00
	.byte $00, $00, $00, $00, $00, $00, $00, $00, $40, $40, $40, $40, $40, $40, $80, $80
	.byte $80
Map_StartMusic_Sub4:
	LDA #$00
	STA $0597
	LDA $8B
	AND #$7F
	JSR JumpTable_Dispatch
Map_StartMusic_Sub4_Table1:
	.word $0000
	.word loc_11_A380
	.word loc_11_A3A3
	.word loc_11_A3B6
	.word loc_11_A3EC
	.word loc_11_A412
	.word loc_11_AC75
	.word loc_11_AC75
	.word loc_11_AC75
	.word loc_11_AC75
	.word loc_11_ACAC
loc_11_A380:
	LDA #<Level_Pause
	STA FarCall_Target
	LDA #>Level_Pause
	STA FarCall_Target+1
	LDA #.bank(Level_Pause)
	JSR FarCall_MapC000
	RTS
Map_StartMusic_Sub5:
	LDA $89
	BNE loc_11_A396
	LDA #$20
	STA $89
loc_11_A396:
	LDY #$18
	DEC $89
	AND #$04
	BEQ loc_11_A3A0
	.byte $A0, $19
loc_11_A3A0:
	STY $16
	RTS
loc_11_A3A3:
	LDX Player_Current
	LDA $75,X
	SEC
	SBC #$04
	STA $75,X
	CMP #$F0
	BCC loc_11_A3B3
	INC $8B
loc_11_A3B3:
	JMP Map_DrawNextCard
loc_11_A3B6:
	LDA World_Current
	STA $03DB
	LDY #$08
	LDA #$00
loc_11_A3C0:
	STA $05B6,Y
	DEY
	BPL loc_11_A3C0
	LDA #$08
	STA World_Current
	LDA #$00
	STA $0722,X
	STA $0724,X
	INC $8B
	JMP Map_DrawNextCard
Map_StartMusic_Data11:
	.byte $60, $40, $20, $40, $60, $80, $A0, $80, $00, $60
Map_StartMusic_Data12:
	.byte $40, $60, $80, $A0, $C0, $A0, $80, $60, $00, $80
loc_11_A3EC:
	LDY $03DB
	LDX Player_Current
	LDA Map_StartMusic_Data12,Y
	STA $79,X
	LDA #$00
	STA $77,X
	LDA #$09
	STA Music_Request
	LDX #$91
	STX CHRBank_Regs+4
	LDX #$08
	LDA #$00
loc_11_A409:
	STA $05B6,X
	DEX
	BPL loc_11_A409
	INC $8B
	RTS
loc_11_A412:
	LDA #$00
	STA $0713
	LDY $03DB
	LDX Player_Current
	LDA $75,X
	CLC
	ADC #$04
	STA $75,X
	CMP Map_StartMusic_Data11,Y
	BNE loc_11_A43B
	LDA #$00
	STA $8C
	LDA $8B
	BPL loc_11_A435
	INC $8B
	BNE loc_11_A43B
loc_11_A435:
	LDA #$00
	STA $89
	STA $8B
loc_11_A43B:
	JMP Map_DrawNextCard
Map_StartMusic_Table_0E:
	LDA $072E
	JSR JumpTable_Dispatch
Map_StartMusic_Table_0E_Table1:
	.word loc_11_A44A
	.word loc_11_A465
	.word loc_11_A477
loc_11_A44A:
	LDX Player_Current
	LDA $75,X
	STA $797A
	CLC
	ADC #$10
	STA $86
	LDA $77,X
	STA $87
	LDA $79,X
	STA $88
	INC $072E
	JMP Map_DrawNextCard
loc_11_A465:
	JSR Map_StartMusic_Sub5
	LDA $89
	BNE loc_11_A474
	INC $072E
	LDA #$02
	STA Sound_RequestSFX
loc_11_A474:
	JMP Map_DrawNextCard
loc_11_A477:
	LDA #$01
	STA Temp_00
	JSR Map_StartMusic_Sub6
	LDA $89
	CMP #$20
	BNE loc_11_A498
	LDA #$10
	STA $072B
	LDX Player_Current
	LDA #$00
	STA $073C,X
	STA Map_State
	STA $072E
	RTS
loc_11_A498:
	JSR Map_DrawNextCard
	LDX Player_Current
	LDA $75,X
	CLC
	ADC #$10
	STA Temp_00
	LDA $79,X
	SEC
	SBC Scroll_X
	STA Temp_01
	LDA #$00
	STA Temp_02
	JMP loc_11_A4E3
Map_StartMusic_Data13:
	.byte $FF, $01
Map_StartMusic_Sub6:
	LDA Frame_Counter
	AND #$01
	BNE loc_11_A4DC
	LDA $89
	AND #$10
	LSR A
	LSR A
	LSR A
	LSR A
	TAY
	LDX Player_Current
	LDA $86
	CLC
	ADC Map_StartMusic_Data13,Y
	STA $86
	INC $89
	LDA $89
	AND #$10
	BEQ loc_11_A4DC
	LDA $86
	STA $797A
loc_11_A4DC:
	RTS
Map_StartMusic_Data14:
	.byte $01, $03
Map_StartMusic_Data15:
	.byte $15, $FF
Map_StartMusic_Data16:
	.byte $19, $FF
loc_11_A4E3:
	LDX #$07
loc_11_A4E5:
	TXA
	ASL A
	ASL A
	TAY
	LDA Temp_00
	STA Sprite_RAM,Y
	LDA #$27
	STA Sprite_RAM+1,Y
	LDA #$23
	STA Sprite_RAM+2,Y
	LDA #$00
	STA Sprite_RAM+3,Y
	DEX
	BPL loc_11_A4E5
	LDX Temp_02
	LDA $86
	STA Sprite_RAM+96
	STA Sprite_RAM+100
	LDA Temp_02
	BEQ loc_11_A524
	LDA $797A
	CMP #$F8
	BNE loc_11_A54B
	STA Sprite_RAM+132
	STA Sprite_RAM+136
	STA Sprite_RAM+140
	STA Sprite_RAM+144
	JMP loc_11_A54B
loc_11_A524:
	LDA $89
	AND #$10
	BEQ loc_11_A54B
	LDA $797A
	STA Sprite_RAM+140
	STA Sprite_RAM+144
	SEC
	SBC #$10
	STA Sprite_RAM+132
	STA Sprite_RAM+136
	LDA Sprite_RAM+133
	CMP #$27
	BNE loc_11_A54B
	LDA #$F8
	STA Sprite_RAM+132
	STA Sprite_RAM+136
loc_11_A54B:
	LDA Map_StartMusic_Data14,X
	STA Sprite_RAM+98
	STA Sprite_RAM+102
	LDA Temp_01
	STA Sprite_RAM+99
	CLC
	ADC #$08
	STA Sprite_RAM+103
	LDY Map_StartMusic_Data15,X
	LDA $89
	AND #$10
	BEQ loc_11_A56B
	LDY Map_StartMusic_Data16,X
loc_11_A56B:
	STY Sprite_RAM+97
	INY
	INY
	STY Sprite_RAM+101
	LDA $8A
	BEQ loc_11_A58A
	STY Sprite_RAM+97
	DEY
	DEY
	STY Sprite_RAM+101
	LDA Sprite_RAM+98
	ORA #$40
	STA Sprite_RAM+98
	STA Sprite_RAM+102
loc_11_A58A:
	LDA $86
	STA Sprite_RAM
	STA Sprite_RAM+4
	LDA #$01
	STA Sprite_RAM+1
	LDA #$0B
	STA Sprite_RAM+5
	LDA #$01
	STA Sprite_RAM+2
	STA Sprite_RAM+6
	STA Sprite_RAM+7
	LDA #$08
	STA Sprite_RAM+3
	LDA Temp_01
	AND #$80
	BEQ loc_11_A5BC
	LDA #$F0
	STA Sprite_RAM+3
	LDA #$F8
	STA Sprite_RAM+7
loc_11_A5BC:
	RTS
Map_State4:
	LDX Player_Current
	LDA $C5
	BNE loc_11_A61D
	LDY World_Current
	LDA $75,X
	SEC
	SBC Map_PositionTable,Y
	STA $8E
	LDA $79,X
	SEC
	SBC #$20
	STA $92
	LDA #$00
	STA $98
	STA $93
	STA $8F
	LDA $79,X
	CMP #$20
	BCS loc_11_A5F0
	LDA #$01
	STA $98
	LDA #$FF
	EOR $92
	TAY
	INY
	STY $92
loc_11_A5F0:
	LDY World_Current
	LDA $75,X
	CMP Map_PositionTable,Y
	BCS loc_11_A608
	LDA #$FF
	EOR $8E
	TAY
	INY
	STY $8E
	LDA $98
	ORA #$02
	STA $98
loc_11_A608:
	LDY #$04
loc_11_A60A:
	CLC
	LSR $8E
	ROR $8F
	CLC
	LSR $92
	ROR $93
	DEY
	BPL loc_11_A60A
	LDA #$20
	STA $97
	INC $C5
loc_11_A61D:
	LDA #$80
	STA Sound_RequestSFX3
	LDA $98
	AND #$01
	BEQ loc_11_A63E
	LDA $94
	CLC
	ADC $93
	STA $94
	LDA $79,X
	ADC $92
	STA $79,X
	LDA $77,X
	ADC #$00
	STA $77,X
	JMP loc_11_A651
loc_11_A63E:
	LDA $94
	SEC
	SBC $93
	STA $94
	LDA $79,X
	SBC $92
	STA $79,X
	LDA $77,X
	SBC #$00
	STA $77,X
loc_11_A651:
	LDA $98
	AND #$02
	BEQ loc_11_A667
	LDA $90
	CLC
	ADC $8F
	STA $90
	LDA $75,X
	ADC $8E
	STA $75,X
	JMP loc_11_A674
loc_11_A667:
	LDA $90
	SEC
	SBC $8F
	STA $90
	LDA $75,X
	SBC $8E
	STA $75,X
loc_11_A674:
	DEC $97
	BNE loc_11_A69C
loc_11_A678:
	LDA #$08
	STA Map_State
	LDX Player_Current
	LDA #$00
	STA $C5
	STA a:$008C,X
	STA $798B,X
	STA $798D,X
	LDA $75,X
	STA $7983,X
	LDA $77,X
	STA $7985,X
	LDA $79,X
	STA $7987,X
loc_11_A69C:
	JMP Map_DrawNextCard
Map_State5:
	LDX Player_Current
	LDA $79,X
	SEC
	SBC #$02
	STA $79,X
	LDA $77,X
	SBC #$00
	STA $77,X
	LDA $79,X
	SEC
	SBC Scroll_X
	BNE loc_11_A6C4
	LDA #$00
	STA $0722,X
	STA $0724,X
	STA $797D,X
	INC Map_State
loc_11_A6C4:
	LDA #$80
	STA Sound_RequestSFX3
	JSR Map_SharedSub3
	JMP Map_DrawNextCard
Map_SharedSub3:
	LDX Player_Current
	LDA $75,X
	STA Sprite_RAM
	STA Sprite_RAM+4
	LDA #$01
	STA Sprite_RAM+1
	LDA #$0B
	STA Sprite_RAM+5
	LDA #$00
	STA Sprite_RAM+2
	STA Sprite_RAM+6
	STA Sprite_RAM+7
	LDA #$08
	STA Sprite_RAM+3
	LDA $79,X
	SEC
	SBC Scroll_X
	AND #$80
	BEQ loc_11_A707
	LDA #$F0
	STA Sprite_RAM+3
	LDA #$F8
	STA Sprite_RAM+7
loc_11_A707:
	RTS
Map_State6:
	LDX Player_Current
	LDA #$F0
	STA $79,X
	LDY World_Current
	LDA Map_PositionTable,Y
	STA $75,X
	INC Map_State
	JMP loc_11_A6C4
Map_State7:
	LDX Player_Current
	LDA $79,X
	SEC
	SBC #$02
	STA $79,X
	CMP #$20
	BNE loc_11_A72E
	JMP loc_11_A678
loc_11_A72E:
	LDA #$80
	STA Sound_RequestSFX3
	JMP loc_11_A6C4
Map_StartMusic_Table_02:
	LDX Player_Current
	LDA $C5
	BEQ loc_11_A740
	JMP loc_11_A7FC
loc_11_A740:
	LDY #$08
loc_11_A742:
	LDA $05B6,Y
	BNE loc_11_A74D
loc_11_A747:
	DEY
	BPL loc_11_A742
	JMP loc_11_A765
loc_11_A74D:
	LDA $75,X
	CMP $059B,Y
	BNE loc_11_A747
	LDA $77,X
	CMP $05AD,Y
	BNE loc_11_A747
	LDA $79,X
	CMP $05A4,Y
	BNE loc_11_A747
	JMP loc_11_A747
loc_11_A765:
	LDA $7983,X
	SEC
	SBC $75,X
	STA $8E
	LDA $7985,X
	CMP $77,X
	BEQ loc_11_A778
	BCS loc_11_A77F
	BCC loc_11_A793
loc_11_A778:
	LDA $7987,X
	CMP $79,X
	BCC loc_11_A793
loc_11_A77F:
	LDA $7987,X
	SEC
	SBC $79,X
	STA $93
	LDA $7985,X
	SBC $77,X
	STA $92
	LDY #$00
	JMP loc_11_A7A4
loc_11_A793:
	LDA $79,X
	SEC
	SBC $7987,X
	STA $93
	LDA $77,X
	SBC $7985,X
	STA $92
	LDY #$01
loc_11_A7A4:
	STY $98
	LDA #$00
	STA $94
	STA $8F
	LDA $7983,X
	CMP $75,X
	BCS loc_11_A7C1
	LDA #$FF
	EOR $8E
	TAY
	INY
	STY $8E
	LDA $98
	ORA #$02
	STA $98
loc_11_A7C1:
	LDA $92
	BNE loc_11_A7DF
	LDA $79,X
	SEC
	SBC Scroll_X
	TAY
	LDA $98
	AND #$01
	BNE loc_11_A7D9
	TYA
	CLC
	ADC $93
	BCC loc_11_A7E5
	BCS loc_11_A7DF
loc_11_A7D9:
	TYA
	SEC
	SBC $93
	BCS loc_11_A7E5
loc_11_A7DF:
	INC $072B
	JMP loc_11_A891
loc_11_A7E5:
	LDY #$04
loc_11_A7E7:
	CLC
	LSR $8E
	ROR $8F
	CLC
	LSR $92
	ROR $93
	ROR $94
	DEY
	BPL loc_11_A7E7
	LDA #$20
	STA $97
	INC $C5
loc_11_A7FC:
	LDA $97
	BEQ loc_11_A859
	LDA #$80
	STA Sound_RequestSFX3
	LDA $98
	AND #$01
	BNE loc_11_A821
	LDA $95
	CLC
	ADC $94
	STA $95
	LDA $79,X
	ADC $93
	STA $79,X
	LDA $77,X
	ADC $92
	STA $77,X
	JMP loc_11_A834
loc_11_A821:
	LDA $95
	SEC
	SBC $94
	STA $95
	LDA $79,X
	SBC $93
	STA $79,X
	LDA $77,X
	SBC $92
	STA $77,X
loc_11_A834:
	LDA $98
	AND #$02
	BNE loc_11_A84A
	LDA $90
	CLC
	ADC $8F
	STA $90
	LDA $75,X
	ADC $8E
	STA $75,X
	JMP loc_11_A857
loc_11_A84A:
	LDA $90
	SEC
	SBC $8F
	STA $90
	LDA $75,X
	SBC $8E
	STA $75,X
loc_11_A857:
	DEC $97
loc_11_A859:
	JSR Map_DrawNextCard
	LDA $97
	ORA $053D
	ORA $0710
	BNE loc_11_A890
	LDA #$0B
	STA $072B
	LDX Player_Current
	LDA $75,X
	STA $797B,X
	LDA $77,X
	STA $797D,X
	LDA $79,X
	STA $797F,X
	LDA $798B,X
	STA $0722,X
	LDA $798D,X
	STA $0724,X
	LDA #$00
	STA $C5
	STA $073C,X
loc_11_A890:
	RTS
loc_11_A891:
	LDX Player_Current
	LDA $98
	AND #$01
	BEQ loc_11_A8B1
	LDA $79,X
	SEC
	SBC #$02
	STA $79,X
	LDA $77,X
	SBC #$00
	STA $77,X
	LDA $79,X
	SEC
	SBC Scroll_X
	BEQ loc_11_A8C7
	JMP loc_11_A8D6
loc_11_A8B1:
	LDA $79,X
	CLC
	ADC #$02
	STA $79,X
	LDA $77,X
	ADC #$00
	STA $77,X
	LDA $79,X
	SEC
	SBC Scroll_X
	CMP #$F0
	BNE loc_11_A8D6
loc_11_A8C7:
	LDA $798B,X
	STA $0722,X
	LDA $798D,X
	STA $0724,X
	INC $072B
loc_11_A8D6:
	LDA #$80
	STA Sound_RequestSFX3
	JSR Map_SharedSub3
	JMP Map_DrawNextCard
Map_StartMusic_Table_04:
	LDX Player_Current
	LDA $7983,X
	STA $75,X
	LDA $7985,X
	STA $77,X
	LDA $98
	AND #$01
	BEQ loc_11_A90E
	LDY #$F0
	LDA Scroll_X
	BEQ loc_11_A909
	LDA $7987,X
	CLC
	ADC Scroll_X
	LDA $7985,X
	ADC #$00
	STA $77,X
	LDY #$70
loc_11_A909:
	STY $79,X
	JMP loc_11_A923
loc_11_A90E:
	LDA Scroll_X
	BEQ loc_11_A91F
	LDA $7987,X
	SEC
	SBC Scroll_X
	LDA $7985,X
	SBC #$00
	STA $77,X
loc_11_A91F:
	LDA Scroll_X
	STA $79,X
loc_11_A923:
	LDA #$80
	STA Sound_RequestSFX3
	INC $072B
	JMP loc_11_A8D6
Map_StartMusic_Table_05:
	LDX Player_Current
	LDA $98
	AND #$01
	BEQ loc_11_A94E
	LDA $79,X
	SEC
	SBC #$02
	STA $79,X
	LDA $77,X
	SBC #$00
	STA $77,X
	LDA $79,X
	CMP $7987,X
	BEQ loc_11_A962
	JMP loc_11_A97D
loc_11_A94E:
	LDA $79,X
	CLC
	ADC #$02
	STA $79,X
	LDA $77,X
	ADC #$00
	STA $77,X
	LDA $79,X
	CMP $7987,X
	BNE loc_11_A97D
loc_11_A962:
	LDA #$0B
	STA $072B
	LDA $75,X
	STA $797B,X
	LDA $77,X
	STA $797D,X
	LDA $79,X
	STA $797F,X
	LDA #$00
	STA $C5
	STA $073C,X
loc_11_A97D:
	JMP loc_11_A8D6
Map_StartMusic_Data17:
	.byte $2B
Map_StartMusic_Data18:
	.byte $3D, $2B, $39, $2B, $35, $2B, $31, $2D, $2F, $2D, $2F, $25, $25, $27, $27, $25
	.byte $25
Map_StartMusic_Data19:
	.byte $50, $E6, $BD, $E0
Map_StartMusic_Data20:
	.byte $50, $E0, $BC, $5F
Map_StartMusic_Data21:
	.byte $67, $EB, $6A, $65, $50, $5F, $5E, $E6, $69, $EC
Map_StartMusic_Data22:
	.byte $60, $EE, $5A, $63, $41, $41, $5D, $E8, $59, $ED
Map_StartMusic_Table_07:
	LDA $7978
	BEQ loc_11_A9B8
	INC $7973
	BNE loc_11_A9F3
loc_11_A9B8:
	JSR Map_PointPlayerScreen
	LDX #$03
loc_11_A9BD:
	CMP Map_StartMusic_Data20,X
	BEQ loc_11_A9C8
	DEX
	BPL loc_11_A9BD
	JMP loc_11_A9CB
loc_11_A9C8:
	INC $7973
loc_11_A9CB:
	JSR Map_PointPlayerScreen
	AND #$C0
	CLC
	ROL A
	ROL A
	ROL A
	TAY
	LDX #$03
	LDA $E5
loc_11_A9D9:
	CMP Map_StartMusic_Data19,X
	BEQ loc_11_A9E6
	DEX
	BPL loc_11_A9D9
	CMP $7CE7,Y
	BCC loc_11_A9F3
loc_11_A9E6:
	LDA $20
	BEQ loc_11_A9F6
	LDA Frame_Counter
	AND #$03
	BEQ loc_11_AA02
loc_11_A9F0:
	JMP loc_11_AA83
loc_11_A9F3:
	JMP loc_11_AAC9
loc_11_A9F6:
	LDA #$07
	STA $20
	LDA #$08
	STA Sound_RequestSFX6
	JMP loc_11_A9F0
loc_11_AA02:
	INC $20
	LDA $20
	CMP #$07
	BEQ loc_11_AA12
	CMP #$0A
	BNE loc_11_A9F0
	LDA #$00
	STA $20
loc_11_AA12:
	LDX Player_Current
	LDA $77,X
	ASL A
	TAY
	LDA TileMem_ScreenPtrs,Y
	CLC
	ADC #$F0
	STA TileMem_Ptr
	LDA TileMem_ScreenPtrs+1,Y
	ADC #$00
	STA TileMem_Ptr+1
	LDA $79,X
	LSR A
	LSR A
	LSR A
	LSR A
	ORA $75,X
	TAY
	LDA (TileMem_Ptr),Y
	PHA
	AND #$C0
	LSR A
	LSR A
	LSR A
	LSR A
	LSR A
	TAX
	LDA Player_Current
	BEQ loc_11_AA42
	INX
loc_11_AA42:
	PLA
	PHA
	AND #$F0
	CMP #$20
	BCS loc_11_AA4F
	PLA
	ORA #$10
	BNE loc_11_AA5F
loc_11_AA4F:
	PLA
	LDX #$09
loc_11_AA52:
	CMP Map_StartMusic_Data21,X
	BNE loc_11_AA5C
	LDA Map_StartMusic_Data22,X
	BNE loc_11_AA5F
loc_11_AA5C:
	DEX
	BPL loc_11_AA52
loc_11_AA5F:
	STA (TileMem_Ptr),Y
	STA $E5
	TYA
	PHA
	JSR Map_CardBonusCheck
	LDA $0786
	AND #$30
	STA $7C1B
	LDY Player_Current
	LDX $79,Y
	LDA a:$0075,Y
	JSR Map_QueueTileChange
	PLA
	TAY
	JSR Map_TileNeighbors
	JMP loc_11_AAC9
loc_11_AA83:
	LDX Player_Current
	LDA $75,X
	STA Temp_00
	LDA $79,X
	STA Temp_01
	LDY $20
	CPY #$07
	BCC loc_11_AAC3
	LDA Temp_00
	STA Sprite_RAM+96
	STA Sprite_RAM+100
	DEY
	TYA
	ASL A
	TAY
	LDA Map_StartMusic_Data17,Y
	STA Sprite_RAM+97
	STA Sprite_RAM+101
	LDA #$03
	STA Sprite_RAM+98
	LDA #$43
	STA Sprite_RAM+102
	LDA Temp_01
	SEC
	SBC Scroll_X
	STA Sprite_RAM+99
	ORA #$08
	STA Sprite_RAM+103
loc_11_AAC0:
	JMP loc_11_AB37
loc_11_AAC3:
	JSR Map_StartMusic_Sub7
	JMP loc_11_AB45
loc_11_AAC9:
	LDA $7978
	BNE loc_11_AAC0
	LDY #$08
	LDX Player_Current
loc_11_AAD3:
	LDA $05B6,Y
	BEQ loc_11_AAF1
	LDA $059B,Y
	STA Temp_00
	CMP $75,X
	BNE loc_11_AAF1
	LDA $05AD,Y
	CMP $77,X
	BNE loc_11_AAF1
	LDA $05A4,Y
	STA Temp_01
	CMP $79,X
	BEQ loc_11_AAF7
loc_11_AAF1:
	DEY
	BPL loc_11_AAD3
	JMP loc_11_AB37
loc_11_AAF7:
	STY $D7
	LDA $20
	BNE loc_11_AB02
	LDA #$80
	STA Sound_RequestSFX
loc_11_AB02:
	LDA Frame_Counter
	AND #$03
	BNE loc_11_AAC3
	INC $20
	LDA $20
	CMP #$08
	BNE loc_11_AAC3
	CPY #$08
	BCS loc_11_AB2E
	LDX World_Current
	LDA $7DCE,X
	ORA BitMask,Y
	STA $7DCE,X
	LDA $05B6,Y
	CMP #$03
	BEQ loc_11_AB2B
	CMP #$04
	BNE loc_11_AB2E
loc_11_AB2B:
	INC $045F
loc_11_AB2E:
	LDA #$00
	STA $05B6,Y
	STA $20
	STA $D7
loc_11_AB37:
	LDA $20
	BNE loc_11_AB45
	LDA #$00
	STA $7978
	LDA #$08
	STA $072B
loc_11_AB45:
	JMP Map_ObjectsRun
Map_QueueTileChange:
	JSR PPU_AddrFromTilePos
	LDX PPU_BufferLen
	LDA Temp_0E
	STA PPU_Buffer,X
	STA PPU_Buffer+5,X
	LDA Temp_0F
	STA PPU_Buffer+1,X
	CLC
	ADC #$20
	STA PPU_Buffer+6,X
	LDA #$02
	STA PPU_Buffer+2,X
	STA PPU_Buffer+7,X
	JSR Map_TileInfo
	LDX PPU_BufferLen
	LDA Temp_00
	STA PPU_Buffer+3,X
	LDA Temp_01
	STA PPU_Buffer+8,X
	LDA Temp_02
	STA PPU_Buffer+4,X
	LDA Temp_03
	STA PPU_Buffer+9,X
	LDA #$00
	STA PPU_Buffer+10,X
	LDA PPU_BufferLen
	CLC
	ADC #$0A
	STA PPU_BufferLen
	RTS
Map_StartMusic_Sub7:
	LDA Temp_00
	SEC
	SBC #$08
	STA Sprite_RAM+96
	STA Sprite_RAM+100
	STA Sprite_RAM+104
	STA Sprite_RAM+108
	CLC
	ADC #$10
	STA Sprite_RAM+112
	STA Sprite_RAM+116
	STA Sprite_RAM+120
	STA Sprite_RAM+124
	LDY #$00
	LDA Temp_01
	SEC
	SBC Scroll_X
	SEC
	SBC #$08
loc_11_ABBC:
	STA Sprite_RAM+99,Y
	STA Sprite_RAM+115,Y
	CLC
	ADC #$08
	INY
	INY
	INY
	INY
	CPY #$10
	BNE loc_11_ABBC
	LDA #$03
	STA Sprite_RAM+98
	STA Sprite_RAM+102
	LDA #$43
	STA Sprite_RAM+106
	STA Sprite_RAM+110
	LDA #$83
	STA Sprite_RAM+114
	STA Sprite_RAM+118
	LDA #$C3
	STA Sprite_RAM+122
	STA Sprite_RAM+126
	LDX $20
	DEX
	TXA
	ASL A
	TAX
	BPL loc_11_ABF9
	LDX #$00
	BEQ loc_11_ABFF
loc_11_ABF9:
	CPX #$0C
	BCC loc_11_ABFF
	LDX #$0A
loc_11_ABFF:
	LDA Map_StartMusic_Data17,X
	STA Sprite_RAM+97
	STA Sprite_RAM+109
	STA Sprite_RAM+113
	STA Sprite_RAM+125
	LDA Map_StartMusic_Data18,X
	STA Sprite_RAM+101
	STA Sprite_RAM+105
	STA Sprite_RAM+117
	STA Sprite_RAM+121
	RTS
Map_StartMusic_Table_09:
	LDA a:$008B
	BNE loc_11_AC6F
	LDY Map_TileLimits
	LDA $7D4E,Y
	AND #$20
	BNE loc_11_AC69
	LDA $045F
	PHA
	LDA $0460
	PHA
	LDA $7DD8
	BEQ loc_11_AC61
	LDA #<Map_StartMusic_Sub3
	STA FarCall_Target
	LDA #>Map_StartMusic_Sub3
	STA FarCall_Target+1
	LDA #$0C
	JSR FarCall_MapA000
	LDA $7C1B
	BEQ loc_11_AC61
	LDA $045F
	CMP $0460
	BNE loc_11_AC61
	LDA #$82
	STA a:$008B
	LDA #$04
	STA Sound_RequestSFX
	INC $7973
loc_11_AC61:
	PLA
	STA $0460
	PLA
	STA $045F
loc_11_AC69:
	INC $072B
	JMP Map_DrawNextCard
loc_11_AC6F:
	JSR Map_StartMusic_Sub4
	JMP Map_DrawNextCard
loc_11_AC75:
	LDA $072B
	CMP #$0D
	BEQ loc_11_AC82
	CMP #$09
	BEQ loc_11_AC82
	BNE loc_11_ACA9
loc_11_AC82:
	LDA #$00
	STA $20
	LDA #$01
	LDY $8B
	CPY #$86
	BNE loc_11_AC95
	LDA #$08
	STA Sound_RequestSFX3
	LDA #$00
loc_11_AC95:
	STA $0711
	LDA $8B
	AND #$7F
	SEC
	SBC #$05
	STA $0741
	LDA #$08
	STA $072B
	INC $8B
loc_11_ACA9:
	JMP Map_DrawNextCard
loc_11_ACAC:
	LDA #$0C
	STA $072B
	LDY Map_TileLimits
loc_11_ACB4:
	LDA $7D4E,Y
	ORA #$20
	STA $7D4E,Y
	INY
	CPY Map_TileLimits+1
	BNE loc_11_ACB4
	JMP loc_11_A435
; No caller found.
Map_FindObjectSlot:
	LDY #$02
loc_11_ACC7:
	LDA $05B6,Y
	BEQ loc_11_ACD0
	INY
	JMP loc_11_ACC7
loc_11_ACD0:
	RTS
Map_ObjectsUpdate_Data1:
	.byte $00, $00, $00, $00, $00, $20, $20, $20, $20, $20, $00, $20
Map_ObjectsUpdate:
	LDA $7973
	BNE loc_11_AD12
	LDY #$08
	STY Temp_0C
	LDA $072B
	CMP #$0B
	BNE loc_11_AD04
	LDA $0596
	BNE loc_11_AD04
loc_11_ACF2:
	LDA $05B6,Y
	BEQ loc_11_ACFE
	TAX
	LDA Map_ObjectsUpdate_Data1,X
	STA $053C,Y
loc_11_ACFE:
	DEY
	BPL loc_11_ACF2
	INC $0596
loc_11_AD04:
	LDX Temp_0C
	LDA $05B6,X
	BEQ loc_11_AD0E
	JSR Map_ObjectUpdate
loc_11_AD0E:
	DEC Temp_0C
	BPL loc_11_AD04
loc_11_AD12:
	RTS
Map_ObjectUpdate:
	JSR Map_ObjectTilePos
	LDY $072B
	CPY #$0B
	BNE loc_11_AD22
	LDY $053C,X
	BEQ loc_11_AD12
loc_11_AD22:
	LDA $05B6,X
	JSR JumpTable_Dispatch
Map_ObjectUpdate_Table:
	.word loc_11_AD12
	.word loc_11_AD12
	.word loc_11_AD12
	.word loc_11_AD12
	.word loc_11_AD12
	.word loc_11_AD8C
	.word loc_11_AD8C
	.word loc_11_AD8C
	.word loc_11_AD8C
	.word loc_11_AD8C
	.word loc_11_AD8C
	.word loc_11_AD8C
Map_ObjectUpdate_Data1:
	.byte $00, $00, $01, $FF
Map_ObjectUpdate_Data2:
	.byte $01, $FF, $00, $00
Map_ObjectUpdate_Data3:
	.byte $00, $FF, $00, $00
Map_ObjectUpdate_Data4:
	.byte $F8, $F9, $FA, $FB, $FC, $FD, $FE, $FF, $00, $01, $02, $03, $04, $05, $06, $07
	.byte $08, $07, $06, $05, $04, $03, $02, $01, $00, $FF, $FE, $FD, $FC, $FB, $FA, $F9
Map_ObjectUpdate_Data5:
	.byte $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF
	.res 17, $00
	.byte $FF, $FF, $FF, $FF, $FF, $FF, $FF
loc_11_AD8C:
	LDA $072B
	CMP #$0D
	BNE loc_11_ADD5
	LDA $05B6,X
	TXA
	AND #$01
	STA Temp_0F
	LDA $053C
	AND #$10
	LSR A
	LSR A
	LSR A
	LSR A
	STA $052D,X
	LDA Temp_0F
	BEQ loc_11_ADB1
	EOR $052D,X
	STA $052D,X
loc_11_ADB1:
	LDA Temp_0F
	ASL A
	ASL A
	ASL A
	ASL A
	STA Temp_0F
	LDA $053C
	AND #$1F
	EOR Temp_0F
	TAY
	LDA $05A4,X
	CLC
	ADC Map_ObjectUpdate_Data4,Y
	STA $050F,X
	LDA $051E,X
	ADC Map_ObjectUpdate_Data5,Y
	STA $051E,X
loc_11_ADD4:
	RTS
loc_11_ADD5:
	CMP #$0B
	BNE loc_11_ADD4
	LDA $049F
	BNE loc_11_AE4D
	LDY Temp_0C
	LDX #$01
loc_11_ADE2:
	LDA $75,X
	CMP $0500,Y
	BNE loc_11_AE09
	LDA $77,X
	CMP $051E,Y
	BNE loc_11_AE09
	LDA $79,X
	CMP $050F,Y
	BNE loc_11_AE09
	LDA $0713
	BEQ loc_11_AE03
	LDA #$00
	STA $0713
	BEQ loc_11_AE09
loc_11_AE03:
	LDA #$00
	STA $053C,Y
	RTS
loc_11_AE09:
	DEX
	BPL loc_11_ADE2
	LDA $053C,Y
	AND #$1F
	BNE loc_11_AE1B
	LDA Random_Bytes+1,Y
	AND #$03
	JSR Map_ObjRandomStep
loc_11_AE1B:
	LDY Temp_0C
	LDA $05B6,Y
	BEQ loc_11_AE4D
	LDA Frame_Counter
	AND #$0F
	BNE loc_11_AE2D
	LDA #$10
	STA Sound_RequestSFX3
loc_11_AE2D:
	LDX $052D,Y
	LDA $0500,Y
	CLC
	ADC Map_ObjectUpdate_Data1,X
	STA $0500,Y
	LDA $050F,Y
	CLC
	ADC Map_ObjectUpdate_Data2,X
	STA $050F,Y
	LDA $051E,Y
	ADC Map_ObjectUpdate_Data3,X
	STA $051E,Y
loc_11_AE4D:
	LDX Temp_0C
	JSR Map_ObjCopyPos
	DEC $053C,X
	BNE loc_11_AE87
	LDA $049F
	BNE loc_11_AE87
	LDY #$0D
loc_11_AE5E:
	CPY Temp_0C
	BEQ loc_11_AE84
	LDA $05B6,Y
	BEQ loc_11_AE84
	LDA $053C,Y
	BNE loc_11_AE84
	LDA $0500,Y
	CMP $0500,X
	BNE loc_11_AE84
	LDA $051E,Y
	CMP $051E,X
	BNE loc_11_AE84
	LDA $050F,Y
	CMP $050F,X
	BEQ loc_11_AE88
loc_11_AE84:
	DEY
	BNE loc_11_AE5E
loc_11_AE87:
	RTS
loc_11_AE88:
	LDA #$20
	STA $053C,X
	CPY #$01
	BEQ loc_11_AE96
	LDA #$20
	STA $053C,Y
loc_11_AE96:
	RTS
; No caller found.
Map_ObjMode0B:
	LDA $072B
	CMP #$0B
	BNE loc_11_AE96
	JMP loc_11_AE4D
Map_ObjCopyPos:
	LDA $050F,X
	STA $05A4,X
	LDA $051E,X
	STA $05AD,X
	RTS
LevelGen_B11_Variable_Data1:
	.byte $00, $00, $10, $F0, $00, $00, $20, $E0
LevelGen_B11_Variable_Data2:
	.byte $10, $F0, $00, $00, $20, $E0, $00, $00
LevelGen_B11_Variable_Data3:
	.byte $00, $FF, $00, $00, $00, $FF, $00
LevelGen_B11_Variable_Data4:
	.byte $00, $40, $41, $00, $01, $BB, $B4, $BC, $E8, $5F, $DF, $60, $80, $81, $C0, $C1
	.byte $EE, $E5, $6A, $65, $63, $5E
LevelGen_B11_Variable_Data5:
	.byte $5D, $50, $E0, $C9, $66
Map_ObjRandomStep:
	STA Temp_00
	LDA #$04
	STA Temp_01
loc_11_AEE6:
	LDY Temp_0C
	DEC Temp_00
	LDA Random_Bytes+1,Y
	ASL A
	BCC loc_11_AEF4
	INC Temp_00
	INC Temp_00
loc_11_AEF4:
	LDA Temp_00
	AND #$03
	STA Temp_00
	EOR $052D,Y
	CMP #$01
	BEQ loc_11_AEE6
	DEC Temp_01
	BPL LevelGen_B11_Variable
	LDA #$00
	STA $053C,Y
	PLA
	PLA
	RTS
LevelGen_B11_Variable:
	BNE loc_11_AF16
	LDA $052D,Y
	EOR #$01
	STA Temp_00
loc_11_AF16:
	LDX Temp_00
	JSR LevelGen_B11_Variable_Sub1
	LDA Temp_00
	ASL A
	TAX
	LDA Map_TileColumnPtrs,X
	STA Temp_0E
	LDA Map_TileColumnPtrs+1,X
	STA Temp_0F
	LDY Temp_02
	LDA (TileMem_Ptr),Y
	LDY #$0C
loc_11_AF2F:
	CMP (Temp_0E),Y
	BEQ loc_11_AF38
	DEY
	BPL loc_11_AF2F
	BMI loc_11_AEE6
loc_11_AF38:
	LDY Temp_0C
	LDA Temp_00
	CLC
	ADC #$04
	TAX
	JSR LevelGen_B11_Variable_Sub1
	LDY Temp_02
	LDA (TileMem_Ptr),Y
	LDY #$16
loc_11_AF49:
	CMP LevelGen_B11_Variable_Data4,Y
	BNE loc_11_AF51
	JMP loc_11_AEE6
loc_11_AF51:
	DEY
	BNE loc_11_AF49
	LDX Temp_0C
	LDY #$04
loc_11_AF58:
	CMP LevelGen_B11_Variable_Data5,Y
	BEQ loc_11_AF6D
	DEY
	BNE loc_11_AF58
	PHA
	ASL A
	ROL A
	ROL A
	AND #$03
	TAY
	PLA
	CMP $7CE7,Y
	BCC loc_11_AF78
loc_11_AF6D:
	LDA #$20
	CMP $053C,X
	BNE loc_11_AF78
	ASL A
	STA $053C,X
loc_11_AF78:
	LDA Temp_00
	STA $052D,X
	RTS
LevelGen_B11_Variable_Sub1:
	LDA $0500,Y
	CLC
	ADC LevelGen_B11_Variable_Data1,X
	STA Temp_02
	LDA $050F,Y
	CLC
	ADC LevelGen_B11_Variable_Data2,X
	STA Temp_03
	LDA $051E,Y
	ADC LevelGen_B11_Variable_Data3,X
	ASL A
	TAX
	LDA TileMem_ScreenPtrs,X
	CLC
	ADC #$F0
	STA TileMem_Ptr
	LDA TileMem_ScreenPtrs+1,X
	ADC #$00
	STA TileMem_Ptr+1
	LDA Temp_03
	LSR A
	LSR A
	LSR A
	LSR A
	ORA Temp_02
	STA Temp_02
	RTS
Map_ObjectsRun_Data1:
	.byte $08, $60, $10, $58, $18, $50, $20, $48, $28, $40, $30, $38
Map_ObjectsRun:
	JSR Map_ObjectsUpdate
	JSR Map_ObjectsSpecial
	LDA #$0D
	STA Temp_0C
	INC $04A1
	LDA $04A1
	CMP #$0B
	BCC loc_11_AFD7
	LDA #$00
	STA $04A1
loc_11_AFD7:
	LDA #$00
	STA Temp_05
	LDY Temp_0C
	BEQ loc_11_AFF1
	DEY
	TYA
	CLC
	ADC $04A1
	CMP #$0B
	BCC loc_11_AFEB
	SBC #$0B
loc_11_AFEB:
	TAX
	LDA Map_ObjectsRun_Data1,X
	STA Temp_05
loc_11_AFF1:
	LDX Temp_0C
	LDA $0587,X
	BEQ loc_11_AFFB
	JSR Map_ObjectCheck
loc_11_AFFB:
	DEC Temp_0C
	BPL loc_11_AFD7
loc_11_AFFF:
	LDA $072B
	CMP #$0D
	BNE loc_11_B00F
	LDA Frame_Counter
	AND #$03
	BNE loc_11_B00F
	INC $053C
loc_11_B00F:
	RTS
Map_ObjectCheck:
	LDA $05B6,X
	BEQ loc_11_B00F
	CPX $D7
	BNE loc_11_B01E
	CPX #$00
	BEQ loc_11_B01E
	RTS
loc_11_B01E:
	LDY Temp_05
	LDA $0500,X
	STA Sprite_RAM+152,Y
	STA Sprite_RAM+156,Y
	LDA $050F,X
	SEC
	SBC Scroll_X
	STA Sprite_RAM+155,Y
	CLC
	ADC #$08
	STA Sprite_RAM+159,Y
	LDX Temp_0C
	LDA $05B6,X
	STA Temp_07
	JSR JumpTable_Dispatch
Map_ObjectCheck_Table:
	.word loc_11_AD12
	.word Map_ObjectCheck_Table_01
	.word loc_11_B05A
	.word loc_11_B05A
	.word loc_11_B05A
	.word loc_11_B166
	.word loc_11_B166
	.word loc_11_B166
	.word loc_11_B166
	.word loc_11_B166
	.word loc_11_B166
	.word loc_11_B166
loc_11_B05A:
	LDX Temp_0C
	LDA Frame_Counter
	AND #$03
	BNE loc_11_B071
	INC $052D,X
	LDA $052D,X
	CMP #$03
	BCC loc_11_B071
	LDA #$00
	STA $052D,X
loc_11_B071:
	LDA $052D,X
	ASL A
	ASL A
	CLC
	ADC #$A1
	LDY $05B6,X
	CPY #$03
	BEQ loc_11_B084
	CPY #$04
	BNE loc_11_B087
loc_11_B084:
	CLC
	ADC #$10
loc_11_B087:
	LDY Temp_05
	STA Sprite_RAM+153,Y
	CLC
	ADC #$02
	STA Sprite_RAM+157,Y
	LDA #$02
	LDY $05B6,X
	CPY #$03
	BNE loc_11_B09D
	LDA #$01
loc_11_B09D:
	LDY Temp_05
	STA Sprite_RAM+154,Y
	STA Sprite_RAM+158,Y
	LDA Pad_PressedNow
	BPL loc_11_B0BB
	JSR Map_PlayerMoveInput
	BCC loc_11_B0BB
	LDA StatusBar_Step
	BNE loc_11_B0BB
	LDA #$0D
	STA $072B
	JMP loc_11_B1D2
loc_11_B0BB:
	RTS
Map_ObjectCheck_Data1:
	.byte $08, $0C, $11, $4C, $08, $08, $00, $00, $08, $4C, $11, $0C, $08, $08, $00, $00
	.byte $05, $08, $08, $08, $08, $08, $08, $14, $88, $54, $08, $08, $08, $08
Map_ObjectCheck_Table_01:
	LDX Temp_0C
	LDA Music_Segment
	CMP #$0E
	BNE loc_11_B108
	LDA Frame_Counter
	AND #$0F
	BNE loc_11_B0EC
	INC $052D,X
loc_11_B0EC:
	LDY $052D,X
	LDA Map_ObjectCheck_Data1,Y
	PHA
	LDY Temp_05
	AND #$3F
	ORA #$81
	STA Sprite_RAM+153,Y
	CLC
	ADC #$02
	STA Sprite_RAM+157,Y
	PLA
	AND #$C0
	JMP loc_11_B126
loc_11_B108:
	LDA #$00
	STA $052D,X
	LDY Temp_05
	LDA Frame_Counter
	AND #$20
	LSR A
	LSR A
	LSR A
	CLC
	ADC #$81
	STA Sprite_RAM+153,Y
	CLC
	ADC #$02
	STA Sprite_RAM+157,Y
	LDA Frame_Counter
	AND #$40
loc_11_B126:
	ORA #$01
	STA Sprite_RAM+154,Y
	STA Sprite_RAM+158,Y
	AND #$40
	BEQ loc_11_B140
	LDA Sprite_RAM+153,Y
	PHA
	LDA Sprite_RAM+157,Y
	STA Sprite_RAM+153,Y
	PLA
	STA Sprite_RAM+157,Y
loc_11_B140:
	JMP loc_11_B1D2
Map_ObjectCheck_Data2:
	.byte $99
Map_ObjectCheck_Data3:
	.byte $9B, $99, $9D, $AD, $AF, $BD, $BF, $C1, $C3, $C5, $C7, $C9, $CB, $CD, $CF, $D1
	.byte $D3, $D5, $D7, $D9, $DB, $DD, $DF, $E1, $E3, $E5, $E7
Map_ObjectCheck_Data4:
	.byte $01, $01, $01, $01, $01, $01, $01
loc_11_B166:
	LDX Temp_0C
	LDA $05B6,X
	SEC
	SBC #$05
	ASL A
	ASL A
	STA Temp_00
	LDA $053C,X
	LSR A
	LDY $072B
	CPY #$0D
	BNE loc_11_B180
	LDA $053C
loc_11_B180:
	AND #$02
	CLC
	ADC Temp_00
	TAX
	LDY Temp_05
	LDA Map_ObjectCheck_Data2,X
	STA Sprite_RAM+153,Y
	LDA Map_ObjectCheck_Data3,X
	STA Sprite_RAM+157,Y
	LDX Temp_0C
	LDA $05B6,X
	SEC
	SBC #$05
	TAX
	LDA Map_ObjectCheck_Data4,X
	STA Sprite_RAM+154,Y
	LDA Map_ObjectCheck_Data4,X
	STA Sprite_RAM+158,Y
	LDX Temp_0C
	LDA $052D,X
	BNE loc_11_B1D2
	LDA Sprite_RAM+157,Y
	CMP Sprite_RAM+153,Y
	BEQ loc_11_B1D2
	LDX Sprite_RAM+153,Y
	STA Sprite_RAM+153,Y
	TXA
	STA Sprite_RAM+157,Y
	LDA Sprite_RAM+154,Y
	EOR #$40
	STA Sprite_RAM+154,Y
	LDA Sprite_RAM+158,Y
	EOR #$40
	STA Sprite_RAM+158,Y
loc_11_B1D2:
	JSR Map_PlayerInput
	BCC loc_11_B1F7
	LDX Player_Current
	LDA #$00
	STA $073C,X
	STA Map_State
	LDA $05B6,Y
	STA $1E
	LDA $05BF,Y
	STA $7956
	LDA #$0F
	STA $072B
	PLA
	PLA
	JMP loc_11_AFFF
loc_11_B1F7:
	RTS
Map_PlayerInput:
	LDA $072B
	CMP #$0D
	BNE loc_11_B229
Map_PlayerMoveInput:
	LDA $8B
	BNE loc_11_B229
	LDY Temp_0C
	LDA Map_DrawStage
	BNE loc_11_B229
	LDA $0710
	BNE loc_11_B229
	LDX Player_Current
	LDA $059B,Y
	CMP $75,X
	BNE loc_11_B229
	LDA $05AD,Y
	CMP $77,X
	BNE loc_11_B229
	LDA $05A4,Y
	CMP $79,X
	BNE loc_11_B229
	SEC
	RTS
loc_11_B229:
	CLC
	RTS
; No caller found.
Unused_11_B22B:
	LDX Player_Current
	LDA $7D,X
	EOR #$03
	CMP #$03
	BNE loc_11_B238
	EOR #$0F
loc_11_B238:
	STA $7D,X
	RTS
Map_StartMusic_Sub8:
	LDA a:$008B
	JSR JumpTable_Dispatch
Map_StartMusic_Sub8_Table1:
	.word loc_11_B261
	.word loc_11_A3A3
	.word loc_11_B2EF
Map_StartMusic_Data23:
	.byte $14, $10, $0C, $08, $04, $00, $1C, $18
Sine_Table:
	.byte $00, $18, $30, $47, $5A, $6A, $76, $7D, $80, $7D, $76, $6A, $5A, $47, $30, $18
Unused_Jmp_11_B2EC_Data1:
	.byte $11, $13
loc_11_B261:
	LDA #$01
	STA Sound_RequestSFX6
	LDX #$07
loc_11_B268:
	LDA Map_StartMusic_Data23,X
	STA $BC,X
	DEX
	BPL loc_11_B268
	LDX $C4
	BNE loc_11_B27C
	LDA #$80
	STA $B1
	STA $B2
	BNE loc_11_B2CF
loc_11_B27C:
	CPX #$01
	BNE loc_11_B29B
	LDX Player_Current
	LDA $79,X
	CLC
	ADC Scroll_X
	STA $B1
	LDA $75,X
	STA $B2
	LDA #$86
	STA $03C4
	LDA #$D0
	STA $03C5
	JMP loc_11_B2B5
loc_11_B29B:
	LDA #$88
	STA $B1
	LDA #$5C
	STA $B2
	LDX Player_Current
	LDA $79,X
	CLC
	ADC Scroll_X
	STA $03C4
	LDA $75,X
	STA $03C5
	INC $8B
loc_11_B2B5:
	LDX $B1
	LDA $03C4
	JSR Map_StartMusic_Sub9
	STA $AF
	STX $03C2
	LDX $B2
	LDA $03C5
	JSR Map_StartMusic_Sub9
	STA $BA
	STX $03C3
loc_11_B2CF:
	LDA #$00
	STA $B7
	STA $B9
	STA $AB
	LDA #$11
	STA $B8
	LDA #$09
	STA $B4
	INC a:$008B
	LDX $C4
	CPX #$02
	BEQ loc_11_B2EB
	JMP Map_DrawNextCard
loc_11_B2EB:
	RTS
; No caller found.
Unused_Jmp_11_B2EC:
	JMP loc_11_B363
loc_11_B2EF:
	LDA $B9
	BNE loc_11_B303
	LDA $AB
	CLC
	ADC #$04
	CMP #$5F
	BCS loc_11_B2FF
	JMP loc_11_B361
loc_11_B2FF:
	LDA #$01
	STA $B9
loc_11_B303:
	LDA $C4
	BEQ loc_11_B343
	LDA $B1
	CMP $03C4
	BCS loc_11_B31A
	ADC $03C2
	TAX
	DEC $AF
	BMI loc_11_B323
	INX
	JMP loc_11_B323
loc_11_B31A:
	SBC $03C2
	TAX
	DEC $AF
	BMI loc_11_B323
	DEX
loc_11_B323:
	STX $B1
	LDA $B2
	CMP $03C5
	BCS loc_11_B338
	ADC $03C3
	TAX
	DEC $BA
	BMI loc_11_B341
	INX
	JMP loc_11_B341
loc_11_B338:
	SBC $03C3
	TAX
	DEC $BA
	BMI loc_11_B341
	DEX
loc_11_B341:
	STX $B2
loc_11_B343:
	LDA $AB
	SEC
	SBC #$04
	BNE loc_11_B361
	LDA #$00
	STA a:$008B
	STA $B9
	LDA $C4
	CMP #$02
	BEQ loc_11_B357
loc_11_B357:
	LDX $C4
	CPX #$02
	BEQ loc_11_B360
	JMP Map_DrawNextCard
loc_11_B360:
	RTS
loc_11_B361:
	STA $AB
loc_11_B363:
	LDA $B6
	CLC
	ADC #$20
	STA $B6
	BCC loc_11_B378
	LDA $B7
	EOR #$01
	STA $B7
	TAX
	LDA Unused_Jmp_11_B2EC_Data1,X
	STA $B8
loc_11_B378:
	LDY #$00
	LDX #$07
	LDA $B0
	CLC
	ADC #$70
	STA $B0
	BCC loc_11_B387
	LDY #$01
loc_11_B387:
	STY $B3
loc_11_B389:
	LDA $BC,X
	CLC
	ADC $B3
	AND #$1F
	STA $BC,X
	JSR Unused_Jmp_11_B2EC_Sub1
	JSR Unused_Jmp_11_B2EC_Sub2
	DEX
	BPL loc_11_B389
	LDX $C4
	CPX #$02
	BEQ loc_11_B3A4
	JMP Map_DrawNextCard
loc_11_B3A4:
	RTS
Unused_Jmp_11_B2EC_Sub1:
	LDA $BC,X
	AND #$0F
	TAY
	LDA Sine_Table,Y
	STA Temp_00
	LDA $AB
	LDY $B4
	JSR Unused_Jmp_11_B2EC_Sub1_Sub1
	LDA $BC,X
	AND #$18
	CMP #$10
	BCC loc_11_B3C9
	LDA #$FF
	STA Temp_00
	LDA $B1
	SBC Temp_02
	JMP loc_11_B3D1
loc_11_B3C9:
	LDA #$01
	STA Temp_00
	LDA $B1
	ADC Temp_02
loc_11_B3D1:
	STA $9B,X
	STA Temp_06
	LDA $B1
	STA Temp_07
	JSR Unused_Jmp_11_B2EC_Sub1_Sub2
	LDA Temp_05
	BMI loc_11_B432
	LDA $9B,X
	CLC
	ADC #$08
	STA Temp_09
	STA Temp_06
	JSR Unused_Jmp_11_B2EC_Sub1_Sub2
	LDA Temp_05
	BMI loc_11_B432
	LDA $BC,X
	CLC
	ADC #$08
	AND #$0F
	TAY
	LDA Sine_Table,Y
	STA Temp_00
	LDA $AB
	LDY $B4
	JSR Unused_Jmp_11_B2EC_Sub1_Sub1
	LDA $BC,X
	SEC
	SBC #$08
	AND #$18
	CMP #$10
	BCC loc_11_B41A
	LDA #$FF
	STA Temp_00
	LDA $B2
	SBC Temp_02
	JMP loc_11_B422
loc_11_B41A:
	LDA #$01
	STA Temp_00
	LDA $B2
	ADC Temp_02
loc_11_B422:
	STA $A3,X
	STA Temp_06
	LDA $B2
	STA Temp_07
	JSR Unused_Jmp_11_B2EC_Sub1_Sub2
	LDA Temp_05
	BMI loc_11_B432
	RTS
loc_11_B432:
	LDA #$F8
	STA $A3,X
	LDA #$00
	STA $9B,X
	STA Temp_09
	RTS
Unused_Jmp_11_B2EC_Sub1_Sub1:
	STA Temp_01
	LDA #$00
	STA Temp_02
	STA Temp_03
loc_11_B445:
	ASL Temp_03
	ROL Temp_02
	ASL Temp_00
	BCC loc_11_B458
	LDA Temp_03
	CLC
	ADC Temp_01
	STA Temp_03
	BCC loc_11_B458
	INC Temp_02
loc_11_B458:
	DEY
	BNE loc_11_B445
	RTS
Unused_Jmp_11_B2EC_Sub2:
	TXA
	ASL A
	ASL A
	ASL A
	TAY
	LDA $A3,X
	STA Sprite_RAM+152,Y
	STA Sprite_RAM+156,Y
	LDA $B8
	STA Sprite_RAM+153,Y
	STA Sprite_RAM+157,Y
	LDA #$03
	STA Sprite_RAM+154,Y
	LDA #$C3
	STA Sprite_RAM+158,Y
	LDA $9B,X
	STA Sprite_RAM+155,Y
	LDA Temp_09
	STA Sprite_RAM+159,Y
	RTS
Unused_Jmp_11_B2EC_Sub1_Sub2:
	LDA Temp_06
	EOR Temp_07
	AND #$80
	BEQ loc_11_B49C
	LDA Temp_00
	BPL loc_11_B498
	LDA Temp_06
	BMI loc_11_B4A1
	BPL loc_11_B49C
loc_11_B498:
	LDA Temp_06
	BPL loc_11_B4A1
loc_11_B49C:
	LDA #$01
	STA Temp_05
	RTS
loc_11_B4A1:
	LDA #$FF
	STA Temp_05
	RTS
Map_StartMusic_Sub9:
	STX Temp_03
	STA Temp_04
	SEC
	SBC Temp_03
	STA Temp_00
	LDA Temp_04
	CMP Temp_03
	BCS loc_11_B4BD
	LDA Temp_00
	EOR #$FF
	ADC #$01
	STA Temp_00
loc_11_B4BD:
	LDA #$00
	STA Temp_02
	LDY #$07
loc_11_B4C3:
	ASL Temp_02
	ROL Temp_00
	ROL A
	BCS loc_11_B4CE
	CMP #$17
	BCC loc_11_B4D2
loc_11_B4CE:
	SBC #$17
	INC Temp_02
loc_11_B4D2:
	DEY
	BPL loc_11_B4C3
	LDX Temp_02
	RTS
Map_CardBonusCheck:
	LDX Player_Current
	LDA $073C,X
	BNE loc_11_B52C
	JSR Map_WorldRange
	LDA Player_Cards
	ASL A
	ASL A
	STA a:Temp_00
	LDA Player_Cards+1
	ASL A
	ORA a:Temp_00
	STA a:Temp_00
	LDA Player_Cards+2
	ORA a:Temp_00
	STA a:Temp_00
	LDX $0740
	LDA #$00
	STA $0740
	LDA $7D4E,Y
	PHA
	ORA Map_CardBonusCheck_Data1,X
	ORA Temp_00
	STA $7D4E,Y
	STA $0786
	PLA
	EOR #$07
	STA Temp_00
	LDA $7D4E,Y
	AND Temp_00
	AND #$07
	TAX
	LDA $045F
	CLC
	ADC Map_SharedData18,X
	STA $045F
loc_11_B52C:
	RTS
Map_CardBonusCheck_Data1:
	.byte $10, $20
Map_ObjectTilePos:
	LDY #$00
	LDA $05AD,X
	ASL A
	ASL A
	ASL A
	ASL A
	STA Temp_01
	LDA $05A4,X
	LSR A
	LSR A
	LSR A
	LSR A
	ORA Temp_01
	STA Temp_01
	LDA $23
	SEC
	SBC #$02
	CMP Temp_01
	BCC loc_11_B556
	LDA $24
	CMP Temp_01
	BCS loc_11_B556
	LDY #$01
loc_11_B556:
	TYA
	STA $0587,X
	RTS
; No caller found.
Map_ObjectFromPlayer:
	LDY Player_Current
	LDA $0597
	BEQ loc_11_B57E
	LDA a:$0075,Y
	STA $059B,X
	STA $0500,X
	LDA a:$0079,Y
	STA $05A4,X
	STA $050F,X
	LDA a:$0077,Y
	STA $05AD,X
	STA $051E,X
loc_11_B57E:
	LDA a:$007B,Y
	ORA $073C,Y
	BNE loc_11_B5A3
	LDA a:$0075,Y
	CMP $0500,X
	BNE loc_11_B5A3
	LDA a:$0077,Y
	CMP $051E,X
	BNE loc_11_B5A3
	LDA a:$0079,Y
	CMP $050F,X
	BNE loc_11_B5A3
	LDA #$01
	STA $0597
loc_11_B5A3:
	RTS
Map_ObjectsSpecial_Data1:
	.byte $F8
Map_ObjectsSpecial_Data2:
	.byte $81
Map_ObjectsSpecial_Data3:
	.byte $01
Map_ObjectsSpecial_Data4:
	.byte $F0, $F0, $83, $01, $F8, $E8, $85, $01, $00, $E8, $85, $41, $08, $F0, $83, $41
	.byte $10, $F8, $81, $41, $18, $08, $81, $81, $F0, $10, $83, $81, $F8, $18, $85, $81
	.byte $00, $18, $85, $C1, $08, $10, $83, $C1, $10, $08, $81, $C1, $18, $E8, $0B, $01
	.byte $F0, $E8, $0B, $01, $18, $18, $0B, $01, $F0, $18, $0B, $01, $18, $F0, $0B, $01
	.byte $E8, $00, $0B, $01, $E8, $10, $0B, $01, $E8, $F0, $0B, $01, $20, $00, $0B, $01
	.byte $20, $10, $0B, $01, $20, $E0, $87, $01, $F8, $E0, $87, $01, $10, $20, $87, $81
	.byte $F8, $20, $87, $81
Map_ObjectsSpecial_Data5:
	.byte $10, $E0, $E8, $D8, $F0, $D0, $F8
Map_ObjectsSpecial:
	LDY $0598
	BEQ loc_11_B61F
	LDX Player_Current
	LDA $073C,X
	BEQ loc_11_B620
loc_11_B61F:
	RTS
loc_11_B620:
	CPY #$07
	BCS loc_11_B63F
	LDA #$00
	STA $045E
	LDA $79,X
	CLC
	ADC Map_ObjectsSpecial_Data5,Y
	LDY $75,X
	LDX #$01
	JSR Map_ChangeTile
	INC $0598
	LDA $0598
	LSR A
	BCC Map_ObjectsSpecial
loc_11_B63F:
	LDX Player_Current
	LDY #$00
	LDA $7B,X
	AND #$07
	CMP #$06
	BEQ loc_11_B651
	CMP #$02
	BNE loc_11_B660
	INY
loc_11_B651:
	STY $045E
	LDA $79,X
	PHA
	LDY $75,X
	LDA $7D,X
	TAX
	PLA
	JSR Map_ChangeTile
loc_11_B660:
	LDY #$54
	LDX Player_Current
	LDA $75,X
	STA Temp_00
	LDA $79,X
	STA Temp_01
	LDX #$54
	AND #$0F
	BNE loc_11_B675
	LDX #$64
loc_11_B675:
	LDA Temp_00
	CLC
	ADC Map_ObjectsSpecial_Data1,X
	STA Sprite_RAM+8,Y
	LDA Map_ObjectsSpecial_Data2,X
	STA Sprite_RAM+9,Y
	LDA Map_ObjectsSpecial_Data3,X
	STA Sprite_RAM+10,Y
	LDA Temp_01
	CLC
	ADC Map_ObjectsSpecial_Data4,X
	STA Sprite_RAM+11,Y
	DEY
	DEY
	DEY
	DEY
	DEX
	DEX
	DEX
	DEX
	BMI loc_11_B6A5
	CPX #$54
	BNE loc_11_B675
	LDX #$3C
	BNE loc_11_B675
loc_11_B6A5:
	RTS
Map_ObjTiles:
	.byte $11, $11, $11, $11, $08, $08, $08, $08, $17, $17, $17, $17, $17, $17, $17, $17
	.byte $12, $12, $12, $12, $0B, $0B, $0B, $0B, $1D, $1D, $1D, $1D, $0F, $0F, $0F, $0F
	.byte $14, $14, $14, $14, $0F, $0F, $0F, $0F
Map_ObjTiles2:
	.byte $14, $70, $72, $74
Reset_Main_Sub3:
	LDX World_Current
	CPX #$08
	BNE loc_11_B6DD
	LDY #$00
	BPL loc_11_B70C
loc_11_B6DD:
	CPX #$07
	BNE loc_11_B6EF
	LDY Player_Current
	LDA a:$0077,Y
	CMP #$03
	BNE loc_11_B6EF
	LDY #$00
	BEQ loc_11_B70C
loc_11_B6EF:
	LDY $0599
	DEC $059A
	BPL loc_11_B70C
	INY
	TYA
	AND #$03
	STA $0599
	TAY
	TXA
	ASL A
	ASL A
	ORA $0599
	TAX
	LDA Map_ObjTiles,X
	STA $059A
loc_11_B70C:
	LDA Map_ObjTiles2,Y
	STA CHRBank_Regs
	RTS
Map_ObjectTable:
	LDA $7DCE,X
	STA Temp_02
	TXA
	PHA
	ASL A
	TAX
	LDA Map_ObjTableD,X
	STA Temp_00
	LDA Map_SharedData19,X
	STA Temp_01
	LDY #$07
loc_11_B728:
	LDA (Temp_00),Y
	CMP #$03
	BEQ loc_11_B732
	CMP #$04
	BNE loc_11_B73F
loc_11_B732:
	INC $0460
	LDA Temp_02
	AND BitMask,Y
	BEQ loc_11_B73F
	INC $045F
loc_11_B73F:
	DEY
	BPL loc_11_B728
	PLA
	TAX
	RTS
Map_PlayerSlotBase:
	.byte $00, $09
Map_FindWorldSlot:
	LDX Player_Current
	LDA $7981,X
	STA Temp_00
	LDX $072C
	CPX #$01
	BEQ loc_11_B775
	LDX #$00
	CMP $7D4C,X
	BEQ loc_11_B774
	INX
	CMP $7D4C,X
	BEQ loc_11_B774
	LDA Player_Current
	EOR #$01
	TAX
	LDA $7981,X
	LDX #$00
	CMP $7D4C,X
	BNE loc_11_B774
	INX
loc_11_B774:
	RTS
loc_11_B775:
	LDX #$00
	RTS
Reset_Main_Sub4:
	JSR Map_FindWorldSlot
	LDA Temp_00
	CMP $7D4C,X
	BEQ loc_11_B78B
	STA $7D4C,X
	JSR Map_LoadObjects
	JMP Map_SaveObjects
loc_11_B78B:
	LDA Map_PlayerSlotBase,X
	TAX
	LDY #$00
loc_11_B791:
	LDA $7CF2,X
	STA $059B,Y
	LDA $7D04,X
	STA $05A4,Y
	LDA $7D16,X
	STA $05AD,Y
	LDA $7D28,X
	STA $05B6,Y
	LDA $7D3A,X
	STA $05BF,Y
	INX
	INY
	CPY #$09
	BCC loc_11_B791
	RTS
Map_SaveObjects:
	JSR Map_FindWorldSlot
	LDA Map_PlayerSlotBase,X
	TAX
	LDY #$00
loc_11_B7BF:
	LDA $059B,Y
	STA $7CF2,X
	LDA $05A4,Y
	STA $7D04,X
	LDA $05AD,Y
	STA $7D16,X
	LDA $05B6,Y
	STA $7D28,X
	LDA $05BF,Y
	STA $7D3A,X
	INX
	INY
	CPY #$09
	BCC loc_11_B7BF
	RTS
	.res 2076, $FF
