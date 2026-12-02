; Bank 9 ($09), mapped at $A000-$BFFF
; ROM file offset $12010

.segment "PRG09"

Mode12_Update_Data1:
	.byte $00, $02, $03, $01, $05, $01, $01, $01
Mode12_Update_Data2:
	.byte $00, $40, $40, $40, $40, $40, $40, $40
Mode12_Update_Data3:
	.byte $00, $01, $01, $01, $01, $01, $01, $01
Mode12_Update_Sub1:
	JSR Mode12_Update_Sub3
	LDX #$00
	LDY #$00
	JSR Mode12_Update_Sub2
	LDX #$00
	LDY #$01
Mode12_Update_Sub2:
	STY Temp_00
	STX Temp_01
	LDA Player_Cards,X
	BEQ loc_09_A039
	LDA Player_Cards+1,X
	BEQ loc_09_A039
	LDA Player_Cards+2,X
	BNE loc_09_A03E
loc_09_A039:
	RTS
Mode12_Update_Data4:
	.byte $00, $01, $02, $04
loc_09_A03E:
	LDY Player_Cards,X
	LDA Mode12_Update_Data4,Y
	LDY Player_Cards+1,X
	ORA Mode12_Update_Data4,Y
	LDY Player_Cards+2,X
	ORA Mode12_Update_Data4,Y
	TAY
	LDX Temp_00
	LDA Sound_RequestSFX
	ORA Mode12_Update_Data2,Y
	STA Sound_RequestSFX
	LDA Mode12_Update_Data3,Y
	STA $69A3,X
	LDA $6824,X
	STA $69A7,X
	LDA $6813,X
	SEC
	SBC #$08
	STA $69A5,X
	LDA Mode12_Update_Data1,Y
	PHA
	STA $69A9,X
	CLC
	ADC $0734,X
	STA $0734,X
	PLA
	BEQ loc_09_A08F
	LDX Temp_01
	LDA #$00
	STA Player_Cards,X
	STA Player_Cards+1,X
	STA Player_Cards+2,X
loc_09_A08F:
	RTS
	.byte $F3, $71, $73, $FF
Mode12_Update_Data5:
	.byte $65, $FF, $67, $67, $FF, $67
Mode12_Update_Data6:
	.byte $B0, $B8
Mode12_Update_Sub3:
	LDX #$01
loc_09_A09E:
	STX Temp_00
	JSR Mode12_Update_Sub4
	DEX
	BPL loc_09_A09E
	RTS
Mode12_Update_Sub4:
	LDA $69A3,X
	BEQ loc_09_A0B5
	CMP #$20
	BCC loc_09_A0B6
	LDA #$00
	STA $69A3,X
loc_09_A0B5:
	RTS
loc_09_A0B6:
	LDA Objects_XHi
	BNE loc_09_A0C2
	LDA Frame_Counter
	LSR A
	BCC loc_09_A0C2
	INC $69A3,X
loc_09_A0C2:
	LDY Mode12_Update_Data6,X
	LDA $69A5,X
	SEC
	SBC $69A3,X
	STA Sprite_RAM,Y
	STA Sprite_RAM+4,Y
	LDA $69A7,X
	STA Sprite_RAM+3,Y
	CLC
	ADC #$08
	STA Sprite_RAM+7,Y
	LDA #$02
	STA Sprite_RAM+2,Y
	STA Sprite_RAM+6,Y
	LDA $69A9,X
	TAX
	LDA loc_09_A08F,X
	STA Sprite_RAM+1,Y
	LDA Mode12_Update_Data5,X
	STA Sprite_RAM+5,Y
	LDX Temp_00
	RTS
Mode12_Update_Data7:
	.byte $20, $00, $41, $2C, $00
Mode12_Update_Data8:
	.byte $48, $53, $00, $10, $20, $E7, $E9, $EB
Mode12_Update_Sub5:
	TXA
	PHA
	LDY #$00
	LDX PPU_BufferLen
loc_09_A10D:
	LDA Mode12_Update_Data7,Y
	STA PPU_Buffer,X
	INX
	INY
	CPY #$05
	BNE loc_09_A10D
	LDY Temp_0F
	LDA Mode12_Update_Data8,Y
	CLC
	ADC $6930,Y
	STA Sprite_RAM+253,X
	DEX
	STX PPU_BufferLen
	PLA
	TAX
	RTS
Level_UpdateCHRBanks_Sub1:
	LDX Player_Current
	LDA Pad_Pressed,X
	AND #$10
	BEQ loc_09_A169
	LDA #$00
	STA $03FD
	LDA Objects_XHi
	EOR #$01
	STA Objects_XHi
	BNE loc_09_A159
	LDA #$07
	STA CHRBank_Regs+5
	LDA #$02
	STA Sound_Pause
	LDX #$0E
loc_09_A14E:
	LDA $698D,X
	STA $68CD,X
	DEX
	BPL loc_09_A14E
	BMI loc_09_A169
loc_09_A159:
	LDA #$01
	STA Sound_Pause
	LDX #$0E
loc_09_A160:
	LDA $68CD,X
	STA $698D,X
	DEX
	BPL loc_09_A160
loc_09_A169:
	LDA Objects_XHi
	BEQ loc_09_A17A
	LDX #$0E
	LDA #$FF
loc_09_A171:
	STA $68CD,X
	DEX
	BPL loc_09_A171
	JMP Level_CallPause
loc_09_A17A:
	LDA a:Player_XHi
	JSR JumpTable_Dispatch
Mode12_Dispatch:
	.word Mode12_Init
	.word Mode12_Update
Mode12_Init_Data1:
	.byte $00, $01, $02, $00, $03, $04, $05, $00, $00, $01, $05, $00
Mode12_Init:
	LDY #$00
	LDA #$00
loc_09_A194:
	STA $6800,Y
	STA $6900,Y
	DEY
	BNE loc_09_A194
	LDA #$00
	STA $0785
	LDA Frame_Counter
	ORA #$91
	STA $692D
	INC a:Player_XHi
	LDY $0478
	LDA Mode12_Init_Data1,Y
	STA $699C
	TYA
	JSR JumpTable_Dispatch
Mode12_Init_Table:
	.word loc_09_A1D1
	.word loc_09_A1D1
	.word loc_09_A1D1
	.word Mode12_Init_Table_03
	.word loc_09_A1D1
	.word loc_09_A1D1
	.word loc_09_A1D1
	.word loc_09_A1D1
	.word loc_09_A1D1
	.word loc_09_A1D1
	.word loc_09_A1D1
	.word Mode12_Init_Table_0B
loc_09_A1D1:
	RTS
Mode12_Init_Data2:
	.byte $44, $34, $54, $A4, $C4, $B4, $14, $34, $54, $A4, $C4, $E4, $24, $D4
Mode12_Init_Data3:
	.byte $C0, $20, $20, $20, $20, $C0, $70, $70, $70, $70, $70, $70, $C0, $C0
Mode12_Init_Table_0B:
	LDX #$0D
loc_09_A1F0:
	TXA
	STA Temp_00,X
	DEX
	BPL loc_09_A1F0
	LDA #$FF
	STA Temp_0E
	STA Temp_0F
	LDX #$04
loc_09_A1FE:
	JSR Mode12_Init_Sub1
	TAY
	LDA Mode12_Init_Data2,Y
	STA $682B,X
	LDA Mode12_Init_Data3,Y
	STA $681A,X
	LDA #$01
	STA $6809,X
	LDA #$07
	STA $68C2,X
	DEX
	BPL loc_09_A1FE
	RTS
Mode12_Init_Sub1:
	JSR Mode12_SharedSub2
	AND #$0F
	TAY
	LDA a:Temp_00,Y
	BMI Mode12_Init_Sub1
	PHA
	LDA #$FF
	STA a:Temp_00,Y
	PLA
	RTS
Mode12_Init_Data4:
	.byte $10, $E8, $2C, $CC, $7C
Mode12_Init_Data5:
	.byte $48, $48, $B0, $B0, $30
Mode12_Init_Table_03:
	LDX #$04
loc_09_A23B:
	INC $6804,X
	LDA #$07
	STA $68BD,X
	LDA Mode12_Init_Data5,X
	STA $6815,X
	LDA Mode12_Init_Data4,X
	STA $6826,X
	JSR Mode12_SharedSub1
	DEX
	BPL loc_09_A23B
	RTS
Mode12_Update:
	JSR Mode12_Update_Sub1
	LDA $0478
	JSR JumpTable_Dispatch
Mode12_Update_Table1:
	.word loc_09_A277
	.word loc_09_A277
	.word loc_09_A277
	.word loc_09_A29F
	.word loc_09_A277
	.word loc_09_A277
	.word loc_09_A277
	.word loc_09_A291
	.word loc_09_A277
	.word loc_09_A277
	.word loc_09_A277
	.word loc_09_A287
loc_09_A277:
	JSR Mode12_Update_Sub8
	JSR Mode12_Update_Sub18
	JSR Mode12_Update_Sub22
	JSR Mode12_Update_Sub42
	JSR Mode12_Update_Sub40
	RTS
loc_09_A287:
	JSR Mode12_Update_Sub8
	JSR Mode12_Update_Sub18
	JSR Mode12_Update_Sub22
	RTS
loc_09_A291:
	JSR Mode12_Update_Sub8
	JSR Mode12_Update_Sub6
	JSR Mode12_Update_Sub22
	RTS
	JSR Mode12_Update_Sub51
	RTS
loc_09_A29F:
	JSR Mode12_Update_Sub8
	JSR Mode12_Update_Sub22
	JSR Mode12_Update_Sub42
	RTS
; No caller found.
Mode12_Update_Sub51:
	LDA Frame_Counter
	AND #$07
	BNE loc_09_A2BC
	INC $6943
	BNE loc_09_A2BC
	LDA #$01
	STA $0785
	JMP loc_09_A3D0
loc_09_A2BC:
	RTS
Mode12_Update_Sub6:
	LDA Frame_Counter
	AND #$07
	ORA $68CD
	ORA $68CE
	ORA $6932
	ORA Objects_XHi
	BNE loc_09_A2D8
	LDX #$09
loc_09_A2D0:
	LDA $6804,X
	BEQ loc_09_A2D9
	DEX
	BPL loc_09_A2D0
loc_09_A2D8:
	RTS
loc_09_A2D9:
	INC $6804,X
	LDY #$07
	LDA $692F
	AND #$1C
	BNE loc_09_A2E7
	LDY #$06
loc_09_A2E7:
	TYA
	STA $68BD,X
	LDA #$B0
	STA $6815,X
	LDA #$7C
	STA $6826,X
	JSR Mode12_SharedSub2
	AND #$0F
	ADC #$A8
	STA $6837,X
	JSR Mode12_SharedSub2
	AND #$1F
	SBC #$10
	STA $6848,X
	JSR Mode12_SharedSub1
	INC $68A8,X
	LDA #$30
	STA $6920,X
Mode12_Update_Sub7_Data1:
	RTS
	.byte $B8, $B8, $C8
Mode12_Update_Sub7:
	LDX #$02
	LDY #$02
	LDA $6910
	BEQ loc_09_A323
	LDY #$00
loc_09_A323:
	STY Temp_00
	LDA Player_Cards,Y
	BNE loc_09_A332
	DEY
	DEX
	BPL loc_09_A323
	LDX $6910
	RTS
loc_09_A332:
	LDX #$0B
loc_09_A334:
	LDA $6804,X
	BEQ loc_09_A342
	DEX
	CPX #$0A
	BNE loc_09_A334
	LDX $6910
	RTS
loc_09_A342:
	LDA Player_Cards,Y
	TAY
	CLC
	ADC #$07
	STA $68BD,X
	LDA Mode12_Update_Sub7_Data1,Y
	STA $6837,X
	INC $6804,X
	LDY Temp_00
	LDA #$00
	STA Player_Cards,Y
	JSR Mode12_SharedSub1
	LDY $6910
	LDA $6824,Y
	STA $6826,X
	ASL A
	LDA #$06
	BCC loc_09_A36F
	LDA #$FA
loc_09_A36F:
	STA $6848,X
	LDA $6813,Y
	STA $6815,X
	LDA #$00
	STA $6946,X
	LDA #$20
	STA $68EB,X
	LDX $6910
	RTS
Mode12_Update_Sub8:
	LDA #$FF
	STA $690D
	LDA #$01
	STA $6803
	LDX #$00
loc_09_A392:
	STX $6910
	LDA a:Objects_XHi
	BNE loc_09_A3AA
	LDA $68E9,X
	BEQ loc_09_A3A2
	DEC $68E9,X
loc_09_A3A2:
	LDA $698B,X
	BEQ loc_09_A3AA
	DEC $698B,X
