; Bank 14 ($0E), mapped at $C000-$DFFF
; ROM file offset $1C010

.segment "PRG14"

Blocks_B14:
	.byte $FC, $3B, $FF, $CC
	.res 46, $FF
	.byte $BC, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $DC, $EC
	.byte $EC, $EC, $FF, $FF, $FF, $FF, $FF, $29, $28, $2D, $29, $FF, $2B, $2D, $00, $14
	.res 46, $FF
	.byte $50, $40, $52, $42, $BC, $B0, $BE
	.res 38, $B2
	.byte $8C, $8E, $8C, $8E, $8C, $8E, $8C, $8E, $52, $52, $50, $40, $42, $AC, $AE, $98
	.byte $FF, $FF, $FF, $18, $02, $02
	.res 61, $FF
	.byte $FC, $3A, $FF, $CD
	.res 46, $FF
	.byte $BD, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $DD, $ED
	.byte $ED, $ED, $24, $28, $25, $FF, $28, $26, $28, $28, $27, $FF, $28, $28, $10, $15
	.res 46, $FF
	.byte $51, $41, $53, $43, $BD, $B1, $BF
	.res 38, $B3
	.byte $9C, $9E, $9C, $9E, $9C, $9E, $9C, $9E, $53, $53, $51, $41, $43, $AC, $AE, $99
	.byte $FF, $FF, $FF, $18, $12, $12
	.res 61, $FF
	.byte $FC, $FC, $FF, $CE
	.res 46, $FF
	.byte $BE, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $DE, $EE
	.byte $EE, $EE, $FF, $FF, $FF, $FF, $FF, $2D, $2D, $2D, $FF, $29, $28, $29, $01, $16
	.res 46, $FF
	.byte $70, $40, $72, $42, $E8, $B0, $EA
	.res 38, $B2
	.byte $8D, $8F, $8D, $8F, $8D, $8F, $8D, $8F, $72, $72, $70, $40, $42, $AD, $AF, $9A
	.byte $FF, $FF, $FF, $19, $03, $03
	.res 61, $FF
	.byte $FC, $FC, $FF, $CF
	.res 46, $FF
	.byte $BF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $DF, $EF
	.byte $EF, $EF, $28, $28, $FF, $24, $25, $28, $28, $28, $FF, $26, $28, $27, $11, $17
	.res 46, $FF
	.byte $71, $41, $73, $43, $E9, $B1, $EB
	.res 38, $B3
	.byte $9D, $9F, $9D, $9F, $9D, $9F, $9D, $9F, $73, $73, $71, $41, $43, $AD, $AF, $9B
	.byte $FF, $FF, $FF, $19, $13, $13
	.res 61, $FF
Tileset_LoadThresholds_Data1_11:
	.byte $32, $50, $AD, $C1, $32, $50, $AD, $C1
Level_InitByTileset_Table_12:
	LDY #$00
loc_14_C40A:
	LDA #$02
	JSR TileMem_SetAllScreensLow
	JSR TileMem_SetAllScreens
	CPY #$F0
	BNE loc_14_C40A
	LDY #$D0
loc_14_C418:
	LDA #$50
	JSR TileMem_SetAllScreens
	CPY #$F0
	BNE loc_14_C418
	JMP loc_62_9644
LevelGen_B14_Variable_Data1:
	.byte $00, $0F, $1E, $2D, $3C, $4B, $5A, $69
LevelGen_B14_Variable:
	LDA Temp_0E
	AND #$E0
	LSR A
	LSR A
	LSR A
	LSR A
	LSR A
	TAX
	LDA LevelGen_Param
	LSR A
	LSR A
	LSR A
	LSR A
	CLC
	ADC LevelGen_B14_Variable_Data1,X
	TAX
	DEX
	TXA
	JSR JumpTable_Dispatch
LevelGen_B14_Variable_Table:
	.word LevelGen_V00_B14
	.word LevelGen_V01_B14
	.word LevelGen_V02_B14
	.word LevelGen_V03_B14
	.word LevelGen_V04_B14
	.word $0000
	.word $0000
	.word $0000
	.word $0000
	.word $0000
	.word $0000
	.word $0000
	.word $0000
	.word $0000
	.word $0000
	.word $0000
	.word $0000
	.word $0000
	.word $0000
	.word $0000
	.word $0000
	.word $0000
	.word $0000
	.word $0000
	.word LevelGen_V17_B13
LevelGen_B14_Fixed:
	LDA Temp_0E
	AND #$E0
	LSR A
	CLC
	ADC LevelGen_Param
	TAX
	JSR JumpTable_Dispatch
LevelGen_B14_Fixed_Table:
	.word LevelGen_F00_B14
	.word LevelGen_F01_B14
	.word LevelGen_F02_B14
	.word LevelGen_F03_B14
Layout_B14_Ptrs:
Reset_Main_Data1 = * + 1
	.word LevelGen_F04_B14
	.word LevelGen_F04_B14
	.word LevelGen_F04_B14
	.word LevelGen_F04_B14
	.word LevelGen_F04_B14
	.word LevelGen_F04_B14
	.word LevelGen_F04_B14
	.word LevelGen_F0B_B14
	.word LevelGen_F04_B14
	.word LevelGen_F04_B14
	.word LevelGen_F04_B14
	.word LevelGen_F0F_B14
; Level generator F04 of bank 14, F05 of bank 14, F06 of bank 14, F07 of bank 14, F08 of bank 14, F09 of bank 14, F0A of bank 14, F0C of bank 14, F0D of bank 14, F0E of bank 14.
LevelGen_F04_B14:
	.byte $00, $00, $00, $00, $20, $00, $0C, $12, $06, $00, $03, $03, $01, $00, $00, $01
	.byte $0E, $01, $03, $00, $25, $03, $0A, $25, $06, $04, $27, $07, $00, $21, $07, $0E
	.byte $21, $0A, $00, $25, $0A, $0A, $25, $0B, $00, $00, $0B, $0E, $01, $FF, $00, $00
	.byte $00, $00, $20, $00, $0C, $12, $06, $00, $03, $03, $00, $03, $49, $01, $01, $4D
	.byte $02, $00, $4F, $03, $00, $4F, $04, $00, $45, $04, $0A, $45, $05, $00, $42, $05
	.byte $0D, $42, $06, $00, $40, $06, $0F, $40, $07, $04, $37, $0A, $00, $35, $0A, $0A
	.byte $35, $FF
LevelGen_F0F_B14:
	.byte $00, $00, $00, $00, $20, $01, $0C, $12, $06, $00, $03, $03, $01, $07, $5B, $01
	.byte $08, $5B, $02, $03, $02, $02, $05, $02, $02, $0A, $02, $02, $0C, $02, $03, $00
	.byte $16, $03, $09, $16, $07, $01, $02, $07, $03, $02, $07, $05, $02, $07, $0A, $02
	.byte $07, $0C, $02, $07, $0E, $02, $08, $00, $16, $08, $09, $16, $0C, $02, $02, $0C
	.byte $0D, $02, $01, $00, $00, $01, $0E, $01, $0C, $0B, $02, $0C, $04, $02, $0B, $00
	.byte $00, $0B, $0E, $01, $FF
LevelGen_F0B_B14:
	.byte $00, $00, $00, $00, $20, $00, $0C, $12, $06, $00, $03, $03, $29, $07, $A3, $FF
LevelGen_V00_B14:
	LDX #$00
	JMP loc_14_C57C
LevelGen_V01_B14:
	LDX #$01
	JMP loc_14_C57C
LevelGen_SharedData1:
	.byte $50, $C1, $51
LevelGen_V02_B14:
	LDX #$02
loc_14_C57C:
	LDA LevelGen_Param
	AND #$0F
	STA Temp_00
	LDY TileMem_Offset
loc_14_C586:
	LDA LevelGen_SharedData1,X
	STA (TileMem_Ptr),Y
	INY
	DEC Temp_00
	BPL loc_14_C586
	RTS
LevelGen_V04_B14:
	LDA LevelGen_Param
	AND #$0F
	TAX
	LDY TileMem_Offset
loc_14_C59A:
	LDA #$C0
	STA (TileMem_Ptr),Y
	TYA
	CLC
	ADC #$10
	TAY
	DEX
	BPL loc_14_C59A
	RTS
LevelGen_F00_B14:
	LDX #$00
	JMP loc_14_C5B6
LevelGen_SharedData2:
	.byte $81, $80, $83, $82, $80, $81, $82, $83
LevelGen_F01_B14:
	LDX #$04
loc_14_C5B6:
	LDY TileMem_Offset
loc_14_C5B9:
	LDA LevelGen_SharedData2,X
	STA (TileMem_Ptr),Y
	INY
	INX
	TXA
	AND #$01
	BNE loc_14_C5B9
	LDA TileMem_Offset
	CLC
	ADC #$10
	TAY
	TXA
	AND #$03
	BNE loc_14_C5B9
	RTS
LevelGen_F02_B14:
	LDY TileMem_Offset
	LDA #$BC
	STA (TileMem_Ptr),Y
	RTS
LevelGen_F03_B14_Data1:
	.byte $02, $44, $45, $45, $46, $02, $49, $4B, $4B, $4C
LevelGen_F03_B14:
	LDX #$00
loc_14_C5E6:
	LDY TileMem_Offset
	LDA #$04
	STA Temp_00
loc_14_C5ED:
	LDA LevelGen_F03_B14_Data1,X
	STA (TileMem_Ptr),Y
	INY
	INX
	DEC Temp_00
	BPL loc_14_C5ED
	LDA TileMem_Offset
	CLC
	ADC #$10
	STA TileMem_Offset
	CPX #$0A
	BNE loc_14_C5E6
	RTS
; Level generator F05 of bank 15, F06 of bank 21.
LevelGen_F05_B15:
	LDY TileMem_Offset
	LDA #$42
	STA (TileMem_Ptr),Y
	TYA
	CLC
	ADC #$10
	TAY
	LDA TileMem_Ptr+1
	ADC #$00
	STA TileMem_Ptr+1
	LDA #$42
	STA (TileMem_Ptr),Y
; Level generator V4A of bank 13, V4D of bank 13, V4A of bank 16, V4D of bank 16, V2B of bank 17, V0A of bank 21.
LevelGen_V4A_B13:
	RTS
; Level generator F0F of bank 13, F04 of bank 15, F0F of bank 16, F05 of bank 17, F0A of bank 18, F0B of bank 20, F00 of bank 21, F00 of bank 44, F01 of bank 45.
LevelGen_F0F_B13:
	LDY TileMem_Offset
	LDA #$43
	STA (TileMem_Ptr),Y
	TYA
	CLC
	ADC #$10
	TAY
	LDA TileMem_Ptr+1
	ADC #$00
	STA TileMem_Ptr+1
	LDA #$43
	STA (TileMem_Ptr),Y
	RTS
LevelGen_SharedData3:
	.byte $AD
LevelGen_SharedData4:
	.byte $AE, $B1, $B2, $AF, $B0, $B3, $B4, $BD, $BE
; Level generator V17 of bank 13, V18 of bank 13, V19 of bank 13, V18 of bank 14, V17 of bank 15, V18 of bank 15, V19 of bank 15, V17 of bank 16, V18 of bank 16, V19 of bank 16, V17 of bank 17, V18 of bank 17, V19 of bank 17, V17 of bank 18, V18 of bank 18, V19 of bank 18, V17 of bank 19, V18 of bank 19, V19 of bank 19, V17 of bank 20, V18 of bank 20, V19 of bank 20, V17 of bank 21, V18 of bank 21, V19 of bank 21, V17 of bank 23, V18 of bank 23, V19 of bank 23, V17 of bank 40, V18 of bank 40, V19 of bank 40, V17 of bank 44, V18 of bank 44, V19 of bank 44, V17 of bank 45, V18 of bank 45, V19 of bank 45.
LevelGen_V17_B13:
	LDA TileMem_Ptr
	STA Temp_00
	LDA TileMem_Ptr+1
	STA Temp_01
	LDA LevelGen_Param
	SEC
	SBC #$90
	AND #$F0
	LSR A
	LSR A
	LSR A
	TAX
	LDA LevelGen_Param
	AND #$0F
	STA Temp_02
	LDY TileMem_Offset
	LDA LevelGen_SharedData3,X
	STA (TileMem_Ptr),Y
	JSR TileMem_StepRight
	LDA LevelGen_SharedData4,X
	STA (TileMem_Ptr),Y
	JMP loc_14_C67A
loc_14_C66C:
	LDY TileMem_Offset
	LDA #$BA
	STA (TileMem_Ptr),Y
	JSR TileMem_StepRight
	LDA #$BB
	STA (TileMem_Ptr),Y
loc_14_C67A:
	LDA Temp_00
	STA TileMem_Ptr
	LDA Temp_01
	STA TileMem_Ptr+1
	LDA TileMem_Offset
	CLC
	ADC #$10
	STA TileMem_Offset
	LDA TileMem_Ptr+1
	ADC #$00
	STA TileMem_Ptr+1
	STA Temp_01
	DEC Temp_02
	BPL loc_14_C66C
	RTS
; Level generator V1A of bank 13, V1B of bank 13, V1A of bank 15, V1B of bank 15, V1A of bank 16, V1B of bank 16, V1A of bank 17, V1B of bank 17, V1A of bank 18, V1B of bank 18, V1A of bank 19, V1B of bank 19, V1A of bank 20, V1B of bank 20, V1A of bank 21, V1B of bank 21, V1A of bank 23, V1B of bank 23, V1A of bank 40, V1B of bank 40, V1A of bank 44, V1B of bank 44, V1A of bank 45, V1B of bank 45.
LevelGen_V1A_B13:
	LDA LevelGen_Param
	PHA
	SEC
	SBC #$C0
	AND #$F0
	LSR A
	LSR A
	LSR A
	TAX
	PLA
	AND #$0F
	STA Temp_02
loc_14_C6AA:
	LDA TileMem_Ptr
	STA Temp_00
	LDA TileMem_Ptr+1
	STA Temp_01
loc_14_C6B2:
	LDY TileMem_Offset
	LDA #$BA
	STA (TileMem_Ptr),Y
	JSR TileMem_StepRight
	LDA #$BB
	STA (TileMem_Ptr),Y
	LDA Temp_00
	STA TileMem_Ptr
	LDA Temp_01
	STA TileMem_Ptr+1
	LDA TileMem_Offset
	CLC
	ADC #$10
	STA TileMem_Offset
	LDA TileMem_Ptr+1
	ADC #$00
	STA TileMem_Ptr+1
	STA Temp_01
	DEC Temp_02
	BNE loc_14_C6B2
	LDY TileMem_Offset
	LDA LevelGen_SharedData3,X
	STA (TileMem_Ptr),Y
	JSR TileMem_StepRight
	LDA LevelGen_SharedData4,X
	STA (TileMem_Ptr),Y
	RTS
; Level generator V2C of bank 13, V2E of bank 15, V2C of bank 16, V2C of bank 17, V2C of bank 18, V2C of bank 19, V2C of bank 20, V2C of bank 21, V2C of bank 23, V2C of bank 40, V2C of bank 44, V2C of bank 45.
LevelGen_V2C_B13:
	LDA TileMem_Ptr
	STA Temp_00
	LDA TileMem_Ptr+1
	STA Temp_01
	LDX #$06
	LDA LevelGen_Param
	AND #$0F
	STA Temp_02
	LDY TileMem_Offset
	LDA (TileMem_Ptr),Y
	CMP LevelGen_SharedData3,X
	BEQ loc_14_C719
	LDA LevelGen_SharedData3,X
	STA (TileMem_Ptr),Y
	JSR TileMem_StepRight
	LDA LevelGen_SharedData4,X
	STA (TileMem_Ptr),Y
	JMP loc_14_C727
loc_14_C719:
	LDY TileMem_Offset
	LDA #$BA
	STA (TileMem_Ptr),Y
	JSR TileMem_StepRight
	LDA #$BB
	STA (TileMem_Ptr),Y
loc_14_C727:
	LDA Temp_00
	STA TileMem_Ptr
	LDA Temp_01
	STA TileMem_Ptr+1
	LDA TileMem_Offset
	CLC
	ADC #$10
	STA TileMem_Offset
	LDA TileMem_Ptr+1
	ADC #$00
	STA TileMem_Ptr+1
	STA Temp_01
	DEC Temp_02
	BNE loc_14_C719
	LDY TileMem_Offset
	LDA LevelGen_SharedData3,X
	STA (TileMem_Ptr),Y
	JSR TileMem_StepRight
	LDA LevelGen_SharedData4,X
	STA (TileMem_Ptr),Y
	RTS
; Level generator V49 of bank 13, V49 of bank 16, V2D of bank 18, V31 of bank 19, V31 of bank 40, V31 of bank 44, V31 of bank 45.
LevelGen_V49_B13:
	LDX #$08
	LDA LevelGen_Param
	AND #$0F
	STA Temp_02
	JMP loc_14_C6AA
