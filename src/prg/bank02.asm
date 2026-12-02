; Bank 2 ($02), mapped at $A000-$BFFF
; ROM file offset $04010

.segment "PRG02"

ObjGroup2_Init:
	.word Obj_24_Init
	.word Obj_25_Init
	.word Obj_26_Init
	.word Obj_26_Init
	.word Obj_26_Init
	.word Obj_29_Init
	.word Obj_2A_Init
	.word Obj_29_Init
	.word Obj_2C_Init
	.word Obj_2D_Init
	.word Obj_2E_Init
	.word Obj_2F_Init
	.word Obj_30_Init
	.word Obj_31_Init
	.word Object_DoNothing
	.word Object_DoNothing
	.word Obj_34_Init
	.word Obj_35_Init
	.word Obj_36_Init
	.word Obj_37_Init
	.word Obj_37_Init
	.word Obj_39_Init
	.word Obj_3A_Init
	.word Obj_2D_Init
	.word Obj_3C_Init
	.word Object_DoNothing
	.word Obj_3E_Init
	.word Obj_29_Init
	.word Obj_40_Init
	.word Obj_41_Init
	.word Obj_29_Init
	.word Object_DoNothing
	.word Obj_3A_Init
	.word Obj_45_Init
	.word Obj_46_Init
	.word Object_DoNothing
ObjGroup2_Main:
	.word Obj_24_Main
	.word Obj_25_Main
	.word Obj_26_Main
	.word Obj_27_Main
	.word Obj_28_Main
	.word Obj_29_Main
	.word Obj_2A_Main
	.word Obj_2B_Main
	.word Obj_2C_Main
	.word Obj_2D_Main
	.word Obj_2E_Main
	.word Obj_2F_Main
	.word Obj_30_Main
	.word Obj_31_Main
	.word Obj_32_Main
	.word Obj_33_Main
	.word Obj_34_Main
	.word Obj_34_Main
	.word Obj_36_Main
	.word Obj_27_Main
	.word Obj_28_Main
	.word Obj_33_Main
	.word Obj_3A_Main
	.word Obj_3B_Main
	.word Obj_3A_Main
	.word Obj_3D_Main
	.word Obj_3E_Main
	.word Obj_3F_Main
	.word Obj_40_Main
	.word Obj_41_Main
	.word Obj_42_Main
	.word Object_DoNothing
	.word Obj_3A_Main
	.word Obj_45_Main
	.word Obj_46_Main
	.word Obj_47_Main
ObjGroup2_AttrWords:
	.word loc_02_AA28
	.word Object_DoNothing
	.word Object_DoNothing
	.word Object_DoNothing
	.word Object_DoNothing
	.word Object_DoNothing
	.word Player_Hurt
	.word Object_DoNothing
	.word loc_02_AA28
	.word Object_DoNothing
	.word Object_DoNothing
	.word Player_Hurt
	.word Player_Hurt
	.word Object_DoNothing
	.word Object_DoNothing
	.word Player_Hurt
	.word Object_DoNothing
	.word Object_DoNothing
	.word Object_DoNothing
	.word Object_DoNothing
	.word Object_DoNothing
	.word Player_Hurt
	.word Object_DoNothing
	.word Player_Hurt
	.word Object_DoNothing
	.word Player_Hurt
	.word Object_DoNothing
	.word ObjGroup2_AttrWords_1B
	.word Object_DoNothing
	.word Object_DoNothing
	.word Object_DoNothing
	.word Object_DoNothing
	.word Object_DoNothing
	.word Player_Hurt
	.word Player_Hurt
	.word Object_DoNothing
ObjGroup2_Attr1:
	.byte $51, $00, $53, $53, $53, $12, $16, $16, $51, $25, $32, $11, $01, $25, $11, $12
	.byte $16, $16, $53, $53, $53, $12, $52, $11, $53, $12, $53, $12, $51, $11, $16, $11
	.byte $53, $01, $16, $34
ObjGroup2_Attr2:
	.byte $20, $00, $20, $20, $20, $11, $20, $22, $20, $00, $00, $10, $00, $23, $13, $10
	.byte $20, $20, $20, $20, $20, $10, $90, $11, $90, $11, $90, $10, $20, $00, $12, $11
	.byte $90, $00, $20, $10
ObjGroup2_Attr3:
	.byte $85, $A5, $85, $85, $85, $03, $0E, $12, $85, $05, $81, $81, $80, $05, $A1, $21
	.byte $82, $82, $85, $85, $85, $21, $85, $01, $85, $21, $85, $A5, $85, $8B, $11, $01
	.byte $85, $80, $0E, $85
ObjGroup2_CHRBank:
	.byte $00, $00, $0E, $0E, $0E, $0A, $0A, $1E, $0E, $1A, $92, $12, $12, $12, $00, $0A
	.byte $05, $00, $0E, $0E, $0E, $0A, $93, $CF, $0E, $0A, $1A, $93, $00, $00, $00, $CF
	.byte $0E, $12, $0A, $00
ObjGroup2_Attr4:
	.byte $00, $00, $00, $00, $00, $00, $05, $03, $00, $09, $00, $00, $17, $05, $00, $00
	.byte $00, $00, $00, $00, $00, $00, $00, $09, $00, $00, $00, $05, $00, $00, $00, $00
	.byte $00, $17, $09, $00
ObjGroup2_Attr5:
	.byte $7E, $08, $28, $28, $28, $A8, $B2, $2E, $90, $54, $C8, $08, $0C, $12, $1E, $42
	.byte $4A, $00, $28, $28, $28, $42, $C2, $BC, $28, $4E, $28, $96, $22, $CC, $3A, $BC
	.byte $28, $0C, $B2, $08
ObjGroup2_SpriteTiles:
	.byte $AD
Objects_SharedData50:
	.byte $AF
Objects_SharedData51:
	.byte $B5, $B7, $81, $83, $85, $87, $95, $97, $B9, $BF, $85, $87, $89, $8B, $81, $83
	.byte $A1, $A3, $A5, $A7, $A1, $A3, $AB, $AD, $A1, $A3, $A5, $A7, $B9, $BB, $BD, $BF
	.byte $89, $8B, $8B, $8B, $8B, $8D, $8F, $9D, $9D, $9D, $9D, $9F, $A9, $AB, $AD, $AF
	.byte $A9, $AB, $B1, $B3, $A9, $AB, $AD, $AF, $B5, $B7, $B9, $BB, $B5, $B7, $BD, $BF
	.byte $A1, $A3, $AD, $AF, $A5, $A7, $A9, $AB, $B9, $BB, $BD, $BF, $A1, $A3, $A5, $A7
	.byte $A9, $AB, $81, $83, $85, $8D, $A1, $8B, $81, $83, $85, $87, $89, $8B, $81, $83
	.byte $85, $87, $89, $91, $81, $83, $85, $8D, $A1, $8B, $81, $83, $85, $8D, $A1, $91
	.byte $71, $A3, $A5, $71, $71, $71, $71, $99, $9B, $71, $71, $71, $A1, $A3, $A5, $A7
	.byte $B7, $B7, $A9, $AB, $AD, $AF, $B7, $B7, $B1, $B3, $B5, $B7, $B7, $B7, $81, $83
	.byte $83, $83, $85, $87, $C1, $C3, $C5, $C7, $C9, $CB, $CD, $CF, $D1, $D3, $D5, $F9
	.byte $DD, $DF, $95, $95, $D9, $DB, $81, $83, $85, $87, $89, $8B, $8D, $8F, $97, $99
	.byte $E5, $E5, $E1, $E1, $E1, $E1, $BD, $BF, $E3, $E3, $E7, $E9, $E7, $EF, $E7, $EF
	.byte $71, $E1, $E3, $E1, $E3, $71, $D1, $D3, $D1, $D3, $7F, $57
Obj_47_Data1:
	.byte $23, $22, $22, $21
Obj_47_Data2:
	.byte $7A, $4B, $5B
Obj_47_Data3:
	.byte $00, $08, $08, $00
Obj_47_Data4:
	.byte $00, $00, $50, $40, $30, $20, $00, $E0, $D0, $C0, $B0
Obj_47_Main:
	LDA Objects_Timer,X
	BNE loc_02_A2DB
	LDA Objects_Var6,X
	PHA
	LDA #$00
	STA Objects_Var6,X
	PLA
	STA Temp_0A
	BNE loc_02_A2AF
	LDA $0563
	BEQ loc_02_A2DA
	LDA $0602
loc_02_A2AF:
	STA Temp_00
	LDY #$02
loc_02_A2B3:
	LDA Temp_00
	SEC
	SBC Obj_47_Data2,Y
	CMP #$04
	BCS loc_02_A2D7
	LDA Obj_47_Data3,Y
	STA Objects_Frame,X
	TYA
	BNE loc_02_A2D0
	LDA Temp_0A
	BNE loc_02_A2CE
	LDA Player_Power
	BEQ loc_02_A2D0
loc_02_A2CE:
	LDY #$03
loc_02_A2D0:
	TYA
	STA Objects_Var5,X
	JMP loc_02_A333
loc_02_A2D7:
	DEY
	BPL loc_02_A2B3
loc_02_A2DA:
	RTS
loc_02_A2DB:
	CMP #$01
	BNE loc_02_A2E9
	LDY Objects_Var5,X
	LDA Obj_47_Data1,Y
	STA $0528
	RTS
loc_02_A2E9:
	JSR Obj_47_Sub1
	LDA Objects_Frozen
	BEQ loc_02_A2F1
	RTS
loc_02_A2F1:
	LDA Objects_Timer,X
	CMP #$0A
	BNE loc_02_A31A
	PHA
	LDA Objects_YHi,X
	STA Temp_0C
	LDA Objects_Y,X
	STA Temp_0D
	LDA Objects_XHi,X
	STA Temp_0E
	LDA Objects_X,X
	PHA
	STA Temp_0F
	LDA #$F3
	JSR TileMem_PointAtXY
	PLA
	ORA #$10
	STA Temp_0F
	LDA #$F3
	JSR TileMem_PointAtXY
	PLA
loc_02_A31A:
	TAY
	LDA Obj_47_Data4,Y
	STA Objects_YVel,X
	JMP Object_MoveYCapped
Obj_47_Data5:
	.byte $00, $10, $00, $10
Obj_47_Data6:
	.byte $00, $00, $10, $10
Obj_47_Data7:
	.byte $F0, $10, $F0, $10
Obj_47_Data8:
	.byte $C0, $C0, $D8, $D8
loc_02_A333:
	LDA #$01
	STA $0573
	LDA Temp_0A
	BNE loc_02_A36C
	LDA Sound_RequestSFX1
	ORA #$02
	STA Sound_RequestSFX1
	LDA Player_YHi
	STA Objects_YHi,X
	LDA Player_Y
	LDY Player_Power
	BEQ loc_02_A355
	SEC
	SBC #$10
	BCS loc_02_A355
	DEC Objects_YHi,X
loc_02_A355:
	AND #$F0
	ORA #$10
	STA Objects_Y,X
	LDA Player_XHi
	STA Objects_XHi,X
	LDA Player_X
	CLC
	ADC #$08
	BCC loc_02_A368
	INC Objects_XHi,X
loc_02_A368:
	AND #$E0
	STA Objects_X,X
loc_02_A36C:
	LDA Objects_X,X
	STA $052E
	LDA Objects_XHi,X
	STA $052B
	LDA Objects_YHi,X
	STA $0531
	LDA Objects_Y,X
	STA $0534
	LDA #$21
	STA $0528
	LDA Objects_Var5,X
	JSR JumpTable_Dispatch
Obj_47_Main_Table:
	.word Obj_47_Main_Table_00
	.word Obj_47_Main_Table_01
	.word Obj_47_Main_Table_02
	.word Obj_47_Main_Table_03
Obj_47_Main_Table_00:
	JMP loc_02_A42D
Obj_47_Main_Table_01:
	INC $03D3
	LDA Objects_Y,X
	STA Temp_00
	LDA Objects_X,X
	ORA #$0E
	STA Temp_01
	JSR Effect42F_Spawn
	JMP loc_02_A42D
Obj_47_Main_Table_02:
	LDA Player_X
	AND #$10
	STA $0583
	LDA #$1E
	LDY Player_Power
	BNE loc_02_A3B8
	LDA #$0D
loc_02_A3B8:
	LDY #$05
	STA Objects_ID,Y
	LDA #$01
	STA Objects_State,Y
	LDA Objects_X,X
	CLC
	ADC #$08
	STA a:Objects_X,Y
	LDA Objects_XHi,X
	STA a:Objects_XHi,Y
	LDA Objects_Y,X
	STA a:Objects_Y,Y
	LDA Objects_YHi,X
	STA a:Objects_YHi,Y
	JMP loc_02_A42D
Obj_47_Main_Table_03:
	LDA Sound_RequestSFX3
	ORA #$01
	STA Sound_RequestSFX3
	LDX #$03
	LDY #$05
loc_02_A3E8:
	LDA ExtraObj_ID,Y
	BEQ loc_02_A3F3
	DEY
	BPL loc_02_A3E8
	JMP loc_02_A42D
