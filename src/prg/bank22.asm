; Bank 22 ($16), mapped at $C000-$DFFF
; ROM file offset $2C010

.segment "PRG22"

Blocks_B22:
	.byte $FD, $FD, $FD, $A6, $A7, $A8, $A4, $A5, $FE, $FF, $FD
	.res 53, $FF
	.byte $0A, $FD, $4C, $58, $5C, $68, $6C, $78, $7C, $FD, $44, $FD, $54, $60, $64, $70
	.byte $74, $30, $34, $28, $2C, $FD, $3C
	.res 41, $FF
	.byte $0A, $FD, $4C, $58, $5C, $68, $6C, $78, $7C, $FD, $44, $FD, $54, $60, $64, $70
	.byte $74, $30, $34, $28, $2C, $FD, $3C
	.res 41, $FF
	.byte $08, $FF, $FF, $FF, $FF, $08, $FF, $07, $07, $80, $82, $84, $86, $0A, $10, $12
	.byte $12, $17, $1F, $1B
	.res 44, $FF
	.byte $A0, $A1, $A2, $A6, $A7, $FD, $FD, $FD, $FE, $FF, $FD
	.res 53, $FF
	.byte $0B, $FD, $4D, $59, $5D, $69, $6D, $FD, $7D, $FD, $45, $FD, $55, $61, $65, $FD
	.byte $75, $31, $35, $29, $2D, $FD, $3D
	.res 41, $FF
	.byte $0B, $FD, $4D, $59, $5D, $69, $6D, $FD, $7D, $FD, $45, $FD, $55, $61, $65, $FD
	.byte $75, $31, $35, $29, $2D, $FD, $3D
	.res 41, $FF
	.byte $09, $FF, $FF, $FF, $01, $04, $02, $07, $05, $90, $92, $94, $96, $0B, $11, $14
	.byte $13, $18, $FD, $1C
	.res 44, $FF
	.byte $FD, $FD, $FD, $FE, $FD, $A4, $A4, $FD, $FE, $FF, $FD
	.res 53, $FF
	.byte $0B, $4A, $4E, $5A, $5E, $6A, $6E, $7A, $7E, $42, $46, $52, $56, $62, $66, $72
	.byte $76, $32, $36, $2A, $2E, $3A, $3E
	.res 41, $FF
	.byte $0B, $4A, $4E, $5A, $5E, $6A, $6E, $7A, $7E, $42, $46, $52, $56, $62, $66, $72
	.byte $76, $32, $36, $2A, $2E, $3A, $3E
	.res 41, $FF
	.byte $09, $FF, $06, $06, $FF, $09, $FF, $FF, $FF, $81, $83, $85, $87, $0B, $12, $12
	.byte $15, $19, $1F, $1D
	.res 44, $FF
	.byte $A1, $A1, $FD, $FE, $FD, $FD, $FD, $FD, $FE, $FF, $FD
	.res 53, $FF
	.byte $0A, $4B, $4F, $5B, $5F, $6B, $6F, $7B, $7F, $43, $47, $53, $57, $63, $67, $73
	.byte $77, $33, $37, $2B, $2F, $3B, $3F
	.res 41, $FF
	.byte $0A, $4B, $4F, $5B, $5F, $6B, $6F, $7B, $7F, $43, $47, $53, $57, $63, $67, $73
	.byte $77, $33, $37, $2B, $2F, $3B, $3F
	.res 41, $FF
	.byte $08, $00, $06, $03, $01, $04, $FF, $FF, $FF, $91, $93, $95, $97, $0A, $13, $14
	.byte $16, $1A, $FD, $1E
	.res 44, $FF
loc_22_C400:
	LDY #$00
loc_22_C402:
	LDA #$09
	JSR TileMem_SetAllScreensLow
	JSR TileMem_SetAllScreens
	CPY #$40
	BNE loc_22_C402
loc_22_C40E:
	LDA #$40
	JSR TileMem_SetAllScreensLow
	LDA #$09
	JSR TileMem_SetAllScreens
	CPY #$F0
	BNE loc_22_C40E
	JMP loc_62_9644
Bonus_Layouts:
	.word Bonus_Layout0
	.word Bonus_Layout1
	.word Bonus_Layout2
	.word Bonus_Layout3
	.word Bonus_Layout4
Bonus_Layout0:
	.byte $00, $00, $00, $00, $00, $00, $09, $0F, $C0, $11, $01, $05, $10, $00, $02, $14
	.byte $02, $00, $16, $05, $04, $18, $01, $1D, $FF
Bonus_Layout1:
	.byte $00, $00, $00, $00, $00, $00, $09, $0F, $00, $11, $01, $05, $10, $00, $02, $14
	.byte $02, $00, $18, $01, $1D, $FF
Bonus_Layout2:
	.byte $00, $00, $00, $00, $00, $00, $09, $0F, $00, $11, $01, $05, $10, $00, $02, $14
	.byte $01, $00, $16, $07, $06, $18, $01, $1D, $FF
Bonus_Layout3:
	.byte $00, $00, $00, $00, $00, $00, $09, $0F, $00, $FF
Bonus_Layout4:
	.byte $00, $00, $00, $00, $00, $00, $09, $0F, $00, $FF
LevelGen_B22_Variable:
	LDA LevelGen_Param
	LSR A
	LSR A
	LSR A
	LSR A
	TAX
	DEX
	TXA
	JSR JumpTable_Dispatch
LevelGen_B22_Variable_Table:
	.word LevelGen_V00_B22
LevelGen_B22_Fixed:
	LDA LevelGen_Param
	JSR JumpTable_Dispatch
LevelGen_B22_Fixed_Table:
	.word LevelGen_F00_B22
	.word LevelGen_F01_B22
	.word LevelGen_F02_B22
	.word LevelGen_F03_B22
	.word LevelGen_F04_B22
	.word LevelGen_F05_B22
	.word LevelGen_F06_B22
LevelGen_F04_B22_Data1:
LevelGen_F04_B22_Data2 = * + 1
	.word LevelGen_F07_B22
LevelGen_F04_B22_Data3:
	.byte $D0, $D1, $D2, $D3
LevelGen_F04_B22:
	LDA #$00
	STA Temp_00
loc_22_C4B2:
	LDX Temp_00
	LDA LevelGen_F04_B22_Data1,X
	STA Temp_01
	LDA LevelGen_F04_B22_Data2,X
	STA Temp_02
	LDA LevelGen_F04_B22_Data3,X
	STA Temp_03
	TXA
	CLC
	ADC #$03
	STA Temp_00
	LDX #$00
	LDY TileMem_Offset
	LDA Temp_01
	STA (TileMem_Ptr),Y
loc_22_C4D2:
	INY
	INX
	LDA Temp_02
	STA (TileMem_Ptr),Y
	TXA
	AND #$07
	CMP #$05
	BNE loc_22_C4D2
	LDA Temp_03
	STA (TileMem_Ptr),Y
	LDA TileMem_Offset
	CLC
	ADC #$10
	STA TileMem_Offset
	LDA Temp_00
	CMP #$06
	BNE loc_22_C4B2
	RTS
LevelGen_F05_B22_Data1:
	.byte $00, $80, $00, $80, $00, $10, $80, $10, $03, $10, $23, $10, $80, $14, $23, $00
	.byte $23, $80, $13, $01, $21, $00, $23, $10, $80, $23, $10, $00, $21, $10, $21, $00
	.byte $FF
LevelGen_F05_B22_Data2:
	.byte $CD, $40, $0A
LevelGen_F05_B22:
	LDY TileMem_Offset
	LDX #$00
	STX Temp_0B
loc_22_C51E:
	LDX Temp_0B
	LDA LevelGen_F05_B22_Data1,X
	STA Temp_00
	CMP #$FF
	BNE loc_22_C52A
	RTS
loc_22_C52A:
	CMP #$80
	BNE loc_22_C53D
	LDA TileMem_Offset
	CLC
	ADC #$10
	STA TileMem_Offset
	TAY
	INC Temp_0B
	JMP loc_22_C51E
loc_22_C53D:
	LSR A
	LSR A
	LSR A
	LSR A
	TAX
	LDA Temp_00
	AND #$0F
	STA Temp_0A
loc_22_C548:
	LDA LevelGen_F05_B22_Data2,X
	STA (TileMem_Ptr),Y
	INY
	DEC Temp_0A
	BPL loc_22_C548
	INC Temp_0B
	JMP loc_22_C51E
LevelGen_F00_B22_Data1:
	.byte $41, $42, $43, $44, $85, $86, $87, $88, $49, $4A, $4B, $4C, $8D, $8E, $8F, $90
	.byte $40, $40, $51, $52, $53, $54, $55, $56
LevelGen_F00_B22_Data2:
	.byte $00, $08, $10
LevelGen_F00_B22:
	LDY Player_Current
	LDX Player_Character,Y
	LDA LevelGen_F00_B22_Data2,X
	TAX
	LDA #$00
	STA Temp_02
	LDY TileMem_Offset
loc_22_C583:
	LDA #$01
	STA Temp_00
loc_22_C587:
	LDA LevelGen_F00_B22_Data1,X
	STA (TileMem_Ptr),Y
	INY
	INX
	INC Temp_02
	DEC Temp_00
	BPL loc_22_C587
	LDA TileMem_Offset
	CLC
	ADC #$10
	STA TileMem_Offset
	TAY
	LDA Temp_02
	CMP #$08
	BNE loc_22_C583
	RTS
LevelGen_F01_B22_Data1:
	.byte $4B, $4C, $4D, $4E, $4F, $50, $51, $52
LevelGen_F01_B22:
	LDX #$00
	LDY TileMem_Offset
loc_22_C5B2:
	LDA #$01
	STA Temp_00
loc_22_C5B6:
	LDA LevelGen_F01_B22_Data1,X
	STA (TileMem_Ptr),Y
	INY
	INX
	DEC Temp_00
	BPL loc_22_C5B6
	LDA TileMem_Offset
	CLC
	ADC #$10
	STA TileMem_Offset
	TAY
	CPX #$08
	BNE loc_22_C5B2
	RTS
LevelGen_F02_B22:
	LDY TileMem_Offset
	LDA #$C1
	STA (TileMem_Ptr),Y
loc_22_C5D7:
	INY
	LDA #$C4
	STA (TileMem_Ptr),Y
	CPY #$0F
	BNE loc_22_C5D7
	LDA #$C6
	STA (TileMem_Ptr),Y
loc_22_C5E4:
	INY
	TYA
	AND #$0F
	BNE loc_22_C5EE
	LDA #$C2
	BNE loc_22_C5F4
loc_22_C5EE:
	CMP #$0F
	BNE loc_22_C5E4
	LDA #$C7
loc_22_C5F4:
	STA (TileMem_Ptr),Y
	CPY #$9F
	BNE loc_22_C5E4
	INY
	LDA #$C3
	STA (TileMem_Ptr),Y
