; Bank 7 ($07), mapped at $A000-$BFFF
; ROM file offset $0E010

.segment "PRG07"

Level_UpdateExtras_Data1:
	.byte $A8, $A8, $A8, $A8, $A8, $A8, $A9, $00, $A9
Level_UpdateExtras_Data2:
	.byte $00, $00, $03, $03, $01, $01, $00, $00, $00
Level_UpdateExtras_Data3:
	.byte $00, $F0, $00, $F0, $00, $F0, $00, $00, $F0
Level_UpdateExtras_Data4:
	.byte $20, $00
Level_UpdateExtras_Sub1:
	LDA $F1
	BNE loc_07_A08C
	LDA Level_IsVertical
	BEQ loc_07_A029
	JMP loc_07_A124
loc_07_A029:
	LDY Gravity_Inverted
	LDA Player_Y
	CLC
	ADC Level_UpdateExtras_Data4,Y
	STA Temp_04
	LDA Player_YHi
	BMI loc_07_A08C
	ADC #$00
	AND #$01
	STA Temp_02
	LDA $0558
	BEQ loc_07_A051
	LDA Temp_04
	SEC
	SBC Camera_Y
	SBC #$10
	STA Temp_04
	LDA #$01
	STA Temp_02
loc_07_A051:
	LDA Temp_04
	AND #$F0
	STA Temp_04
	LDA Player_X
	CLC
	ADC #$08
	AND #$F0
	STA Temp_03
	LDA Player_XHi
	ADC #$00
	STA Temp_05
	CMP #$10
	BCS loc_07_A08C
	ASL A
	TAY
	LDA TileMem_ScreenPtrs,Y
	STA Temp_00
	LDA TileMem_ScreenPtrs+1,Y
	CLC
	ADC Temp_02
	STA Temp_01
	LDA Temp_03
	LSR A
	LSR A
	LSR A
	LSR A
	ORA Temp_04
	TAY
	LDA (Temp_00),Y
	CMP #$F3
	BNE loc_07_A08D
	LDA #$D0
	STA Player_YVel
loc_07_A08C:
	RTS
loc_07_A08D:
	CMP #$DA
	BNE loc_07_A098
	LDY Level_Tileset
	CPY #$0F
	BEQ loc_07_A0B2
loc_07_A098:
	CMP #$C4
	BNE loc_07_A0A3
	LDY Level_Tileset
	CPY #$03
	BEQ loc_07_A0B2
loc_07_A0A3:
	CMP #$94
	BNE loc_07_A0B5
	LDY Level_Tileset
	CPY #$0E
	BEQ loc_07_A0B2
	CPY #$02
	BNE loc_07_A0B5
loc_07_A0B2:
	JMP loc_07_A206
loc_07_A0B5:
	CMP #$5B
	BNE loc_07_A115
loc_07_A0B9:
	LDY Level_Tileset
	CPY #$04
	BEQ loc_07_A0D0
	CPY #$08
	BEQ loc_07_A0D0
	CPY #$0C
	BEQ loc_07_A0D0
	CPY #$0F
	BEQ loc_07_A0D0
	CPY #$02
	BNE loc_07_A08C
loc_07_A0D0:
	LDA Block_ChangeType
	BNE loc_07_A08C
	JSR Object_FindFreeSlot
	LDA #$54
	STA Objects_ID,X
	LDA Temp_04
	SEC
	SBC #$01
	STA Objects_Y,X
	LDA Temp_02
	SBC #$00
	STA Objects_YHi,X
	LDA Temp_03
	STA Objects_X,X
	LDA Temp_05
	STA Objects_XHi,X
	LDA #$20
	STA Objects_Var1,X
	LDA #$03
	STA Objects_SpriteAttr2,X
	LDA #$02
	STA Block_ChangeType
	LDA Temp_02
	STA $0522
	LDA Temp_04
	STA $0523
	LDA Temp_03
	STA $0521
	LDA Temp_05
	STA $0520
	RTS
loc_07_A115:
	TAX
	LDA Level_Tileset
	SEC
	SBC #$06
	CMP #$03
	BCS loc_07_A123
	TXA
	BNE loc_07_A159
loc_07_A123:
	RTS
loc_07_A124:
	LDA Player_Y
	CLC
	ADC #$21
	AND #$F0
	STA Temp_00
	STA Temp_04
	LDA Player_YHi
	BMI loc_07_A123
	ADC #$00
	STA Temp_02
	ORA #$60
	STA Temp_01
	LDA Player_X
	CLC
	ADC #$08
	AND #$F0
	STA Temp_03
	LSR A
	LSR A
	LSR A
	LSR A
	ORA Temp_00
	STA Temp_00
	LDY #$00
	STY Temp_05
	LDA (Temp_00),Y
	CMP #$5B
	BNE loc_07_A159
	JMP loc_07_A0B9
loc_07_A159:
	LDY Level_Tileset
	CPY #$08
	BNE loc_07_A123
	LDY Player_InAir
	BNE loc_07_A123
	LDY $07AE
	BNE loc_07_A123
	CMP #$54
	BCC loc_07_A123
	CMP #$5D
	BCS loc_07_A123
	SEC
	SBC #$54
	TAY
	LDA #$FF
	STA Temp_02
	LDX #$04
loc_07_A17B:
	LDA Objects_State,X
	BEQ loc_07_A191
	LDA Objects_ID,X
	CMP #$A8
	BCC loc_07_A193
	CMP #$AA
	BCS loc_07_A193
	JSR Object_Erase
	JMP loc_07_A191
loc_07_A191:
	STX Temp_02
loc_07_A193:
	DEX
	BPL loc_07_A17B
	LDX Temp_02
	BMI loc_07_A205
	LDA #$02
	STA Objects_State,X
	LDA Level_UpdateExtras_Data1,Y
	STA Objects_ID,X
	LDA Level_UpdateExtras_Data2,Y
	STA Objects_Var2,X
	LDA #$FF
	STA Objects_Var1,X
	LDA Level_IsVertical
	BNE loc_07_A1E4
	LDA Player_Y
	AND #$F0
	CLC
	ADC #$1F
	STA Objects_Y,X
	LDA Player_YHi
	ADC #$00
	STA Objects_YHi,X
	LDA Level_UpdateExtras_Data3,Y
	STA Temp_00
	LDA Player_X
	CLC
	ADC #$08
	AND #$F0
	CLC
	ADC Temp_00
	STA Objects_X,X
	LDY #$00
	LDA Temp_00
	BPL loc_07_A1DB
	LDY #$FF
loc_07_A1DB:
	STY Temp_00
	LDA Player_XHi
	ADC Temp_00
	STA Objects_XHi,X
	RTS
