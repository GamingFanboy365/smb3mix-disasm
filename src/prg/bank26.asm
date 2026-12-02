; Bank 26 ($1A), mapped at $A000-$BFFF
; ROM file offset $34010

.segment "PRG26"

PPUString26_03:
	.byte $20, $E6, $05, $F1, $FC, $9D, $9C, $9E, $21, $26, $05, $F2, $FC, $9D, $9C, $9E
	.byte $21, $66, $05, $F3, $FC, $9D, $9C, $9E, $21, $A6, $05, $F4, $FC, $9D, $9C, $9E
	.byte $21, $E6, $05, $F5, $FC, $9D, $9C, $9E, $22, $26, $05, $F6, $FC, $9D, $9C, $9E
	.byte $22, $66, $05, $F7, $FC, $9D, $9C, $9E, $22, $A6, $05, $F8, $FC, $9D, $9C, $9E
	.byte $21, $14, $02, $F0, $F3, $22, $14, $03, $F1, $FC, $F2, $3F, $00, $20, $0F, $0F
	.byte $30, $0F, $0F, $0F, $0F, $0F, $0F, $0F, $0F, $0F, $0F, $0F, $0F, $0F, $0F, $16
	.byte $30, $0F, $0F, $0F, $30, $0F, $0F, $0F, $30, $0F, $0F, $0F, $30, $0F, $00
PPUString26_04:
	.byte $00
; Draws the status bar a piece at a time, StatusBar_Step choosing the piece.
StatusBar_Update:
	LDA $03D4
	BEQ loc_26_A078
	JSR StatusBar_Update_Sub3
loc_26_A078:
	LDA $05D2
	BEQ loc_26_A082
	LDA #$02
	STA $0544
loc_26_A082:
	LDA StatusBar_Step
	JSR JumpTable_Dispatch
StatusBar_Update_Table1:
	.word loc_26_A092
	.word loc_26_A0BF
	.word loc_26_A108
	.word loc_26_A2B3
	.word loc_26_A446
loc_26_A092:
	LDA #$2B
	STA $03CB
	LDA #$00
	STA $03D0
	STA $03CE
	LDA #$18
	STA $03CF
	LDX #$00
	STX $03CC
	INC StatusBar_Step
	LDA $05D2
	BEQ loc_26_A0BA
	LDA $03CE
	CLC
	ADC #$01
	JMP Palette_SetFlashColor
loc_26_A0BA:
	RTS
StatusBar_Update_Data1:
	.byte $00, $60, $20, $40
loc_26_A0BF:
	LDX PPU_BufferLen
	LDA $03CB
	STA PPU_Buffer,X
	LDY $03CC
	LDA StatusBar_Update_Data1,Y
	STA PPU_Buffer+1,X
	LDA #$60
	STA PPU_Buffer+2,X
	LDA #$FC
	STA PPU_Buffer+3,X
	LDA #$00
	STA PPU_Buffer+4,X
	LDA PPU_BufferLen
	CLC
	ADC #$04
	STA PPU_BufferLen
	INY
	TYA
	AND #$03
	STA $03CC
	BNE loc_26_A0FF
	LDX $05D2
	BEQ loc_26_A0F9
	LDA #$08
loc_26_A0F9:
	STA $03CC
	INC StatusBar_Step
loc_26_A0FF:
	RTS
StatusBar_Update_Data2:
	.byte $3F, $00, $04, $0F, $0F, $30, $3C, $00
loc_26_A108:
	LDX PPU_BufferLen
	LDY #$00
loc_26_A10D:
	LDA StatusBar_Update_Data2,Y
	STA PPU_Buffer,X
	INX
	INY
	CPY #$08
	BNE loc_26_A10D
	LDY #$3C
	LDX PPU_BufferLen
	LDA $05D2
	BEQ loc_26_A125
	LDY #$36
loc_26_A125:
	TYA
	STA PPU_Buffer+6,X
	STA $07B6
	STA $7C46
	LDA PPU_BufferLen
	CLC
	ADC #$07
	STA PPU_BufferLen
	INC StatusBar_Step
	RTS
StatusBar_Strings1:
	.byte $2B, $00, $03, $FC, $A0, $A1, $2B, $03, $1B, $F0, $F0, $A1, $F0, $F0, $A1, $F0
	.byte $F0, $A1, $F0, $F0, $A1, $F0, $F0, $A1, $F0, $F0, $A1, $F0, $F0, $A1, $F0, $F0
	.byte $A1, $A1, $A1, $A1, $2B, $1E, $02, $A2, $FC, $00, $2B, $20, $20, $FC, $A6
	.res 28, $FE
	.byte $A7, $FC, $00, $2B, $40, $20, $FC, $A6
	.res 28, $FE
	.byte $A7, $FC, $00, $2B, $60, $02, $FC, $A8, $2B, $62, $5C, $A4, $2B, $7E, $02, $A5
	.byte $FC, $00
StatusBar_Strings2:
	.byte $2B, $20, $02, $FC, $A0, $2B, $22, $5C, $A1, $2B, $3E, $02, $A2, $FC, $00, $2B
	.byte $40, $02, $FC, $A8, $2B, $42, $5C, $A4, $2B, $5E, $02, $A5, $FC, $00, $2B, $20
	.byte $60, $FC, $00, $2B, $40, $60, $FC, $00, $2B, $00, $02, $FC, $A0, $2B, $02, $52
	.byte $A1, $2B, $14, $0C, $A2, $A0, $A1, $A1, $A3, $A1, $A1, $A3, $A1, $A1, $A2, $FC
	.byte $00, $2B, $20, $20, $FC, $A6, $70, $71, $72, $73, $FE, $FE, $EF, $EF, $EF, $EF
	.byte $EF, $EF, $3C, $3D, $FE, $EC, $FE, $F0, $A7, $A6, $FE, $FE, $AA, $FE, $FE, $AA
	.byte $FE, $FE, $A7, $FC, $00, $2B, $40, $20, $FC, $A6, $74, $75, $FB, $FE, $F3, $FE
	.byte $F0, $F0, $F0, $F0, $F0, $F0, $F0, $FE, $ED, $F0, $F0, $F0, $A7, $A6, $FE, $FE
	.byte $AA, $FE, $FE, $AA, $FE, $FE, $A7, $FC, $00, $2B, $60, $02, $FC, $A8, $2B, $62
	.byte $52, $A4, $2B, $74, $0C, $A5, $A8, $A4, $A4, $A9, $A4, $A4, $A9, $A4, $A4, $A5
	.byte $FC, $00
StatusBar_StringPtrs:
StatusBar_Update_Data3 = * + 1
	.word StatusBar_Strings2
	.word StatusBar_Strings1
StatusBar_PieceStart:
	.byte $00, $0F, $1E, $23, $41, $65, $28, $89, $81, $90, $9F, $A4, $2A, $4E, $00, $72
StatusBar_PieceEnd:
	.byte $0F, $1E, $23, $28, $65, $89, $41, $A2, $90, $9F, $A4, $A9, $4E, $72, $2A, $81
StatusBar_Update_Data4:
StatusBar_Update_Data5 = * + 1
	.word StatusBar_Update_Data4_00
	.word StatusBar_Update_Data5_00
StatusBar_Update_Data5_00:
	.byte $FE, $FE, $FE, $FE, $20, $21, $30, $31, $22, $23, $32, $33, $0E, $0F, $1E, $1F
	.byte $0A, $0B, $1A, $1B, $00, $01, $10, $11, $28, $29, $38, $39, $24, $25, $34, $35
	.byte $06, $07, $16, $17
StatusBar_Update_Data4_00:
	.byte $FE, $FE, $FE, $FE, $2E, $2F, $3E, $3F
loc_26_A2B3:
	LDA $05D2
	ASL A
	TAX
	LDA StatusBar_StringPtrs,X
	STA Temp_0E
	LDA StatusBar_Update_Data3,X
	STA Temp_0F
	LDY $03CC
	LDA StatusBar_PieceEnd,Y
	STA Temp_0C
	LDA StatusBar_PieceStart,Y
	TAY
	LDX PPU_BufferLen
	STX Temp_08
loc_26_A2D3:
	LDA (Temp_0E),Y
	STA PPU_Buffer,X
	INX
	INY
	CPY Temp_0C
	BNE loc_26_A2D3
	LDA $03CC
	CMP #$0E
	BNE loc_26_A2E9
	LDY #$02
	BNE loc_26_A2EC
loc_26_A2E9:
	LDY $05D2