LevelGen_SharedData5:
	.byte $B7, $B7, $B7
LevelGen_SharedData6:
	.byte $B5, $B6, $BF
; Level generator V1C of bank 13, V1D of bank 13, V1C of bank 15, V1D of bank 15, V1C of bank 16, V1D of bank 16, V1C of bank 17, V1D of bank 17, V1C of bank 18, V1D of bank 18, V1C of bank 19, V1D of bank 19, V1C of bank 20, V1D of bank 20, V1C of bank 21, V1D of bank 21, V1C of bank 23, V1D of bank 23, V1C of bank 40, V1D of bank 40, V1C of bank 44, V1D of bank 44, V1C of bank 45, V1D of bank 45.
LevelGen_V1C_B13:
	LDA LevelGen_Param
	SEC
	SBC #$E0
	LSR A
	LSR A
	LSR A
	LSR A
	TAX
loc_14_C772:
	LDA TileMem_Ptr
	STA Temp_00
	LDA TileMem_Ptr+1
	STA Temp_01
	LDA LevelGen_Param
	AND #$0F
	STA Temp_02
	LDY TileMem_Offset
	LDA LevelGen_SharedData5,X
	STA (TileMem_Ptr),Y
	JMP loc_14_C790
loc_14_C78C:
	LDA #$B8
	STA (TileMem_Ptr),Y
loc_14_C790:
	JSR TileMem_StepRight
	DEC Temp_02
	BPL loc_14_C78C
	LDA Temp_00
	STA TileMem_Ptr
	LDA Temp_01
	STA TileMem_Ptr+1
	LDA TileMem_Offset
	CLC
	ADC #$10
	STA TileMem_Offset
	TAY
	LDA TileMem_Ptr+1
	ADC #$00
	STA TileMem_Ptr+1
	STA Temp_01
	LDA LevelGen_Param
	AND #$0F
	STA Temp_02
	LDA LevelGen_SharedData6,X
	STA (TileMem_Ptr),Y
	JMP loc_14_C7C4
loc_14_C7C0:
	LDA #$B9
	STA (TileMem_Ptr),Y
loc_14_C7C4:
	JSR TileMem_StepRight
	DEC Temp_02
	BPL loc_14_C7C0
	RTS
; Level generator V1E of bank 13, V1F of bank 13, V1E of bank 15, V1F of bank 15, V1E of bank 16, V1F of bank 16, V1E of bank 17, V1F of bank 17, V1E of bank 18, V1F of bank 18, V1E of bank 19, V1F of bank 19, V1E of bank 20, V1F of bank 20, V1E of bank 21, V1F of bank 21, V1E of bank 23, V1F of bank 23, V1E of bank 40, V1F of bank 40, V1E of bank 44, V1F of bank 44, V1E of bank 45, V1F of bank 45.
LevelGen_V1E_B13:
	LDA TileMem_Ptr
	STA Temp_00
	LDA TileMem_Ptr+1
	STA Temp_01
	LDA LevelGen_Param
	SEC
	SBC #$10
	LSR A
	LSR A
	LSR A
	LSR A
	TAX
	LDA LevelGen_Param
	AND #$0F
	STA Temp_02
	LDY TileMem_Offset
loc_14_C7E9:
	LDA #$B8
	STA (TileMem_Ptr),Y
	JSR TileMem_StepRight
	DEC Temp_02
	BNE loc_14_C7E9
	LDA LevelGen_SharedData5,X
	STA (TileMem_Ptr),Y
	LDA Temp_00
	STA TileMem_Ptr
	LDA Temp_01
	STA TileMem_Ptr+1
	LDA TileMem_Offset
	CLC
	ADC #$10
	STA TileMem_Offset
	TAY
	LDA TileMem_Ptr+1
	ADC #$00
	STA TileMem_Ptr+1
	STA Temp_01
	LDA LevelGen_Param
	AND #$0F
	STA Temp_02
loc_14_C81A:
	LDA #$B9
	STA (TileMem_Ptr),Y
	JSR TileMem_StepRight
	DEC Temp_02
	BNE loc_14_C81A
	LDA LevelGen_SharedData6,X
	STA (TileMem_Ptr),Y
	RTS
; Level generator V2E of bank 18, V32 of bank 19, V3A of bank 20, V32 of bank 40, V32 of bank 44, V32 of bank 45.
LevelGen_V2E_B18:
	LDX #$02
	JMP loc_14_C772
LevelGen_V03_B14:
	LDA LevelGen_Param
	AND #$0F
	STA Temp_02
	LDY TileMem_Offset
loc_14_C83A:
	LDX #$41
	JSR LevelGen_SharedSub3
	CMP #$00
	BNE loc_14_C845
	LDX #$40
loc_14_C845:
	TXA
	STA (TileMem_Ptr),Y
	INC Temp_0F
	JSR TileMem_StepRight
	DEC Temp_02
	BPL loc_14_C83A
	RTS
LevelGen_F29_B13_Data1:
	.byte $81, $82, $F0, $8A, $8B, $F0, $8A, $8B, $37, $86, $87, $55, $86, $87, $7C, $A0
	.byte $A1, $F0, $8A, $8B, $3A, $8B, $8C, $A9
LevelGen_F29_B13_Data2:
	.byte $01, $03, $04, $05, $07, $09, $0C, $0E, $0F
LevelGen_F29_B13_Data3:
	.byte $00, $03, $06, $09, $0C, $0F, $12, $03, $15
; Level generator F29 of bank 13, F29 of bank 15, F29 of bank 16, F29 of bank 17, F29 of bank 18, F29 of bank 19, F29 of bank 20, F29 of bank 21, F29 of bank 23, F29 of bank 40, F29 of bank 44, F29 of bank 45.
LevelGen_F29_B13:
	LDA $1E
	CMP #$04
	BEQ loc_14_C8D4
	CMP #$03
	BEQ loc_14_C8D4
	LDA TileMem_Ptr
	STA Temp_00
	LDA TileMem_Ptr+1
	STA Temp_01
	LDY TileMem_Offset
	LDX #$08
loc_14_C893:
	LDA LevelGen_F29_B13_Data2,X
	CMP Level_Tileset
	BEQ loc_14_C89E
	DEX
	BPL loc_14_C893
loc_14_C89E:
	LDA LevelGen_F29_B13_Data3,X
	TAX
	LDA LevelGen_F29_B13_Data1,X
	STA (TileMem_Ptr),Y
	JSR TileMem_StepDown
	INX
	LDA #$07
	STA Temp_02
loc_14_C8AF:
	LDA LevelGen_F29_B13_Data1,X
	STA (TileMem_Ptr),Y
	JSR TileMem_StepDown
	DEC Temp_02
	BNE loc_14_C8AF
	INX
	LDA LevelGen_F29_B13_Data1,X
	STA (TileMem_Ptr),Y
	LDA Temp_00
	STA TileMem_Ptr
	LDA Temp_01
	STA TileMem_Ptr+1
	LDY TileMem_Offset
	LDA Temp_00
	STA TileMem_Ptr
	LDA Temp_01
	STA TileMem_Ptr+1
loc_14_C8D4:
	RTS
LevelGen_SharedData7:
	.byte $60, $61, $62, $64, $65, $66, $68, $69, $6A, $6C, $6D, $6E, $6F, $70, $44, $45
	.byte $03, $2F, $30, $31, $73, $74, $75, $46, $F2, $65, $65, $65, $65, $65, $66, $6B
	.byte $6B, $6B, $6B, $6D, $6E, $6F, $70, $44, $45, $03, $2E, $2E, $2E, $65, $65, $65
	.byte $46, $F2, $FE
; Level generator F47 of bank 13, F0B of bank 15, F47 of bank 16, F2A of bank 17, F2B of bank 18, F2A of bank 20, F0B of bank 21, V07 of bank 40, V07 of bank 44, V07 of bank 45.
LevelGen_F47_B13:
	LDX #$32
	BNE loc_14_C91C
; Level generator F10 of bank 13, F11 of bank 13, F12 of bank 13, F13 of bank 13, F14 of bank 13, F15 of bank 13, F16 of bank 13, F17 of bank 13, F18 of bank 13, F19 of bank 13, F1A of bank 13, F1B of bank 13, F1C of bank 13, F1D of bank 13, F1E of bank 13, F1F of bank 13, F20 of bank 13, F21 of bank 13, F22 of bank 13, F23 of bank 13, F24 of bank 13, F25 of bank 13, F26 of bank 13, F27 of bank 13, F28 of bank 13, F10 of bank 15, F11 of bank 15, F12 of bank 15, F13 of bank 15, F14 of bank 15, F15 of bank 15, F16 of bank 15, F17 of bank 15, F18 of bank 15, F19 of bank 15, F1A of bank 15, F1B of bank 15, F1C of bank 15, F1D of bank 15, F1E of bank 15, F1F of bank 15, F20 of bank 15, F21 of bank 15, F22 of bank 15, F23 of bank 15, F24 of bank 15, F25 of bank 15, F26 of bank 15, F27 of bank 15, F28 of bank 15, F10 of bank 16, F11 of bank 16, F12 of bank 16, F13 of bank 16, F14 of bank 16, F15 of bank 16, F16 of bank 16, F17 of bank 16, F18 of bank 16, F19 of bank 16, F1A of bank 16, F1B of bank 16, F1C of bank 16, F1D of bank 16, F1E of bank 16, F1F of bank 16, F20 of bank 16, F21 of bank 16, F22 of bank 16, F23 of bank 16, F24 of bank 16, F25 of bank 16, F26 of bank 16, F27 of bank 16, F28 of bank 16, F10 of bank 17, F11 of bank 17, F12 of bank 17, F13 of bank 17, F14 of bank 17, F15 of bank 17, F16 of bank 17, F17 of bank 17, F18 of bank 17, F19 of bank 17, F1A of bank 17, F1B of bank 17, F1C of bank 17, F1D of bank 17, F1E of bank 17, F1F of bank 17, F20 of bank 17, F21 of bank 17, F22 of bank 17, F23 of bank 17, F24 of bank 17, F25 of bank 17, F26 of bank 17, F27 of bank 17, F28 of bank 17, F10 of bank 18, F11 of bank 18, F12 of bank 18, F13 of bank 18, F14 of bank 18, F15 of bank 18, F16 of bank 18, F17 of bank 18, F18 of bank 18, F19 of bank 18, F1A of bank 18, F1B of bank 18, F1C of bank 18, F1D of bank 18, F1E of bank 18, F1F of bank 18, F20 of bank 18, F21 of bank 18, F22 of bank 18, F23 of bank 18, F24 of bank 18, F25 of bank 18, F26 of bank 18, F27 of bank 18, F28 of bank 18, F10 of bank 19, F11 of bank 19, F12 of bank 19, F13 of bank 19, F14 of bank 19, F15 of bank 19, F16 of bank 19, F17 of bank 19, F18 of bank 19, F19 of bank 19, F1A of bank 19, F1B of bank 19, F1C of bank 19, F1D of bank 19, F1E of bank 19, F1F of bank 19, F20 of bank 19, F21 of bank 19, F22 of bank 19, F23 of bank 19, F24 of bank 19, F25 of bank 19, F26 of bank 19, F27 of bank 19, F28 of bank 19, F10 of bank 20, F11 of bank 20, F12 of bank 20, F13 of bank 20, F14 of bank 20, F15 of bank 20, F16 of bank 20, F17 of bank 20, F18 of bank 20, F19 of bank 20, F1A of bank 20, F1B of bank 20, F1C of bank 20, F1D of bank 20, F1E of bank 20, F1F of bank 20, F20 of bank 20, F21 of bank 20, F22 of bank 20, F23 of bank 20, F24 of bank 20, F25 of bank 20, F26 of bank 20, F27 of bank 20, F28 of bank 20, F10 of bank 21, F11 of bank 21, F12 of bank 21, F13 of bank 21, F14 of bank 21, F15 of bank 21, F16 of bank 21, F17 of bank 21, F18 of bank 21, F19 of bank 21, F1A of bank 21, F1B of bank 21, F1C of bank 21, F1D of bank 21, F1E of bank 21, F1F of bank 21, F20 of bank 21, F21 of bank 21, F22 of bank 21, F23 of bank 21, F24 of bank 21, F25 of bank 21, F26 of bank 21, F27 of bank 21, F28 of bank 21, F10 of bank 23, F11 of bank 23, F12 of bank 23, F13 of bank 23, F14 of bank 23, F15 of bank 23, F16 of bank 23, F17 of bank 23, F18 of bank 23, F19 of bank 23, F1A of bank 23, F1B of bank 23, F1C of bank 23, F1D of bank 23, F1E of bank 23, F1F of bank 23, F20 of bank 23, F21 of bank 23, F22 of bank 23, F23 of bank 23, F24 of bank 23, F25 of bank 23, F26 of bank 23, F27 of bank 23, F28 of bank 23, F10 of bank 40, F11 of bank 40, F12 of bank 40, F13 of bank 40, F14 of bank 40, F15 of bank 40, F16 of bank 40, F17 of bank 40, F18 of bank 40, F19 of bank 40, F1A of bank 40, F1B of bank 40, F1C of bank 40, F1D of bank 40, F1E of bank 40, F1F of bank 40, F20 of bank 40, F21 of bank 40, F22 of bank 40, F23 of bank 40, F24 of bank 40, F25 of bank 40, F26 of bank 40, F27 of bank 40, F28 of bank 40, F10 of bank 44, F11 of bank 44, F12 of bank 44, F13 of bank 44, F14 of bank 44, F15 of bank 44, F16 of bank 44, F17 of bank 44, F18 of bank 44, F19 of bank 44, F1A of bank 44, F1B of bank 44, F1C of bank 44, F1D of bank 44, F1E of bank 44, F1F of bank 44, F20 of bank 44, F21 of bank 44, F22 of bank 44, F23 of bank 44, F24 of bank 44, F25 of bank 44, F26 of bank 44, F27 of bank 44, F28 of bank 44, F10 of bank 45, F11 of bank 45, F12 of bank 45, F13 of bank 45, F14 of bank 45, F15 of bank 45, F16 of bank 45, F17 of bank 45, F18 of bank 45, F19 of bank 45, F1A of bank 45, F1B of bank 45, F1C of bank 45, F1D of bank 45, F1E of bank 45, F1F of bank 45, F20 of bank 45, F21 of bank 45, F22 of bank 45, F23 of bank 45, F24 of bank 45, F25 of bank 45, F26 of bank 45, F27 of bank 45, F28 of bank 45.
LevelGen_F10_B13:
	TXA
	SEC
	SBC #$10
	TAX
	LDA $1E
	CMP #$03
	BNE loc_14_C91C
	TXA
	CLC
	ADC #$19
	TAX
loc_14_C91C:
	LDY TileMem_Offset
	CPX #$0B
	BEQ loc_14_C927
	CPX #$0F
	BNE loc_14_C937
loc_14_C927:
	JSR LevelGen_SharedSub3
	CMP #$00
	BEQ loc_14_C937
	LDA #$5F
	CPX #$0B
	BEQ loc_14_C948
	JMP loc_14_C95D
loc_14_C937:
	CPX #$0D
	BEQ loc_14_C93F
	CPX #$17
	BNE loc_14_C945
loc_14_C93F:
	LDA $1E
	CMP #$04
	BEQ loc_14_C95D
loc_14_C945:
	LDA LevelGen_SharedData7,X
loc_14_C948:
	STA (TileMem_Ptr),Y
	CMP #$70
	BNE loc_14_C95D
	TYA
	SEC
	SBC #$10
	TAY
	LDA TileMem_Ptr+1
	SBC #$00
	STA TileMem_Ptr+1
	LDA #$C1
	STA (TileMem_Ptr),Y
loc_14_C95D:
	RTS
; Level generator F0E of bank 13, F0A of bank 15, F0E of bank 16, F0B of bank 17, F0F of bank 18, F0A of bank 19, F0F of bank 20, F0A of bank 21, F35 of bank 23, F0A of bank 40, F0A of bank 44, F0A of bank 45.
LevelGen_F0E_B13:
	LDX #$02
	BNE loc_14_C968
; Level generator F0D of bank 13, F09 of bank 15, F0D of bank 16, F0A of bank 17, F0E of bank 18, F09 of bank 19, F0E of bank 20, F09 of bank 21, F34 of bank 23, F09 of bank 40, F09 of bank 44, F09 of bank 45.
LevelGen_F0D_B13:
	LDX #$01
	BNE loc_14_C968
; Level generator F0C of bank 13, F08 of bank 15, F0C of bank 16, F09 of bank 17, F0B of bank 18, F08 of bank 19, F0D of bank 20, F08 of bank 21, F33 of bank 23, F08 of bank 40, F08 of bank 44, F08 of bank 45.
LevelGen_F0C_B13:
	LDX #$00
