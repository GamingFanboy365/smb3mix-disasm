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
dat_14_C400:
	.byte $32, $50, $AD, $C1, $32, $50, $AD, $C1
loc_14_C408:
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
dat_14_C447:
	.word loc_14_C56D
	.word loc_14_C572
	.word loc_14_C57A
	.word loc_14_C830
	.word loc_14_C591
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
	.word loc_14_C63E
LevelGen_B14_Fixed:
	LDA Temp_0E
	AND #$E0
	LSR A
	CLC
	ADC LevelGen_Param
	TAX
	JSR JumpTable_Dispatch
dat_14_C486:
	.word loc_14_C5A7
	.word loc_14_C5B4
	.word loc_14_C5D2
	.word loc_14_C5E4
Layout_B14_Ptrs:
	.word dat_14_C4A6
	.word dat_14_C4A6
	.word dat_14_C4A6
	.word dat_14_C4A6
	.word dat_14_C4A6
	.word dat_14_C4A6
	.word dat_14_C4A6
	.word dat_14_C55D
	.word dat_14_C4A6
	.word dat_14_C4A6
	.word dat_14_C4A6
	.word dat_14_C508
dat_14_C4A6:
	.byte $00, $00, $00, $00, $20, $00, $0C, $12, $06, $00, $03, $03, $01, $00, $00, $01
	.byte $0E, $01, $03, $00, $25, $03, $0A, $25, $06, $04, $27, $07, $00, $21, $07, $0E
	.byte $21, $0A, $00, $25, $0A, $0A, $25, $0B, $00, $00, $0B, $0E, $01, $FF, $00, $00
	.byte $00, $00, $20, $00, $0C, $12, $06, $00, $03, $03, $00, $03, $49, $01, $01, $4D
	.byte $02, $00, $4F, $03, $00, $4F, $04, $00, $45, $04, $0A, $45, $05, $00, $42, $05
	.byte $0D, $42, $06, $00, $40, $06, $0F, $40, $07, $04, $37, $0A, $00, $35, $0A, $0A
	.byte $35, $FF
dat_14_C508:
	.byte $00, $00, $00, $00, $20, $01, $0C, $12, $06, $00, $03, $03, $01, $07, $5B, $01
	.byte $08, $5B, $02, $03, $02, $02, $05, $02, $02, $0A, $02, $02, $0C, $02, $03, $00
	.byte $16, $03, $09, $16, $07, $01, $02, $07, $03, $02, $07, $05, $02, $07, $0A, $02
	.byte $07, $0C, $02, $07, $0E, $02, $08, $00, $16, $08, $09, $16, $0C, $02, $02, $0C
	.byte $0D, $02, $01, $00, $00, $01, $0E, $01, $0C, $0B, $02, $0C, $04, $02, $0B, $00
	.byte $00, $0B, $0E, $01, $FF
dat_14_C55D:
	.byte $00, $00, $00, $00, $20, $00, $0C, $12, $06, $00, $03, $03, $29, $07, $A3, $FF
loc_14_C56D:
	LDX #$00
	JMP loc_14_C57C
loc_14_C572:
	LDX #$01
	JMP loc_14_C57C
LevelGen_B14_Variable_Data2:
	.byte $50, $C1, $51
loc_14_C57A:
	LDX #$02
loc_14_C57C:
	LDA LevelGen_Param
	AND #$0F
	STA Temp_00
	LDY TileMem_Offset
loc_14_C586:
	LDA LevelGen_B14_Variable_Data2,X
	STA (TileMem_Ptr),Y
	INY
	DEC Temp_00
	BPL loc_14_C586
	RTS
loc_14_C591:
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
loc_14_C5A7:
	LDX #$00
	JMP loc_14_C5B6
LevelGen_B14_Fixed_Data1:
	.byte $81, $80, $83, $82, $80, $81, $82, $83
loc_14_C5B4:
	LDX #$04
loc_14_C5B6:
	LDY TileMem_Offset
loc_14_C5B9:
	LDA LevelGen_B14_Fixed_Data1,X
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
loc_14_C5D2:
	LDY TileMem_Offset
	LDA #$BC
	STA (TileMem_Ptr),Y
	RTS
LevelGen_B14_Fixed_Data2:
	.byte $02, $44, $45, $45, $46, $02, $49, $4B, $4B, $4C
loc_14_C5E4:
	LDX #$00
loc_14_C5E6:
	LDY TileMem_Offset
	LDA #$04
	STA Temp_00
loc_14_C5ED:
	LDA LevelGen_B14_Fixed_Data2,X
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
loc_14_C606:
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
loc_14_C61C:
	RTS
loc_14_C61D:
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
dat_14_C634:
	.byte $AD
dat_14_C635:
	.byte $AE, $B1, $B2, $AF, $B0, $B3, $B4, $BD, $BE
loc_14_C63E:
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
	LDA dat_14_C634,X
	STA (TileMem_Ptr),Y
	JSR TileMem_StepRight
	LDA dat_14_C635,X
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
loc_14_C698:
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
	LDA dat_14_C634,X
	STA (TileMem_Ptr),Y
	JSR TileMem_StepRight
	LDA dat_14_C635,X
	STA (TileMem_Ptr),Y
	RTS
loc_14_C6EE:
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
	CMP dat_14_C634,X
	BEQ loc_14_C719
	LDA dat_14_C634,X
	STA (TileMem_Ptr),Y
	JSR TileMem_StepRight
	LDA dat_14_C635,X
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
	LDA dat_14_C634,X
	STA (TileMem_Ptr),Y
	JSR TileMem_StepRight
	LDA dat_14_C635,X
	STA (TileMem_Ptr),Y
	RTS