loc_26_A2EC:
	LDA StatusBar_Update_Data6,Y
	CLC
	ADC PPU_BufferLen
	STA Temp_0C
	DEX
	STX PPU_BufferLen
	LDA $03CC
	AND #$07
	TAX
	DEX
	SEC
	SBC #$04
	CMP #$03
	BCS loc_26_A30A
	JSR StatusBar_Update_Sub1
loc_26_A30A:
	JSR StatusBar_Update_Sub2
	INC $03CC
	LDA $03CC
	AND #$07
	BNE loc_26_A328
	LDA $05D2
	BNE loc_26_A325
	LDA #$00
	STA StatusBar_Step
	RTS
StatusBar_Update_Data6:
	.byte $0C, $06, $09
loc_26_A325:
	INC StatusBar_Step
loc_26_A328:
	RTS
StatusBar_Update_Sub1:
	LDA $05D2
	BNE loc_26_A33E
	LDA #$09
	STA Temp_0D
	LDA Temp_0C
	CLC
	ADC #$0D
	STA Temp_0C
	LDA #$02
	JMP loc_26_A348
loc_26_A33E:
	LDA #$01
	CLC
	ADC $03CE
	STA Temp_0D
	LDA #$07
loc_26_A348:
	STA Temp_0A
	LDA $05D2
	ASL A
	TAX
	LDA StatusBar_Update_Data4,X
	STA Temp_0E
	LDA StatusBar_Update_Data5,X
	STA Temp_0F
	LDA $03CC
	CMP #$0E
	BEQ loc_26_A39D
loc_26_A360:
	LDY Temp_0D
	LDA $03CC
	AND #$08
	BEQ loc_26_A36C
	TYA
	BNE loc_26_A371
loc_26_A36C:
	LDA $7C2D,Y
	BEQ loc_26_A38F
loc_26_A371:
	ASL A
	ASL A
	TAY
	LDA $03CC
	AND #$07
	CMP #$04
	BEQ loc_26_A381
	TYA
	ORA #$02
	TAY
loc_26_A381:
	LDX Temp_0C
loc_26_A383:
	LDA (Temp_0E),Y
	STA PPU_Buffer,X
	INX
	INY
	TYA
	AND #$01
	BNE loc_26_A383
loc_26_A38F:
	LDA Temp_0C
	CLC
	ADC #$03
	STA Temp_0C
	INC Temp_0D
	DEC Temp_0A
	BPL loc_26_A360
loc_26_A39C:
	RTS
loc_26_A39D:
	LDY #$00
loc_26_A39F:
	LDA #$00
	STA Temp_00
	LDA $7C2D,Y
loc_26_A3A6:
	CMP #$0A
	BMI loc_26_A3B2
	SEC
	SBC #$0A
	INC Temp_00
	JMP loc_26_A3A6
loc_26_A3B2:
	AND #$0F
	STA Temp_01
	LDX Temp_0C
	LDA Temp_00
	CLC
	ADC #$F0
	STA PPU_Buffer,X
	INX
	LDA Temp_01
	CLC
	ADC #$F0
	STA PPU_Buffer,X
	INX
	INY
	LDA Temp_0C
	CLC
	ADC #$03
	STA Temp_0C
	INC Temp_0D
	DEC Temp_0A
	BPL loc_26_A39F
	RTS
StatusBar_Update_Sub2:
	LDA $03CC
	AND #$07
	JSR JumpTable_Dispatch
StatusBar_Update_Table:
	.word loc_26_A39C
	.word loc_26_A39C
	.word loc_26_A39C
	.word loc_26_A39C
	.word StatusBar_Update_Table_04
	.word StatusBar_Update_Table_05
	.word loc_26_A39C
	.word loc_26_A39C
StatusBar_Update_Table_04:
	LDA $03CC
	AND #$08
	BNE loc_26_A40C
	JSR StatusBar_DrawWorld
	JSR StatusBar_DrawPlayer
	LDX Temp_08
	LDA $0492
	STA PPU_Buffer+21,X
	LDA $0493
	STA PPU_Buffer+22,X
loc_26_A40C:
	RTS
StatusBar_Update_Table_05:
	LDA $03CC
	AND #$08
	BNE loc_26_A43B
	JSR StatusBar_DrawCharacter
	JSR StatusBar_DrawLives
	LDX Temp_08
	LDA $0494
	STA PPU_Buffer+8,X
	LDA $0495
	STA PPU_Buffer+9,X
	JSR Score_Add
	LDX Temp_08
	LDY #$00
loc_26_A42F:
	LDA $0496,Y
	STA PPU_Buffer+11,X
	INX
	INY
	CPY #$06
	BNE loc_26_A42F
loc_26_A43B:
	RTS
StatusBar_Update_Data7:
	.byte $18, $E8
StatusBar_Update_Data8:
	.byte $D8, $00
StatusBar_Update_Data9:
	.byte $18, $C0
StatusBar_Update_Data10:
	.byte $01, $FF
StatusBar_Update_Data11:
	.byte $00, $07
loc_26_A446:
	LDA $03D4
	BNE loc_26_A43B
	LDA Objects_Collision+1
	BEQ loc_26_A452
	JMP loc_26_A4D3
loc_26_A452:
	LDA a:Pad_PressedNow
	AND #$50
	BEQ loc_26_A483
	LDA #$08
	STA Sound_RequestSFX6
loc_26_A45E:
	LDA $05D2
	EOR #$01
	STA $05D2
	LDA #$00
	STA StatusBar_Step
	JMP loc_26_A092
Inventory_UseItem_Sub1:
	LDA #$0C
	STA $03CC
	LDA #$03
	STA StatusBar_Step
	LDA #$00
	STA $03D0
	LDA #$18
	STA $03CF
	RTS
loc_26_A483:
	LDY #$00
	LDX Player_Current
	JMP loc_26_A48B
loc_26_A48B:
	LDA Pad_PressedNow
	AND #$03
	BEQ loc_26_A4CD
	LSR A
	TAX
	LDA #$10
	STA Sound_RequestSFX
	LDA $03D0
	CLC
	ADC StatusBar_Update_Data10,X
	STA $03D0
	LDA $03CF
	CLC
	ADC StatusBar_Update_Data7,X
	STA $03CF
	CMP StatusBar_Update_Data8,X
	BNE loc_26_A4BD
	LDA StatusBar_Update_Data11,X
	STA $03D0
	LDA StatusBar_Update_Data9,X
	STA $03CF
loc_26_A4BD:
	LDA $03D0
	CLC
	ADC $03CE
	CLC
	ADC #$01
	JSR Palette_SetFlashColor
	JMP loc_26_A4E0
loc_26_A4CD:
	LDA Pad_PressedNow
	AND #$80
	BEQ loc_26_A4E0
loc_26_A4D3:
	LDA $03D0
	CLC
	ADC $03CE
	CLC
	ADC #$01
	JMP loc_26_A502
loc_26_A4E0:
	JMP loc_26_A78A
Palette_FlashColors:
	.byte $16, $16, $2A, $2A, $2A, $16, $2A, $16, $27, $18, $07, $17, $27, $27
Palette_SetFlashColor:
	TAX
	LDA Palette_FlashColors,X
	STA $07D1
	LDA #$36
	STA $07B6
	LDA #$06
	STA $5E
	RTS
loc_26_A502:
	LDA $03D0
	CLC
	ADC $03CE
	TAX
	LDA $7C2D,X
	BNE loc_26_A512
	JMP loc_26_A600
loc_26_A512:
	TXA
	CLC
	ADC #$01
	JSR JumpTable_Dispatch
Item_Routines:
	.word $0000
	.word loc_26_A576
	.word loc_26_A576
	.word loc_26_A576
	.word loc_26_A576
	.word loc_26_A576
	.word loc_26_A576
	.word Item_Routines_07
	.word Item_Routines_08
StatusBar_Update_Data12:
	.byte $00, $20, $20, $20, $20, $20, $20, $20, $20
StatusBar_Update_Data13:
	.byte $00, $01, $02, $03, $04, $05, $06, $07, $08, $FF
Palette_SetThree_Data1:
	.byte $16
Palette_SetThree_Data2:
	.byte $36
Palette_SetThree_Data3:
	.byte $0F, $FF, $27, $36, $16, $FF, $17, $36, $0F, $FF, $21, $31, $02, $FF, $30, $36
	.byte $0F, $FF, $30, $36, $0F, $FF, $30, $36, $0F, $FF, $16, $36, $0F, $FF, $16, $36
	.byte $0F, $FF, $1A, $36, $0F, $FF, $16, $36, $0F, $FF, $00, $36, $0F, $FF, $00, $36
	.byte $0F, $FF, $00, $36, $0F, $FF