loc_07_A1E4:
	LDA Temp_00
	AND #$F0
	SEC
	SBC #$01
	STA Objects_Y,X
	LDA Temp_01
	SBC #$00
	AND #$0F
	STA Objects_YHi,X
	LDA Temp_00
	ASL A
	ASL A
	ASL A
	ASL A
	CLC
	ADC Level_UpdateExtras_Data3,Y
	STA Objects_X,X
	LDA #$00
	STA Objects_XHi,X
loc_07_A205:
	RTS
loc_07_A206:
	LDA #$01
	STA $056E
	JMP Player_Die
Level_UpdateExtras_Data5:
	.byte $26, $2A, $22, $36
Level_UpdateExtras_Sub2:
	LDX PPU_BufferLen
	LDA $7C28
	BEQ loc_07_A26D
	PHA
	AND #$03
	TAY
	DEC $7C28
	PLA
	BPL loc_07_A26E
	AND #$7F
	BNE loc_07_A22B
	STA $7C28
loc_07_A22B:
	LDA #$3F
	STA PPU_Buffer,X
	LDA #$04
	STA PPU_Buffer+1,X
	LDA #$08
	STA PPU_Buffer+2,X
	LDA Level_UpdateExtras_Data5,Y
	STA PPU_Buffer+4,X
	STA PPU_Buffer+5,X
	STA PPU_Buffer+6,X
	STA PPU_Buffer+8,X
	LDA $07B7
	STA PPU_Buffer+3,X
	LDA $07BB
	STA PPU_Buffer+7,X
	LDA $07BD
	STA PPU_Buffer+9,X
	LDA $07BE
	STA PPU_Buffer+10,X
	LDA #$00
	STA PPU_Buffer+11,X
	TXA
	CLC
	ADC #$0B
	STA PPU_BufferLen
loc_07_A26D:
	RTS
loc_07_A26E:
	LDA $7C28
	BEQ loc_07_A278
	LDA Level_UpdateExtras_Data5,Y
	BNE loc_07_A27B
loc_07_A278:
	LDA $07C3
loc_07_A27B:
	STA PPU_Buffer+3,X
	LDA #$10
	STA PPU_Buffer+1,X
	LDA $07C4
	STA PPU_Buffer+4,X
	LDA $07C5
	STA PPU_Buffer+5,X
	LDA $07C6
	STA PPU_Buffer+6,X
	LDA #$3F
	STA PPU_Buffer,X
	LDA #$04
	STA PPU_Buffer+2,X
	LDA #$00
	STA PPU_Buffer+7,X
	TXA
	CLC
	ADC #$07
	STA PPU_BufferLen
	RTS
; Runs bank 7's per-frame updates and the extra objects (bank 43).
Level_UpdateExtras:
	JSR Level_UpdateExtras_Sub2
	JSR Level_UpdateExtras_Sub20
	JSR Level_UpdateExtras_Sub1
	JSR Level_UpdateExtras_Sub11
	JSR Level_UpdateExtras_Sub4
	JSR Level_UpdateExtras_Sub5
	JSR Level_UpdateExtras_Sub7
	JSR Level_UpdateExtras_Sub13
	LDA #<ExtraObj_UpdateAll
	STA FarCall_Target
	LDA #>ExtraObj_UpdateAll
	STA FarCall_Target+1
	LDA #.bank(ExtraObj_UpdateAll)
	JSR FarCall_MapA000
	JSR Level_UpdateExtras_Sub15
	LDA #<Level_UpdateExtras_Sub21
	STA FarCall_Target
	LDA #>Level_UpdateExtras_Sub21
	STA FarCall_Target+1
	LDA #.bank(Level_UpdateExtras_Sub21)
	JSR FarCall_MapA000
	LDA Player_Power
	CMP #$06
	BEQ loc_07_A2EF
	CMP #$04
	BEQ loc_07_A2EF
	CMP #$02
	BNE loc_07_A310
loc_07_A2EF:
	LDA $0544
	ORA $0565
	ORA $0545
	ORA $0582
	ORA Objects_Frozen
	BNE loc_07_A310
	LDA $053C
	BNE loc_07_A30B
	BIT Pad_PressedNow
	BVC loc_07_A310
	JSR Level_UpdateExtras_Sub3
loc_07_A30B:
	LDA #$00
	STA $053C
loc_07_A310:
	LDA $79E1
	BEQ loc_07_A361
	DEC $79E1
	LDY #$00
	LDA $79E2
	SEC
	SBC Camera_Y
	STA Sprite_RAM,Y
	STA Sprite_RAM+4,Y
	LDA $79E3
	SEC
	SBC Scroll_X
	STA Sprite_RAM+3,Y
	CLC
	ADC #$08
	STA Sprite_RAM+7,Y
	LDA Level_Tileset
	CMP #$0B
	BNE loc_07_A341
	LDA #$5F
	BNE loc_07_A343
loc_07_A341:
	LDA #$73
loc_07_A343:
	STA Sprite_RAM+1,Y
	STA Sprite_RAM+5,Y
	LDA Frame_Counter
	LSR A
	LSR A
	LSR A
	ROR A
	AND #$80
	STA Temp_00
	LDA Frame_Counter
	AND #$03
	ORA Temp_00
	STA Sprite_RAM+2,Y
	EOR #$C0
	STA Sprite_RAM+6,Y
loc_07_A361:
	RTS
Level_UpdateExtras_Sub3:
	LDX #$01
loc_07_A364:
	LDA $7C0D,X
	BEQ loc_07_A36D
	DEX
	BPL loc_07_A364
	RTS
loc_07_A36D:
	LDA Sound_RequestSFX1
	ORA #$20
	STA Sound_RequestSFX1
	LDA #$0B
	STA $0503
	LDA Player_X
	CLC
	ADC #$04
	STA $7C11,X
	LDA Player_XHi
	ADC #$00
	STA $05E5,X
	LDA #$01
	LDY Player_Power
	CPY #$06
	SEC
	BNE loc_07_A393
	ASL A
loc_07_A393:
	STA $7C0D,X
	SEC
	SBC #$01
	PHA
	ASL A
	CLC
	ADC Gravity_Inverted
	TAY
	LDA Player_Y
	CLC
	ADC Level_UpdateExtras_Data9,Y
	STA $7C0F,X
	LDA Player_YHi
	ADC #$00
	STA $05DA,X
	PLA
	TAY
	LDA Level_UpdateExtras_Data6,Y
	STA $7C13,X
	LDA Level_UpdateExtras_Data8,Y
	STA $7C19,X
	LDA #$00
	STA $05E1,X
	LDA #$00
	STA Temp_00
	LDA Level_UpdateExtras_Data7,Y
	LDY $EF
	BNE loc_07_A3D3
	JSR Math_Negate
	INC Temp_00