loc_09_A3AA:
	JSR Mode12_Update_Sub9
	LDA #$00
	STA $6941,X
	DEX
	BPL loc_09_A392
	JSR Mode12_Update_Sub15
	RTS
Mode12_Update_Sub9:
	LDA $68CD,X
	BEQ loc_09_A3C3
	DEC $68CD,X
	BNE loc_09_A3DC
loc_09_A3C3:
	LDY $6932
	BEQ loc_09_A3E4
	TXA
	BNE loc_09_A3DC
	DEC $6932
	BNE loc_09_A3DC
loc_09_A3D0:
	LDA #$01
	STA a:Level_ExitRequest
	LSR A
	STA a:Player_XHi
	PLA
	PLA
loc_09_A3DB:
	RTS
loc_09_A3DC:
	LDA $6802,X
	BEQ loc_09_A3DB
	JMP Mode12_Update_Sub14
loc_09_A3E4:
	LDA $6802,X
	JSR JumpTable_Dispatch
Mode12_Update_Table:
	.word Mode12_Update_Table_00
	.word Mode12_Update_Table_01
	.word Mode12_Update_Table_02
	.word Mode12_Update_Table_03
Mode12_Update_Data9:
	.word Mode12_Update_Data9_00
	.byte $10, $E0
Mode12_Update_Data10:
	.byte $01, $02
Mode12_Update_Table_00:
	LDY $68E9,X
	BEQ loc_09_A403
	DEY
	BNE loc_09_A42C
	JMP loc_09_A3D0
loc_09_A403:
	LDA #$00
	STA $6846,X
	STA $6835,X
	LDA #$01
	STA $6802,X
	TXA
	TAY
	LDA Mode12_Update_Data10,Y
	STA $6866,X
	LDA #$90
	STA $6813,X
	LDA $0478
	CMP #$07
	BNE loc_09_A426
	INY
	INY
loc_09_A426:
	LDA Mode12_Update_Data9,Y
	STA $6824,X
loc_09_A42C:
	RTS
Mode12_Update_Data11:
	.byte $10, $20, $40, $60, $80, $A0, $C0
Mode12_Update_Data12:
	.byte $E0, $04, $FC
Mode12_Update_Data13:
	.byte $00, $00, $00, $00, $00, $00, $00, $01, $00, $00, $00, $01
Mode12_Update_Table_01:
	LDA $68BB
	BNE loc_09_A46A
	LDA Pad_HeldNow
	AND #$0C
	BEQ loc_09_A46A
	AND $6897,X
	BNE loc_09_A46A
	LDA $6911,X
	CMP #$C0
	BNE loc_09_A46A
	LDA #$00
	STA $6846,X
	STA $6835,X
	LDA #$03
	STA $6802,X
	JMP Mode12_Update_Sub14
loc_09_A46A:
	LDA Pad_HeldNow
	BEQ loc_09_A473
	LDA #$00
	STA $690C,X
loc_09_A473:
	LDA $68B7,X
	BEQ loc_09_A485
	CMP #$08
	BNE loc_09_A47F
	JSR Mode12_Update_Sub7
loc_09_A47F:
	NOP
	NOP
	NOP
	NOP
	NOP
	NOP
loc_09_A485:
	LDA Pad_HeldNow
	AND #$03
	BEQ loc_09_A4E1
	STA $6866,X
	LSR A
	BCC loc_09_A4B9
	LDA Pad_HeldNow
	AND #$40
	BEQ loc_09_A4A4
	LDA $6846,X
	CMP #$18
	BPL loc_09_A4A1
	CLC
	ADC #$01
loc_09_A4A1:
	JMP loc_09_A4DE
loc_09_A4A4:
	LDA $6846,X
	CMP #$0C
	BEQ loc_09_A4B6
	BPL loc_09_A4B3
	CLC
	ADC #$01
	JMP loc_09_A4DE
loc_09_A4B3:
	SEC
	SBC #$01
loc_09_A4B6:
	JMP loc_09_A4DE
loc_09_A4B9:
	LDA Pad_HeldNow
	AND #$40
	BEQ loc_09_A4CC
	LDA $6846,X
	CMP #$E9
	BMI loc_09_A4C9
	SEC
	SBC #$01
loc_09_A4C9:
	JMP loc_09_A4DE
loc_09_A4CC:
	LDA $6846,X
	CMP #$F4
	BEQ loc_09_A4DE
	BMI loc_09_A4DB
	SEC
	SBC #$01
	JMP loc_09_A4DE
loc_09_A4DB:
	CLC
	ADC #$01
loc_09_A4DE:
	STA $6846,X
loc_09_A4E1:
	LDA $6897,X
	AND #$04
	BEQ loc_09_A4ED
	LDA $6835,X
	BPL loc_09_A4F0
loc_09_A4ED:
	JMP loc_09_A588
loc_09_A4F0:
	LDA $6813,X
	AND #$F8
	CLC
	ADC $6941,X
	STA $6813,X
	LDA #$00
	STA $6835,X
	STA $68F8,X
	LDY $68FA,X
	CPY #$C2
	BNE loc_09_A523
	LDA $6897,X
	AND #$C0
	LDY #$08
	CMP #$C0
	BEQ loc_09_A520
	CMP #$80
	BEQ loc_09_A51C
	LDY #$F8
loc_09_A51C:
	TYA
	STA $6846,X
loc_09_A520:
	JMP loc_09_A528
loc_09_A523:
	LDY $68BC
	BEQ loc_09_A548
loc_09_A528:
	LDA #$12
	STA $68B7,X
	LDA Sound_RequestSFX1
	ORA #$04
	STA Sound_RequestSFX1
	LDA #$C8
	JMP loc_09_A569
Mode12_Update_Data14:
	.byte $BE, $BE, $BE, $BE, $BE, $BE, $BE, $CA, $C8, $C6, $C4, $C2, $C0, $BE
loc_09_A548:
	LDA Pad_PressedNow
	BPL loc_09_A56C
	LDA Sound_RequestSFX1
	ORA #$01
	STA Sound_RequestSFX1
	LDA #$01
	STA $68F8,X
	LDA $6846,X
	BPL loc_09_A563
	EOR #$FF
	CLC
	ADC #$01
loc_09_A563:
	LSR A
	LSR A
	TAY
	LDA Mode12_Update_Data14,Y
loc_09_A569:
	STA $6835,X
loc_09_A56C:
	LDA Pad_HeldNow
	AND #$03
	BNE loc_09_A588
	LDA $6846,X
	BEQ loc_09_A588
	BPL loc_09_A582
	CLC
	ADC #$01
	STA $6846,X
	JMP loc_09_A588
loc_09_A582:
	SEC
	SBC #$01
	STA $6846,X
loc_09_A588:
	LDY $0478
	LDA Mode12_Update_Data13,Y
	BEQ loc_09_A5AB
	LDA #$01
	LDY $6846,X
	BPL loc_09_A598
	ASL A
loc_09_A598:
	AND $6897,X
	BEQ loc_09_A5AB
	AND Pad_HeldNow
	BEQ loc_09_A5A5
	TAY
	LDA Mode12_Update_Data12,Y
loc_09_A5A5:
	STA $6846,X
	JMP loc_09_A5AE
loc_09_A5AB:
	JSR Mode12_Update_Sub49
loc_09_A5AE:
	LDA $68B9,X
	BEQ loc_09_A5B8
	DEC $68B9,X
	BNE loc_09_A5FD
loc_09_A5B8:
	LDY $6835,X
	BPL loc_09_A5DF
	LDA $6897,X
	AND #$08
	BEQ loc_09_A5DF
	TYA
	EOR #$FF
	LSR A
	LSR A
	LSR A
	ADC #$04
	STA $68B9,X
	LDA #$00
	STA $6835,X
	LDA $6813,X
	AND #$F0
	CLC
	ADC #$0E
	STA $6813,X
loc_09_A5DF:
	JSR Mode12_Update_Sub50
	LDA $6835,X
	BMI loc_09_A5EB
	CMP #$40
	BCS loc_09_A5FD
loc_09_A5EB:
	LDA $6835,X
	BPL loc_09_A5F4
	LDY Pad_HeldNow
	BMI loc_09_A5F7
loc_09_A5F4:
	CLC
	ADC #$03
loc_09_A5F7:
	CLC
	ADC #$02
	STA $6835,X
loc_09_A5FD:
	LDY #$00
	LDA $6846,X
	BNE loc_09_A609
	STA $6857,X
	BEQ loc_09_A63C
loc_09_A609:
	LDY #$01
	ASL A
	BCC loc_09_A610
	LDY #$02
loc_09_A610:
	TYA
	LDY #$02
	CMP $6866,X
	BEQ loc_09_A61A
	BNE loc_09_A63C
loc_09_A61A:
	LDA $6846,X
	BPL loc_09_A624
	EOR #$FF
	CLC
	ADC #$01
loc_09_A624:
	LSR A
	LSR A
	TAY
	LDA $699E,X
	CLC
	ADC Mode12_Update_Data11,Y
	STA $699E,X
	BCC loc_09_A636
	INC $69A0,X
loc_09_A636:
	LDA $69A0,X
	AND #$01
	TAY
loc_09_A63C:
	LDA $6897,X
	AND #$04
	BNE loc_09_A64C
	LDY #$03
	LDA $68F8,X
	BNE loc_09_A64C
	LDY #$01
loc_09_A64C:
	LDA $68B7,X
	BEQ loc_09_A656
	DEC $68B7,X
	LDY #$04
loc_09_A656:
	LDA $68B5,X
	BEQ loc_09_A660
	DEC $68B5,X
	LDY #$05
loc_09_A660:
	TYA
	STA $6800,X
	CMP #$02
	BNE loc_09_A670
	LDA Sound_RequestSFX3
	ORA #$80
	STA Sound_RequestSFX3
loc_09_A670:
	JSR Mode12_Update_Sub14
	JSR Mode12_Update_Sub10
	RTS
Mode12_Update_Table_03:
	LDA Pad_HeldNow
	AND #$0C
	BEQ loc_09_A699
	AND $6897,X
	BNE loc_09_A699
	LDA $6824,X
	AND #$0F
	BEQ loc_09_A699
	CMP #$08
	LDY #$01
	BCS loc_09_A691
	LDY #$FF
loc_09_A691:
	TYA
	CLC
	ADC $6824,X
	STA $6824,X
loc_09_A699:
	LDA Pad_HeldNow
	AND #$0C
	BEQ loc_09_A6CF
	STA Temp_00
	AND $6897,X
	BNE loc_09_A6EF
	LDA Temp_00
	CMP #$08
	BNE loc_09_A6C9
	LDA #$C0
	CMP $6911,X
	BNE loc_09_A6EF
	DEC $6813,X
	JSR Mode12_Update_Sub10
	LDA $6911,X
	CMP #$C0
	BEQ loc_09_A6C3
	INC $6813,X
loc_09_A6C3:
	INC $6857,X
	JMP loc_09_A6FF
loc_09_A6C9:
	INC $6813,X
	INC $6857,X
loc_09_A6CF:
	LDA Pad_HeldNow
	AND #$03
	STA Temp_00
	AND $6897,X
	BNE loc_09_A6E8
	LSR Temp_00
	BCC loc_09_A6E1
	INC $6824,X
loc_09_A6E1:
	LSR Temp_00
	BCC loc_09_A6E8
	DEC $6824,X
loc_09_A6E8:
	LDA $6911,X
	CMP #$C0
	BEQ loc_09_A6FF
loc_09_A6EF:
	LDA #$01
	STA $6802,X
	LDA #$00
	STA $6846,X
	STA $6835,X
	STA $68F8,X
loc_09_A6FF:
	LDA #$07
	STA $6800,X
	JSR Mode12_Update_Sub10
	LDA $6857,X
	AND #$04
	LSR A
	LSR A
	ADC #$01
	STA $6866,X
	JMP Mode12_Update_Sub14
Mode12_Update_Table_02:
	LDA #$06
	STA $6800,X
	JSR Mode12_Update_Sub14
	LDA $68E9,X
	BNE loc_09_A74E
	JSR Mode12_Update_Sub50
	LDA $6835,X
	BMI loc_09_A72F
	CMP #$40
	BCS loc_09_A735
loc_09_A72F:
	INC $6835,X
	INC $6835,X
loc_09_A735:
	LDA $6813,X
	CMP #$F0
	BCC loc_09_A74E
	LDA $6944,X
	BNE loc_09_A74E
	LDA #$40
	STA $68E9,X
	STA $690C,X
	LDA #$00
	STA $6802,X
loc_09_A74E:
	RTS
Mode12_Update_Data15:
	.byte $08, $08, $02, $0E, $04, $0C, $04, $04, $00, $08, $04, $04
Mode12_Update_Data16:
	.byte $00, $00, $08, $08, $10, $10
Mode12_Update_Data17:
	.byte $08, $08, $02, $01, $04, $04