loc_22_C5FF:
	INY
	LDA #$C5
	STA (TileMem_Ptr),Y
	CPY #$AF
	BNE loc_22_C5FF
	LDA #$C8
	STA (TileMem_Ptr),Y
	RTS
LevelGen_F03_B22_Data1:
	.byte $C9, $CA, $CB, $CC
LevelGen_F03_B22:
	LDX #$00
	LDY TileMem_Offset
loc_22_C616:
	LDA #$01
	STA Temp_00
loc_22_C61A:
	LDA LevelGen_F03_B22_Data1,X
	STA (TileMem_Ptr),Y
	INY
	INX
	DEC Temp_00
	BPL loc_22_C61A
	LDA TileMem_Offset
	CLC
	ADC #$10
	STA TileMem_Offset
	TAY
	CPX #$04
	BNE loc_22_C616
	RTS
LevelGen_F06_B22_Data1:
	.byte $87, $88, $89, $8A
LevelGen_F06_B22:
	LDX #$00
	LDY TileMem_Offset
loc_22_C63D:
	LDA #$01
	STA Temp_00
loc_22_C641:
	LDA LevelGen_F06_B22_Data1,X
	STA (TileMem_Ptr),Y
	INY
	INX
	DEC Temp_00
	BPL loc_22_C641
	LDA TileMem_Offset
	CLC
	ADC #$10
	STA TileMem_Offset
	TAY
	CPX #$04
	BNE loc_22_C63D
	RTS
LevelGen_V00_B22:
	LDA #$01
	STA Temp_00
	LDY TileMem_Offset
loc_22_C662:
	LDA LevelGen_Param
	AND #$0F
	TAX
loc_22_C668:
	LDA #$C0
	STA (TileMem_Ptr),Y
	INY
	DEX
	BPL loc_22_C668
	LDA TileMem_Offset
	CLC
	ADC #$10
	STA TileMem_Offset
	TAY
	DEC Temp_00
	BPL loc_22_C662
	RTS
; No caller found.
Unused_22_C67F:
	TYA
	CLC
	ADC #$10
	TAY
	LDA TileMem_Ptr+1
	ADC #$00
	STA TileMem_Ptr+1
	RTS
; No caller found.
Unused_22_C68B:
	LDA Temp_05
	STA TileMem_Ptr+1
	LDY TileMem_Offset
	INY
	TYA
	AND #$0F
	BNE loc_22_C6C9
	LDY #$00
	LDA Temp_0E
	AND #$10
	BEQ loc_22_C6A1
	INY
loc_22_C6A1:
	STY Temp_09
	LDA TileMem_Ptr
	CLC
	ADC #$B0
	STA TileMem_Ptr
	LDA TileMem_Ptr+1
	ADC Temp_09
	STA TileMem_Ptr+1
	STA Temp_05
	LDA Temp_0F
	AND #$F0
	LSR A
	LSR A
	LSR A
	TAY
	INY
	INY
	LDA TileMem_ScreenPtrs+1,Y
	STA Temp_04
	INC Temp_04
	LDA TileMem_Offset
	AND #$F0
	TAY
loc_22_C6C9:
	STY TileMem_Offset
	RTS
; By $0434: one of four sprite sets.
Bonus_DrawSprites:
	LDA $0434
	JSR JumpTable_Dispatch
Bonus_DrawSprites_Table:
	.word Bonus_DrawSprites_Table_00
	.word Bonus_DrawSprites_Table_01
	.word Bonus_DrawSprites_Table_02
	.word Bonus_DrawSprites_Table_03
Bonus_DrawSprites_Table_00:
	JSR Bonus_DrawSpriteSetA
	RTS
Bonus_DrawSprites_Table_01:
	JSR Bonus_DrawSpriteSetB
	LDA #$3F
	JSR Bonus_DrawSpriteSetD
	RTS
Bonus_DrawSprites_Table_02:
	JSR Bonus_DrawSpriteSetB
	RTS
Bonus_DrawSprites_Table_03:
	JSR Bonus_DrawSpriteSetC
	RTS
Bonus_DrawSpriteSetA_Data1:
	.byte $60, $60, $60, $60, $70, $70, $70, $70, $80, $80, $80
Bonus_DrawSpriteSetA_Data2:
	.byte $C0, $C8, $D0, $D8, $C0, $C8, $D0, $D8, $C0, $C8, $D0
Bonus_DrawSpriteSetA:
	LDA #$95
	STA Temp_0A
	LDY #$00
	LDX #$0A
loc_22_C70E:
	LDA Bonus_DrawSpriteSetA_Data1,X
	STA Sprite_RAM+16,Y
	INY
	LDA Temp_0A
	STA Sprite_RAM+16,Y
	INY
	LDA #$00
	STA Sprite_RAM+16,Y
	INY
	LDA Bonus_DrawSpriteSetA_Data2,X
	STA Sprite_RAM+16,Y
	INY
	DEC Temp_0A
	DEC Temp_0A
	DEX
	BPL loc_22_C70E
	RTS
Bonus_DrawSpriteSetB_Data1:
	.byte $60, $60, $60, $70, $70, $70, $70, $80, $80, $80
Bonus_DrawSpriteSetB_Data2:
	.byte $C0, $C8, $D0, $C0, $C8, $D0, $D8, $C8, $D0, $D8
Bonus_DrawSpriteSetB:
	LDA #$A9
	STA Temp_0A
	LDY #$00
	LDX #$09
loc_22_C74C:
	LDA Bonus_DrawSpriteSetB_Data1,X
	STA Sprite_RAM+16,Y
	INY
	LDA Temp_0A
	STA Sprite_RAM+16,Y
	INY
	LDA #$00
	STA Sprite_RAM+16,Y
	INY
	LDA Bonus_DrawSpriteSetB_Data2,X
	STA Sprite_RAM+16,Y
	INY
	DEC Temp_0A
	DEC Temp_0A
	DEX
	BPL loc_22_C74C
	RTS
Bonus_DrawSpriteSetC_Data1:
	.byte $60, $60, $60, $70, $70, $70, $70, $80, $80, $80, $80
Bonus_DrawSpriteSetC_Data2:
	.byte $C0, $C8, $D0, $C0, $C8, $D0, $D8, $C0, $C8, $D0, $D8
Bonus_DrawSpriteSetC:
	LDA #$BF
	STA Temp_0A
	LDY #$00
	LDX #$0A
loc_22_C78C:
	LDA Bonus_DrawSpriteSetC_Data1,X
	STA Sprite_RAM+16,Y
	INY
	LDA Temp_0A
	STA Sprite_RAM+16,Y
	INY
	LDA #$00
	STA Sprite_RAM+16,Y
	INY
	LDA Bonus_DrawSpriteSetC_Data2,X
	STA Sprite_RAM+16,Y
	INY
	DEC Temp_0A
	DEC Temp_0A
	DEX
	BPL loc_22_C78C
	RTS
Bonus_DrawSpriteSetD_Data1:
	.byte $70, $70, $70, $70, $80, $80, $80, $80
Bonus_DrawSpriteSetD_Data2:
	.byte $70, $78, $80, $88, $70, $78, $80, $88
Bonus_DrawSpriteSetD_Data3:
	.byte $40, $00
Bonus_DrawSpriteSetD_Data4:
	.byte $21, $25, $23, $27
Bonus_DrawSpriteSetD:
	STA Temp_0A
	LDX #$07
loc_22_C7C8:
	LDA Bonus_DrawSpriteSetD_Data1,X
	STA Sprite_RAM+16,Y
	INY
	LDA Temp_0A
	STA Sprite_RAM+16,Y
	INY
	LDA #$00
	STA Sprite_RAM+16,Y
	INY
	LDA Bonus_DrawSpriteSetD_Data2,X
	STA Sprite_RAM+16,Y
	INY
	DEC Temp_0A
	DEC Temp_0A
	DEX
	BPL loc_22_C7C8
	LDA $0440
	CMP #$02
	BCC loc_22_C839
	LDX ExtraObj_ID
	LDA Bonus_DrawSpriteSetD_Data4,X
	STA Temp_0A
	LDA $0426
	STA Temp_0B
	LDX #$01
loc_22_C7FF:
	LDA $0427
	STA Sprite_RAM+16,Y
	INY
	LDA Temp_0A
	STA Sprite_RAM+16,Y
	INY
	LDA Bonus_DrawSpriteSetD_Data3,X
	STA Sprite_RAM+16,Y
	INY
	LDA Temp_0B
	STA Sprite_RAM+16,Y
	INY
	LDA Temp_0B
	CLC
	ADC #$08
	STA Temp_0B
	DEX
	BPL loc_22_C7FF
	LDA $0427
	CMP #$60
	BEQ loc_22_C839
	DEC $0427
	LDA $0427
	CMP #$5F
	BCS loc_22_C839
	LDA #$60
	STA $0427
loc_22_C839:
	RTS
Bonus_QueueNextString_Data1:
	.byte $56, $80, $BD, $06, $06, $48, $8B, $CA
Bonus_QueueNextString_Data2:
	.byte $CA, $CA, $CA, $CB, $CB, $CB, $CB, $CB
Bonus_ResetCursor_Data1:
	.byte $D2, $DC, $E8, $09, $09, $09, $09, $76
Bonus_ResetCursor_Data2:
	.byte $CB, $CB, $CB, $CC, $CC, $CC, $CC, $CC
	JSR Bonus_DrawSprites
	LDA $0440
	CMP #$04
	BMI loc_22_C867
	JSR Bonus_DrawCursor
loc_22_C867:
	LDA $0440
	CMP #$07
	BCC loc_22_C887
	LDA Pad_PressedNow
	AND #$C0
	BEQ loc_22_C887
	LDA Music_Current
	BNE loc_22_C87E
	LDA #$0E
	STA Music_Request
loc_22_C87E:
	LDA #$09
	STA $0440
	LDA #$01
	STA Level_ExitRequest
loc_22_C887:
	LDA $0440
	JSR JumpTable_Dispatch
Bonus_DrawSpriteSetD_Table1:
	.word Bonus_QueueNextString
	.word loc_22_C911
	.word loc_22_CCB9
	.word loc_22_CE0B
	.word loc_22_CF01
	.word loc_22_CDA8
	.word loc_22_C9B7
	.word loc_22_C911
	.word loc_22_C8FA
	.word loc_22_CA02
	.word loc_22_DEA9
; PPU string $08 + $0428 next ($0428 counts up to 4).
Bonus_QueueNextString:
	LDA $0428
	CLC
	ADC #$08
	STA $5E
	INC $0428
	CMP #$0C
	BNE loc_22_C8F9
	LDA #$00
	STA $070F
	INC $0440
	LDY $0442
	LDA Bonus_QueueNextString_Data1,Y
	STA TileMem_Ptr
	LDA Bonus_QueueNextString_Data2,Y
	STA TileMem_Ptr+1
	CPY #$03
	BEQ Bonus_ResetCursor
	CPY #$04
	BEQ Bonus_ResetCursor
	CPY #$05
	BEQ Bonus_ResetCursor
	CPY #$06
	BEQ Bonus_ResetCursor
	CPY #$01
	BEQ loc_22_C8DF
	CPY #$02
	BNE loc_22_C8F9