loc_07_A3D3:
	LDY $7C0D,X
	CPY #$01
	BEQ loc_07_A3DF
	CLC
	ADC Player_XVel
	AND #$FE
loc_07_A3DF:
	STA $7C15,X
	AND #$80
	ORA #$40
	ORA Temp_00
	STA $05E3,X
	RTS
Level_UpdateExtras_Data6:
	.byte $30, $00
Level_UpdateExtras_Data7:
	.byte $03, $30
Level_UpdateExtras_Data8:
	.byte $00, $08
Level_UpdateExtras_Data9:
	.byte $00, $11, $08, $08
Level_UpdateExtras_Data10:
	.byte $04, $04, $08, $08, $0D, $0D, $00, $00
Level_UpdateExtras_Data11:
	.byte $00, $0B, $00, $0B, $05, $05, $05, $05
Level_UpdateExtras_Sub4:
	LDY $0564
	INY
	BNE loc_07_A40F
	STY $05D4
loc_07_A40F:
	LDY Objects_Frozen
	BNE loc_07_A481
	LDA $056B
	BEQ loc_07_A481
	LDY $0541
	BNE loc_07_A420
	STY $05D4
loc_07_A420:
	CMP #$01
	BEQ loc_07_A482
	LDA Player_YVel
	CMP #$3C
	BPL loc_07_A433
	INC Player_YVel
	LDA Frame_Counter
	LSR A
	BCC loc_07_A433
	INC Player_YVel
loc_07_A433:
	JSR Object_FindFreeSlotRandom
	BEQ loc_07_A481
	LDA $0579
	BNE loc_07_A481
	LDA #$47
	STA Sprite_RAM+1,Y
	STA Sprite_RAM+5,Y
	LDA Frame_Counter
	LSR A
	AND #$03
	CLC
	ADC #$05
	LDX $0565
	BNE loc_07_A457
	LDX a:Player_Power
	BNE loc_07_A45A
loc_07_A457:
	CLC
	ADC #$0A
loc_07_A45A:
	STA Temp_00
	LDX Object_Slot
	LDA Player_ScreenY
	CLC
	ADC Temp_00
	SEC
	SBC #$0A
	STA Sprite_RAM,Y
	STA Sprite_RAM+4,Y
	LDA Player_ScreenX
	STA Sprite_RAM+3,Y
	CLC
	ADC #$08
	STA Sprite_RAM+7,Y
	LDA Frame_Counter
	AND #$03
	SEC
	SBC #$02
	JSR Level_UpdateExtras_Sub10
loc_07_A481:
	RTS
loc_07_A482:
	LDY #$7F
	LDA Pad_HeldNow
	AND #$83
	BEQ loc_07_A48C
	LDY #$3F
loc_07_A48C:
	TYA
	AND Frame_Counter
	BNE loc_07_A49D
	LDX #$02
loc_07_A493:
	STX Object_Slot
	LDA $04A6,X
	BEQ loc_07_A49E
	DEX
	BPL loc_07_A493
loc_07_A49D:
	RTS
loc_07_A49E:
	LDA Random_Bytes+1
	ORA #$10
	STA $04A6,X
	LDY #$00
	LDA $EE
	CMP #$12
	BCC loc_07_A4C6
	LDY #$03
	CMP #$15
	BCC loc_07_A4C6
	LDY #$00
	CMP #$1F
	BCC loc_07_A4C6
	INY
	CMP #$23
	BCC loc_07_A4C6
	INY
	CMP #$27
	BCC loc_07_A4C6
	LDY #$00
loc_07_A4C6:
	TYA
	ASL A
	TAY
	BIT $EF
	BVC loc_07_A4CE
	INY
loc_07_A4CE:
	LDA #$00
	LDX Player_Power
	BNE loc_07_A4D6
	LDA #$08
loc_07_A4D6:
	LDX Object_Slot
	CLC
	ADC Player_Y
	ADC Level_UpdateExtras_Data10,Y
	STA $04AC,X
	LDA Player_YHi
	ADC #$00
	STA $04A9,X
	LDA Player_X
	CLC
	ADC Level_UpdateExtras_Data11,Y
	STA $04B2,X
	LDA Player_XHi
	ADC #$00
	STA $04AF,X
	RTS
Level_UpdateExtras_Sub5:
	LDX #$03
loc_07_A4FB:
	STX Object_Slot
	LDA $04A6,X
	BEQ loc_07_A505
	JSR Level_UpdateExtras_Sub6
loc_07_A505:
	DEX
	BPL loc_07_A4FB
	RTS
Level_UpdateExtras_Sub6:
	LDA Objects_Frozen
	BEQ loc_07_A510
	JMP loc_07_A52B
loc_07_A510:
	INC $04A6,X
	LDA $04A6,X
	ORA #$80
	STA $04A6,X
	AND #$30
	BEQ loc_07_A52B
	DEC $04AC,X
	LDY $04AC,X
	INY
	BNE loc_07_A52B
	DEC $04A9,X
loc_07_A52B:
	LDA Level_IsVertical
	BEQ loc_07_A550
	LDA $04AC,X
	CLC
	ADC #$0A
	AND #$F0
	STA Temp_02
	LDA $04A9,X
	ADC #$60
	STA Temp_01
	LDA $04B2,X
	LSR A
	LSR A
	LSR A
	LSR A
	ORA Temp_02
	STA Temp_00
	LDY #$00
	BEQ loc_07_A581
loc_07_A550:
	LDA $04AC,X
	CLC
	ADC #$0A
	AND #$F0
	STA Temp_02
	LDA $04A9,X
	ADC #$00
	PHA
	LDA $04B2,X
	STA Temp_04
	LDA $04AF,X
	ASL A
	TAY
	LDA TileMem_ScreenPtrs,Y
	STA Temp_00
	PLA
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
loc_07_A581:
	LDA (Temp_00),Y
	PHA
	ASL A
	ROL A
	ROL A
	AND #$03
	STA Temp_00
	PLA
	STA Temp_01
	LDY Temp_00
	CMP $7CE3,Y
	BCS loc_07_A5AF
	LDA Level_TilesetMinus1
	ASL A
	ASL A
	CLC
	ADC Temp_00
	TAY
	LDA Temp_01
	CMP #$E0
	BEQ loc_07_A5AF
	CMP #$E1
	BEQ loc_07_A5AF
	LDA Tile_TypeTable,Y
	CMP Temp_01
	BCC loc_07_A5C0
loc_07_A5AF:
	LDA #$00
	STA $04A6,X
	RTS
Level_UpdateExtras_Data12:
	.byte $00, $01, $00, $FF
Level_UpdateExtras_Data13:
	.byte $10, $14, $0C, $FF, $10, $14, $0C