loc_14_C968:
	LDA a:$001E
	CMP #$03
	BEQ loc_14_C978
	CMP #$04
	BEQ loc_14_C978
	LDA Player_Cards,X
	BEQ loc_14_C97C
loc_14_C978:
	LDA #$41
	BNE loc_14_C988
loc_14_C97C:
	TXA
	STA Temp_00
	LDY Level_Tileset
	LDA Tileset_PropB,Y
	CLC
	ADC Temp_00
loc_14_C988:
	LDY TileMem_Offset
	STA (TileMem_Ptr),Y
	RTS
; Level generator V51 of bank 13, V32 of bank 15, V51 of bank 16, V3B of bank 17, V3C of bank 18, V34 of bank 19, V3B of bank 20, V40 of bank 21, V3A of bank 23, V34 of bank 40, V3D of bank 44, V34 of bank 45.
LevelGen_V51_B13:
	LDA $7957
	BEQ loc_14_C999
	LDA $1E
	CMP #$04
	BNE loc_14_C9B8
loc_14_C999:
	LDA LevelGen_Param
	AND #$0F
	CLC
	ADC #$01
	JSR LevelGen_SharedSub1
	LDX #$08
	JMP loc_14_C9CD
LevelGen_SharedSub1:
	CLC
	ADC $04BD
	STA $04BD
	LDA $04BE
	ADC #$00
	STA $04BE
loc_14_C9B8:
	RTS
LevelGen_SharedData8:
	.byte $67, $63, $6B, $79, $BC, $2E, $72, $40, $01
; Level generator V0F of bank 13, V10 of bank 13, V11 of bank 13, V12 of bank 13, V13 of bank 13, V14 of bank 13, V15 of bank 13, V16 of bank 13, V0F of bank 15, V10 of bank 15, V11 of bank 15, V12 of bank 15, V13 of bank 15, V14 of bank 15, V15 of bank 15, V16 of bank 15, V0F of bank 16, V10 of bank 16, V11 of bank 16, V12 of bank 16, V13 of bank 16, V14 of bank 16, V15 of bank 16, V16 of bank 16, V0F of bank 17, V10 of bank 17, V11 of bank 17, V12 of bank 17, V13 of bank 17, V14 of bank 17, V15 of bank 17, V16 of bank 17, V0F of bank 18, V10 of bank 18, V11 of bank 18, V12 of bank 18, V13 of bank 18, V14 of bank 18, V15 of bank 18, V16 of bank 18, V0F of bank 19, V10 of bank 19, V11 of bank 19, V12 of bank 19, V13 of bank 19, V14 of bank 19, V15 of bank 19, V16 of bank 19, V0F of bank 20, V10 of bank 20, V11 of bank 20, V12 of bank 20, V13 of bank 20, V14 of bank 20, V15 of bank 20, V16 of bank 20, V0F of bank 21, V10 of bank 21, V11 of bank 21, V12 of bank 21, V13 of bank 21, V14 of bank 21, V15 of bank 21, V16 of bank 21, V0F of bank 23, V10 of bank 23, V11 of bank 23, V12 of bank 23, V13 of bank 23, V14 of bank 23, V15 of bank 23, V16 of bank 23, V0F of bank 40, V10 of bank 40, V11 of bank 40, V12 of bank 40, V13 of bank 40, V14 of bank 40, V15 of bank 40, V16 of bank 40, V0F of bank 44, V10 of bank 44, V11 of bank 44, V12 of bank 44, V13 of bank 44, V14 of bank 44, V15 of bank 44, V16 of bank 44, V0F of bank 45, V10 of bank 45, V11 of bank 45, V12 of bank 45, V13 of bank 45, V14 of bank 45, V15 of bank 45, V16 of bank 45.
LevelGen_V0F_B13:
	LDA LevelGen_Param
	SEC
	SBC #$10
	LSR A
	LSR A
	LSR A
	LSR A
	TAX
loc_14_C9CD:
	LDA LevelGen_Param
	AND #$0F
	STA Temp_02
	LDY TileMem_Offset
loc_14_C9D7:
	CPX #$07
	BNE loc_14_C9E8
	LDA $1E
	CMP #$04
	BEQ loc_14_C9F9
	JSR LevelGen_SharedSub3
	CMP #$00
	BNE loc_14_C9F9
loc_14_C9E8:
	CPX #$06
	BNE loc_14_C9F4
	LDA $1E
	CMP #$03
	BNE loc_14_C9F4
	LDX #$01
loc_14_C9F4:
	LDA LevelGen_SharedData8,X
	STA (TileMem_Ptr),Y
loc_14_C9F9:
	JSR TileMem_StepRight
	DEC Temp_02
	BPL loc_14_C9D7
	RTS
LevelGen_SharedData9:
	.byte $80, $90, $91, $80, $80, $90, $93, $95, $90, $91, $94, $92, $93, $98, $95, $94
	.byte $98, $98, $98, $95, $FF, $80, $90, $91, $80, $80, $94, $92, $91, $90, $93, $98
	.byte $95, $FF, $80, $80, $90, $91, $80, $80, $80, $80, $94, $92, $91, $80, $80, $80
	.byte $94, $98, $95, $80, $80, $90, $93, $98, $95, $80, $90, $93, $98, $98, $95, $80
	.byte $94, $98, $98, $98, $95, $80, $94, $98, $98, $98, $92, $91, $94, $98, $98, $98
	.byte $98, $95, $FF
LevelGen_SharedData10:
	.byte $04, $03, $05
; Level generator F2A of bank 13, F00 of bank 15, F2A of bank 16.
LevelGen_F2A_B13:
	LDX #$00
	LDY #$00
	JMP loc_14_CA69
; Level generator F2B of bank 13, F01 of bank 15, F2B of bank 16.
LevelGen_F2B_B13:
	LDX #$15
	LDY #$01
	JMP loc_14_CA69
; Level generator F2C of bank 13, F02 of bank 15, F2C of bank 16.
LevelGen_F2C_B13:
	LDX #$22
	LDY #$02
loc_14_CA69:
	LDA TileMem_Ptr
	STA Temp_00
	LDA TileMem_Ptr+1
	STA Temp_01
	STY Temp_0C
loc_14_CA73:
	LDY Temp_0C
	LDA LevelGen_SharedData10,Y
	STA Temp_02
	LDY TileMem_Offset
loc_14_CA7D:
	LDA LevelGen_SharedData9,X
	CMP #$80
	BEQ loc_14_CAB4
	STA Temp_03
	CMP #$92
	BEQ loc_14_CAB0
	CMP #$93
	BEQ loc_14_CAB0
	LDA (TileMem_Ptr),Y
	CMP #$90
	BCC loc_14_CAB0
	CMP #$9F
	BCS loc_14_CAB0
	CMP Temp_03
	BEQ loc_14_CAB4
	LDA Temp_03
	CMP #$94
	BCS loc_14_CAAC
	LDA Temp_03
	CLC
	ADC #$02
	STA Temp_03
	JMP loc_14_CAB0
loc_14_CAAC:
	LDA #$98
	STA Temp_03
loc_14_CAB0:
	LDA Temp_03
	STA (TileMem_Ptr),Y
loc_14_CAB4:
	JSR TileMem_StepRight
	INX
	DEC Temp_02
	BPL loc_14_CA7D
	LDA Temp_00
	STA TileMem_Ptr
	LDA Temp_01
	STA TileMem_Ptr+1
	LDA TileMem_Offset
	CLC
	ADC #$10
	STA TileMem_Offset
	LDA TileMem_Ptr+1
	ADC #$00
	STA TileMem_Ptr+1
	STA Temp_01
	LDA LevelGen_SharedData9,X
	CMP #$FF
	BNE loc_14_CA73
	RTS
LevelGen_V07_B17_Data1:
	.byte $C8, $09
; Level generator V07 of bank 17, V33 of bank 21.
LevelGen_V07_B17:
	JSR LevelGen_SharedSub2
loc_14_CAE2:
	LDA LevelGen_V07_B17_Data1,X
	STA (TileMem_Ptr),Y
	JSR TileMem_StepRight
	DEC Temp_02
	BPL loc_14_CAE2
	RTS
LevelGen_V08_B17_Data1:
	.byte $C9, $0A
; Level generator V08 of bank 17, V34 of bank 21.
LevelGen_V08_B17:
	JSR LevelGen_SharedSub2
loc_14_CAF4:
	LDA LevelGen_V08_B17_Data1,X
	STA (TileMem_Ptr),Y
	TYA
	CLC
	ADC #$10
	TAY
	LDA TileMem_Ptr+1
	ADC #$00
	STA TileMem_Ptr+1
	DEC Temp_02
	BPL loc_14_CAF4
	RTS
LevelGen_V09_B17_Data1:
	.byte $CA, $0B
; Level generator V09 of bank 17, V35 of bank 21.
LevelGen_V09_B17:
	JSR LevelGen_SharedSub2
loc_14_CB0E:
	LDA LevelGen_V09_B17_Data1,X
	STA (TileMem_Ptr),Y
	TYA
	CLC
	ADC #$10
	TAY
	STA TileMem_Offset
	LDA TileMem_Ptr+1
	ADC #$00
	STA TileMem_Ptr+1
	JSR TileMem_StepRight
	DEC Temp_02
	BPL loc_14_CB0E
	RTS
LevelGen_V0A_B17_Data1:
	.byte $CB, $0C
; Level generator V0A of bank 17, V36 of bank 21.
LevelGen_V0A_B17:
	JSR LevelGen_SharedSub2
loc_14_CB2E:
	LDA LevelGen_V0A_B17_Data1,X
	STA (TileMem_Ptr),Y
	TYA
	SEC
	SBC #$10
	TAY
	STA TileMem_Offset
	LDA TileMem_Ptr+1
	SBC #$00
	STA TileMem_Ptr+1
	JSR TileMem_StepRight
	DEC Temp_02
	BPL loc_14_CB2E
	RTS
LevelGen_V0C_B17_Data1:
	.byte $CC, $0D
LevelGen_V0C_B17_Data2:
	.byte $CD, $0E
; Level generator V0C of bank 17, V37 of bank 21.
LevelGen_V0C_B17:
	JSR LevelGen_SharedSub2
loc_14_CB50:
	LDA LevelGen_V0C_B17_Data1,X
	STA (TileMem_Ptr),Y
	TYA
	CLC
	ADC #$10
	TAY
	LDA TileMem_Ptr+1
	ADC #$00
	STA TileMem_Ptr+1
	LDA LevelGen_V0C_B17_Data2,X
	STA (TileMem_Ptr),Y
	TYA
	CLC
	ADC #$10
	TAY
	LDA TileMem_Ptr+1
	ADC #$00
	STA TileMem_Ptr+1
	STY TileMem_Offset
	JSR TileMem_StepRight
	DEC Temp_02
	BPL loc_14_CB50
	RTS
LevelGen_V0D_B17_Data1:
	.byte $CE, $0F
LevelGen_V0D_B17_Data2:
	.byte $CF, $10
; Level generator V0D of bank 17, V38 of bank 21.
LevelGen_V0D_B17:
	JSR LevelGen_SharedSub2
loc_14_CB82:
	LDA LevelGen_V0D_B17_Data1,X
	STA (TileMem_Ptr),Y
	TYA
	CLC
	ADC #$10
	TAY
	LDA TileMem_Ptr+1
	ADC #$00
	STA TileMem_Ptr+1
	LDA LevelGen_V0D_B17_Data2,X
	STA (TileMem_Ptr),Y
	TYA
	CLC
	ADC #$10
	TAY
	LDA TileMem_Ptr+1
	ADC #$00
	STA TileMem_Ptr+1
	DEY
	TYA
	AND #$0F
	CMP #$0F
	BNE loc_14_CBBE
	LDA TileMem_Ptr
	SEC
	SBC #$B0
	STA TileMem_Ptr
	LDA TileMem_Ptr+1
	SBC #$01
	STA TileMem_Ptr+1
	INY
	TYA
	AND #$F0
	ORA #$0F
	TAY
loc_14_CBBE:
	DEC Temp_02
	BPL loc_14_CB82
	RTS
LevelGen_SharedSub2:
	LDA LevelGen_Param
	AND #$0F
	STA Temp_02
	LDY TileMem_Offset
	LDX #$00
	LDA Level_Tileset
	CMP #$02
	BNE loc_14_CBD8
	LDX #$01
loc_14_CBD8:
	RTS
LevelGen_SharedData11:
	.byte $94, $95, $C4, $C5, $DA, $DB
LevelGen_V04_B45:
	LDX #$04
	BNE loc_14_CBE9
LevelGen_V4E_B16:
	LDX #$02
	BNE loc_14_CBE9
; Level generator V4E of bank 13, V33 of bank 19, V30 of bank 21, V33 of bank 40, V33 of bank 44.
LevelGen_V4E_B13:
	LDX #$00
loc_14_CBE9:
	LDY #$00
	LDA (Level_LayoutPtr),Y
	STA Temp_02
	LDA Level_LayoutPtr
	CLC
	ADC #$01
	STA Level_LayoutPtr
	LDA Level_LayoutPtr+1
	ADC #$00
	STA Level_LayoutPtr+1
	LDA TileMem_Ptr
	STA Temp_00
	LDA TileMem_Ptr+1
	STA Temp_01
	LDA LevelGen_Param
	AND #$0F
	STA Temp_03
loc_14_CC0B:
	LDY TileMem_Offset
	LDA Temp_02
	STA Temp_04
loc_14_CC12:
	LDA LevelGen_SharedData11,X
	STA (TileMem_Ptr),Y
	JSR TileMem_StepRight
	DEC Temp_04
	LDA Temp_04
	CMP #$FF
	BNE loc_14_CC12
	LDA Temp_00
	STA TileMem_Ptr
	LDA Temp_01
	STA TileMem_Ptr+1
	LDA TileMem_Offset
	CLC
	ADC #$10
	STA TileMem_Offset
	LDA TileMem_Ptr+1
	ADC #$00
	STA TileMem_Ptr+1
	STA Temp_01
	TXA
	ORA #$01
	TAX
	DEC Temp_03
	BPL loc_14_CC0B
	RTS
LevelGen_V00_B21:
	LDX #$00
	BEQ loc_14_CC56
LevelGen_SharedData12:
	.byte $84, $81
LevelGen_SharedData13:
	.byte $86, $82
LevelGen_SharedData14:
	.byte $87, $83
LevelGen_SharedData15:
	.byte $92, $8F
LevelGen_SharedData16:
	.byte $91, $8D
LevelGen_SharedData17:
	.byte $8B, $8C
LevelGen_V01_B21:
	LDX #$01
loc_14_CC56:
	STX Temp_02
	LDA TileMem_Ptr
	STA Temp_00
	LDA TileMem_Ptr+1
	STA Temp_01
	LDA LevelGen_Param
	AND #$0F
	STA Temp_03
	LDY TileMem_Offset
loc_14_CC6A:
	LDX Temp_02
	LDA LevelGen_SharedData12,X
	STA (TileMem_Ptr),Y
loc_14_CC71:
	TYA
	CLC
	ADC #$10
	TAY
	LDA TileMem_Ptr+1
	ADC #$00
	STA TileMem_Ptr+1
	LDA (TileMem_Ptr),Y
	CMP LevelGen_SharedData17,X
	BNE loc_14_CC8B
	LDA LevelGen_SharedData13,X
	STA (TileMem_Ptr),Y
	JMP loc_14_CC71
loc_14_CC8B:
	TYA
	SEC
	SBC #$10
	TAY
	LDA TileMem_Ptr+1
	SBC #$00
	STA TileMem_Ptr+1
	LDA LevelGen_SharedData14,X
	STA (TileMem_Ptr),Y
	LDA Temp_00
	STA TileMem_Ptr
	LDA Temp_01
	STA TileMem_Ptr+1
	LDY TileMem_Offset
	INY
	TYA
	AND #$0F
	BNE loc_14_CCC3
	LDA TileMem_Ptr
	CLC
	ADC #$B0
	STA TileMem_Ptr
	STA Temp_00
	LDA TileMem_Ptr+1
	ADC #$01
	STA TileMem_Ptr+1
	STA Temp_01
	LDA TileMem_Offset
	AND #$F0
	TAY
loc_14_CCC3:
	STY TileMem_Offset
	LDA LevelGen_SharedData15,X
	STA (TileMem_Ptr),Y
loc_14_CCCB:
	TYA
	CLC
	ADC #$10
	TAY
	LDA TileMem_Ptr+1
	ADC #$00
	STA TileMem_Ptr+1
	LDA (TileMem_Ptr),Y
	CMP LevelGen_SharedData17,X
	BNE loc_14_CCE5
	LDA LevelGen_SharedData16,X
	STA (TileMem_Ptr),Y
	JMP loc_14_CCCB