loc_26_A576:
	LDA $03D0
	CLC
	ADC $03CE
	TAX
	INX
	CMP #$01
	BCS loc_26_A590
	LDY Player_Current
	LDA Player_Character,Y
	ASL A
	ASL A
	CLC
	ADC #$20
	BNE loc_26_A592
loc_26_A590:
	ASL A
	ASL A
loc_26_A592:
	TAY
	JSR Palette_SetThree
	LDA #$06
	STA $5E
	LDA StatusBar_Update_Data12,X
	STA Sound_RequestSFX
	LDA StatusBar_Update_Data13,X
	LDX Player_Current
	STA $03DA
	CMP #$07
	BEQ loc_26_A5B6
	CMP #$08
	BNE loc_26_A5B3
	LDA #$03
loc_26_A5B3:
	STA Player_SavedPower,X
loc_26_A5B6:
	LDA #$14
	STA $03D4
	LDX Player_Current
	LDA Player_XHi,X
	STA Player_InAir
	LDA Objects_XHi+3,X
	STA Objects_Collision
; Takes one of the chosen item ($7C2D + $03D0 + $03CE) and redraws.
Inventory_UseItem:
	LDA $03D0
	CLC
	ADC $03CE
	TAX
	DEC $7C2D,X
	JSR Inventory_UseItem_Sub1
	JMP loc_26_A78A
Palette_SetThree:
	LDA Palette_SetThree_Data1,Y
	STA $07C4
	LDA Palette_SetThree_Data2,Y
	STA $07C5
	LDA Palette_SetThree_Data3,Y
	STA $07C6
	RTS
Item_Routines_07:
	INC $03D9
	LDA Sound_RequestSFX
	ORA #$20
	STA Sound_RequestSFX
	JSR Inventory_UseItem
	JMP loc_26_A45E
; No caller found.
Unused_26_A5FB:
	LDA $7975
	BEQ Inventory_UseItemA
loc_26_A600:
	LDA Sound_RequestSFX6
	ORA #$80
	STA Sound_RequestSFX6
	RTS
; No caller found.
Inventory_UseItemA:
	INC $7975
	LDA Sound_RequestSFX
	ORA #$80
	STA Sound_RequestSFX
	JSR Inventory_UseItem
	JMP loc_26_A45E
; No caller found.
Inventory_UseItemB:
	LDA #$02
	STA $049F
	LDA #$0C
	STA Music_Request
	JSR Inventory_UseItem
	JMP loc_26_A45E
StatusBar_Update_Data14:
	.byte $45, $46
StatusBar_Update_Data15:
	.byte $FE, $FE
StatusBar_Update_Data16:
	.byte $E1, $FE
StatusBar_Update_Data17:
	.byte $FE, $C0
StatusBar_Update_Data18:
	.byte $E1, $C0
Item_Routines_08:
	LDA #$03
	STA Temp_00
loc_26_A638:
	LDY Temp_00
	JSR Map_TileInDirection
	SEC
	SBC #$51
	CMP #$02
	BCC loc_26_A64B
	DEC Temp_00
	BPL loc_26_A638
	JMP loc_26_A600
loc_26_A64B:
	STX Temp_01
	LSR Temp_01
	PHA
	TAX
	LDA StatusBar_Update_Data14,X
	STA (TileMem_Ptr),Y
	TYA
	ASL A
	ASL A
	ASL A
	ASL A
	STA Objects_Collision
	STA Temp_02
	TYA
	AND #$F0
	CLC
	ADC #$10
	STA Player_InAir
	STA Temp_00
	LDY #$04
loc_26_A66B:
	LDA $7DD7
	AND BitMask,Y
	BEQ loc_26_A677
	INY
	JMP loc_26_A66B
loc_26_A677:
	LDA $7DD7
	ORA BitMask,Y
	STA $7DD7
	LDX Objects_Collision
	LDA Player_InAir
	JSR PPU_AddrFromTilePos
	PLA
	TAX
	LDY PPU_BufferLen
	LDA Temp_0E
	STA PPU_Buffer,Y
	STA PPU_Buffer+5,Y
	LDA Temp_0F
	STA PPU_Buffer+1,Y
	CLC
	ADC #$01
	STA PPU_Buffer+6,Y
	LDA #$82
	STA PPU_Buffer+2,Y
	STA PPU_Buffer+7,Y
	LDA StatusBar_Update_Data15,X
	STA PPU_Buffer+3,Y
	LDA StatusBar_Update_Data16,X
	STA PPU_Buffer+4,Y
	LDA StatusBar_Update_Data17,X
	STA PPU_Buffer+8,Y
	LDA StatusBar_Update_Data18,X
	STA PPU_Buffer+9,Y
	LDA #$00
	STA PPU_Buffer+10,Y
	TYA
	CLC
	ADC #$0A
	STA PPU_BufferLen
	LDA Sound_RequestSFX
	ORA #$02
	STA Sound_RequestSFX
	LDA #$14
	STA $03D4
	JSR StatusBar_Update_Sub3
	JMP Inventory_UseItem
	.byte $00, $F0
StatusBar_Update_Data19:
	.byte $2B
StatusBar_Update_Data20:
	.byte $3D, $2B, $39, $2B, $35, $2B, $31, $2D, $2F, $2D, $2F
StatusBar_Update_Sub3:
	LDA Player_InAir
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
	LDA Objects_Collision
	SEC
	SBC Scroll_X
	SEC
	SBC #$08
loc_26_A716:
	STA Sprite_RAM+99,Y
	STA Sprite_RAM+115,Y
	CLC
	ADC #$08
	INY
	INY
	INY
	INY
	CPY #$10
	BNE loc_26_A716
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
	LDA $03D4
	AND #$1C
	LSR A
	TAY
	LDA StatusBar_Update_Data19,Y
	STA Sprite_RAM+97
	STA Sprite_RAM+109
	STA Sprite_RAM+113
	STA Sprite_RAM+125
	LDA StatusBar_Update_Data20,Y
	STA Sprite_RAM+101
	STA Sprite_RAM+105
	STA Sprite_RAM+117
	STA Sprite_RAM+121
	DEC $03D4
	LDA $03D4
	BNE loc_26_A777
	JMP loc_26_A45E
loc_26_A777:
	RTS
StatusBar_Update_Sub3_Data1:
	.byte $01
StatusBar_Update_Sub3_Data2:
	.byte $01, $85, $85, $87, $87, $9D, $9F, $81, $81, $83, $83, $8B, $8B, $A9, $A9, $99
	.byte $9B
loc_26_A78A:
	LDY #$C8
	LDA Objects_Collision+1
	BEQ loc_26_A798
	LDA Frame_Counter
	AND #$18
	BNE loc_26_A798
	LDY #$F8
loc_26_A798:
	STY Sprite_RAM
	STY Sprite_RAM+4
	LDA $03CE
	CLC
	ADC $03D0
	CLC
	ADC #$01
	TAX
	LDA #$03
	STA Sprite_RAM+2
	STA Sprite_RAM+6
	TXA
	ASL A
	TAX
	LDA StatusBar_Update_Sub3_Data1,X
	STA Sprite_RAM+1
	LDA StatusBar_Update_Sub3_Data2,X
	STA Sprite_RAM+5
	LDA Sprite_RAM+1
	CMP Sprite_RAM+5
	BNE loc_26_A7D0
	LDA Sprite_RAM+6
	ORA #$40
	STA Sprite_RAM+6
loc_26_A7D0:
	LDA $03CF
	STA Sprite_RAM+3
	CLC
	ADC #$08
	STA Sprite_RAM+7
	RTS
Item_Lookup_Data1:
	.byte $20, $30, $40, $50, $60, $70, $80
; No caller found.
Item_Lookup:
	LDY #$06
	LDA Temp_00
loc_26_A7E8:
	CMP Item_Lookup_Data1,Y
	BEQ loc_26_A7F2
	DEY
	BPL loc_26_A7E8
	LDY #$07
loc_26_A7F2:
	STY Temp_04
	LDA Temp_01
	ASL A
	ASL A
	ASL A
	ASL A
	STA Temp_03
	LDA Temp_02
	LSR A
	LSR A
	LSR A
	LSR A
	ORA Temp_03
	TAY
	LDX Player_Current
	BEQ loc_26_A80F
	TYA
	CLC
	ADC #$40
	TAY
loc_26_A80F:
	LDX Temp_04
	RTS