loc_22_C8DF:
	LDA #$80
	STA Music_Request
	LDA #$07
	STA $0440
	JSR Bonus_ResetCursor
	INC $0680
	RTS
Bonus_ResetCursor:
	LDA #$F8
	STA $C7
	LDA #$00
	STA $0680
loc_22_C8F9:
	RTS
loc_22_C8FA:
	LDA $0711
	BNE loc_22_C904
	LDA #$A0
	STA $0711
loc_22_C904:
	DEC $0711
	BNE loc_22_C910
	INC $0440
	LDA #$01
	STA Level_ExitRequest
loc_22_C910:
	RTS
loc_22_C911:
	DEC $070E
	BNE loc_22_C97A
	LDA #$04
	STA $070E
loc_22_C91B:
	LDA $070D
	AND #$01
	BEQ loc_22_C927
	LDA #$10
	STA Sound_RequestSFX
loc_22_C927:
	LDY $070D
	LDA (TileMem_Ptr),Y
	BNE loc_22_C94B
	LDA $05E8
	CLC
	ADC #$20
	TAY
	LDA $05E7
	ADC #$00
	STA $05E7
	TYA
	AND #$E0
	ORA #$05
	STA $05E8
	INC $070D
	JMP loc_22_C91B
loc_22_C94B:
	CMP #$FF
	BEQ loc_22_C97B
	LDX PPU_BufferLen
	STA PPU_Buffer+3,X
	LDA $05E7
	STA PPU_Buffer,X
	LDA $05E8
	STA PPU_Buffer+1,X
	LDA #$01
	STA PPU_Buffer+2,X
	LDA #$00
	STA PPU_Buffer+4,X
	LDA PPU_BufferLen
	CLC
	ADC #$04
	STA PPU_BufferLen
	INC $05E8
	INC $070D
loc_22_C97A:
	RTS
loc_22_C97B:
	LDA $0440
	CMP #$07
	BEQ loc_22_C98A
	LDA #$78
	STA $0427
	STA $0426
loc_22_C98A:
	LDA #$00
	STA $070D
	INC $0440
	INY
	LDA (TileMem_Ptr),Y
	STA $042A
	LDA $0442
	CMP #$06
	BEQ loc_22_C9AB
	CMP #$05
	BEQ loc_22_C9AB
	CMP #$04
	BEQ loc_22_C9AB
	CMP #$03
	BNE loc_22_C9B0
loc_22_C9AB:
	LDA #$08
	STA $0440
loc_22_C9B0:
	RTS
Bonus_ResetCursor_Data3:
	.byte $28, $28, $29
Bonus_ResetCursor_Data4:
	.byte $CA, $EA, $0A
loc_22_C9B7:
	LDA #$28
	STA $05E7
	LDA #$C5
	STA $05E8
	INC $0440
	LDY $042A
	LDA Bonus_ResetCursor_Data1,Y
	STA TileMem_Ptr
	LDA Bonus_ResetCursor_Data2,Y
	STA TileMem_Ptr+1
	LDX PPU_BufferLen
	LDY #$02
loc_22_C9D6:
	LDA Bonus_ResetCursor_Data3,Y
	STA PPU_Buffer,X
	INX
	LDA Bonus_ResetCursor_Data4,Y
	STA PPU_Buffer,X
	INX
	LDA #$52
	STA PPU_Buffer,X
	INX
	LDA #$FE
	STA PPU_Buffer,X
	INX
	DEY
	BPL loc_22_C9D6
	LDA #$00
	STA PPU_Buffer,X
	LDA PPU_BufferLen
	CLC
	ADC #$0C
	STA PPU_BufferLen
	RTS
loc_22_CA02:
	LDA $0434
	CMP #$01
	BNE loc_22_CA10
	LDA $0427
	CMP #$60
	BNE loc_22_CA13
loc_22_CA10:
	JSR Return_22_CA14
loc_22_CA13:
	RTS
Return_22_CA14:
	RTS
PPUString22_08:
	.byte $28, $A4, $01, $94, $28, $A5, $58, $90, $28, $BD, $01, $96, $00
PPUString22_09:
	.byte $28, $C4, $01, $92, $28, $C5, $58, $FE, $28, $DD, $01, $93, $00
PPUString22_0A:
	.byte $28, $E4, $01, $92, $28, $E5, $58, $FE, $28, $FD, $01, $93, $00
PPUString22_0B:
	.byte $29, $04, $01, $92, $29, $05, $58, $FE, $29, $1D, $01, $93, $00
PPUString22_0C:
	.byte $29, $24, $01, $95, $29, $25, $58, $91, $29, $3D, $01, $97, $00
BonusGame_Messages:
	.byte $9D, $B5, $DD, $C2, $DD, $BF, $D6, $FE, $9D, $00, $9E, $B5, $DD, $C2, $DD, $BF
	.byte $D6, $FE, $B5, $B6, $DD, $DF, $00, $BE, $D9, $B1, $B5, $DD, $B1, $C9, $FE, $B9
	.byte $B1, $DC, $DF, $B0, $B8, $DD, $D5, $B2, $FF, $00, $BB, $D8, $DD, $D4, $FE, $CE
	.byte $DF, $FE, $CD, $D7, $D4, $FE, $DF, $D8, $D2, $CD, $CE, $CB, $D4, $CC, $FE, $D0
	.byte $DD, $D3, $00, $D6, $D4, $CD, $FE, $D0, $FE, $DF, $CB, $D8, $8F, $D4, $EA, $00
	.byte $C8, $DE, $CE, $FE, $DE, $DD, $DB, $8C, $FE, $D6, $D4, $CD, $FE, $DE, $DD, $D4
	.byte $FE, $CD, $CB, $8C, $E9, $FF, $01, $BC, $D0, $CD, $D2, $D7, $FE, $CD, $81, $DE
	.byte $FE, $D8, $CD, $D4, $DC, $FE, $D2, $D0, $CB, $D3, $CC, $FE, $CD, $DE, $00, $81
	.byte $D8, $DD, $FE, $D0, $FE, $DF, $CB, $D8, $8F, $D4, $EA, $FE, $FE, $B0, $FE, $DF
	.byte $D0, $D8, $CB, $FE, $DE, $D5, $00, $B1, $DE, $81, $CC, $D4, $CB, $CC, $FE, $D4
	.byte $DD, $D3, $CC, $FE, $CD, $D7, $D4, $FE, $D6, $D0, $DC, $D4, $E9, $00, $FF, $02
	.byte $B8, $D5, $FE, $8C, $DE, $CE, $FE, $D2, $D0, $DD, $FE, $CC, $CE, $CB, $CF, $D8
	.byte $CF, $D4, $FE, $DC, $8C, $00, $D1, $D0, $CD, $CD, $DB, $D4, $FE, $D0, $CB, $D4
	.byte $DD, $D0, $9A, $FE, $CD, $D7, $D4, $DD, $FE, $B8, $AB, $DB, $DB, $00, $D6, $D8
	.byte $CF, $D4, $FE, $8C, $DE, $CE, $FE, $D0, $FE, $DA, $D4, $8C, $E9, $E9, $E9, $00
	.byte $FF, $03, $B2, $D0, $DD, $FE, $8C, $DE, $CE, $FE, $D5, $D8, $DD, $D3, $FE, $CD
	.byte $D7, $D4, $FE, $D2, $DE, $D8, $DD, $CC, $00, $D0, $DD, $D3, $FE, $D0, $CF, $DE
	.byte $D8, $D3, $FE, $DC, $8C, $FE, $CD, $CB, $DE, $DE, $DF, $CC, $EB, $00, $B8, $AB
	.byte $DB, $DB, $FE, $D6, $D8, $CF, $D4, $FE, $8C, $DE, $CE, $FE, $D0, $FE, $DA, $D4
	.byte $8C, $E9, $00, $FF, $05, $B0, $CF, $DE, $D8, $D3, $FE, $CD, $D7, $D4, $FE, $D5
	.byte $D8, $CB, $D4, $D1, $D0, $DB, $DB, $CC, $00, $D0, $DD, $D3, $FE, $D2, $DE, $DB
	.byte $DB, $D4, $D2, $CD, $FE, $D2, $DE, $D8, $DD, $CC, $FE, $CD, $DE, $00, $D6, $D4
	.byte $CD, $FE, $8C, $DE, $CE, $CB, $CC, $D4, $DB, $D5, $FE, $D0, $FE, $DA, $D4, $8C
	.byte $EA, $00, $FF, $06, $9E, $FE, $D2, $C3, $DD, $D9, $FF, $00, $FE, $D2, $C8, $DF
	.byte $FE, $D3, $DA, $B2, $EB, $FF, $9F, $B5, $B1, $FE, $CB, $DE, $D9, $B1, $BF, $DD
	.byte $D5, $FF, $C0, $8C, $DC, $BC, $C9, $FE, $9E, $B5, $B1, $00, $B4, $C4, $BB, $DD
	.byte $FE, $B5, $E5, $C3, $DD, $DF, $00, $9E, $CE, $B1, $FE, $B0, $C2, $C2, $B9, $DD
	.byte $D6, $DC, $FF, $BD, $D8, $D2, $D4, $FE, $81, $DE, $CB, $DA, $EA, $FE, $B8, $FE
	.byte $CD, $D7, $D8, $DD, $DA, $FE, $8C, $DE, $CE, $00, $D4, $D0, $CB, $DD, $D4, $D3
	.byte $FE, $CD, $D7, $D8, $CC, $FE, $DA, $D4, $8C, $FE, $CD, $DE, $FE, $DE, $DD, $D4
	.byte $00, $DE, $D5, $FE, $CD, $D7, $D4, $FE, $D6, $D0, $CD, $D4, $81, $D0, $8C, $CC
	.byte $E9, $00, $FF, $9F, $B5, $B1, $FE, $CB, $DE, $D9, $B1, $BF, $DD, $D5, $FF, $C0
	.byte $8C, $DC, $BC, $C9, $FE, $9E, $B5, $B1, $00, $B4, $C4, $BB, $DD, $FE, $B5, $E5
	.byte $C3, $DD, $DF, $00, $9E, $CE, $B1, $FE, $B0, $C2, $C2, $B9, $DD, $D6, $DC, $FF
	.byte $9E, $FE, $D2, $C3, $DD, $D9, $FF
Bonus_PosTableA:
	.byte $50, $40, $80, $60
Bonus_PosTableB:
	.byte $50, $A0, $40, $A0
Reset_Main_Sub5:
	LDA ExtraObj_ID
	ASL A
	STA Temp_00
	LDY Player_Current
	LDA $7998,Y
	AND #$0A
	BEQ loc_22_CC97
	INC Temp_00
loc_22_CC97:
	LDX Temp_00
	LDA Bonus_PosTableA,X
	STA $7983,Y
	LDA Bonus_PosTableB,X
	AND #$F0
	STA $7987,Y
	LDA Bonus_PosTableB,X
	AND #$0F
	STA $7985,Y
	LDA #$01
	STA $0713
	RTS