loc_14_CCE5:
	DEC Temp_03
	BMI loc_14_CD1C
	LDA Temp_00
	STA TileMem_Ptr
	LDA Temp_01
	STA TileMem_Ptr+1
	LDX #$02
	LDY TileMem_Offset
loc_14_CCF6:
	INY
	TYA
	AND #$0F
	BNE loc_14_CD13
	LDA TileMem_Ptr
	CLC
	ADC #$B0
	STA TileMem_Ptr
	STA Temp_00
	LDA TileMem_Ptr+1
	ADC #$01
	STA TileMem_Ptr+1
	STA Temp_01
	LDA TileMem_Offset
	AND #$F0
	TAY
loc_14_CD13:
	DEX
	BPL loc_14_CCF6
	STY TileMem_Offset
	JMP loc_14_CC6A
loc_14_CD1C:
	RTS
LevelGen_V02_B21:
LevelGen_F03_B44_Data1 = * + 1
	LDA TileMem_Ptr
	STA Temp_00
	LDA TileMem_Ptr+1
	STA Temp_01
	LDY TileMem_Offset
	LDA LevelGen_Param
	AND #$0F
	TAX
loc_14_CD2E:
	LDA #$AA
	STA (TileMem_Ptr),Y
	JSR TileMem_StepRight
	DEX
	BPL loc_14_CD2E
	LDA Temp_00
	STA TileMem_Ptr
	LDA Temp_01
	STA TileMem_Ptr+1
	LDA TileMem_Offset
	CLC
	ADC #$10
	STA TileMem_Offset
	TAY
	LDA TileMem_Ptr+1
	ADC #$00
	STA TileMem_Ptr+1
	LDA LevelGen_Param
	AND #$0F
	TAX
	LDA #$90
	STA (TileMem_Ptr),Y
	JMP loc_14_CD61
loc_14_CD5D:
	LDA #$8E
	STA (TileMem_Ptr),Y
loc_14_CD61:
	JSR TileMem_StepRight
	DEX
	BPL loc_14_CD5D
	RTS
; Level generator V20 of bank 13, V20 of bank 15, V20 of bank 16, V20 of bank 17, V20 of bank 18, V20 of bank 19, V20 of bank 20, V20 of bank 21, V20 of bank 23, V20 of bank 40, V20 of bank 44, V20 of bank 45.
LevelGen_V20_B13:
	LDA LevelGen_Param
	AND #$0F
	TAX
	LDY TileMem_Offset
	LDA #$76
	STA (TileMem_Ptr),Y
	TYA
	CLC
	ADC #$10
	TAY
	LDA TileMem_Ptr+1
	ADC #$00
	STA TileMem_Ptr+1
	DEX
	BMI loc_14_CDA7
	LDA #$77
	STA (TileMem_Ptr),Y
	TYA
	CLC
	ADC #$10
	TAY
	LDA TileMem_Ptr+1
	ADC #$00
	STA TileMem_Ptr+1
	DEX
	BMI loc_14_CDA7
loc_14_CD95:
	LDA #$78
	STA (TileMem_Ptr),Y
	TYA
	CLC
	ADC #$10
	TAY
	LDA TileMem_Ptr+1
	ADC #$00
	STA TileMem_Ptr+1
	DEX
	BPL loc_14_CD95
loc_14_CDA7:
	RTS
LevelGen_V21_B13_Data1:
	.byte $04, $05
LevelGen_V21_B13_Data2:
	.byte $F1, $C1
; Level generator V21 of bank 13, V22 of bank 13, V21 of bank 15, V22 of bank 15, V21 of bank 16, V22 of bank 16, V21 of bank 17, V22 of bank 17, V21 of bank 18, V22 of bank 18, V21 of bank 19, V22 of bank 19, V21 of bank 20, V22 of bank 20, V21 of bank 21, V22 of bank 21, V21 of bank 23, V22 of bank 23, V21 of bank 40, V22 of bank 40, V21 of bank 44, V22 of bank 44, V21 of bank 45, V22 of bank 45.
LevelGen_V21_B13:
	LDA TileMem_Ptr
	STA Temp_00
	LDA TileMem_Ptr+1
	STA Temp_01
	LDA LevelGen_Param
	PHA
	SEC
	SBC #$40
	LSR A
	LSR A
	LSR A
	LSR A
	TAX
	PLA
	AND #$0F
	STA Temp_02
	STA Temp_03
	LDY TileMem_Offset
loc_14_CDCA:
	LDA LevelGen_V21_B13_Data1,X
LevelGen_F03_B44_Data2:
	STA (TileMem_Ptr),Y
	JSR TileMem_StepRight
	DEC Temp_03
	BPL loc_14_CDCA
	LDA Temp_00
	STA TileMem_Ptr
	LDA Temp_01
	STA TileMem_Ptr+1
	LDA TileMem_Offset
	CLC
	ADC #$10
	STA TileMem_Offset
	TAY
	LDA TileMem_Ptr+1
	ADC #$00
	STA TileMem_Ptr+1
	STA Temp_01
	LDA Temp_02
	STA Temp_03
loc_14_CDF4:
	LDA LevelGen_V21_B13_Data2,X
	CMP #$C1
	BEQ loc_14_CE04
	STA (TileMem_Ptr),Y
	JSR TileMem_StepRight
	DEC Temp_03
	BPL loc_14_CDF4
loc_14_CE04:
	RTS
LevelGen_SharedData18:
	.byte $E0, $DB, $DC, $DD, $D8, $F0, $7A, $4C, $D0, $D1, $49, $4E, $A9, $01
LevelGen_SharedData19:
	.byte $E1, $DE, $DE, $DE, $D9, $F0, $7B, $4D, $D0, $D1, $4A, $4F, $A9, $01
; Level generator V52 of bank 13, V33 of bank 15, V52 of bank 16, V3C of bank 17, V3D of bank 18, V35 of bank 19, V3C of bank 20, V41 of bank 21, V3B of bank 23, V35 of bank 40, V3E of bank 44, V35 of bank 45.
LevelGen_V52_B13:
	LDX #$0D
	BNE loc_14_CE30
; Level generator V23 of bank 13, V24 of bank 13, V25 of bank 13, V26 of bank 13, V27 of bank 13, V28 of bank 13, V29 of bank 13, V2A of bank 13, V23 of bank 15, V24 of bank 15, V25 of bank 15, V26 of bank 15, V27 of bank 15, V28 of bank 15, V29 of bank 15, V2A of bank 15, V2B of bank 15, V2C of bank 15, V23 of bank 16, V24 of bank 16, V25 of bank 16, V26 of bank 16, V27 of bank 16, V28 of bank 16, V29 of bank 16, V23 of bank 17, V24 of bank 17, V25 of bank 17, V26 of bank 17, V27 of bank 17, V28 of bank 17, V29 of bank 17, V2A of bank 17, V23 of bank 18, V24 of bank 18, V25 of bank 18, V26 of bank 18, V27 of bank 18, V28 of bank 18, V29 of bank 18, V2A of bank 18, V23 of bank 19, V24 of bank 19, V25 of bank 19, V26 of bank 19, V27 of bank 19, V28 of bank 19, V29 of bank 19, V2A of bank 19, V23 of bank 20, V24 of bank 20, V25 of bank 20, V26 of bank 20, V27 of bank 20, V28 of bank 20, V29 of bank 20, V23 of bank 21, V24 of bank 21, V25 of bank 21, V26 of bank 21, V27 of bank 21, V28 of bank 21, V29 of bank 21, V2A of bank 21, V23 of bank 23, V24 of bank 23, V25 of bank 23, V26 of bank 23, V27 of bank 23, V28 of bank 23, V29 of bank 23, V2A of bank 23, V23 of bank 40, V24 of bank 40, V25 of bank 40, V26 of bank 40, V27 of bank 40, V28 of bank 40, V29 of bank 40, V2A of bank 40, V23 of bank 44, V24 of bank 44, V25 of bank 44, V26 of bank 44, V27 of bank 44, V28 of bank 44, V29 of bank 44, V2A of bank 44, V23 of bank 45, V24 of bank 45, V25 of bank 45, V26 of bank 45, V27 of bank 45, V28 of bank 45, V29 of bank 45, V2A of bank 45, V2E of bank 45.
LevelGen_V23_B13:
	LDA LevelGen_Param
	SEC
	SBC #$60
	LSR A
	LSR A
	LSR A
	LSR A
	TAX
loc_14_CE30:
	LDY #$00
	LDA (Level_LayoutPtr),Y
	STA Temp_02
	LDA Level_LayoutPtr
	CLC
	ADC #$01
	STA Level_LayoutPtr
	LDA Level_LayoutPtr+1
	ADC #$00
	STA Level_LayoutPtr+1
	CPX #$0D
	BNE loc_14_CE52
	LDA $7957
	BEQ loc_14_CE52
	LDA $1E
	CMP #$04
	BNE loc_14_CE04
loc_14_CE52:
	LDA TileMem_Ptr
	STA Temp_00
	LDA TileMem_Ptr+1
	STA Temp_01
	LDA LevelGen_Param
	AND #$0F
	STA Temp_03
	LDA Temp_02
	STA Temp_04
	CPX #$0D
	BNE loc_14_CE79
	LDA Temp_03
	STA Temp_05
loc_14_CE6D:
	LDA Temp_04
	CLC
	ADC #$01
	JSR LevelGen_SharedSub1
	DEC Temp_05
	BPL loc_14_CE6D
loc_14_CE79:
	LDY TileMem_Offset
loc_14_CE7C:
	LDA LevelGen_SharedData18,X
	STA (TileMem_Ptr),Y
	JSR TileMem_StepRight
	DEC Temp_04
	LDA Temp_04
	CMP #$FF
	BNE loc_14_CE7C
loc_14_CE8C:
	DEC Temp_03
	BPL loc_14_CE91
	RTS
loc_14_CE91:
	LDA Temp_00
	STA TileMem_Ptr
	LDA Temp_01
	STA TileMem_Ptr+1
	LDA TileMem_Offset
	CLC
	ADC #$10
	STA TileMem_Offset
	TAY
	LDA TileMem_Ptr+1
	ADC #$00
	STA TileMem_Ptr+1
	STA Temp_01
	LDA Temp_02
	STA Temp_04
loc_14_CEAF:
	LDA LevelGen_SharedData19,X
	STA (TileMem_Ptr),Y
	JSR TileMem_StepRight
	DEC Temp_04
	LDA Temp_04
	CMP #$FF
	BNE loc_14_CEAF
	JMP loc_14_CE8C
LevelGen_V2F_B15:
	LDX #$01
	BNE loc_14_CECA
LevelGen_SharedData20:
	.byte $2C, $2D
; Level generator V0A of bank 15, V35 of bank 17, V32 of bank 20.
LevelGen_V0A_B15:
	LDX #$00
loc_14_CECA:
	LDA LevelGen_Param
	AND #$0F
	STA Temp_02
	LDY TileMem_Offset
loc_14_CED4:
	LDA LevelGen_SharedData20,X
	STA (TileMem_Ptr),Y
	JSR TileMem_StepRight
	DEC Temp_02
	BPL loc_14_CED4
	RTS
; Level generator V33 of bank 17, V34 of bank 18.
LevelGen_V33_B17:
	LDX #$02
	LDA LevelGen_Param
	JMP loc_14_CEF9
LevelGen_SharedData21:
	.byte $34, $35, $F4
; Level generator V31 of bank 17, V32 of bank 17, V31 of bank 21, V32 of bank 21.
LevelGen_V31_B17:
	LDA LevelGen_Param
	PHA
	SEC
	SBC #$50
	LSR A
	LSR A
	LSR A
	LSR A
	TAX
	PLA
loc_14_CEF9:
	AND #$0F
	STA Temp_02
	LDY TileMem_Offset
loc_14_CF00:
	LDA LevelGen_SharedData21,X
	STA (TileMem_Ptr),Y
	JSR TileMem_StepRight
	DEC Temp_02
	BPL loc_14_CF00
	RTS
LevelGen_F07_B15:
	LDY TileMem_Offset
	LDA #$06
	STA (TileMem_Ptr),Y
	RTS
; Level generator V30 of bank 17, V37 of bank 18, V3A of bank 21, V0E of bank 45.
LevelGen_V30_B17:
	LDA LevelGen_Param
	AND #$0F
	TAX
	LDY TileMem_Offset
loc_14_CF1E:
	LDA #$5B
	STA (TileMem_Ptr),Y
	JSR TileMem_StepRight
	DEX
	BPL loc_14_CF1E
	RTS
LevelGen_V00_B15_Data1:
	.byte $26, $25, $27, $54, $53, $55, $A1, $A0, $A2, $E3, $E2, $E4
LevelGen_V00_B15_Data2:
	.byte $07, $09, $08, $47, $49, $48, $87, $89, $88, $C7, $C9, $C8
LevelGen_V00_B15_Data3:
	.byte $0D, $0A, $0E, $4D, $4A, $4E, $8D, $8A, $8E, $CD, $CA, $CE
LevelGen_V00_B15_Data4:
	.byte $07, $09, $0A, $0D, $47, $49, $4A, $4D, $87, $89, $8A, $8D, $C7, $C9, $CA, $CD
	.byte $90, $94, $91, $95, $92, $96, $93, $97, $98
LevelGen_V00_B15_Data5:
	.byte $0C, $0C, $0F, $0F, $4C, $4C, $4F, $4F, $8C, $8C, $8F, $8F, $CC, $CC, $CF, $CF
	.byte $99, $9E, $9A, $9F, $9B, $9E, $9C, $9E, $9E, $00, $40, $80, $C0
LevelGen_SharedData22:
	.byte $00, $03, $06, $09
; Level generator V00 of bank 15, V01 of bank 15, V02 of bank 15, V03 of bank 15.
LevelGen_V00_B15:
	STX Temp_0B
	LDA TileMem_Ptr
	STA Temp_02
	LDA TileMem_Ptr+1
	STA Temp_03
	LDA LevelGen_Param
	AND #$0F
	STA Temp_00
	LDX #$00
loc_14_CF9A:
	TXA
	LDX Temp_0B
	CLC
	ADC LevelGen_SharedData22,X
	STA Temp_0C
	TAX
	LDA LevelGen_Param
	AND #$C0
	STA Temp_01
	LDY TileMem_Offset
	LDA LevelGen_V00_B15_Data1,X
	STA (TileMem_Ptr),Y
loc_14_CFB3:
	JSR TileMem_StepDown
	LDA (TileMem_Ptr),Y
	CMP #$56
	BEQ loc_14_CFCA
	CMP #$58
	BEQ loc_14_CFCA
	LDX Temp_0C
	LDA LevelGen_V00_B15_Data2,X
	STA (TileMem_Ptr),Y
	JMP loc_14_CFB3
loc_14_CFCA:
	TYA
	SEC
	SBC #$10
	TAY
	LDA TileMem_Ptr+1
	SBC #$00
	STA TileMem_Ptr+1
	LDX Temp_0C
	LDA LevelGen_V00_B15_Data3,X
	STA (TileMem_Ptr),Y
	LDA Temp_02
	STA TileMem_Ptr
	LDA Temp_03
	STA TileMem_Ptr+1
	LDY TileMem_Offset
	INY
	TYA
	AND #$0F
	BNE loc_14_D00E
	LDA TileMem_Offset
	AND #$F0
	TAY
	LDA TileMem_Ptr
	CLC
	ADC #$B0
	STA TileMem_Ptr
	STA Temp_02
	LDA TileMem_Ptr+1
	ADC #$01
	STA TileMem_Ptr+1
	STA Temp_03
	STA Temp_04
	LDA Temp_0E
	AND #$10
	BNE loc_14_D00E
	INC Temp_04
loc_14_D00E:
	STY TileMem_Offset
	DEC Temp_00
	LDX #$01
	LDA Temp_00
	CMP #$01
	BPL loc_14_D020
	INX
	CMP #$00
	BNE loc_14_D025
loc_14_D020:
	STX Temp_0C
	JMP loc_14_CF9A
loc_14_D025:
	LDA (TileMem_Ptr),Y
	CMP #$80
	BNE loc_14_D030
	LDA #$C0
	JMP loc_14_D041
loc_14_D030:
	CMP #$90
	BCC loc_14_D03D
	CMP #$9F
	BCS loc_14_D03D
	LDA #$9D
	JMP loc_14_D041
loc_14_D03D:
	AND #$C0
	ORA #$0B
loc_14_D041:
	STA (TileMem_Ptr),Y
loc_14_D043:
	JSR TileMem_StepDown
	LDA (TileMem_Ptr),Y
	CMP #$56
	BEQ loc_14_D050
	CMP #$5A
	BNE loc_14_D051