Level_SwitchArea_Data1:
	.byte $8F
Level_SwitchArea_Data2:
	.byte $A5, $9C, $A5, $6B, $A6, $52, $A7, $B8, $A7, $AF, $AA, $21, $AC, $9A, $AC
Level_SwitchArea_Data3:
	.byte $CA
Level_SwitchArea_Data4:
	.byte $C9, $CC, $C9, $CE, $C9, $D0, $C9, $D2, $C9, $EF, $C9, $F1, $C9, $F3, $C9
Level_SwitchArea_Data5:
	.byte $0E, $0E, $0E, $0E, $0E, $0E, $0E, $0E
loc_26_A83A:
	JSR Palette_Apply
loc_26_A83D:
	JSR DrawPPUStringNow
	JSR Palette_Fade
	LDA $0402
	BNE loc_26_A83D
	LDA #$18
	STA $16
	JSR DrawPPUStringNow
	LDA #$00
	STA PPUMASK
	STA $05DC
	STA $057E
	INC $7955
	JSR Level_SwitchArea
	LDA Scroll_X
	STA $7994
	LDA Scroll_XHi
	STA $7993
	LDA Scroll_Y
	STA $7996
	LDA $13
	STA $7995
	LDA #$01
	STA $0713
	LDA #$20
	STA $060E
	LDX $5B
	BNE loc_26_A88C
	LDA $23
	SEC
	SBC #$10
	STA $23
	JMP loc_26_A893
loc_26_A88C:
	LDA $24
	CLC
	ADC #$10
	STA $24
loc_26_A893:
	LDA $03C7
	CMP #$02
	BEQ loc_26_A89F
	LDA $7994
	STA Scroll_X
loc_26_A89F:
	JMP loc_62_896E
; By $03C7: 1 loads the next area's layout and objects (Level_NextLayout/Objects, set from a header or by a door or pipe object).
Level_SwitchArea:
	LDA $03C7
	JSR JumpTable_Dispatch
Level_SwitchArea_Table:
	.word $0000
	.word Level_SwitchArea_Table_03_Sub1
	.word Level_SwitchArea_Table_02
	.word Level_SwitchArea_Table_03
	.word Level_SwitchArea_Table_04
	.word Level_SwitchArea_Table_05
Level_SwitchArea_Table_03_Sub1:
	LDA Level_NextLayout
	STA Level_LayoutPtr
	STA $7CED
	LDA Level_NextLayout+1
	STA Level_LayoutPtr+1
	STA $7CEE
	LDA Level_NextObjects
	STA Level_ObjectsPtr
	STA $7CEF
	LDA Level_NextObjects+1
	STA Level_ObjectsPtr+1
	STA $7CF0
	LDA Level_NextTileset
	STA Level_Tileset
	LDA $03C8
	EOR #$01
	STA $03C8
	RTS
Level_SwitchArea_Table_02:
	LDA $06D5
	EOR #$01
	STA $06D5
	BEQ loc_26_A964
	LDA Level_Tileset
	STA $06D6
	LDY World_Current
	LDA Level_SwitchArea_Data5,Y
	STA Level_Tileset
	TYA
	ASL A
	TAY
	LDA Level_SwitchArea_Data1,Y
	STA Level_LayoutPtr
	LDA Level_SwitchArea_Data2,Y
	STA Level_LayoutPtr+1
	LDA Level_SwitchArea_Data3,Y
	STA Level_ObjectsPtr
	LDA Level_SwitchArea_Data4,Y
	STA Level_ObjectsPtr+1
	LDX Player_XHi
	LDA $03EC,X
	PHA
	AND #$0F
	STA Player_XHi
	STA Scroll_XHi
	PLA
	AND #$F0
	ORA #$08
	STA Player_X
	LDA $03DC,X
	PHA
	PHA
	AND #$0F
	STA $0373
	CMP #$03
	BCC loc_26_A93A
	LDA Player_X
	AND #$F0
	STA Player_X
loc_26_A93A:
	PLA
	AND #$80
	STA $0374
	STA Level_IsVertical
	PLA
	AND #$70
	LSR A
	LSR A
	LSR A
	LSR A
	TAY
	LDA Level_SwitchArea_Data6,Y
	PHA
	AND #$0F
	STA Player_YHi
	PLA
	AND #$F0
	STA Player_Y
	LDA Level_SwitchArea_Data7,Y
	STA Scroll_Y
	LDA #$00
	STA Scroll_X
	JMP loc_26_AA2C
loc_26_A964:
	LDA $06D6
	STA Level_Tileset
	LDA $7CED
	STA Level_LayoutPtr
	LDA $7CEE
	STA Level_LayoutPtr+1
	LDA $7CEF
	STA Level_ObjectsPtr
	LDA $7CF0
	STA Level_ObjectsPtr+1
	JMP loc_26_A999
Level_SwitchArea_Data6:
	.byte $00, $40, $70, $B0, $F0, $41, $71, $81
Level_SwitchArea_Data7:
	.byte $00, $00, $30, $70, $B0, $EF, $EF, $EF
loc_26_A991:
	LDA #$00
	TAY
	BEQ loc_26_A9A6
Level_SwitchArea_Table_03:
	JSR Level_SwitchArea_Table_03_Sub1
loc_26_A999:
	LDX Player_XHi
	LDA Level_IsVertical
	BEQ loc_26_A9AB
	LDY Player_YHi
	BMI loc_26_A991
	LDA Player_Y
loc_26_A9A6:
	JSR Coord_AddYWrap
	TYA
	TAX
loc_26_A9AB:
	LDA #$80
	STA Player_ScreenX
	LDA $03EC,X
	PHA
	AND #$0F
	STA Player_XHi
	PLA
	AND #$F0
	ORA #$08
	STA Player_X
	LDA $03DC,X
	PHA
	PHA
	AND #$0F
	SEC
	SBC #$01
	EOR Gravity_Inverted
	CLC
	ADC #$01
	STA $0373
	CMP #$03
	BCC loc_26_A9DB
	LDA Player_X
	AND #$F0
	STA Player_X
loc_26_A9DB:
	PLA
	AND #$80
	STA $0374
	STA Level_IsVertical
	PLA
	AND #$70
	LSR A
	LSR A
	LSR A
	LSR A
	TAY
	LDA Level_SwitchArea_Data6,Y
	PHA
	AND #$0F
	STA Player_YHi
	PLA
	AND #$F0
	STA Player_Y
	LDA Level_SwitchArea_Data7,Y
	STA Scroll_Y
	LDA #$00
	STA Scroll_X
	STA Scroll_XHi
	STA $13
	LDA $0374
	BNE loc_26_AA2C
	LDA Player_XHi
	STA Scroll_XHi
	BNE loc_26_AA17
	LDA Player_X
	CMP #$80
	BCC loc_26_AA24
loc_26_AA17:
	LDA Player_X
	SEC
	SBC #$80
	STA Scroll_X
	LDA Scroll_XHi
	SBC #$00
	STA Scroll_XHi
loc_26_AA24:
	LDA Player_YHi
	BEQ loc_26_AA2C
	LDA #$EF
	STA Scroll_Y
loc_26_AA2C:
	JSR Level_SwitchArea_Sub1
	JSR Level_SwitchArea_Sub2
	CMP Scroll_XHi
	BNE loc_26_AA3D
	LDA #$00
	STA Scroll_X
	JSR Level_SwitchArea_Sub1
loc_26_AA3D:
	RTS
Level_SwitchArea_Sub1:
	LDA Scroll_X
	STA $E9
	LDA Scroll_XHi
	JMP Scroll_CalcColumns
Level_SwitchArea_Data8:
	.byte $42
Level_SwitchArea_Data9:
	.byte $A5, $42, $A5, $42, $A5, $42, $A5, $42, $A5, $42, $A5, $42, $A5, $42, $A5
Level_SwitchArea_Data10:
	.byte $00
Level_SwitchArea_Data11:
	.byte $C0, $00, $C0, $00, $C0, $00, $C0, $00, $C0, $00, $C0, $00, $C0, $00, $C0
Level_SwitchArea_Data12:
	.byte $01, $01, $01, $01, $01, $01, $01, $01