loc_14_C755:
	LDX #$08
	LDA LevelGen_Param
	AND #$0F
	STA Temp_02
	JMP loc_14_C6AA
dat_14_C761:
	.byte $B7, $B7, $B7
dat_14_C764:
	.byte $B5, $B6, $BF
loc_14_C767:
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
	LDA dat_14_C761,X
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
	LDA dat_14_C764,X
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
loc_14_C7CC:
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
	LDA dat_14_C761,X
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
	LDA dat_14_C764,X
	STA (TileMem_Ptr),Y
	RTS
loc_14_C82B:
	LDX #$02
	JMP loc_14_C772
loc_14_C830:
	LDA LevelGen_Param
	AND #$0F
	STA Temp_02
	LDY TileMem_Offset
loc_14_C83A:
	LDX #$41
	JSR sub_14_DD9B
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
dat_14_C852:
	.byte $81, $82, $F0, $8A, $8B, $F0, $8A, $8B, $37, $86, $87, $55, $86, $87, $7C, $A0
	.byte $A1, $F0, $8A, $8B, $3A, $8B, $8C, $A9
dat_14_C86A:
	.byte $01, $03, $04, $05, $07, $09, $0C, $0E, $0F
dat_14_C873:
	.byte $00, $03, $06, $09, $0C, $0F, $12, $03, $15
loc_14_C87C:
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
	LDA dat_14_C86A,X
	CMP Level_Tileset
	BEQ loc_14_C89E
	DEX
	BPL loc_14_C893
loc_14_C89E:
	LDA dat_14_C873,X
	TAX
	LDA dat_14_C852,X
	STA (TileMem_Ptr),Y
	JSR TileMem_StepDown
	INX
	LDA #$07
	STA Temp_02
loc_14_C8AF:
	LDA dat_14_C852,X
	STA (TileMem_Ptr),Y
	JSR TileMem_StepDown
	DEC Temp_02
	BNE loc_14_C8AF
	INX
	LDA dat_14_C852,X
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
dat_14_C8D5:
	.byte $60, $61, $62, $64, $65, $66, $68, $69, $6A, $6C, $6D, $6E, $6F, $70, $44, $45
	.byte $03, $2F, $30, $31, $73, $74, $75, $46, $F2, $65, $65, $65, $65, $65, $66, $6B
	.byte $6B, $6B, $6B, $6D, $6E, $6F, $70, $44, $45, $03, $2E, $2E, $2E, $65, $65, $65
	.byte $46, $F2, $FE
loc_14_C908:
	LDX #$32
	BNE loc_14_C91C
loc_14_C90C:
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
	JSR sub_14_DD9B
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
	LDA dat_14_C8D5,X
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
loc_14_C95E:
	LDX #$02
	BNE loc_14_C968
loc_14_C962:
	LDX #$01
	BNE loc_14_C968
loc_14_C966:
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
	LDA dat_62_8360,Y
	CLC
	ADC Temp_00
loc_14_C988:
	LDY TileMem_Offset
	STA (TileMem_Ptr),Y
	RTS
loc_14_C98E:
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
	JSR sub_14_C9A9
	LDX #$08
	JMP loc_14_C9CD
sub_14_C9A9:
	CLC
	ADC $04BD
	STA $04BD
	LDA $04BE
	ADC #$00
	STA $04BE
loc_14_C9B8:
	RTS
dat_14_C9B9:
	.byte $67, $63, $6B, $79, $BC, $2E, $72, $40, $01
loc_14_C9C2:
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
	JSR sub_14_DD9B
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
	LDA dat_14_C9B9,X
	STA (TileMem_Ptr),Y
loc_14_C9F9:
	JSR TileMem_StepRight
	DEC Temp_02
	BPL loc_14_C9D7
	RTS
dat_14_CA01:
	.byte $80, $90, $91, $80, $80, $90, $93, $95, $90, $91, $94, $92, $93, $98, $95, $94
	.byte $98, $98, $98, $95, $FF, $80, $90, $91, $80, $80, $94, $92, $91, $90, $93, $98
	.byte $95, $FF, $80, $80, $90, $91, $80, $80, $80, $80, $94, $92, $91, $80, $80, $80
	.byte $94, $98, $95, $80, $80, $90, $93, $98, $95, $80, $90, $93, $98, $98, $95, $80
	.byte $94, $98, $98, $98, $95, $80, $94, $98, $98, $98, $92, $91, $94, $98, $98, $98
	.byte $98, $95, $FF
dat_14_CA54:
	.byte $04, $03, $05
loc_14_CA57:
	LDX #$00
	LDY #$00
	JMP loc_14_CA69
loc_14_CA5E:
	LDX #$15
	LDY #$01
	JMP loc_14_CA69
loc_14_CA65:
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
	LDA dat_14_CA54,Y
	STA Temp_02
	LDY TileMem_Offset
loc_14_CA7D:
	LDA dat_14_CA01,X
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
	LDA dat_14_CA01,X
	CMP #$FF
	BNE loc_14_CA73
	RTS
dat_14_CADD:
	.byte $C8, $09
loc_14_CADF:
	JSR sub_14_CBC3
loc_14_CAE2:
	LDA dat_14_CADD,X
	STA (TileMem_Ptr),Y
	JSR TileMem_StepRight
	DEC Temp_02
	BPL loc_14_CAE2
	RTS