loc_14_D050:
	RTS
loc_14_D051:
	LDX #$18
	LDA (TileMem_Ptr),Y
loc_14_D055:
	CMP LevelGen_V00_B15_Data4,X
	BEQ loc_14_D062
	DEX
	BPL loc_14_D055
	LDA #$C4
	JMP loc_14_D065
loc_14_D062:
	LDA LevelGen_V00_B15_Data5,X
loc_14_D065:
	STA (TileMem_Ptr),Y
	JMP loc_14_D043
LevelGen_V04_B15_Data1:
	.byte $26, $0D, $C2, $54, $4D, $C2, $A1, $8D, $C2, $E3, $CD, $C2
LevelGen_V04_B15_Data2:
	.byte $25, $0A, $C5, $53, $4A, $C5, $A0, $8A, $C5, $E2, $CA, $C5
LevelGen_V04_B15_Data3:
	.byte $27, $0E, $C5, $55, $4E, $C5, $A2, $8E, $C5, $E4, $CE, $C5
LevelGen_V04_B15_Data4:
	.byte $C0, $C4, $C3, $C0, $C4, $C3, $C0, $C4, $C3, $C0, $C4, $C3
; Level generator V04 of bank 15, V05 of bank 15, V06 of bank 15, V07 of bank 15.
LevelGen_V04_B15:
	LDA TileMem_Ptr
	STA Temp_00
	LDA TileMem_Ptr+1
	STA Temp_01
	LDA LevelGen_Param
	SEC
	SBC #$50
	PHA
	AND #$F0
	LSR A
	LSR A
	LSR A
	LSR A
	STA Temp_02
	PLA
	AND #$0F
	STA Temp_03
	STA Temp_05
	LDA #$00
	STA Temp_04
loc_14_D0BC:
	LDX Temp_02
	LDA Temp_04
	CLC
	ADC LevelGen_SharedData22,X
	TAX
	LDY TileMem_Offset
	LDA LevelGen_V04_B15_Data1,X
	STA (TileMem_Ptr),Y
	JSR TileMem_StepRight
	DEC Temp_05
loc_14_D0D2:
	LDA LevelGen_V04_B15_Data2,X
	STA (TileMem_Ptr),Y
	JSR TileMem_StepRight
	DEC Temp_05
	LDA Temp_05
	CMP #$01
	BNE loc_14_D0D2
	LDA LevelGen_V04_B15_Data3,X
	STA (TileMem_Ptr),Y
	JSR TileMem_StepRight
	LDA LevelGen_V04_B15_Data4,X
	STA (TileMem_Ptr),Y
	LDA Temp_00
	STA TileMem_Ptr
	LDA Temp_01
	STA TileMem_Ptr+1
	LDA TileMem_Offset
	CLC
	ADC #$10
	STA TileMem_Offset
	LDA TileMem_Ptr+1
	ADC #$00
	STA TileMem_Ptr+1
	STA Temp_01
	LDA Temp_03
	STA Temp_05
	INC Temp_04
	LDA Temp_04
	CMP #$03
	BNE loc_14_D0BC
	RTS
LevelGen_F03_B15_Data1:
	.byte $10, $11, $12
LevelGen_F03_B15:
	LDA #$3B
	STA $05CD
loc_14_D11D:
	JSR Random_Next
	LDA Random_Bytes+1
	AND #$0F
	CMP #$0A
	BCC loc_14_D12C
	SEC
	SBC #$09
loc_14_D12C:
	STA Temp_0E
	LDA Random_Bytes+2
	TAX
	AND #$F0
	CMP #$F0
	BNE loc_14_D13D
	TXA
	CLC
	ADC #$20
	TAX
loc_14_D13D:
	STX Temp_0F
	TXA
	AND #$03
	CMP #$03
	BNE loc_14_D149
	SEC
	SBC #$02
loc_14_D149:
	PHA
	JSR TileMem_SetPos
	PLA
	TAX
	LDY TileMem_Offset
	LDA LevelGen_F03_B15_Data1,X
	STA (TileMem_Ptr),Y
	DEC $05CD
	BPL loc_14_D11D
	RTS
; Level generator F06 of bank 15, F08 of bank 17, F2A of bank 18, F0B of bank 19.
LevelGen_F06_B15:
	LDY TileMem_Offset
loc_14_D160:
	LDA (TileMem_Ptr),Y
	CMP #$80
	BEQ loc_14_D180
	LDX Level_Tileset
	CPX #$06
	BNE loc_14_D171
	CMP #$8A
	BEQ loc_14_D180
loc_14_D171:
	LDX Level_Tileset
	CPX #$0D
	BNE loc_14_D18A
	CMP #$C5
	BEQ loc_14_D180
	CMP #$CC
	BNE loc_14_D18A
loc_14_D180:
	LDA #$85
	STA (TileMem_Ptr),Y
	JSR TileMem_StepDown
	JMP loc_14_D160
loc_14_D18A:
	RTS
LevelGen_V08_B15:
	LDA LevelGen_Param
	AND #$0F
	TAX
	LDY TileMem_Offset
loc_14_D194:
	LDA #$86
	STA (TileMem_Ptr),Y
	JSR TileMem_StepRight
	DEX
	BPL loc_14_D194
	RTS
LevelGen_V09_B15:
	LDX #$00
	BEQ loc_14_D1B1
LevelGen_SharedData23:
	.byte $5A, $5B, $F8, $F9
LevelGen_SharedData24:
	.byte $80, $80, $DE, $DE
LevelGen_SharedData25:
	.byte $58, $59, $F6, $F7
LevelGen_V0E_B15:
	LDX #$02
loc_14_D1B1:
	LDA TileMem_Ptr
	STA Temp_00
	LDA TileMem_Ptr+1
	STA Temp_01
	LDA LevelGen_Param
	AND #$0F
	STA Temp_02
	LDY TileMem_Offset
loc_14_D1C3:
	LDA Temp_02
	STA Temp_03
	LDA LevelGen_SharedData23,X
	STA (TileMem_Ptr),Y
	JMP loc_14_D1D4
loc_14_D1CF:
	LDA LevelGen_SharedData24,X
	STA (TileMem_Ptr),Y
loc_14_D1D4:
	JSR TileMem_StepRight
	DEC Temp_03
	BNE loc_14_D1CF
	LDA LevelGen_SharedData25,X
	STA (TileMem_Ptr),Y
	LDA Temp_00
	STA TileMem_Ptr
	LDA Temp_01
	STA TileMem_Ptr+1
	LDA TileMem_Offset
	CLC
	ADC #$10
	STA TileMem_Offset
	TAY
	LDA TileMem_Ptr+1
	ADC #$00
	STA TileMem_Ptr+1
	STA Temp_01
	INX
	CPY #$B0
	BCC loc_14_D1C3
	RTS
LevelGen_V0B_B15_Data1:
	.byte $58
LevelGen_V0B_B15_Data2:
	.byte $56
LevelGen_V0B_B15_Data3:
	.byte $5A, $F6, $F4, $F8
LevelGen_V0B_B15_Data4:
	.byte $59
LevelGen_V0B_B15_Data5:
	.byte $57
LevelGen_V0B_B15_Data6:
	.byte $5B, $F7, $F5, $F9
LevelGen_V0B_B15_Data7:
	.byte $00, $03
; Level generator V0B of bank 15, V0C of bank 15.
LevelGen_V0B_B15:
	LDY #$00
	LDA (Level_LayoutPtr),Y
	STA Temp_02
	LDA Level_LayoutPtr
	CLC
	ADC #$01
	STA Level_LayoutPtr
	LDA Level_LayoutPtr+1
	ADC #$00
	STA Level_LayoutPtr+1
	LDA TileMem_Ptr
	STA Temp_00
	LDA TileMem_Ptr+1
	STA Temp_01
	LDA LevelGen_Param
	PHA
	SEC
	SBC #$C0
	LSR A
	LSR A
	LSR A
	LSR A
	TAY
	LDX LevelGen_V0B_B15_Data7,Y
	PLA
	AND #$0F
	STA Temp_03
	LDA Temp_02
	STA Temp_04
	LDY TileMem_Offset
	LDA LevelGen_V0B_B15_Data1,X
	STA (TileMem_Ptr),Y
	JSR TileMem_StepRight
	DEC Temp_04
	BEQ loc_14_D25C
loc_14_D250:
	LDA LevelGen_V0B_B15_Data2,X
	STA (TileMem_Ptr),Y
	JSR TileMem_StepRight
	DEC Temp_04
	BNE loc_14_D250
loc_14_D25C:
	LDA LevelGen_V0B_B15_Data3,X
	STA (TileMem_Ptr),Y
loc_14_D261:
	LDA Temp_00
	STA TileMem_Ptr
	LDA Temp_01
	STA TileMem_Ptr+1
	LDA TileMem_Offset
	CLC
	ADC #$10
	STA TileMem_Offset
	TAY
	LDA TileMem_Ptr+1
	ADC #$00
	STA TileMem_Ptr+1
	STA Temp_01
	LDA Temp_03
	BEQ loc_14_D2A0
	LDA Temp_02
	STA Temp_04
	LDA LevelGen_V0B_B15_Data4,X
	STA (TileMem_Ptr),Y
	JSR TileMem_StepRight
	DEC Temp_04
	BEQ loc_14_D29B
loc_14_D28F:
	LDA LevelGen_V0B_B15_Data5,X
	STA (TileMem_Ptr),Y
	JSR TileMem_StepRight
	DEC Temp_04
	BNE loc_14_D28F
loc_14_D29B:
	LDA LevelGen_V0B_B15_Data6,X
	STA (TileMem_Ptr),Y
loc_14_D2A0:
	DEC Temp_03
	BPL loc_14_D261
	RTS
LevelGen_V0D_B15_Data1:
	.byte $1F, $22
LevelGen_V0D_B15_Data2:
	.byte $20, $23
LevelGen_V0D_B15_Data3:
	.byte $21, $24
LevelGen_V0D_B15:
	LDA TileMem_Ptr
	STA Temp_00
	LDA TileMem_Ptr+1
	STA Temp_01
	LDA LevelGen_Param
	AND #$0F
	STA Temp_02
	LDY TileMem_Offset
	LDX #$00
loc_14_D2BF:
	LDA Temp_02
	STA Temp_03
	LDA LevelGen_V0D_B15_Data1,X
	JMP loc_14_D2CC
loc_14_D2C9:
	LDA LevelGen_V0D_B15_Data2,X
loc_14_D2CC:
	STA (TileMem_Ptr),Y
	JSR TileMem_StepRight
	DEC Temp_03
	BNE loc_14_D2C9
	LDA LevelGen_V0D_B15_Data3,X
	STA (TileMem_Ptr),Y
	LDA Temp_00
	STA TileMem_Ptr
	LDA Temp_01
	STA TileMem_Ptr+1
	LDA TileMem_Offset
	CLC
	ADC #$10
	STA TileMem_Offset
	TAY
	LDA TileMem_Ptr+1
	ADC #$00
	STA TileMem_Ptr+1
	STA Temp_01
	INX
	CPX #$02
	BNE loc_14_D2BF
	RTS
TileMem_StepDown:
	TYA
	CLC
	ADC #$10
	TAY
	LDA TileMem_Ptr+1
	ADC #$00
	STA TileMem_Ptr+1
	RTS
LevelGen_F00_B13_Data1:
	.byte $33, $A7, $F5, $35, $A9, $F7, $1C, $AC, $FA, $1D, $BF, $FB
; Level generator F00 of bank 13, F01 of bank 13, F02 of bank 13, F03 of bank 13, F04 of bank 13, F05 of bank 13, F06 of bank 13, F07 of bank 13, F08 of bank 13, F09 of bank 13, F0A of bank 13, F0B of bank 13, F00 of bank 16, F01 of bank 16, F02 of bank 16, F03 of bank 16, F04 of bank 16, F05 of bank 16, F06 of bank 16, F07 of bank 16, F08 of bank 16, F09 of bank 16, F0A of bank 16, F0B of bank 16.
LevelGen_F00_B13:
	LDX LevelGen_Param
	LDY TileMem_Offset
	LDA LevelGen_F00_B13_Data1,X
	STA (TileMem_Ptr),Y
	RTS
LevelGen_SharedData26:
	.byte $37, $AB, $AB
LevelGen_V00_B13_Data1:
	.byte $27, $9B, $E4
LevelGen_V01_B13_Data1:
	.byte $25, $99, $E2
LevelGen_V02_B13_Data1:
	.byte $1F, $A0, $E9
LevelGen_V03_B13_Data1:
	.byte $20, $A1, $EA
; Level generator V00 of bank 13, V04 of bank 13, V08 of bank 13, V00 of bank 16, V04 of bank 16, V08 of bank 16.
LevelGen_V00_B13:
	LDA TileMem_Ptr
	STA Temp_00
	LDA TileMem_Ptr+1
	STA Temp_01
	LDA #$00
	STA Temp_02
	LDA LevelGen_Param
	PHA
	AND #$0F
	STA Temp_03
	PLA
	SEC
	SBC #$10
	AND #$C0
	CLC
	ROL A
	ROL A
	ROL A
	TAX
loc_14_D34C:
	LDY TileMem_Offset
	LDA Temp_02
	STA Temp_04
	BEQ loc_14_D361
loc_14_D355:
	LDA LevelGen_SharedData26,X
	STA (TileMem_Ptr),Y
	JSR TileMem_StepRight
	DEC Temp_04
	BNE loc_14_D355
loc_14_D361:
	LDA LevelGen_V00_B13_Data1,X
	STA (TileMem_Ptr),Y
	LDA Temp_00
	STA TileMem_Ptr
	LDA Temp_01
	STA TileMem_Ptr+1
	LDA TileMem_Offset
	CLC
	ADC #$10
	STA TileMem_Offset
	LDA TileMem_Ptr+1
	ADC #$00
	STA TileMem_Ptr+1
	STA Temp_01
	INC Temp_02
	DEC Temp_03
	BPL loc_14_D34C
	RTS
; Level generator V01 of bank 13, V05 of bank 13, V09 of bank 13, V01 of bank 16, V05 of bank 16, V09 of bank 16.
LevelGen_V01_B13:
	LDA TileMem_Ptr
	STA Temp_00
	LDA TileMem_Ptr+1
	STA Temp_01
	LDA #$00
	STA Temp_02
	LDA LevelGen_Param
	PHA
	AND #$0F
	STA Temp_03
	PLA
	SEC
	SBC #$10
	AND #$C0
	CLC
	ROL A
	ROL A
	ROL A
	TAX
loc_14_D3A5:
	LDY TileMem_Offset
	LDA Temp_02
	STA Temp_04
	LDA LevelGen_V01_B13_Data1,X
	STA (TileMem_Ptr),Y
	JMP loc_14_D3B9
loc_14_D3B4:
	LDA LevelGen_SharedData26,X
	STA (TileMem_Ptr),Y
loc_14_D3B9:
	JSR TileMem_StepRight
	DEC Temp_04
	BPL loc_14_D3B4
	INC Temp_02
	LDA Temp_00
	STA TileMem_Ptr
	LDA Temp_01
	STA TileMem_Ptr+1
	LDA TileMem_Offset
	CLC
	ADC #$0F
	TAY
	LDA TileMem_Ptr+1
	ADC #$00
	STA TileMem_Ptr+1
	STA Temp_01
	TYA
	AND #$0F
	CMP #$0F
	BNE loc_14_D3FE
	LDA TileMem_Ptr
	SEC
	SBC #$B0
	STA TileMem_Ptr
	STA Temp_00
	LDA TileMem_Ptr+1
	SBC #$01
	STA TileMem_Ptr+1
	STA Temp_01
	TYA
	CLC
	ADC #$10
	TAY
	LDA TileMem_Ptr+1
	ADC #$00
	STA TileMem_Ptr+1
	STA Temp_01
loc_14_D3FE:
	STY TileMem_Offset
	DEC Temp_03
	BPL loc_14_D3A5
	RTS
; Level generator V02 of bank 13, V06 of bank 13, V0A of bank 13, V02 of bank 16, V06 of bank 16, V0A of bank 16.
LevelGen_V02_B13:
	LDA TileMem_Ptr
	STA Temp_00
	LDA TileMem_Ptr+1
	STA Temp_01
	LDA LevelGen_Param
	PHA
	AND #$0F
	STA Temp_02
	PLA
	SEC
	SBC #$10
	AND #$C0
	CLC
	ROL A
	ROL A
	ROL A
	TAX
loc_14_D421:
	LDY TileMem_Offset
	LDA Temp_02
	STA Temp_04
	LDA LevelGen_V02_B13_Data1,X
	STA (TileMem_Ptr),Y
	JMP loc_14_D435
loc_14_D430:
	LDA LevelGen_SharedData26,X
	STA (TileMem_Ptr),Y