loc_02_A3F3:
	LDA #$13
	STA ExtraObj_ID,Y
	LDA Obj_47_Data5,X
	CLC
	ADC $052E
	STA ExtraObj_X,Y
	LDA Obj_47_Data6,X
	CLC
	ADC $0534
	STA ExtraObj_Y,Y
	LDA #$00
	ADC $0531
	STA Objects_Var3+5,Y
	LDA Obj_47_Data7,X
	STA ExtraObj_YVel,Y
	LDA Obj_47_Data8,X
	STA ExtraObj_XVel,Y
	LDA #$00
	STA ExtraObj_Var1,Y
	DEX
	BPL loc_02_A3E8
	LDX Object_Slot
	JMP loc_02_A42D
loc_02_A42D:
	LDA Temp_0A
	BNE loc_02_A435
	LDA #$00
	STA Player_YVel
loc_02_A435:
	LDA #$0B
	STA Objects_Timer,X
	JMP Obj_47_Sub1
Obj_47_Data9:
	.byte $73, $7B, $7B, $73, $7D, $7F, $7F, $7D, $79, $7B, $7B, $79, $79, $7B, $7B, $79
Obj_47_Data10:
	.byte $00, $00, $40, $40, $00, $00, $40, $40, $00, $00, $40, $40, $80, $80, $C0, $C0
Obj_47_Sub1:
	LDA Objects_Var5,X
	CMP #$03
	BEQ loc_02_A494
	JSR Object_CalcScreenPos
	LDA Objects_ScreenX,X
	STA Temp_01
	PHA
	DEC Objects_ScreenY,X
	LDA Objects_ScreenY,X
	STA Temp_02
	PHA
	LDY Objects_SpriteOffset,X
	LDA Objects_Frame,X
	TAX
	JSR Obj_47_Sub2
	JSR Obj_47_Sub2
	PLA
	CLC
	ADC #$10
	STA Temp_02
	PLA
	STA Temp_01
	JSR Obj_47_Sub2
	JSR Object_FindFreeSlotRandom
	JSR Obj_47_Sub2
	LDX Object_Slot
loc_02_A494:
	RTS
Obj_47_Sub2:
	LDA $0537
	BNE loc_02_A4C4
	LDA #$02
	STA Temp_04
loc_02_A49E:
	LDA Temp_02
	STA Sprite_RAM,Y
	LDA Obj_47_Data9,X
	STA Sprite_RAM+1,Y
	LDA #$03
	ORA Obj_47_Data10,X
	STA Sprite_RAM+2,Y
	LDA Temp_01
	STA Sprite_RAM+3,Y
	CLC
	ADC #$08
	STA Temp_01
	INY
	INY
	INY
	INY
	INX
	DEC Temp_04
	BNE loc_02_A49E
loc_02_A4C4:
	RTS
Objects_SharedSub45:
	LDA Objects_State,X
	CMP #$06
	BEQ loc_02_A4D2
	CLC
	LDA Objects_Frozen
	BEQ loc_02_A4D2
	SEC
loc_02_A4D2:
	RTS
Obj_25_Init:
	LSR Objects_YHi,X
	LDA Objects_Y,X
	ROR A
	LSR A
	LSR A
	LSR A
	STA Objects_Y,X
	INC $7978
	LDA World_Current
	STA Objects_Var2,X
	RTS
	.byte $10, $21, $42, $80, $19, $00, $10, $82, $4A, $10, $39, $00, $11, $41, $42, $18
	.byte $59, $00, $01, $E1, $7A, $08, $79, $00, $00, $4C, $35, $08, $66, $00, $01, $E8
	.byte $55, $81, $66, $00
Obj_25_Data1:
	.byte $00, $03, $06, $09, $0C, $0F
Obj_25_Data2:
	.byte $00, $18
Obj_25_Main:
	JSR Obj_25_Sub1
	LDA #$00
	ROR A
	STA Temp_00
	ROL A
	ROL A
	TAY
	LDA Obj_25_Data2,Y
	STA Temp_0E
	LDA #$E6
	STA Temp_02
	LDA #$A4
	STA Temp_03
	LDY a:Objects_Y,X
	LDA Obj_25_Data1,Y
	ASL A
	CLC
	ADC Temp_02
	STA Temp_02
	BCC loc_02_A53A
	INC Temp_03
loc_02_A53A:
	LDX Player_Current
	LDY #$00
	LDA (Temp_02),Y
	JSR Obj_25_Sub3
	STA $797D,X
	INY
	LDA (Temp_02),Y
	JSR Obj_25_Sub2
	STA $797F,X
	INY
	LDA (Temp_02),Y
	JSR Obj_25_Sub2
	STA $797B,X
	INY
	LDA (Temp_02),Y
	JSR Obj_25_Sub2
	STA Temp_04
	INY
	LDA (Temp_02),Y
	JSR Obj_25_Sub3
	STA $7981,X
	STA World_Current
	LDA Temp_04
	AND #$80
	STA $0722,X
	LDA Temp_04
	ASL A
	ASL A
	ROL A
	ROL A
	ROL A
	STA $0724,X
	LDX Object_Slot
	LDA Frame_Counter
	AND #$03
	BNE loc_02_A5E0
	LDA World_Current
	PHA
	CMP Objects_Var2,X
	BEQ loc_02_A5DC
	LDA Temp_00
	BMI loc_02_A5A1
	LDA Objects_Var2,X
	CMP #$09
	BNE loc_02_A59C
	LDA #$FF
	STA Objects_Var2,X
loc_02_A59C:
	INC Objects_Var2,X
	JMP loc_02_A5A9
loc_02_A5A1:
	DEC Objects_Var2,X
	BPL loc_02_A5A9
	LDA #$09
	STA Objects_Var2,X
loc_02_A5A9:
	LDA Objects_Var2,X
	STA World_Current
	LDA $7C28
	BNE loc_02_A5C7
	LDA #$1E
	STA $7C28
	LDA #$90
	STA Sound_RequestSFX
	LDA #$08
	STA Sound_RequestSFX3
	LDA Temp_0E
	STA $04EF
loc_02_A5C7:
	TXA
	PHA
	TYA
	PHA
	LDA #<StatusBar_DrawWorld
	STA FarCall_Target
	LDA #>StatusBar_DrawWorld
	STA FarCall_Target+1
	LDA #.bank(StatusBar_DrawWorld)
	JSR FarCall_MapA000
	PLA
	TAY
	PLA
	TAX
loc_02_A5DC:
	PLA
	STA World_Current
loc_02_A5E0:
	RTS
Obj_25_Sub1:
	LDY Objects_YHi,X
	BNE loc_02_A5E9
	LDA Player_ScreenX
	ASL A
	RTS
loc_02_A5E9:
	LDA Player_YHi
	LSR A
	RTS
Obj_25_Sub2:
	BIT Temp_00
	BPL loc_02_A5F5
	ASL A
	ASL A
	ASL A
	ASL A
loc_02_A5F5:
	AND #$F0
	RTS
Obj_25_Sub3:
	BIT Temp_00
	BMI loc_02_A600
	LSR A
	LSR A
	LSR A
	LSR A
loc_02_A600:
	AND #$0F
	RTS
Objects_SharedData52:
	.byte $13, $D7, $F9, $36, $7F
Obj_45_Init:
	LDA Objects_SharedData52,X
	STA Objects_Var1,X
Obj_30_Init:
	LDA Objects_X,X
	ORA #$04
	STA Objects_X,X
	RTS
Obj_30_Main:
	LDA $0694,X
	BEQ loc_02_A628
	LDA #$08
	STA Objects_State,X
	LDA #$1F
	STA Objects_Timer,X
	LDA #$08
	STA Sound_RequestSFX1
loc_02_A628:
	JSR Object_MoveYCapped
	INC Objects_YVel,X
	INC Objects_YVel,X
	INC Objects_YVel,X
	JSR Object_DetectCollisions
	LDA Objects_Collision,X
	AND #$03
	BNE loc_02_A63D
	JSR Object_MoveX
loc_02_A63D:
	JSR Objects_SharedSub51
	JSR Objects_SharedSub46
	LDY #$04
	LDA Objects_Collision,X
	AND #$04
	BEQ loc_02_A668
	LDA #$00
	BCC loc_02_A666
	LDA $EF
	STA Objects_SpriteAttr,X
loc_02_A654:
	LDA Frame_Counter
	LSR A
	LSR A
	AND #$02
	TAY
	LDA Objects_SpriteAttr,X
	ASL A
	ASL A
	LDA #$08
	BCS loc_02_A666
	LDA #$F8
loc_02_A666:
	STA Objects_XVel,X
loc_02_A668:
	TYA
	STA Objects_Frame,X
	JSR Object_DeleteIfOffscreen
	JSR Object_HitTestPlayer
loc_02_A672:
	LSR Objects_Frame,X
	LDA Frame_Counter
	LSR A
	ROL Objects_Frame,X
Object_RunByType_Table_00:
	JSR Object_IsOffscreen
	BNE loc_02_A6AA
	JSR Object_CalcScreenPos
	LDY Object_GroupIndex
	LDA ObjGroup2_Attr5,Y
	CLC
	ADC Objects_Frame,X
	TAY
	LDA ObjGroup2_SpriteTiles,Y
	LDY Objects_SpriteOffset,X
	STA Sprite_RAM+1,Y
	LDA Objects_ScreenY,X
	STA Sprite_RAM,Y
	LDA Objects_SpriteAttr2,X
	ORA Objects_SpriteAttr,X
	STA Sprite_RAM+2,Y
	LDA Objects_ScreenX,X
	STA Sprite_RAM+3,Y
loc_02_A6AA:
	RTS
Obj_45_Main:
	JSR Objects_SharedSub45
	BCS loc_02_A672
	JSR Objects_SharedSub50
	LDY #$04
	LDA Objects_Collision,X
	AND #$04
	BEQ loc_02_A668
	INC Objects_Var1,X
	LDA Objects_Var1,X
	AND #$A0
	BEQ loc_02_A666
	ASL A
	LDA Objects_Var1,X
	TAY
	AND #$5F
	BNE loc_02_A6D8
	BCC loc_02_A6D5
	JSR Object_OffsetFromPlayerX
	EOR #$40
	STA Objects_SpriteAttr,X
loc_02_A6D5:
	JSR Object_FlipH
loc_02_A6D8:
	JMP loc_02_A654
Objects_SharedSub46:
	LDY Objects_Var1,X
	JSR Object_OffsetFromPlayerX
	EOR $EF
	ASL A
	BPL loc_02_A6E7
	LDY #$00
loc_02_A6E7:
	CPY #$14
	BCS loc_02_A6EE
	INY
	STY Objects_Var1,X
loc_02_A6EE:
	RTS
Obj_2F_Data1:
	.byte $01, $FF
Obj_2F_Data2:
	.byte $05, $FB
Obj_2F_Init:
	LDA #$FF
	STA Objects_Var5,X
	LDY #$04
loc_02_A6FA:
	LDA Objects_State,Y
	BEQ loc_02_A70B
	LDA Objects_ID,Y
	CMP #$48
	BNE loc_02_A70B
	TYA
	STA Objects_Var5,X
	RTS
loc_02_A70B:
	DEY
	BPL loc_02_A6FA
	RTS
Obj_2F_Main:
	LDY Objects_Var5,X
	BMI loc_02_A71D
	LDA a:Objects_Var2,Y
	CMP #$01
	BEQ loc_02_A71D
	BNE loc_02_A72A
loc_02_A71D:
	JSR Objects_SharedSub46
	BCS loc_02_A72A
	LDA #$00
	STA Objects_XVel,X
	STA Objects_YVel,X
	BEQ loc_02_A762
loc_02_A72A:
	JSR Object_PlayerDistX
	LDA Objects_XVel,X
	CMP Obj_2F_Data2,Y
	BEQ loc_02_A73A
	CLC
	ADC Obj_2F_Data1,Y
	STA Objects_XVel,X
loc_02_A73A:
	LDA Obj_2F_Data3,Y
	STA Objects_SpriteAttr,X
	JSR Object_OffsetFromPlayerY
	LDY #$00
	LDA Temp_0E
	SEC
	SBC #$04
	BMI loc_02_A74D
	INY
loc_02_A74D:
	LDA Objects_YVel,X
	CMP Obj_2F_Data2,Y
	BEQ loc_02_A75A
	CLC
	ADC Obj_2F_Data1,Y
	STA Objects_YVel,X
loc_02_A75A:
	JSR Object_MoveX
	JSR Object_MoveYCapped
	LDA #$01
loc_02_A762:
	STA Objects_Frame,X
	JSR Object_HitTestPlayer
	JSR Objects_SharedSub16
Objects_SharedSub47:
	JSR Object_DeleteIfOffscreen
	JMP Object_Draw
	.byte $F0, $10, $00
Obj_2F_Data3:
	.byte $40, $00
Obj_31_Data1:
	.byte $B7, $AF
Obj_31_Data2:
	.byte $E8, $18
Obj_31_Data3:
	.byte $10, $F8
Obj_31_Init:
	INC $0470,X
	RTS
Obj_31_Main:
	LDA Objects_Frozen
	BNE loc_02_A7DD
	LDA Objects_State,X
	CMP #$02
	BNE loc_02_A7DD
	JSR Object_HitTestPlayer
	JSR Obj_31_Sub1
	JSR Objects_SharedSub19
	LDA a:Objects_Collision,X
	AND #$03
	BEQ loc_02_A7A3
	LDA Objects_SpriteAttr,X
	EOR #$40
	STA Objects_SpriteAttr,X