Mode12_Update_Data18:
	.byte $00, $00, $00, $00, $80, $40
Mode12_Update_Sub10:
	LDA $6897,X
	STA Temp_0D
	LDA #$00
	STA $6897,X
	STA $68FA,X
	STA $6911,X
	LDY #$05
loc_09_A77F:
	STY Temp_0F
	LDA $6813,X
	CLC
	ADC Mode12_Update_Data16,Y
	AND #$F0
	STA Temp_00
	CPX #$02
	BCC loc_09_A79C
	LDA $68BB,X
	CMP #$07
	BNE loc_09_A79C
	TYA
	CLC
	ADC #$06
	TAY
loc_09_A79C:
	LDA $6824,X
	CLC
	ADC Mode12_Update_Data15,Y
	STA Temp_01
	JSR Mode12_Update_Sub12
	LDY Temp_0F
	BCS loc_09_A7AF
	JMP loc_09_A8CC
loc_09_A7AF:
	CPY #$02
	BCS loc_09_A803
	LDA $6813,X
	CMP #$D0
	BCS loc_09_A800
	AND #$0F
	CMP #$09
	BCS loc_09_A7C3
	JMP loc_09_A8CC
loc_09_A7C3:
	CPX #$02
	BCS loc_09_A800
	LDA $6835,X
	BPL loc_09_A800
	LDA $6811,X
	BNE loc_09_A800
	LDA $0478
	CMP #$0B
	BEQ loc_09_A800
	LDY Temp_02
	LDA #$C2
	STA $6000,Y
	TYA
	STA $690A,X
	LDA $6813,X
	AND #$F0
	STA $6822,X
	LDA $6824,X
	CLC
	ADC #$08
	AND #$F0
	STA $6833,X
	LDA #$0E
	STA $6811,X
	LDA #$E0
	STA $6844,X
loc_09_A800:
	JMP loc_09_A8A2
loc_09_A803:
	CPY #$04
	BCS loc_09_A885
	CPX #$02
	BCS loc_09_A882
	LDA $0478
	CMP #$0B
	BNE loc_09_A882
	LDA $6802,X
	CMP #$03
	BEQ loc_09_A882
	LDA Temp_0D
	AND #$04
	BEQ loc_09_A882
	LDA Pad_PressedNow
	AND #$40
	BEQ loc_09_A882
	LDA #$0C
	STA $68B5,X
	LDA Sound_RequestSFX1
	ORA #$08
	STA Sound_RequestSFX1
	LDY Temp_02
	LDA #$00
	STA $6000,Y
	JSR Mode12_Update_Sub11
	LDX #$06
loc_09_A83E:
	LDA $6804,X
	BEQ loc_09_A848
	DEX
	BPL loc_09_A83E
	LDX #$06
loc_09_A848:
	STX Temp_00
	JSR Mode12_SharedSub1
	INC $6804,X
	LDA #$0B
	STA $68BD,X
	LDA Temp_02
	AND #$F0
	STA $6815,X
	LDA Temp_02
	ASL A
	ASL A
	ASL A
	ASL A
	STA $6826,X
	LDA #$C0
	STA $6837,X
	LDY #$10
	LDA $6826,X
	LDX $6910
	CMP $6824,X
	BCS loc_09_A879
	LDY #$F0
loc_09_A879:
	LDX Temp_00
	TYA
	STA $6848,X
	LDX $6910
loc_09_A882:
	JMP loc_09_A8A2
loc_09_A885:
	LDA $6813,X
	AND #$0F
	CMP #$06
	BCS loc_09_A8CC
	LDA $6835,X
	BMI loc_09_A8CC
	LDY Temp_02
	LDA $68FA,X
	CMP #$C2
	BEQ loc_09_A8A2
	LDA $6000,Y
	STA $68FA,X
loc_09_A8A2:
	LDY Temp_0F
	LDA $6897,X
	ORA Mode12_Update_Data17,Y
	STA $6897,X
	CPX #$02
	BCC loc_09_A8B8
	LDA $68BB,X
	CMP #$01
	BEQ loc_09_A8C3
loc_09_A8B8:
	LDY Temp_02
	LDA $6000,Y
	LDY Temp_0F
	CMP #$C2
	BNE loc_09_A8CC
loc_09_A8C3:
	LDA $6897,X
	ORA Mode12_Update_Data18,Y
	STA $6897,X
loc_09_A8CC:
	CPY #$02
	BCS loc_09_A8DF
	LDY Temp_02
	LDA $6911,X
	CMP #$C0
	BEQ loc_09_A8DF
	LDA $6000,Y
	STA $6911,X
loc_09_A8DF:
	LDY Temp_0F
	DEY
	BMI loc_09_A8E7
	JMP loc_09_A77F
loc_09_A8E7:
	RTS
Mode12_Update_Sub11:
	LDY PPU_BufferLen
	LDA #$08
	STA Temp_03
	LDA Temp_02
	AND #$F0
	ASL A
	ROL Temp_03
	ASL A
	ROL Temp_03
	STA Temp_04
	LDA Temp_02
	ASL A
	AND #$1F
	CLC
	ADC Temp_04
	STA PPU_Buffer+1,Y
	CLC
	ADC #$20
	STA PPU_Buffer+5,Y
	LDA Temp_03
	STA PPU_Buffer,Y
	STA PPU_Buffer+4,Y
	LDA #$42
	STA PPU_Buffer+2,Y
	STA PPU_Buffer+6,Y
	LDA #$FF
	STA PPU_Buffer+3,Y
	STA PPU_Buffer+7,Y
	LDA #$00
	STA PPU_Buffer+8,Y
	TYA
	CLC
	ADC #$08
	STA PPU_BufferLen
	RTS
Mode12_Update_Sub12:
	LDA Temp_01
	LSR A
	LSR A
	LSR A
	LSR A
	ORA Temp_00
	TAY
	STY Temp_02
	LDA $6000,Y
	PHA
	ASL A
	ROL Temp_0E
	ASL A
	ROL Temp_0E
	LDA Temp_0E
	AND #$03
	TAY
	PLA
	CMP $7CE7,Y
	RTS
Mode12_Update_Sub13:
	TXA
	CLC
	ADC #$02
	TAX
	JSR Mode12_Update_Sub10
	LDX $6910
	RTS
Mode12_Update_Data19:
	.byte $C5
Mode12_Update_Data20:
	.byte $C7, $C1, $C3, $D1, $D3, $CD, $CF, $C9, $CB, $D5, $D7, $D9, $D9, $DB
Mode12_Update_Data21:
	.byte $DD, $40, $00
Mode12_Update_Sub14:
	LDA $6944,X
	BNE loc_09_A9E5
	LDA $690C,X
	BEQ loc_09_A97E
	LDA Frame_Counter
	AND #$02
	BNE loc_09_A9E5
loc_09_A97E:
	TXA
	ASL A
	ASL A
	ASL A
	TAY
	LDA $6824,X
	STA Sprite_RAM+35,Y
	CLC
	ADC #$08
	STA Sprite_RAM+39,Y
	LDA $6813,X
	STA Sprite_RAM+32,Y
	STA Sprite_RAM+36,Y
	LDA $6866,X
	TAX
	PHA
	LDA Mode12_Update_Data21,X
	STA Sprite_RAM+34,Y
	STA Sprite_RAM+38,Y
	LDX $6910
	LDA $6800,X
	ASL A
	TAX
	PLA
	CMP #$01
	BEQ loc_09_A9C2
	LDA Mode12_Update_Data19,X
	STA Sprite_RAM+33,Y
	LDA Mode12_Update_Data20,X
	STA Sprite_RAM+37,Y
	JMP loc_09_A9CE
loc_09_A9C2:
	LDA Mode12_Update_Data19,X
	STA Sprite_RAM+37,Y
	LDA Mode12_Update_Data20,X
	STA Sprite_RAM+33,Y
loc_09_A9CE:
	LDX $6910
	LDA $6802,X
	CMP #$02
	BNE loc_09_A9E5
	LDA Sprite_RAM+34,Y
	AND #$03
	STA Sprite_RAM+34,Y
	ORA #$40
	STA Sprite_RAM+38,Y
loc_09_A9E5:
	LDX Player_Current
	LDA Player_Character,X
	CMP #$02
	BNE loc_09_A9FF
	LDA Sprite_RAM+33,Y
	ORA #$20
	STA Sprite_RAM+33,Y
	LDA Sprite_RAM+37,Y
	ORA #$20
	STA Sprite_RAM+37,Y
loc_09_A9FF:
	LDX $6910
	RTS
Mode12_Update_Sub15:
	LDA $6802
	CMP #$02
	BEQ loc_09_AA3C
	LDA $6803
	CMP #$02
	BEQ loc_09_AA3C
	LDA $68BB
	BNE loc_09_AA39
	LDX #$01
	LDY #$04
loc_09_AA1A:
	JSR Mode12_Update_Sub16
	DEY
	DEY
	DEY
	DEY
	DEX
	BPL loc_09_AA1A
	JSR Mode12_Update_Sub17
	BCC loc_09_AA3C
	LDA #$01
	STA $6802
	STA $6803
	LDA #$08
	STA $68BB
	JMP loc_09_AA4A
loc_09_AA39:
	DEC $68BB
loc_09_AA3C:
	RTS
Mode12_Update_Data22:
	.byte $10
Mode12_Update_Data23:
	.byte $F0, $10, $F0
Mode12_Update_Data24:
	.byte $D0
Mode12_Update_Data25:
	.byte $00, $D0
Mode12_Update_Data26:
	.byte $00
Mode12_Update_Data27:
	.byte $12, $00
Mode12_Update_Data28:
	.byte $00
Mode12_Update_Data29:
	.byte $04, $00
loc_09_AA4A:
	LDA $6813
	SEC
	SBC $6814
	PHP
	BPL loc_09_AA59
	EOR #$FF
	CLC
	ADC #$01
loc_09_AA59:
	CMP #$08
	BCC loc_09_AAAC
	LDY #$00
	PLP
	BCC loc_09_AA63
	INY
loc_09_AA63:
	LDA Mode12_Update_Data24,Y
	AND $6835
	BMI loc_09_AA87
	LDA Mode12_Update_Data24,Y
	STA $6835
	LDA $6897
	AND #$04
	BEQ loc_09_AA87
	LDA Mode12_Update_Data26,Y
	STA $68B7
	LDA Sound_RequestSFX1
	ORA Mode12_Update_Data28,Y
	STA Sound_RequestSFX1
loc_09_AA87:
	LDA Mode12_Update_Data25,Y
	AND $6836
	BMI loc_09_AAAB
	LDA Mode12_Update_Data25,Y
	STA $6836
	LDA $6898
	AND #$04
	BEQ loc_09_AAAB
	LDA Mode12_Update_Data27,Y
	STA $68B8
	LDA Sound_RequestSFX1
	ORA Mode12_Update_Data29,Y
	STA Sound_RequestSFX1
loc_09_AAAB:
	RTS
loc_09_AAAC:
	PLP
	LDY #$00
	LDA $6824
	CMP $6825
	BCS loc_09_AAB8
	INY
loc_09_AAB8:
	EOR $6825
	BPL loc_09_AACA
	LDA #$EF
	CMP $6824
	BCC loc_09_AAC9
	CMP $6825
	BCS loc_09_AACA
loc_09_AAC9:
	INY
loc_09_AACA:
	LDA Mode12_Update_Data22,Y
	STA $6846
	LDA Mode12_Update_Data23,Y
	STA $6847
	TYA
	AND #$01
	CLC
	ADC #$01
	STA $6867
	EOR #$03
	STA $6866
	RTS
Mode12_Update_Sub16:
	LDA $6813,X
	CLC
	ADC #$02
	STA a:Temp_00,Y
	LDA #$0E
	STA a:Temp_02,Y
	LDA $6824,X
	CLC
	ADC #$04
	STA a:Temp_01,Y
	LDA #$08
	STA a:Temp_03,Y
	RTS
Mode12_Update_Sub17:
	TXA
	PHA
	LDX #$01
loc_09_AB06:
	LDA Temp_04,X
	SEC
	SBC Temp_00,X
	CLC
	ADC Temp_06,X
	STA Temp_08
	LDA Temp_02,X
	CLC
	ADC Temp_06,X
	CMP Temp_08
	BCC loc_09_AB1C
	DEX
	BPL loc_09_AB06
loc_09_AB1C:
	PLA
	TAX
	RTS
Mode12_Update_Data30:
	.byte $00, $00, $00, $00, $00, $01, $01, $01, $01, $01, $00, $01, $00, $01, $00, $00
	.byte $02, $00, $02, $00, $01, $02, $01, $02, $01, $02, $02, $02, $02, $02
Mode12_Update_Data31:
	.byte $10, $E0