loc_14_D435:
	JSR TileMem_StepRight
	DEC Temp_04
	BPL loc_14_D430
	LDA Temp_00
	STA TileMem_Ptr
	LDA Temp_01
	STA TileMem_Ptr+1
	LDA TileMem_Offset
	CLC
	ADC #$10
	TAY
	LDA TileMem_Ptr+1
	ADC #$00
	STA TileMem_Ptr+1
	STA Temp_01
	INY
	TYA
	AND #$0F
	BNE loc_14_D46F
	LDA TileMem_Ptr
	CLC
	ADC #$B0
	STA TileMem_Ptr
	STA Temp_00
	LDA TileMem_Ptr+1
	ADC #$01
	STA TileMem_Ptr+1
	STA Temp_01
	DEY
	TYA
	AND #$F0
	TAY
loc_14_D46F:
	STY TileMem_Offset
	DEC Temp_02
	BPL loc_14_D421
	RTS
; Level generator V03 of bank 13, V07 of bank 13, V0B of bank 13, V03 of bank 16, V07 of bank 16, V0B of bank 16.
LevelGen_V03_B13:
	LDA TileMem_Ptr
	STA Temp_00
	LDA TileMem_Ptr+1
	STA Temp_01
	LDA LevelGen_Param
	PHA
	AND #$0F
	STA Temp_02
	PLA
	SEC
	SBC #$10
	AND #$C0
	CLC
	ROL A
	ROL A
	ROL A
	TAX
loc_14_D492:
	LDY TileMem_Offset
	LDA Temp_02
	STA Temp_04
	BEQ loc_14_D4A7
loc_14_D49B:
	LDA LevelGen_SharedData26,X
	STA (TileMem_Ptr),Y
	JSR TileMem_StepRight
	DEC Temp_04
	BNE loc_14_D49B
loc_14_D4A7:
	LDA LevelGen_V03_B13_Data1,X
	STA (TileMem_Ptr),Y
	LDA Temp_00
	STA TileMem_Ptr
	LDA Temp_01
	STA TileMem_Ptr+1
	LDA TileMem_Offset
	CLC
	ADC #$10
	STA TileMem_Offset
	LDA TileMem_Ptr+1
	ADC #$00
	STA TileMem_Ptr+1
	STA Temp_01
	DEC Temp_02
	BPL loc_14_D492
	RTS
LevelGen_V2D_B13_Data1:
	.byte $2A, $9E, $E7
LevelGen_V2D_B13_Data2:
	.byte $2B, $9F, $E8
; Level generator V2D of bank 13, V31 of bank 13, V35 of bank 13, V2D of bank 16, V31 of bank 16, V35 of bank 16.
LevelGen_V2D_B13:
	LDA TileMem_Ptr
	STA Temp_00
	LDA TileMem_Ptr+1
	STA Temp_01
	LDA #$00
	STA Temp_02
	LDA LevelGen_Param
	PHA
	AND #$0F
	STA Temp_03
	PLA
	SEC
	SBC #$10
	AND #$C0
	CLC
	ROL A
	ROL A
	ROL A
	TAX
loc_14_D4EF:
	LDY TileMem_Offset
	LDA Temp_02
	STA Temp_04
	BEQ loc_14_D50C
loc_14_D4F8:
	LDA LevelGen_SharedData26,X
	STA (TileMem_Ptr),Y
	JSR TileMem_StepRight
	LDA LevelGen_SharedData26,X
	STA (TileMem_Ptr),Y
	JSR TileMem_StepRight
	DEC Temp_04
	BNE loc_14_D4F8
loc_14_D50C:
	LDA LevelGen_V2D_B13_Data1,X
	STA (TileMem_Ptr),Y
	JSR TileMem_StepRight
	LDA LevelGen_V2D_B13_Data2,X
	STA (TileMem_Ptr),Y
	LDA Temp_00
	STA TileMem_Ptr
	LDA Temp_01
	STA TileMem_Ptr+1
	LDA TileMem_Offset
	CLC
	ADC #$10
	STA TileMem_Offset
	LDA TileMem_Ptr+1
	ADC #$00
	STA TileMem_Ptr+1
	STA Temp_01
	INC Temp_02
	DEC Temp_03
	BPL loc_14_D4EF
	RTS
LevelGen_V2E_B13_Data1:
	.byte $28, $9C, $E5
LevelGen_V2E_B13_Data2:
	.byte $29, $9D, $E6
; Level generator V2E of bank 13, V32 of bank 13, V36 of bank 13, V2E of bank 16, V32 of bank 16, V36 of bank 16.
LevelGen_V2E_B13:
	LDA TileMem_Ptr
	STA Temp_00
	LDA TileMem_Ptr+1
	STA Temp_01
	LDA #$00
	STA Temp_02
	LDA LevelGen_Param
	PHA
	AND #$0F
	STA Temp_03
	PLA
	SEC
	SBC #$10
	AND #$C0
	CLC
	ROL A
	ROL A
	ROL A
	TAX
loc_14_D55E:
	LDY TileMem_Offset
	LDA Temp_02
	STA Temp_04
	LDA LevelGen_V2E_B13_Data1,X
	STA (TileMem_Ptr),Y
	JSR TileMem_StepRight
	LDA LevelGen_V2E_B13_Data2,X
	STA (TileMem_Ptr),Y
	JMP loc_14_D582
loc_14_D575:
	LDA LevelGen_SharedData26,X
	STA (TileMem_Ptr),Y
	JSR TileMem_StepRight
	LDA LevelGen_SharedData26,X
	STA (TileMem_Ptr),Y
loc_14_D582:
	JSR TileMem_StepRight
	DEC Temp_04
	BPL loc_14_D575
	LDA Temp_00
	STA TileMem_Ptr
	LDA Temp_01
	STA TileMem_Ptr+1
	LDA TileMem_Offset
	CLC
	ADC #$0E
	TAY
	LDA TileMem_Ptr+1
	ADC #$00
	STA TileMem_Ptr+1
	STA Temp_01
	TYA
	AND #$0F
	CMP #$0E
	BCC loc_14_D5C3
	LDA TileMem_Ptr
	SEC
	SBC #$B0
	STA TileMem_Ptr
	STA Temp_00
	LDA TileMem_Ptr+1
	SBC #$01
	STA TileMem_Ptr+1
	TYA
	CLC
	ADC #$10
	TAY
	LDA TileMem_Ptr+1
	ADC #$00
	STA TileMem_Ptr+1
	STA Temp_01
loc_14_D5C3:
	STY TileMem_Offset
	INC Temp_02
	DEC Temp_03
	BPL loc_14_D55E
	RTS
LevelGen_V2F_B13_Data1:
	.byte $21, $A2, $EB
LevelGen_V2F_B13_Data2:
	.byte $22, $A3, $EC
; Level generator V2F of bank 13, V33 of bank 13, V37 of bank 13, V2F of bank 16, V33 of bank 16, V37 of bank 16.
LevelGen_V2F_B13:
	LDA TileMem_Ptr
	STA Temp_00
	LDA TileMem_Ptr+1
	STA Temp_01
	LDA LevelGen_Param
	PHA
	AND #$0F
	STA Temp_02
	PLA
	SEC
	SBC #$10
	AND #$C0
	CLC
	ROL A
	ROL A
	ROL A
	TAX
loc_14_D5EE:
	LDY TileMem_Offset
	LDA Temp_02
	STA Temp_04
	LDA LevelGen_V2F_B13_Data1,X
	STA (TileMem_Ptr),Y
	JSR TileMem_StepRight
	LDA LevelGen_V2F_B13_Data2,X
	STA (TileMem_Ptr),Y
	JMP loc_14_D612
loc_14_D605:
	LDA LevelGen_SharedData26,X
	STA (TileMem_Ptr),Y
	JSR TileMem_StepRight
	LDA LevelGen_SharedData26,X
	STA (TileMem_Ptr),Y
loc_14_D612:
	JSR TileMem_StepRight
	DEC Temp_04
	BPL loc_14_D605
	LDA Temp_00
	STA TileMem_Ptr
	LDA Temp_01
	STA TileMem_Ptr+1
	LDA TileMem_Offset
	CLC
	ADC #$10
	TAY
	LDA TileMem_Ptr+1
	ADC #$00
	STA TileMem_Ptr+1
	STA Temp_01
	INY
	INY
	TYA
	AND #$0F
	CMP #$02
	BCS loc_14_D650
	LDA TileMem_Ptr
	CLC
	ADC #$B0
	STA TileMem_Ptr
	STA Temp_00
	LDA TileMem_Ptr+1
	ADC #$01
	STA TileMem_Ptr+1
	STA Temp_01
	DEY
	DEY
	TYA
	AND #$F1
	TAY
loc_14_D650:
	STY TileMem_Offset
	DEC Temp_02
	BPL loc_14_D5EE
	RTS
LevelGen_V30_B13_Data1:
	.byte $23, $A4, $ED
LevelGen_V30_B13_Data2:
	.byte $24, $A5, $EE
; Level generator V30 of bank 13, V34 of bank 13, V38 of bank 13, V30 of bank 16, V34 of bank 16, V38 of bank 16.
LevelGen_V30_B13:
	LDA TileMem_Ptr
	STA Temp_00
	LDA TileMem_Ptr+1
	STA Temp_01
	LDA LevelGen_Param
	PHA
	AND #$0F
	STA Temp_02
	PLA
	SEC
	SBC #$10
	AND #$C0
	CLC
	ROL A
	ROL A
	ROL A
	TAX
loc_14_D679:
	LDY TileMem_Offset
	LDA Temp_02
	STA Temp_04
	BEQ loc_14_D696
loc_14_D682:
	LDA LevelGen_SharedData26,X
	STA (TileMem_Ptr),Y
	JSR TileMem_StepRight
	LDA LevelGen_SharedData26,X
	STA (TileMem_Ptr),Y
	JSR TileMem_StepRight
	DEC Temp_04
	BNE loc_14_D682
loc_14_D696:
	LDA LevelGen_V30_B13_Data1,X
	STA (TileMem_Ptr),Y
	JSR TileMem_StepRight
	LDA LevelGen_V30_B13_Data2,X
	STA (TileMem_Ptr),Y
	LDA Temp_00
	STA TileMem_Ptr
	LDA Temp_01
	STA TileMem_Ptr+1
	LDA TileMem_Offset
	CLC
	ADC #$10
	STA TileMem_Offset
	LDA TileMem_Ptr+1
	ADC #$00
	STA TileMem_Ptr+1
	STA Temp_01
	DEC Temp_02
	BPL loc_14_D679
	RTS
LevelGen_SharedData27:
	.byte $34, $A8, $A8, $36, $AA, $AA
; Level generator V0C of bank 13, V0D of bank 13, V0E of bank 13, V0C of bank 16, V0D of bank 16, V0E of bank 16.
LevelGen_V0C_B13:
	LDA LevelGen_Param
	PHA
	AND #$0F
	STA Temp_00
	PLA
	SEC
	SBC #$D0
	LSR A
	LSR A
	LSR A
	LSR A
	TAX
	LDY TileMem_Offset
loc_14_D6DB:
	LDA LevelGen_SharedData27,X
	STA (TileMem_Ptr),Y
	TYA
	CLC
	ADC #$10
	TAY
	LDA TileMem_Ptr+1
	ADC #$00
	STA TileMem_Ptr+1
	DEC Temp_00
	BPL loc_14_D6DB
	RTS
; Level generator V39 of bank 13, V3A of bank 13, V3B of bank 13, V39 of bank 16, V3A of bank 16, V3B of bank 16.
LevelGen_V39_B13:
	LDA LevelGen_Param
	PHA
	AND #$0F
	STA Temp_00
	PLA
	SEC
	SBC #$D0
	LSR A
	LSR A
	LSR A
	LSR A
	CLC
	ADC #$03
	TAX
	LDY TileMem_Offset
	JMP loc_14_D6DB
LevelGen_V3F_B13_Data1:
	.byte $37, $AB, $AB, $26, $9A, $E3
LevelGen_V3F_B13_Data2:
	.byte $37, $AB, $AB, $37, $AB, $F9
; Level generator V3F of bank 13, V40 of bank 13, V41 of bank 13, V42 of bank 13, V43 of bank 13, V44 of bank 13, V3F of bank 16, V40 of bank 16, V41 of bank 16, V42 of bank 16, V43 of bank 16, V44 of bank 16.
LevelGen_V3F_B13:
	LDY #$00
	LDA (Level_LayoutPtr),Y
	STA Temp_02
	LDA Level_LayoutPtr
	CLC
	ADC #$01
	STA Level_LayoutPtr
	LDA Level_LayoutPtr+1
	ADC #$00
	STA Level_LayoutPtr+1
	LDA TileMem_Ptr
	STA Temp_00
	LDA TileMem_Ptr+1
	STA Temp_01
	LDA LevelGen_Param
	PHA
	AND #$0F
	STA Temp_04
	PLA
	SEC
	SBC #$40
	LSR A
	LSR A
	LSR A
	LSR A
	TAX
	LDY TileMem_Offset
	LDA Temp_02
	STA Temp_03
loc_14_D749:
	LDA LevelGen_V3F_B13_Data1,X
	STA (TileMem_Ptr),Y
	JSR TileMem_StepRight
	DEC Temp_03
	LDA Temp_03
	CMP #$FF
	BNE loc_14_D749
	JMP loc_14_D76C
loc_14_D75C:
	LDA LevelGen_V3F_B13_Data2,X
	STA (TileMem_Ptr),Y
	JSR TileMem_StepRight
	DEC Temp_03
	LDA Temp_03
	CMP #$FF
	BNE loc_14_D75C
loc_14_D76C:
	LDA Temp_00
	STA TileMem_Ptr
	LDA Temp_01
	STA TileMem_Ptr+1
	LDA TileMem_Offset
	CLC
	ADC #$10
	STA TileMem_Offset
	TAY
	LDA TileMem_Ptr+1
	ADC #$00
	STA TileMem_Ptr+1
	STA Temp_01
	LDA Temp_02
	STA Temp_03
	DEC Temp_04
	BPL loc_14_D75C
	RTS
LevelGen_V45_B13_Data1:
	.byte $37, $AB, $AB
LevelGen_V45_B13_Data2:
	.byte $1E, $A6, $F4
; Level generator V45 of bank 13, V46 of bank 13, V47 of bank 13, V45 of bank 16, V46 of bank 16, V47 of bank 16.
LevelGen_V45_B13:
	LDY #$00
	LDA (Level_LayoutPtr),Y
	STA Temp_02
	LDA Level_LayoutPtr
	CLC
	ADC #$01
	STA Level_LayoutPtr
	LDA Level_LayoutPtr+1
	ADC #$00
	STA Level_LayoutPtr+1
	LDA TileMem_Ptr
	STA Temp_00
	LDA TileMem_Ptr+1
	STA Temp_01
	LDA LevelGen_Param
	SEC
	SBC #$A0
	LSR A
	LSR A
	LSR A
	LSR A
	TAX
	LDA LevelGen_Param
	AND #$0F
	STA Temp_04
loc_14_D7C2:
	LDA Temp_02
	STA Temp_03
	LDY TileMem_Offset
	LDA Temp_04
	BEQ loc_14_D801
loc_14_D7CD:
	LDA LevelGen_V45_B13_Data1,X
	STA (TileMem_Ptr),Y
	JSR TileMem_StepRight
	DEC Temp_03
	LDA Temp_03
	CMP #$FF
	BNE loc_14_D7CD
	LDA Temp_00
	STA TileMem_Ptr
	LDA Temp_01
	STA TileMem_Ptr+1
	LDA TileMem_Offset
	CLC
	ADC #$10
	STA TileMem_Offset
	LDA TileMem_Ptr+1
	ADC #$00
	STA TileMem_Ptr+1
	STA Temp_01
	DEC Temp_04
	BNE loc_14_D7C2
	LDA Temp_02
	STA Temp_03
	LDY TileMem_Offset
loc_14_D801:
	LDA LevelGen_V45_B13_Data2,X
	STA (TileMem_Ptr),Y
	JSR TileMem_StepRight
	DEC Temp_03
	LDA Temp_03
	CMP #$FF
	BNE loc_14_D801
	RTS
LevelGen_SharedData28:
	.byte $02, $86, $C3, $D6
LevelGen_SharedData29:
	.byte $02, $86, $C3, $C3
; Level generator V4F of bank 13, V4F of bank 16.
LevelGen_V4F_B13:
	LDA LevelGen_Param
	PHA
	LDX #$03
	BNE loc_14_D82E
; Level generator V3C of bank 13, V3D of bank 13, V3E of bank 13, V3C of bank 16, V3D of bank 16, V3E of bank 16.
LevelGen_V3C_B13:
	LDA LevelGen_Param
	PHA
	SEC
	SBC #$10
	LSR A
	LSR A
	LSR A
	LSR A
	TAX