loc_02_A7A3:
	LDA a:Objects_Collision,X
	AND #$04
	BEQ loc_02_A7DA
	LDA Objects_Var5,X
	BNE loc_02_A7DA
	LDA Frame_Counter
	AND #$10
	ASL A
	ASL A
	STA Objects_SpriteAttr,X
	JSR Object_OffsetFromPlayerX
	LDA Temp_0E
	CMP #$12
	BPL loc_02_A7DD
	CMP #$EE
	BMI loc_02_A7DD
	INC Objects_Var5,X
	LDA Temp_0F
	EOR #$40
	STA Objects_SpriteAttr,X
	LDA Temp_0F
	ROL A
	ROL A
	TAY
	LDA Obj_31_Data2,Y
	STA a:Objects_XVel,X
loc_02_A7DA:
	JSR Object_PlayerContact
loc_02_A7DD:
	JSR Object_CalcOffscreenH
	JSR Object_CalcOffscreenV
	LDA Objects_SpriteAttr,X
	AND #$40
	BEQ loc_02_A7F7
	LDA a:Objects_X,X
	CLC
	ADC #$08
	STA a:Objects_X,X
	ROL Objects_OffscreenH,X
	PHP
loc_02_A7F7:
	JSR Object_DrawByFrame
	LDA Objects_SpriteOffset,X
	CLC
	ADC #$10
	TAY
	LDA #$F8
	STA Sprite_RAM,Y
	STA Sprite_RAM+4,Y
	LDA Objects_SpriteAttr,X
	AND #$40
	BEQ loc_02_A81E
	LDA a:Objects_X,X
	SEC
	SBC #$08
	STA a:Objects_X,X
	PLP
	BCC loc_02_A825
	BCS loc_02_A842
loc_02_A81E:
	LDA Objects_OffscreenH,X
	AND #$20
	BNE loc_02_A842
loc_02_A825:
	LDA Objects_OffscreenV,X
	AND #$02
	BNE loc_02_A842
	LDA a:Objects_ScreenY,X
	STA Sprite_RAM,Y
	LDA Objects_OffscreenV,X
	AND #$01
	BNE loc_02_A842
	LDA a:Objects_ScreenY,X
	CLC
	ADC #$10
	STA Sprite_RAM+4,Y
loc_02_A842:
	LDA #$A9
	STA Sprite_RAM+1,Y
	LDA Objects_Frame,X
	AND #$01
	TAX
	LDA Obj_31_Data1,X
	STA Sprite_RAM+5,Y
	LDA $01FA,Y
	STA Sprite_RAM+2,Y
	STA Sprite_RAM+6,Y
	AND #$40
	ROL A
	ROL A
	ROL A
	TAX
	LDA $01F3,Y
	CLC
	ADC Obj_31_Data3,X
	STA Sprite_RAM+3,Y
	STA Sprite_RAM+7,Y
	LDX Object_Slot
	LDA Objects_SpriteAttr,X
	BPL loc_02_A884
	LDA Sprite_RAM+1,Y
	PHA
	LDA Sprite_RAM+5,Y
	STA Sprite_RAM+1,Y
	PLA
	STA Sprite_RAM+5,Y
loc_02_A884:
	JMP Object_DeleteIfOffscreen
Obj_31_Sub1:
	JSR Object_MoveXY
	LDA Objects_Collision,X
	TAY
	AND #$04
	BEQ loc_02_A894
	JSR Object_LandOnFloor
loc_02_A894:
	TYA
	AND #$08
	BEQ loc_02_A89D
	LDA #$04
	STA Objects_YVel,X
loc_02_A89D:
	LDA $04A0
	CMP #$F3
	BNE loc_02_A8B4
	LDA #$D0
	STA Objects_YVel,X
	LDA Objects_X,X
	ASL A
	ASL A
	ASL A
	ASL A
	EOR Objects_XVel,X
	AND #$80
	BNE loc_02_A8D2
loc_02_A8B4:
	TYA
	AND #$03
	BEQ loc_02_A8D8
	CPX #$05
	BNE loc_02_A8D2
	LSR A
	LDA Objects_X,X
	AND #$0F
	LDY #$03
	BCS loc_02_A8C8
	LDY #$03
loc_02_A8C8:
	STY Temp_00
	CLC
	ADC Temp_00
	CMP #$08
	BCS loc_02_A8D2
	RTS
loc_02_A8D2:
	JSR Object_TurnAround
	JSR Object_FlipH
loc_02_A8D8:
	RTS
Obj_2E_Init:
	LDA Objects_Y,X
	CLC
	ADC #$0B
	STA Objects_Y,X
	BCC loc_02_A8E4
	INC Objects_YHi,X
loc_02_A8E4:
	LDA #$80
	STA Objects_SpriteAttr,X
	RTS
Obj_2E_Main:
	JSR Object_DeleteIfOffscreen
	JSR Object_CalcScreenPos
	JSR Obj_2E_Sub1
	LDA Objects_Var1,X
	CMP #$01
	BEQ loc_02_A903
	CMP #$02
	BEQ loc_02_A926
	LDA Objects_Frozen
	BNE loc_02_A8E4
	BEQ loc_02_A917
loc_02_A903:
	LDA Objects_Frozen
	BNE loc_02_A8E4
	LDA Objects_YVel,X
	SEC
	SBC #$04
	CMP #$F8
	BCS loc_02_A912
	LDA #$F8
loc_02_A912:
	STA Objects_YVel,X
	JSR Object_MoveYCapped
loc_02_A917:
	JSR Object_DetectCollisions
	LDA Objects_Collision,X
	AND #$0C
	BEQ loc_02_A926
	INC Objects_Var1,X
	LDA #$00
	STA Objects_YVel,X
loc_02_A926:
	LDA #$00
	STA $0746
	JSR Objects_SharedSub57
	BCC loc_02_A936
	LDA Objects_Var1,X
	BNE loc_02_A936
	INC Objects_Var1,X
loc_02_A936:
	RTS
Obj_2E_Sub1:
	JSR Object_DrawPrepare
	LDA Temp_02
	AND #$3F
	STA Temp_02
	LDA Frame_Counter
	LSR A
	PHP
	BCC loc_02_A94A
	TYA
	ADC #$07
	TAY
loc_02_A94A:
	JSR Object_DrawSpritePair
	LDA Temp_06
	PLP
	BCS loc_02_A954
	ADC #$08
loc_02_A954:
	TAY
	INX
	INX
	LDA #$10
	CLC
	ADC Temp_01
	STA Temp_01
	ASL Temp_07
	ASL Temp_07
	JSR Object_DrawSpritePair
	LDX Object_Slot
	RTS
Obj_24_Init:
	LDA #$F6
loc_02_A96A:
	STA Objects_XVel,X
	RTS
Obj_40_Init:
	LDA #$20
	STA Objects_SpriteAttr,X
Obj_26_Init:
	LDA Objects_Y,X
	BNE loc_02_A978
	DEC Objects_YHi,X
loc_02_A978:
	DEC Objects_Y,X
	RTS
Obj_2C_Init:
	LDA #$FA
	BNE loc_02_A96A
Obj_36_Init:
	LDA #$F8
	BNE loc_02_A96A
Obj_37_Init:
	INC Objects_Var2,X
	BNE Obj_26_Init
Objects_SharedSub48:
	JSR ExtraObj_FindSlot
	LDA #$19
	STA ExtraObj_ID,Y
	LDA #$00
	STA $06AC,Y
	STA ExtraObj_SpawnIndex,Y
	TYA
	STA Objects_Var4,X
	TXA
	STA ExtraObj_Var1,Y
	RTS
Obj_24_Data1:
	.byte $00, $03, $06, $03
Obj_24_Data2:
	.byte $F8, $F8, $FC, $F8
Obj_24_Data3:
	.byte $FF, $FF, $00, $FF
Obj_24_Main:
	LDA #$56
	STA CHRBank_Regs+4
	LDA Objects_Var4,X
	BMI loc_02_A9E8
	BNE loc_02_A9CA
	LDA Objects_OffscreenH,X
	STA Temp_00
	AND #$E0
	STA Objects_OffscreenH,X
	JSR Objects_SharedSub48
	LDA Temp_00
	STA Objects_OffscreenH,X
loc_02_A9CA:
	LDY Objects_Var4,X
	BMI loc_02_A9E8
	LDA Objects_X,X
	CLC
	ADC #$08
	STA ExtraObj_X,Y
	LDA Objects_XHi,X
	ADC #$00
	STA $05A5,Y
	LDA Objects_Y,X
	STA ExtraObj_Y,Y
	LDA Objects_YHi,X
	STA Objects_Var3+5,Y
loc_02_A9E8:
	LDA Frame_Counter
	LSR A
	LSR A
	AND #$03
	TAY
	LDA Obj_24_Data1,Y
	STA Objects_Frame,X
	LDA Objects_Y,X
	PHA
	CLC
	ADC Obj_24_Data2,Y
	STA Objects_Y,X
	LDA Objects_YHi,X
	PHA
	CLC
	ADC Obj_24_Data3,Y
	STA Objects_YHi,X
	JSR Objects_SharedSub53
	PLA
	STA Objects_YHi,X
	PLA
	STA Objects_Y,X
	JSR Object_DrawPrepare
	LDX Object_Slot
	JMP loc_02_AA1B
Obj_2C_Main:
	JSR Objects_SharedSub53
loc_02_AA1B:
	LDA Objects_Frozen
	BNE loc_02_AA52
	JSR Object_MoveX
	JSR Object_MoveYCapped
	JMP Object_HitTestPlayer
loc_02_AA28:
	LDA Temp_0B
	LSR A
	BCC loc_02_AA52
	LDA Player_YVel
	BMI loc_02_AA52
Objects_SharedSub49:
	LDA Objects_Y,X
	SEC
	SBC #$1F
	STA Player_Y
	LDA Objects_YHi,X
	SBC #$00
	STA Player_YHi
	LDY #$00
	STY Player_InAir
	LDA $0746
	BPL loc_02_AA48
	DEY
loc_02_AA48:
	CLC
	ADC Player_X
	STA Player_X
	TYA
	ADC Player_XHi
	STA Player_XHi
loc_02_AA52:
	RTS
Obj_26_Main:
	JSR Objects_SharedSub53
	LDA Objects_Frozen
	BNE loc_02_AA73
	JSR Object_MoveX
	JSR Objects_SharedSub57
	LDA Objects_XVel,X
	BNE loc_02_AA67
	BCS loc_02_AA71
	RTS
loc_02_AA67:
	CMP #$06
	BEQ loc_02_AA73
	LDA $055B
	LSR A
	BCS loc_02_AA73
loc_02_AA71:
	INC Objects_XVel,X
loc_02_AA73:
	RTS
Objects_SharedSub50:
	JSR Object_MoveXY
	LDA Objects_Collision,X
	AND #$08
	BEQ loc_02_AA7F
	STA Objects_YVel,X
loc_02_AA7F:
	LDA Objects_Collision,X
	AND #$03
	BEQ Objects_SharedSub51
	LDA Objects_XVel,X
	BEQ Objects_SharedSub51
	JSR Object_TurnAround
Objects_SharedSub51:
	LDA Objects_Collision,X
	AND #$04
	BEQ loc_02_AA73
	JMP Object_LandOnFloor
Objects_SharedData53:
	.byte $F0, $10
Objects_SharedData54:
	.byte $FF, $01
Obj_27_Main:
	LDA Objects_Frozen
	BNE Objects_SharedSub53
	JSR Objects_SharedSub52
	JSR Object_MoveX
	JMP Objects_SharedSub57
Objects_SharedData55:
	.byte $41, $23
Objects_SharedSub52:
	LDA Objects_Timer,X
	BNE Objects_SharedSub53
	LDA $055B
	LSR A
	BCS Objects_SharedSub53
	LDY Objects_Var1,X
	LDA Objects_XVel,X
	ADC Objects_SharedData54,Y
	STA Objects_XVel,X
	CMP Objects_SharedData53,Y
	BNE Objects_SharedSub53
	TYA
	EOR #$01
	STA Objects_Var1,X
	LDY Objects_Var2,X
	LDA Objects_SharedData55,Y
	STA Objects_Timer,X
Objects_SharedSub53:
	JSR Object_DeleteIfOffscreen
	JMP loc_02_B57E
Obj_28_Main:
	LDA Objects_Frozen
	BNE Objects_SharedSub53
	LDA Objects_YVel,X
	STA Objects_XVel,X
	JSR Objects_SharedSub52
	LDA Objects_XVel,X
	STA Objects_YVel,X
	JSR Object_MoveYCapped
	LDA #$00
	STA $0746
	JMP Objects_SharedSub57
Obj_3E_Init:
	LDA $05DC
	BEQ loc_02_AB02
	LDA Camera_Y
	CLC
	ADC #$94
	STA Objects_Y,X
	LDA $0535
	ADC #$00
	STA Objects_YHi,X
loc_02_AB02:
	RTS
Obj_3E_Data1:
	.byte $02, $06, $0A
Obj_3E_Data2:
	.byte $02, $FF, $FC
Obj_3E_Main:
	JSR Objects_SharedSub16
	JSR Objects_SharedSub53
	LDA Objects_Frozen
	BNE loc_02_AB02
	LDY Objects_Var2,X
	STA Objects_Var2,X
	LDA Obj_3E_Data1,Y
	LDY #$00
	SEC
	SBC Objects_Var1,X
	BPL loc_02_AB2B
	INY
	CMP #$FE
	BCS loc_02_AB2B
	LDA Objects_YVel,X
	BMI loc_02_AB2B
	INY