Mode12_SetEntityVar_Data1:
	.byte $06, $FA, $06, $10, $F0, $10
Mode12_Update_Data32:
	.byte $08, $E8
Mode12_Update_Data33:
	.byte $10, $F0
Mode12_Update_Sub18:
	LDA $68CD
	ORA $68CE
	ORA $6932
	BNE loc_09_AB73
	INC $69AB
	LDA $69AB
	AND #$1F
	BNE loc_09_AB74
	INC $690F
	BNE loc_09_AB74
	JSR Mode12_Update_Sub19
	TXA
	BMI loc_09_AB74
	LDA #$10
	STA $6837,X
	LDA #$05
	STA $68BD,X
loc_09_AB73:
	RTS
loc_09_AB74:
	LDA $69AB
	CMP #$80
	BNE loc_09_ABEF
	INC $690E
	LDA $690E
	AND #$07
	BNE loc_09_ABEF
Mode12_Update_Sub19:
	LDX #$06
	JSR Mode12_Update_Sub20
	TXA
	BMI loc_09_ABEE
	DEC $68CC
	CPX #$05
	BCS loc_09_AB97
	JMP Mode12_Update_Sub39
loc_09_AB97:
	LDA $690E
	LSR A
	AND #$01
	TAY
	LDA Mode12_Update_Data33,Y
	STA $6848,X
	LDA Mode12_Update_Data32,Y
	STA $6826,X
	JSR Mode12_SharedSub2
	LDY #$00
	LDA $6813,Y
	STA $6815,X
	LDA #$04
	STA $68BD,X
	LDA #$00
	STA $6837,X
	STA $68A8,X
	JSR Mode12_SharedSub1
	LDA #$20
	STA $68EB,X
	RTS
Mode12_SharedSub1:
	LDA #$00
	STA $6946,X
	STA $68A8,X
	STA $68FC,X
	STA $6933,X
	STA $6955,X
	STA $6920,X
	STA $68CF,X
	STA $68DC,X
	STA $697E,X
	STA $68EB,X
	STA $6971,X
loc_09_ABEE:
	RTS
loc_09_ABEF:
	LDA $68CC
	CMP #$05
	BEQ loc_09_ABEE
	LDA $69AB
	AND #$FF
	BNE loc_09_ABEE
	LDA $699C
	ASL A
	ASL A
	ADC $699C
	ADC $68CC
	TAY
	LDA Mode12_Update_Data30,Y
	JSR JumpTable_Dispatch
Mode12_SharedSub1_Table1:
	.word Mode12_SharedSub1_Sub1
	.word loc_09_AC31
	.word loc_09_AC15
loc_09_AC15:
	JSR Mode12_SharedSub1_Sub1
	TXA
	BMI loc_09_AC30
	LDA #$02
	STA $68BD,X
	LDA $6962
	BEQ loc_09_AC30
	DEC $6962
	LDA #$01
	STA $6955,X
	JSR Mode12_Update_Sub21
loc_09_AC30:
	RTS
loc_09_AC31:
	JSR Mode12_SharedSub1_Sub1
	TXA
	BMI loc_09_AC3C
	LDA #$03
	STA $68BD,X
loc_09_AC3C:
	RTS
Mode12_SharedSub1_Sub1:
	LDX #$04
Mode12_Update_Sub20:
	LDA $6804,X
	BEQ loc_09_AC48
	DEX
	BPL Mode12_Update_Sub20
	RTS
loc_09_AC48:
	INC $68CC
	LDA #$01
	STA $6804,X
	LDA #$20
	STA $6815,X
	LDA #$00
	STA $6837,X
	LDA #$00
	STA $68BD,X
	JSR Mode12_SharedSub1
	LDA #$30
	STA $6920,X
Mode12_Update_Sub21:
	LDA $68CC
	AND #$01
	TAY
	LDA Mode12_Update_Data31,Y
	STA $6826,X
Mode12_SetEntityVar:
	LDA $68CC
	CMP #$05
	BNE loc_09_AC85
	LDA $69A2
	BEQ loc_09_AC85
	STA $6933,X
	INY
	INY
	INY
loc_09_AC85:
	LDA Mode12_SetEntityVar_Data1,Y
	STA $6848,X
	RTS
Mode12_Update_Data34:
	.byte $30, $98, $38, $90, $40, $88, $48, $80, $50, $78, $58, $70
Mode12_Update_Data35:
	.byte $60, $68, $30, $98, $38, $90, $40, $88, $48, $80, $50, $78, $58, $70, $60
Mode12_Update_Sub22:
	DEC $68CB
	BPL loc_09_ACB1
	LDA #$0D
	STA $68CB
loc_09_ACB1:
	LDX #$0B
loc_09_ACB3:
	STX $6910
	TXA
	CLC
	ADC $68CB
	TAY
	LDA Mode12_Update_Data34,Y
	STA $68CA
	JSR Mode12_SharedSub2
	JSR Mode12_Update_Sub23
	DEX
	BPL loc_09_ACB3
loc_09_ACCB:
	RTS
Mode12_Update_Sub23:
	LDA $68CF,X
	BEQ loc_09_ACD4
	DEC $68CF,X
loc_09_ACD4:
	LDA $697E,X
	BEQ loc_09_ACDC
	DEC $697E,X
loc_09_ACDC:
	LDA $6804,X
	BEQ loc_09_ACCB
	JSR JumpTable_Dispatch
Mode12_Update_Sub23_Table1:
	.word loc_09_ACCB
	.word loc_09_ACEC
	.word loc_09_B4A7
	.word loc_09_B53F
loc_09_ACEC:
	LDA $68CF,X
	ORA $697E,X
	BEQ loc_09_AD04
	JSR Mode12_Update_Sub13
	JSR Mode12_Update_Sub27
	LDA $68BD,X
	CMP #$07
	BEQ loc_09_AD14
	JMP loc_09_AFCE
loc_09_AD04:
	LDA $68DC,X
	BEQ loc_09_AD0C
	DEC $68DC,X
loc_09_AD0C:
	LDA $6920,X
	BEQ loc_09_AD14
	DEC $6920,X
loc_09_AD14:
	LDA $68EB,X
	BEQ loc_09_AD1C
	DEC $68EB,X
loc_09_AD1C:
	LDA #$01
	LDY $6848,X
	BPL loc_09_AD25
	LDA #$02
loc_09_AD25:
	STA $6868,X
	LDA #$04
	LDY $6837,X
	BPL loc_09_AD31
	LDA #$08
loc_09_AD31:
	STA $6964,X
	LDA $68BD,X
	JSR JumpTable_Dispatch
Mode12_Update_Sub23_Table2:
	.word loc_09_AF6A
	.word loc_09_AEB3
	.word loc_09_AF6A
	.word loc_09_AECF
	.word loc_09_B660
	.word loc_09_B660
	.word loc_09_B660
	.word loc_09_ADE0
	.word loc_09_AD7B
	.word loc_09_AD76
	.word loc_09_AD7B
	.word loc_09_AD52
loc_09_AD52:
	JSR Mode12_Update_Sub47
	JSR Mode12_Update_Sub48
	LDA $6837,X
	BMI loc_09_AD61
	CMP #$7D
	BCS loc_09_AD6A
loc_09_AD61:
	INC $6837,X
	INC $6837,X
	INC $6837,X
loc_09_AD6A:
	LDA $6946,X
	BEQ loc_09_AD72
	JMP Mode12_Update_Sub39
loc_09_AD72:
	JSR Mode12_Update_Sub28
	RTS
loc_09_AD76:
	LDA #$00
	STA $6848,X
loc_09_AD7B:
	JSR Mode12_Update_Sub47
	JSR Mode12_Update_Sub48
	JSR Mode12_Update_Sub13
	INC $6837,X
	LDA $68BD,X
	CMP #$0A
	BEQ loc_09_AD9E
	INC $6837,X
	LDA $6899,X
	AND #$03
	AND $6868,X
	BEQ loc_09_AD9E
	JSR Mode12_Update_Sub32
loc_09_AD9E:
	LDA $6946,X
	BNE loc_09_ADD3
	LDA $6899,X
	AND #$04
	BEQ loc_09_ADC1
	JSR Mode12_Update_Sub26
	LDA $68BD,X
	CMP #$0A
	BNE loc_09_ADBE
	LDA $6837,X
	BMI loc_09_ADBE
	LDA #$DC
	STA $6837,X
loc_09_ADBE:
	JSR Mode12_Update_Sub27
loc_09_ADC1:
	LDY $68BD,X
	LDX Mode12_Update_Data41,Y
	LDA Frame_Counter
	LSR A
	LSR A
	AND #$03
	JSR Mode12_Update_Sub29
	JSR Mode12_Update_Sub35
loc_09_ADD3:
	RTS
Mode12_Update_Data36:
	.byte $09, $0F, $09, $0F
Mode12_Update_Data37:
	.byte $91, $91, $91, $95, $91, $95, $95, $95
loc_09_ADE0:
	LDY $68EB,X
	BEQ loc_09_ADEB
	DEY
	BNE loc_09_AE1D
	JMP Mode12_Update_Sub39
loc_09_ADEB:
	LDA $6932
	ORA a:Objects_XHi
	ORA $68CF,X
	BNE loc_09_AE1D
	JSR Mode12_Update_Sub13
	LDA $68A8,X
	BEQ loc_09_AE17
	JSR Mode12_Update_Sub47
	JSR Mode12_Update_Sub48
	INC $6837,X
	INC $6837,X
	LDA $6815,X
	CMP #$E0
	BCC loc_09_AE17
	LDA #$00
	STA $6804,X
	RTS
loc_09_AE17:
	JSR Mode12_Update_Sub35
	INC $6859,X
loc_09_AE1D:
	LDY $68CA
	LDA $68EB,X
	BEQ loc_09_AE39
	LDA Sprite_RAM
	CMP #$F8
	BEQ loc_09_AE37
	LDA Sprite_RAM+8
	CMP #$F8
	BNE loc_09_AE39
	LDY #$08
	BNE loc_09_AE39
loc_09_AE37:
	LDY #$00
loc_09_AE39:
	LDA $0478
	CMP #$0B
	BNE loc_09_AE47
	LDA $6899,X
	AND #$03
	BNE loc_09_AEAE
loc_09_AE47:
	LDA #$00
	CMP $6920,X
	LDA #$03
	BCS loc_09_AE52
	LDA #$23
loc_09_AE52:
	STA Sprite_RAM+2,Y
	LDA $6815,X
	STA Sprite_RAM,Y
	LDA $6826,X
	STA Sprite_RAM+3,Y
	LDA $68EB,X
	BEQ loc_09_AE99
	LSR A
	AND #$07
	TAX
	LDA Mode12_Update_Data37,X
	STA Sprite_RAM+1,Y
	CLC
	ADC #$02
	STA Sprite_RAM+5,Y
	LDX $6910
	LDA $6815,X
	STA Sprite_RAM+4,Y
	LDA $6826,X
	SEC
	SBC #$04
	STA Sprite_RAM+3,Y
	CLC
	ADC #$08
	STA Sprite_RAM+7,Y
	LDA #$03
	STA Sprite_RAM+2,Y
	STA Sprite_RAM+6,Y
	JMP loc_09_AEAE
loc_09_AE99:
	LDA $6859,X
	LSR A
	LSR A
	CLC
	ADC $6910
	AND #$03
	TAY
	LDA Mode12_Update_Data36,Y
	LDY $68CA
	STA Sprite_RAM+1,Y
loc_09_AEAE:
	RTS
	.byte $D0
Mode12_Update_Data38:
	.byte $20, $E0
Mode12_Update_Data39:
	.byte $10
loc_09_AEB3:
	ASL $FA
Mode12_Update_Sub24:
	LDA $6848,X
	PHA
	LDA $6920,X
	BEQ loc_09_AEC7
	LDY $6868,X
	LDA Mode12_Update_Data39,Y
	STA $6848,X
loc_09_AEC7:
	JSR Mode12_Update_Sub47
	PLA
	STA $6848,X
	RTS
loc_09_AECF:
	JSR Mode12_Update_Sub25
	LDY $68EB,X
	BEQ loc_09_AEDF
	DEY
	BNE loc_09_AEF1
	LDA #$E4
	STA $6837,X
loc_09_AEDF:
	JSR Mode12_Update_Sub24
	JSR Mode12_Update_Sub48
	LDA $6837,X
	BMI loc_09_AEEE
	CMP #$40
	BCS loc_09_AEF1
loc_09_AEEE:
	INC $6837,X
loc_09_AEF1:
	JSR Mode12_Update_Sub13
	LDA $6899,X
	AND #$04
	BNE loc_09_AF07
	LDA $6859,X
	CLC
	ADC #$04
	STA $6859,X
	JMP loc_09_AF2D