loc_07_A5C0:
	LDA $055B
	AND #$0C
	LSR A
	LSR A
	TAY
	LDA Level_UpdateExtras_Data12,Y
	STA Temp_00
	LDA Frame_Counter
	AND #$03
	ADC Object_Slot
	TAY
	LDA Level_UpdateExtras_Data13,Y
	BMI loc_07_A609
	TAY
	LDA Sprite_RAM,Y
	CMP #$F8
	BNE loc_07_A609
	LDA $04AC,X
	SEC
	SBC Camera_Y
	STA Sprite_RAM,Y
	CMP #$C8
	BCS loc_07_A5AF
	LDA $04B2,X
	CLC
	ADC Temp_00
	SEC
	SBC Scroll_X
	STA Sprite_RAM+3,Y
	CMP #$F8
	BCS loc_07_A5AF
	LDA #$17
	STA Sprite_RAM+1,Y
	LDA #$01
	STA Sprite_RAM+2,Y
loc_07_A609:
	RTS
Level_UpdateExtras_Sub7:
	LDX #$02
loc_07_A60C:
	STX Object_Slot
	LDA $040E,X
	BEQ loc_07_A631
	LDA Objects_Frozen
	NOP
	NOP
	INC $040E,X
	LDA Frame_Counter
	LSR A
	BCC loc_07_A622
	INC $040E,X
loc_07_A622:
	LDA $040E,X
	CMP #$30
	BCC loc_07_A62E
	JSR Level_UpdateExtras_Sub8
	BEQ loc_07_A631
loc_07_A62E:
	JSR Level_UpdateExtras_Sub9
loc_07_A631:
	DEX
	BPL loc_07_A60C
	RTS
Level_UpdateExtras_Data14:
	.byte $11, $13, $15, $47, $47, $47
Level_UpdateExtras_Sub8:
	LDA #$00
	STA $040E,X
loc_07_A640:
	RTS
Level_UpdateExtras_Sub9:
	JSR Object_FindFreeSlotRandom
	BEQ loc_07_A640
	STY Temp_00
	LDA $0414,X
	SEC
	SBC Scroll_X
	CMP #$F0
	BCS Level_UpdateExtras_Sub8
	STA Sprite_RAM+3,Y
	ADC #$08
	STA Sprite_RAM+7,Y
	LDA $0411,X
	LDY $0417,X
	BNE loc_07_A666
	SEC
	SBC Camera_Y
loc_07_A666:
	LDY Temp_00
	CMP #$AE
	BCS Level_UpdateExtras_Sub8
	STA Sprite_RAM,Y
	STA Sprite_RAM+4,Y
	LDA #$01
	STA Sprite_RAM+2,Y
	LDA #$41
	STA Sprite_RAM+6,Y
	LDA $040E,X
	LSR A
	LSR A
	LSR A
	TAX
	STX Temp_00
	LDA Level_UpdateExtras_Data14,X
	STA Sprite_RAM+1,Y
	STA Sprite_RAM+5,Y
	LDX Object_Slot
	LDA Temp_00
	CMP #$03
	BCC loc_07_A6DD
	LDA Frame_Counter
	AND #$01
	ORA Objects_Frozen
	BNE loc_07_A6A1
	INC $0411,X
loc_07_A6A1:
	LDA $040E,X
	SEC
	SBC #$18
	LSR A
	LSR A
	LSR A
	AND #$03
Level_UpdateExtras_Sub10:
	STA Temp_00
	LDA Sprite_RAM+3,Y
	SEC
	SBC Temp_00
	STA Sprite_RAM+3,Y
	LDA Sprite_RAM+7,Y
	CLC
	ADC Temp_00
	STA Sprite_RAM+7,Y
	LDA #$01
	STA Sprite_RAM+6,Y
	ORA #$40
	STA Sprite_RAM+2,Y
	LDA $055B
	AND #$02
	BNE loc_07_A6DD
	LDA Temp_00
	ORA #$80
	STA Sprite_RAM+2,Y
	ORA #$40
	STA Sprite_RAM+6,Y
loc_07_A6DD:
	RTS
	.byte $FF, $FF, $FF, $FF, $5B, $63, $6B, $6D, $5B, $63, $6B, $6D
ScorePopup_Update_Data1:
	.byte $61, $5B, $63, $6B, $6D, $59, $59, $59, $59, $59, $59, $59, $59
ScorePopup_Update_Data2:
	.byte $6F, $08, $08, $08, $08, $04, $04, $04, $04, $08, $08, $08, $08
ScorePopup_Update_Data3:
	.byte $08, $01, $02, $04, $08, $0A, $14, $28, $50, $64, $C8, $90, $20
ScorePopup_Update_Data4:
	.byte $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $01, $03, $00
ScorePopup_Update:
	LDA $05D4
	CMP #$08
	BCC loc_07_A72B
	LDA #$08
	STA $05D4
loc_07_A72B:
	LDX #$04
loc_07_A72D:
	STX Object_Slot
	LDA ScorePopup_Value,X
	AND #$7F
	BEQ loc_07_A74B
	CMP #$0D
	BCC loc_07_A746
	LDA ScorePopup_Value,X
	AND #$80
	ORA #$0D
	STA ScorePopup_Value,X
	AND #$7F
loc_07_A746:
	STA Temp_00
	JSR ScorePopup_Update_Sub1
loc_07_A74B:
	DEX
	BPL loc_07_A72D
	RTS
ScorePopup_Update_Sub1:
	LDA $053F
	ORA $0543
	ORA $0542
	BNE loc_07_A75E
	LDA Objects_Frozen
	BNE loc_07_A7BB
loc_07_A75E:
	LDA $0795,X
	BNE loc_07_A76D
loc_07_A763:
	LDA #$00
	STA ScorePopup_Value,X
	RTS
ScorePopup_Update_Data5:
	.byte $03, $01, $00, $00
loc_07_A76D:
	DEC $0795,X
	CMP #$2A
	BNE loc_07_A7A2
	LDY Temp_00
	LDA $0681
	CLC
	ADC ScorePopup_Update_Data3,Y
	STA $0681
	LDA $0682
	ADC ScorePopup_Update_Data4,Y
	STA $0682
	CPY #$0D
	BNE loc_07_A7A0
	LDA Sound_RequestSFX
	ORA #$40
	STA Sound_RequestSFX
	LDX Player_Current
	LDA $0734,X
	BMI loc_07_A7A0
	INC $0734,X
loc_07_A7A0:
	LDX Object_Slot
loc_07_A7A2:
	LDA $0795,X
	LSR A
	LSR A
	LSR A
	LSR A
	TAY
	LDA Frame_Counter
	AND ScorePopup_Update_Data5,Y
	BNE loc_07_A7BB
	LDA ScorePopup_Y,X
	CMP #$04
	BCC loc_07_A7BB
	DEC ScorePopup_Y,X