Reset_Main_Sub5_Data1:
	.byte $00, $01
Reset_Main_Sub5_Data2:
	.byte $05, $06
loc_22_CCB9:
	INC $0680
	LDA $0680
	AND #$03
	BNE loc_22_CCD2
	INC $7997
	LDA $7997
	CMP #$06
	BNE loc_22_CCD2
	LDA #$00
	STA $7997
loc_22_CCD2:
	LDA Pad_PressedNow
	AND #$80
	BEQ Bonus_DrawCursor
	LDA #$00
	STA $0680
	STA $070F
	LDY #$00
	LDA $0442
	CMP #$01
	BEQ loc_22_CCEE
	INY
	CMP #$02
	BNE loc_22_CD06
loc_22_CCEE:
	LDA $7997
	AND #$01
	CMP Reset_Main_Sub5_Data1,Y
	BNE loc_22_CCFE
	LDA Reset_Main_Sub5_Data2,Y
	STA $0680
loc_22_CCFE:
	LDA #$04
	STA $0440
	JMP Bonus_DrawCursor
loc_22_CD06:
	LDX $7997
	CPX #$02
	BCC loc_22_CD11
	INX
	STX $0681
loc_22_CD11:
	INC $0440
Bonus_DrawCursor:
	LDA $C7
	STA Sprite_RAM+248
	STA Sprite_RAM+252
	LDA $7997
	ASL A
	ORA #$11
	STA Sprite_RAM+249
	STA Sprite_RAM+253
	LDA #$03
	STA Sprite_RAM+250
	LDA #$C3
	STA Sprite_RAM+254
	LDA $C8
	STA Sprite_RAM+251
	CLC
	ADC #$08
	STA Sprite_RAM+255
	RTS
Unused_22_CD48_Data1:
	.byte $CB, $DE, $E5, $BB, $E7, $FE, $B3, $E5, $FF, $60
; No caller found.
Unused_22_CD48:
	LDA $070F
	BNE loc_22_CDA7
	INC $070E
	LDA $070E
	AND #$03
	BNE loc_22_CDA7
loc_22_CD57:
	LDX $070D
	LDA Unused_22_CD48_Data1,X
	BNE loc_22_CD6A
	LDA #$55
	STA $070C
	INC $070D
	JMP loc_22_CD57
loc_22_CD6A:
	CMP #$FF
	BNE loc_22_CD7C
	LDA #$35
	STA $070C
	LDA #$00
	STA $070D
	INC $070F
	RTS
loc_22_CD7C:
	LDY PPU_BufferLen
	STA PPU_Buffer+3,Y
	LDA $070B
	STA PPU_Buffer,Y
	LDA $070C
	STA PPU_Buffer+1,Y
	LDA #$01
	STA PPU_Buffer+2,Y
	LDA #$00
	STA PPU_Buffer+4,Y
	LDA PPU_BufferLen
	CLC
	ADC #$04
	STA PPU_BufferLen
	INC $070C
	INC $070D
loc_22_CDA7:
	RTS
loc_22_CDA8:
	LDA Frame_Counter
	AND #$01
	BNE loc_22_CDBD
	INC $7997
	LDA $7997
	CMP #$06
	BNE loc_22_CDBD
	LDA #$00
	STA $7997
loc_22_CDBD:
	LDA $C9
	CMP #$80
	BEQ loc_22_CDC8
	SEC
	SBC #$08
	STA $C9
loc_22_CDC8:
	LDA $C9
	ASL A
	ASL A
	ASL A
	ASL A
	STA Temp_00
	LDA $C9
	LSR A
	LSR A
	LSR A
	LSR A
	CMP #$08
	BCC loc_22_CDDC
	ORA #$F0
loc_22_CDDC:
	STA Temp_01
	LDA $CA
	CLC
	ADC Temp_00
	STA $CA
	LDA $C7
	ADC Temp_01
	STA $C7
	LDA $C7
	CMP #$F8
	BCC loc_22_CE0A
	LDA #$F8
	STA $C7
	LDA #$00
	STA $C9
	STA $070F
	LDA $0680
	BEQ loc_22_CE05
	INC $0440
	RTS
loc_22_CE05:
	LDA #$08
	STA $0440
loc_22_CE0A:
	RTS
loc_22_CE0B:
	LDA $7997
	CMP #$02
	BCS loc_22_CE29
	CMP #$01
	BNE loc_22_CE1F
	LDX #$03
	JSR Player_ScaledIndex
	INC $0440
	RTS
loc_22_CE1F:
	LDX Player_Current
	INC $0734,X
	INC $0440
	RTS
loc_22_CE29:
	LDA a:Objects_YHi+3
	JSR JumpTable_Dispatch
Unused_22_CD48_Table1:
	.word loc_22_CE33
	.word loc_22_CE65
loc_22_CE33:
	LDY $7997
loc_22_CE36:
	LDA #$78
	STA $0615,Y
	STA $0621,Y
	LDX #$F0
	LDA Random_Bytes+1,Y
	ASL A
	PHA
	BCC loc_22_CE49
	LDX #$00
loc_22_CE49:
	TXA
	STA Temp_00
	PLA
	AND #$0F
	ORA Temp_00
	STA $061B,Y
	LDA Random_Bytes+1,Y
	AND #$07
	ORA #$C0
	STA $060F,Y
	DEY
	BPL loc_22_CE36
	INC a:Objects_YHi+3
	RTS
loc_22_CE65:
	LDY $7997
loc_22_CE68:
	JSR Bonus_EntityMoveYCapped
	JSR Bonus_EntityMoveX
	LDA $060F,Y
	CLC
	ADC #$02
	STA $060F,Y
	DEY
	BPL loc_22_CE68
	JSR Bonus_DrawEntities
	LDY $7997
loc_22_CE80:
	LDA $0615,Y
	CMP #$F8
	BNE loc_22_CE8D
	DEY
	BPL loc_22_CE80
	INC $0440
loc_22_CE8D:
	RTS
Bonus_EntityMoveX:
	TYA
	CLC
	ADC #$06
	TAY
	JSR Bonus_EntityMove
	TYA
	SEC
	SBC #$06
	TAY
	RTS
Bonus_EntityMoveYCapped:
	LDA $060F,Y
	BMI Bonus_EntityMove
	CMP #$40
	BMI Bonus_EntityMove
	LDA #$40
	STA $060F,Y
Bonus_EntityMove:
	LDA $060F,Y
	ASL A
	ASL A
	ASL A
	ASL A
	STA Temp_00
	LDX #$00
	LDA $060F,Y
	LSR A
	LSR A
	LSR A
	LSR A
	CMP #$08
	BCC loc_22_CEC3
	DEX
	ORA #$F0
loc_22_CEC3:
	STA Temp_01
	LDA $0627,Y
	CLC
	ADC Temp_00
	STA $0627,Y
	LDA $0615,Y
	ADC Temp_01
	STA $0615,Y
	RTS
Bonus_DrawEntities:
	LDY $7997
loc_22_CEDA:
	TYA
	ASL A
	ASL A
	TAX
	LDA $0615,Y
	CMP #$C0
	BCC loc_22_CEEA
	LDA #$F8
	STA $0615,Y
loc_22_CEEA:
	STA Sprite_RAM+128,X
	LDA #$61
	STA Sprite_RAM+129,X
	LDA #$01
	STA Sprite_RAM+130,X
	LDA $0621,Y
	STA Sprite_RAM+131,X
	DEY
	BPL loc_22_CEDA
	RTS
loc_22_CF01:
	LDA $0711
	BNE loc_22_CF0B
	LDA #$80
	STA $0711
loc_22_CF0B:
	DEC $0711
	BNE loc_22_CF1E
	INC $0440
	LDA $0440
	CMP #$09
	BNE loc_22_CF1E
	LDA #$01
	STA Level_ExitRequest
loc_22_CF1E:
	RTS
Bonus_InitSprites_Data1:
	.byte $0F, $03, $00, $08, $0F, $05, $00, $F0, $0F, $0B, $00, $F8, $AF, $09, $00, $08
	.byte $AF, $07, $00, $F0, $AF, $0B, $00, $F8
Bonus_InitSprites:
	LDA #$1F
	STA Temp_00
	LDY #$60
loc_22_CF3D:
	LDA Temp_00
	STA Sprite_RAM+4,Y
	STA Sprite_RAM+8,Y
	STA Sprite_RAM+12,Y
	LDA #$01
	STA Sprite_RAM+5,Y
	STA Sprite_RAM+9,Y
	LDA #$0B
	STA Sprite_RAM+13,Y
	LDA #$00
	STA Sprite_RAM+6,Y
	STA Sprite_RAM+10,Y
	STA Sprite_RAM+14,Y
	LDA #$08
	STA Sprite_RAM+7,Y
	LDA #$F0
	STA Sprite_RAM+11,Y
	LDA #$F8
	STA Sprite_RAM+15,Y
	LDA Temp_00
	CLC
	ADC #$10
	STA Temp_00
	TYA
	SEC
	SBC #$0C
	TAY
	BPL loc_22_CF3D
	LDY #$17
loc_22_CF7F:
	LDA Bonus_InitSprites_Data1,Y
	STA Sprite_RAM+112,Y
	DEY
	BPL loc_22_CF7F
	RTS
NMI_Mode40:
	LDA #$00
	STA PPUMASK
	STA OAMADDR
	LDA #$02
	STA OAMDMA
	JSR SetCHRBanks
	LDA $5E
	ASL A
	TAX
	LDA NMI_Mode40_Data1,X
	STA $69
	LDA NMI_Mode40_Data2,X
	STA $6A
	JSR PPU_DrawStrings
	LDA #$00
	STA $5E
	STA PPU_BufferLen
	STA PPU_Buffer
	LDA PPUSTATUS
	LDX #$3F
	STX PPUADDR
	LDA #$00
	STA PPUADDR
	STA PPUADDR
	STA PPUADDR
	LDA $16
	ORA #$18
	STA PPUMASK
LevelGen_F07_B22:
	LDA #$A8
	STA PPUCTRL
	LDA PPUSTATUS
	LDA #$00
	STA PPUSCROLL
	STA PPUSCROLL
	LDA PPUSTATUS
	LDA #$FF
	STA MMC3_IRQ_LATCH
	STA MMC3_IRQ_RELOAD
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
	LDA #$00
	STA PPUADDR
	STA PPUADDR
	LDA #$20
	STA MMC3_IRQ_LATCH
	STA MMC3_IRQ_RELOAD
	STA MMC3_IRQ_ENABLE
	CLI
	JSR ReadControllers
	LDX #$00
	LDY #$02
	LDA Random_Bytes
	AND #$02
	STA Temp_00
	LDA Random_Bytes+1
	AND #$02
	EOR Temp_00
	CLC
	BEQ loc_22_D036
	SEC