loc_02_AB2B:
	LDA Objects_YVel,X
	CLC
	ADC Obj_3E_Data2,Y
	STA Objects_YVel,X
	JSR Object_MoveYCapped
	LDA Objects_Var1,X
	CLC
	ADC $0746
	STA Objects_Var1,X
	LDA #$00
	STA $0746
	JSR Objects_SharedSub57
	BCC loc_02_AB5C
	ROL $799A
	LDA Player_YVel
	BEQ loc_02_AB53
	LSR A
	LSR A
	STA Objects_YVel,X
loc_02_AB53:
	LDY Player_Power
	BEQ loc_02_AB59
	LDY #$01
loc_02_AB59:
	INY
	STY Objects_Var2,X
loc_02_AB5C:
	RTS
Obj_40_Main:
	LDA Frame_Counter
	ASL A
	ASL A
	ASL A
	AND #$80
	ORA #$20
	STA Objects_SpriteAttr,X
	JSR Objects_SharedSub53
	LDA Objects_Frozen
	BNE loc_02_ABD1
	JSR Object_MoveYCapped
	JSR Object_MoveX
	JSR Objects_SharedSub57
	JSR Objects_SharedSub6
	CMP #$4E
	BEQ loc_02_AB87
	CMP #$4F
	BNE loc_02_AB94
loc_02_AB84:
	DEC Objects_YVel,X
	RTS
loc_02_AB87:
	LDA Objects_Y,X
	AND #$0F
	CMP #$04
	BCS loc_02_AB84
	LDA #$00
	STA Objects_YVel,X
	RTS
loc_02_AB94:
	LDA $E5
	PHA
	ASL A
	ROL A
	ROL A
	AND #$03
	TAY
	PLA
	CMP $7CE3,Y
	BCS loc_02_ABA6
	INC Objects_YVel,X
	RTS
loc_02_ABA6:
	JSR Object_LandOnFloor
	LDA Objects_Y,X
	SEC
	SBC #$01
	STA Objects_Y,X
	LDA Objects_YHi,X
	SBC #$00
	STA Objects_YHi,X
	RTS
Obj_36_Main:
	JSR Objects_SharedSub53
	LDA Objects_Frozen
	BNE loc_02_ABD1
	JSR Object_MoveYCapped
	JSR Object_MoveX
	JSR Objects_SharedSub57
	LDA Objects_YVel,X
	BNE loc_02_ABCF
	BCC loc_02_ABD1
	STA Objects_XVel,X
loc_02_ABCF:
	INC Objects_YVel,X
loc_02_ABD1:
	RTS
Obj_3C_Init:
	INC Objects_Var2,X
Obj_3A_Init:
	LDA Objects_X,X
	ORA #$08
	STA Objects_X,X
	LDA Objects_Y,X
	ORA #$06
	STA Objects_Y,X
loc_02_ABE0:
	RTS
Obj_3A_Data1:
	.byte $FA, $06, $FB, $05, $FC, $04, $FD, $03, $FE, $02, $FF, $01, $00
Obj_3A_Data2:
	.byte $03, $02, $02, $02, $02, $00, $00, $00, $01, $01, $01, $01, $03, $03, $03, $03
Obj_3A_Data3:
	.byte $C9, $CF, $CE, $CB, $C8, $CA, $CD, $CC, $C9, $CE, $CF, $CB, $C8, $CA, $CC, $CD
Obj_3A_Data4:
	.byte $0A, $10, $0F, $0C, $09, $0B, $0E, $0D, $0A, $0F, $10, $0C, $09, $0B, $0D, $0E
Obj_3A_Data5:
	.byte $F0, $F0, $F0, $F0, $00, $10, $10, $10, $10, $10, $10, $10, $00, $F0, $F0, $F0
	.byte $00
Obj_3A_Data6:
	.byte $00, $08, $08, $10, $10, $10, $08, $08, $00, $F8, $F8, $F0, $F0, $F0, $F8, $F8
	.byte $00
Obj_3A_Main:
	JSR Objects_SharedSub53
	LDA Objects_Frozen
	BNE loc_02_ABE0
	LDA Objects_Var2,X
	BEQ loc_02_AC50
	LSR A
	BEQ loc_02_AC53
	INC Objects_YVel,X
loc_02_AC50:
	JMP loc_02_ACD9
loc_02_AC53:
	LDA Objects_YVel,X
	BEQ loc_02_AC61
	LDA Objects_Y,X
	AND #$0F
	CMP #$06
	BNE loc_02_ACD9
	BEQ loc_02_AC69
loc_02_AC61:
	LDA Objects_X,X
	AND #$0F
	CMP #$08
	BNE loc_02_ACD9
loc_02_AC69:
	LDA #$03
	STA Temp_0C
	LDY Object_GroupIndex
	LDA ObjGroup2_Attr2,Y
	AND #$F0
	LSR A
	STA Temp_00
	LSR A
	CLC
	ADC Temp_00
	TAY
loc_02_AC7D:
	STY Temp_0D
	JSR Objects_SharedSub6
	LDY Temp_0C
	STA a:Temp_08,Y
	LDY Temp_0D
	INY
	INY
	INY
	DEC Temp_0C
	BPL loc_02_AC7D
	LDA #$0C
	STA Temp_0C
	LDA Objects_Var1,X
	STA Temp_0D
loc_02_AC98:
	LDY Temp_0C
	LDA Obj_3A_Data1,Y
	CLC
	ADC Temp_0D
	AND #$0F
	TAY
	LDX Obj_3A_Data2,Y
	LDA Temp_08,X
	CMP Obj_3A_Data3,Y
	BEQ loc_02_ACCA
	CMP Obj_3A_Data4,Y
	BEQ loc_02_ACCA
	CPY Temp_0D
	BNE loc_02_ACC0
	CMP #$D0
	BNE loc_02_ACC0
	TYA
	EOR #$08
	TAY
	BPL loc_02_ACCA
loc_02_ACC0:
	DEC Temp_0C
	BPL loc_02_AC98
	LDX Object_Slot
	INC Objects_Var2,X
	LDY #$10
loc_02_ACCA:
	LDX Object_Slot
	TYA
	STA Objects_Var1,X
	LDA Obj_3A_Data6,Y
	STA Objects_XVel,X
	LDA Obj_3A_Data5,Y
	STA Objects_YVel,X
loc_02_ACD9:
	JSR Object_MoveYCapped
	JSR Object_MoveX
	LDA Player_YVel
	BMI loc_02_ACEE
	JSR Objects_SharedSub57
	BCC loc_02_ACEE
	LDA Objects_Var2,X
	ORA #$01
	STA Objects_Var2,X
loc_02_ACEE:
	RTS
Obj_29_Init_Data1:
	.byte $00, $40
Obj_29_Init_Data2:
	.byte $F8, $08
Obj_29_Init:
	LDY a:$005B
	LDA Obj_29_Init_Data1,Y
	STA Objects_SpriteAttr,X
	LDA Obj_29_Init_Data2,Y
	STA Objects_XVel,X
	RTS
Obj_29_Data1:
	.byte $04, $04, $04, $04, $04, $02, $02, $03, $03, $03, $03, $02, $02, $02, $02
Obj_29_Data2:
	.byte $00, $02, $03, $02, $01
	.res 25, $00
Obj_29_Data3:
	.byte $00, $F4, $F4, $F4, $F4, $F4, $F4, $F2, $F0, $EF, $EE, $EE, $EF, $F0, $F2, $F4
	.byte $F6, $F9, $FC, $FF, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00
Obj_29_Main:
	LDA Objects_Timer,X
	LSR A
	STA Objects_Var2,X
	ROL A
	BEQ loc_02_AD71
	LSR A
	BNE loc_02_AD63
	JSR Obj_29_Sub1
	LDA Objects_Var1,X
	BEQ loc_02_AD63
	INC Objects_Timer,X
loc_02_AD63:
	LDA Objects_Timer,X
	LSR A
	LSR A
	TAY
	LDA Obj_29_Data1,Y
	STA Objects_Frame,X
	BPL loc_02_ADC7
loc_02_AD71:
	JSR Objects_SharedSub54
	LDA Objects_Collision,X
	AND #$04
	BEQ loc_02_ADB2
	LDA Frame_Counter
	LSR A
	LSR A
	LSR A
	AND #$01
	STA Objects_Frame,X
	LDA Frame_Counter
	ADC Objects_SharedData52,X
	BMI loc_02_ADC7
	JSR Object_OffsetFromPlayerX
	EOR Objects_SpriteAttr,X
	ASL A
	BPL loc_02_ADA0
	LDA Frame_Counter
	AND #$07
	BNE loc_02_ADB2
	JSR Object_FlipH
	JMP loc_02_ADB2
loc_02_ADA0:
	LDA Temp_0E
	CLC
	ADC #$20
	CMP #$40
	BCS loc_02_ADB2
	JSR Object_OffsetFromPlayerY
	LDA Temp_0E
	CMP #$08
	BCC loc_02_ADB6
loc_02_ADB2:
	LDA #$00
	BEQ loc_02_ADBA
loc_02_ADB6:
	LDA Objects_Var1,X
	ADC #$10
loc_02_ADBA:
	STA Objects_Var1,X
	BPL loc_02_ADC7
	LDA #$3A
	STA Objects_Timer,X
	LDA #$00
	STA Objects_XVel,X
loc_02_ADC7:
	JSR Objects_SharedSub50
	JSR Object_PlayerInteract
	JSR Object_DeleteIfOffscreen
Object_RunByType_Table_03:
	JSR Object_DrawPrepare
	LDA Temp_02
	BPL loc_02_ADE6
	LDX Object_Slot
	LDA Objects_Var2,X
	TAX
	LDA Temp_00
	CLC
	ADC Obj_29_Data3,X
	STA Temp_00
	LDX Temp_05
loc_02_ADE6:
	JSR Object_DrawSpritePair
	LDX Object_Slot
	LDY Objects_Var2,X
	LDA Objects_ScreenY,X
	BIT Temp_02
	BMI loc_02_ADF7
	CLC
	ADC Obj_29_Data3,Y
loc_02_ADF7:
	STA Temp_00
	LDA Obj_29_Data2,Y
	BIT Temp_02
	BVC loc_02_AE03
	JSR Math_Negate
loc_02_AE03:
	CLC
	ADC Temp_01
	STA Temp_01
	LDX #$A4
	LDA Temp_06
	CLC
	ADC #$08
	TAY
	JSR Object_DrawSpritePair
	LDA #$02
	STA Sprite_RAM+2,Y
	ORA #$C0
	STA Sprite_RAM+6,Y
	LDX Object_Slot
	RTS
Obj_29_Sub1:
	JSR ExtraObj_FindSlot
	STA Objects_Var1,X
	LDA #$07
	STA ExtraObj_ID,Y
	LDA Objects_X,X
	STA ExtraObj_X,Y
	LDA Objects_Y,X
	SEC
	SBC #$0E
	STA ExtraObj_Y,Y
	LDA Objects_YHi,X
	SBC #$00
	STA Objects_Var3+5,Y
	JSR Objects_SharedSub54
	ASL A
	ASL A
	STA ExtraObj_YVel,Y
	LDA #$00
	STA ExtraObj_XVel,Y
	STA ExtraObj_Var1,Y
	RTS
Objects_SharedSub54:
	LDA Objects_SpriteAttr,X
	ASL A
	ASL A
	LDA #$08
	BCS loc_02_AE5A
	LDA #$F8
loc_02_AE5A:
	STA Objects_XVel,X
	RTS
Obj_46_Init:
	LDA Objects_X,X
	ORA #$08
	STA Objects_X,X
	LDA #$10
	BNE loc_02_AE6C
Obj_2A_Init:
	JSR Obj_29_Init
	LDA #$0C
loc_02_AE6C:
	STA Objects_Var1,X
	RTS
Obj_46_Main:
	LDA Objects_State,X
	CMP #$06
	BEQ loc_02_AE79
	JMP loc_02_AF13
loc_02_AE79:
	LDA #$08
	STA Objects_State,X
	LDA #$1F
	STA Objects_Timer,X
loc_02_AE83:
	INC $7C23,X
	JSR ExtraObj_FindSlot
	LDA #$07
	STA ExtraObj_ID,Y
	LDA Objects_X,X
	STA ExtraObj_X,Y
	LDA Objects_Y,X
	SEC
	SBC Objects_Var1,X
	STA ExtraObj_Y,Y
	LDA Objects_YHi,X
	SBC #$00
	STA Objects_Var3+5,Y
	LDA #$01
	STA ExtraObj_Var1,Y
	LSR A
	STA ExtraObj_YVel,Y
	LDA Objects_Var7,X
	AND #$7C
	LSR A
	LSR A
	TAX
	LDA Objects_SharedData56,X
	JSR Math_Negate
	ASL A
	ASL A
	ASL A
	ASL A
	STA ExtraObj_XVel,Y
	LDX Object_Slot
	JMP loc_02_AF62
Objects_SharedData56:
	.byte $00, $FF, $FE, $FD, $FD, $FD, $FE, $FF, $00, $01, $02, $03, $03, $03, $02, $01
	.byte $00, $FF, $FF, $FF, $00, $01, $01, $01