dat_14_CAEF:
	.byte $C9, $0A
loc_14_CAF1:
	JSR sub_14_CBC3
loc_14_CAF4:
	LDA dat_14_CAEF,X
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
dat_14_CB09:
	.byte $CA, $0B
loc_14_CB0B:
	JSR sub_14_CBC3
loc_14_CB0E:
	LDA dat_14_CB09,X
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
dat_14_CB29:
	.byte $CB, $0C
loc_14_CB2B:
	JSR sub_14_CBC3
loc_14_CB2E:
	LDA dat_14_CB29,X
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
dat_14_CB49:
	.byte $CC, $0D
dat_14_CB4B:
	.byte $CD, $0E
loc_14_CB4D:
	JSR sub_14_CBC3
loc_14_CB50:
	LDA dat_14_CB49,X
	STA (TileMem_Ptr),Y
	TYA
	CLC
	ADC #$10
	TAY
	LDA TileMem_Ptr+1
	ADC #$00
	STA TileMem_Ptr+1
	LDA dat_14_CB4B,X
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
dat_14_CB7B:
	.byte $CE, $0F
dat_14_CB7D:
	.byte $CF, $10
loc_14_CB7F:
	JSR sub_14_CBC3
loc_14_CB82:
	LDA dat_14_CB7B,X
	STA (TileMem_Ptr),Y
	TYA
	CLC
	ADC #$10
	TAY
	LDA TileMem_Ptr+1
	ADC #$00
	STA TileMem_Ptr+1
	LDA dat_14_CB7D,X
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
sub_14_CBC3:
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
dat_14_CBD9:
	.byte $94, $95, $C4, $C5, $DA, $DB
loc_14_CBDF:
	LDX #$04
	BNE loc_14_CBE9
loc_14_CBE3:
	LDX #$02
	BNE loc_14_CBE9
loc_14_CBE7:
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
	LDA dat_14_CBD9,X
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
loc_14_CC44:
	LDX #$00
	BEQ loc_14_CC56
LevelGen_B21_Variable_Data1:
	.byte $84, $81
LevelGen_B21_Variable_Data2:
	.byte $86, $82
LevelGen_B21_Variable_Data3:
	.byte $87, $83
LevelGen_B21_Variable_Data4:
	.byte $92, $8F
LevelGen_B21_Variable_Data5:
	.byte $91, $8D
LevelGen_B21_Variable_Data6:
	.byte $8B, $8C
loc_14_CC54:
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
	LDA LevelGen_B21_Variable_Data1,X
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
	CMP LevelGen_B21_Variable_Data6,X
	BNE loc_14_CC8B
	LDA LevelGen_B21_Variable_Data2,X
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
	LDA LevelGen_B21_Variable_Data3,X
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
	LDA LevelGen_B21_Variable_Data4,X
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
	CMP LevelGen_B21_Variable_Data6,X
	BNE loc_14_CCE5
	LDA LevelGen_B21_Variable_Data5,X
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
loc_14_CD1D:
LevelGen_B44_Fixed_Data1 = * + 1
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
loc_14_CD68:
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
dat_14_CDA8:
	.byte $04, $05
dat_14_CDAA:
	.byte $F1, $C1
loc_14_CDAC:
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
	LDA dat_14_CDA8,X
dat_14_CDCD:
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
	LDA dat_14_CDAA,X
	CMP #$C1
	BEQ loc_14_CE04
	STA (TileMem_Ptr),Y
	JSR TileMem_StepRight
	DEC Temp_03
	BPL loc_14_CDF4
loc_14_CE04:
	RTS
dat_14_CE05:
	.byte $E0, $DB, $DC, $DD, $D8, $F0, $7A, $4C, $D0, $D1, $49, $4E, $A9, $01
dat_14_CE13:
	.byte $E1, $DE, $DE, $DE, $D9, $F0, $7B, $4D, $D0, $D1, $4A, $4F, $A9, $01
loc_14_CE21:
	LDX #$0D
	BNE loc_14_CE30
loc_14_CE25:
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
	JSR sub_14_C9A9
	DEC Temp_05
	BPL loc_14_CE6D
loc_14_CE79:
	LDY TileMem_Offset
loc_14_CE7C:
	LDA dat_14_CE05,X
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
	LDA dat_14_CE13,X
	STA (TileMem_Ptr),Y
	JSR TileMem_StepRight
	DEC Temp_04
	LDA Temp_04
	CMP #$FF
	BNE loc_14_CEAF
	JMP loc_14_CE8C
loc_14_CEC2:
	LDX #$01
	BNE loc_14_CECA
dat_14_CEC6:
	.byte $2C, $2D
loc_14_CEC8:
	LDX #$00
loc_14_CECA:
	LDA LevelGen_Param
	AND #$0F
	STA Temp_02
	LDY TileMem_Offset
loc_14_CED4:
	LDA dat_14_CEC6,X
	STA (TileMem_Ptr),Y
	JSR TileMem_StepRight
	DEC Temp_02
	BPL loc_14_CED4
	RTS
loc_14_CEE1:
	LDX #$02
	LDA LevelGen_Param
	JMP loc_14_CEF9
dat_14_CEE9:
	.byte $34, $35, $F4
loc_14_CEEC:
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
	LDA dat_14_CEE9,X
	STA (TileMem_Ptr),Y
	JSR TileMem_StepRight
	DEC Temp_02
	BPL loc_14_CF00
	RTS
loc_14_CF0D:
	LDY TileMem_Offset
	LDA #$06
	STA (TileMem_Ptr),Y
	RTS