loc_14_D82E:
	LDY #$00
	LDA (Level_LayoutPtr),Y
	STA Temp_02
	LDA Level_LayoutPtr
	CLC
	ADC #$01
	STA Level_LayoutPtr
	LDA Level_LayoutPtr+1
	ADC #$00
	STA Level_LayoutPtr+1
	LDA TileMem_Ptr
	STA Temp_00
	LDA TileMem_Ptr+1
	STA Temp_01
	PLA
	AND #$0F
	STA Temp_03
	LDY TileMem_Offset
	LDA Temp_02
	STA Temp_04
	LDA Temp_03
	BEQ loc_14_D889
loc_14_D859:
	LDA LevelGen_SharedData29,X
	STA (TileMem_Ptr),Y
	JSR TileMem_StepRight
	DEC Temp_04
	BPL loc_14_D859
	LDA Temp_00
	STA TileMem_Ptr
	LDA Temp_01
	STA TileMem_Ptr+1
	LDA TileMem_Offset
	CLC
	ADC #$10
	STA TileMem_Offset
	LDA TileMem_Ptr+1
	ADC #$00
	STA TileMem_Ptr+1
	STA Temp_01
	LDA Temp_02
	STA Temp_04
	LDY TileMem_Offset
	DEC Temp_03
	BNE loc_14_D859
loc_14_D889:
	LDA LevelGen_SharedData28,X
	STA (TileMem_Ptr),Y
	JSR TileMem_StepRight
	DEC Temp_04
	LDA Temp_04
	CMP #$FF
	BNE loc_14_D889
	RTS
; Requests song $0E and then loops forever (nothing calls it).
Unused_14_D89A:
	LDA #$0E
	STA Music_Request
loc_14_D89F:
	JMP loc_14_D89F
; No caller found.
Return_14_D8A2:
	RTS
LevelGen_SharedData30:
	.byte $80, $02, $86, $C0, $00
; Level generator F49 of bank 13, F49 of bank 16, F2B of bank 17.
LevelGen_F49_B13:
	LDX #$04
	BNE loc_14_D8B3
; Level generator F2D of bank 13, F2E of bank 13, F2F of bank 13, F2D of bank 16, F2E of bank 16, F2F of bank 16, F2C of bank 45.
LevelGen_F2D_B13:
	LDA LevelGen_Param
	SEC
	SBC #$0C
	TAX
loc_14_D8B3:
	LDY TileMem_Offset
	LDA Temp_0E
	AND #$10
	BNE loc_14_D8C0
	CPY #$C0
	BCC loc_14_D8C8
loc_14_D8C0:
	TYA
	SEC
	SBC #$C0
	TAY
	JMP loc_14_D8D2
loc_14_D8C8:
	LDA LevelGen_SharedData30,X
	JSR TileMem_SetAllScreens
	CPY #$00
	BNE loc_14_D8C8
loc_14_D8D2:
	LDA LevelGen_SharedData30,X
	JSR TileMem_SetAllScreensLow
	INY
	CPY #$F0
	BNE loc_14_D8D2
	RTS
; Level generator V48 of bank 13, V48 of bank 16.
LevelGen_V48_B13:
	LDA LevelGen_Param
	AND #$0F
	STA Temp_02
	LDY TileMem_Offset
	LDA #$81
	STA (TileMem_Ptr),Y
	JMP loc_14_D8F3
loc_14_D8EF:
	LDA #$82
	STA (TileMem_Ptr),Y
loc_14_D8F3:
	JSR TileMem_StepRight
	DEC Temp_02
	BNE loc_14_D8EF
	LDA #$83
	STA (TileMem_Ptr),Y
	RTS
LevelGen_V4B_B13_Data1:
	.byte $87, $48
; Level generator V4B of bank 13, V4B of bank 16.
LevelGen_V4B_B13:
	LDA LevelGen_Param
	PHA
	SEC
	SBC #$10
	AND #$F0
	LSR A
	LSR A
	LSR A
	LSR A
	TAX
	BNE loc_14_D925
	PLA
	AND #$0F
	STA Temp_03
	LDY TileMem_Offset
loc_14_D919:
	LDA LevelGen_V4B_B13_Data1,X
	STA (TileMem_Ptr),Y
	JSR TileMem_StepRight
	DEC Temp_03
	BPL loc_14_D919
loc_14_D925:
	RTS
LevelGen_F40_B13_Data1:
	.byte $0C, $88, $89
; Level generator F40 of bank 13, F41 of bank 13, F42 of bank 13, F40 of bank 16, F41 of bank 16, F42 of bank 16.
LevelGen_F40_B13:
	LDX LevelGen_Param
	LDY TileMem_Offset
	LDA LevelGen_F40_B13_Data1,X
	STA (TileMem_Ptr),Y
	RTS
LevelGen_ColumnPtrs_00:
	.byte $35, $AA, $AA, $AA, $AB, $AB
LevelGen_F30_B13_Data1_00:
	.byte $02
LevelGen_F30_B13_Data1_1E:
	.byte $86
LevelGen_F30_B13_Data1_1D:
	.byte $86
LevelGen_F30_B13_Data1_1C:
	.byte $86
LevelGen_F30_B13_Data1_1B:
	.byte $9B
LevelGen_F30_B13_Data1_1A:
	.byte $AB
LevelGen_F30_B13_Data1_19:
	.byte $A0
	.byte $02
LevelGen_F30_B13_Data1_5D:
	.byte $86
LevelGen_F30_B13_Data1_5C:
	.byte $86
LevelGen_F30_B13_Data1_5B:
	.byte $86
LevelGen_F30_B13_Data1_5A:
	.byte $86
LevelGen_F30_B13_Data1_59:
	.byte $86
LevelGen_F30_B13_Data1_58:
	.byte $A9, $AB, $AB, $AB, $AB, $AB
LevelGen_F30_B13_Data1_03:
	.byte $33, $A8, $A8, $A0
LevelGen_ColumnA:
	.byte $86, $86, $9A, $A6
LevelGen_F30_B13_Data1_62:
	.byte $86, $86, $A7, $AC
LevelGen_F30_B13_Data1_63:
	.byte $86, $86, $A9, $BF, $86
LevelGen_F30_B13_Data1_71:
	.byte $86, $9C, $A8, $F6, $F6, $AB
LevelGen_F30_B13_Data1_01:
	.byte $02, $86, $86, $86, $86, $9B
LevelGen_F30_B13_Data1_04:
	.byte $26, $AB, $AB, $AB, $A0
LevelGen_F30_B13_Data1_72:
	.byte $86, $9D, $AB, $AB, $AB, $AB
LevelGen_F30_B13_Data1_05:
	.byte $26, $AB, $AB, $AB, $AB, $A0
LevelGen_ColumnB:
	.byte $26, $AB, $AB, $AB, $AB, $AB
LevelGen_F30_B13_Data1_08:
	.byte $26, $AB, $AB, $AB, $AB, $A1
LevelGen_F30_B13_Data1_09:
	.byte $26, $AB, $AB, $AB, $A1
LevelGen_F30_B13_Data1_7A:
	.byte $86, $9E, $AB, $AB, $AB, $AB
LevelGen_F30_B13_Data1_0A:
	.byte $35, $AA, $AA, $A1, $86
LevelGen_F30_B13_Data1_7B:
	.byte $86, $9F, $AB, $AB, $AB, $AB
LevelGen_F30_B13_Data1_0C:
	.byte $02, $86, $86, $86, $86, $99
LevelGen_F30_B13_Data1_0E:
	.byte $33, $A8, $A8, $A8, $AB, $AB
LevelGen_F30_B13_Data1_0D:
	.byte $02
LevelGen_F30_B13_Data1_0F:
	.byte $86
LevelGen_F30_B13_Data1_10:
	.byte $86
LevelGen_F30_B13_Data1_11:
	.byte $86
LevelGen_F30_B13_Data1_12:
	.byte $99
LevelGen_F30_B13_Data1_13:
	.byte $AB
LevelGen_F30_B13_Data1_14:
	.byte $A1
	.byte $86
LevelGen_F30_B13_Data1_50:
	.byte $86
LevelGen_F30_B13_Data1_51:
	.byte $86
LevelGen_F30_B13_Data1_52:
	.byte $86
LevelGen_F30_B13_Data1_53:
	.byte $86
LevelGen_F30_B13_Data1_54:
	.byte $86
LevelGen_F30_B13_Data1_55:
	.byte $A7, $AB, $AB, $AB, $AB, $AB
LevelGen_F30_B13_Data1_2A:
	.byte $A8, $A8, $A8, $A8, $A8, $A8
LevelGen_F30_B13_Data1_2B:
	.byte $AA, $AA, $AA, $AA, $AA, $AA
LevelGen_F30_B13_Data1_2F:
	.byte $86
LevelGen_F30_B13_Data1_31:
	.byte $86
LevelGen_F30_B13_Data1_33:
	.byte $86
LevelGen_F30_B13_Data1_35:
	.byte $9C, $AB, $A4
LevelGen_F30_B13_Data1_30:
	.byte $86
LevelGen_F30_B13_Data1_32:
	.byte $86
LevelGen_F30_B13_Data1_34:
	.byte $86
LevelGen_F30_B13_Data1_36:
	.byte $9D, $AB, $A5
LevelGen_F30_B13_Data1_3E:
	.byte $86
LevelGen_F30_B13_Data1_3C:
	.byte $86
LevelGen_F30_B13_Data1_3A:
	.byte $86
LevelGen_F30_B13_Data1_38:
	.byte $9F, $AB, $A3
LevelGen_F30_B13_Data1_3D:
	.byte $86
LevelGen_F30_B13_Data1_3B:
	.byte $86
LevelGen_F30_B13_Data1_39:
	.byte $86
LevelGen_F30_B13_Data1_37:
	.byte $9E, $AB, $A2
	.byte $86, $86, $86
LevelGen_ColumnC:
	.byte $9A, $AB, $AB, $AB, $AB, $AB
LevelGen_F30_B13_Data1_3F:
	.byte $A7, $A2
LevelGen_F30_B13_Data1_47:
	.byte $86, $86, $86, $86, $9C, $AC
LevelGen_F30_B13_Data1_40:
	.byte $9A, $A3
LevelGen_F30_B13_Data1_48:
	.byte $86, $86, $86, $86, $9D, $A6
LevelGen_F30_B13_Data1_41:
	.byte $9A, $AB, $A2
LevelGen_F30_B13_Data1_49:
	.byte $86, $86, $86, $9C, $AB, $A6
LevelGen_F30_B13_Data1_42:
	.byte $9A, $AB, $A3
LevelGen_F30_B13_Data1_4A:
	.byte $86, $86, $86, $9D, $AB, $A6
LevelGen_F30_B13_Data1_43:
	.byte $9A, $AB, $A4
LevelGen_F30_B13_Data1_4B:
	.byte $86, $86, $86, $9E, $AB, $A6
LevelGen_F30_B13_Data1_44:
	.byte $9A, $AB, $A5
LevelGen_F30_B13_Data1_4C:
	.byte $86, $86, $86, $9F, $AB, $A6
LevelGen_F30_B13_Data1_45:
	.byte $9A, $A4
LevelGen_F30_B13_Data1_4D:
	.byte $86, $86, $86, $86, $9E, $A6
LevelGen_F30_B13_Data1_46:
	.byte $A9, $A5
LevelGen_F30_B13_Data1_4E:
	.byte $86, $86, $86, $86, $9F, $BF
LevelGen_ColumnD:
	.byte $86, $86
LevelGen_F30_B13_Data1_73:
	.byte $86, $F7, $F8, $AB, $AB, $AB
LevelGen_ColumnE:
	.byte $86, $86
LevelGen_ColumnF:
	.byte $86, $C2, $C3, $E3, $AB, $AB
LevelGen_ColumnG:
	.byte $86, $86
LevelGen_F30_B13_Data1_79:
	.byte $86, $F5, $F6, $AB, $AB, $AB
LevelGen_F30_B13_Data1_75:
	.byte $A7, $F6, $F6, $AB, $AB, $AB
LevelGen_F30_B13_Data1_77:
	.byte $A9, $F8, $F8, $AB, $AB, $AB
LevelGen_ColumnPtrs:
LevelGen_F30_B13_Data1 = * + 1
	.word LevelGen_ColumnPtrs_00
	.word LevelGen_F30_B13_Data1_00
	.word LevelGen_F30_B13_Data1_01
	.word LevelGen_F30_B13_Data1_19+1
	.word LevelGen_F30_B13_Data1_03
	.word LevelGen_F30_B13_Data1_04
	.word LevelGen_F30_B13_Data1_05
	.word LevelGen_ColumnB
	.word LevelGen_ColumnB
	.word LevelGen_F30_B13_Data1_08
	.word LevelGen_F30_B13_Data1_09
	.word LevelGen_F30_B13_Data1_0A
	.word LevelGen_F30_B13_Data1_19+1
	.word LevelGen_F30_B13_Data1_0C
	.word LevelGen_F30_B13_Data1_0D
	.word LevelGen_F30_B13_Data1_0E
	.word LevelGen_F30_B13_Data1_0F
	.word LevelGen_F30_B13_Data1_10
	.word LevelGen_F30_B13_Data1_11
	.word LevelGen_F30_B13_Data1_12
	.word LevelGen_F30_B13_Data1_13
	.word LevelGen_F30_B13_Data1_14
	.word LevelGen_F30_B13_Data1_14+1
	.word LevelGen_F30_B13_Data1_14+1
	.word LevelGen_F30_B13_Data1_14+1
	.word LevelGen_F30_B13_Data1_14+1
	.word LevelGen_F30_B13_Data1_19
	.word LevelGen_F30_B13_Data1_1A
	.word LevelGen_F30_B13_Data1_1B
	.word LevelGen_F30_B13_Data1_1C
	.word LevelGen_F30_B13_Data1_1D
	.word LevelGen_F30_B13_Data1_1E
	.word LevelGen_ColumnA
	.word LevelGen_ColumnA
	.word LevelGen_ColumnA
	.word LevelGen_ColumnA
	.word LevelGen_ColumnA
	.word LevelGen_ColumnA
	.word LevelGen_ColumnA
	.word LevelGen_ColumnA
	.word LevelGen_F30_B13_Data1_14+1
	.word LevelGen_F30_B13_Data1_14+1
	.word LevelGen_F30_B13_Data1_14+1
	.word LevelGen_F30_B13_Data1_2A
	.word LevelGen_F30_B13_Data1_2B
	.word LevelGen_F30_B13_Data1_14+1
	.word LevelGen_F30_B13_Data1_14+1
	.word LevelGen_F30_B13_Data1_14+1
	.word LevelGen_F30_B13_Data1_2F
	.word LevelGen_F30_B13_Data1_30
	.word LevelGen_F30_B13_Data1_31
	.word LevelGen_F30_B13_Data1_32
	.word LevelGen_F30_B13_Data1_33
	.word LevelGen_F30_B13_Data1_34
	.word LevelGen_F30_B13_Data1_35
	.word LevelGen_F30_B13_Data1_36
	.word LevelGen_F30_B13_Data1_37
	.word LevelGen_F30_B13_Data1_38
	.word LevelGen_F30_B13_Data1_39
	.word LevelGen_F30_B13_Data1_3A
	.word LevelGen_F30_B13_Data1_3B
	.word LevelGen_F30_B13_Data1_3C
	.word LevelGen_F30_B13_Data1_3D
	.word LevelGen_F30_B13_Data1_3E
	.word LevelGen_F30_B13_Data1_3F
	.word LevelGen_F30_B13_Data1_40
	.word LevelGen_F30_B13_Data1_41
	.word LevelGen_F30_B13_Data1_42
	.word LevelGen_F30_B13_Data1_43
	.word LevelGen_F30_B13_Data1_44
	.word LevelGen_F30_B13_Data1_45
	.word LevelGen_F30_B13_Data1_46
	.word LevelGen_F30_B13_Data1_47
	.word LevelGen_F30_B13_Data1_48
	.word LevelGen_F30_B13_Data1_49
	.word LevelGen_F30_B13_Data1_4A
	.word LevelGen_F30_B13_Data1_4B
	.word LevelGen_F30_B13_Data1_4C
	.word LevelGen_F30_B13_Data1_4D
	.word LevelGen_F30_B13_Data1_4E
	.word LevelGen_F30_B13_Data1_14+1
	.word LevelGen_F30_B13_Data1_50
	.word LevelGen_F30_B13_Data1_51
	.word LevelGen_F30_B13_Data1_52
	.word LevelGen_F30_B13_Data1_53
	.word LevelGen_F30_B13_Data1_54
	.word LevelGen_F30_B13_Data1_55
	.word LevelGen_ColumnC
	.word LevelGen_ColumnC
	.word LevelGen_F30_B13_Data1_58
	.word LevelGen_F30_B13_Data1_59
	.word LevelGen_F30_B13_Data1_5A
	.word LevelGen_F30_B13_Data1_5B
	.word LevelGen_F30_B13_Data1_5C
	.word LevelGen_F30_B13_Data1_5D
	.word LevelGen_F30_B13_Data1_14+1
	.word LevelGen_F30_B13_Data1_14+1
	.word LevelGen_F30_B13_Data1_14+1
	.word LevelGen_F30_B13_Data1_14+1
	.word LevelGen_F30_B13_Data1_62
	.word LevelGen_F30_B13_Data1_63
	.word LevelGen_F30_B13_Data1_14+1
	.word LevelGen_F30_B13_Data1_14+1
	.word LevelGen_F30_B13_Data1_14+1
	.word LevelGen_ColumnD
	.word LevelGen_ColumnE
	.word LevelGen_ColumnG
	.word LevelGen_F30_B13_Data1_37+3
	.word LevelGen_ColumnD
	.word LevelGen_ColumnE
	.word LevelGen_ColumnG
	.word LevelGen_F30_B13_Data1_37+3
	.word LevelGen_ColumnD
	.word LevelGen_ColumnE
	.word LevelGen_F30_B13_Data1_71
	.word LevelGen_F30_B13_Data1_72
	.word LevelGen_F30_B13_Data1_73
	.word LevelGen_ColumnF
	.word LevelGen_F30_B13_Data1_75
	.word LevelGen_ColumnC
	.word LevelGen_F30_B13_Data1_77
	.word LevelGen_ColumnF
	.word LevelGen_F30_B13_Data1_79
	.word LevelGen_F30_B13_Data1_7A
	.word LevelGen_F30_B13_Data1_7B
	.word LevelGen_ColumnE
	.word LevelGen_ColumnG
	.word LevelGen_F30_B13_Data1_37+3