Objects_SharedData57:
	.byte $00, $FF, $00, $01
Obj_2A_Main:
	LDA Objects_State,X
	CMP #$06
	BNE loc_02_AEF0
	LDA $7C23,X
	BEQ loc_02_AE83
	JMP loc_02_AF62
loc_02_AEF0:
	JSR Objects_SharedSub50
	LDA Objects_Collision,X
	AND #$04
	BEQ loc_02_AF13
	LDA Frame_Counter
	ADC Objects_SharedData52,X
	AND #$9F
	BNE loc_02_AF09
	LDA Objects_XVel,X
	JSR Math_Negate
	STA Objects_XVel,X
loc_02_AF09:
	LDA Frame_Counter
	ASL A
	ASL A
	ASL A
	AND #$40
	STA Objects_SpriteAttr,X
loc_02_AF13:
	LDA Objects_Var7,X
	BEQ loc_02_AF21
	LDA $055B
	LSR A
	BCC loc_02_AF21
	DEC Objects_Var7,X
loc_02_AF21:
	LDY #$00
	LDA Objects_Var7,X
	PHA
	AND #$C0
	LSR A
	LSR A
	STA Temp_00
	PLA
	ASL A
	EOR Objects_Var7,X
	AND Temp_00
	BEQ loc_02_AF37
	INY
loc_02_AF37:
	TYA
	STA Objects_Frame,X
	LDA Objects_Var7,X
	AND #$3F
	BNE loc_02_AF4F
	LDY #$BF
	LDA $055B
	BPL loc_02_AF4B
	LDY #$5F
loc_02_AF4B:
	TYA
	STA Objects_Var7,X
loc_02_AF4F:
	LDA Objects_Var7,X
	AND #$7C
	LSR A
	LSR A
	TAY
	LDA Objects_Var1,X
	CLC
	ADC Objects_SharedData56,Y
	STA Objects_Var1,X
	JSR Object_HitTestPlayer
loc_02_AF62:
	JSR Object_DeleteIfOffscreen
Object_RunByType_Table_0E:
	JSR Object_DrawPrepare
	LDX Object_Slot
	LDA Objects_ID,X
	CMP #$46
	BEQ loc_02_AF78
	LDA Temp_00
	CLC
	ADC #$06
	STA Temp_00
loc_02_AF78:
	LDX Temp_05
	LDA Temp_02
	BPL loc_02_AF81
	JSR Objects_SharedSub55
loc_02_AF81:
	JSR Object_DrawSpritePair
	LSR Temp_04
	LDA Temp_00
	CLC
	ADC #$10
	STA Temp_00
	TYA
	CLC
	ADC #$08
	TAY
	LDX Temp_05
	LDA Temp_02
	BMI loc_02_AF9B
	JSR Objects_SharedSub55
loc_02_AF9B:
	JSR Object_DrawSpritePair
	LDA Temp_02
	BMI loc_02_AFA4
	LDY Temp_06
loc_02_AFA4:
	LDA Temp_02
	AND #$BC
	ORA #$01
	STA Sprite_RAM+2,Y
	ORA #$40
	STA Sprite_RAM+6,Y
	LDX Object_Slot
	LDA Objects_ID,X
	CMP #$46
	BNE loc_02_AFC8
	LDA Sprite_RAM+10,Y
	AND #$BF
	STA Sprite_RAM+10,Y
	ORA #$40
	STA Sprite_RAM+14,Y
loc_02_AFC8:
	LDA Objects_State,X
	CMP #$06
	BEQ loc_02_B04C
	LDA Objects_YHi,X
	PHA
	LDA Objects_Y,X
	PHA
	SEC
	SBC Objects_Var1,X
	STA Objects_Y,X
	LDA Objects_YHi,X
	SBC #$00
	STA Objects_YHi,X
	LDY #$00
	JSR Objects_SharedSub22
	JSR Object_DrawPrepare
	LDA $055B
	LSR A
	AND #$03
	TAX
	LDA Temp_01
	CLC
	ADC Objects_SharedData57,X
	STA Temp_01
	TYA
	CLC
	ADC #$10
	TAY
	LDX #$A4
	JSR Object_DrawSpritePair
	LDA $055B
	LSR A
	LSR A
	LSR A
	ROR A
	AND #$80
	ORA #$02
	STA Sprite_RAM+2,Y
	EOR #$C0
	STA Sprite_RAM+6,Y
	LDX Object_Slot
	LDA Objects_State,X
	CMP #$06
	BEQ loc_02_B040
	LDA Objects_Frozen
	BNE loc_02_B040
	JSR Object_IsOffscreen
	BNE loc_02_B040
	LDA Objects_ID,X
	PHA
	LDA #$29
	STA Objects_ID,X
	JSR Object_HitTestPlayer1
	BCC loc_02_B03C
	LDA $0541
	BNE loc_02_B03C
	JSR Object_RunAttrRoutine
loc_02_B03C:
	PLA
	STA Objects_ID,X
loc_02_B040:
	PLA
	STA Objects_Y,X
	PLA
	STA Objects_YHi,X
	JSR Object_CalcOffscreenV
	JSR Object_CalcScreenPos
loc_02_B04C:
	JMP loc_02_B0F0
Objects_SharedSub55:
	LDX Object_Slot
	LDA Objects_ID,X
	LDX #$B8
	CMP #$2A
	BEQ loc_02_B05C
	LDX #$BA
loc_02_B05C:
	RTS
Obj_2B_Main:
	LDA Frame_Counter
	AND #$08
	LSR A
	LSR A
	LSR A
	STA Objects_Frame,X
	JSR Object_DeleteIfOffscreen
	JSR Objects_SharedSub56
	JSR Object_PlayerInteract
	LDA Objects_State,X
	CMP #$03
	BNE loc_02_B0A8
	LDA Objects_XVel,X
	ASL A
	PHA
	JSR Object_ClearVars
	LDA #$42
	STA Objects_ID,X
	LDA #$02
	STA Objects_State,X
	LDA Objects_Y,X
	CLC
	ADC #$10
	STA Objects_Y,X
	LDA Objects_YHi,X
	ADC #$00
	STA Objects_YHi,X
	LDA $056D
	BEQ loc_02_B09F
	LDA #$06
	STA Objects_State,X
loc_02_B09F:
	PLA
	STA Objects_XVel,X
	JMP loc_02_B0ED
; No caller found.
Unused_Jmp_02_B0A5:
	JMP loc_02_B0A8
loc_02_B0A8:
	JSR Object_DrawByFrame
	LDX Object_Slot
	RTS
Objects_SharedSub56:
	LDA Objects_Timer,X
	BEQ loc_02_B0B8
	LDA #$20
	STA Objects_SpriteAttr2,X
loc_02_B0B8:
	JSR Object_MoveXY
	LDA Objects_Collision,X
	AND #$08
	BEQ loc_02_B0C3
	STA Objects_YVel,X
loc_02_B0C3:
	LDA Objects_Collision,X
	AND #$03
	BEQ loc_02_B0D0
	LDA Objects_XVel,X
	BEQ loc_02_B0D0
	JSR Object_TurnAround
loc_02_B0D0:
	LDA Objects_Collision,X
	AND #$04
	BEQ loc_02_B0D9
	JSR Object_LandOnFloor
loc_02_B0D9:
	RTS
Obj_42_Main:
	LDA Frame_Counter
	AND #$08
	LSR A
	LSR A
	LSR A
	STA Objects_Frame,X
	JSR Object_DeleteIfOffscreen
	JSR Objects_SharedSub56
	JSR Object_PlayerInteract
loc_02_B0ED:
	JMP Object_Draw
loc_02_B0F0:
	LDA #$4F
	STA CHRBank_Regs+5
	RTS
Obj_39_Init:
	INC Objects_Var2,X
	RTS
Obj_33_Main:
	JSR Objects_SharedSub50
	LDA Frame_Counter
	LSR A
	LSR A
	AND #$02
	TAY
	JSR Object_OffsetFromPlayerX
	STA Temp_0D
	LDA Temp_0E
	CLC
	ADC #$03
	CMP #$06
	BCS loc_02_B127
	JSR Object_OffsetFromPlayerY
	LDA Temp_0E
	BMI loc_02_B127
	INY
	LDA Objects_Collision,X
	AND #$04
	BEQ loc_02_B127
	LDA #$00
	STA Objects_XVel,X
	LDA #$D0
	STA Objects_YVel,X
loc_02_B127:
	TYA
	STA Objects_Frame,X
	JSR Objects_SharedSub47
	JSR Object_HitTestPlayer
	LDA Objects_Var2,X
	BNE loc_02_B13B
	LDA Temp_0D
	STA Objects_SpriteAttr,X
	RTS
loc_02_B13B:
	LDA Objects_Timer,X
	BEQ loc_02_B146
	LSR A
	BNE loc_02_B169
	JSR Object_FlipH
loc_02_B146:
	LDA Objects_Collision,X
	AND #$04
	BEQ loc_02_B169
	LDA Objects_YVel,X
	BMI loc_02_B169
	DEC Objects_Var1,X
	BPL loc_02_B162
	LDA #$08
	STA Objects_Var1,X
	LDA #$20
	STA Objects_Timer,X
	LDA #$00
	STA Objects_XVel,X
	RTS
loc_02_B162:
	JSR Objects_SharedSub54
	LDA #$F0
	STA Objects_YVel,X
loc_02_B169:
	RTS
Obj_35_Data1:
	.byte $0F, $36, $28, $07, $0F, $36, $25, $07, $0F, $36, $39, $07, $0F, $36, $21, $07
Obj_35_Data2:
	.byte $01, $00, $00, $00, $00, $00, $12, $00
Obj_35_Init:
	LDY World_Current
	LDA Obj_35_Data2,Y
	PHA
	LSR A
	LSR A
	LSR A
	LSR A
	STA Objects_Frame,X
	ASL A
	ASL A
	ASL A
	ASL A
	EOR #$FF
	CLC
	ADC #$01
	STA Objects_XVel,X
	PLA
	AND #$0F
	PHA
	LDA Objects_Frame,X
	CLC
	ADC #$01
	ASL A
	ASL A
	ASL A
	TAY
	DEY
	LDX #$1B
loc_02_B1AC:
	LDA Obj_35_Data1,Y
	STA $07B3,X
	STA $7C43,X
	DEX
	DEY
	TYA
	AND #$07
	CMP #$07
	BNE loc_02_B1AC
	PLA
	TAY
	LDX Object_Slot
	JMP loc_02_B1D7
Obj_34_Init:
	LDA Objects_XHi,X
	BEQ loc_02_B1CD
	LDY #$03
	BNE loc_02_B1D7
loc_02_B1CD:
	LDY Objects_YHi,X
	BEQ loc_02_B1D7
	LDA a:$001E
	BEQ loc_02_B1D7
	INY
loc_02_B1D7:
	STY Objects_Var1,X
	LDA #<Objects_SharedSub91
	STA FarCall_Target
	LDA #>Objects_SharedSub91
	STA FarCall_Target+1
	LDA #.bank(Objects_SharedSub91)
	JSR FarCall_MapC000
	LDA #$01
	STA Objects_YHi,X
	STA $05D3
	LDA #$00
	STA Objects_Collision+1
	STA $057E
	STA $070D
	LDA #$28
	STA $070B
	LDA #$C8
	STA $070C
	RTS
	.byte $08, $04, $02, $01
Obj_34_Data1:
	.byte $04, $FC
Obj_34_Data2:
	.byte $01, $FF
Obj_34_Main:
	LDA Objects_ID,X
	CMP #$35
	BNE loc_02_B24C
	LDA #$88
	STA CHRBank_Regs+4
	LDA Objects_Var1,X
	CMP #$02
	BNE loc_02_B24C
	LDA Frame_Counter
	AND #$03
	BNE loc_02_B238
	LDY Objects_Var3,X
	LDA Objects_YVel,X
	CMP Obj_34_Data1,Y
	BNE loc_02_B232
	TYA
	EOR #$01
	STA Objects_Var3,X
loc_02_B232:
	CLC
	ADC Obj_34_Data2,Y
	STA Objects_YVel,X
loc_02_B238:
	JSR Object_MoveX
	JSR Object_MoveYCapped
	LDA Objects_XHi,X
	BNE loc_02_B28E
	LDA Objects_X,X
	CMP #$D0
	BCS loc_02_B28E
	LDA #$00
	STA Objects_XVel,X
loc_02_B24C:
	LDA Scroll_X
	BNE loc_02_B28E
	JSR Object_CalcOffscreenH
	JSR Object_IsOffscreen
	BNE loc_02_B28E
	LDA #$01
	STA $06D5
	JSR Object_OffsetFromPlayerX
	STA Objects_SpriteAttr,X
	JSR Obj_34_Sub1
	LDA $0544
	ORA StatusBar_Step
	BNE loc_02_B27D
	LDA Pad_PressedNow
	AND #$10
	BEQ loc_02_B27D
	LDA #$01
	STA $05D2
	LSR A
	STA $03CE
loc_02_B27D:
	LDA StatusBar_Step
	CMP #$04
	BNE loc_02_B28E
	LDA Pad_PressedNow
	AND #$F3
	BEQ loc_02_B28E
	LDA #$40
	STA Pad_PressedNow