loc_09_AF07:
	ASL A
	STA $6859,X
	LDA $68EB,X
	BNE loc_09_AF15
	LDA #$10
	STA $68EB,X
loc_09_AF15:
	JSR Mode12_Update_Sub26
	JSR Mode12_Update_Sub27
	LDA $6920,X
	BEQ loc_09_AF2D
	LDA #$00
	STA $68EB,X
	STA $6837,X
	LDA Frame_Counter
	STA $6859,X
loc_09_AF2D:
	JMP loc_09_AFCE
Mode12_Update_Sub25:
	LDA $6815,X
	CMP #$A0
	BCC loc_09_AF69
	LDY $6868,X
	LDA $6826,X
	CMP loc_09_AEAE,Y
	BNE loc_09_AF49
	LDA #$60
	STA $6920,X
	BNE loc_09_AF69
loc_09_AF49:
	CMP Mode12_Update_Data38,Y
	BNE loc_09_AF69
	LDA #$20
	STA $6815,X
	LDA Random_Bytes+1
	AND #$01
	TAY
	LDA Mode12_Update_Data31,Y
	STA $6826,X
	EOR $6848,X
	BPL loc_09_AF67
	JSR Mode12_Update_Sub32
loc_09_AF67:
	PLA
	PLA
loc_09_AF69:
	RTS
loc_09_AF6A:
	JSR Mode12_Update_Sub25
	JSR Mode12_Update_Sub24
	JSR Mode12_Update_Sub48
	LDA $6837,X
	BMI loc_09_AF7C
	CMP #$40
	BCS loc_09_AF82
loc_09_AF7C:
	INC $6837,X
	INC $6837,X
loc_09_AF82:
	JSR Mode12_Update_Sub13
	LDA $6899,X
	AND #$04
	BNE loc_09_AF92
	STA $6859,X
	JMP loc_09_AFCE
loc_09_AF92:
	LDA $6837,X
	PHA
	JSR Mode12_Update_Sub26
	JSR Mode12_Update_Sub27
	LDA $68BD,X
	CMP #$02
	BNE loc_09_AFA6
	INC $6859,X
loc_09_AFA6:
	LDA $6933,X
	ORA $6955,X
	BEQ loc_09_AFB1
	INC $6859,X
loc_09_AFB1:
	INC $6859,X
	LDA $6920,X
	BEQ loc_09_AFBC
	INC $6859,X
loc_09_AFBC:
	PLA
	CMP #$10
	BCC loc_09_AFCE
	LDA $6971,X
	BEQ loc_09_AFCE
	STA $6848,X
	LDA #$00
	STA $6971,X
loc_09_AFCE:
	JSR Mode12_Update_Sub28
	JSR Mode12_Update_Sub30
	JSR Mode12_Update_Sub35
	RTS
Mode12_Update_Sub26:
	LDA $6815,X
	AND #$F0
	STA $6815,X
	LDA #$00
	STA $6837,X
loc_09_AFE5:
	RTS
Mode12_Update_Sub27:
	LDA $6837,X
	BMI loc_09_AFE5
	LDA $6920,X
	BNE loc_09_AFE5
	LDA $68FC,X
	CMP #$C2
	BEQ loc_09_AFFC
	LDA $68BC
	BEQ loc_09_B071
loc_09_AFFC:
	LDA Sound_RequestSFX1
	ORA #$04
	STA Sound_RequestSFX1
	LDA #$00
	STA $68CF,X
	STA $697E,X
	LDA $68BD,X
	CMP #$08
	BCS loc_09_B04D
	CMP #$02
	BNE loc_09_B031
	LDA $6804,X
	CMP #$02
	BEQ loc_09_B031
	LDA $6955,X
	BNE loc_09_B031
	LDA #$01
	STA $6955,X
	LDA $6848,X
	JSR Mode12_Update_Sub37
	JMP loc_09_B048
loc_09_B031:
	LDA $6804,X
	EOR #$03
	STA $6804,X
	CMP #$01
	BNE loc_09_B048
	LDY $6868,X
Mode12_Update_Data9_00:
	DEY
	JSR Mode12_SetEntityVar
	LDA #$00
	BEQ loc_09_B04A
loc_09_B048:
	LDA #$FF
loc_09_B04A:
	STA $68EB,X
loc_09_B04D:
	LDA $68FC,X
	CMP #$C2
	BNE loc_09_B06C
	LDA $6899,X
	AND #$C0
	CMP #$C0
	BEQ loc_09_B06C
	LDY #$01
	ASL A
	BCC loc_09_B063
	DEY
loc_09_B063:
	LDA $6848,X
	STA $6971,X
	JSR Mode12_SetEntityVar
loc_09_B06C:
	LDA #$E0
	STA $6837,X
loc_09_B071:
	RTS
Mode12_Update_Data40:
	.byte $03, $03, $03, $03, $03, $03, $03, $03, $03, $03, $03, $02
Mode12_Update_Data41:
	.byte $00, $00, $04, $0C, $08, $08, $08, $10, $12, $14, $16, $18
Mode12_Update_Data42:
	.byte $00, $00, $01, $02, $00, $00, $00, $00, $02, $02, $02, $02
Mode12_Update_Data43:
	.byte $B5
Mode12_Update_Data44:
	.byte $B7, $B1, $B3, $8D, $8F, $9D, $9F, $A1, $A3, $A5, $A7, $E9, $E9, $EB, $EB, $09
	.byte $09, $E7, $E7, $E9, $E9, $EB, $EB, $37, $37, $91, $93, $95, $97, $B1, $B3, $E1
	.byte $F1
Mode12_Update_Data45:
	.byte $08, $08, $08, $00, $08, $00, $00, $00, $00, $00, $00, $08, $00, $08, $08, $08
Mode12_Update_Sub28:
	LDY $68BD,X
	CPY #$04
	BEQ loc_09_B0D3
	CPY #$05
	BNE loc_09_B0EA
loc_09_B0D3:
	LDA $68EB,X
	BEQ loc_09_B0EA
	LSR A
	LSR A
	AND #$0F
	TAY
	LDA Mode12_Update_Data45,Y
	STA $6859,X
	LDX #$1A
	LDA #$03
	JMP Mode12_Update_Sub29
loc_09_B0EA:
	LDX Mode12_Update_Data41,Y
	LDA Mode12_Update_Data40,Y
Mode12_Update_Sub29:
	STA Temp_00
	STX Temp_01
	LDX $6910
	LDA $6946,X
	BEQ loc_09_B0FD
	RTS
loc_09_B0FD:
	LDY $68BD,X
	LDA Mode12_Update_Data42,Y
	STA Temp_04
	LDA $6933,X
	BEQ loc_09_B10E
	LDA #$02
	STA Temp_00
loc_09_B10E:
	LDA $6815,X
	STA Temp_03
	LDY #$00
	LDA $6804,X
	CMP #$02
	BCC loc_09_B131
	LDA $68BD,X
	CMP #$03
	BEQ loc_09_B131
	CMP #$02
	BCS loc_09_B12F
	INC Temp_03
	INC Temp_03
	LDA #$1E
	STA Temp_01
loc_09_B12F:
	LDY #$80
loc_09_B131:
	LDA $6920,X
	BEQ loc_09_B13E
	DEC Temp_03
	DEC Temp_03
	DEC Temp_03
	LDY #$20
loc_09_B13E:
	LDA $6804,X
	CMP #$01
	BEQ loc_09_B150
	LDA $68BD,X
	CMP #$00
	BEQ loc_09_B150
	TYA
	ORA #$80
	TAY
loc_09_B150:
	STY Temp_02
	LDY $68CA
	LDA $6826,X
	CLC
	ADC $699D
	STA Sprite_RAM+3,Y
	CLC
	ADC #$08
	STA Sprite_RAM+7,Y
	LDA #$00
	STA $699D
	LDA Temp_03
	STA Sprite_RAM,Y
	STA Sprite_RAM+4,Y
	LDA Temp_04
	AND #$01
	BEQ loc_09_B18A
	LDA $6859,X
	LDY #$00
	AND #$08
	BEQ loc_09_B183
	LDY #$40
loc_09_B183:
	TYA
	LDY $68CA
	JMP loc_09_B194
loc_09_B18A:
	LDA $6868,X
	LSR A
	LDA #$00
	BCC loc_09_B194
	LDA #$40
loc_09_B194:
	ORA Temp_00
	ORA Temp_02
	STA Sprite_RAM+2,Y
	STA Sprite_RAM+6,Y
	LDA Temp_04
	AND #$02
	BEQ loc_09_B1B1
	LDA Sprite_RAM+2,Y
	AND #$BF
	STA Sprite_RAM+2,Y
	ORA #$40
	STA Sprite_RAM+6,Y
loc_09_B1B1:
	LDA $68BD,X
	CMP #$02
	BNE loc_09_B1C3
	LDA $6955,X
	LDX Temp_01
	AND #$01
	BNE loc_09_B1D6
	BEQ loc_09_B1D8
loc_09_B1C3:
	LDA Temp_04
	AND #$01
	BEQ loc_09_B1CD
	LDA #$00
	BEQ loc_09_B1D0
loc_09_B1CD:
	LDA $6859,X
loc_09_B1D0:
	LDX Temp_01
	AND #$08
	BEQ loc_09_B1D8
loc_09_B1D6:
	INX
	INX
loc_09_B1D8:
	LDA Sprite_RAM+2,Y
	AND #$40
	BEQ loc_09_B1EE
	LDA Mode12_Update_Data43,X
	STA Sprite_RAM+5,Y
	LDA Mode12_Update_Data44,X
	STA Sprite_RAM+1,Y
	JMP loc_09_B1FA
loc_09_B1EE:
	LDA Mode12_Update_Data43,X
	STA Sprite_RAM+1,Y
	LDA Mode12_Update_Data44,X
	STA Sprite_RAM+5,Y
loc_09_B1FA:
	LDX $6910
	RTS
Mode12_Update_Sub30:
	CPX #$00
	BEQ loc_09_B215
	TXA
	CLC
	ADC Frame_Counter
	LSR A
	BCC loc_09_B215
	TXA
	TAY
	DEY
	STY Temp_0F
loc_09_B20E:
	JSR Mode12_Update_Sub31
	DEC Temp_0F
	BPL loc_09_B20E
loc_09_B215:
	RTS
Mode12_Update_Sub31:
	LDY Temp_0F
	LDA $68BD,Y
	CMP #$04
	BEQ loc_09_B1FA
	CMP #$05
	BEQ loc_09_B1FA
	LDA $6804,Y
	BEQ loc_09_B1FA
	CMP #$03
	BCS loc_09_B234
	LDA $6920,X
	ORA $6920,Y
	BEQ loc_09_B237
loc_09_B234:
	JMP loc_09_B2BC
loc_09_B237:
	LDA $68DC,X
	BEQ loc_09_B241
	LDA $68DC,Y
	BNE loc_09_B2BC
loc_09_B241:
	LDX Temp_0F
	LDY #$04
	JSR Mode12_Update_Sub34
	LDX $6910
	LDY #$00
	JSR Mode12_Update_Sub34
	JSR Mode12_Update_Sub17
	BCC loc_09_B2BC
	LDY Temp_0F
	LDA $6899,X
	AND $6899,Y
	AND #$04
	BEQ loc_09_B2BC
	LDA $68CF,X
	BNE loc_09_B28B
	LDA #$28
	STA $68DC,X
	LDA $6804,X
	CMP #$01
	BNE loc_09_B27C
	LDA #$10
	STA $68CF,X
	LDA #$08
	STA $6859,X
loc_09_B27C:
	LDA $6826,X
	CMP $6826,Y
	ROR A
	EOR $6848,X
	BMI loc_09_B28B
	JSR Mode12_Update_Sub32
loc_09_B28B:
	LDA $68CF,Y
	BNE loc_09_B2BC
	LDA #$28
	STA $68DC,Y
	LDA $6804,Y
	CMP #$01
	BNE loc_09_B2A6
	LDA #$10
	STA $68CF,Y
	LDA #$08
	STA $6859,Y
loc_09_B2A6:
	LDA $6826,Y
	CMP $6826,X
	ROR A
	EOR $6848,Y
	BMI loc_09_B2B7
	LDX Temp_0F
	JSR Mode12_Update_Sub32
loc_09_B2B7:
	LDY Temp_0F
	LDX $6910
loc_09_B2BC:
	LDX $6910
	RTS
Mode12_Update_Sub32:
	LDA $6848,X
	EOR #$FF
	CLC
	ADC #$01
	STA $6848,X
	RTS
Mode12_Update_Sub33:
	LDA $6824,Y
	LDY #$00
	SBC $6826,X
	BPL loc_09_B2D7
	INY
loc_09_B2D7:
	RTS