loc_14_CF15:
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
LevelGen_B15_Variable_Data1:
	.byte $26, $25, $27, $54, $53, $55, $A1, $A0, $A2, $E3, $E2, $E4
LevelGen_B15_Variable_Data2:
	.byte $07, $09, $08, $47, $49, $48, $87, $89, $88, $C7, $C9, $C8
LevelGen_B15_Variable_Data3:
	.byte $0D, $0A, $0E, $4D, $4A, $4E, $8D, $8A, $8E, $CD, $CA, $CE
LevelGen_B15_Variable_Data4:
	.byte $07, $09, $0A, $0D, $47, $49, $4A, $4D, $87, $89, $8A, $8D, $C7, $C9, $CA, $CD
	.byte $90, $94, $91, $95, $92, $96, $93, $97, $98
LevelGen_B15_Variable_Data5:
	.byte $0C, $0C, $0F, $0F, $4C, $4C, $4F, $4F, $8C, $8C, $8F, $8F, $CC, $CC, $CF, $CF
	.byte $99, $9E, $9A, $9F, $9B, $9E, $9C, $9E, $9E, $00, $40, $80, $C0
LevelGen_B15_Variable_Data6:
	.byte $00, $03, $06, $09
loc_14_CF87:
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
	ADC LevelGen_B15_Variable_Data6,X
	STA Temp_0C
	TAX
	LDA LevelGen_Param
	AND #$C0
	STA Temp_01
	LDY TileMem_Offset
	LDA LevelGen_B15_Variable_Data1,X
	STA (TileMem_Ptr),Y
loc_14_CFB3:
	JSR TileMem_StepDown
	LDA (TileMem_Ptr),Y
	CMP #$56
	BEQ loc_14_CFCA
	CMP #$58
	BEQ loc_14_CFCA
	LDX Temp_0C
	LDA LevelGen_B15_Variable_Data2,X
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
	LDA LevelGen_B15_Variable_Data3,X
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
	CMP LevelGen_B15_Variable_Data4,X
	BEQ loc_14_D062
	DEX
	BPL loc_14_D055
	LDA #$C4
	JMP loc_14_D065
loc_14_D062:
	LDA LevelGen_B15_Variable_Data5,X
loc_14_D065:
	STA (TileMem_Ptr),Y
	JMP loc_14_D043
LevelGen_B15_Variable_Data7:
	.byte $26, $0D, $C2, $54, $4D, $C2, $A1, $8D, $C2, $E3, $CD, $C2
LevelGen_B15_Variable_Data8:
	.byte $25, $0A, $C5, $53, $4A, $C5, $A0, $8A, $C5, $E2, $CA, $C5
LevelGen_B15_Variable_Data9:
	.byte $27, $0E, $C5, $55, $4E, $C5, $A2, $8E, $C5, $E4, $CE, $C5
LevelGen_B15_Variable_Data10:
	.byte $C0, $C4, $C3, $C0, $C4, $C3, $C0, $C4, $C3, $C0, $C4, $C3
loc_14_D09A:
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
	ADC LevelGen_B15_Variable_Data6,X
	TAX
	LDY TileMem_Offset
	LDA LevelGen_B15_Variable_Data7,X
	STA (TileMem_Ptr),Y
	JSR TileMem_StepRight
	DEC Temp_05
loc_14_D0D2:
	LDA LevelGen_B15_Variable_Data8,X
	STA (TileMem_Ptr),Y
	JSR TileMem_StepRight
	DEC Temp_05
	LDA Temp_05
	CMP #$01
	BNE loc_14_D0D2
	LDA LevelGen_B15_Variable_Data9,X
	STA (TileMem_Ptr),Y
	JSR TileMem_StepRight
	LDA LevelGen_B15_Variable_Data10,X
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
LevelGen_B15_Fixed_Data1:
	.byte $10, $11, $12
loc_14_D118:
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
	JSR sub_62_97E0
	PLA
	TAX
	LDY TileMem_Offset
	LDA LevelGen_B15_Fixed_Data1,X
	STA (TileMem_Ptr),Y
	DEC $05CD
	BPL loc_14_D11D
	RTS
loc_14_D15D:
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
loc_14_D18B:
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
loc_14_D19F:
	LDX #$00
	BEQ loc_14_D1B1
LevelGen_B15_Variable_Data11:
	.byte $5A, $5B, $F8, $F9
LevelGen_B15_Variable_Data12:
	.byte $80, $80, $DE, $DE
LevelGen_B15_Variable_Data13:
	.byte $58, $59, $F6, $F7
loc_14_D1AF:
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
	LDA LevelGen_B15_Variable_Data11,X
	STA (TileMem_Ptr),Y
	JMP loc_14_D1D4
loc_14_D1CF:
	LDA LevelGen_B15_Variable_Data12,X
	STA (TileMem_Ptr),Y
loc_14_D1D4:
	JSR TileMem_StepRight
	DEC Temp_03
	BNE loc_14_D1CF
	LDA LevelGen_B15_Variable_Data13,X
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
LevelGen_B15_Variable_Data14:
	.byte $58
LevelGen_B15_Variable_Data15:
	.byte $56
LevelGen_B15_Variable_Data16:
	.byte $5A, $F6, $F4, $F8
LevelGen_B15_Variable_Data17:
	.byte $59
LevelGen_B15_Variable_Data18:
	.byte $57
LevelGen_B15_Variable_Data19:
	.byte $5B, $F7, $F5, $F9
LevelGen_B15_Variable_Data20:
	.byte $00, $03