loc_07_A7BB:
	LDA ScorePopup_X,X
	SEC
	SBC $077A
	STA ScorePopup_X,X
	CMP #$F8
	BCS loc_07_A763
	LDA ScorePopup_Y,X
	SEC
	SBC $0779
	STA ScorePopup_Y,X
	CMP #$F8
	BCS loc_07_A763
	LDA ScorePopup_Value,X
	BMI loc_07_A7F1
	LDA Objects_SpriteOffset,X
	CLC
	ADC #$10
	TAY
	STY Temp_04
	CLC
	ADC #$04
	STA Temp_05
	LDA Sprite_RAM,Y
	CMP #$F8
	BEQ loc_07_A814
loc_07_A7F1:
	JSR Object_FindFreeSlotRandom
	STY Temp_04
	BNE loc_07_A80E
	LDA #$FF
	STA Temp_05
	LDA Frame_Counter
	LSR A
	BCC loc_07_A80B
	LDA Temp_04
	PHA
	LDA Temp_05
	STA Temp_04
	PLA
	STA Temp_05
loc_07_A80B:
	JMP loc_07_A814
loc_07_A80E:
	TYA
	CLC
	ADC #$04
	STA Temp_05
loc_07_A814:
	LDY Temp_04
	CPY #$FF
	BEQ loc_07_A837
	LDX Temp_00
	LDA loc_07_A6DD,X
	LDX Object_Slot
	CMP #$FF
	BEQ loc_07_A837
	STA Sprite_RAM+1,Y
	LDA ScorePopup_Y,X
	STA Sprite_RAM,Y
	LDA ScorePopup_X,X
	STA Sprite_RAM+3,Y
	JSR ScorePopup_Update_Sub2
loc_07_A837:
	LDY Temp_05
	CPY #$FF
	BEQ loc_07_A863
	LDA ScorePopup_Y,X
	STA Sprite_RAM,Y
	LDA ScorePopup_X,X
	LDX Temp_00
	CLC
	ADC ScorePopup_Update_Data2,X
	STA Sprite_RAM+3,Y
	LDA ScorePopup_Update_Data1,X
	STA Sprite_RAM+1,Y
ScorePopup_Update_Sub2:
	LDA Temp_00
	CMP #$0D
	LDA #$01
	BCS loc_07_A85E
	NOP
loc_07_A85E:
	STA Sprite_RAM+2,Y
	LDX Object_Slot
loc_07_A863:
	RTS
Level_UpdateExtras_Sub11:
	LDX #$01
loc_07_A866:
	STX Object_Slot
	JSR Level_UpdateExtras_Sub12
	DEX
	BPL loc_07_A866
loc_07_A86E:
	RTS
Level_UpdateExtras_Data15:
	.byte $08, $18
Level_UpdateExtras_Data16:
	.byte $08, $10
Level_UpdateExtras_Sub12:
	LDA $041A,X
	BEQ loc_07_A86E
	CMP #$02
	BEQ loc_07_A87F
	JMP loc_07_A9C6
loc_07_A87F:
	LDA Objects_Frozen
	BNE loc_07_A88C
	LDA Frame_Counter
	AND #$03
	BNE loc_07_A88C
	INC $0423,X
loc_07_A88C:
	LDA $041D,X
	PHA
	CLC
	SEC
	SBC $0779
	LDY Objects_Frozen
	BNE loc_07_A89D
	CLC
	ADC $0423,X
loc_07_A89D:
	STA $041D,X
	PLA
	EOR $041D,X
	BPL loc_07_A8BE
	LDA $0779
	LDY Objects_Frozen
	BNE loc_07_A8B1
	SEC
	SBC $0423,X
loc_07_A8B1:
	EOR $041D,X
	BPL loc_07_A8BE
	LDA $042C,X
	EOR #$08
	STA $042C,X
loc_07_A8BE:
	LDA $0429,X
	PHA
	CLC
	SEC
	SBC $0779
	LDY Objects_Frozen
	BNE loc_07_A8D5
	INC $0426,X
	CLC
	ADC $0423,X
	CLC
	ADC #$02
loc_07_A8D5:
	STA $0429,X
	PLA
	EOR $0429,X
	BPL loc_07_A8F9
	LDA $0779
	LDY Objects_Frozen
	BNE loc_07_A8EC
	SEC
	SBC $0423,X
	SEC
	SBC #$02
loc_07_A8EC:
	EOR $0429,X
	BPL loc_07_A8F9
	LDA $042C,X
	EOR #$04
	STA $042C,X
loc_07_A8F9:
	LDA $0420,X
	SEC
	SBC $077A
	STA $0420,X
	TXA
	EOR Frame_Counter
	AND #$01
	TAY
	LDA Level_UpdateExtras_Data15,Y
	TAY
	CPY #$08
	BNE loc_07_A919
	LDA Sprite_RAM+8
	CMP #$F8
	BEQ loc_07_A919
	RTS
loc_07_A919:
	LDA $042C,X
	STA Temp_03
	CMP #$0C
	BCC loc_07_A930
	LDA Objects_Frozen
	BNE loc_07_A92D
	LDA $0423,X
	CMP #$08
	BMI loc_07_A930
loc_07_A92D:
	JMP loc_07_A9C0
loc_07_A930:
	LDA Temp_03
	AND #$08
	BNE loc_07_A93F
	LDA $041D,X
	STA Sprite_RAM,Y
	STA Sprite_RAM+4,Y
loc_07_A93F:
	LDA Temp_03
	AND #$04
	BNE loc_07_A94E
	LDA $0429,X
	STA Sprite_RAM+8,Y
	STA Sprite_RAM+12,Y
loc_07_A94E:
	LSR Temp_03
	BCC loc_07_A95A
	LDA #$F8
	STA Sprite_RAM,Y
	STA Sprite_RAM+8,Y
loc_07_A95A:
	LSR Temp_03
	BCC loc_07_A966
	LDA #$F8
	STA Sprite_RAM+4,Y
	STA Sprite_RAM+12,Y
loc_07_A966:
	LDA #$4B
	STA Sprite_RAM+1,Y
	STA Sprite_RAM+5,Y
	STA Sprite_RAM+9,Y
	STA Sprite_RAM+13,Y
	LDA $0420,X
	PHA
	CLC
	ADC $0426,X
	CLC
	ADC #$08
	STA Sprite_RAM+3,Y
	STA Sprite_RAM+11,Y
	CMP #$F8
	BCC loc_07_A991
	LDA $042C,X
	ORA #$01
	STA $042C,X