loc_02_B28E:
	JSR Object_DrawByFrame
	LDA Objects_Var1,X
	SEC
	SBC #$01
	CMP #$02
	BCS loc_02_B2AA
	LDY Objects_SpriteOffset,X
	LDA Sprite_RAM+2,Y
	AND #$FC
	ORA #$01
	STA Sprite_RAM+2,Y
	STA Sprite_RAM+6,Y
loc_02_B2AA:
	RTS
Obj_34_Sub1:
	LDA Objects_Var2,X
	JSR JumpTable_Dispatch
Obj_34_Sub1_Table:
	.word Obj_34_Sub1_Table_00
	.word Obj_34_Sub1_Table_01
	.word Obj_34_Sub1_Table_02
	.word Obj_34_Sub1_Table_03
Obj_34_Data3:
	.byte $94, $90, $90, $90, $90, $90, $90, $90, $90, $90, $90, $90, $90, $90, $90, $90
	.byte $96, $92, $FE, $FE, $FE, $FE, $FE, $FE, $FE, $FE, $FE, $FE, $FE, $FE, $FE, $FE
	.byte $FE, $93, $95, $91, $91, $91, $91, $91, $91, $91, $91, $91, $91, $91, $91, $91
	.byte $91, $91, $97
Obj_34_Data4:
	.byte $00, $11, $11, $11, $11, $11, $11, $22
Obj_34_Sub1_Table_00:
	LDA #$FF
	STA $0544
	LDA #$81
	STA $05D3
	LDA #$5E
	STA CHRBank_Regs+1
	INC Objects_Var2,X
	RTS
Obj_34_Sub1_Table_01:
	LDX PPU_BufferLen
	LDA $070B
	STA PPU_Buffer,X
	LDA $070C
	STA PPU_Buffer+1,X
	CLC
	ADC #$20
	STA $070C
	BCC loc_02_B31F
	INC $070B
loc_02_B31F:
	LDA #$11
	STA PPU_Buffer+2,X
	STA Temp_00
	LDY $070D
	LDA Obj_34_Data4,Y
	TAY
loc_02_B32D:
	LDA Obj_34_Data3,Y
	STA PPU_Buffer+3,X
	INY
	INX
	DEC Temp_00
	BNE loc_02_B32D
	LDA #$00
	STA PPU_Buffer+3,X
	INX
	INX
	INX
	STX PPU_BufferLen
	LDX Object_Slot
	INC $070D
	LDA $070D
	CMP #$08
	BCC loc_02_B36F
	LDY Objects_Var1,X
	LDA Message_PtrLo_B2,Y
	STA Objects_Var5,X
	LDA Message_PtrHi_B2,Y
	STA Objects_Var6,X
	LDA #$28
	STA $070B
	LDA #$E9
	STA $070C
	LDA #$10
	STA Objects_Timer,X
	INC Objects_Var2,X
loc_02_B36F:
	RTS
Message_B2_1:
	.byte $FE, $C3, $D7, $D0, $DD, $DA, $FE, $8C, $DE, $CE, $EA, $FE, $FE, $FE, $FE, $FE
	.byte $BF, $D4, $D0, $D2, $D4, $FE, $D7, $D0, $CC, $FE, $D0, $CD, $FE, $FE, $FE, $DB
	.byte $D0, $CC, $CD, $FE, $CB, $D4, $CD, $CE, $CB, $DD, $D4, $D3, $FE, $FE, $CD, $DE
	.byte $FE, $DE, $CE, $CB, $FE, $D5, $D0, $D8, $CB, $FE, $FE, $FE, $FE, $BC, $CE, $CC
	.byte $D7, $CB, $DE, $DE, $DC, $FE, $FE, $FE, $FE, $FE, $FE, $FE, $BA, $D8, $DD, $D6
	.byte $D3, $DE, $DC, $EA, $FE, $FE, $FE, $FE, $FE, $FE
Message_B2_0:
	.byte $BE, $DD, $D4, $FE, $CD, $DE, $DE, $CD, $FE, $DE, $DD, $FE, $FE, $FE, $FE, $CD
	.byte $D7, $D8, $CC, $FE, $81, $D7, $D8, $CC, $CD, $DB, $D4, $FE, $FE, $FE, $81, $D8
	.byte $DB, $DB, $FE, $CC, $D4, $DD, $D3, $FE, $8C, $DE, $CE, $FE, $FE, $CD, $DE, $FE
	.byte $D0, $FE, $D5, $D0, $CB, $E5, $D0, $81, $D0, $8C, $FE, $FE, $DB, $D0, $DD, $D3
	.byte $EA
	.res 25, $FE
Message_B2_2:
	.byte $FE, $C3, $D7, $D4, $8C, $FE, $D7, $D0, $CF, $D4, $FE, $FE, $FE, $FE, $FE, $FE
	.byte $CD, $D0, $DA, $D4, $DD, $FE, $8C, $DE, $CE, $CB, $FE, $FE, $FE, $FE, $FE, $CC
	.byte $DF, $D4, $D2, $D8, $D0, $DB, $FE, $DE, $DD, $D4, $FE, $CD, $DE, $FE, $CD, $D7
	.byte $D4, $FE, $D2, $D4, $DD, $CD, $D4, $CB, $FE, $DE, $D5, $FE, $FE, $CD, $D7, $D4
	.byte $FE, $CE, $DD, $D8, $CF, $D4, $CB, $CC, $D4, $EA, $FE, $FE, $C6, $D4, $FE, $DC
	.byte $CE, $CC, $CD, $FE, $D6, $DE, $EA, $FE, $FE, $FE
Message_B2_3:
	.byte $FE, $C3, $D7, $D0, $DD, $DA, $FE, $8C, $DE, $CE, $9A, $FE, $FE, $FE, $FE, $FE
	.byte $D7, $D4, $CB, $DE, $EA, $FE, $B1, $CE, $CD, $FE, $FE, $FE, $FE, $FE, $FE, $DE
	.byte $CE, $CB, $FE, $BF, $CB, $D8, $DD, $D2, $D4, $CC, $CC, $FE, $FE, $FE, $D8, $CC
	.byte $FE, $D8, $DD, $FE, $D0, $DD, $DE, $CD, $D7, $D4, $CB, $FE, $FE, $D2, $D0, $CC
	.byte $CD, $DB, $D4, $EA
	.res 22, $FE
Message_PtrLo_B2:
	.lobytes Message_B2_0
	.lobytes Message_B2_1
	.lobytes Message_B2_2
	.lobytes Message_B2_3
Message_PtrHi_B2:
	.hibytes Message_B2_0
	.hibytes Message_B2_1
	.hibytes Message_B2_2
	.hibytes Message_B2_3
Obj_34_Sub1_Table_02:
	LDA Objects_Timer,X
	BNE loc_02_B557
	LDA Objects_Var5,X
	STA Temp_00
	LDA Objects_Var6,X
	STA Temp_01
	INC Objects_Var5,X
	BNE loc_02_B4F7
	INC Objects_Var6,X
loc_02_B4F7:
	LDY #$00
	LDA (Temp_00),Y
	TAY
	CPY #$FE
	BEQ loc_02_B50E
	LDA $070C
	LSR A
	BCC loc_02_B50E
	LDA Sound_RequestSFX
	ORA #$10
	STA Sound_RequestSFX
loc_02_B50E:
	TYA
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
	INC $070C
	AND #$1F
	CMP #$17
	BNE loc_02_B552
	LDA $070C
	ADC #$10
	STA $070C
	BCC loc_02_B547
	INC $070B
loc_02_B547:
	CMP #$A9
	BNE loc_02_B552
	INC Objects_Var2,X
	LDA #$00
	STA $070D
loc_02_B552:
	LDA #$04
	STA Objects_Timer,X
loc_02_B557:
	RTS
Obj_34_Sub1_Table_03:
	LDA Objects_Var1,X
	CMP #$01
	BEQ loc_02_B571
	CMP #$02
	BEQ loc_02_B571
	CMP #$03
	BNE loc_02_B570
	LDA #$00
	STA $0713
	STA $0740
	INC Level_ExitRequest
loc_02_B570:
	RTS
loc_02_B571:
	LDA #<Objects_SharedSub92
	STA FarCall_Target
	LDA #>Objects_SharedSub92
	STA FarCall_Target+1
	LDA #.bank(Objects_SharedSub92)
	JMP FarCall_MapC000
loc_02_B57E:
	JSR Object_DrawPrepare
	LDA Temp_02
	AND #$BF
	STA Temp_02
	LDA Frame_Counter
	LSR A
	PHP
	BCC loc_02_B591
	TYA
	ADC #$0B
	TAY
loc_02_B591:
	JSR Objects_SharedSub20
	LDA Temp_06
	PLP
	BCS loc_02_B59B
	ADC #$0C
loc_02_B59B:
	TAY
	INX
	INX
	INX
	LDA #$18
	CLC
	ADC Temp_01
	STA Temp_01
	ASL Temp_07
	ASL Temp_07
	ASL Temp_07
	JSR Objects_SharedSub20
	LDX Object_Slot
	RTS
Obj_3D_Main:
	JSR Objects_SharedSub50
	JSR Objects_SharedSub47
	JSR Object_HitTestPlayer
	JSR Object_OffsetFromPlayerX
	STA Objects_SpriteAttr,X
	LDA Frame_Counter
	LSR A
	LSR A
	LSR A
	AND #$01
	STA Objects_Frame,X
	JSR Object_IsOffscreen
	BNE loc_02_B62E
	LDA Frame_Counter
	AND #$A0
	BNE loc_02_B62E
	LDA #$02
	STA Objects_Frame,X
	LDA Frame_Counter
	AND #$07
	BNE loc_02_B62E
	LDA Temp_0E
	TAY
	CLC
	ADC #$10
	CMP #$20
	BCC loc_02_B5F3
	LDY #$10
	LDA Temp_0E
	BPL loc_02_B5F3
	LDY #$F0
loc_02_B5F3:
	STY Temp_00
	JSR Object_OffsetFromPlayerY
	LDA Temp_0E
	CLC
	ADC #$20
	CMP #$40
	BCS loc_02_B62E
	JSR ExtraObj_FindSlot
	LDA #$04
	STA ExtraObj_ID,Y
	LDA Objects_X,X
	CLC
	ADC #$04
	STA ExtraObj_X,Y
	LDA Objects_Y,X
	STA ExtraObj_Y,Y
	LDA Objects_YHi,X
	STA Objects_Var3+5,Y
	LDA Temp_00
	ASL A
	JSR Math_Negate
	STA ExtraObj_YVel,Y
	LDA #$C0
	SEC
	SBC Temp_0E
	STA ExtraObj_XVel,Y
	LDX Object_Slot
loc_02_B62E:
	RTS
Obj_3F_Data1:
	.byte $08, $08, $0A
Obj_3F_Data2:
	.byte $04, $08
Obj_3F_Data3:
	.byte $08, $01, $02, $03, $03, $03, $03, $03
Obj_3F_Data4:
	.byte $02, $10, $0A, $06, $06, $06, $06, $FF, $0A
Obj_3F_Main:
	JSR Objects_SharedSub45
	BCS Obj_3F_Sub1
	JSR Objects_SharedSub50
	JSR Object_DeleteIfOffscreen
	JSR Obj_3F_Sub1
	JSR Object_HitTestPlayer
	JSR Obj_3F_Sub2
	LDA Objects_Var1,X
	BNE loc_02_B686
	JSR Obj_3F_Main_Sub1
	LDY $07A6
	INY
	LDA Objects_SpriteAttr,X
	ASL A
	ASL A
	LDA Obj_3F_Data1,Y
	BCS loc_02_B671
	JSR Math_Negate
loc_02_B671:
	STA Objects_XVel,X
	LDA Objects_Collision,X
	AND #$04
	BEQ loc_02_B685
	LDA Frame_Counter
	AND Obj_3F_Data2,Y
	BEQ loc_02_B682
	LDA #$01
loc_02_B682:
	STA Objects_Frame,X
loc_02_B685:
	RTS
loc_02_B686:
	LDA Objects_Timer,X
	BNE loc_02_B6A4
	DEC Objects_Var1,X
	BNE loc_02_B696
	JSR Object_OffsetFromPlayerX
	STA Objects_SpriteAttr,X
	RTS
loc_02_B696:
	LDY Objects_Var1,X
	LDA Obj_3F_Data3,Y
	STA Objects_Frame,X
	LDA Obj_3F_Data4,Y
Obj_3F_Data5 = * + 2
	STA Objects_Timer,X
loc_02_B6A4:
	RTS
	.byte $9E, $A1
Obj_3F_Data6:
	.byte $00, $00, $00, $FF, $FE, $FF, $00, $00, $00
Obj_3F_Sub1:
	LDA Objects_Frame,X
	CMP #$02
	BCS loc_02_B6DA
	LDA Objects_YHi,X
	PHA
	LDA Objects_Y,X
	PHA
	SEC
	SBC #$10
	STA Objects_Y,X
	BCS loc_02_B6C6
	DEC Objects_YHi,X
loc_02_B6C6:
	LDY #$01
	JSR Objects_SharedSub22
	JSR Object_DrawByFrame
	PLA
	STA Objects_Y,X
	PLA
	STA Objects_YHi,X
	JSR Object_CalcOffscreenV
	JMP Object_CalcScreenPos