loc_14_D20E:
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
	LDX LevelGen_B15_Variable_Data20,Y
	PLA
	AND #$0F
	STA Temp_03
	LDA Temp_02
	STA Temp_04
	LDY TileMem_Offset
	LDA LevelGen_B15_Variable_Data14,X
	STA (TileMem_Ptr),Y
	JSR TileMem_StepRight
	DEC Temp_04
	BEQ loc_14_D25C
loc_14_D250:
	LDA LevelGen_B15_Variable_Data15,X
	STA (TileMem_Ptr),Y
	JSR TileMem_StepRight
	DEC Temp_04
	BNE loc_14_D250
loc_14_D25C:
	LDA LevelGen_B15_Variable_Data16,X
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
	LDA LevelGen_B15_Variable_Data17,X
	STA (TileMem_Ptr),Y
	JSR TileMem_StepRight
	DEC Temp_04
	BEQ loc_14_D29B
loc_14_D28F:
	LDA LevelGen_B15_Variable_Data18,X
	STA (TileMem_Ptr),Y
	JSR TileMem_StepRight
	DEC Temp_04
	BNE loc_14_D28F
loc_14_D29B:
	LDA LevelGen_B15_Variable_Data19,X
	STA (TileMem_Ptr),Y
loc_14_D2A0:
	DEC Temp_03
	BPL loc_14_D261
	RTS
LevelGen_B15_Variable_Data21:
	.byte $1F, $22
LevelGen_B15_Variable_Data22:
	.byte $20, $23
LevelGen_B15_Variable_Data23:
	.byte $21, $24
loc_14_D2AB:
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
	LDA LevelGen_B15_Variable_Data21,X
	JMP loc_14_D2CC
loc_14_D2C9:
	LDA LevelGen_B15_Variable_Data22,X
loc_14_D2CC:
	STA (TileMem_Ptr),Y
	JSR TileMem_StepRight
	DEC Temp_03
	BNE loc_14_D2C9
	LDA LevelGen_B15_Variable_Data23,X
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
dat_14_D306:
	.byte $33, $A7, $F5, $35, $A9, $F7, $1C, $AC, $FA, $1D, $BF, $FB
loc_14_D312:
	LDX LevelGen_Param
	LDY TileMem_Offset
	LDA dat_14_D306,X
	STA (TileMem_Ptr),Y
	RTS
dat_14_D31E:
	.byte $37, $AB, $AB
dat_14_D321:
	.byte $27, $9B, $E4
dat_14_D324:
	.byte $25, $99, $E2
dat_14_D327:
	.byte $1F, $A0, $E9
dat_14_D32A:
	.byte $20, $A1, $EA
loc_14_D32D:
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
	LDA dat_14_D31E,X
	STA (TileMem_Ptr),Y
	JSR TileMem_StepRight
	DEC Temp_04
	BNE loc_14_D355
loc_14_D361:
	LDA dat_14_D321,X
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
loc_14_D386:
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
	LDA dat_14_D324,X
	STA (TileMem_Ptr),Y
	JMP loc_14_D3B9
loc_14_D3B4:
	LDA dat_14_D31E,X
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
loc_14_D406:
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
	LDA dat_14_D327,X
	STA (TileMem_Ptr),Y
	JMP loc_14_D435
loc_14_D430:
	LDA dat_14_D31E,X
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
loc_14_D477:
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
	LDA dat_14_D31E,X
	STA (TileMem_Ptr),Y
	JSR TileMem_StepRight
	DEC Temp_04
	BNE loc_14_D49B
loc_14_D4A7:
	LDA dat_14_D32A,X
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
dat_14_D4CA:
	.byte $2A, $9E, $E7
dat_14_D4CD:
	.byte $2B, $9F, $E8
loc_14_D4D0:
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
	LDA dat_14_D31E,X
	STA (TileMem_Ptr),Y
	JSR TileMem_StepRight
	LDA dat_14_D31E,X
	STA (TileMem_Ptr),Y
	JSR TileMem_StepRight
	DEC Temp_04
	BNE loc_14_D4F8
loc_14_D50C:
	LDA dat_14_D4CA,X
	STA (TileMem_Ptr),Y
	JSR TileMem_StepRight
	LDA dat_14_D4CD,X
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
dat_14_D539:
	.byte $28, $9C, $E5
dat_14_D53C:
	.byte $29, $9D, $E6
loc_14_D53F:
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
	LDA dat_14_D539,X
	STA (TileMem_Ptr),Y
	JSR TileMem_StepRight
	LDA dat_14_D53C,X
	STA (TileMem_Ptr),Y
	JMP loc_14_D582
loc_14_D575:
	LDA dat_14_D31E,X
	STA (TileMem_Ptr),Y
	JSR TileMem_StepRight
	LDA dat_14_D31E,X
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
dat_14_D5CD:
	.byte $21, $A2, $EB
dat_14_D5D0:
	.byte $22, $A3, $EC
loc_14_D5D3:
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
	LDA dat_14_D5CD,X
	STA (TileMem_Ptr),Y
	JSR TileMem_StepRight
	LDA dat_14_D5D0,X
	STA (TileMem_Ptr),Y
	JMP loc_14_D612
loc_14_D605:
	LDA dat_14_D31E,X
	STA (TileMem_Ptr),Y
	JSR TileMem_StepRight
	LDA dat_14_D31E,X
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
dat_14_D658:
	.byte $23, $A4, $ED
dat_14_D65B:
	.byte $24, $A5, $EE