Mode12_Update_Sub34:
	LDA $6815,X
	CLC
	ADC #$06
	STA a:Temp_00,Y
	LDA #$04
	STA a:Temp_02,Y
	LDA $6826,X
	CLC
	ADC #$02
	STA a:Temp_01,Y
	LDA $68BD,X
	CMP #$07
	LDA #$0C
	BCC loc_09_B2FA
	LDA #$05
loc_09_B2FA:
	STA a:Temp_03,Y
loc_09_B2FD:
	RTS
Mode12_Update_Data46:
	.byte $E0, $20
Mode12_Update_Sub35:
	LDA $6802
	CMP #$03
	BEQ loc_09_B30B
	CMP #$01
	BNE loc_09_B2FD
loc_09_B30B:
	LDA $6803
	CMP #$03
	BEQ loc_09_B316
	CMP #$01
	BNE loc_09_B2FD
loc_09_B316:
	TXA
	CLC
	ADC Frame_Counter
	LSR A
	BCS loc_09_B2FD
	LDA $68BD,X
	CMP #$06
	BEQ loc_09_B329
	LDA $6920,X
	BNE loc_09_B2FD
loc_09_B329:
	LDA #$01
	STA Temp_0F
loc_09_B32D:
	LDX Temp_0F
	LDA $6802,X
	CMP #$01
	BNE loc_09_B33B
	LDA $690C,X
	BEQ loc_09_B33E
loc_09_B33B:
	JMP loc_09_B3E9
loc_09_B33E:
	LDY #$04
	JSR Mode12_Update_Sub16
	LDY #$00
	LDX $6910
	JSR Mode12_Update_Sub34
	JSR Mode12_Update_Sub17
	LDY Temp_0F
	BCC loc_09_B33B
	LDA $68BD,X
	CMP #$08
	BCC loc_09_B35C
	JMP loc_09_B466
loc_09_B35C:
	CMP #$07
	BNE loc_09_B394
	LDA Sound_RequestSFX
	ORA #$01
	STA Sound_RequestSFX
	LDA #$0F
	STA $68EB,X
	LDA $6930,Y
	CLC
	ADC #$01
	STA $6930,Y
	LDA $6930
	CLC
	ADC $6931
	CMP #$05
	BNE loc_09_B390
Mode12_Update_Sub36:
	LDY #$0B
	LDA #$FF
loc_09_B385:
	STA $68CF,Y
	DEY
	BPL loc_09_B385
	LDA #$80
	STA $6932
loc_09_B390:
	JSR Mode12_Update_Sub5
	RTS
loc_09_B394:
	LDA $6804,X
	CMP #$01
	BNE loc_09_B3F4
	LDY #$0B
	LDA #$FF
loc_09_B39F:
	STA $68CF,Y
	DEY
	BPL loc_09_B39F
	LDA Temp_0F
	EOR #$01
	TAY
	LDA #$FF
	STA $68CD,Y
	LDY Temp_0F
	LDA #$20
	STA $6859,X
	STA $68E9,Y
	LDA Music_RequestB
	ORA #$01
	STA Music_RequestB
	LDA #$02
	STA $6802,Y
	INC $0785
	LDA #$D0
	STA $6835,Y
	LDA $68BD,X
	CMP #$04
	BEQ loc_09_B3E1
	CMP #$05
	BEQ loc_09_B3E1
	JSR Mode12_Update_Sub33
	INY
	TYA
	STA $6868,X
loc_09_B3E1:
	LDX $6910
	RTS
	.byte $88
	JSR Mode12_SetEntityVar
loc_09_B3E9:
	DEC Temp_0F
	BMI loc_09_B3F0
	JMP loc_09_B32D
loc_09_B3F0:
	LDX $6910
	RTS
loc_09_B3F4:
	LDA Sound_RequestSFX1
	ORA #$08
	STA Sound_RequestSFX1
	LDA $6846,Y
	LDY #$00
	CMP #$00
	BMI loc_09_B406
	INY
loc_09_B406:
	LDA Mode12_Update_Data46,Y
	STA $6848,X
	LDY Temp_0F
	LDA #$03
	STA $6804,X
	LDA #$E0
	STA $6837,X
	LDA #$0C
	STA $68B5,Y
	LDA $6930,Y
	CLC
	ADC #$01
	STA $6930,Y
	LDA $6930
	CLC
	ADC $6931
	CMP #$05
	BEQ loc_09_B455
	CMP #$04
	BNE loc_09_B458
	INC $69A2
	LDX #$04
loc_09_B43A:
	LDA $6804,X
	BEQ loc_09_B443
	CMP #$03
	BCC loc_09_B448
loc_09_B443:
	DEX
	BPL loc_09_B43A
	BMI loc_09_B458
loc_09_B448:
	LDA $6848,X
	JSR Mode12_Update_Sub37
	LDA #$01
	STA $6933,X
	BNE loc_09_B458
loc_09_B455:
	JSR Mode12_Update_Sub36
loc_09_B458:
	LDX $6910
	LDY Temp_0F
	LDA #$05
	STA $6800,Y
	JSR Mode12_Update_Sub5
	RTS
loc_09_B466:
	LDA $68EB,X
	BNE loc_09_B49A
	JSR Mode12_Update_Sub39
	LDA Sound_RequestSFX6
	ORA #$10
	STA Sound_RequestSFX6
	LDY Temp_0F
	LDA #$40
	STA $698B,Y
	LDY #$00
	LDA Temp_0F
	BEQ loc_09_B485
	LDY #$00
loc_09_B485:
	LDA Player_Cards+1,Y
	STA Player_Cards+2,Y
	LDA Player_Cards,Y
	STA Player_Cards+1,Y
	LDA $68BD,X
	SEC
	SBC #$07
	STA Player_Cards,Y
loc_09_B49A:
	RTS
Mode12_Update_Data47:
	.byte $02, $02, $04, $08, $10, $10
Mode12_Update_Data48:
	.byte $0A, $F6, $0C, $F4, $10, $F0
loc_09_B4A7:
	LDA $68CF,X
	BNE loc_09_B526
	LDA #$00
	STA $6859,X
	LDA $68EB,X
	BNE loc_09_B4E9
	JSR Mode12_Update_Sub28
	LDA #$01
	STA $6804,X
	LDA $6971,X
	PHA
	LDA #$00
	STA $6971,X
	PLA
Mode12_Update_Sub37:
	PHP
	BPL loc_09_B4D0
	EOR #$FF
	CLC
	ADC #$01
loc_09_B4D0:
	LDY #$00
	CMP #$0A
	BCC loc_09_B4D8
	INY
	INY
loc_09_B4D8:
	CMP #$0C
	BCC loc_09_B4DE
	INY
	INY
loc_09_B4DE:
	PLP
	BPL loc_09_B4E2
	INY
loc_09_B4E2:
	LDA Mode12_Update_Data48,Y
	STA $6848,X
	RTS
loc_09_B4E9:
	LDA Frame_Counter
	AND #$01
	BNE loc_09_B4F2
	DEC $68EB,X
loc_09_B4F2:
	LDA $68EB,X
	CMP #$60
	BCS loc_09_B50E
	LSR A
	LSR A
	LSR A
	LSR A
	LSR A
	TAY
	LDA Frame_Counter
	AND Mode12_Update_Data47,Y
	BEQ loc_09_B50E
	INC $699D
	LDA #$08
	STA $6859,X
loc_09_B50E:
	JSR Mode12_Update_Sub13
	LDA $6899,X
	AND #$04
	BEQ loc_09_B523
	JSR Mode12_Update_Sub26
	LDA #$00
	STA $6848,X
	JSR Mode12_Update_Sub27
loc_09_B523:
	JSR Mode12_Update_Sub38
loc_09_B526:
	JMP loc_09_AFCE
Mode12_Update_Sub38:
	JSR Mode12_Update_Sub47
	JSR Mode12_Update_Sub48
	LDA $6837,X
	BMI loc_09_B538
	CMP #$40
	BCS loc_09_B53E
loc_09_B538:
	INC $6837,X
	INC $6837,X
loc_09_B53E:
	RTS
loc_09_B53F:
	LDA $6933,X
	BNE loc_09_B549
	LDA $68CF,X
	BNE loc_09_B577
loc_09_B549:
	LDA $6815,X
	CMP #$E0
	BCC loc_09_B55B
	LDA $6946,X
	BNE loc_09_B55B
Mode12_Update_Sub39:
	LDA #$00
	STA $6804,X
	RTS
loc_09_B55B:
	JSR Mode12_Update_Sub38
	INC $6837,X
	LDA Frame_Counter
	AND #$01
	BNE loc_09_B577
	LDA $6848,X
	BEQ loc_09_B577
	BMI loc_09_B574
	DEC $6848,X
	DEC $6848,X
loc_09_B574:
	INC $6848,X
loc_09_B577:
	JMP Mode12_Update_Sub28
loc_09_B57A:
	RTS
Mode12_Update_Data49:
	.byte $00, $01, $04, $03
Mode12_Update_Data50:
	.byte $B9
Mode12_Update_Data51:
	.byte $BB, $99, $9B, $89, $8B
Mode12_Update_Data52:
	.byte $01, $04, $06
Mode12_Update_Sub40:
	LDA $68BC
	STA Temp_00
	BEQ loc_09_B59B
	DEC $68BC
	LSR A
	AND #$03
	TAY
	LDA Mode12_Update_Data49,Y
	STA Scroll_Y
loc_09_B59B:
	LDA $6940
	CMP #$03
	BEQ loc_09_B57A
	LDA #$98
	SEC
	SBC Scroll_Y
	STA Sprite_RAM+16
	STA Sprite_RAM+20
	LDA #$78
	STA Sprite_RAM+19
	CLC
	ADC #$08
	STA Sprite_RAM+23
	LDA $6940
	ASL A
	TAY
	LDA Mode12_Update_Data50,Y
	STA Sprite_RAM+17
	LDA Mode12_Update_Data51,Y
	STA Sprite_RAM+21
	LDA #$02
	STA Sprite_RAM+18
	STA Sprite_RAM+22
	LDX #$01
loc_09_B5D3:
	LDA $6940
	CMP #$03
	BEQ loc_09_B653
	LDA $6802,X
	CMP #$01
	BNE loc_09_B653
	LDY #$00
	JSR Mode12_Update_Sub16
	LDA #$98
	STA Temp_04
	LDA #$78
	STA Temp_05
	LDA #$10
	STA Temp_07
	LDY $6940
	SEC
	SBC Mode12_Update_Data52,Y
	STA Temp_06
	JSR Mode12_Update_Sub17
	BCC loc_09_B653
	LDY $6940
	LDA Mode12_Update_Data52,Y
	STA $6941,X
	LDA $6813,X
	SEC
	SBC $6941,X
	CMP #$8D
	BCS loc_09_B620
	LDA $6835,X
	BMI loc_09_B653
	LDA #$04
	STA $6897,X
	BEQ loc_09_B653
loc_09_B620:
	LDA $6813,X
	CLC
	ADC $6941,X
	CMP #$A1
	BCC loc_09_B653
	LDA $6835,X
	BPL loc_09_B653
	LDA Sound_RequestSFX
	ORA #$08
	STA Sound_RequestSFX
	INC $6940
	LDA #$00
	STA $6835,X
	LDA #$A9
	SEC
	SBC $6941,X
	STA $6813,X
	LDA #$08
	STA $68B9,X
	LDA #$10
	STA $68BC
loc_09_B653:
	DEX
	BMI loc_09_B659
	JMP loc_09_B5D3
loc_09_B659:
	RTS
Mode12_Update_Data53:
	.byte $FF, $01
Mode12_Update_Data54:
	.byte $F0
Mode12_Update_Data55:
	.byte $10, $E8, $08
loc_09_B660:
	LDA $68EB,X
	BEQ loc_09_B66F
	CMP #$20
	BNE loc_09_B66C
	JMP Mode12_Update_Sub39
loc_09_B66C:
	JMP Mode12_Update_Sub28
loc_09_B66F:
	JSR Mode12_Update_Sub28
	INC $6859,X
	INC $6859,X
	LDA $6859,X
	AND #$10
	BEQ loc_09_B698
	LDA Sprite_RAM+1,Y
	PHA
	LDA Sprite_RAM+5,Y
	STA Sprite_RAM+1,Y
	PLA
	STA Sprite_RAM+5,Y
	LDA Sprite_RAM+2,Y
	EOR #$C0
	STA Sprite_RAM+2,Y
	STA Sprite_RAM+6,Y
loc_09_B698:
	LDY $6868,X
	LDA $6826,X
	CMP Mode12_Update_Data55,Y
	BNE loc_09_B6AF
	LDA $68BD,X
	CMP #$04
	BNE loc_09_B6AF
	LDA #$40
	STA $68EB,X
loc_09_B6AF:
	JSR Mode12_Update_Sub35
	JSR Mode12_Update_Sub13
	LDA $68BC
	BNE loc_09_B6C1
	LDA $68FC,X
	CMP #$C2
	BNE loc_09_B6C6