loc_02_B6DA:
	LDA Objects_SpriteAttr,X
	ASL A
	ASL A
	LDA Objects_XHi,X
	PHA
	LDA Objects_X,X
	PHA
	BCS loc_02_B6F0
	SEC
	SBC #$08
	STA Objects_X,X
	BCS loc_02_B6F0
	DEC Objects_XHi,X
loc_02_B6F0:
	LDY #$02
	JSR Objects_SharedSub21
	JSR Object_DrawPrepare
	LDX Object_Slot
	LDY Objects_Frame,X
	LDX Obj_3F_Data5,Y
	LDY Temp_06
	JSR Objects_SharedSub20
	LDX Object_Slot
	BIT Temp_02
	BVC loc_02_B710
	TYA
	CLC
	ADC #$08
	TAY
loc_02_B710:
	LDA Objects_Var1,X
	TAX
	LDA Sprite_RAM,Y
	CLC
	ADC Obj_3F_Data6,X
	STA Sprite_RAM,Y
	LDX Object_Slot
	PLA
	STA Objects_X,X
	PLA
	STA Objects_XHi,X
	JSR Object_CalcOffscreenH
	JMP Object_CalcScreenPos
ObjGroup2_AttrWords_1B:
	LDA Objects_Var1,X
	BNE loc_02_B751
	LDA Temp_0B
	LSR A
	BCC loc_02_B752
	LDA #$09
	STA Objects_Var1,X
	LDA #$00
	STA Objects_XVel,X
	LDA #$C0
	STA Player_YVel
	LDA Sound_RequestSFX3
	ORA #$01
	STA Sound_RequestSFX3
	LDA $05D4
	JSR Object_AwardPoints
	INC $05D4
loc_02_B751:
	RTS
loc_02_B752:
	JMP Player_Hurt
Obj_3F_Sub2:
	TXA
	CLC
	ADC Frame_Counter
	LSR A
	BCS loc_02_B75D
loc_02_B75C:
	RTS
loc_02_B75D:
	LDA Objects_OffscreenV,X
	BNE loc_02_B751
	LDA Objects_OffscreenH,X
	AND #$C0
	CMP #$C0
	BEQ loc_02_B751
	JSR Object_CalcBoxB
	TXA
	BEQ loc_02_B75C
	DEX
loc_02_B772:
	LDA Objects_State,X
	CMP #$02
	BEQ loc_02_B77D
	CMP #$03
	BNE loc_02_B7E9
loc_02_B77D:
	JSR Object_IDToIndex
	LDA ObjBox_ByID,Y
	AND #$10
	BEQ loc_02_B7E9
	LDA Objects_OffscreenV,X
	BNE loc_02_B7E9
	LDA Objects_OffscreenH,X
	AND #$C0
	CMP #$C0
	BEQ loc_02_B7E9
	JSR Object_CalcBoxA
	JSR Box_Overlap
	BCC loc_02_B7E9
	LDY Object_Slot
	LDA Objects_X,X
	SEC
	SBC a:Objects_X,Y
	PHA
	LDA Objects_XHi,X
	SBC a:Objects_XHi,Y
	STA Temp_00
	ROL Temp_01
	PLA
	ADC #$80
	LDA Temp_00
	ADC #$00
	BNE loc_02_B7E9
	LSR Temp_01
	LDY #$00
	BCS loc_02_B7C0
	LDY #$40
loc_02_B7C0:
	TYA
	STA Temp_00
	LDY Object_Slot
	LDA a:Objects_Var1,Y
	BNE loc_02_B7CF
	LDA Temp_00
	STA Objects_SpriteAttr,Y
loc_02_B7CF:
	LDA Objects_State,X
	CMP #$02
	BNE loc_02_B7E9
	LDA Objects_ID,X
	CMP #$3F
	BNE loc_02_B7E2
	LDA a:Objects_Var1,X
	BNE loc_02_B7E9
loc_02_B7E2:
	LDA Temp_00
	EOR #$40
	STA Objects_SpriteAttr,X
loc_02_B7E9:
	DEX
	BPL loc_02_B772
	LDX Object_Slot
	RTS
Objects_SharedData58:
	.byte $40, $C0
Objects_SharedData59:
	.byte $00, $FF
loc_02_B7F3:
	LDY $5B
	LDA Player_X
	CLC
	ADC Objects_SharedData58,Y
	STA Objects_X,X
	LDA Player_XHi
	ADC Objects_SharedData59,Y
	STA Objects_XHi,X
	TYA
	STA Objects_Var1,X
Obj_2D_Init:
	LDA Camera_Y
	CLC
	ADC #$A0
	STA Objects_Y,X
	LDA $0535
	ADC #$00
	STA Objects_YHi,X
	LDA #$F8
	STA Objects_YVel,X
	LDA #$FF
	STA Objects_Frame,X
	RTS
Obj_2D_Data1:
	.byte $08, $F7
Obj_2D_Data2:
	.byte $30, $50
Obj_2D_Data3:
	.byte $FC, $04
Obj_2D_Data4:
	.byte $10, $70
Obj_2D_Data5:
	.byte $01, $03
Obj_2D_Main:
	JSR Objects_SharedSub16
	JSR Obj_2D_Sub2
	LDA Objects_Frozen
	BNE loc_02_B86A
	LDA Objects_State,X
	CMP #$06
	BNE loc_02_B86B
loc_02_B83B:
	LDA Objects_Timer,X
	BEQ loc_02_B84E
	LSR A
	BNE loc_02_B86A
	JSR Object_ClearVars
	LDA #$02
	STA Objects_State,X
	JMP loc_02_B7F3
loc_02_B84E:
	ASL Objects_SpriteAttr,X
	SEC
	ROR Objects_SpriteAttr,X
	LDA Objects_Var4,X
	BEQ loc_02_B85D
	JMP loc_02_B95A
loc_02_B85D:
	JSR Object_MoveXY
	LDA Objects_OffscreenV,X
	BEQ loc_02_B86A
	LDA #$FF
	STA Objects_Timer,X
loc_02_B86A:
	RTS
loc_02_B86B:
	LDY Objects_Var4,X
	BEQ loc_02_B874
	INY
	STY $0544
loc_02_B874:
	JSR Object_MoveX
	JSR Object_MoveYCapped
	JSR Object_HitTestPlayer
	LDA Objects_Frame,X
	BPL loc_02_B8D4
	LDA Objects_ScreenY,X
	CMP #$9A
	BCS loc_02_B88C
	LDA #$00
	STA Objects_YVel,X
loc_02_B88C:
	LDY Objects_Var1,X
	LDA Objects_XVel,X
	CLC
	ADC Obj_2D_Data2,Y
	BMI loc_02_B89E
	LDA Objects_XVel,X
	CLC
	ADC Obj_2D_Data3,Y
	STA Objects_XVel,X
loc_02_B89E:
	LDA Objects_XVel,X
	LSR A
	AND #$40
	EOR #$40
	STA Objects_SpriteAttr,X
	JSR Object_OffsetFromPlayerX
	LDA Temp_0E
	CLC
	ADC Obj_2D_Data4,Y
	BPL loc_02_B8B8
	TYA
	EOR #$01
	STA Objects_Var1,X
loc_02_B8B8:
	LDA Temp_0E
	CMP Obj_2D_Data1,Y
	BNE loc_02_B86A
	JSR Object_OffsetFromPlayerY
	LDA Temp_0E
	CMP #$10
	BCS loc_02_B86A
	LDA Objects_XVel,X
	ASL A
	ROR Objects_XVel,X
	LDA #$D8
	STA Objects_YVel,X
	INC Objects_Frame,X
loc_02_B8D4:
	INC Objects_YVel,X
	INC Objects_YVel,X
	LDA Objects_ScreenY,X
	LDY Objects_Frame,X
	CPY #$05
	BCS loc_02_B951
	CPY #$04
	BCC loc_02_B8ED
	CMP #$94
	BCC loc_02_B86A
	LDA #$05
	BNE loc_02_B96C
loc_02_B8ED:
	LDA Frame_Counter
	AND #$07
	BNE loc_02_B8F9
	TYA
	EOR #$01
	STA Objects_Frame,X
loc_02_B8F9:
	CPY #$02
	BCS loc_02_B935
	JSR Object_OffsetFromPlayerX
	LDY Objects_Var1,X
	LDA Temp_0E
	CLC
	ADC Obj_2D_Data5,Y
	CMP #$02
	BCS loc_02_B935
	JSR Object_OffsetFromPlayerY
	LDA Temp_0E
	CLC
	ADC #$08
	CMP #$0A
	BCS loc_02_B935
	LDA $0541
	ORA $F1
	ORA $057D
	BNE loc_02_B935
	INC Objects_Var4,X
	LDA #$08
	STA Player_YHi
	STA $0579
	LDA #$00
	STA $0537
	LDA #$02
	BNE loc_02_B96C
loc_02_B935:
	LDA Objects_YVel,X
	BMI loc_02_B96F
	LDA Objects_ScreenY,X
	CMP #$A0
	BCC loc_02_B96F
	JSR Obj_2D_Sub1
	LDA Objects_Y,X
	SEC
	SBC #$18
	STA Objects_Y,X
	BCS loc_02_B94D
	DEC Objects_YHi,X
loc_02_B94D:
	LDA #$04
	BNE loc_02_B96C
loc_02_B951:
	CMP #$A0
	BCC loc_02_B96F
	LDA Objects_Var4,X
	BEQ loc_02_B966
loc_02_B95A:
	LDA #$00
	STA $0544
	STA $0537
	LDA #$C4
	STA Player_ScreenY
loc_02_B966:
	LDA #$F8
	STA Objects_YVel,X
	LDA #$FF
loc_02_B96C:
	STA Objects_Frame,X
loc_02_B96F:
	RTS
	.byte $FE, $02, $05, $FB, $01, $02, $03, $00
Obj_2D_Sub1:
	LDY #$02
	LDA $040E,Y
	BEQ loc_02_B980
	DEY
loc_02_B980:
	LDA #$01
	STA $040E,Y
	STA $0417,Y
	LDA #$93
	STA $0411,Y
	LDA Objects_X,X
	STA $0414,Y
	RTS
Obj_2D_Sub2:
	LDA Objects_Var4,X
	BNE loc_02_B9A4
	LDY Objects_State,X
	CPY #$06
	BNE loc_02_B9A4
	LDA #$01
	STA Objects_Frame,X
loc_02_B9A4:
	INC Objects_Frame,X
	JSR Object_DrawPrepare
	LDX Object_Slot
	LDA Objects_Frame,X
	DEC Objects_Frame,X
	ASL A
	ASL A
	CLC
	ADC Temp_05
	STA Temp_05
	TAX
	LDA Temp_02
	BPL loc_02_B9C1
	INX
	INX
	INX
loc_02_B9C1:
	JSR Objects_SharedSub20
	LSR Temp_04
	TYA
	CLC
	ADC #$0C
	TAY
	LDX Temp_05
	LDA Temp_02
	BMI loc_02_B9D4
	INX
	INX
	INX
loc_02_B9D4:
	LDA #$10
	CLC
	ADC Temp_00
	STA Temp_00
	JSR Objects_SharedSub20
	LDX Object_Slot
	RTS
Obj_3B_Data1:
	.byte $06, $FA
Obj_3B_Data2:
	.byte $20, $60
Obj_3B_Data3:
	.byte $FF, $01
Obj_3B_Data4:
	.byte $10, $70
Obj_3B_Main:
	JSR Objects_SharedSub16
	JSR Object_Draw
	LDA Objects_State,X
	CMP #$06
	BNE loc_02_B9F9
	JMP loc_02_B83B
loc_02_B9F9:
	LDA Frame_Counter
	LSR A
	LSR A
	AND #$01
	STA Objects_Frame,X
	JSR Object_MoveX
	JSR Object_MoveYCapped
	JSR Object_PlayerInteract
	LDA Objects_Var2,X
	BNE loc_02_BA6F
	LDA Objects_ScreenY,X
	CMP #$9C
	BCS loc_02_BA19
	LDA #$00
	STA Objects_YVel,X
loc_02_BA19:
	LDY Objects_Var1,X
	LDA Objects_XVel,X
	CLC
	ADC Obj_3B_Data2,Y
	BMI loc_02_BA2B
	LDA Objects_XVel,X
	CLC
	ADC Obj_3B_Data3,Y
	STA Objects_XVel,X
loc_02_BA2B:
	LDA Objects_XVel,X
	LSR A
	AND #$40
	EOR #$40
	STA Objects_SpriteAttr,X
	JSR Object_OffsetFromPlayerX
	LDA Temp_0E
	CLC
	ADC #$40
	CMP #$80
	BCC loc_02_BA44
	JMP loc_02_B7F3
loc_02_BA44:
	LDA Temp_0E
	CLC
	ADC Obj_3B_Data4,Y
	BPL loc_02_BA51
	TYA
	EOR #$01
	STA Objects_Var1,X
loc_02_BA51:
	LDA Temp_0E
	CMP Obj_3B_Data1,Y
	BNE loc_02_BA7F
	JSR Object_OffsetFromPlayerY
	LDA Temp_0E
	SEC
	SBC #$05
	CMP #$18
	BCS loc_02_BA7F
	LDA #$D8
	STA Objects_YVel,X
	LDA Objects_XVel,X
	ASL A
	ROR Objects_XVel,X
	INC Objects_Var2,X