loc_14_D65E:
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
	LDA dat_14_D31E,X
	STA (TileMem_Ptr),Y
	JSR TileMem_StepRight
	LDA dat_14_D31E,X
	STA (TileMem_Ptr),Y
	JSR TileMem_StepRight
	DEC Temp_04
	BNE loc_14_D682
loc_14_D696:
	LDA dat_14_D658,X
	STA (TileMem_Ptr),Y
	JSR TileMem_StepRight
	LDA dat_14_D65B,X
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
dat_14_D6C1:
	.byte $34, $A8, $A8, $36, $AA, $AA
loc_14_D6C7:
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
	LDA dat_14_D6C1,X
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
loc_14_D6F0:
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
dat_14_D70A:
	.byte $37, $AB, $AB, $26, $9A, $E3
dat_14_D710:
	.byte $37, $AB, $AB, $37, $AB, $F9
loc_14_D716:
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
	LDA dat_14_D70A,X
	STA (TileMem_Ptr),Y
	JSR TileMem_StepRight
	DEC Temp_03
	LDA Temp_03
	CMP #$FF
	BNE loc_14_D749
	JMP loc_14_D76C
loc_14_D75C:
	LDA dat_14_D710,X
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
dat_14_D78F:
	.byte $37, $AB, $AB
dat_14_D792:
	.byte $1E, $A6, $F4
loc_14_D795:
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
	LDA dat_14_D78F,X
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
	LDA dat_14_D792,X
	STA (TileMem_Ptr),Y
	JSR TileMem_StepRight
	DEC Temp_03
	LDA Temp_03
	CMP #$FF
	BNE loc_14_D801
	RTS
dat_14_D812:
	.byte $02, $86, $C3, $D6
dat_14_D816:
	.byte $02, $86, $C3, $C3
loc_14_D81A:
	LDA LevelGen_Param
	PHA
	LDX #$03
	BNE loc_14_D82E
loc_14_D822:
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
	LDA dat_14_D816,X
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
	LDA dat_14_D812,X
	STA (TileMem_Ptr),Y
	JSR TileMem_StepRight
	DEC Temp_04
	LDA Temp_04
	CMP #$FF
	BNE loc_14_D889
	RTS
; No caller found.
sub_14_D89A:
	LDA #$0E
	STA Music_Request
loc_14_D89F:
	JMP loc_14_D89F
; No caller found.
sub_14_D8A2:
	RTS
dat_14_D8A3:
	.byte $80, $02, $86, $C0, $00
loc_14_D8A8:
	LDX #$04
	BNE loc_14_D8B3
loc_14_D8AC:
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
	LDA dat_14_D8A3,X
	JSR TileMem_SetAllScreens
	CPY #$00
	BNE loc_14_D8C8
loc_14_D8D2:
	LDA dat_14_D8A3,X
	JSR TileMem_SetAllScreensLow
	INY
	CPY #$F0
	BNE loc_14_D8D2
	RTS
loc_14_D8DE:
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
dat_14_D8FF:
	.byte $87, $48
loc_14_D901:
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
	LDA dat_14_D8FF,X
	STA (TileMem_Ptr),Y
	JSR TileMem_StepRight
	DEC Temp_03
	BPL loc_14_D919
loc_14_D925:
	RTS
dat_14_D926:
	.byte $0C, $88, $89
loc_14_D929:
	LDX LevelGen_Param
	LDY TileMem_Offset
	LDA dat_14_D926,X
	STA (TileMem_Ptr),Y
	RTS
dat_14_D935:
	.byte $35, $AA, $AA, $AA, $AB, $AB
dat_14_D93B:
	.byte $02
dat_14_D93C:
	.byte $86
dat_14_D93D:
	.byte $86
dat_14_D93E:
	.byte $86
dat_14_D93F:
	.byte $9B
dat_14_D940:
	.byte $AB
dat_14_D941:
	.byte $A0
dat_14_D942:
	.byte $02
dat_14_D943:
	.byte $86
dat_14_D944:
	.byte $86
dat_14_D945:
	.byte $86
dat_14_D946:
	.byte $86
dat_14_D947:
	.byte $86
dat_14_D948:
	.byte $A9, $AB, $AB, $AB, $AB, $AB
dat_14_D94E:
	.byte $33, $A8, $A8, $A0
dat_14_D952:
	.byte $86, $86, $9A, $A6
dat_14_D956:
	.byte $86, $86, $A7, $AC
dat_14_D95A:
	.byte $86, $86, $A9, $BF, $86
dat_14_D95F:
	.byte $86, $9C, $A8, $F6, $F6, $AB
dat_14_D965:
	.byte $02, $86, $86, $86, $86, $9B
dat_14_D96B:
	.byte $26, $AB, $AB, $AB, $A0
dat_14_D970:
	.byte $86, $9D, $AB, $AB, $AB, $AB
dat_14_D976:
	.byte $26, $AB, $AB, $AB, $AB, $A0
dat_14_D97C:
	.byte $26, $AB, $AB, $AB, $AB, $AB
dat_14_D982:
	.byte $26, $AB, $AB, $AB, $AB, $A1
dat_14_D988:
	.byte $26, $AB, $AB, $AB, $A1
dat_14_D98D:
	.byte $86, $9E, $AB, $AB, $AB, $AB
dat_14_D993:
	.byte $35, $AA, $AA, $A1, $86
dat_14_D998:
	.byte $86, $9F, $AB, $AB, $AB, $AB
dat_14_D99E:
	.byte $02, $86, $86, $86, $86, $99