Level_SwitchArea_Table_04:
	LDY World_Current
	LDA Level_SwitchArea_Data12,Y
	STA Level_Tileset
	TYA
	ASL A
	TAY
	LDA Level_SwitchArea_Data8,Y
	STA Level_LayoutPtr
	LDA Level_SwitchArea_Data9,Y
	STA Level_LayoutPtr+1
	LDA Level_SwitchArea_Data10,Y
	STA Level_ObjectsPtr
	LDA Level_SwitchArea_Data11,Y
	STA Level_ObjectsPtr+1
	LDA #$00
	STA Player_XHi
	STA Scroll_X
	STA $13
	STA Scroll_XHi
	STA Level_IsVertical
	STA Gravity_Inverted
	LDA #$EF
	STA Scroll_Y
	LDA #$28
	STA Player_X
	LDA #$01
	STA Player_YHi
	STA $0373
	LDA #$80
	STA Player_Y
	JMP loc_26_AA2C
Level_SwitchArea_Table_05:
	LDA #$00
	STA Scroll_X
	STA Scroll_XHi
	STA $13
	STA Player_XHi
	STA Level_IsVertical
	LDA #$20
	STA Player_X
	LDA #$01
	STA Player_YHi
	LDA #$40
	STA Player_Y
	LDA #$07
	STA Level_Tileset
	JMP loc_26_AA2C
; Queues the 32 colours at $7C43 for the NMI (carry set: as they are; clear: darkened by $30).
Palette_QueueAll:
	CLC
loc_26_AAD7:
	LDA #$3F
	STA $07B0
	LDA #$00
	STA $07B1
	STA $07D3
	LDA #$20
	STA $07B2
	LDY #$1F
loc_26_AAEB:
	PHP
	LDA $7C43,Y
	BCS loc_26_AAF8
	SEC
	SBC #$30
	BCS loc_26_AAF8
	LDA #$0F
loc_26_AAF8:
	PLP
	STA $07B3,Y
	DEY
	BPL loc_26_AAEB
	LDA #$04
	STA $0402
	STA $0401
	INC $0400
	LDA #$06
	STA $5E
	RTS
Palette_FadeStep:
	LDA $0401
	BEQ loc_26_AB17
	DEC $0401
loc_26_AB17:
	LDA $0402
	BEQ loc_26_AB4D
	LDA $0401
	BNE loc_26_AB4C
	LDA #$04
	STA $0401
	DEC $0402
	LDY #$1F
loc_26_AB2B:
	LDA $07B3,Y
	CMP #$0F
	BNE loc_26_AB3A
	LDA $7C43,Y
	AND #$0F
	JMP loc_26_AB42
loc_26_AB3A:
	CMP $7C43,Y
	BEQ loc_26_AB45
	CLC
	ADC #$10
loc_26_AB42:
	STA $07B3,Y
loc_26_AB45:
	DEY
	BPL loc_26_AB2B
	LDA #$06
	STA $5E
loc_26_AB4C:
	RTS
loc_26_AB4D:
	LDA #$00
	STA $0400
	RTS
Palette_Apply:
	LDA $0403
	BNE loc_26_AB5C
	SEC
	JMP loc_26_AAD7
loc_26_AB5C:
	RTS
Palette_Fade:
	LDA $0403
	BNE loc_26_AB93
	LDA $0401
	BEQ loc_26_AB6A
	DEC $0401
loc_26_AB6A:
	LDA $0402
	BEQ loc_26_AB93
	LDA $0401
	BNE loc_26_AB92
	LDA #$04
	STA $0401
	DEC $0402
	LDY #$1F
loc_26_AB7E:
	LDA $07B3,Y
	SEC
	SBC #$10
	BPL loc_26_AB88
	LDA #$0F
loc_26_AB88:
	STA $07B3,Y
	DEY
	BPL loc_26_AB7E
	LDA #$06
	STA $5E
loc_26_AB92:
	RTS
loc_26_AB93:
	LDA #$00
	STA $0400
	STA $0403
	RTS
Palette_LoadAndReset:
	JSR Palette_QueueAll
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
loc_26_ABBF:
	LDA PPUSTATUS
	AND #$80
	BNE loc_26_ABBF
	LDA #$A8
	STA PPUCTRL
	STA PPUCTRL_Shadow
	LDA #$18
	STA $16
	LDA Level_Tileset
	CMP #$11
	BEQ loc_26_ABDD
	LDA $073A
	BEQ loc_26_ABE6
loc_26_ABDD:
	LDA #$1A
	STA $16
	LDA #$5E
	STA CHRBank_Regs+1
loc_26_ABE6:
	JSR DrawPPUStringNow
	JSR Palette_FadeStep
	LDA $0402
	BNE loc_26_ABE6
	RTS
Palette_ApplyWait:
	JSR Palette_Apply
loc_26_ABF5:
	LDA PPUSTATUS
	AND #$80
	BNE loc_26_ABF5
	LDA #$A8
	STA PPUCTRL
	STA PPUCTRL_Shadow
	LDA #$18
	STA $16
loc_26_AC07:
	JSR DrawPPUStringNow
	JSR Palette_Fade
	LDA $0402
	BNE loc_26_AC07
	RTS
NMI_Mode00_Data1:
	.byte $40, $40, $20, $00, $00, $00
NMI_Mode00_Sub1:
	LDA PPUSTATUS
	LDX Objects_Var3+4
	LDA ExtraObj_ID+4,X
	STA Objects_Var3+6
	LDA Objects_Var3,X
	STA $0453
	LDA Objects_Var3+4
	AND #$02
	BEQ loc_26_AC3E
	LDY ExtraObj_ID+3
	LDA PPUCTRL_Shadow
	ORA #$04
	STA PPUCTRL_Shadow
	JMP loc_26_AC47
loc_26_AC3E:
	LDY ExtraObj_ID+2
	LDA PPUCTRL_Shadow
	AND #$FB
	STA PPUCTRL_Shadow
loc_26_AC47:
	LDA PPUCTRL_Shadow
	STA PPUCTRL
	LDA Objects_Var3+6
	STA PPUADDR
	LDA $0453
	STA PPUADDR
loc_26_AC58:
	LDA #$FF
	STA PPUDATA
	LDA Objects_Var3+4
	AND #$02
	BNE loc_26_AC6E
	INC $0453
	LDA $0453
	AND #$1F
	BEQ loc_26_AC73
loc_26_AC6E:
	DEY
	BPL loc_26_AC58
	BMI loc_26_AC7F
loc_26_AC73:
	LDA $0453
	SEC
	SBC #$20
	STA $0453
	DEY
	BPL loc_26_AC47
loc_26_AC7F:
	JSR NMI_Mode00_Sub2
	INC Objects_Var3+4
	LDA Objects_Var3+4
	AND #$03
	STA Objects_Var3+4
	LDY Objects_Var3+5
	CPY #$06
	BCS loc_26_ACAF
	LDA PPUCTRL_Shadow
	AND #$04
	BNE loc_26_ACAF
	LDX #$1F
	LDA #$2B
	STA PPUADDR
	LDA NMI_Mode00_Data1,Y
	STA PPUADDR
loc_26_ACA7:
	LDA #$FF
	STA PPUDATA
	DEX
	BPL loc_26_ACA7
loc_26_ACAF:
	RTS
NMI_Mode00_Sub2:
	LDA Objects_Var3+4
	JSR JumpTable_Dispatch
NMI_Mode00_Sub2_Table1:
	.word loc_26_ACBE
	.word loc_26_AD03
	.word loc_26_ACEE
	.word loc_26_AD1E
loc_26_ACBE:
	LDX Objects_Var3+4
	LDA Objects_Var3,X
	AND #$1F
	CMP #$1F
	BEQ loc_26_ACDC
	LDA Objects_Var3,X
	CLC
	ADC #$21
	STA Objects_Var3,X
	LDA ExtraObj_ID+4,X
	ADC #$00
	STA ExtraObj_ID+4,X
	RTS
loc_26_ACDC:
	LDA Objects_Var3,X
	CLC
	ADC #$01
	STA Objects_Var3,X
	LDA ExtraObj_ID+4,X
	ADC #$00
	STA ExtraObj_ID+4,X
	RTS
loc_26_ACEE:
	LDX Objects_Var3+4
	LDA Objects_Var3,X
	CLC
	ADC #$1F
	STA Objects_Var3,X
	LDA ExtraObj_ID+4,X
	ADC #$00
	STA ExtraObj_ID+4,X
	RTS
loc_26_AD03:
	LDX Objects_Var3+4
	LDA Objects_Var3,X
	SEC
	SBC #$1F
	STA Objects_Var3,X
	LDA ExtraObj_ID+4,X
	SBC #$00
	STA ExtraObj_ID+4,X
	DEC ExtraObj_ID+2
	DEC ExtraObj_ID+2
	RTS