loc_22_D036:
	ROR Random_Bytes,X
	INX
	DEY
	BNE loc_22_D036
	JSR LevelGen_F07_B22_Sub1
	LDA #$47
	STA MMC3_BANK_SELECT
	LDA #$1A
	STA MMC3_BANK_DATA
	JSR StatusBar_DrawAll
	LDA #$47
	STA MMC3_BANK_SELECT
	LDA #$1C
	STA MMC3_BANK_DATA
	JSR Sound_Update
	JSR MapPage_A000
	INC Frame_Counter
	PLA
	STA Temp_02
	PLA
	STA Temp_01
	PLA
	STA Temp_00
	PLA
	TAY
	PLA
	TAX
	PLA
	PLP
	RTI
NMI_Mode40_Data1:
	.byte $01
NMI_Mode40_Data2:
	.byte $03, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $BE, $07
PPUString22_07:
	.byte $20, $20, $60, $FC, $20, $40, $60, $FC, $20, $61, $5E, $A1, $22, $E0, $60, $FF
	.byte $26, $E0, $60, $FF, $23, $C8, $20, $55, $55, $D5, $F5, $F5, $75, $55, $55, $55
	.byte $55, $DD, $FF, $FF, $77, $55, $55, $55, $55, $DD, $FF, $FF, $77, $95, $A5, $55
	.byte $55, $DD, $FF, $FF, $77, $99, $AA, $23, $E8, $48, $55, $27, $C0, $48, $55, $27
	.byte $C8, $20, $55, $55, $D5, $F5, $F5, $75, $55, $55, $55, $55, $DD, $FF, $FF, $77
	.byte $55, $55, $A5, $65, $DD, $FF, $FF, $77, $55, $55, $AA, $66, $DD, $FF, $FF, $77
	.byte $55, $55, $27, $E8, $48, $55, $00
LevelGen_F07_B22_Sub1:
	LDA Objects_Var4+3
	JSR JumpTable_Dispatch
LevelGen_F07_B22_Sub1_Table1:
	.word loc_22_D0EE
	.word loc_22_D109
loc_22_D0EE:
	LDA Objects_Var4+4
	JSR JumpTable_Dispatch
LevelGen_F07_B22_Table:
	.word LevelGen_F07_B22_Table_00
	.word LevelGen_F07_B22_Table_01
LevelGen_F07_B22_Table_00:
	LDA #$18
	STA $16
	INC Objects_Var4+4
	RTS
LevelGen_F07_B22_Table_01:
	INC Objects_Var4+3
	LDA #$00
	STA $0419
	RTS
loc_22_D109:
	LDA Objects_Var4+5
	JSR JumpTable_Dispatch
LevelGen_F07_B22_Table_01_Table1:
	.word loc_22_D119
	.word loc_22_D141
	.word loc_22_D2FF
	.word loc_22_D316
	.word loc_22_D32F
loc_22_D119:
	LDA #$00
	STA Objects_Var4+6
	STA Objects_Var4+7
	STA $040E
	STA $0470
	LDA #$70
	STA $040F
	LDA #$90
	STA $0410
	LDA #$7F
	STA $0411
	LDA #$30
	STA $79FB
	INC Objects_Var4+5
	JMP Bonus_InitSprites
loc_22_D141:
	LDA Pad_PressedNow
	AND #$C0
	BEQ loc_22_D199
	LDA Objects_Var4+6
	BNE loc_22_D15C
	INC Objects_Var4+6
	LDA Random_Bytes+1
	AND #$0F
	ORA #$20
	STA $0412
	JMP loc_22_D191
loc_22_D15C:
	LDA Objects_Var4+7
	BNE loc_22_D178
	LDA Objects_Var4+6
	CMP #$02
	BCC loc_22_D178
	INC Objects_Var4+7
	LDA Random_Bytes+2
	AND #$1F
	ORA #$20
	STA $0413
	JMP loc_22_D191
loc_22_D178:
	LDA $040E
	BNE loc_22_D199
	LDA Objects_Var4+7
	CMP #$02
	BCC loc_22_D199
	INC $040E
	LDA Random_Bytes+3
	AND #$3F
	ORA #$40
	STA $0414
loc_22_D191:
	LDA Sound_RequestSFX6
	ORA #$02
	STA Sound_RequestSFX6
loc_22_D199:
	LDX #$02
loc_22_D19B:
	STX $19
	LDA $0412,X
	BEQ loc_22_D1A5
	DEC $0412,X
loc_22_D1A5:
	JSR LevelGen_F07_B22_Sub2
	DEX
	BPL loc_22_D19B
	RTS
LevelGen_F07_B22_Sub2:
	LDA Objects_Var4+6,X
	JSR JumpTable_Dispatch
LevelGen_F07_B22_Sub2_Table1:
	.word loc_22_D1BE
	.word loc_22_D1D9
	.word loc_22_D1E4
	.word loc_22_D225
	.word loc_22_D25B
	.word loc_22_D2D4
loc_22_D1BE:
	CPX #$02
	BNE loc_22_D1D6
	LDA $79FA
	CLC
	ADC $79FB
	STA $79FA
	NOP
	NOP
	LDA Sound_RequestSFX1
	ORA #$40
	STA Sound_RequestSFX1
loc_22_D1D6:
	JMP loc_22_D3F7
loc_22_D1D9:
	LDA $0412,X
	BNE loc_22_D1BE
	INC Objects_Var4+6,X
	JMP loc_22_D1BE
loc_22_D1E4:
	LDA $040F,X
	CLC
	ADC #$3F
	CMP #$7F
	BCS loc_22_D1F4
	INC Objects_Var4+6,X
	JMP loc_22_D1BE
loc_22_D1F4:
	CPX #$02
	BNE loc_22_D20B
	LDA $79FB
	CMP #$11
	BCC loc_22_D20B
	DEC $79FB
	LDA Frame_Counter
	AND #$01
	BNE loc_22_D20B
	DEC $79FB
loc_22_D20B:
	LDA $040F,X
	BPL loc_22_D219
	LDA $040F,X
	CLC
	ADC #$04
	STA $040F,X
loc_22_D219:
	LDA $040F,X
	SEC
	SBC #$02
	STA $040F,X
	JMP loc_22_D1BE
loc_22_D225:
	LDA $0400,X
	AND #$7C
	BNE loc_22_D24C
	LDA #$04
	STA Sound_RequestSFX1
	LDA #$12
	STA $0412,X
	LDA $0400,X
	CLC
	ADC #$20
	AND #$80
	STA $0400,X
	LDA $0403,X
	ADC #$00
	STA $0403,X
	INC Objects_Var4+6,X
loc_22_D24C:
	JMP loc_22_D1BE
LevelGen_F07_B22_Data1:
	.byte $00
LevelGen_F07_B22_Data2:
	.byte $02, $01, $01, $02, $00, $03, $03
LevelGen_F07_B22_Data3:
	.byte $02, $03, $02, $05
loc_22_D25B:
	LDA $0412,X
	BNE loc_22_D2C5
	LDA $0400,X
	CLC
	ADC #$20
	AND #$80
	STA $0400,X
	STA Temp_00
	LDA $0403,X
	ADC #$00
	STA $0403,X
	ASL Temp_00
	ROL A
	AND #$03
	STA Objects_Var4,X
	CPX #$02
	BNE loc_22_D2BF
	LDA #$50
	STA $0412,X
	LDA Objects_Var4
	ASL A
	TAY
	LDX #$01
loc_22_D28D:
	LDA Objects_Var4+1,X
	CMP LevelGen_F07_B22_Data1,Y
	BEQ loc_22_D29A
	CMP LevelGen_F07_B22_Data2,Y
	BNE loc_22_D2BA
loc_22_D29A:
	DEX
	BPL loc_22_D28D
	LDY Objects_Var4
	LDA LevelGen_F07_B22_Data3,Y
	STA $0470
	LDA #$04
	STA Objects_Var4+5
	LDA #$F0
	STA Objects_Var4+6
	LDA #$00
	STA $0412
	LDX $19
	PLA
	PLA
	RTS
loc_22_D2BA:
	LDA #$80
	STA Sound_RequestSFX6
loc_22_D2BF:
	LDX $19
	INC Objects_Var4+6,X
	RTS
loc_22_D2C5:
	LDY #$10
	AND #$04
	BNE loc_22_D2CD
	LDY #$F0
loc_22_D2CD:
	TYA
	STA $040F,X
	JMP loc_22_D1BE
loc_22_D2D4:
	CPX #$02
	BNE loc_22_D2DD
	LDA $0412,X
	BEQ loc_22_D2DE
loc_22_D2DD:
	RTS
loc_22_D2DE:
	LDA $0419
	BEQ loc_22_D2F2
	LDA Pad_HeldNow
	AND #$D0
	BEQ loc_22_D2F1
	DEC $0419
	LDA #$00
	STA Objects_Var4+5
loc_22_D2F1:
	RTS
loc_22_D2F2:
	PLA
	PLA
loc_22_D2F4:
	LDA #$02
	STA Objects_Var4+5
	LDA #$00
	STA Objects_Var4+6
	RTS
loc_22_D2FF:
	LDA Objects_Var4+6
	BNE loc_22_D30A
	INC Objects_Var4+6
	JMP Palette_Apply
loc_22_D30A:
	JSR LevelGen_F07_B22_Sub3
	LDA $0402
	BNE loc_22_D315
	INC Objects_Var4+5
loc_22_D315:
	RTS
loc_22_D316:
	LDA #$01
	STA $0403
	LDA #$01
	STA Level_ExitRequest
	LDA #$80
	STA NMI_Mode
	LDA #$00
	STA $03D8
LevelGen_F07_B22_Sub2_Data1:
	RTS
	.byte $01, $F3, $F5, $01, $F7
loc_22_D32F:
	LDA #$32
	STA CHRBank_Regs+4
	LDA #$55
	STA CHRBank_Regs+5
	LDA $0412
	BEQ loc_22_D36E
	DEC $0412
	BNE loc_22_D346
	JMP loc_22_D2F4
loc_22_D346:
	LDA $04E2
	BNE loc_22_D36B
	LDA Objects_Var4+7
	BEQ loc_22_D36B
	LDA #$A0
	STA $0412
	DEC Objects_Var4+7
	LDA Sound_RequestSFX
	ORA #$40
	STA Sound_RequestSFX
	LDX Player_Current
	LDA $0734,X
	BMI loc_22_D36B
	INC $0734,X
loc_22_D36B:
	JMP loc_22_D38C
loc_22_D36E:
	DEC Objects_Var4+6
	DEC Objects_Var4+6
	DEC Objects_Var4+6
	DEC Objects_Var4+6
	LDA Objects_Var4+6
	CMP #$60
	BCS loc_22_D38C
	LDA $0470
	STA Objects_Var4+7
	LDA #$50
	STA $0412