dat_14_D9A4:
	.byte $33, $A8, $A8, $A8, $AB, $AB
dat_14_D9AA:
	.byte $02
dat_14_D9AB:
	.byte $86
dat_14_D9AC:
	.byte $86
dat_14_D9AD:
	.byte $86
dat_14_D9AE:
	.byte $99
dat_14_D9AF:
	.byte $AB
dat_14_D9B0:
	.byte $A1
dat_14_D9B1:
	.byte $86
dat_14_D9B2:
	.byte $86
dat_14_D9B3:
	.byte $86
dat_14_D9B4:
	.byte $86
dat_14_D9B5:
	.byte $86
dat_14_D9B6:
	.byte $86
dat_14_D9B7:
	.byte $A7, $AB, $AB, $AB, $AB, $AB
dat_14_D9BD:
	.byte $A8, $A8, $A8, $A8, $A8, $A8
dat_14_D9C3:
	.byte $AA, $AA, $AA, $AA, $AA, $AA
dat_14_D9C9:
	.byte $86
dat_14_D9CA:
	.byte $86
dat_14_D9CB:
	.byte $86
dat_14_D9CC:
	.byte $9C, $AB, $A4
dat_14_D9CF:
	.byte $86
dat_14_D9D0:
	.byte $86
dat_14_D9D1:
	.byte $86
dat_14_D9D2:
	.byte $9D, $AB, $A5
dat_14_D9D5:
	.byte $86
dat_14_D9D6:
	.byte $86
dat_14_D9D7:
	.byte $86
dat_14_D9D8:
	.byte $9F, $AB, $A3
dat_14_D9DB:
	.byte $86
dat_14_D9DC:
	.byte $86
dat_14_D9DD:
	.byte $86
dat_14_D9DE:
	.byte $9E, $AB, $A2
dat_14_D9E1:
	.byte $86, $86, $86
dat_14_D9E4:
	.byte $9A, $AB, $AB, $AB, $AB, $AB
dat_14_D9EA:
	.byte $A7, $A2
dat_14_D9EC:
	.byte $86, $86, $86, $86, $9C, $AC
dat_14_D9F2:
	.byte $9A, $A3
dat_14_D9F4:
	.byte $86, $86, $86, $86, $9D, $A6
dat_14_D9FA:
	.byte $9A, $AB, $A2
dat_14_D9FD:
	.byte $86, $86, $86, $9C, $AB, $A6
dat_14_DA03:
	.byte $9A, $AB, $A3
dat_14_DA06:
	.byte $86, $86, $86, $9D, $AB, $A6
dat_14_DA0C:
	.byte $9A, $AB, $A4
dat_14_DA0F:
	.byte $86, $86, $86, $9E, $AB, $A6
dat_14_DA15:
	.byte $9A, $AB, $A5
dat_14_DA18:
	.byte $86, $86, $86, $9F, $AB, $A6
dat_14_DA1E:
	.byte $9A, $A4
dat_14_DA20:
	.byte $86, $86, $86, $86, $9E, $A6
dat_14_DA26:
	.byte $A9, $A5
dat_14_DA28:
	.byte $86, $86, $86, $86, $9F, $BF
dat_14_DA2E:
	.byte $86, $86
dat_14_DA30:
	.byte $86, $F7, $F8, $AB, $AB, $AB
dat_14_DA36:
	.byte $86, $86
dat_14_DA38:
	.byte $86, $C2, $C3, $E3, $AB, $AB
dat_14_DA3E:
	.byte $86, $86
dat_14_DA40:
	.byte $86, $F5, $F6, $AB, $AB, $AB
dat_14_DA46:
	.byte $A7, $F6, $F6, $AB, $AB, $AB
dat_14_DA4C:
	.byte $A9, $F8, $F8, $AB, $AB, $AB