loc_26_AD1E:
	LDX Objects_Var3+4
	LDA Objects_Var3,X
	CLC
	ADC #$21
	STA Objects_Var3,X
	LDA ExtraObj_ID+4,X
	ADC #$00
	STA ExtraObj_ID+4,X
	DEC ExtraObj_ID+3
	DEC ExtraObj_ID+3
	RTS
NMI_Mode00_Sub3:
	LDA PPUSTATUS
	LDA Objects_Var3+4
	AND #$02
	BEQ loc_26_AD4F
	LDY ExtraObj_ID+3
	LDA PPUCTRL_Shadow
	ORA #$04
	STA PPUCTRL_Shadow
	JMP loc_26_AD58
loc_26_AD4F:
	LDY ExtraObj_ID+2
	LDA PPUCTRL_Shadow
	AND #$FB
	STA PPUCTRL_Shadow
loc_26_AD58:
	LDA PPUCTRL_Shadow
	STA PPUCTRL
	LDX Objects_Var3+4
	LDA ExtraObj_ID+4,X
	STA PPUADDR
	LDA Objects_Var3,X
	STA PPUADDR
loc_26_AD6C:
	LDA a:$0025,Y
	STA PPUDATA
	CPY $045F
	BEQ loc_26_AD7D
	DEY
	BPL loc_26_AD6C
	JMP loc_26_AD99
loc_26_AD7D:
	LDA #$FF
	STA $045F
	LDA #$28
	STA PPUADDR
	LDA Objects_Var3,X
	AND #$1F
	STA PPUADDR
	DEY
loc_26_AD90:
	LDA a:$0025,Y
	STA PPUDATA
	DEY
	BPL loc_26_AD90
loc_26_AD99:
	JSR NMI_Mode00_Sub4
	INC Objects_Var3+4
	LDA Objects_Var3+4
	AND #$03
	STA Objects_Var3+4
	INC Objects_Var3+5
	RTS
NMI_Mode00_Data2:
	.byte $20, $00, $00, $00, $28
NMI_Mode00_Data3:
	.byte $23, $00, $00, $00, $2A
NMI_Mode00_Sub4:
	LDA Objects_Var3+4
	JSR JumpTable_Dispatch
NMI_Mode00_Table:
	.word NMI_Mode00_Table_00
	.word NMI_Mode00_Table_01
	.word NMI_Mode00_Table_02
	.word NMI_Mode00_Table_03
NMI_Mode00_Table_00:
	LDX $0460
	LDA NMI_Mode00_Data2,X
	LDX Objects_Var3+4
	CMP ExtraObj_ID+4,X
	BNE loc_26_ADDA
	LDA Objects_Var3,X
	CMP #$20
	BCS loc_26_ADDA
	BCC loc_26_ADEE
loc_26_ADDA:
	LDX Objects_Var3+4
	LDA Objects_Var3,X
	SEC
	SBC #$21
	STA Objects_Var3,X
	LDA ExtraObj_ID+4,X
	SBC #$00
	STA ExtraObj_ID+4,X
loc_26_ADEE:
	LDA ExtraObj_ID+4,X
	CMP #$27
	BNE loc_26_AE03
	LDA #$23
	STA ExtraObj_ID+4,X
	LDA Objects_Var3,X
	SEC
	SBC #$40
	STA Objects_Var3,X
loc_26_AE03:
	RTS
NMI_Mode00_Table_02:
	LDX $0460
	LDA NMI_Mode00_Data2,X
	LDX Objects_Var3+4
	CMP ExtraObj_ID+4,X
	BNE loc_26_AE1F
	LDA Objects_Var3,X
	CMP #$1E
	BNE loc_26_AE1F
	INC Objects_Var3,X
	JMP loc_26_AE30
loc_26_AE1F:
	LDA Objects_Var3,X
	SEC
	SBC #$1F
	STA Objects_Var3,X
	LDA ExtraObj_ID+4,X
	SBC #$00
	STA ExtraObj_ID+4,X
loc_26_AE30:
	LDA ExtraObj_ID+4,X
	CMP #$27
	BNE loc_26_AE45
	LDA #$23
	STA ExtraObj_ID+4,X
	LDA Objects_Var3,X
	SEC
	SBC #$40
	STA Objects_Var3,X
loc_26_AE45:
	RTS
NMI_Mode00_Table_01:
	LDX $0460
	LDA NMI_Mode00_Data3,X
	LDX Objects_Var3+4
	CMP ExtraObj_ID+4,X
	BNE loc_26_AE64
	LDA $0460
	CMP #$04
	BCC loc_26_AE7B
	LDA Objects_Var3,X
	CMP #$E0
	BCC loc_26_AE64
	BCS loc_26_AE7B
loc_26_AE64:
	LDA Objects_Var3,X
	CLC
	ADC #$1F
	STA Objects_Var3,X
	LDA ExtraObj_ID+4,X
	ADC #$00
	STA ExtraObj_ID+4,X
	INC ExtraObj_ID+2
	INC ExtraObj_ID+2
loc_26_AE7B:
	LDA ExtraObj_ID+4,X
	CMP #$23
	BNE loc_26_AE96
	LDA Objects_Var3,X
	CMP #$C0
	BCC loc_26_AE96
	LDA #$28
	STA ExtraObj_ID+4,X
	LDA Objects_Var3,X
	AND #$1F
	STA Objects_Var3,X
loc_26_AE96:
	RTS
NMI_Mode00_Table_03:
	LDX $0460
	LDA NMI_Mode00_Data2,X
	LDX Objects_Var3+4
	CMP ExtraObj_ID+4,X
	BNE loc_26_AEB8
	LDA Objects_Var3,X
	CMP #$02
	BNE loc_26_AEB8
	DEC Objects_Var3,X
	LDA $0460
	CMP #$04
	BCC loc_26_AECC
	BEQ loc_26_AECF
loc_26_AEB8:
	LDA Objects_Var3,X
	SEC
	SBC #$21
	STA Objects_Var3,X
	LDA ExtraObj_ID+4,X
	SBC #$00
	STA ExtraObj_ID+4,X
	INC ExtraObj_ID+3
loc_26_AECC:
	INC ExtraObj_ID+3
loc_26_AECF:
	LDA ExtraObj_ID+4,X
	CMP #$27
	BNE loc_26_AEE4
	LDA #$23
	STA ExtraObj_ID+4,X
	LDA Objects_Var3,X
	SEC
	SBC #$40
	STA Objects_Var3,X
loc_26_AEE4:
	RTS
StatusBar_DrawMeter:
	LDA Level_Tileset
	BEQ loc_26_AF38
	CMP #$10
	BCS loc_26_AF38
	LDA $05D3
	AND #$7F
	ORA $0582
	BNE loc_26_AF38
	DEC $05D1
	BPL loc_26_AF38
	LDA #$28
	STA $05D1
	DEC $05D0
	BPL loc_26_AF24
	LDA #$09
	STA $05D0
	DEC $05CF
	BPL loc_26_AF24
	STA $05CF
	DEC $05CE
	BPL loc_26_AF24
	LDA #$00
	STA $05CE
	STA $05CF
	STA $05D0
loc_26_AF24:
	LDA $05CE
	CMP #$01
	BNE loc_26_AF38
	LDA $05CF
	ORA $05D0
	BNE loc_26_AF38
	LDA #$40
	STA Music_RequestB
loc_26_AF38:
	LDX #$02
loc_26_AF3A:
	LDA $05CE,X
	ORA #$F0
	STA $049C,X
	DEX
	BPL loc_26_AF3A
	RTS
; No caller found.
Unused_26_AF46:
	LDX PPU_BufferLen
	LDA #$2B
	LDY Level_IsVertical
	BEQ loc_26_AF52
	LDA #$27
loc_26_AF52:
	STA PPU_Buffer,X
	LDA #$51
	STA PPU_Buffer+1,X
	LDA #$03
	STA PPU_Buffer+2,X
	LDA $05CE
	ORA #$F0
	STA PPU_Buffer+3,X
	LDA $05CF
	ORA #$F0
	STA PPU_Buffer+4,X
	LDA $05D0
	ORA #$F0
	STA PPU_Buffer+5,X
	LDA #$00
	STA PPU_Buffer+6,X
	TXA
	CLC
	ADC #$06
	STA PPU_BufferLen
	RTS
StatusBar_DrawLives:
	LDA $F1
	CMP #$04
	BEQ loc_26_AF96
	LDX Player_Current
	LDY #$00
	LDA $0734,X
	CMP #$FF
	BNE loc_26_AF9F