loc_22_D38C:
	LDA Objects_Var4+6
	STA Sprite_RAM+240
	STA Sprite_RAM+244
	STA Sprite_RAM+248
	LDA #$70
	STA Sprite_RAM+243
	LDA #$7C
	STA Sprite_RAM+247
	LDA #$84
	STA Sprite_RAM+251
	LDY $0470
	LDA LevelGen_F07_B22_Sub2_Data1,Y
	STA Sprite_RAM+241
	LDA #$AB
	STA Sprite_RAM+245
	LDA #$AD
	STA Sprite_RAM+249
	LDA #$03
	STA Sprite_RAM+242
	STA Sprite_RAM+246
	STA Sprite_RAM+250
	RTS
LevelGen_F07_B22_Sub3:
	LDA $0401
	BEQ loc_22_D3CE
	DEC $0401
loc_22_D3CE:
	LDA $0402
	BEQ loc_22_D3F6
	LDA $0401
	BNE loc_22_D3F6
	LDA #$04
	STA $0401
	DEC $0402
	LDY #$1F
loc_22_D3E2:
	LDA $07B3,Y
	SEC
	SBC #$10
	BPL loc_22_D3EC
	LDA #$0F
loc_22_D3EC:
	STA $07B3,Y
	DEY
	BPL loc_22_D3E2
	LDA #$06
	STA $5E
loc_22_D3F6:
	RTS
loc_22_D3F7:
	LDA $040F,X
	ASL A
	ASL A
	ASL A
	ASL A
	STA Temp_01
	LDA $040F,X
	LSR A
	LSR A
	LSR A
	LSR A
	CMP #$08
	BCC loc_22_D40D
	ORA #$F0
loc_22_D40D:
	STA Temp_00
	LDY #$00
	CMP #$00
	BPL loc_22_D416
	DEY
loc_22_D416:
	STY Temp_02
	LDA $0415,X
	CLC
	ADC Temp_01
	STA $0415,X
	LDA $0400,X
	ADC Temp_00
	STA $0400,X
	LDA $0403,X
	ADC Temp_02
	STA $0403,X
	RTS
TileBlockPtrs_B22:
	.word TileBlockPtrs_B22_00
	.word TileBlock_B22_1
	.word TileBlock_B22_2
TileBlockPtrs_B22_00:
	.byte $FE, $FE, $FE, $FE, $FE, $9D, $9E, $FE, $FE, $FE, $FE, $FE, $FE, $FE, $FE, $FE
	.byte $AC, $AD, $AE, $AF, $FE, $FE, $FE, $FE, $FE, $FE, $FE, $FE, $BC, $FC, $FC, $BF
	.byte $FE, $FE, $FE, $FE, $FE, $FE, $FE, $9C, $CC, $FC, $FC, $CF, $9F, $FE, $FE, $FE
	.byte $96, $97, $97, $CD, $FC, $FC, $FC, $FC, $84, $97, $97, $C0, $A6, $FC, $FC, $FC
	.byte $34, $FC, $FC, $37, $FC, $FC, $FC, $D0, $BD, $BE, $FC, $FC, $44, $FC, $FC, $47
	.byte $FC, $FC, $F0, $E0, $FE, $CE, $FC, $FC, $FC, $FC, $FC, $FC, $FC, $ED, $B2, $FE
	.byte $FE, $D1, $FC, $FC, $8C, $8D, $8E, $8F, $FC, $F8, $EE, $FE, $FE, $E1, $FC, $FC
	.byte $FC, $FC, $FC, $FC, $FC, $FC, $E3, $FE, $E2, $FC, $FC, $FC, $FC, $CB, $FC, $FC
	.byte $FC, $FC, $F3, $E4, $F2, $FC, $FC, $F9, $DC, $DD, $DE, $DF, $FC, $FC, $FC, $F4
	.byte $E5, $FC, $E7, $E8, $DA, $FE, $FE, $DB, $E9, $EA, $FC, $EC, $F5, $F6, $F7, $FE
	.byte $FE, $FE, $FE, $FE, $FE, $FA, $FB, $EF
TileBlock_B22_1:
	.byte $FC, $FC, $FC, $0A, $0B, $0C, $0D, $0E, $0F, $FC, $FC, $FC, $FC, $FC, $1C, $1D
	.byte $FD, $FD, $06, $FE, $1E, $1F, $FC, $FC, $FC, $13, $14, $15, $16, $17, $FE, $FE
	.byte $18, $00, $01, $FC, $26, $2A, $FE, $FE, $FE, $FE, $FE, $FE, $2C, $FD, $2D, $2E
	.byte $2F, $FE, $3C, $3D, $3E, $3F, $FE, $FE, $33, $FD, $FD, $36, $31, $FE, $38, $FD
	.byte $FD, $3A, $FE, $FE, $4C, $4D, $4E, $4F, $41, $FE, $43, $FD, $FD, $45, $FE, $FE
	.byte $FE, $FE, $FE, $46, $5C, $5D, $5E, $5F, $48, $4A, $FE, $FE, $FE, $FE, $FE, $51
	.byte $56, $5A, $FE, $62, $63, $64, $64, $65, $66, $FE, $FE, $67, $6C, $6D, $6E, $6F
	.byte $34, $FC, $FC, $37, $7C, $7D, $7E, $7F, $FC, $FC, $70, $FC, $44, $FC, $FC, $47
	.byte $FC, $71, $FC, $FC, $FC, $FC, $7A, $FC, $FC, $FC, $FC, $FC, $FC, $7B, $FC, $FC
	.byte $FC, $FC, $68, $FC, $8C, $8D, $8E, $8F, $FC, $76, $FC, $FC, $FC, $FC, $89, $8A
	.byte $8B, $8B, $8B, $8B, $87, $88, $FC, $FC
TileBlock_B22_2:
	.byte $FE, $FE, $02, $03, $04, $05, $05, $07, $08, $09, $FE, $FE, $10, $11, $12, $FD
	.byte $FD, $FD, $FD, $FD, $FD, $19, $1A, $1B, $20, $21, $22, $23, $24, $25, $25, $27
	.byte $28, $29, $FD, $2B, $30, $FD, $32, $FC, $34, $FC, $FC, $37, $FC, $39, $FD, $3B
	.byte $40, $FD, $42, $FC, $44, $FC, $FC, $47, $FC, $49, $FD, $4B, $50, $FD, $52, $53
	.byte $54, $55, $55, $57, $58, $59, $FD, $5B, $60, $61, $FD, $FD, $FD, $FD, $FD, $FD
	.byte $FD, $69, $6A, $6B, $FE, $FE, $72, $73, $74, $75, $75, $77, $78, $79, $FE, $FE
	.byte $80, $81, $82, $83, $FC, $85, $86, $FC, $FC, $FC, $FC, $FC, $90, $91, $92, $93
	.byte $94, $95, $FC, $FC, $98, $99, $9A, $9B, $E6, $FE, $EB, $35, $A4, $A5, $FC, $A7
	.byte $A8, $A9, $AA, $AB, $B0, $B1, $FE, $B3, $B1, $B5, $B6, $B7, $B8, $B9, $BA, $BB
	.byte $FC, $C1, $FE, $C3, $C4, $C5, $C6, $C7, $C8, $C9, $CA, $FC, $FC, $FC, $D2, $D3
	.byte $D4, $D5, $D6, $D7, $D8, $D9, $FC, $FC
Reset_Main_Sub6:
	LDY #$20
	JSR Reset_Main_Sub6_Sub1
	LDY #$24
Reset_Main_Sub6_Sub1:
	LDA #$80
	STA Temp_00
loc_22_D63B:
	LDA PPUSTATUS
	STY PPUADDR
	LDA Temp_00
	STA PPUADDR
	LDX #$1F
loc_22_D648:
	LDA #$FE
	STA PPUDATA
	DEX
	BPL loc_22_D648
	LDA Temp_00
	CLC
	ADC #$20
	STA Temp_00
	BCC loc_22_D65A
	INY
loc_22_D65A:
	TYA
	AND #$03
	CMP #$02
	BNE loc_22_D63B
	LDA Temp_00
	CMP #$E0
	BNE loc_22_D63B
	LDA #$20
	STA Temp_00
	LDA #$00
	STA Temp_04
loc_22_D66F:
	LDA #$C0
	STA Temp_01
	LDY #$06
loc_22_D675:
	LDA Temp_04
	ASL A
	TAX
	LDA TileBlockPtrs_B22,X
	STA Temp_02
	LDA TileBlockPtrs_B22+1,X
	STA Temp_03
loc_22_D683:
	LDA PPUSTATUS
	LDA Temp_00
	STA PPUADDR
	LDA Temp_01
	STA PPUADDR
	LDX #$00
loc_22_D692:
	LDA (Temp_02),Y
	STA PPUDATA
	INY
	INX
	CPX #$06
	BNE loc_22_D692
	TYA
	CLC
	ADC #$06
	TAY
	LDA Temp_01
	CLC
	ADC #$20
	BCC loc_22_D6AB
	INC Temp_00
loc_22_D6AB:
	STA Temp_01
	AND #$E0
	CMP #$80
	BNE loc_22_D683
	LDA Temp_00
	AND #$03
	CMP #$02
	BNE loc_22_D683
	DEC Temp_00
	DEC Temp_00
	LDA Temp_01
	CLC
	ADC #$46
	STA Temp_01
	LDA Temp_04
	CMP #$01
	BNE loc_22_D6D4
	CPY #$AE
	BEQ loc_22_D6D4
	LDY #$06
	BNE loc_22_D683
loc_22_D6D4:
	LDA Temp_01
	CLC
	ADC #$04
	STA Temp_01
	LDY #$00
	LDA Temp_00
	CMP #$24
	BEQ loc_22_D6EF
	INC Temp_04
	LDA Temp_04
	CMP #$03
	BNE loc_22_D675
	LDA #$24
	STA Temp_00
loc_22_D6EF:
	DEC Temp_04
	BMI loc_22_D6FC
	LDA Temp_04
	CMP #$02
	BEQ loc_22_D6FD
	JMP loc_22_D675
loc_22_D6FC:
	RTS
loc_22_D6FD:
	JMP loc_22_D66F
Reset_Main_Sub7:
	LDA $0441
	JSR JumpTable_Dispatch
Reset_Main_Sub7_Table1:
	.word loc_22_D70C
	.word loc_22_D730
	.word loc_22_D74E
loc_22_D70C:
	LDA #$00
	STA $073E
	LDX World_Current
	LDA Reset_Main_Sub7_Data2,X
	TAX
	LDY #$11
loc_22_D71A:
	LDA Reset_Main_Sub7_Data1,X
	STA $6800,Y
	INX
	DEY
	BPL loc_22_D71A
	JSR Reset_Main_Sub7_Sub1
	INC $0441
	LDA #$11
	STA $0428
	RTS
loc_22_D730:
	LDY $0428
	STY Temp_0A
	LDA $6800,Y
	AND #$80
	BNE loc_22_D742
	JSR Reset_Main_Sub7_Sub3
	JMP loc_22_D745
loc_22_D742:
	JSR Reset_Main_Sub7_Sub2
loc_22_D745:
	DEC $0428
	BPL loc_22_D74D
	INC $0441
loc_22_D74D:
	RTS
loc_22_D74E:
	INC $0441
	LDY #$19