LevelGen_ColumnPtrs:
	.word dat_14_D935
	.word dat_14_D93B
	.word dat_14_D965
	.word dat_14_D942
	.word dat_14_D94E
	.word dat_14_D96B
	.word dat_14_D976
	.word dat_14_D97C
	.word dat_14_D97C
	.word dat_14_D982
	.word dat_14_D988
	.word dat_14_D993
	.word dat_14_D942
	.word dat_14_D99E
	.word dat_14_D9AA
	.word dat_14_D9A4
	.word dat_14_D9AB
	.word dat_14_D9AC
	.word dat_14_D9AD
	.word dat_14_D9AE
	.word dat_14_D9AF
	.word dat_14_D9B0
	.word dat_14_D9B1
	.word dat_14_D9B1
	.word dat_14_D9B1
	.word dat_14_D9B1
	.word dat_14_D941
	.word dat_14_D940
	.word dat_14_D93F
	.word dat_14_D93E
	.word dat_14_D93D
	.word dat_14_D93C
	.word dat_14_D952
	.word dat_14_D952
	.word dat_14_D952
	.word dat_14_D952
	.word dat_14_D952
	.word dat_14_D952
	.word dat_14_D952
	.word dat_14_D952
	.word dat_14_D9B1
	.word dat_14_D9B1
	.word dat_14_D9B1
	.word dat_14_D9BD
	.word dat_14_D9C3
	.word dat_14_D9B1
	.word dat_14_D9B1
	.word dat_14_D9B1
	.word dat_14_D9C9
	.word dat_14_D9CF
	.word dat_14_D9CA
	.word dat_14_D9D0
	.word dat_14_D9CB
	.word dat_14_D9D1
	.word dat_14_D9CC
	.word dat_14_D9D2
	.word dat_14_D9DE
	.word dat_14_D9D8
	.word dat_14_D9DD
	.word dat_14_D9D7
	.word dat_14_D9DC
	.word dat_14_D9D6
	.word dat_14_D9DB
	.word dat_14_D9D5
	.word dat_14_D9EA
	.word dat_14_D9F2
	.word dat_14_D9FA
	.word dat_14_DA03
	.word dat_14_DA0C
	.word dat_14_DA15
	.word dat_14_DA1E
	.word dat_14_DA26
	.word dat_14_D9EC
	.word dat_14_D9F4
	.word dat_14_D9FD
	.word dat_14_DA06
	.word dat_14_DA0F
	.word dat_14_DA18
	.word dat_14_DA20
	.word dat_14_DA28
	.word dat_14_D9B1
	.word dat_14_D9B2
	.word dat_14_D9B3
	.word dat_14_D9B4
	.word dat_14_D9B5
	.word dat_14_D9B6
	.word dat_14_D9B7
	.word dat_14_D9E4
	.word dat_14_D9E4
	.word dat_14_D948
	.word dat_14_D947
	.word dat_14_D946
	.word dat_14_D945
	.word dat_14_D944
	.word dat_14_D943
	.word dat_14_D9B1
	.word dat_14_D9B1
	.word dat_14_D9B1
	.word dat_14_D9B1
	.word dat_14_D956
	.word dat_14_D95A
	.word dat_14_D9B1
	.word dat_14_D9B1
	.word dat_14_D9B1
	.word dat_14_DA2E
	.word dat_14_DA36
	.word dat_14_DA3E
	.word dat_14_D9E1
	.word dat_14_DA2E
	.word dat_14_DA36
	.word dat_14_DA3E
	.word dat_14_D9E1
	.word dat_14_DA2E
	.word dat_14_DA36
	.word dat_14_D95F
	.word dat_14_D970
	.word dat_14_DA30
	.word dat_14_DA38
	.word dat_14_DA46
	.word dat_14_D9E4
	.word dat_14_DA4C
	.word dat_14_DA38
	.word dat_14_DA40
	.word dat_14_D98D
	.word dat_14_D998
	.word dat_14_DA36
	.word dat_14_DA3E
	.word dat_14_D9E1
loc_14_DB52:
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
	LDA LevelGen_ColumnPtrs+1,X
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
loc_14_DD68:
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
dat_14_DD93:
	.byte $80, $40, $20, $10, $08, $04, $02, $01
sub_14_DD9B:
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
dat_14_DDB0:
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
	AND dat_14_DD93,X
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
loc_14_DE10:
	LDX #$00
	BEQ loc_14_DE2C
loc_14_DE14:
	LDX #$01
	BNE loc_14_DE2C
loc_14_DE18:
	LDX #$02
	BNE loc_14_DE2C
loc_14_DE1C:
	LDX #$03
	BNE loc_14_DE2C
dat_14_DE20:
	.byte $80, $80, $80, $80, $8A, $8A, $8A, $8A, $AD, $AE, $BA, $BB
loc_14_DE2C:
	LDY TileMem_Offset
	LDA (TileMem_Ptr),Y
	CMP #$FE
	BNE loc_14_DE46
	LDA $03FC
	AND dat_62_83DC,X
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
	AND dat_62_83E0,X
	BEQ loc_14_DE63
	LDY #$08
loc_14_DE63:
	TYA
	TAX
	LDY TileMem_Offset
loc_14_DE68:
	LDA dat_14_DE20,X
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
dat_14_DE96:
	.byte $AC, $A8, $A7
dat_14_DE99:
	.byte $A6, $AB, $9A
dat_14_DE9C:
	.byte $BF, $AA, $A9, $A1, $9E, $9B, $A2, $9F, $9C, $A3, $A0, $9D, $1C, $34, $33, $1E
	.byte $37, $26, $1D, $36, $35
loc_14_DEB1:
	LDX #$14
	BNE loc_14_DEC2
loc_14_DEB5:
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
	LDA dat_14_DE96,X
	JSR sub_14_DF49
	JSR TileMem_StepRight
loc_14_DF06:
	LDA Temp_04
	BEQ loc_14_DF18
	LDA dat_14_DE99,X
	JSR sub_14_DF49
	JSR TileMem_StepRight
	DEC Temp_04
	JMP loc_14_DF06
loc_14_DF18:
	LDA dat_14_DE9C,X
	JSR sub_14_DF49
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
sub_14_DF49:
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
dat_14_DF87:
	.byte $85, $89
loc_14_DF89:
	LDX #$00
	LDY TileMem_Offset
sub_14_DF8E:
	LDA LevelGen_Param
	AND #$0F
	STA Temp_03
loc_14_DF95:
	LDA dat_14_DF87,X
	STA (TileMem_Ptr),Y
	JSR TileMem_StepDown
	DEC Temp_03
	BPL loc_14_DF95
	RTS
dat_14_DFA2:
	.byte $0B, $07, $08, $09, $0A, $06, $0A, $07, $0B, $07, $08, $09, $0A, $08, $0A, $07
loc_14_DFB2:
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
	JSR sub_62_97E0
	PLA
	TAX
	LDY TileMem_Offset
	LDA dat_14_DFA2,X
	STA (TileMem_Ptr),Y
	DEC $05CD
	BNE loc_14_DFBB
	DEC a:Temp_0D
	BNE loc_14_DFBB
	RTS
	.byte $FF, $FF, $FF, $FF