loc_09_B6C1:
	LDA #$40
	STA $68EB,X
loc_09_B6C6:
	LDA $68BD,X
	CMP #$04
	BNE loc_09_B6EC
	JSR Mode12_Update_Sub47
	JSR Mode12_Update_Sub48
	LDA $68A8,X
	AND #$01
	TAY
	LDA $6837,X
	CLC
	ADC Mode12_Update_Data53,Y
	STA $6837,X
	CMP Mode12_Update_Data54,Y
	BNE loc_09_B6EB
	INC $68A8,X
loc_09_B6EB:
	RTS
loc_09_B6EC:
	CMP #$06
	BEQ loc_09_B719
	LDA $6899,X
	AND #$03
	AND $6868,X
	BEQ loc_09_B6FD
	JSR Mode12_Update_Sub32
loc_09_B6FD:
	LDA $6899,X
	AND #$0C
	AND $6964,X
	BEQ Mode12_Update_Sub41
	LDA $6837,X
	EOR #$FF
	CLC
	ADC #$01
	STA $6837,X
Mode12_Update_Sub41:
	JSR Mode12_Update_Sub47
	JSR Mode12_Update_Sub48
	RTS
loc_09_B719:
	JSR Mode12_Update_Sub41
	INC $6837,X
	INC $6837,X
	LDA $6815,X
	CMP #$E0
	BCC loc_09_B72E
	LDA #$00
	STA $6804,X
loc_09_B72E:
	RTS
Mode12_Update_Sub42:
	LDX #$01
loc_09_B731:
	STX $6910
	TXA
	CLC
	ADC $68CB
	TAY
	LDA Mode12_Update_Data35,Y
	STA $68CA
	LDA $6811,X
	BEQ loc_09_B760
	PHA
	CMP #$0E
	BNE loc_09_B74D
	JSR Mode12_Update_Sub45
loc_09_B74D:
	PLA
	CMP #$01
	BNE loc_09_B75D
	JSR Mode12_Update_Sub44
	LDY $690A,X
	LDA #$C1
	STA $6000,Y
loc_09_B75D:
	JSR Mode12_Update_Sub43
loc_09_B760:
	DEX
	BPL loc_09_B731
	RTS
Mode12_Update_Sub43:
	LDA Objects_XHi
	ORA $68CD
	ORA $68CE
	ORA $6932
	BNE loc_09_B780
	DEC $6811,X
	JSR Mode12_Update_Sub46
	LDA $6844,X
	CLC
	ADC #$05
	STA $6844,X
loc_09_B780:
	LDY $68CA
	LDA $6833,X
	STA Sprite_RAM+3,Y
	CLC
	ADC #$08
	STA Sprite_RAM+7,Y
	LDA $6822,X
	STA Sprite_RAM,Y
	STA Sprite_RAM+4,Y
	LDA #$02
	STA Sprite_RAM+2,Y
	STA Sprite_RAM+6,Y
	LDA #$81
	STA Sprite_RAM+1,Y
	LDA #$83
	STA Sprite_RAM+5,Y
	RTS
Mode12_Update_Sub44:
	LDA #$02
	STA Temp_0C
	LDA #$03
	STA Temp_0D
	LDA #$12
	STA Temp_0E
	LDA #$13
	STA Temp_0F
	JMP loc_09_B7C8
Mode12_Update_Sub45:
	LDA #$FF
	STA Temp_0C
	STA Temp_0D
	STA Temp_0E
	STA Temp_0F
loc_09_B7C8:
	LDY PPU_BufferLen
	LDA #$08
	STA Temp_03
	LDA $690A,X
	PHA
	AND #$F0
	ASL A
	ROL Temp_03
	ASL A
	ROL Temp_03
	STA Temp_04
	PLA
	ASL A
	AND #$1F
	CLC
	ADC Temp_04
	STA PPU_Buffer+1,Y
	CLC
	ADC #$20
	STA PPU_Buffer+6,Y
	LDA Temp_03
	STA PPU_Buffer,Y
	STA PPU_Buffer+5,Y
	LDA #$02
	STA PPU_Buffer+2,Y
	STA PPU_Buffer+7,Y
	LDA Temp_0C
	STA PPU_Buffer+3,Y
	LDA Temp_0D
	STA PPU_Buffer+4,Y
	LDA Temp_0E
	STA PPU_Buffer+8,Y
	LDA Temp_0F
	STA PPU_Buffer+9,Y
	LDA #$00
	STA PPU_Buffer+10,Y
	TYA
	CLC
	ADC #$0A
	STA PPU_BufferLen
	RTS
Mode12_Update_Sub46:
	TXA
	CLC
	ADC #$0F
	BPL loc_09_B82E
Mode12_Update_Sub47:
	TXA
	CLC
	ADC #$13
	BPL loc_09_B82E
Mode12_Update_Sub48:
	TXA
	CLC
	ADC #$02
loc_09_B82E:
	TAX
	JSR Mode12_Update_Sub50
	LDX $6910
	RTS
Mode12_Update_Sub49:
	TXA
	CLC
	ADC #$11
	TAX
	JSR Mode12_Update_Sub50
	LDX $6910
	RTS
Mode12_Update_Sub50:
	LDA $6835,X
	ASL A
	ASL A
	ASL A
	ASL A
	CLC
	ADC $6875,X
	STA $6875,X
	PHP
	LDY #$00
	LDA $6835,X
	LSR A
	LSR A
	LSR A
	LSR A
	CMP #$08
	BCC loc_09_B861
	ORA #$F0
	DEY
loc_09_B861:
	PLP
	ADC $6813,X
	STA $6813,X
	ROL A
	CPX #$11
	BCS loc_09_B875
	ROR A
	TYA
	ADC $6944,X
	STA $6944,X
loc_09_B875:
	RTS
Mode12_SharedSub2:
	LDA $692D
	ASL A
	ASL A
	SEC
	ADC $692D
	STA $692D
	ASL $692E
	LDA #$20
	BIT $692E
	BCC loc_09_B890
	BEQ loc_09_B895
	BNE loc_09_B892
loc_09_B890:
	BNE loc_09_B895
loc_09_B892:
	INC $692E
loc_09_B895:
	LDA $692E
	EOR $692D
	STA $692F
	RTS
	.byte $80, $B7, $85, $00, $A5, $AB, $A4
; Runs each frame of a level while $0576 is set, by $799C.
Event576_Update:
	LDA $0542
	ORA $053F
	ORA Objects_Frozen
	BEQ loc_09_B8BD
	LDA $799D
	CMP #$13
	BCC loc_09_B8BC
	LDA #$80
	STA $05D3
loc_09_B8BC:
	RTS
loc_09_B8BD:
	STA $05D3
	LDA $79A4
	BEQ loc_09_B8C8
	DEC $79A4
loc_09_B8C8:
	LDA $799C
	JSR JumpTable_Dispatch
Event576_Update_Table:
	.word loc_09_BB5A
	.word loc_09_BB5A
	.word Event576_Update_Table_02
	.word Event576_Update_Table_03
	.word Event576_Update_Table_04
	.word Event576_Update_Table_05
Event576_Update_Data1:
	.byte $00, $04, $00, $04, $04, $04, $04, $00, $00, $00, $00, $04, $04, $04, $03, $00
	.byte $00, $04, $00, $00, $00
Event576_Update_Data2:
	.byte $04, $10, $00, $04, $00, $01, $00, $02, $00, $01, $00, $02, $00, $01, $00, $00
	.byte $02, $00, $01, $00, $70, $04, $00, $01, $00, $02, $00, $01, $00, $01, $00, $02
	.byte $00, $01, $00, $02, $00, $01, $00, $04, $00, $01, $00, $02, $00, $01, $00, $02
	.byte $00, $01, $00, $05, $04, $00, $02, $00, $01, $00, $02, $00, $01, $00, $02, $00
	.byte $01, $00, $02, $00, $01, $00, $02, $00, $01, $00, $00, $02, $00, $01, $04, $00
	.byte $01, $00, $02, $00, $01, $00, $02, $00, $0A, $02, $00, $05, $01, $00, $02, $00
	.byte $01, $04, $10, $04, $00, $01, $00, $02, $00, $00, $02, $00, $01, $00, $01, $00
	.byte $02, $00, $01, $00, $06, $00, $01, $00, $02, $00, $02, $00, $01, $00, $02, $00
	.byte $01, $00, $01, $00, $02, $00, $04, $00, $01, $00, $02, $00, $00, $02, $00, $01
	.byte $00, $04, $00, $00, $01, $00, $02, $00, $01, $00, $02, $00, $02, $00, $01, $00
	.byte $02, $00, $02, $00, $01, $00, $05, $00, $20, $00, $02, $30, $00, $30, $02, $00
	.byte $01, $00, $30, $00, $02, $00, $01, $00, $20, $02, $00, $01, $00, $02, $00, $01
	.byte $00, $30, $02, $00, $01, $00, $01, $04, $10, $00, $06, $04, $00, $01, $00, $30
	.byte $04, $00, $00, $0A, $00, $04, $00, $01, $00, $02, $00, $01, $50, $01, $00, $08
	.byte $00, $06, $02, $00, $00, $60, $80, $04, $00, $04, $10, $00, $04, $10
Event576_Update_Data3:
	.byte $08, $03, $80, $08, $40, $08, $3C, $10, $1E, $08, $87, $08, $19, $08, $FF, $88
	.byte $08, $45, $08, $35, $01, $08, $62, $06, $6E, $10, $62, $0A, $60, $06, $4C, $08
	.byte $6C, $06, $2C, $08, $31, $04, $93, $08, $FF, $08, $2E, $0E, $68, $10, $6A, $16
	.byte $56, $0C, $DF, $01, $03, $60, $03, $80, $04, $80, $04, $80, $04, $80, $04, $80
	.byte $04, $80, $04, $80, $06, $32, $08, $32, $06, $77, $FF, $05, $FF, $03, $08, $67
	.byte $01, $80, $03, $82, $0A, $87, $08, $9F, $08, $08, $63, $08, $0C, $40, $06, $78
	.byte $02, $08, $03, $08, $EE, $10, $67, $10, $FF, $48, $10, $67, $10, $34, $10, $67
	.byte $10, $78, $08, $48, $08, $38, $10, $26, $10, $1C, $08, $36, $08, $90, $0A, $68
	.byte $0A, $BF, $0D, $60, $0D, $56, $08, $7A, $11, $5F, $11, $FF, $94, $15, $45, $15
	.byte $80, $08, $71, $47, $06, $20, $0E, $18, $0E, $23, $06, $31, $06, $25, $14, $27
	.byte $0E, $35, $0A, $2C, $0A, $27, $08, $20, $02, $0E, $03, $01, $18, $02, $0C, $28
	.byte $0C, $20, $01, $2C, $0D, $10, $10, $20, $02, $10, $20, $12, $18, $17, $16, $12
	.byte $20, $03, $0C, $28, $06, $42, $01, $0F, $02, $E6, $05, $03, $27, $0A, $27, $0B
	.byte $08, $FF, $79, $08, $48, $08, $0E, $0C, $0E, $10, $0E, $04, $04, $18, $10, $08
	.byte $18, $08, $08, $FF, $8A, $01, $01, $08, $F9, $08, $05, $E8, $08, $04
Event576_Update_Data4:
	.byte $00, $01
Event576_Update_Data5:
	.byte $FF
Event576_Update_Data6:
	.byte $FF, $00, $04, $08, $0D, $11, $14, $1F, $2D
Event576_Update_Data7:
	.byte $00, $02, $00, $01, $00, $02, $00, $01, $00, $02, $00, $01, $00, $02, $01, $00
	.byte $02, $00, $04, $00, $00, $04, $00, $00, $02, $00, $01, $00, $01, $00, $02, $00
	.byte $05, $04, $00, $02, $00, $01, $00, $02, $00, $01, $00, $02, $00, $01
Event576_Update_Data8:
	.byte $FF, $10, $20, $10, $20, $0A, $26, $0A, $26, $04, $08, $08, $08, $04, $10, $0E
	.byte $10, $0E, $08, $FF, $68, $08, $F0, $F4, $10, $66, $10, $76, $10, $66, $10, $95
	.byte $02, $02, $90, $04, $78, $04, $78, $04, $78, $04, $78, $04, $78, $02
Event576_Update_Data9:
	.byte $27, $27, $27, $17, $07, $17
Event576_Update_Sub1:
	DEC $7A02
	BPL loc_09_BB59
	LDA #$05
	STA $7A02
	INC $7A01
	LDA $7A01
	CMP #$06
	BCC loc_09_BB52
	LDA #$00
	STA $7A01
loc_09_BB52:
	TAY
	LDA Event576_Update_Data9,Y
	STA $07BA