loc_22_D753:
	LDA #$00
	STA $0426,Y
	DEY
	BPL loc_22_D753
	LDY #$03
loc_22_D75D:
	LDA #$FF
	STA $0437,Y
	DEY
	BPL loc_22_D75D
	LDA #$20
	STA Effect42F_Active+3
	LDA #$DA
	STA $0433
	LDA #$CE
	STA $043B
	LDA #$00
	STA $0435
	RTS
Bonus_DrawSpriteRow_Data1:
	.byte $8B, $8D, $8D, $8B, $8F, $8F, $8B, $8D, $8D, $8B
Bonus_DrawSpriteRow_Data2:
	.byte $01, $01, $01, $41, $01, $01, $81, $81, $81, $C1
Bonus_CardX:
	.byte $18, $38, $58, $78, $98, $B8, $18, $38, $58, $78, $98, $B8, $18, $38, $58, $78
	.byte $98, $B8
Bonus_CardY:
	.byte $20, $20, $20, $20, $20, $20, $50, $50, $50, $50, $50, $50, $80, $80, $80, $80
	.byte $80, $80
Bonus_CardTable1:
	.byte $01, $01, $01, $03, $03
Bonus_CardTable2:
	.byte $BD, $BD, $BF, $BF, $B1, $B1, $B1, $B1, $B5, $B5, $B5, $B5, $B7, $B7, $B7, $B7
	.byte $B7, $B7, $B7, $B7
Bonus_CardTable3:
	.byte $10, $0C, $08, $04, $00
Reset_Main_Sub7_Data1:
	.byte $00, $01, $01, $00, $06, $00, $07, $00, $00, $06, $01, $01, $07, $01, $00, $00
	.byte $01, $00, $07, $04, $04, $06, $01, $01, $00, $04, $01, $00, $06, $00, $07, $04
	.byte $00, $00, $01, $00, $00, $04, $01, $00, $06, $02, $07, $04, $00, $00, $02, $02
	.byte $07, $02, $02, $06, $02, $01, $07, $04, $03, $03, $02, $02, $07, $02, $03, $06
	.byte $03, $01, $00, $04, $01, $00, $06, $02, $07, $02, $03, $06, $03, $01, $00, $04
	.byte $01, $00, $06, $02, $07, $04, $05, $05, $02, $02
Reset_Main_Sub7_Data2:
	.byte $00, $00, $12, $24, $36, $36, $48
Bonus_CardPPUHi:
	.byte $20, $20, $20, $20, $20, $20, $21, $21, $21, $21, $21, $21, $22, $22, $22, $22
	.byte $22, $22
Bonus_CardPPULo:
	.byte $A3, $A7, $AB, $AF, $B3, $B7, $63, $67, $6B, $6F, $73, $77, $23, $27, $2B, $2F
	.byte $33, $37
Bonus_CardTiles:
	.byte $58, $5A, $59, $5B, $5C, $5E, $5D, $5F, $4C, $4D, $4E, $4F, $44, $45, $54, $55
	.byte $46, $47, $56, $57, $48, $49, $4A, $4B, $40, $41, $50, $51, $42, $43, $52, $53
Bonus_CardTable4:
	.byte $FF, $FE, $FE, $FE, $FD, $FE, $FF, $FF
Bonus_CardFaceTiles:
	.byte $C9, $CA, $CB, $CC, $CD, $CE, $D9, $DA, $DB, $DC, $DD, $DE, $E1, $E2, $E3, $E4
	.byte $E5, $E6
Unused_22_DB31_Data1:
	.byte $7F, $BF, $FF, $7F, $7F, $AD, $3E, $04, $F0, $0B, $EE, $D3, $03, $A9, $0A, $8D
	.byte $81, $06, $CE, $3E, $04, $AD, $34, $04
	JSR JumpTable_Dispatch
Reset_Main_Sub7_Table2:
	.word loc_22_D8BE
	.word loc_22_D8C5
	.word loc_22_D904
	.word loc_22_D92B
	.word loc_22_D932
	.word loc_22_D963
	.word loc_22_D996
	.word loc_22_D8C5
	.word loc_22_D904
	.word loc_22_D986
loc_22_D8BE:
	JSR Reset_Main_Sub7_Sub6
	JSR Reset_Main_Sub7_Sub7
	RTS
loc_22_D8C5:
	LDY $0428
	LDA $6800,Y
	AND #$80
	BNE loc_22_D900
	LDA #$04
	STA $0436
	LDA $0428
	STA Temp_0A
	JSR Reset_Main_Sub7_Sub4
	LDA #$00
	STA $042D
	INC $0434
	LDA $0434
	CMP #$03
	BCS loc_22_D8F3
	LDA #$08
	STA Sound_RequestSFX6
	JMP loc_22_D904
loc_22_D8F3:
	LDA #$01
	STA $0436
	LDA #$01
	STA $042D
	JMP loc_22_D904
loc_22_D900:
	DEC $0434
	RTS
loc_22_D904:
	LDA $042D
	BEQ loc_22_D90D
	DEC $042D
	RTS
loc_22_D90D:
	LDA $0428
	STA Temp_0A
	JSR Reset_Main_Sub7_Sub8
	DEC $0436
	BPL loc_22_D925
	LDA $0428
	STA Temp_0A
	JSR Reset_Main_Sub7_Sub2
	INC $0434
loc_22_D925:
	LDA #$04
	STA $042D
	RTS
loc_22_D92B:
	INC Effect42F_Active+1
	JSR Reset_Main_Sub7_Sub5
	RTS
loc_22_D932:
	LDY $0428
	LDA $6800,Y
	ORA #$80
	STA $6800,Y
	LDA #$00
	STA $0434
	INC $073E
	INC $043D
	JSR Reset_Main_Sub7_Sub9
	LDA $073E
	CMP #$07
	BNE loc_22_D962
	LDA #$06
	STA $0434
	LDA #$40
	STA $042B
	LDA #$00
	STA $073E
	RTS
loc_22_D962:
	RTS
loc_22_D963:
	LDA #$01
	STA Temp_0B
	LDA #$00
	STA $0434
	LDA #$40
	STA $042B
	LDA #$80
	STA Sound_RequestSFX6
	DEC $0435
	BPL loc_22_D985
	LDA #$06
	STA $0434
	LDA #$01
	STA Music_RequestB
loc_22_D985:
	RTS
loc_22_D986:
	LDA #$06
	STA $0434
	LDX $0428
	LDA $6800,X
	ORA #$80
	STA $6800,X
loc_22_D996:
	LDX #$00
loc_22_D998:
	LDA $6800,X
	AND #$80
	BNE loc_22_D9A7
	STX $0428
	INC $0434
	BNE loc_22_D9C2
loc_22_D9A7:
	INX
	CPX #$12
	BCC loc_22_D998
	DEC $042B
	BPL loc_22_D9C2
	LDA $0435
	BPL loc_22_D9C0
	LDA Music_CurrentB
	BEQ loc_22_D9C0
	INC $042B
	BEQ loc_22_D9C2
loc_22_D9C0:
	INC Level_ExitRequest
loc_22_D9C2:
	RTS
Reset_Main_Sub7_Sub1:
	LDA #$02
	STA Temp_0A
loc_22_D9C7:
	JSR Random_Next
	AND #$1F
	TAY
loc_22_D9CD:
	LDA $680E
	STA Temp_0B
	LDX #$0D
loc_22_D9D4:
	LDA $6800,X
	STA $6801,X
	DEX
	BPL loc_22_D9D4
	LDA Temp_0B
	STA $6800
	DEY
	BPL loc_22_D9CD
	LDX #$00
loc_22_D9E7:
	LDA $6800,X
	STA Temp_0B
	LDA $6805,X
	STA $6800,X
	LDA $680A,X
	STA $6805,X
	LDA Temp_0B
	STA $680A,X
	DEX
	DEX
	BPL loc_22_D9E7
	DEC Temp_0A
	BPL loc_22_D9C7
	RTS
Reset_Main_Sub7_Sub2:
	LDY #$1B
loc_22_DA08:
	LDA Reset_Main_Sub7_Sub2_Data1,Y
	STA PPU_Buffer,Y
	DEY
	BPL loc_22_DA08
	LDY Temp_0A
	LDA Bonus_CardPPUHi,Y
	STA Effect42F_Active
	LDA Bonus_CardPPULo,Y
	STA $042E
	LDY #$00
	LDX #$03
loc_22_DA23:
	LDA Effect42F_Active
	STA PPU_Buffer,Y
	INY
	LDA $042E
	STA PPU_Buffer,Y
	TYA
	CLC
	ADC #$06
	TAY
	LDA $042E
	CLC
	ADC #$20
	STA $042E
	LDA Effect42F_Active
	ADC #$00
	STA Effect42F_Active
	DEX
	BPL loc_22_DA23
	LDY Temp_0A
	LDA $6800,Y
	AND #$3F
	STA Temp_0B
	ASL A
	ASL A
	TAY
	LDA Bonus_CardTiles,Y
	STA PPU_Buffer+11
	INY
	LDA Bonus_CardTiles,Y
	STA PPU_Buffer+12
	INY
	LDA Bonus_CardTiles,Y
	STA PPU_Buffer+18
	INY
	LDA Bonus_CardTiles,Y
	STA PPU_Buffer+19
	LDY Temp_0B
	LDA Bonus_CardTable4,Y
	STA Temp_0C
	LDA Temp_0A
	CMP #$06
	BCC loc_22_DA84
	CMP #$0C
	BCS loc_22_DA84
	JMP loc_22_DA8E
loc_22_DA84:
	LDA Temp_0C
	ASL A
	ASL A
	ASL A
	ASL A
	ORA #$0F
	STA Temp_0C
loc_22_DA8E:
	LDX Temp_0A
	LDA #$23
	STA PPU_Buffer+28
	LDA Bonus_CardFaceTiles,X
	STA PPU_Buffer+29
	LDA #$01
	STA PPU_Buffer+30
	LDA Temp_0C
	STA PPU_Buffer+31
	LDA #$00
	STA PPU_Buffer+32
	LDA #$20
	STA PPU_BufferLen
	LDA #$F8
	STA Sprite_RAM+44
	STA Sprite_RAM+48
	STA Sprite_RAM+52
	STA Sprite_RAM+56
	RTS
Reset_Main_Sub7_Sub3:
	LDY #$1B
loc_22_DAC0:
	LDA Reset_Main_Sub7_Sub3_Data1,Y
	STA PPU_Buffer,Y
	DEY
	BPL loc_22_DAC0
	LDY Temp_0A
	LDA Bonus_CardPPUHi,Y
	STA Effect42F_Active
	LDA Bonus_CardPPULo,Y
	STA $042E
	LDY #$00
	LDX #$03