loc_07_A991:
	PLA
	SEC
	SBC $0426,X
	STA Sprite_RAM+7,Y
	STA Sprite_RAM+15,Y
	CMP #$F4
	BCC loc_07_A9A8
	LDA $042C,X
	ORA #$02
	STA $042C,X
loc_07_A9A8:
	LDA $055B
	AND #$06
	LSR A
	LSR A
	ROR A
	ROR A
	ORA #$03
	STA Sprite_RAM+2,Y
	STA Sprite_RAM+6,Y
	STA Sprite_RAM+10,Y
	STA Sprite_RAM+14,Y
	RTS
loc_07_A9C0:
	LDA #$00
	STA $041A,X
	RTS
loc_07_A9C6:
	LDA $042C,X
	BEQ loc_07_A9C0
	LDA Objects_Frozen
	BNE loc_07_A9D2
	DEC $042C,X
loc_07_A9D2:
	LDA $041D,X
	LDY $05DC
	BNE loc_07_A9E1
	SEC
	SBC $0779
	STA $041D,X
loc_07_A9E1:
	CMP #$D0
	BCS loc_07_A9C0
	CPY #$00
	BNE loc_07_A9F3
	LDA $0420,X
	SEC
	SBC $077A
	STA $0420,X
loc_07_A9F3:
	CMP #$F0
	BCS loc_07_A9C0
	TXA
	EOR Frame_Counter
	AND #$01
	TAY
	LDA Level_UpdateExtras_Data16,Y
	TAY
	LDA Sprite_RAM,Y
	CMP #$F8
	BNE loc_07_AA46
	LDA $0420,X
	STA Sprite_RAM+3,Y
	CLC
	ADC #$08
	STA Sprite_RAM+7,Y
	LDA $041D,X
	STA Sprite_RAM,Y
	STA Sprite_RAM+4,Y
	LDA $055B
	LSR A
	LSR A
	LSR A
	ROR A
	AND #$80
	STA Temp_00
	LDA #$01
	ORA Temp_00
	STA Sprite_RAM+2,Y
	EOR #$C0
	STA Sprite_RAM+6,Y
	LDA $042C,X
	LSR A
	LSR A
	LSR A
	TAX
	LDA Level_UpdateExtras_Data17,X
	STA Sprite_RAM+1,Y
	STA Sprite_RAM+5,Y
	LDX Object_Slot
loc_07_AA46:
	RTS
Level_UpdateExtras_Data17:
	.byte $47, $45, $43, $41
Level_UpdateExtras_Data18:
	.byte $49, $4F, $49, $4F
Level_UpdateExtras_Data19:
	.byte $03, $43, $03, $03
Level_UpdateExtras_Sub13:
	LDX #$03
loc_07_AA55:
	STX Object_Slot
	LDA Effect42F_Active,X
	BEQ loc_07_AA5F
	JSR Level_UpdateExtras_Sub14
loc_07_AA5F:
	DEX
	BPL loc_07_AA55
	RTS
Level_UpdateExtras_Sub14:
	LDA Objects_Frozen
	BNE loc_07_AA93
	INC $043F,X
	LDA $0433,X
	CLC
	ADC $043B,X
	STA $0433,X
	LDA $043F,X
	AND #$03
	BNE loc_07_AA85
	INC $043B,X
	LDA $043B,X
	CMP #$05
	BEQ loc_07_AACB
loc_07_AA85:
	LDA $0437,X
	SEC
	SBC $077A
	CMP #$F8
	BCS loc_07_AAED
	STA $0437,X
loc_07_AA93:
	LDA Objects_Frozen
	BEQ loc_07_AAA5
	LDA $0433,X
	SEC
	SBC $0779
	STA $0433,X
	CMP #$C5
	BCS loc_07_AAED
loc_07_AAA5:
	JSR Object_FindFreeSlotRandom
	LDA $0433,X
	STA Sprite_RAM,Y
	LDA $0437,X
	STA Sprite_RAM+3,Y
	LDA $043F,X
	LSR A
	LSR A
	AND #$03
	TAX
	LDA Level_UpdateExtras_Data18,X
	STA Sprite_RAM+1,Y
	LDA Level_UpdateExtras_Data19,X
	STA Sprite_RAM+2,Y
	LDX Object_Slot
	RTS
loc_07_AACB:
	JSR ScorePopup_FindSlot
	LDA #$85
	STA ScorePopup_Value,Y
	LDA #$30
	STA $0795,Y
	LDA $0433,X
	CMP #$C0
	BCC loc_07_AAE1
	LDA #$05
loc_07_AAE1:
	STA ScorePopup_Y,Y
	LDA $0437,X
	SEC
	SBC #$04
	STA ScorePopup_X,Y
loc_07_AAED:
	LDA #$00
	STA Effect42F_Active,X
	RTS
Level_UpdateExtras_Sub15:
	LDA Objects_Frozen
	ORA $7979
	BNE loc_07_AB04
	LDX #$07
loc_07_AAFC:
	STX Object_Slot
	JSR Level_UpdateExtras_Sub16
	DEX
	BPL loc_07_AAFC
loc_07_AB04:
	RTS
Level_UpdateExtras_Sub16:
	LDA $79B0,X
	BEQ loc_07_AB04
	PHA
	LDA $06BC,X
	BEQ loc_07_AB13
	DEC $06BC,X
loc_07_AB13:
	LDA $79F2,X
	BEQ loc_07_AB1B
	DEC $79F2,X
loc_07_AB1B:
	PLA
	JSR JumpTable_Dispatch
Level_UpdateExtras_Table:
	.word loc_07_AB04
	.word loc_07_AE93
	.word loc_07_AE93
	.word Level_UpdateExtras_Table_03
	.word Level_UpdateExtras_Table_04
	.word loc_07_ACA5
	.word loc_07_ACA5
	.word loc_07_ABAE
	.word loc_07_ABAE
	.word loc_07_ABAE
	.word loc_07_ABAE
	.word loc_07_ABAE
	.word loc_07_ABAE
	.word loc_07_ABAE
	.word loc_07_ABAE
	.word loc_07_ABAE
	.word loc_07_ABAE
	.word loc_07_ABAE
	.word loc_07_ABAE
	.word loc_07_ABAE
	.word loc_07_ABAE
	.word Level_UpdateExtras_Table_15
	.word loc_07_AB4F
	.word loc_07_AB4F
loc_07_AB4F:
	LDA #<Level_UpdateExtras_Sub30
	STA FarCall_Target
	LDA #>Level_UpdateExtras_Sub30
	STA FarCall_Target+1
	LDA #.bank(Level_UpdateExtras_Sub30)
	JMP FarCall_MapC000