loc_09_BB59:
	RTS
loc_09_BB5A:
	LDX #$00
	JSR Event576_Update_Sub6
	LDA $799D
	CMP #$11
	BNE loc_09_BB6B
	PHA
	JSR Event576_Update_Sub1
	PLA
loc_09_BB6B:
	CMP #$0E
	BNE loc_09_BB72
	JSR Event576_Update_Sub4
loc_09_BB72:
	JSR Event576_Update_Sub2
	LDA $79A4
	LSR A
	BCS loc_09_BBB1
	PHA
	JSR Event576_Update_Sub5
	PLA
	BNE loc_09_BBB1
	LDA $79A3
	BEQ loc_09_BB8A
	JMP loc_09_BC0C
loc_09_BB8A:
	LDA $79A0
	BNE loc_09_BBE0
loc_09_BB8F:
	LDY $799D
	LDA $799E
	CMP Event576_Update_Data20,Y
	BNE loc_09_BBBC
	CPY #$13
	BCC loc_09_BBA1
	ROR $05D3
loc_09_BBA1:
	LDA #$00
	STA $79A9
	LDA Event576_Update_Data1,Y
	BNE loc_09_BBB2
	STA $79AA
	STA $79AB
loc_09_BBB1:
	RTS
loc_09_BBB2:
	STA $799F
	LDA #$FF
	STA $79A0
	BNE loc_09_BBD7
loc_09_BBBC:
	INC $799E
	LDY $799E
	LDA Event576_Update_Data2,Y
	LSR A
	LSR A
	LSR A
	LSR A
	BEQ loc_09_BC06
	STA $799F
	LDY $799E
	LDA Event576_Update_Data3,Y
	STA $79A0
loc_09_BBD7:
	LDY $799F
	LDA Event576_Update_Data5,Y
	STA $79A1
loc_09_BBE0:
	LDY $799F
	LDA $79A1
	CMP Event576_Update_Data6,Y
	BNE loc_09_BBFB
	LDA Event576_Update_Data5,Y
	STA $79A1
	LDA $79A0
	BMI loc_09_BBFB
	DEC $79A0
	BEQ loc_09_BB8F
loc_09_BBFB:
	INC $79A1
	LDY $79A1
	LDA Event576_Update_Data8,Y
	BNE loc_09_BC09
loc_09_BC06:
	LDA Event576_Update_Data3,Y
loc_09_BC09:
	STA $79A3
loc_09_BC0C:
	DEC $79A3
	LDA $79A0
	BEQ loc_09_BC1C
	LDY $79A1
	LDA Event576_Update_Data7,Y
	BPL loc_09_BC22
loc_09_BC1C:
	LDY $799E
	LDA Event576_Update_Data2,Y
loc_09_BC22:
	PHA
	LSR A
	LSR A
	AND #$03
	TAY
	LDA Event576_Update_Data4,Y
	CLC
	ADC $79A9
	STA $79A9
	PLA
	AND #$03
	TAY
	LDA Event576_Update_Data4,Y
	CLC
	ADC $79AA
	STA $79AA
	LDA #$04
	STA $79A4
	RTS
Event576_Update_Sub2:
	LDA #$01
	STA $05DC
	LDY Player_InAir
	BNE loc_09_BC66
	LDA $799D
	CMP #$13
	BCC loc_09_BC62
	LDA Player_YHi
	CMP #$01
	BNE loc_09_BC62
	LDA Player_Y
	CMP #$70
	BCS loc_09_BC63
loc_09_BC62:
	INY
loc_09_BC63:
	STY $79AF
loc_09_BC66:
	LDA Player_ScreenX
	CMP #$10
	BCC loc_09_BC70
	CMP #$E0
	BCC loc_09_BC86
loc_09_BC70:
	LDA $79A9
	CLC
	SBC Player_XVel
	EOR Player_ScreenX
	BMI loc_09_BC97
	LDA $79A9
	STA Player_XVel
	LDA #$00
	STA $0747
	BEQ loc_09_BC97
loc_09_BC86:
	LDA $79AF
	BNE loc_09_BC97
	LDA Player_X
	CLC
	ADC $79AD
	STA Player_X
	BCC loc_09_BC97
	INC Player_XHi
loc_09_BC97:
	LDA $79A9
	ASL A
	ROL A
	AND #$01
	STA $79A2
	LDA Player_XVel
	BEQ loc_09_BCC3
	EOR $79A9
	BMI loc_09_BCC3
	LDY #$00
	LDA $79AD
	BEQ loc_09_BCC3
	BPL loc_09_BCB4
	DEY
loc_09_BCB4:
	CLC
	ADC Player_X
	STA Player_X
	TYA
	ADC Player_XHi
	STA Player_XHi
	LDA #$00
	STA $0747
loc_09_BCC3:
	RTS
Event576_Update_Data10:
	.byte $8C, $90
Event576_Update_Data11:
	.byte $FA, $06
Event576_Update_Data12:
	.byte $FF, $01
Event576_Update_Data13:
	.byte $80, $C0
Event576_Update_Table_04:
	LDA #$81
	STA $0581
	LDA #$84
	STA $03D8
	LDA #$81
	STA $05DC
	LDY $799E
	LDA $79AA
	CMP Event576_Update_Data11,Y
	BEQ loc_09_BCF6
	LDA Frame_Counter
	AND #$07
	BNE loc_09_BCF6
	LDA $79AA
	CLC
	ADC Event576_Update_Data12,Y
	STA $79AA
loc_09_BCF6:
	LDA Scroll_Y
	LDY $799E
	BEQ loc_09_BD03
	CMP #$E4
	BCS loc_09_BD0B
	BCC loc_09_BD13
loc_09_BD03:
	LDY $799D
	CMP Event576_Update_Data13,Y
	BCS loc_09_BD13
loc_09_BD0B:
	LDA $799E
	EOR #$01
	STA $799E
loc_09_BD13:
	JSR Event576_Update_Sub5
	RTS
Event576_Update_Data14:
	.byte $FF, $01
Event576_Update_Data15:
	.byte $F8, $08
Event576_Update_Data16:
	.byte $7C, $EF, $CF, $EF
Event576_Update_Table_03:
	LDA Level_Tileset
	CMP #$0F
	BNE loc_09_BD30
	LDA $0601
	CMP #$DA
	BNE loc_09_BD30
	JSR Player_Die
loc_09_BD30:
	LDA $79A4
	BNE loc_09_BD7C
	JSR Event576_Update_Sub5
	LDA Frame_Counter
	AND #$07
	BNE loc_09_BD50
	LDY $799E
	LDA $79AA
	CMP Event576_Update_Data15,Y
	BEQ loc_09_BD50
	CLC
	ADC Event576_Update_Data14,Y
	STA $79AA
loc_09_BD50:
	LDA $799D
	ASL A
	ORA $799E
	TAY
	LDA $79A8
	CMP Event576_Update_Data16,Y
	BNE loc_09_BD84
	LDA #$00
	STA $79AA
	LDA $799E
	EOR #$01
	STA $799E
	BEQ loc_09_BD77
	LDA Sound_RequestSFX
	ORA #$08
	STA Sound_RequestSFX
loc_09_BD77:
	LDA #$20
	STA $79A4
loc_09_BD7C:
	AND #$01
	EOR $79A8
	STA $79A8
loc_09_BD84:
	LDA #$01
	STA $0581
	LDA #$81
Event576_Update_Sub3:
	STA $03D8
	LDA #$06
	LDY Player_Power
	BNE loc_09_BD96
	LDA #$12
loc_09_BD96:
	ADC Player_Y
	AND #$F0
	STA Temp_08
	LDA Player_YHi
	ADC #$00
	AND #$01
	STA Temp_02
	LDA Player_X
	CLC
	ADC #$08
	STA Temp_09
	LDA Player_XHi
	ADC #$00
	ASL A
	TAY
	LDA TileMem_ScreenPtrs,Y
	STA Temp_00
	LDA TileMem_ScreenPtrs+1,Y
	CLC
	ADC Temp_02
	STA Temp_01
	LDA Temp_09
	LSR A
	LSR A
	LSR A
	LSR A
	ORA Temp_08
	TAY
	LDA (Temp_00),Y
	STA Temp_00
	LDY Level_TilesetMinus1
	LDA Tileset_PropD,Y
	CMP Temp_00
	BEQ loc_09_BDE3
	LDA Tileset_PropC,Y
	CMP #$FF
	BEQ loc_09_BDE6
	SEC
	SBC Temp_00
	CMP #$02
	BCS loc_09_BDE6
loc_09_BDE3:
	JSR Player_Hurt
loc_09_BDE6:
	LDA #$81
	STA $05DC
	RTS
Event576_Update_Data17:
	.byte $FC, $04
Event576_Update_Data18:
	.byte $C4, $EA, $94, $EA, $C4, $EA, $D4, $EA, $90, $EA, $B4, $EA, $CF, $EA
Event576_Update_Table_05:
	JSR Event576_Update_Sub5
	LDA Frame_Counter
	AND #$07
	BNE loc_09_BE17
	LDY $799E
	LDA $79AA
	CMP Event576_Update_Data17,Y
	BEQ loc_09_BE17
	CLC
	ADC Event576_Update_Data14,Y
	STA $79AA
loc_09_BE17:
	LDA $799D
	ASL A
	ORA $799E
	TAY
	LDA $79A8
	CMP Event576_Update_Data18,Y
	BNE loc_09_BE2F
	LDA $799E
	EOR #$01
	STA $799E
loc_09_BE2F:
	LDA $799D
	CMP #$04
	BCC Event576_Update_Sub4
	LDA #$00
	JMP Event576_Update_Sub3
Event576_Update_Sub4:
	LDA #$01
	JSR Event576_Update_Sub3
	LDA $0537
	BNE loc_09_BE5D
	TAY
	LDA $0565
	BNE loc_09_BE50
	LDA Player_Power
	BEQ loc_09_BE50
	INY
loc_09_BE50:
	LDA Player_ScreenY
	CMP Event576_Update_Data10,Y
	TAY
	ROR A
	CPY #$80
	ROR A
Event576_Update_Data19 = * + 2
	STA $057A
loc_09_BE5D:
	RTS
	.byte $70, $D0, $60, $C0, $90, $30, $F0, $00
Event576_Update_Table_02:
	INC $79AE
	LDA #$00
	STA $79A9
	STA $79AD
	LDA $799F
	CMP #$05
	BCS loc_09_BED5
	LDA #$08
	STA $79A9
	LDA #$F8
	STA $79AA
	LDA $79AE
	LSR A
	BCC loc_09_BE8B
	INC $79AD
loc_09_BE8B:
	LDA $05DF
	BNE loc_09_BEA9
	BCC loc_09_BEDA
	INC $79A7
	BNE loc_09_BE9A
	INC $79A5
loc_09_BE9A:
	LDA $79A8
	BNE loc_09_BEA4
	INC $799F
	BNE loc_09_BECD
loc_09_BEA4:
	DEC $79A8
	BCS loc_09_BEDA
loc_09_BEA9:
	LSR A
	LSR A
	LDA $799F
	ROL A
	TAY
	LDA $79A7
	CLC
	ADC #$04
	STA $79A7
	BCC loc_09_BEBE
	INC $79A5
loc_09_BEBE:
	AND #$F0
	CMP Event576_Update_Data19,Y
	BNE loc_09_BEDA
	STA $79A7
	LDA #$EF
	STA $79A8
loc_09_BECD:
	LDY $05DF
	INY
	CPY #$04
	BCC loc_09_BED7
loc_09_BED5:
	LDY #$00
loc_09_BED7:
	STY $05DF
loc_09_BEDA:
	JMP Event576_Update_Sub2
Event576_Update_Sub5:
	LDX #$01
Event576_Update_Sub6:
	LDA $79A9,X
	ASL A
	ASL A
	ASL A
	ASL A
	CLC
	ADC $79AB,X
	STA $79AB,X
	PHP
	PHP
	LDY #$00
	LDA $79A9,X
	LSR A
	LSR A
	LSR A
	LSR A
	CMP #$08
	BCC loc_09_BEFF
	ORA #$F0
	DEY
loc_09_BEFF:
	PLP
	PHA
	ADC $79A7,X
	STA $79A7,X
	TYA
	ADC $79A5,X
	STA $79A5,X
	PLA
	PLP
	ADC #$00
	STA $79AD
	RTS
Objects_Update_Sub14:
	LDA Objects_Update_Data20,Y
	STA $799E
	RTS
Objects_Update_Data20:
	.byte $FF
Event576_Update_Data20:
	.byte $02, $13, $14, $26, $32, $4D, $60, $62, $71, $85, $90, $A5, $C6, $C9, $CF, $E4
	.byte $E5, $E6, $E8, $EB, $ED
	.res 205, $FF