loc_22_DADB:
	LDA Effect42F_Active
	STA PPU_Buffer,Y
	INY
	LDA $042E
	STA PPU_Buffer,Y
	TYA
	CLC
	ADC #$06
	TAY
	LDA $042E
	CLC
	ADC #$20
	STA $042E
	LDA Effect42F_Active
	ADC #$00
	STA Effect42F_Active
	DEX
	BPL loc_22_DADB
	LDX Temp_0A
	LDA #$23
	STA PPU_Buffer+28
	LDA Bonus_CardFaceTiles,X
	STA PPU_Buffer+29
	LDA #$01
	STA PPU_Buffer+30
	LDA #$FF
	STA PPU_Buffer+31
	LDA #$00
	STA PPU_Buffer+32
	LDA #$20
	STA PPU_BufferLen
	LDA #$F8
	STA Sprite_RAM+44
	STA Sprite_RAM+48
	STA Sprite_RAM+52
	STA Sprite_RAM+56
	RTS
; No caller found.
Unused_22_DB31:
	LDY #$00
	LDA #$01
	STA Temp_0A
	LDX $0428
	LDA $6800,X
	STA Temp_0B
	ASL A
	ASL A
	TAX
loc_22_DB42:
	LDA Effect42F_Active+3
	STA PPU_Buffer,Y
	INY
	LDA $0433
	STA PPU_Buffer,Y
	INY
	LDA #$02
	STA PPU_Buffer,Y
	INY
	LDA Bonus_CardTiles,X
	STA PPU_Buffer,Y
	INY
	INX
	LDA Bonus_CardTiles,X
	STA PPU_Buffer,Y
	INY
	INX
	LDA $0433
	CLC
	ADC #$20
	STA $0433
	LDA Effect42F_Active+3
	ADC #$00
	STA Effect42F_Active+3
	DEC Temp_0A
	BPL loc_22_DB42
	LDX Temp_0B
	LDA #$23
	STA PPU_Buffer,Y
	INY
	LDA $043B
	STA PPU_Buffer,Y
	INY
	LDA #$01
	STA PPU_Buffer,Y
	INY
	LDA $043D
	AND #$01
	BEQ loc_22_DBA5
	INC $043C
	LDA Unused_22_DB31_Data1,X
	LSR A
	LSR A
	LSR A
	LSR A
	ORA #$F0
	BNE loc_22_DBB1
loc_22_DBA5:
	LDA $043B
	CLC
	ADC #$08
	STA $043B
	LDA Unused_22_DB31_Data1,X
loc_22_DBB1:
	LDX $043C
	AND $0437,X
	STA $0437,X
	STA PPU_Buffer,Y
	INY
	LDA #$00
	STA PPU_Buffer,Y
	RTS
Reset_Main_Sub7_Sub4:
	LDY #$1C
loc_22_DBC6:
	LDA Reset_Main_Sub7_Sub4_Data1,Y
	STA PPU_Buffer,Y
	DEY
	BPL loc_22_DBC6
	LDY Temp_0A
	LDA Bonus_CardPPUHi,Y
	STA Effect42F_Active
	LDA Bonus_CardPPULo,Y
	STA $042E
	LDA #$1C
	STA PPU_BufferLen
	LDY #$00
	LDX #$03
loc_22_DBE6:
	LDA Effect42F_Active
	STA PPU_Buffer,Y
	INY
	LDA $042E
	STA PPU_Buffer,Y
	TYA
	CLC
	ADC #$06
	TAY
	LDA $042E
	CLC
	ADC #$20
	STA $042E
	LDA Effect42F_Active
	ADC #$00
	STA Effect42F_Active
	DEX
	BPL loc_22_DBE6
	RTS
Reset_Main_Sub7_Sub5:
	LDY $0428
	LDA $6800,Y
	ORA #$80
	STA $6800,Y
	LDX #$11
	LDY $0428
loc_22_DC1D:
	CPX $0428
	BEQ loc_22_DC33
	LDA $6800,X
	AND #$C0
	CMP #$80
	BNE loc_22_DC33
	LDA $6800,X
	CMP $6800,Y
	BEQ loc_22_DC3C
loc_22_DC33:
	DEX
	BPL loc_22_DC1D
	LDA #$00
	STA $0434
	RTS
loc_22_DC3C:
	INC $0434
	LDA $6800,X
	ORA #$40
	STA $6800,X
	LDA $6800,Y
	ORA #$40
	STA $6800,Y
	RTS
Reset_Main_Sub7_Sub6:
	LDA $042B
	BEQ loc_22_DC59
	DEC $042B
	RTS
loc_22_DC59:
	LDA Pad_HeldNow
	AND #$80
	BEQ loc_22_DC63
	INC $0434
	RTS
loc_22_DC63:
	LDA Pad_HeldNow
	AND #$0F
	BEQ loc_22_DCD1
	LDA #$08
	STA $042B
	LDA #$10
	STA Sound_RequestSFX
	LDA Pad_HeldNow
	AND #$08
	BEQ loc_22_DC8D
	LDA $0428
	SEC
	SBC #$06
	STA $0428
	BCS loc_22_DC8D
	LDA $0428
	CLC
	ADC #$12
	STA $0428
loc_22_DC8D:
	LDA Pad_HeldNow
	AND #$04
	BEQ loc_22_DCAC
	LDA $0428
	CLC
	ADC #$06
	STA $0428
	LDA $0428
	CMP #$12
	BCC loc_22_DCAC
	LDA $0428
	SEC
	SBC #$12
	STA $0428
loc_22_DCAC:
	LDA Pad_HeldNow
	AND #$01
	BEQ loc_22_DCC1
	INC $0428
	LDA $0428
	CMP #$12
	BCC loc_22_DCC1
	LDA #$00
	STA $0428
loc_22_DCC1:
	LDA Pad_HeldNow
	AND #$02
	BEQ loc_22_DCD1
	DEC $0428
	BPL loc_22_DCD1
	LDA #$11
	STA $0428
loc_22_DCD1:
	RTS
Bonus_DrawSpriteRow:
	LDA $0427
	STA Sprite_RAM+4,Y
	INY
	LDA Bonus_DrawSpriteRow_Data1,X
	STA Sprite_RAM+4,Y
	INY
	LDA Bonus_DrawSpriteRow_Data2,X
	STA Sprite_RAM+4,Y
	INY
	LDA $0426
	STA Sprite_RAM+4,Y
	INY
	INX
	RTS
Reset_Main_Sub7_Sub7:
	LDX $0428
	LDA Bonus_CardX,X
	STA $0426
	STA $042A
	LDA Bonus_CardY,X
	STA $0427
	LDX #$00
	LDY #$00
loc_22_DD06:
	JSR Bonus_DrawSpriteRow
	LDA $0426
	CLC
	ADC #$08
	STA $0426
	CPX #$04
	BCC loc_22_DD06
	LDA $0427
	CLC
	ADC #$10
	STA $0427
	LDA $042A
	STA $0426
	JSR Bonus_DrawSpriteRow
	LDA $0426
	CLC
	ADC #$18
	STA $0426
	JSR Bonus_DrawSpriteRow
	LDA $0427
	CLC
	ADC #$10
	STA $0427
	LDA $042A
	STA $0426
loc_22_DD43:
	JSR Bonus_DrawSpriteRow
	LDA $0426
	CLC
	ADC #$08
	STA $0426
	CPX #$0A
	BCC loc_22_DD43
	STY $042C
	RTS
Reset_Main_Sub7_Sub8:
	LDX Temp_0A
	LDA Bonus_CardX,X
	CLC
	ADC #$08
	STA $0426
	STA $042A
	LDA Bonus_CardY,X
	CLC
	ADC #$08
	STA $0427
	LDX #$00
	LDY $042C
loc_22_DD73:
	LDA $0427
	STA Sprite_RAM+4,Y
	INY
	JSR Reset_Main_Sub7_Sub8_Sub1
	STA Sprite_RAM+4,Y
	INY
	LDA #$00
	STX Temp_0A
	LDX $0436
	LDA Bonus_CardTable1,X
	STA Sprite_RAM+4,Y
	LDX Temp_0A
	INY
	LDA $0426
	STA Sprite_RAM+4,Y
	INY
	INX
	CPX #$04
	BCS loc_22_DDBD
	LDA $0426
	CLC
	ADC #$08
	STA $0426
	TXA
	AND #$01
	BNE loc_22_DDBA
	LDA $0427
	CLC
	ADC #$10
	STA $0427
	LDA $042A
	STA $0426
loc_22_DDBA:
	JMP loc_22_DD73
loc_22_DDBD:
	LDA Sprite_RAM+50
	ORA #$40
	STA Sprite_RAM+50
	LDA Sprite_RAM+58
	ORA #$40
	STA Sprite_RAM+58
	RTS
Reset_Main_Sub7_Sub8_Sub1:
	STX Temp_0A
	LDX $0436
	LDA Bonus_CardTable3,X
	CLC
	ADC Temp_0A
	TAX
	LDA Bonus_CardTable2,X
	LDX Temp_0A
	RTS
Reset_Main_Sub7_Sub9:
	LDY $0428
	LDA $6800,Y
	AND #$0F
	STA Temp_0C
	CMP #$06
	BCC loc_22_DDF8
	DEC $073E
	LDA #$05
	STA $0434
	BNE loc_22_DE01
loc_22_DDF8:
	TAX
	JSR Counter_Inc99
	LDA #$10
	STA Sound_RequestSFX6
loc_22_DE01:
	RTS
Reset_Main_Sub7_Sub2_Data1:
	.byte $00, $00, $04, $64, $FE, $FE, $65, $00, $00, $04, $64, $00, $00, $65, $00, $00
	.byte $04, $64, $00, $00, $65, $00, $00, $04, $64, $FE, $FE, $65
Reset_Main_Sub7_Sub4_Data1:
	.byte $00, $00, $04, $FF, $FF, $FF, $FF, $00, $00, $04, $FF, $FF, $FF, $FF, $00, $00
	.byte $04, $FF, $FF, $FF, $FF, $00, $00, $04, $FF, $FF, $FF, $FF, $00
Reset_Main_Sub7_Sub3_Data1:
	.byte $00, $00, $04, $66, $FD, $FD, $67, $00, $00, $04, $66, $2E, $2F, $67, $00, $00
	.byte $04, $66, $3E, $3F, $67, $00, $00, $04, $66, $FD, $FD, $67
PPUString22_0D:
	.byte $20, $00, $62, $98, $20, $20, $62, $98, $20, $40, $D4, $98, $20, $41, $D4, $98
	.byte $20, $5E, $D4, $98, $20, $5F, $D4, $98, $23, $C0, $10, $3F, $0F, $0F, $0F, $0F
	.byte $0F, $0F, $CF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $23, $D0, $10
	.res 16, $FF
	.byte $23, $E0, $10, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $0F, $0F, $0F, $0F, $0F
	.byte $0F, $0F, $0F, $00
loc_22_DEA9:
	LDA #$20
	STA Music_RequestB
	JSR Bonus_QueueNextString
	INC $0680
	LDA $0440
	CMP #$0B
	BNE loc_22_DEC3
	LDA #$06
	STA $0440
	JMP loc_22_C9B7
loc_22_DEC3:
	RTS
	.res 316, $FF