loc_02_BA6F:
	INC Objects_YVel,X
	INC Objects_YVel,X
	LDA Objects_ScreenY,X
	CMP #$A8
	BCC loc_02_BA7F
	LDA #$F8
	STA Objects_YVel,X
	DEC Objects_Var2,X
loc_02_BA7F:
	RTS
Objects_SharedSub57:
	JSR Object_HitTestPlayer1
	BCC loc_02_BAC7
	LDA Player_ScreenY
	CLC
	ADC #$18
	CMP Objects_ScreenY,X
	BCS loc_02_BA97
	LDA Player_YVel
	BMI loc_02_BA96
	JSR Objects_SharedSub49
	SEC
loc_02_BA96:
	RTS
loc_02_BA97:
	LDA #$F8
	LDY Player_Power
	BEQ loc_02_BAA2
	LDY $0565
	BEQ loc_02_BAA4
loc_02_BAA2:
	LDA #$08
loc_02_BAA4:
	CLC
	ADC Player_ScreenY
	CMP Objects_ScreenY,X
	BCC loc_02_BAB5
	LDA Player_YVel
	BPL loc_02_BAB3
	LDA #$10
	STA Player_YVel
loc_02_BAB3:
	CLC
	RTS
loc_02_BAB5:
	LDA Objects_XVel,X
	BEQ loc_02_BACD
	LDA Player_X
	SEC
	SBC Objects_X,X
	EOR Objects_XVel,X
	CLC
	BMI loc_02_BAC8
	LDA Objects_XVel,X
	STA Player_XVel
loc_02_BAC7:
	RTS
loc_02_BAC8:
	LDA #$00
	STA Player_XVel
	RTS
loc_02_BACD:
	JSR Object_PlayerDistX
	INY
	LDA Pad_HeldNow
	AND #$03
	STA Temp_00
	CPY Temp_00
	CLC
	BNE loc_02_BAC8
	LDA Objects_SharedSub57_Data1,Y
	STA Player_XVel
Objects_SharedSub57_Data1:
	RTS
	.byte $04, $FC
Obj_41_Init:
	LDA $1E
	CMP #$04
	BEQ loc_02_BAFC
	CMP #$03
	BEQ loc_02_BAFF
	LDA Objects_X,X
	SEC
	SBC #$08
	STA Objects_X,X
	LDA Objects_XHi,X
	SBC #$00
	STA Objects_XHi,X
loc_02_BAFB:
	RTS
loc_02_BAFC:
	JMP Object_Delete
loc_02_BAFF:
	LDA #$01
	STA Objects_State,X
	LDA Scroll_X
	BNE loc_02_BAFB
	INC $06D5
	LDX #$04
loc_02_BB0D:
	LDA Objects_State,X
	BEQ loc_02_BB20
	CPX Object_Slot
	BEQ loc_02_BB20
	LDA #$1F
	STA Objects_Timer,X
	LDA #$08
	STA Objects_State,X
loc_02_BB20:
	DEX
	BNE loc_02_BB0D
	LDX #$07
loc_02_BB25:
	LDA ExtraObj_ID,X
	BEQ loc_02_BB34
	LDA #$1F
	STA ExtraObj_Var1,X
	LDA #$16
	STA ExtraObj_ID,X
loc_02_BB34:
	DEX
	BNE loc_02_BB25
	LDX Object_Slot
	LDA Obj_41_Data1,X
	TAX
	JSR Object_ClearVars
	LDA #$01
	STA Objects_State,X
	LDA #$52
	STA Objects_ID,X
	LDY Object_Slot
	LDA a:Objects_X,Y
	STA Objects_X,X
	LDA a:Objects_XHi,Y
	STA Objects_XHi,X
	LDA a:Objects_Y,Y
	STA Objects_Y,X
	LDA a:Objects_YHi,Y
	STA Objects_YHi,X
	LDA #$0A
	STA $7956
	LDX Object_Slot
	JMP Object_Delete
Obj_41_Data1:
	.byte $01, $02, $03, $04, $00, $01, $02, $03
Obj_41_Main:
	LDA Objects_Collision,X
	JSR JumpTable_Dispatch
Obj_41_Main_Table:
	.word Obj_41_Main_Table_00
	.word $0000
	.word $0000
	.word $0000
	.word Obj_41_Main_Table_04
	.word Obj_41_Main_Table_05
	.word $0000
	.word Obj_41_Main_Table_07
Obj_41_Main_Table_00:
	JSR Object_OffsetFromPlayerX
	LDA Temp_0E
	CMP #$01
	BCS loc_02_BBD2
	LDA a:Objects_X,X
	STA a:Player_X
	LDA a:Objects_XHi,X
	STA a:Player_XHi
	LDA #$00
	STA a:Player_XVel
	JSR Object_OffsetFromPlayerY
	LDA Temp_0E
	JSR Math_Negate
	CMP #$FE
	BMI loc_02_BBD2
	CMP #$25
	BPL loc_02_BBD2
	LSR A
	LSR A
	CLC
	ADC #$01
	STA Temp_00
	LDA #$0C
	SEC
	SBC Temp_00
	JSR ScorePopup_Spawn
	LDA #$29
	LDY Player_Power
	BNE loc_02_BBC8
	LDA #$2E
loc_02_BBC8:
	STA $EE
	LDA #$FF
	STA $0544
	JSR Obj_41_Sub4
loc_02_BBD2:
	JSR Object_HitTestPlayer
	JSR Object_DeleteIfOffscreen
	JMP Object_DrawPalette2
Obj_41_Main_Table_04:
	JSR Object_MoveYCapped
	LDA Objects_Collision,X
	PHA
	LDA Objects_X,X
	CLC
	ADC #$08
	STA Objects_X,X
	LDA Objects_XHi,X
	ADC #$00
	STA Objects_XHi,X
	JSR Object_DetectCollisions
	LDA Objects_X,X
	SEC
	SBC #$08
	STA Objects_X,X
	LDA Objects_XHi,X
	SBC #$00
	STA Objects_XHi,X
	LDA Objects_Collision,X
	AND #$04
	BEQ loc_02_BC08
	LDA #$00
	STA Objects_YVel,X
loc_02_BC08:
	PLA
	STA Objects_Collision,X
	LDA Objects_YVel,X
	BNE loc_02_BC31
	LDA #$20
	STA Music_RequestB
	INC Objects_Collision,X
	LDA #$60
	STA Objects_Timer,X
	LDA #$5E
	STA CHRBank_Regs+1
	LDA #$00
	STA $0544
	LDA #$01
	STA Player_InAir
	LDA #$30
	STA Player_XVel
	LDA #$C0
	STA Player_YVel
loc_02_BC31:
	JSR Object_DrawPalette2
Obj_41_Sub1:
	JSR Obj_41_Sub3
	LDA #$41
	STA $EF
	LDY #$FF
	STY $0547
	LDA Player_ScreenX
	LSR A
	CMP #$10
	BNE loc_02_BC4A
	STY $0544
loc_02_BC4A:
	RTS
Obj_41_Data2:
	.byte $2C, $2D
Obj_41_Main_Table_05:
	JSR Object_DrawPalette2
	JSR Obj_41_Sub1
	LDA Objects_Timer,X
	CMP #$1E
	BNE loc_02_BC63
	LDX Player_YHi
	LDY Obj_41_Data2,X
	LDX Object_Slot
	STY $5E
loc_02_BC63:
	JSR Objects_SharedSub1
	BNE loc_02_BC72
	LDA Player_ScreenX
	LSR A
	CMP #$10
	BNE loc_02_BC72
	JSR Obj_41_Sub2
loc_02_BC72:
	RTS
Obj_41_Sub2:
	LDA #$07
	STA Objects_Collision,X
	LDA #$80
	STA Objects_Timer,X
	RTS
Obj_41_Main_Table_07:
	JSR Object_DrawPalette2
	JSR Obj_41_Sub3
	LDY #$00
	LDA Objects_Timer,X
	BNE loc_02_BCA0
	LDA #<Objects_SharedSub91
	STA FarCall_Target
	LDA #>Objects_SharedSub91
	STA FarCall_Target+1
	LDA #.bank(Objects_SharedSub91)
	JSR FarCall_MapC000
	LDA #$00
	STA $0713
	INC a:Level_ExitRequest
	RTS
loc_02_BCA0:
	RTS
	JSR StatusBar_DrawCard
	LDX Object_Slot
	RTS
Obj_41_Sub3:
	LDY Player_SpriteOffset
	LDA #$05
	STA Temp_00
loc_02_BCAE:
	LDA Sprite_RAM+3,Y
	CMP #$40
	BCS loc_02_BCBA
	LDA #$F8
	STA Sprite_RAM,Y
loc_02_BCBA:
	INY
	INY
	INY
	INY
	DEC Temp_00
	BPL loc_02_BCAE
	RTS
Obj_41_Data3:
	.byte $24, $25, $26
Obj_41_Sub4:
	LDA #$00
	STA $0541
	STA $05D4
	STA $055D
	STA $05DC
	STA Player_YVel
	STA $7C0D
	STA $7C0E
	LDY #$09
loc_02_BCDE:
	STA ExtraObj_ID,Y
	DEY
	BPL loc_02_BCDE
	LDX #$04
loc_02_BCE6:
	CPX Object_Slot
	BEQ loc_02_BD42
	LDA Objects_State,X
	BEQ loc_02_BD42
	LDA Objects_ID,X
	CMP #$E6
	BNE loc_02_BCFF
	LDA #$00
	STA Objects_Var2,X
	STA $056D
	BEQ loc_02_BD42
loc_02_BCFF:
	LDY #$00
	JSR Objects_SharedSub21
	LDY #$00
	JSR Objects_SharedSub22
	JSR Object_IsOffscreen
	BNE loc_02_BD3D
	LDA Sound_RequestSFX
	ORA #$01
	STA Sound_RequestSFX
	LDA #$11
	STA ExtraObj_ID,X
	LDA Objects_X,X
	STA ExtraObj_X,X
	LDA Objects_Y,X
	STA ExtraObj_Y,X
	LDA Objects_YHi,X
	STA Objects_Var3+5,X
	LDA #$D8
	STA ExtraObj_XVel,X
	LDA #$00
	STA ExtraObj_YVel,X
	LDA #$1F
	STA Objects_Timer,X
	LDA #$08
	BNE loc_02_BD3F
loc_02_BD3D:
	LDA #$00
loc_02_BD3F:
	STA Objects_State,X
loc_02_BD42:
	DEX
	BPL loc_02_BCE6
	LDX Object_Slot
	LDA #$81
	STA $05D3
	STA $7979
	LDA #$28
	STA Objects_YVel,X
	LDY Objects_Frame,X
	LDA Obj_41_Data3,Y
	STA Objects_Var5,X
	LDX Object_Slot
	LDA #$04
	STA Objects_Collision,X
	LDA #$80
	STA Music_RequestB
	LDA #$01
	STA Sound_RequestSFX6
	RTS
Object_DrawPalette2:
	JSR Object_Draw
	LDX Object_Slot
	LDA Objects_Frame,X
	CMP #$0F
	BCS loc_02_BD89
	TAX
	LDA Sprite_RAM+2,Y
	AND #$BC
	ORA #$02
	STA Sprite_RAM+2,Y
	STA Sprite_RAM+6,Y
	LDX Object_Slot
loc_02_BD89:
	RTS
Obj_32_Main:
	LDA Objects_State,X
	CMP #$02
	BEQ loc_02_BD94
	JMP Object_Draw
loc_02_BD94:
	JSR Object_MoveX
	JSR Object_DeleteIfOffscreen
	LDA Objects_Frame,X
	JSR Object_Draw
	LDA Objects_Frame,X
	BNE loc_02_BDB5
	LDA Player_ScreenY
	CLC
	ADC #$10
	CMP Objects_ScreenY,X
	BCS loc_02_BDBD
	JSR Obj_32_Sub1
	BCS loc_02_BDC1
	BCC loc_02_BDBD
loc_02_BDB5:
	LDA Objects_SpriteAttr,X
	EOR #$80
	STA Objects_SpriteAttr,X
loc_02_BDBD:
	JSR Object_PlayerContact
	RTS
loc_02_BDC1:
	INC $053C
	BIT Pad_PressedNow
	BVC loc_02_BDD2
	LDA #$01
	STA $0684
	LDA #$04
	STA Objects_State,X
loc_02_BDD2:
	RTS
Obj_32_Sub1:
	JSR Object_HitTestPlayer1
	BCC loc_02_BDEA
	LDA Player_ScreenY
	CLC
	ADC #$18
	CMP Objects_ScreenY,X
	BCS loc_02_BDEA
	LDA Player_YVel
	BMI loc_02_BDE8
	JSR Obj_32_Sub2
loc_02_BDE8:
	SEC
	RTS
loc_02_BDEA:
	CLC
	RTS
Obj_32_Sub2:
	LDA Objects_Y,X
	SEC
	SBC #$1C
	STA Player_Y
	LDA Objects_YHi,X
	SBC #$00
	STA Player_YHi
	LDY #$00
	STY Player_InAir
	LDA Player_ScreenX
	CMP #$10
	BCC loc_02_BE13
	LDA $0746
	BPL loc_02_BE09
	DEY
loc_02_BE09:
	CLC
	ADC Player_X
	STA Player_X
	TYA
	ADC Player_XHi
	STA Player_XHi
loc_02_BE13:
	RTS
	.res 492, $FF