Level_UpdateExtras_Table_15:
	LDA $79D0,X
	CMP Scroll_X
	LDA $79C8,X
	SBC Scroll_XHi
	BNE loc_07_AB80
	LDA $79D0,X
	SEC
	SBC Player_X
	CMP #$38
	BCC loc_07_AB80
	CMP #$4C
	BCS loc_07_AB80
	LDY #$07
loc_07_AB78:
	LDA ExtraObj_ID,Y
	BEQ loc_07_AB81
	DEY
	BPL loc_07_AB78
loc_07_AB80:
	RTS
loc_07_AB81:
	LDA $04E1
	ORA Sound_RequestSFX1
	AND #$10
	BNE loc_07_AB90
	LDA #$02
	STA Sound_RequestSFX1
loc_07_AB90:
	LDA #$15
	STA ExtraObj_ID,Y
	LDA $79D0,X
	SEC
	SBC #$08
	STA ExtraObj_X,Y
	LDA $79C0,X
	CLC
	ADC #$08
	STA ExtraObj_Y,Y
	LDA $79B8,X
	STA Objects_Var3+5,Y
	RTS
loc_07_ABAE:
	LDA $06BC,X
	BNE loc_07_ABEB
	LDA $79D0,X
	CMP Scroll_X
	LDA $79C8,X
	SBC Scroll_XHi
	BNE loc_07_ABEB
	LDA $79D0,X
	SEC
	SBC Scroll_X
	CMP #$F0
	BCS loc_07_ABEB
	LDA #$87
	STA $06BC,X
	LDA $79B0,X
	STA Temp_00
	CMP #$12
	BEQ loc_07_ABDB
	CMP #$08
	BNE loc_07_ABDE
loc_07_ABDB:
	JMP loc_07_ABEC
loc_07_ABDE:
	CMP #$13
	BCC loc_07_ABE5
	JMP loc_07_AC44
loc_07_ABE5:
	CLC
	ADC #$01
	JMP loc_07_ADF1
loc_07_ABEB:
	RTS
loc_07_ABEC:
	JSR Object_FindFreeSlot
	LDA #$B0
	STA Objects_ID,X
	INC $0470,X
	LDY Object_Slot
	LDA $79C0,Y
	STA Objects_Y,X
	LDA $79B8,Y
	STA Objects_YHi,X
	LDA Temp_00
	CMP #$11
	LDA #$30
	LDY #$12
	BCS loc_07_AC11
	LDY #$09
	LDA #$D0
loc_07_AC11:
	STY Temp_00
	STA Objects_XVel,X
	EOR #$80
	LDY Object_Slot
	ASL A
	LDA $79D0,Y
	BCS loc_07_AC22
	SEC
	SBC #$10
loc_07_AC22:
	STA Objects_X,X
	LDA $79C8,Y
	SBC #$00
	STA Objects_XHi,X
	JSR Level_UpdateExtras_Sub17
	JSR Level_UpdateExtras_Sub19
	LDA $79C0,X
	SEC
	SBC Camera_Y
	CLC
	ADC #$04
	STA $041D
	ADC #$08
	STA $041E
	RTS
loc_07_AC44:
	JSR Object_FindFreeSlot
	LDA #$50
	STA Objects_ID,X
	LDA #$80
	STA Objects_Timer4,X
	INC Objects_Var4,X
	INC Objects_Var5,X
	LDY Object_Slot
	LDA $79C0,Y
	SEC
	SBC #$08
	STA Objects_Y,X
	LDA $79B8,Y
	SBC #$00
	STA Objects_YHi,X
	LDA #$D0
	STA Objects_YVel,X
	LDA Temp_00
	CMP #$14
	LDA #$10
	LDY #$0B
	BCS loc_07_AC79
	DEY
	LDA #$F0
loc_07_AC79:
	STY Temp_00
	STA Objects_XVel,X
	ASL A
	LDA #$00
	STA Temp_01
	LDY Object_Slot
	LDA #$08
	BCC loc_07_AC8C
	LDA #$F8
	DEC Temp_01
loc_07_AC8C:
	CLC
	ADC $79D0,Y
	STA Objects_X,X
	LDA $79C8,Y
	ADC Temp_01
	STA Objects_XHi,X
Level_UpdateExtras_Sub17:
	LDA #$03
	STA Objects_SpriteAttr2,X
	LDX Object_Slot
	JMP Level_UpdateExtras_Sub19
Level_UpdateExtras_Data20:
	.byte $40, $00
loc_07_ACA5:
	LDA $06BC,X
	BNE loc_07_AD0E
	TXA
	TAY
	LDA #$70
	STA $06BC,Y
	INC $06B4,X
	LDA $06B4,X
	AND #$03
	BEQ loc_07_AD0E
	JSR Object_FindFreeSlot
	LDA $79D0,Y
	STA Objects_X,X
	LDA $79C8,Y
	STA Objects_XHi,X
	JSR Object_PlayerDistX
	STY Temp_01
	LDY Object_Slot
	LDA $79B0,Y
	LDY #$00
	CMP #$05
	BNE loc_07_ACD9
	INY
loc_07_ACD9:
	CPY Temp_01
	BNE loc_07_AD13
	LDA Level_UpdateExtras_Data20,Y
	STA Objects_SpriteAttr,X
	LDY Object_Slot
	LDA $79C0,Y
	SEC
	SBC #$03
	STA Objects_Y,X
	LDA $79B8,Y
	SBC #$00
	STA Objects_YHi,X
	LDY #$02
	LDA Level_UpdateExtras_Data21,Y
	STA Objects_ID,X
	LDA Level_UpdateExtras_Data22,Y
	STA Objects_SpriteAttr2,X
	LDA #$28
	STA Objects_Var5,X
	LDA #$FF
	STA Objects_OffscreenH,X
loc_07_AD0C:
	LDX Object_Slot
loc_07_AD0E:
	RTS
Level_UpdateExtras_Data21:
	.byte $6C
Level_UpdateExtras_Data22:
	.byte $02, $8D, $01
loc_07_AD13:
	LDA #$00
	STA Objects_State,X
	BEQ loc_07_AD0C
	.byte $00, $08, $10, $18, $20, $28, $30, $38
Level_UpdateExtras_Data23:
	.byte $00, $0B, $10, $0B, $00, $F5, $F0, $F5, $F0, $F0, $F5, $0B, $F5, $0B, $F5, $0B
	.byte $F5, $0B, $10, $10
Level_UpdateExtras_Data24:
	.byte $F0, $F5, $00, $0B, $10, $0B, $00, $F5, $00, $00, $F5, $F5, $0B, $0B, $F5, $F5
	.byte $0B, $0B, $00, $00
Level_UpdateExtras_Data25:
	.byte $08, $18, $1C, $18, $08, $F8, $F4, $F8, $F4, $F4, $F8, $08, $F8, $08, $00, $00
	.byte $00, $00, $0C, $0C, $0C, $F4