; Level generator F30 of bank 13, F31 of bank 13, F32 of bank 13, F33 of bank 13, F34 of bank 13, F35 of bank 13, F36 of bank 13, F37 of bank 13, F38 of bank 13, F39 of bank 13, F3A of bank 13, F3B of bank 13, F3C of bank 13, F3D of bank 13, F3E of bank 13, F3F of bank 13, F30 of bank 16, F31 of bank 16, F32 of bank 16, F33 of bank 16, F34 of bank 16, F35 of bank 16, F36 of bank 16, F37 of bank 16, F38 of bank 16, F39 of bank 16, F3A of bank 16, F3B of bank 16, F3C of bank 16, F3D of bank 16, F3E of bank 16, F3F of bank 16.
LevelGen_F30_B13:
	LDA TileMem_Ptr
	STA Temp_00
	LDA TileMem_Ptr+1
	STA Temp_01
	LDA LevelGen_Param
	ASL A
	ASL A
	ASL A
	STA Temp_04
loc_14_DB62:
	LDA TileMem_Offset
	STA Temp_05
	LDA #$00
	STA Temp_06
	LDA Temp_04
	ASL A
	TAX
	LDA LevelGen_ColumnPtrs,X
	STA Temp_02
	LDA LevelGen_F30_B13_Data1,X
	STA Temp_03
loc_14_DB79:
	LDY Temp_06
	LDA (Temp_02),Y
	LDY Temp_05
	STA (TileMem_Ptr),Y
	TYA
	CLC
	ADC #$10
	STA Temp_05
	LDA TileMem_Ptr+1
	ADC #$00
	STA TileMem_Ptr+1
	INC Temp_06
	LDA Temp_06
	CMP #$06
	BNE loc_14_DB79
	LDA Temp_00
	STA TileMem_Ptr
	LDA Temp_01
	STA TileMem_Ptr+1
	LDY TileMem_Offset
	JSR TileMem_StepRight
	STY TileMem_Offset
	LDA TileMem_Ptr
	STA Temp_00
	LDA TileMem_Ptr+1
	STA Temp_01
	INC Temp_04
	LDA Temp_04
	AND #$07
	BNE loc_14_DB62
	RTS
BlockMap_BoxRoom:
	.res 50, $02
	.byte $47, $5C, $5C, $5C, $5C, $5C, $5C, $5C, $5C, $5C, $5C, $5D, $02, $02, $02, $02
	.byte $5E, $4B, $4B, $4B, $4B, $4B, $4B, $4B, $4B, $4B, $4B, $4C, $02, $02, $02, $02
	.byte $5E, $4B, $4B, $4B, $4B, $4B, $4B, $4B, $4B, $4B, $4B, $4C, $02, $02, $02, $02
	.byte $5E, $4B, $4B, $4B, $4B, $4B, $4B, $4B, $4B, $4B, $4B, $4C, $02, $02, $02, $02
	.byte $5E, $4B, $4B, $4B, $4B, $4B, $4B, $4B, $4B, $4B, $4B, $4C, $02, $02, $02, $02
	.byte $5E, $4B, $4B, $4B, $4B, $4B, $4B, $4B, $4B, $4B, $4B, $4C, $02, $02, $02, $02
	.byte $5E, $4B, $4B, $4B, $4B, $4B, $4B, $4B, $4B, $4B, $4B, $4C, $02, $02, $02, $02
	.byte $5E, $4B, $4B, $4B, $4B, $4B, $4B, $4B, $4B, $4B, $4B, $4F, $02, $02, $02, $02
	.byte $4D, $4E, $4E, $4E, $4E, $4E, $4E, $4E, $4E, $4E, $50, $51
	.res 50, $02
	.res 192, $FD
	.byte $FF
LevelGen_F03_B21:
	LDY TileMem_Offset
	LDA #<BlockMap_BoxRoom
	STA Temp_00
	LDA #>BlockMap_BoxRoom
	STA Temp_01
loc_14_DD73:
	LDA (Temp_00),Y
	CMP #$FF
	BEQ loc_14_DD92
	STA (TileMem_Ptr),Y
	INY
	CPY #$00
	BNE loc_14_DD8E
	LDA TileMem_Ptr+1
	CLC
	ADC #$01
	STA TileMem_Ptr+1
	LDA Temp_01
	CLC
	ADC #$01
	STA Temp_01
loc_14_DD8E:
	INX
	JMP loc_14_DD73
loc_14_DD92:
	RTS
LevelGen_SharedData31:
	.byte $80, $40, $20, $10, $08, $04, $02, $01
LevelGen_SharedSub3:
	STX Temp_0B
	STY Temp_0C
	LDA Temp_0E
	AND #$10
	LSR A
	LSR A
	LSR A
	LSR A
	STA Temp_0D
	LDY Temp_0F
	LDA LevelGen_Param
	AND #$F0
Level_UpdateExtras_Sub24_Data1:
	BEQ loc_14_DDBE
	LDA LevelGen_Param
	AND #$0F
	SEC
	SBC Temp_02
	CLC
	ADC Temp_0F
	TAY
loc_14_DDBE:
	TYA
	AND #$F8
	LSR A
	LSR A
	ORA Temp_0D
	STA Temp_0D
	LDA $03C8
	BEQ loc_14_DDD3
	LDA Temp_0D
	CLC
	ADC #$40
	STA Temp_0D
loc_14_DDD3:
	LDA Temp_0C
	AND #$07
	TAX
	LDY Temp_0D
	LDA $7C63,Y
	AND LevelGen_SharedData31,X
	LDX Temp_0B
	LDY Temp_0C
	RTS
; Y = next block to the right in tile memory; past a row's 16th block, moves TileMem_Ptr on to the next screen.
TileMem_StepRight:
	INY
	TYA
	AND #$0F
	BNE loc_14_DDFE
	LDA TileMem_Ptr
	CLC
	ADC #$B0
	STA TileMem_Ptr
	LDA TileMem_Ptr+1
	ADC #$01
	STA TileMem_Ptr+1
	LDA TileMem_Offset
	AND #$F0
	TAY
loc_14_DDFE:
	RTS
Level_InitByTileset_Sub1:
	LDA Temp_0E
	AND #$0F
	TAY
	LDA Temp_0F
	STA $03DC,Y
	LDA LevelGen_Param
	STA $03EC,Y
	RTS
; Level generator F43 of bank 13, F0C of bank 15, F43 of bank 16, F0C of bank 17, F2C of bank 18, F2B of bank 20, F0C of bank 21, V08 of bank 40, V08 of bank 44, V08 of bank 45.
LevelGen_F43_B13:
	LDX #$00
	BEQ loc_14_DE2C
; Level generator F44 of bank 13, F0D of bank 15, F44 of bank 16, F0D of bank 17, F2D of bank 18, F2C of bank 20, F0D of bank 21, V09 of bank 40, V09 of bank 44, V09 of bank 45.
LevelGen_F44_B13:
	LDX #$01
	BNE loc_14_DE2C
; Level generator F45 of bank 13, F0E of bank 15, F45 of bank 16, F0E of bank 17, F2E of bank 18, F2D of bank 20, F0E of bank 21, V0A of bank 40, V0A of bank 44, V0A of bank 45.
LevelGen_F45_B13:
	LDX #$02
	BNE loc_14_DE2C
; Level generator F46 of bank 13, F0F of bank 15, F46 of bank 16, F0F of bank 17, F2F of bank 18, F2E of bank 20, F0F of bank 21, V0B of bank 40, V0B of bank 44, V0B of bank 45.
LevelGen_F46_B13:
	LDX #$03
	BNE loc_14_DE2C
LevelGen_SharedData32:
	.byte $80, $80, $80, $80, $8A, $8A, $8A, $8A, $AD, $AE, $BA, $BB
loc_14_DE2C:
	LDY TileMem_Offset
	LDA (TileMem_Ptr),Y
	CMP #$FE
	BNE loc_14_DE46
	LDA $03FC
	AND BitMask_Low4,X
	PHP
	LDA #$FE
	PLP
	BEQ loc_14_DE43
	LDA #$D7
loc_14_DE43:
	STA (TileMem_Ptr),Y
	RTS
loc_14_DE46:
	LDA TileMem_Ptr
	STA Temp_00
	LDA TileMem_Ptr+1
	STA Temp_01
	LDY #$00
	LDA Level_Tileset
	CMP #$06
	BNE loc_14_DE59
	LDY #$04
loc_14_DE59:
	LDA $03FC
	AND BitMask_High4,X
	BEQ loc_14_DE63
	LDY #$08
loc_14_DE63:
	TYA
	TAX
	LDY TileMem_Offset
loc_14_DE68:
	LDA LevelGen_SharedData32,X
	STA (TileMem_Ptr),Y
	JSR TileMem_StepRight
	INX
	TXA
	AND #$01
	BNE loc_14_DE90
	LDA Temp_00
	STA TileMem_Ptr
	LDA Temp_01
	STA TileMem_Ptr+1
	LDA TileMem_Offset
	CLC
	ADC #$10
	STA TileMem_Offset
	TAY
	LDA TileMem_Ptr+1
	ADC #$00
	STA TileMem_Ptr+1
	STA Temp_01
loc_14_DE90:
	TXA
	AND #$03
	BNE loc_14_DE68
	RTS
LevelGen_SharedData33:
	.byte $AC, $A8, $A7
LevelGen_SharedData34:
	.byte $A6, $AB, $9A
LevelGen_SharedData35:
	.byte $BF, $AA, $A9, $A1, $9E, $9B, $A2, $9F, $9C, $A3, $A0, $9D, $1C, $34, $33, $1E
	.byte $37, $26, $1D, $36, $35
; Level generator V50 of bank 13, V50 of bank 16.
LevelGen_V50_B13:
	LDX #$14
	BNE loc_14_DEC2
; Level generator V4C of bank 13, V4C of bank 16, V09 of bank 21.
LevelGen_V4C_B13:
	LDA Level_Tileset
	CMP #$02
	BNE loc_14_DEC0
	LDX #$0B
	BNE loc_14_DEC2
loc_14_DEC0:
	LDX #$02
loc_14_DEC2:
	LDY #$00
	LDA (Level_LayoutPtr),Y
	STA Temp_02
	LDA Level_LayoutPtr
	CLC
	ADC #$01
	STA Level_LayoutPtr
	LDA Level_LayoutPtr+1
	ADC #$00
	STA Level_LayoutPtr+1
loc_14_DED5:
	LDY TileMem_Offset
	LDA #$01
	CPX #$0A
	BEQ loc_14_DEE6
	CPX #$13
	BEQ loc_14_DEE6
	CPX #$01
	BNE loc_14_DEEB
loc_14_DEE6:
	LDA LevelGen_Param
	AND #$0F
loc_14_DEEB:
	STA Temp_03
loc_14_DEED:
	LDA Temp_03
	BEQ loc_14_DF3D
	LDA TileMem_Ptr
	STA Temp_00
	LDA TileMem_Ptr+1
	STA Temp_01
	LDA Temp_02
	STA Temp_04
	LDA LevelGen_SharedData33,X
	JSR LevelGen_SharedSub4
	JSR TileMem_StepRight
loc_14_DF06:
	LDA Temp_04
	BEQ loc_14_DF18
	LDA LevelGen_SharedData34,X
	JSR LevelGen_SharedSub4
	JSR TileMem_StepRight
	DEC Temp_04
	JMP loc_14_DF06
loc_14_DF18:
	LDA LevelGen_SharedData35,X
	JSR LevelGen_SharedSub4
	LDA Temp_00
	STA TileMem_Ptr
	LDA Temp_01
	STA TileMem_Ptr+1
	LDA TileMem_Offset
	CLC
	ADC #$10
	STA TileMem_Offset
	TAY
	LDA TileMem_Ptr+1
	ADC #$00
	STA TileMem_Ptr+1
	STA Temp_01
	DEC Temp_03
	JMP loc_14_DEED
loc_14_DF3D:
	CPX #$12
	BEQ loc_14_DF48
	CPX #$09
	BEQ loc_14_DF48
	DEX
	BPL loc_14_DED5
loc_14_DF48:
	RTS
LevelGen_SharedSub4:
	PHA
	CMP (TileMem_Ptr),Y
	BEQ loc_14_DF83
	LDA Level_Tileset
	CMP #$02
	BNE loc_14_DF65
	LDA (TileMem_Ptr),Y
	CMP #$9B
	BCC loc_14_DF83
	CMP #$A4
	BCS loc_14_DF83
	PLA
	LDA #$9F
	PHA
	BNE loc_14_DF83
loc_14_DF65:
	LDA (TileMem_Ptr),Y
	CMP #$99
	BCC loc_14_DF75
	CMP #$C0
	BCS loc_14_DF75
	PLA
	LDA #$AB
	PHA
	BNE loc_14_DF83
loc_14_DF75:
	LDA (TileMem_Ptr),Y
	CMP #$1C
	BCC loc_14_DF83
	CMP #$38
	BCS loc_14_DF83
	PLA
	LDA #$37
	PHA
loc_14_DF83:
	PLA
	STA (TileMem_Ptr),Y
	RTS
LevelGen_SharedData36:
	.byte $85, $89
; Level generator V2B of bank 13, V2B of bank 16, V3C of bank 21.
LevelGen_V2B_B13:
	LDX #$00
	LDY TileMem_Offset
LevelGen_SharedSub5:
	LDA LevelGen_Param
	AND #$0F
	STA Temp_03
loc_14_DF95:
	LDA LevelGen_SharedData36,X
	STA (TileMem_Ptr),Y
	JSR TileMem_StepDown
	DEC Temp_03
	BPL loc_14_DF95
	RTS
LevelGen_F48_B13_Data1:
	.byte $0B, $07, $08, $09, $0A, $06, $0A, $07, $0B, $07, $08, $09, $0A, $08, $0A, $07
; Level generator F48 of bank 13, F48 of bank 16.
LevelGen_F48_B13:
	LDA #$FF
	STA $05CD
	LDA #$04
	STA Temp_0D
loc_14_DFBB:
	JSR Random_Next
	LDA Random_Bytes+1
	AND #$1F
	CMP #$18
	BCC loc_14_DFCA
	SEC
	SBC #$17
loc_14_DFCA:
	STA Temp_0E
	LDA Random_Bytes+2
	TAX
	AND #$F0
	CMP #$F0
	BNE loc_14_DFDB
	TXA
	CLC
	ADC #$20
	TAX
loc_14_DFDB:
	STX Temp_0F
	TXA
	CLC
	ADC Temp_0D
	AND #$0F
	PHA
	JSR TileMem_SetPos
	PLA
	TAX
	LDY TileMem_Offset
	LDA LevelGen_F48_B13_Data1,X
	STA (TileMem_Ptr),Y
	DEC $05CD
	BNE loc_14_DFBB
	DEC a:Temp_0D
	BNE loc_14_DFBB
	RTS
	.byte $FF, $FF, $FF, $FF