loc_26_AF96:
	LDA #$FE
	STA $0495
	STA $0494
	RTS
loc_26_AF9F:
	CMP #$64
	BMI loc_26_AFA8
	LDA #$63
	STA $0734,X
loc_26_AFA8:
	CMP #$0A
	BMI loc_26_AFB3
	SEC
	SBC #$0A
	INY
	JMP loc_26_AFA8
loc_26_AFB3:
	CLC
	ADC #$F0
	STA $0495
	TYA
	BNE loc_26_AFBE
	LDA #$0E
loc_26_AFBE:
	CLC
	ADC #$F0
	STA $0494
	RTS
StatusBar_DrawPlayer:
	LDA #$0F
	LDX Player_Current
	BEQ loc_26_AFCF
	CLC
	ADC #$04
loc_26_AFCF:
	LDY #$00
	TAX
	LDA $7C2D,X
	CLC
	ADC $03D3
	STA $7C2D,X
	CMP #$64
	BCC loc_26_AFF1
	SEC
	SBC #$64
	STA $7C2D,X
	LDX Player_Current
	INC $0734,X
	LDA #$40
	STA Sound_RequestSFX
loc_26_AFF1:
	LDX $1E
	CPX #$04
	BNE loc_26_B006
	LDA #$63
	LDX $04BE
	BNE loc_26_B006
	LDX $04BD
	CPX #$64
	BCS loc_26_B006
	TXA
loc_26_B006:
	CMP #$0A
	BMI loc_26_B011
	SEC
	SBC #$0A
	INY
	JMP loc_26_B006
loc_26_B011:
	LDX PPU_BufferLen
	CLC
	ADC #$F0
	STA $0493
	TYA
	BNE loc_26_B01F
	LDA #$0E
loc_26_B01F:
	CLC
	ADC #$F0
	STA $0492
	LDA #$00
	STA $03D3
	RTS
StatusBar_DrawWorld:
	LDX World_Current
	LDY PPU_BufferLen
	CPX #$09
	BNE loc_26_B039
	LDA #$F0
	BNE loc_26_B03D
loc_26_B039:
	INX
	TXA
	ORA #$F0
loc_26_B03D:
	STA PPU_Buffer+3,Y
	LDA #$00
	STA PPU_Buffer+4,Y
	LDX #$27
	LDA Level_IsVertical
	BNE loc_26_B05B
	LDX #$2B
	LDA Level_Tileset
	CMP #$10
	BEQ loc_26_B059
	CMP #$11
	BNE loc_26_B05B
loc_26_B059:
	LDX #$23
loc_26_B05B:
	TXA
	STA PPU_Buffer,Y
	LDA #$26
	STA PPU_Buffer+1,Y
	LDA #$01
	STA PPU_Buffer+2,Y
	LDA PPU_BufferLen
	CLC
	ADC #$04
	STA PPU_BufferLen
	RTS
StatusBar_DrawCharacter_Data1:
	.byte $74, $75, $76, $77, $60, $61
StatusBar_DrawCharacter:
	LDA Player_Current
	TAX
	LDA Player_Character,X
	CMP #$02
	BCC loc_26_B086
	LDA #$02
loc_26_B086:
	ASL A
	TAX
	LDA #$01
	STA Temp_0E
	LDY PPU_BufferLen
loc_26_B08F:
	LDA StatusBar_DrawCharacter_Data1,X
	STA PPU_Buffer+3,Y
	INX
	INY
	DEC Temp_0E
	BPL loc_26_B08F
	LDA #$00
	STA PPU_Buffer+3,Y
	LDY PPU_BufferLen
	LDX #$27
	LDA Level_IsVertical
	BNE loc_26_B0B9
	LDX #$2B
	LDA Level_Tileset
	CMP #$10
	BEQ loc_26_B0B7
	CMP #$11
	BNE loc_26_B0B9
loc_26_B0B7:
	LDX #$23
loc_26_B0B9:
	TXA
	STA PPU_Buffer,Y
	LDA #$42
	STA PPU_Buffer+1,Y
	LDA #$02
	STA PPU_Buffer+2,Y
	LDA PPU_BufferLen
	CLC
	ADC #$05
	STA PPU_BufferLen
	RTS
Unused_26_B180_Data1:
	.byte $2B, $48, $06, $00, $00, $00, $00, $00, $00, $00
Score_Add_Data1:
	.byte $00, $00, $00, $00, $00, $01
Score_Add_Data2:
	.byte $00, $00, $00, $03, $27, $86
Score_Add_Data3:
	.byte $01, $0A, $64, $E8, $10, $A0
Score_Add_Data4:
	.byte $0F, $42, $3F
; Adds $0681/$0682 to the score at $0716/$0717.
Score_Add:
	LDA $0717
	CLC
	ADC $0681
	STA $0717
	STA Temp_00
	LDA $0716
	ADC $0682
	STA $0716
	STA Temp_01
	LDA $0715
	ADC #$00
	STA $0715
	STA Temp_02
	LDY #$00
	LDX #$05
loc_26_B115:
	LDA Temp_00
	SEC
	SBC Score_Add_Data3,X
	STA Temp_00
	LDA Temp_01
	SBC Score_Add_Data2,X
	STA Temp_01
	LDA Temp_02
	SBC Score_Add_Data1,X
	STA Temp_02
	BCC loc_26_B133
	INC $0683
	JMP loc_26_B115
loc_26_B133:
	LDA Temp_00
	CLC
	ADC Score_Add_Data3,X
	STA Temp_00
	LDA Temp_01
	ADC Score_Add_Data2,X
	STA Temp_01
	LDA Temp_02
	ADC Score_Add_Data1,X
	STA Temp_02
	LDA $0683
	CLC
	ADC #$F0
	STA $0496,Y
	LDA #$00
	STA $0683
	INY
	DEX
	BPL loc_26_B115
	LDA $0496
	CMP #$FA
	BCC loc_26_B177
	LDX #$02
loc_26_B164:
	LDA Score_Add_Data4,X
	STA $0715,X
	DEX
	BPL loc_26_B164
	LDX #$05
	LDA #$F9
loc_26_B171:
	STA $0496,X
	DEX
	BPL loc_26_B171
loc_26_B177:
	LDA #$00
	STA $0681
	STA $0682
	RTS
; No caller found.
Unused_26_B180:
	LDX PPU_BufferLen
	LDY #$00
loc_26_B185:
	LDA Unused_26_B180_Data1,Y
	STA PPU_Buffer,X
	INX
	INY
	CPY #$0A
	BNE loc_26_B185
	LDX PPU_BufferLen
	LDY #$00
loc_26_B196:
	LDA $0496,Y
	STA PPU_Buffer+3,X
	INX
	INY
	CPY #$06
	BNE loc_26_B196
	LDY PPU_BufferLen
	LDX #$27
	LDA Level_IsVertical
	BNE loc_26_B1B9
	LDA Level_Tileset
	CMP #$10
	BEQ loc_26_B1B7
	CMP #$11
	BNE loc_26_B1BD
loc_26_B1B7:
	LDX #$23
loc_26_B1B9:
	TXA
	STA PPU_Buffer,Y
loc_26_B1BD:
	TYA
	CLC
	ADC #$09
	STA PPU_BufferLen
	RTS
	.byte $2B, $28, $08, $EF, $EF, $EF, $EF, $EF, $EF, $3C, $3D, $00
StatusBar_DrawPart1:
	LDA Level_Tileset
	BNE loc_26_B1D9
	JMP loc_26_B216
loc_26_B1D9:
	LDY #$00
	LDA #$01
	STA Temp_0E
loc_26_B1DF:
	LDX #$EF
	LDA $03C6
	AND Temp_0E
	BEQ loc_26_B1EA
	LDX #$EE
loc_26_B1EA:
	TXA
	STA $048A,Y
	INY
	ASL Temp_0E
	LDA Temp_0E
	CMP #$40
	BNE loc_26_B1DF
	LDX #$3C
	LDA $03C6
	AND Temp_0E
	BEQ loc_26_B20C
	DEC $0714
	LDA $0714
	AND #$08
	BNE loc_26_B20C
	LDX #$2C
loc_26_B20C:
	TXA
	STA $048A,Y
	INX
	TXA
	STA $048B,Y
	RTS
loc_26_B216:
	LDA World_Current
	CMP #$08
	BEQ loc_26_B268
	LDA #$E1
	STA $048A
	LDA #$FE
	STA $048B
	LDA $045F
	LDY #$00
loc_26_B22C:
	CMP #$0A
	BMI loc_26_B237
	SEC
	SBC #$0A
	INY
	JMP loc_26_B22C