Level_UpdateExtras_Data26:
	.byte $F3, $F7, $07, $17, $1B, $17, $07, $F7, $00, $08, $F8, $F8, $08, $08, $00, $00
	.byte $00, $00, $00, $00, $00, $00
Level_UpdateExtras_Table_04:
	LDA #$36
	STA CHRBank_Regs+4
	LDA $79F2,X
	BNE loc_07_ADB4
	LDA #$3D
	STA $79F2,X
	LDA $79C0,X
	CMP Camera_Y
	LDA $79B8,X
	SBC $0535
	BNE loc_07_ADDA
	LDA $79D0,X
	CMP Scroll_X
	LDA $79C8,X
	SBC Scroll_XHi
	BNE loc_07_ADDA
	LDA $79D0,X
	SEC
	SBC Scroll_X
	CLC
	ADC #$20
	CMP #$28
	BCC loc_07_ADDA
	LDA #$20
	STA $06BC,X
	INC $06B4,X
loc_07_ADB4:
	LDA $06BC,X
	BEQ loc_07_ADDA
	CMP #$1D
	BNE loc_07_ADDB
	LDA #$20
	STA Block_ChangeType
	LDA $79C0,X
	STA $0523
	LDA $79B8,X
	STA $0522
	LDA $79D0,X
	STA $0521
	LDA $79C8,X
	STA $0520
loc_07_ADDA:
	RTS
loc_07_ADDB:
	CMP #$01
	BNE loc_07_AE47
	LDA $06B4,X
	AND #$07
	STA Temp_00
	JSR Level_UpdateExtras_Sub18
	LDA $06B4,X
	CLC
	ADC #$04
	AND #$07
loc_07_ADF1:
	STA Temp_00
	LDA #$36
	STA CHRBank_Regs+4
	JMP Level_UpdateExtras_Sub18
Level_UpdateExtras_Sub18:
	LDY #$05
loc_07_ADFD:
	LDA ExtraObj_ID,Y
	BEQ loc_07_AE06
	DEY
	BPL loc_07_ADFD
	RTS
loc_07_AE06:
	LDA #$0B
	STA ExtraObj_ID,Y
	LDA $79D0,X
	CLC
	LDX Temp_00
	ADC Level_UpdateExtras_Data25,X
	STA ExtraObj_X,Y
	LDA Level_UpdateExtras_Data24,X
	STA ExtraObj_XVel,Y
	LDA Level_UpdateExtras_Data23,X
	STA ExtraObj_YVel,Y
	LDA #$00
	STA Temp_02
	LDA Level_UpdateExtras_Data26,X
	BPL loc_07_AE2E
	DEC Temp_02
loc_07_AE2E:
	CLC
	LDX Object_Slot
	ADC $79C0,X
	STA ExtraObj_Y,Y
	LDA $79B8,X
	ADC Temp_02
	STA Objects_Var3+5,Y
	LDA #$00
	STA ExtraObj_Var1,Y
	JMP Level_UpdateExtras_Sub19
loc_07_AE47:
	RTS
Level_UpdateExtras_Sub19:
	LDA Sound_RequestSFX
	ORA #$08
	STA Sound_RequestSFX
	JSR ObjectRAM_ShiftPrev
	LDA #$01
	STA $041A
	LDA $79D0,X
	CLC
	LDX Temp_00
	ADC Level_UpdateExtras_Data25,X
	SEC
	SBC Scroll_X
	STA $0420
	LDA Level_UpdateExtras_Data26,X
	LDX Object_Slot
	CLC
	ADC $79C0,X
	SEC
	SBC Camera_Y
	STA $041D
	LDA #$1F
	STA $042C
	RTS
Level_UpdateExtras_Data27:
	.byte $60, $20
Level_UpdateExtras_Table_03:
	LDA #<Level_UpdateExtras_Sub32
	STA FarCall_Target
	LDA #>Level_UpdateExtras_Sub32
	STA FarCall_Target+1
	LDA #.bank(Level_UpdateExtras_Sub32)
	JMP FarCall_MapC000
Level_UpdateExtras_Data28:
	.byte $18, $E8
Level_UpdateExtras_Data29:
	.byte $40, $00
Level_UpdateExtras_Data30:
	.byte $01, $00
loc_07_AE92:
	RTS
loc_07_AE93:
	LDA $06BC,X
	BNE loc_07_AE92
	LDA $79C0,X
	CMP Camera_Y
	LDA $79B8,X
	SBC $0535
	BNE loc_07_AE92
	LDA $79D0,X
	CMP Scroll_X
	LDA $79C8,X
	SBC Scroll_XHi
	BNE loc_07_AE92
	LDA Random_Bytes+1,X
	AND #$1F
	ORA #$80
	STA $06BC,X
	LDA $79D0,X
	SEC
	SBC Scroll_X
	CLC
	ADC #$10
	CMP #$20
	BCC loc_07_AE92
	LDA Player_X
	SBC $79D0,X
	CLC
	ADC #$11
	CMP #$22
	BCC loc_07_AE92
	JSR Object_FindFreeSlot
	LDY Object_Slot
	LDA $79B0,Y
	LSR A
	LDA #$78
	BCS loc_07_AEE4
	LDA #$79
loc_07_AEE4:
	STA Objects_ID,X
	LDA #$03
	STA Objects_SpriteAttr2,X
	LDA $79C0,Y
	SEC
	SBC #$01
	STA Objects_Y,X
	LDA $79B8,Y
	SBC #$00
	STA Objects_YHi,X
	LDA $79C8,Y
	STA Objects_XHi,X
	LDA $79D0,Y
	STA Objects_X,X
	STA $7C03,X
	LDA #$0C
	STA Objects_Timer,X
	LDA #$20
	STA Objects_Var3,X
	JSR Object_PlayerDistX
	LDA Level_UpdateExtras_Data28,Y
	STA Objects_XVel,X
	LDA Level_UpdateExtras_Data29,Y
	STA Objects_SpriteAttr,X
	LDA Level_UpdateExtras_Data30,Y
	STA Objects_Var2,X
	LDX Object_Slot
	TYA
	CLC
	ADC #$14
	STA Temp_00
	JSR Level_UpdateExtras_Sub19
	RTS
Level_UpdateExtras_Sub20:
	LDA $054E
	BEQ loc_07_AF43
	LDA #<Level_UpdateExtras_Sub33
	STA FarCall_Target
	LDA #>Level_UpdateExtras_Sub33
	STA FarCall_Target+1
	LDA #.bank(Level_UpdateExtras_Sub33)
	JMP FarCall_MapC000
loc_07_AF43:
	RTS
	.res 4284, $FF