loc_26_B237:
	ORA #$F0
	STA $048D
	TYA
	ORA #$F0
	STA $048C
	LDA #$E0
	STA $048E
	LDA $0460
	LDY #$00
loc_26_B24C:
	CMP #$0A
	BMI loc_26_B257
	SEC
	SBC #$0A
	INY
	JMP loc_26_B24C
loc_26_B257:
	ORA #$F0
	STA $0490
	TYA
	ORA #$F0
	STA $048F
	LDA #$FE
	STA $0491
	RTS
loc_26_B268:
	LDA #$83
	STA $048A
	LDA #$89
	STA $048B
	LDA #$80
	STA $048C
	LDA #$82
	STA $048D
	LDA #$82
	STA $048E
	LDA #$8E
	STA $048F
	LDA #$80
	STA $0490
	LDA #$87
	STA $0491
loc_26_B290:
	RTS
; In the NMI: writes the PPU update strings at ($69) until a $00.
PPU_DrawStrings:
	LDY #$00
	LDA ($69),Y
	BEQ loc_26_B290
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
	BCS loc_26_B2B0
	AND #$FB
loc_26_B2B0:
	STA PPUCTRL
	STA PPUCTRL_Shadow
	PLA
	ASL A
	BCC loc_26_B2BC
	ORA #$02
	INY
loc_26_B2BC:
	LSR A
	LSR A
	TAX
loc_26_B2BF:
	BCS loc_26_B2C2
	INY
loc_26_B2C2:
	LDA ($69),Y
	STA PPUDATA
	DEX
	BNE loc_26_B2BF
	INY
	TYA
	CLC
	ADC $69
	STA $69
	LDA $6A
	ADC #$00
	STA $6A
	JMP PPU_DrawStrings
PPU_DrawQueuedColumn:
	LDA PPUSTATUS
	LDA $0379
	BEQ loc_26_B352
	LDX #$00
	LDA $0379
	STA PPUADDR
	LDA $037A
	STA PPUADDR
	LDA PPUCTRL_Shadow
	ORA #$04
	STA PPUCTRL
loc_26_B2F7:
	LDA $037B,X
	STA PPUDATA
	LDA $037C,X
	STA PPUDATA
	LDA $037D,X
	STA PPUDATA
	LDA $037E,X
	STA PPUDATA
	LDA $037F,X
	STA PPUDATA
	INX
	INX
	INX
	INX
	INX
	CPX #$1E
	BNE loc_26_B2F7
	LDA $0379
	ORA #$08
	STA PPUADDR
	LDA $037A
	STA PPUADDR
loc_26_B32C:
	LDA $037B,X
	STA PPUDATA
	LDA $037C,X
	STA PPUDATA
	LDA $037D,X
	STA PPUDATA
	LDA $037E,X
	STA PPUDATA
	INX
	INX
	INX
	INX
	CPX #$36
	BNE loc_26_B32C
	LDA #$00
	STA $0379
	RTS
loc_26_B352:
	LDA $03B1
	BEQ loc_26_B38C
	LDA PPUCTRL_Shadow
	STA PPUCTRL
	LDX #$00
	LDY $03B2
loc_26_B361:
	LDA $03B1
	STA PPUADDR
	STY PPUADDR
	LDA $03B3,X
	STA PPUDATA
	TYA
	CLC
	ADC #$08
	TAY
	BCC loc_26_B382
	LDA $03B1
	EOR #$08
	STA $03B1
	LDY $03B2
loc_26_B382:
	INX
	CPX #$0E
	BNE loc_26_B361
	LDA #$00
	STA $03B1
loc_26_B38C:
	RTS
PPU_DrawQueuedRow:
	LDA PPUSTATUS
	LDA $0379
	BEQ loc_26_B3BB
	LDX #$00
	LDA $0379
	STA PPUADDR
	LDA $037A
	STA PPUADDR
	LDA PPUCTRL_Shadow
	AND #$FB
	STA PPUCTRL
loc_26_B3AA:
	LDA $037B,X
	STA PPUDATA
	INX
	CPX #$20
	BNE loc_26_B3AA
	LDA #$00
	STA $0379
	RTS
loc_26_B3BB:
	LDA $03B1
	BEQ loc_26_B3E3
	LDA PPUCTRL_Shadow
	STA PPUCTRL
	LDX #$00
	LDA $03B1
	STA PPUADDR
	LDA $03B2
	STA PPUADDR
loc_26_B3D3:
	LDA $03B3,X
	STA PPUDATA
	INX
	CPX #$08
	BCC loc_26_B3D3
	LDA #$00
	STA $03B1
loc_26_B3E3:
	RTS
NMI_SharedSub1:
	LDY $036C
	BEQ loc_26_B38C
	LDA PPUSTATUS
	LDA PPUCTRL_Shadow
	AND #$FB
	STA PPUCTRL
	LDA $036D
	STY PPUADDR
	STA PPUADDR
	LDA $036E
	STA PPUDATA
	LDA $036F
	STA PPUDATA
	LDA $036D
	CLC
	ADC #$20
	STY PPUADDR
	STA PPUADDR
	LDA $0370
	STA PPUDATA
	LDA $0371
	STA PPUDATA
	LDA #$00
	STA $036C
	RTS
StatusBar_DrawAll_Data1:
	.byte $2B, $28, $0C, $EF, $EF, $EF, $EF, $EF, $EF, $AE, $AF, $FE, $EC, $F0, $F0, $2B
	.byte $45, $0F, $FE, $F0, $FE, $F0, $F0, $F0, $F0, $F0, $F0, $F0, $FE, $ED, $F0, $F0
	.byte $F0, $00
StatusBar_DrawAll:
	JSR StatusBar_DrawPart1
	JSR StatusBar_DrawPlayer
	JSR StatusBar_DrawLives
	JSR Score_Add
	JSR StatusBar_DrawMeter
	LDX #$00
	LDY PPU_BufferLen
	BEQ loc_26_B464
	STX $7954
	JMP loc_26_B478
loc_26_B464:
	INC $7954
	LDA $7954
	AND #$01
	BNE loc_26_B478
	LDA #$00
	STA $7954
	LDA #$06
	STA $5E
	RTS
loc_26_B478:
	LDA StatusBar_DrawAll_Data1,X
	STA PPU_Buffer,Y
	INY
	INX
	CPX #$22
	BNE loc_26_B478
	LDY PPU_BufferLen
	LDX #$00
loc_26_B489:
	LDA $048A,X
	STA PPU_Buffer+3,Y
	INY
	INX
	CPX #$08
	BNE loc_26_B489
	LDY PPU_BufferLen
	LDA $0492
	STA PPU_Buffer+13,Y
	LDA $0493
	STA PPU_Buffer+14,Y
	LDY PPU_BufferLen
	LDA $0494
	STA PPU_Buffer+18,Y
	LDA $0495
	STA PPU_Buffer+19,Y
	LDY PPU_BufferLen
	LDX #$00
loc_26_B4B8:
	LDA $0496,X
	STA PPU_Buffer+21,Y
	INY
	INX
	CPX #$06
	BNE loc_26_B4B8
	LDY PPU_BufferLen
	LDX #$00
loc_26_B4C9:
	LDA $049C,X
	STA PPU_Buffer+30,Y
	INY
	INX
	CPX #$03
	BNE loc_26_B4C9
	LDY PPU_BufferLen
	LDX #$27
	LDA Level_IsVertical
	BNE loc_26_B4EC
	LDA Level_Tileset
	CMP #$10
	BEQ loc_26_B4EA
	CMP #$11
	BNE loc_26_B4F3
loc_26_B4EA:
	LDX #$23
loc_26_B4EC:
	TXA
	STA PPU_Buffer,Y
	STA PPU_Buffer+15,Y
loc_26_B4F3:
	LDA PPU_BufferLen
	CLC
	ADC #$21
	STA PPU_BufferLen
	RTS
Reset_Main_Sub8:
	LDY #$00
	LDA (Level_ObjectsPtr),Y
	STA $7A6C,Y
loc_26_B504:
	INY
	LDA (Level_ObjectsPtr),Y
	STA $7A6C,Y
	CMP #$FF
	BEQ loc_26_B51D
	INY
	LDA (Level_ObjectsPtr),Y
	STA $7A6C,Y
	INY
	LDA (Level_ObjectsPtr),Y
	STA $7A6C,Y
	JMP loc_26_B504
loc_26_B51D:
	RTS
	.res 2786, $FF
