; Bank 41 ($29), mapped at $A000-$BFFF
; ROM file offset $52010

.segment "PRG41"

ObjGroup41_Init:
	.word Obj_E0_Init
	.word Obj_E1_Init
	.word Obj_E2_Init
	.word Obj_E3_Init
	.word Obj_E3_Init
	.word Obj_E3_Init
	.word Obj_E6_Init
	.word Obj_E7_Init
	.word Obj_E8_Init
	.word Obj_E9_Init
	.word Obj_E9_Init
	.word Obj_EB_Init
	.word Obj_EC_Init
	.word Obj_ED_Init
	.word Obj_EE_Init
	.word Obj_EF_Init
	.word Obj_F0_Init
	.word Object_DoNothing
	.word Obj_F2_Init
	.word Obj_F3_Init
	.word Obj_F4_Init
	.word Obj_F5_Init
	.word Object_DoNothing
	.word Obj_F7_Init
	.word Object_DoNothing
	.word Object_DoNothing
	.word Object_DoNothing
	.word Object_DoNothing
	.word Object_DoNothing
	.word Object_DoNothing
	.word Object_DoNothing
	.word Object_DoNothing
Obj_E6_Data1:
	.byte $8E, $E1, $41, $23, $1A, $FF, $FF, $FF
ObjGroup41_Main:
	.word Obj_E0_Main
	.word Obj_E1_Main
	.word Obj_E2_Main
	.word Obj_E3_Main
	.word Obj_E3_Main
	.word Obj_E3_Main
	.word Obj_E6_Main
	.word Obj_E7_Main
	.word Obj_E8_Main
	.word Obj_E9_Main
	.word Obj_E9_Main
	.word Obj_EB_Main
	.word Obj_EC_Main
	.word Obj_ED_Main
	.word Obj_EE_Main
	.word Obj_EF_Main
	.word Obj_F0_Main
	.word Obj_F1_Main
	.word Obj_F2_Main
	.word Obj_F3_Main
	.word Obj_F4_Main
	.word Obj_F5_Main
	.word Obj_F6_Main
	.word Obj_F7_Main
	.word Object_DoNothing
	.word Object_DoNothing
	.word Object_DoNothing
	.word Object_DoNothing
	.word Object_DoNothing
	.word Object_DoNothing
	.word Object_DoNothing
	.word Object_DoNothing
	.byte $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF
ObjGroup41_AttrWords:
	.word $0400
	.word $0400
	.word $0400
	.word $0400
	.word $0400
	.word $0400
	.word Object_DoNothing
	.word $0400
	.word ObjGroup41_AttrWords_08
	.word Object_DoNothing
	.word Object_DoNothing
	.word Object_DoNothing
	.word Object_DoNothing
	.word Object_DoNothing
	.word Object_DoNothing
	.word Object_DoNothing
	.word ObjGroup41_AttrFarStub
	.word ObjGroup41_AttrWords_11
	.word Object_DoNothing
	.word Object_DoNothing
	.word Object_DoNothing
	.word Object_DoNothing
	.word Object_DoNothing
	.word Object_DoNothing
	.word Object_DoNothing
	.word Object_DoNothing
	.word Object_DoNothing
	.word Object_DoNothing
	.word Object_DoNothing
	.word Object_DoNothing
	.word Object_DoNothing
	.word Object_DoNothing
	.byte $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF
ObjGroup41_Attr1:
	.byte $26, $26, $5B, $00, $00, $00, $12, $00, $17, $26, $26, $17, $12, $00, $57, $37
	.byte $15, $16, $3B, $15, $00, $55, $12, $00, $00, $00, $00, $00, $00, $00, $00, $00
	.byte $FF, $FF, $FF, $FF
ObjGroup41_Attr2:
	.byte $60, $61, $65, $00, $00, $00, $00, $01, $65, $65, $65, $12, $12, $05, $64, $64
	.byte $00, $65, $B4, $61, $05, $64, $15, $05, $00, $00, $00, $00, $00, $00, $00, $00
	.byte $FF, $FF, $FF, $FF
ObjGroup41_Attr3:
	.byte $A5, $85, $85, $A4, $A4, $A4, $A5, $84, $A5, $A5, $A5, $11, $25, $A4, $85, $85
	.byte $05, $A2, $85, $05, $A4, $85, $A4, $A5, $04, $04, $04, $04, $04, $04, $04, $04
	.byte $FF, $FF, $FF, $FF
ObjGroup41_CHRBank:
	.byte $00, $00, $00, $00, $00, $00, $1E, $0B, $20, $9B, $9B, $56, $56, $00, $57, $57
	.byte $21, $21, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00
	.byte $FF, $FF, $FF, $FF
ObjGroup41_Attr4:
	.byte $05, $49, $05, $05, $05, $05, $00, $09, $05, $05, $05, $00, $65, $00, $09, $09
	.byte $00, $00, $09, $07, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00
	.byte $FF, $FF, $FF, $FF
ObjGroup41_Attr5:
	.byte $00, $10, $16, $45, $45, $45, $31, $45, $49, $57, $57, $65, $5F, $83, $71, $83
	.byte $91, $99, $A5, $A5, $B1, $B1, $C9, $D1, $D1, $D1, $D1, $D1, $D1, $D1, $D1, $D1
	.byte $D1, $D1, $D1, $D1
ObjGroup41_SpriteTiles:
	.byte $C1
Obj_F5_Data1:
	.byte $C3
Objects_SharedData89:
	.byte $C5, $C7, $CD, $CF, $D1, $D3, $DD, $DF, $E1, $E3, $C1, $C3, $C5, $D9, $C1, $C3
	.byte $C5, $C7, $C9, $CB
Obj_E2_Data1:
	.byte $A9, $AB, $AD, $AF, $B9, $BB, $BD, $BF, $89, $8B, $8D, $8F, $99, $9B, $9D, $9F
	.byte $A1, $A3, $B1, $B3, $A5, $A7, $B5, $B7, $93, $95, $97, $81, $83, $85, $87, $89
	.byte $8B, $8D, $8F, $91, $93, $95, $97, $99, $9B, $9D, $9F, $A1, $A3, $A5, $A7, $99
	.byte $99, $BB, $BB, $81, $83, $85, $87, $89, $8B, $8D, $8F, $81, $83, $85, $87, $91
	.byte $93, $F1, $F3, $F5, $F7, $F9, $FB, $FD, $FF, $81, $83, $85, $87, $81, $83, $91
	.byte $93, $95, $97, $99, $9B, $99, $9B, $99, $9B, $99, $9B, $81, $83, $91, $93, $87
	.byte $89, $97, $99, $87, $89, $97, $99, $95, $8D, $9B, $8F, $9B, $8F, $B1, $B3, $B5
	.byte $B7, $B9, $BB, $BD, $BF, $A1, $A3, $A5, $A7, $A5, $A9, $81, $83, $85, $87, $89
	.byte $8B, $8D, $8F, $91, $93, $A1, $A3, $95, $97, $A5, $A7, $99, $9B, $A9, $AB, $71
	.byte $71, $85, $87, $71, $71, $89, $8B, $81, $83, $91, $93, $71, $C1, $C3, $C5, $C7
	.byte $71, $71, $D1, $D3, $D5, $D7, $71, $E1, $E3, $E5, $E7, $E9, $EB, $F1, $F3, $F5
	.byte $F7, $F9, $FB, $C9, $CB, $CD, $CF, $D9, $DB, $DD, $DF
Obj_E0_Init:
	LDA #<Obj_E0_Sub2
	STA FarCall_Target
	LDA #>Obj_E0_Sub2
	STA FarCall_Target+1
	LDA #.bank(Obj_E0_Sub2)
	JMP FarCall_MapA000
Objects_SharedData90:
	.byte $40, $00
Obj_E0_Main:
	LDA #<Obj_E0_Sub3
	STA FarCall_Target
	LDA #>Obj_E0_Sub3
	STA FarCall_Target+1
	LDA #.bank(Obj_E0_Sub3)
	JMP FarCall_MapA000
Obj_E0_Data1:
	.byte $C9
Obj_E0_Data2:
	.byte $CB, $D5, $D7, $E5, $E7, $C9, $DB
Obj_E0_Data3:
	.byte $10, $F8
Obj_E0_Sub1:
	JSR Object_CalcOffscreenH
	JSR Object_CalcOffscreenV
	LDA Objects_SpriteAttr,X
	AND #$40
	BEQ loc_41_A2C1
	LDA a:Objects_X,X
	CLC
	ADC #$08
	STA a:Objects_X,X
	ROL Objects_OffscreenH,X
	PHP
loc_41_A2C1:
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
	BEQ loc_41_A2E8
	LDA a:Objects_X,X
	SEC
	SBC #$08
	STA a:Objects_X,X
	PLP
	BCC loc_41_A2EF
	BCS loc_41_A30C
loc_41_A2E8:
	LDA Objects_OffscreenH,X
	AND #$20
	BNE loc_41_A30C
loc_41_A2EF:
	LDA Objects_OffscreenV,X
	AND #$02
	BNE loc_41_A30C
	LDA a:Objects_ScreenY,X
	STA Sprite_RAM,Y
	LDA Objects_OffscreenV,X
	AND #$01
	BNE loc_41_A30C
	LDA a:Objects_ScreenY,X
	CLC
	ADC #$10
	STA Sprite_RAM+4,Y
loc_41_A30C:
	LDA Objects_Frame,X
	ASL A
	TAX
	LDA Obj_E0_Data1,X
	STA Sprite_RAM+1,Y
	LDA Obj_E0_Data2,X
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
	ADC Obj_E0_Data3,X
	STA Sprite_RAM+3,Y
	STA Sprite_RAM+7,Y
	LDX Object_Slot
	LDA Objects_SpriteAttr,X
	BPL loc_41_A34E
	LDA Sprite_RAM+1,Y
	PHA
	LDA Sprite_RAM+5,Y
	STA Sprite_RAM+1,Y
	PLA
	STA Sprite_RAM+5,Y
loc_41_A34E:
	RTS
Obj_E1_Init:
	LDA #<Obj_E1_Sub3
	STA FarCall_Target
	LDA #>Obj_E1_Sub3
	STA FarCall_Target+1
	LDA #.bank(Obj_E1_Sub3)
	JMP FarCall_MapA000
Obj_E1_Main:
	LDA #<Obj_E1_Sub4
	STA FarCall_Target
	LDA #>Obj_E1_Sub4
	STA FarCall_Target+1
	LDA #.bank(Obj_E1_Sub4)
	JMP FarCall_MapA000
Obj_E1_Sub1:
	JSR Object_CalcOffscreenH
	JSR Object_CalcOffscreenV
	JMP Object_CalcScreenPos
Obj_E1_Sub2:
	JSR Object_DrawPrepare
	LDA Temp_03
	AND #$FC
	ORA #$01
	STA Temp_03
	TYA
	CLC
	ADC #$10
	TAY
	JMP Object_DrawSpritePair
Obj_E2_Sub1:
	LDA #$02
	STA Temp_00
	BNE loc_41_A38F
Obj_E2_Sub2:
	LDA #$04
	STA Temp_00
loc_41_A38F:
	JSR Obj_E2_Sub3
loc_41_A392:
	LDA Temp_01
	STA Sprite_RAM,Y
	LDA Obj_E2_Data1,X
	STA Sprite_RAM+1,Y
	LDA Temp_02
	STA Sprite_RAM+2,Y
	LDA Temp_03
	STA Sprite_RAM+3,Y
	CLC
	ADC #$08
	STA Temp_03
	INY
	INY
	INY
	INY
	INX
	DEC Temp_00
	BNE loc_41_A392
	RTS
Obj_E2_Sub3:
	TXA
	PHA
	LDX Object_Slot
	LDA Objects_ScreenY,X
	STA Temp_01
	LDA Objects_Var1,X
	CMP #$05
	BNE loc_41_A3CD
	LDA Objects_Var7,X
	BEQ loc_41_A3CD
	AND #$03
	BPL loc_41_A3D0
loc_41_A3CD:
	LDA Objects_SpriteAttr2,X
loc_41_A3D0:
	ORA Objects_SpriteAttr,X
	STA Temp_02
	LDA Objects_ScreenX,X
	STA Temp_03
	PLA
	TAX
	RTS
Obj_E2_Sub4:
	LDA #$03
	STA Temp_00
	JSR Obj_E2_Sub3
	LDX #$18
loc_41_A3E5:
	LDA Temp_01
	STA Sprite_RAM,Y
	CLC
	ADC #$10
	STA Temp_01
	LDA Obj_E2_Data1,X
	STA Sprite_RAM+1,Y
	LDA Temp_02
	STA Sprite_RAM+2,Y
	LDA Temp_03
	CLC
	ADC #$20
	STA Sprite_RAM+3,Y
	INY
	INY
	INY
	INY
	INX
	DEC Temp_00
	BNE loc_41_A3E5
	LDX Object_Slot
	RTS
Obj_E2_Init:
	LDA #$02
	STA $7C23,X
	RTS
Obj_E2_Main:
	LDA #<Obj_E2_Sub7
	STA FarCall_Target
	LDA #>Obj_E2_Sub7
	STA FarCall_Target+1
	LDA #.bank(Obj_E2_Sub7)
	JMP FarCall_MapA000
Obj_E2_Sub5:
	JSR Object_DrawPrepare
	JSR Obj_E2_Sub4
	JSR Object_DrawPrepare
	LDA #$00
	JSR Object_PickSpriteOffset
	LDX Object_Slot
	LDA Objects_Var5,X
	ASL A
	ASL A
	CLC
	ADC #$00
	TAX
	JSR Obj_E2_Sub2
	LDX Object_Slot
	LDA Objects_ScreenY,X
	CLC
	ADC #$20
	STA Objects_ScreenY,X
	LDA Objects_Var3,X
	ASL A
	CLC
	ADC #$10
	TAX
	JSR Obj_E2_Sub1
	LDX Object_Slot
	LDA Objects_ScreenY,X
	SEC
	SBC #$10
	STA Objects_ScreenY,X
	LDA #$01
	JSR Object_PickSpriteOffset
	LDX Object_Slot
	LDA Objects_Var6,X
	ASL A
	ASL A
	CLC
	ADC #$08
	TAX
	JSR Obj_E2_Sub2
	LDX Object_Slot
	LDA Objects_ScreenY,X
	CLC
	ADC #$10
	STA Objects_ScreenY,X
	LDA Objects_ScreenX,X
	CLC
	ADC #$10
	STA Objects_ScreenX,X
	LDA Objects_Var2,X
	ASL A
	CLC
	ADC #$14
	TAX
	JSR Obj_E2_Sub1
	LDX Object_Slot
	LDA Objects_Var1,X
	CMP #$05
	BCS loc_41_A495
	JSR Object_DrawPrepare
	LDX Object_Slot
	RTS
loc_41_A495:
	LDA #$FF
	STA a:Objects_ScreenX,X
	STA a:Objects_ScreenY,X
	RTS
Obj_E7_Init:
	JSR Object_FindFreeSlot
	LDA #$E1
	STA Objects_ID,X
	LDA #$02
	STA Objects_State,X
	LDA #$02
	STA Objects_SpriteAttr2,X
	LDA #$02
	STA Objects_Var7,X
	LDA Object_Slot
	STA Objects_Var3,X
	TXA
	LDX Object_Slot
	STA $7BF4,X
	JSR Obj_E7_Sub1
	LDA #$8C
	STA Objects_Timer,X
	STA $0544
	LDA #$8E
	BNE loc_41_A4D1
Obj_E3_Init:
	LDA #$40
loc_41_A4D1:
	STA CHRBank_Regs
	LDA #$01
	STA $0581
	LDA #$81
	STA $03D8
	LDA #$FF
	STA Objects_Var3,X
	LDA Objects_X,X
	STA Objects_Var7,X
	LDA Objects_Y,X
	STA Objects_Var4,X
	LDA #$03
	STA $7C23,X
	RTS
Obj_E3_Data1:
	.byte $01, $FF
Obj_E3_Data2:
	.byte $10, $F0
Obj_E3_Data3:
	.byte $FF, $01
Obj_E3_Data4:
	.byte $F8, $08
Obj_E3_Data5:
	.byte $44, $40
Obj_E3_Main:
	LDA Objects_Var2,X
	BEQ loc_41_A504
	JMP loc_41_A6A0
loc_41_A504:
	LDA Objects_State,X
	CMP #$06
	BNE loc_41_A53E
	LDY Objects_Var3,X
	LDA #$06
	STA Objects_State,Y
	LDA #$02
	STA Objects_State,X
	INC Objects_Var2,X
	DEC $7C23,X
	BNE loc_41_A53B
	INC Objects_Var2,X
	LDA #<Objects_SharedSub100
	STA FarCall_Target
	LDA #>Objects_SharedSub100
	STA FarCall_Target+1
	LDA #.bank(Objects_SharedSub100)
	JSR FarCall_MapA000
	LDA #$01
	STA $05D3
	LDA #$E0
	STA Objects_YVel,X
	LDA #$00
	STA Objects_XVel,X
loc_41_A53B:
	JMP loc_41_A6A0
loc_41_A53E:
	LDA Frame_Counter
	AND #$03
	BNE Obj_E3_Sub1
	LDY Objects_Var5,X
	LDA Obj_E3_Data1,Y
	CLC
	ADC Objects_YVel,X
	STA Objects_YVel,X
	CMP Obj_E3_Data2,Y
	BNE loc_41_A55A
	TYA
	EOR #$01
	STA Objects_Var5,X
loc_41_A55A:
	LDY Objects_Var6,X
	LDA Objects_XVel,X
	CMP Obj_E3_Data4,Y
	BEQ loc_41_A56A
	CLC
	ADC Obj_E3_Data3,Y
	STA Objects_XVel,X
loc_41_A56A:
	TYA
	BNE loc_41_A575
	LDA Objects_X,X
	CMP #$10
	BCC loc_41_A57B
	BCS Obj_E3_Sub1
loc_41_A575:
	LDA Objects_X,X
	CMP #$B8
	BCC Obj_E3_Sub1
loc_41_A57B:
	TYA
	EOR #$01
	STA Objects_Var6,X
Obj_E3_Sub1:
	JSR Objects_SharedSub93
	LDA Obj_E3_Data5,Y
	STA CHRBank_Regs
	LDA Objects_Var2,X
	BNE loc_41_A5DA
	LDA Frame_Counter
	AND #$7F
	BNE loc_41_A597
	JSR Obj_E3_Sub4
loc_41_A597:
	LDY Objects_Var3,X
	BMI loc_41_A5A3
	LDA Objects_State,Y
	CMP #$02
	BEQ loc_41_A5AF
loc_41_A5A3:
	LDA Frame_Counter
	AND #$7F
	BNE loc_41_A5D4
	JSR Obj_E3_Sub4
	JSR Obj_E3_Sub2
loc_41_A5AF:
	LDA Objects_Var3,X
	TAX
	LDA Objects_TimerHold,X
	BNE loc_41_A5CF
	LDY Object_Slot
	LDA Objects_ID,Y
	CMP #$E5
	BNE loc_41_A5CF
	LDA Objects_ID,X
	CMP #$07
	BNE loc_41_A5CF
	LDA #$10
	STA Objects_XVel,X
	JSR Object_MoveX
loc_41_A5CF:
	JSR Object_DeleteIfOffscreen
	LDX Object_Slot
loc_41_A5D4:
	JSR Object_CalcScreenPos
	JSR Object_PlayerInteract
loc_41_A5DA:
	RTS
Objects_SharedSub93:
	JSR Object_MoveX
	JSR Object_MoveYCapped
	LDA #$90
	SEC
	SBC Objects_Y,X
	STA $7C1F
	LDA #$C0
	SEC
	SBC Objects_X,X
	STA $7C1E
	LDA Objects_X,X
	PHA
	CLC
	ADC #$20
	STA Objects_X,X
	LDA Objects_XHi,X
	PHA
	ADC #$00
	STA Objects_XHi,X
	JSR Object_PlayerDistX
	PLA
	STA Objects_XHi,X
	PLA
	STA Objects_X,X
	RTS
Obj_E3_Sub2:
	TXA
	TAY
	JSR Object_FindFreeSlot
	LDA Objects_ID,Y
	CMP #$E5
	BEQ loc_41_A621
	LDA #$84
	STA Objects_Y,X
	LDA #$3F
	STA Objects_ID,X
	BNE loc_41_A62E
loc_41_A621:
	LDA #$70
	STA Objects_Y,X
	LDA #$07
	STA Objects_ID,X
	LDA #$10
	STA Objects_XVel,X
loc_41_A62E:
	LDA #$02
	STA Objects_State,X
	LDA #$00
	STA Objects_X,X
	STA Objects_XHi,X
	LDA #$01
	STA Objects_YHi,X
	LDA #$02
	STA Objects_SpriteAttr2,X
	LDA #$40
	STA Objects_SpriteAttr,X
	TXA
	LDX Object_Slot
	STA Objects_Var3,X
	RTS
loc_41_A64E:
	LDA Objects_YHi,X
	BEQ loc_41_A658
	LDA Objects_Y,X
	CMP #$A0
	BCS loc_41_A65B
loc_41_A658:
	INC Objects_YVel,X
	RTS
loc_41_A65B:
	LDA Objects_Var2,X
	CMP #$03
	BEQ loc_41_A67C
	CMP #$04
	BEQ loc_41_A689
	LDA World_Current
	CMP #$09
	BEQ loc_41_A674
	LDA Music_RequestB
	ORA #$04
	STA Music_RequestB
loc_41_A674:
	LDA #$00
	STA Objects_YVel,X
	INC Objects_Var2,X
	BNE loc_41_A688
loc_41_A67C:
	JSR Objects_SharedSub1
	BNE loc_41_A688
	LDA #$40
	STA Objects_Var5,X
	INC Objects_Var2,X
loc_41_A688:
	RTS
loc_41_A689:
	LDA Objects_ID,X
	CMP #$E5
	BEQ loc_41_A693
	JMP loc_41_B53C
loc_41_A693:
	LDA #<Objects_SharedSub92
	STA FarCall_Target
	LDA #>Objects_SharedSub92
	STA FarCall_Target+1
	LDA #.bank(Objects_SharedSub92)
	JMP FarCall_MapC000
loc_41_A6A0:
	JSR Obj_E3_Sub1
	LDA #$FF
	STA Objects_ScreenX,X
	STA Objects_ScreenY,X
	LDA CHRBank_Regs
	ORA #$02
	STA CHRBank_Regs
	LDA Objects_Var2,X
	CMP #$02
	BCS loc_41_A64E
	LDA #$00
	STA Objects_XVel,X
	STA Objects_YVel,X
	STA Objects_Var5,X
	STA Objects_Var6,X
	LDA Objects_X,X
	CMP Objects_Var7,X
	BCC loc_41_A6D1
	BEQ loc_41_A6D3
	DEC Objects_X,X
	JMP loc_41_A6D3
loc_41_A6D1:
	INC Objects_X,X
loc_41_A6D3:
	LDA Objects_Y,X
	CMP Objects_Var4,X
	BCC loc_41_A6E1
	BEQ loc_41_A6E3
	DEC Objects_Y,X
	JMP loc_41_A6E3
loc_41_A6E1:
	INC Objects_Y,X
loc_41_A6E3:
	LDA Objects_X,X
	CMP Objects_Var7,X
	BNE loc_41_A724
	LDA Objects_Y,X
	CMP Objects_Var4,X
	BNE loc_41_A724
	LDY Objects_Timer,X
	BNE loc_41_A6FC
	LDA #$80
	STA Objects_Timer,X
	TAY
loc_41_A6FC:
	CPY #$28
	BCS loc_41_A70D
	TYA
	AND #$08
	BNE loc_41_A70D
	LDA CHRBank_Regs
	AND #$FD
	STA CHRBank_Regs
loc_41_A70D:
	CPY #$01
	BNE loc_41_A724
	DEC Objects_Var2,X
	LDA #$FF
	STA Objects_Var3,X
	LDA Objects_ID,X
	CMP #$E3
	BEQ loc_41_A724
	JSR Obj_E3_Sub3
	LDX Object_Slot
loc_41_A724:
	RTS
Obj_E3_Sub3:
	LDA #$80
	STA Sound_RequestSFX
	JSR Object_FindFreeSlot
	LDA Random_Bytes+1
	AND #$7F
	CLC
	ADC #$20
	STA Objects_X,X
	LDA #$00
	STA Objects_XHi,X
	LDA #$20
	STA Objects_Y,X
	LDA #$01
	STA Objects_YHi,X
	LDA #$2F
	STA Objects_ID,X
	LDA #$01
	STA Objects_SpriteAttr2,X
	JSR Object_CalcOffscreenH
	JSR Object_CalcOffscreenV
	JSR ExtraObj_FindSlot
	LDA Objects_Y,X
	STA ExtraObj_Y,Y
	LDA Objects_YHi,X
	STA Objects_Var3+5,Y
	LDA Objects_X,X
	STA ExtraObj_X,Y
	LDA #$16
	STA ExtraObj_ID,Y
	LDA #$17
	STA ExtraObj_Var1,Y
	RTS
Obj_E3_Sub4:
	LDA Player_Power
	CMP #$04
	BEQ loc_41_A786
	LDY #$04
loc_41_A778:
	LDA Objects_State,Y
	CMP #$02
	BNE loc_41_A787
	LDA Objects_ID,Y
	CMP #$0C
	BNE loc_41_A787
loc_41_A786:
	RTS
loc_41_A787:
	DEY
	BPL loc_41_A778
	JSR Object_FindFreeSlot
	INC Objects_Frame,X
	INC Objects_Frame,X
	LDA #$78
	STA Objects_X,X
	LDA #$00
	STA Objects_XHi,X
	LDA #$90
	STA Objects_Y,X
	LDA #$01
	STA Objects_YHi,X
	LDA #$C0
	STA Objects_YVel,X
	LDA #$0C
	STA Objects_ID,X
	LDA #$22
	STA Objects_SpriteAttr2,X
	LDX Object_Slot
	RTS
Obj_E7_Data1:
	.byte $8E
Obj_E7_Data2:
	.byte $8C
Obj_E7_Sub1:
	LDY $7BF4,X
	LDA Objects_X,X
	CLC
	ADC #$14
	STA a:Objects_X,Y
	LDA Objects_XHi,X
	ADC #$00
	STA a:Objects_XHi,Y
	LDA Objects_Y,X
	SEC
	SBC #$18
	STA a:Objects_Y,Y
	LDA Objects_YHi,X
	SBC #$00
	STA a:Objects_YHi,Y
	RTS
Obj_E7_Main:
	LDA Objects_State,X
	CMP #$02
	BEQ loc_41_A7E9
	LDA Objects_Var2,X
	CMP #$02
	BCS loc_41_A7E9
	LDA #$02
	STA Objects_Var2,X
loc_41_A7E9:
	JSR Obj_E7_Sub1
	LDA Objects_Var2,X
	JSR JumpTable_Dispatch
Obj_E7_Main_Table:
	.word Obj_E7_Main_Table_00
	.word Obj_E7_Main_Table_01
	.word Obj_E7_Main_Table_02
Obj_E7_Main_Table_00:
	LDA #$F8
	STA Objects_YVel,X
	JSR Objects_SharedSub93
	LDA Obj_E7_Data2
	STA CHRBank_Regs
	LDA Objects_Timer,X
	BNE loc_41_A80F
	LDA #$00
	STA Objects_YVel,X
	INC Objects_Var2,X
loc_41_A80F:
	RTS
Obj_E7_Data3:
	.byte $14, $A0
Obj_E7_Data4:
	.byte $30, $10, $00, $20
Obj_E7_Data5:
	.byte $10, $12
Obj_E7_Data6:
	.byte $18, $E8
Obj_E7_Data7:
	.byte $43, $03
Obj_E7_Data8:
	.byte $12, $EE
Obj_E7_Data9:
	.byte $01, $FF
Obj_E7_Data10:
	.byte $E0, $20
Obj_E7_Data11:
	.byte $FF, $01
Obj_E7_Data12:
	.byte $40, $00
Obj_E7_Main_Table_01:
	JSR Objects_SharedSub93
	LDA Obj_E7_Data1,Y
	STA CHRBank_Regs
	TYA
	PHA
	LDA Obj_E7_Data12,Y
	STA Temp_02
	LDY $7BF4,X
	LDA a:Objects_Var1,Y
	BEQ loc_41_A85D
	LDA Objects_Var7,Y
	BNE loc_41_A862
	LDA Random_Bytes+1
	AND #$07
	SEC
	SBC #$04
	ASL A
	ASL A
	STA Objects_XVel,X
	LDA Random_Bytes+2
	AND #$07
	SEC
	SBC #$04
	ASL A
	ASL A
	STA Objects_YVel,X
	PLA
	RTS
loc_41_A85D:
	LDA Temp_02
	STA Objects_SpriteAttr,Y
loc_41_A862:
	PLA
	ASL A
	TAY
	STY Temp_02
	LDA Objects_Timer,X
	BNE loc_41_A891
	LDY Objects_Var5,X
	LDA Objects_Var5,X
	EOR #$01
	STA Objects_Var5,X
	LDA Obj_E7_Data5,Y
	STA Temp_01
	LDA Obj_E7_Data3,Y
	STA Objects_Timer,X
	TYA
	CLC
	ADC Temp_02
	TAY
	LDA Obj_E7_Data4,Y
	STA Temp_00
	JSR Obj_E7_Sub2
	LDX Object_Slot
loc_41_A891:
	LDA Frame_Counter
	AND #$01
	BNE loc_41_A8C7
	LDY Objects_Var6,X
	LDA Objects_YVel,X
	CMP Obj_E7_Data8,Y
	BNE loc_41_A8A7
	TYA
	EOR #$01
	STA Objects_Var6,X
loc_41_A8A7:
	LDA Objects_YVel,X
	CLC
	ADC Obj_E7_Data9,Y
	STA Objects_YVel,X
	LDY a:Objects_Var1,X
	LDA Objects_XVel,X
	CMP Obj_E7_Data10,Y
	BNE loc_41_A8BF
	TYA
	EOR #$01
	STA a:Objects_Var1,X
loc_41_A8BF:
	LDA Objects_XVel,X
	CLC
	ADC Obj_E7_Data11,Y
	STA Objects_XVel,X
loc_41_A8C7:
	RTS
Obj_E7_Sub2:
	LDA Temp_02
	LSR A
	TAY
	LDA Obj_E7_Data7,Y
	STA Temp_03
	LDA Obj_E7_Data6,Y
	STA Temp_02
	TXA
	TAY
	JSR Object_FindFreeSlot
	LDA #$08
	STA Sound_RequestSFX
	LDA #$78
	STA Objects_ID,X
	LDA Temp_02
	STA Objects_XVel,X
	LDA a:Objects_X,Y
	CLC
	ADC Temp_00
	STA Objects_X,X
	LDA a:Objects_XHi,Y
	ADC #$00
	STA Objects_XHi,X
	LDA a:Objects_Y,Y
	CLC
	ADC Temp_01
	AND #$F0
	STA Objects_Y,X
	LDA a:Objects_YHi,Y
	ADC #$00
	STA Objects_YHi,X
	LDA Temp_03
	STA Objects_SpriteAttr,X
	INC Objects_Var7,X
	LDA #$00
	STA Objects_OffscreenH,X
	STA Objects_OffscreenV,X
	JSR ExtraObj_FindSlot
	LDA Objects_Y,X
	STA ExtraObj_Y,Y
	LDA Objects_YHi,X
	STA Objects_Var3+5,Y
	LDA Objects_X,X
	STA ExtraObj_X,Y
	LDA #$16
	STA ExtraObj_ID,Y
	LDA #$17
	STA ExtraObj_Var1,Y
	RTS
Obj_E7_Main_Table_02:
	LDA #$00
	STA Objects_XVel,X
	STA Objects_YVel,X
	LDA Objects_X,X
	CLC
	ADC #$18
	STA Objects_X,X
	LDA Objects_XHi,X
	ADC #$00
	STA Objects_XHi,X
	LDA Objects_Y,X
	CLC
	ADC #$18
	STA Objects_Y,X
	LDA Objects_YHi,X
	ADC #$00
	STA Objects_YHi,X
	LDA Sound_RequestSFX
	ORA #$08
	STA Sound_RequestSFX
	LDA #<Objects_SharedSub62
	STA FarCall_Target
	LDA #>Objects_SharedSub62
	STA FarCall_Target+1
	LDA #.bank(Objects_SharedSub62)
	JSR FarCall_MapA000
	LDA #<Objects_SharedSub100
	STA FarCall_Target
	LDA #>Objects_SharedSub100
	STA FarCall_Target+1
	LDA #.bank(Objects_SharedSub100)
	JSR FarCall_MapA000
	RTS
Obj_E6_Data2:
	.byte $F6, $0A, $F1, $0F
Obj_E6_Data3:
	.byte $FF, $00, $FF, $00
Obj_E6_Data4:
	.byte $F0, $FC
Obj_E6_Data5:
	.byte $FF, $FF
Obj_E6_Data6:
	.byte $00, $01, $02, $01
Obj_E6_Data7:
	.byte $1D, $68, $69, $6C, $6D, $6E, $6F, $70, $71
Obj_E6_Init:
	LDA $1E
	CMP #$03
	BEQ loc_41_A9B6
	LDA $056D
	BNE loc_41_A9B6
	LDY #$04
loc_41_A99F:
	CPY Object_Slot
	BEQ loc_41_A9B1
	LDA Objects_State,Y
	BEQ loc_41_A9B1
	LDA Objects_ID,Y
	CMP #$E6
	BNE loc_41_A9B1
	BEQ loc_41_A9B6
loc_41_A9B1:
	DEY
	BPL loc_41_A99F
	BMI loc_41_A9BB
loc_41_A9B6:
	LDA #$00
	STA Objects_State,X
loc_41_A9BB:
	RTS
Obj_E6_Main:
	LDA #$02
	STA $7BF4,X
	LDA Level_Tileset
	CMP #$0A
	BNE loc_41_A9D7
	LDA $0787
	BMI loc_41_A9D7
	LDA #$90
	STA CHRBank_Regs+4
	LDA #$03
	STA $7BF4,X
loc_41_A9D7:
	LDA Objects_Frozen
	BNE loc_41_A9EA
	LDA Objects_Var2,X
	JSR JumpTable_Dispatch
Obj_E6_Main_Table:
	.word Obj_E6_Step
	.word Obj_E6_Main_Table_01
	.word Obj_E6_Main_Table_02
	.word loc_41_A9EF
	.word loc_41_A9EF
loc_41_A9EA:
	JMP Obj_E6_Sub1
Obj_E6_Data8:
	.byte $E8, $18
loc_41_A9EF:
	LDA Player_YVel
	BMI loc_41_A9F7
	LDA #$F0
	BNE loc_41_A9FA
loc_41_A9F7:
	SEC
	SBC #$F0
loc_41_A9FA:
	STA Player_YVel
	LDA #$01
	STA Objects_Var2,X
	LDA #$1E
	STA Objects_Timer,X
Obj_E6_Main_Table_01:
	JSR Obj_E6_Step
	LDA Objects_SpriteAttr,X
	AND #$40
	ASL A
	ASL A
	ROL A
	TAY
	LDA Obj_E6_Data8,Y
	STA Objects_XVel,X
	LDA Frame_Counter
	LSR A
	AND #$03
	TAY
	LDA Obj_E6_Data6,Y
	STA Objects_Var5,X
	RTS
Obj_E6_Step:
	JSR Objects_SharedSub14
	LDA $7BF4,X
	STA Objects_SpriteAttr2,X
	LDA $7BF9,X
	BNE loc_41_AA36
	LDA #$FF
	STA Objects_Var7,X
loc_41_AA36:
	JSR Obj_E6_Sub1
	JSR Object_MoveXY
	LDA a:Objects_Collision,X
	AND #$04
	BEQ loc_41_AA4E
	JSR Object_LandOnFloor
	LDA Objects_Var2,X
	BNE loc_41_AA4E
	LDA #$F0
	STA Objects_YVel,X
loc_41_AA4E:
	LDA a:Objects_Collision,X
	AND #$03
	BEQ loc_41_AA66
	LDA Objects_XVel,X
	EOR #$FF
	CLC
	ADC #$01
	STA Objects_XVel,X
	LDA Objects_SpriteAttr,X
	EOR #$40
	STA Objects_SpriteAttr,X
loc_41_AA66:
	LDA $7BF9,X
	BEQ loc_41_AA6F
	LDA #$02
	BNE loc_41_AA76
loc_41_AA6F:
	LDA Frame_Counter
	AND #$40
	ROL A
	ROL A
	ROL A
loc_41_AA76:
	STA Objects_Var6,X
	LDA Player_YVel
	BMI loc_41_AA9E
	BEQ loc_41_AA9E
	LDA Objects_Timer,X
	BNE loc_41_AA9E
	LDA $0547
	BNE loc_41_AA9E
	JSR Object_HitTestPlayer1
	BCC loc_41_AA9E
	LDA #$02
	STA Sound_RequestSFX1
	TXA
	CLC
	ADC #$01
	STA $056D
	LDA #$02
	STA Objects_Var2,X
loc_41_AA9E:
	LDA Objects_XVel,X
	BEQ loc_41_AAB6
	BMI loc_41_AAAB
	SEC
	SBC #$01
	BMI loc_41_AAB2
	BPL loc_41_AAB4
loc_41_AAAB:
	CLC
	ADC #$01
	BPL loc_41_AAB2
	BMI loc_41_AAB4
loc_41_AAB2:
	LDA #$00
loc_41_AAB4:
	STA Objects_XVel,X
loc_41_AAB6:
	RTS
Obj_E6_Main_Table_02:
	LDA $7BF4,X
	STA Objects_SpriteAttr2,X
	LDA $0541
	BEQ loc_41_AAC7
	AND #$03
	STA Objects_SpriteAttr2,X
loc_41_AAC7:
	LDA $056B
	BNE loc_41_AAFB
	LDA Pad_HeldNow
	AND #$08
	BEQ loc_41_AAFB
	BIT Pad_PressedNow
	BPL loc_41_AAFB
	LDA #$D0
	STA Player_YVel
	LDA Player_Y
	SEC
	SBC #$10
	STA Player_Y
	LDA Player_YHi
	SBC #$00
	STA Player_YHi
	LDA #$00
	STA Objects_Var2,X
	STA $056D
	STA Objects_Var5,X
	STA Objects_Var6,X
	STA Objects_Var1,X
	BNE loc_41_AAFB
	JMP Obj_E6_Step
loc_41_AAFB:
	INC $053C
	LDA Player_X
	STA Objects_X,X
	LDA Player_XHi
	STA Objects_XHi,X
	LDA Player_Y
	CLC
	ADC #$10
	STA Objects_Y,X
	LDA Player_YHi
	ADC #$00
	STA Objects_YHi,X
	LDA Player_XVel
	STA Objects_XVel,X
	LDA Player_YVel
	STA Objects_YVel,X
	LDA $EF
	STA Objects_SpriteAttr,X
	LDA Objects_XVel,X
	BNE loc_41_AB2B
	LDA #$00
	STA Objects_Var3,X
	BEQ loc_41_AB3C
loc_41_AB2B:
	BPL loc_41_AB32
	EOR #$FF
	CLC
	ADC #$01
loc_41_AB32:
	LSR A
	LSR A
	LSR A
	CLC
	ADC Objects_Var3,X
	STA Objects_Var3,X
loc_41_AB3C:
	LDA Objects_Var1,X
	BEQ loc_41_AB43
	JSR Obj_E6_Sub3
loc_41_AB43:
	JSR Obj_E6_Sub1
	LDA #$00
	STA Objects_Var6,X
	LDA Objects_Var3,X
	LSR A
	LSR A
	LSR A
	LSR A
	AND #$03
	TAY
	LDA Obj_E6_Data6,Y
	STA Objects_Var5,X
	LDA Objects_YVel,X
	BEQ loc_41_AB6E
	LDA #$02
	STA Objects_Var5,X
	LDA Objects_YVel,X
	BPL loc_41_AB6E
	INC Objects_Var5,X
	INC Objects_Var6,X
loc_41_AB6E:
	LDA Objects_Timer,X
	BNE loc_41_AB8A
	LDA Objects_Var1,X
	BNE loc_41_AB89
	LDA $7BF9,X
	BNE loc_41_AB99
	BIT Pad_PressedNow
	BVC loc_41_AB89
	LDA #$20
	STA Objects_Var1,X
	LDA #$04
	STA Sound_RequestSFX1
loc_41_AB89:
	RTS
loc_41_AB8A:
	CMP #$01
	BNE loc_41_AB93
	LDA #$FF
	STA Objects_Var7,X
loc_41_AB93:
	LDA #$03
	STA Objects_Var6,X
	RTS
loc_41_AB99:
	LDY Objects_Var7,X
	LDA Objects_X,X
	STA a:Objects_X,Y
	LDA Objects_XHi,X
	STA a:Objects_XHi,Y
	LDA #$00
	STA a:Objects_Y,Y
	LDA #$FF
	STA a:Objects_YHi,Y
	LDA #$02
	STA Objects_Var6,X
	BIT Pad_PressedNow
	BVC loc_41_AB89
	LDA #$00
	STA $7BF9,X
	LDA Objects_Y,X
	SEC
	SBC #$0C
	STA a:Objects_Y,Y
	LDA Objects_YHi,X
	SBC #$00
	STA a:Objects_YHi,Y
	LDA #$05
	STA Objects_State,Y
	LDA #$30
	BIT a:$00EF
	BVS loc_41_ABDB
	LDA #$D0
loc_41_ABDB:
	STA a:Objects_XVel,Y
	LDA #$F0
	STA a:Objects_YVel,Y
	LDA #$02
	STA Sound_RequestSFX1
	LDA #$10
	STA Objects_Timer,X
	RTS
Obj_E6_Sub1:
	LDY #$00
	LDA Objects_Var5,X
	CMP #$04
	BNE loc_41_ABF8
	INY
loc_41_ABF8:
	LDA Obj_E6_Data4,Y
	STA Temp_0A
	LDA Obj_E6_Data5,Y
	STA Temp_0B
	TYA
	ASL A
	TAY
	LDA Objects_SpriteAttr,X
	AND #$40
	BEQ loc_41_AC0D
	INY
loc_41_AC0D:
	LDA Obj_E6_Data2,Y
	STA Temp_08
	LDA Obj_E6_Data3,Y
	STA Temp_09
	LDA Objects_Var6,X
	CLC
	ADC #$05
	STA Objects_Frame,X
	LDA #$08
	STA Object_LastCollision
	JSR Obj_E6_Sub2
	LDA Objects_Var5,X
	CLC
	ADC #$00
	STA Objects_Frame,X
	JSR Object_CalcOffscreenH
	JSR Object_CalcOffscreenV
	JSR Object_Draw
	LDX Object_Slot
	RTS
Obj_E6_Sub2:
	LDA Objects_X,X
	PHA
	CLC
	ADC Temp_08
	STA Objects_X,X
	LDA Objects_XHi,X
	PHA
	ADC Temp_09
	STA Objects_XHi,X
	LDA Objects_Y,X
	PHA
	CLC
	ADC Temp_0A
	STA Objects_Y,X
	LDA Objects_YHi,X
	PHA
	ADC Temp_0B
	STA Objects_YHi,X
	JSR Object_CalcOffscreenH
	JSR Object_CalcOffscreenV
	JSR Object_DrawPrepare
	TYA
	CLC
	ADC Object_LastCollision
	TAY
	JSR Object_DrawSpritePair
	LDX Object_Slot
	LDA Object_LastCollision
	CMP #$10
	BNE loc_41_AC79
	JSR Obj_E6_Sub4
loc_41_AC79:
	PLA
	STA Objects_YHi,X
	PLA
	STA Objects_Y,X
	PLA
	STA Objects_XHi,X
	PLA
	STA Objects_X,X
	RTS
Obj_E6_Sub3:
	DEC Objects_Var1,X
	BNE loc_41_ACB9
	LDY Objects_Var7,X
	BMI loc_41_ACB8
	LDA Objects_ID,Y
	LDY #$08
loc_41_AC94:
	CMP Obj_E6_Data7,Y
	BNE loc_41_AC9D
	INC $7BF9,X
	RTS
loc_41_AC9D:
	DEY
	BPL loc_41_AC94
	LDY Objects_Var7,X
	LDA #$00
	STA Objects_State,Y
	LDA #$01
	STA Sound_RequestSFX
	INC $03D3
	INC $795A
	LDA #$FF
	STA Objects_Var7,X
loc_41_ACB8:
	RTS
loc_41_ACB9:
	LDA #$04
	STA Objects_Var5,X
	LDA #$03
	STA Objects_Var6,X
	LDA Objects_Var1,X
	CMP #$10
	BCC loc_41_ACCE
	LDA #$20
	SEC
	SBC Objects_Var1,X
loc_41_ACCE:
	STA Temp_00
	ASL A
	CLC
	ADC Temp_00
	STA Temp_08
	LDA Objects_SpriteAttr,X
	AND #$40
	BNE loc_41_ACE6
	LDA Temp_08
	EOR #$FF
	CLC
	ADC #$01
	STA Temp_08
loc_41_ACE6:
	BMI loc_41_ACEC
	LDA #$00
	BEQ loc_41_ACEE
loc_41_ACEC:
	LDA #$FF
loc_41_ACEE:
	STA Temp_09
	LDA #$FC
	STA Temp_0A
	LDA #$FF
	STA Temp_0B
	LDA #$09
	STA Objects_Frame,X
	LDA Objects_SpriteAttr2,X
	PHA
	LDA #$01
	STA Objects_SpriteAttr2,X
	LDA #$10
	STA Object_LastCollision
	JSR Obj_E6_Sub2
	PLA
	STA Objects_SpriteAttr2,X
	RTS
Obj_E6_Sub4:
	LDA Objects_Var7,X
	BPL loc_41_AD42
	INC $0504
	JSR Object_CalcBoxB
	LDX #$05
	JSR Objects_SharedSub25
	DEC $0504
	LDA #$FF
	BCC loc_41_AD3C
	LDX #$04
loc_41_AD2C:
	LDA Obj_E6_Data1,X
	CMP Objects_ID,Y
	BNE loc_41_AD38
	LDA #$FF
	BNE loc_41_AD3C
loc_41_AD38:
	DEX
	BPL loc_41_AD2C
	TYA
loc_41_AD3C:
	LDX Object_Slot
	STA Objects_Var7,X
	RTS
loc_41_AD42:
	TAY
	LDA Objects_X,X
	STA a:Objects_X,Y
	LDA Objects_XHi,X
	STA a:Objects_XHi,Y
	LDA Objects_Y,X
	STA a:Objects_Y,Y
	LDA Objects_YHi,X
	STA a:Objects_YHi,Y
	RTS
Obj_E8_Init:
	LDA #$50
	STA Music_Request
	LDA Objects_Y,X
	STA Temp_00
	LDA Objects_YHi,X
	STA Temp_01
	LDA Objects_X,X
	STA Temp_02
	LDA Objects_XHi,X
	STA Temp_03
	LDX #$07
loc_41_AD6F:
	LDA #$E8
	STA Objects_ID,X
	JSR Object_ClearVars
	CPX #$04
	BCC loc_41_AD7E
	INC Objects_Var5,X
loc_41_AD7E:
	LDA #$03
	STA Objects_SpriteAttr2,X
	LDA #$02
	STA Objects_State,X
	TXA
	AND #$03
	CLC
	ROR A
	ROR A
	ROR A
	STA Objects_Var4,X
	LDA Temp_00
	STA Objects_Y,X
	LDA Temp_01
	STA Objects_YHi,X
	LDA Temp_02
	STA Objects_X,X
	LDA Temp_03
	STA Objects_XHi,X
	DEX
	BPL loc_41_AD6F
	LDX Object_Slot
	RTS
Obj_E8_Data1:
	.byte $20, $1F, $1F, $1D, $1D, $1D, $1C, $1B, $1B, $1B, $1B, $1B, $1B, $1B, $1B, $1C
	.byte $1D, $1D, $1D, $1F, $1F
loc_41_ADBD:
	JSR Object_PlayerDistX
	LDA Objects_Timer,X
	CMP #$01
	BNE loc_41_ADCC
	LDA #$00
	STA Objects_Frame,X
loc_41_ADCC:
	TXA
	ROR A
	ROR A
	ROR A
	CLC
	ADC $055B
	BNE loc_41_ADD9
	JSR Obj_E8_Sub1
loc_41_ADD9:
	LDA Objects_SharedData90,Y
	STA Objects_SpriteAttr,X
	JMP Obj_E8_Sub3
Obj_E8_Sub1:
	LDA #$00
	STA Temp_00
	JSR ExtraObj_FindSlot
	LDA #$10
	STA Objects_Timer,X
	LDA #$01
	STA Objects_Frame,X
loc_41_ADF3:
	LDA #<Objects_SharedSub79
	STA FarCall_Target
	LDA #>Objects_SharedSub79
	STA FarCall_Target+1
	LDA #.bank(Objects_SharedSub79)
	JMP FarCall_MapA000
Obj_E8_Main:
	LDA Objects_Frozen
	BNE loc_41_AE0B
	LDA Objects_State,X
	CMP #$02
	BEQ loc_41_AE0E
loc_41_AE0B:
	JMP Obj_E8_Sub3
loc_41_AE0E:
	LDA Objects_Var5,X
	BEQ loc_41_ADBD
	CPX #$04
	BNE loc_41_AE1D
	LDA Objects_Var3,X
	JSR Obj_E8_Sub2
loc_41_AE1D:
	JMP loc_41_AF19
Obj_E8_Sub2:
	JSR JumpTable_Dispatch
Obj_E8_Sub2_Table:
	.word Obj_E8_Sub2_Table_00
	.word Obj_E8_Sub2_Table_01
	.word Obj_E8_Sub2_Table_02
Obj_E8_Sub2_Table_00:
	LDY #$03
loc_41_AE2B:
	LDA Objects_State,Y
	CMP #$00
	BNE loc_41_AE4C
	DEY
	BPL loc_41_AE2B
	LDA World_Current
	CMP #$09
	BEQ loc_41_AE44
	LDA Music_RequestB
	ORA #$04
	STA Music_RequestB
loc_41_AE44:
	LDA #$01
	STA $05D3
	INC Objects_Var3,X
loc_41_AE4C:
	LDA Objects_Var2,X
	CMP #$80
	BCS loc_41_AEC7
	LDA Objects_Timer,X
	BEQ loc_41_AEC7
	CMP #$05
	BCS loc_41_AEC7
	SEC
	SBC #$01
	PHA
	PHA
	AND #$02
	ASL A
	ASL A
	ASL A
	CLC
	ADC #$70
	STA Temp_00
	LDA Objects_Y,X
	CLC
	ADC Temp_00
	STA $0523
	LDA Objects_YHi,X
	ADC #$00
	STA $0522
	PLA
	AND #$01
	BNE loc_41_AE97
	LDA Objects_Var2,X
	CLC
	ADC #$10
	STA Temp_00
	LDA Objects_X,X
	CLC
	ADC Temp_00
	STA $0521
	LDA Objects_XHi,X
	ADC #$00
	STA $0520
	JMP loc_41_AEA6
loc_41_AE97:
	LDA Objects_X,X
	SEC
	SBC Objects_Var2,X
	STA $0521
	LDA Objects_XHi,X
	SBC #$00
	STA $0520
loc_41_AEA6:
	LDA #$02
	STA Block_ChangeType
	LDA #<Objects_SharedSub38
	STA FarCall_Target
	LDA #>Objects_SharedSub38
	STA FarCall_Target+1
	LDA #.bank(Objects_SharedSub38)
	JSR FarCall_MapA000
	PLA
	BNE loc_41_AEC7
	LDA Objects_Var2,X
	CLC
	ADC #$10
	STA Objects_Var2,X
	LDA #$50
	STA Objects_Timer,X
loc_41_AEC7:
	RTS
Obj_E8_Sub2_Table_01:
	LDA $1E
	CMP #$03
	BNE loc_41_AEE7
	LDY #$07
loc_41_AED0:
	LDA #$00
	STA Objects_State,Y
	DEY
	CPY #$05
	BCS loc_41_AED0
	LDA #<Level_Event544
	STA FarCall_Target
	LDA #>Level_Event544
	STA FarCall_Target+1
	LDA #.bank(Level_Event544)
	JMP FarCall_MapC000
loc_41_AEE7:
	JSR Objects_SharedSub1
	BNE loc_41_AEF4
	LDA #$40
	STA Objects_Timer,X
	INC Objects_Var3,X
loc_41_AEF4:
	RTS
Obj_E8_Sub2_Table_02:
	LDA Objects_Timer,X
	BNE loc_41_AF18
	LDA World_Current
	CMP #$09
	BNE loc_41_AF0B
	LDA #$03
	STA Temp_00
	JSR Objects_SharedSub96
	JMP Object_Delete
loc_41_AF0B:
	LDA #<Objects_SharedSub99
	STA FarCall_Target
	LDA #>Objects_SharedSub99
	STA FarCall_Target+1
	LDA #.bank(Objects_SharedSub99)
	JSR FarCall_MapA000
loc_41_AF18:
	RTS
loc_41_AF19:
	LDA $055B
	AND #$01
	BNE loc_41_AF23
	INC Objects_Var4,X
loc_41_AF23:
	LDA Objects_Var4,X
	STA Temp_00
	LDA #<Objects_SharedSub70
	STA FarCall_Target
	LDA #>Objects_SharedSub70
	STA FarCall_Target+1
	LDA #.bank(Objects_SharedSub70)
	JSR FarCall_MapA000
	LDA Temp_01
	CMP #$80
	ROR A
	STA Temp_01
	LDA Temp_00
	ROR A
	STA Temp_00
	LDA Objects_Var1,X
	BEQ loc_41_AF4A
	SEC
	SBC #$01
	STA Objects_Var1,X
loc_41_AF4A:
	TAY
	LDA Temp_00
	CLC
	ADC Obj_E8_Data1,Y
	STA Temp_00
	LDA Temp_01
	ADC #$00
	STA Temp_01
	LDA Temp_02
	SEC
	SBC #$08
	STA Temp_02
	LDA Temp_03
	SBC #$00
	STA Temp_03
	LDA Temp_03
	CMP #$80
	ROR A
	STA Temp_03
	LDA Temp_02
	ROR A
	STA Temp_02
	LDA Objects_Y,X
	PHA
	CLC
	ADC Temp_00
	STA Objects_Y,X
	LDA Objects_YHi,X
	PHA
	ADC Temp_01
	STA Objects_YHi,X
	LDA Objects_X,X
	PHA
	CLC
	ADC Temp_02
	STA Objects_X,X
	LDA Objects_XHi,X
	PHA
	ADC Temp_03
	STA Objects_XHi,X
	JSR Obj_E8_Sub3
	LDA Objects_Var6,X
	BEQ loc_41_AFAA
	DEC Objects_Var6,X
	LDA Player_YVel
	BMI loc_41_AFAA
	JSR Object_HitTestPlayer1
	BCC loc_41_AFAD
	JSR Player_StandOnObjectB
	JMP loc_41_AFAD
loc_41_AFAA:
	JSR Object_HitTestPlayer
loc_41_AFAD:
	LDA Objects_X,X
	STA $7BF4,X
	LDA Objects_XHi,X
	STA $7BF9,X
	LDA Objects_Y,X
	STA $7BFE,X
	LDA Objects_YHi,X
	STA $7C03,X
	LDA Objects_SpawnIndex+4,X
	CMP #$02
	BNE loc_41_AFE2
	LDA Objects_X,X
	CLC
	ADC #$08
	STA Objects_YHi+5,X
	LDA Objects_XHi,X
	ADC #$00
	STA $72,X
	LDA Objects_Y,X
	SEC
	SBC #$20
	STA Objects_Var1+5,X
	LDA Objects_YHi,X
	SBC #$00
	STA Slope_Ptr,X
loc_41_AFE2:
	PLA
	STA Objects_XHi,X
	PLA
	STA Objects_X,X
	PLA
	STA Objects_YHi,X
	PLA
	STA Objects_Y,X
	RTS
Obj_E8_Sub3:
	LDA Objects_Var5,X
	BNE loc_41_B000
	JSR Object_CalcOffscreenH
	JSR Object_CalcOffscreenV
	JSR Object_CalcScreenPos
	JMP Object_DrawByFrame
loc_41_B000:
	LDY #$02
	JSR Objects_SharedSub21
	LDY #$00
	JSR Objects_SharedSub22
	LDA #$06
	STA Objects_Frame,X
	JSR Object_Draw
	LDX #$55
	LDA Temp_02
	ORA #$40
	STA Temp_02
	LDA Temp_01
	CLC
	ADC #$10
	STA Temp_01
	LDA #$00
	JSR Object_PickSpriteOffset
	TYA
	CLC
	ADC #$10
	TAY
	JSR Object_DrawSpritePair
	LDX Object_Slot
	RTS
ObjGroup41_AttrWords_08:
	LDA Player_ScreenY
	CLC
	ADC #$18
	CMP Objects_ScreenY,X
	BCS loc_41_B043
	LDA Player_YVel
	BMI loc_41_B042
	JSR Player_StandOnObjectB
	SEC
loc_41_B042:
	RTS
loc_41_B043:
	LDA #$F8
	LDY Player_Power
	BEQ loc_41_B04E
	LDY $0565
	BEQ loc_41_B050
loc_41_B04E:
	LDA #$08
loc_41_B050:
	CLC
	ADC Player_ScreenY
	CMP Objects_ScreenY,X
	BCC loc_41_B091
	LDA Player_YVel
	BPL loc_41_B08F
	LDA #$10
	STA Player_YVel
	LDA #$15
	STA Objects_Var1,X
	LDA Objects_SpawnIndex+4,X
	CMP #$02
	BEQ loc_41_B071
	LDA #$02
	STA Sound_RequestSFX1
	BNE loc_41_B08F
loc_41_B071:
	INC $7C23
	LDA $7C23
	CMP #$02
	BNE loc_41_B080
	LDA #$28
	STA Objects_Timer+4
loc_41_B080:
	TXA
	PHA
	SEC
	SBC #$04
	TAX
	STA Object_Slot
	JSR Object_Defeat
	PLA
	STA Object_Slot
	TAX
loc_41_B08F:
	CLC
	RTS
loc_41_B091:
	SEC
	RTS
Player_StandOnObjectB:
	LDA Objects_Y,X
	SEC
	SBC #$1D
	STA Player_Y
	LDA Objects_YHi,X
	SBC #$00
	STA Player_YHi
	LDY #$00
	STY Player_InAir
	LDA Objects_X,X
	SEC
	SBC $7BF4,X
	BPL loc_41_B0AD
	DEY
loc_41_B0AD:
	CLC
	ADC Player_X
	STA Player_X
	TYA
	ADC Player_XHi
	STA Player_XHi
	INC Objects_Var6,X
	RTS
Obj_E9_Init:
	LDA Objects_X,X
	CLC
	ADC #$04
	STA Objects_X,X
	INC $0694,X
	LDA Objects_ID,X
	SEC
	SBC #$E9
	ASL A
	STA Objects_Var2,X
	RTS
Obj_E9_Data1:
	.byte $00, $00, $F8, $08
Obj_E9_Data2:
	.byte $F8, $08, $00, $00
Obj_E9_Main:
	LDA Frame_Counter
	LSR A
	LSR A
	LSR A
	LSR A
	AND #$01
	STA Objects_Frame,X
	JSR Obj_E9_Sub1
	LDA Objects_State,X
	CMP #$02
	BNE loc_41_B11D
	LDA Objects_Frozen
	BNE loc_41_B11D
	JSR Object_DeleteIfOffscreen
	LDA Objects_Timer,X
	BEQ loc_41_B102
	CMP #$01
	BNE loc_41_B11A
	LDA Objects_Var2,X
	EOR #$01
	STA Objects_Var2,X
loc_41_B102:
	LDY Objects_Var2,X
	LDA Obj_E9_Data1,Y
	STA Objects_XVel,X
	LDA Obj_E9_Data2,Y
	STA Objects_YVel,X
	JSR Object_MoveXY
	LDA Objects_Collision,X
	BEQ loc_41_B11A
	LDA #$40
	STA Objects_Timer,X
loc_41_B11A:
	JSR Object_PlayerContact
loc_41_B11D:
	RTS
Obj_E9_Sub1:
	JSR Object_DrawByFrame
	LDA Objects_OffscreenH,X
	AND #$20
	BNE loc_41_B173
	LDA Objects_OffscreenV,X
	LSR A
	STA Temp_04
	BCS loc_41_B173
	TYA
	CLC
	ADC #$08
	TAY
	LDA a:Objects_ScreenY,X
	STA Sprite_RAM,Y
	LDA $01F7,Y
	CLC
	ADC #$08
	STA Sprite_RAM+3,Y
	LDA Temp_04
	LSR A
	BCS loc_41_B173
	LDA a:Objects_ScreenY,X
	CLC
	ADC #$10
	STA Sprite_RAM+4,Y
	LDA $01F7,Y
	CLC
	ADC #$08
	STA Sprite_RAM+7,Y
	LDA #$42
	STA Sprite_RAM+2,Y
	STA Sprite_RAM+6,Y
	LDX Temp_05
	LDA ObjGroup41_SpriteTiles,X
	STA Sprite_RAM+1,Y
	LDA Objects_SharedData89,X
	STA Sprite_RAM+5,Y
	LDX Object_Slot
loc_41_B173:
	RTS
Obj_EB_Data1:
	.byte $20, $40
Obj_EB_Init:
	LDA Obj_EB_Data1
	STA Objects_Timer,X
	RTS
Obj_EB_Main:
	JSR Objects_SharedSub94
	JSR Object_PlayerInteract
	JSR Object_PlayerDistX
	LDA Objects_SharedData90,Y
	STA Objects_SpriteAttr,X
	LDA Objects_Timer,X
	BNE loc_41_B1C8
	LDY Objects_Frame,X
	BNE loc_41_B1BC
	JSR Object_IsOffscreen
	BNE loc_41_B1BC
	JSR Object_PlayerDistY
	LDA Temp_0F
	CLC
	ADC #$10
	CMP #$10
	PHP
	LDA #$00
	STA Temp_00
	JSR Obj_EB_Sub1
	PLP
	BCS loc_41_B1B5
	LDA #$00
	STA ExtraObj_XVel,Y
loc_41_B1B5:
	LDA #$20
	STA Sound_RequestSFX1
	LDY #$00
loc_41_B1BC:
	LDA Obj_EB_Data1,Y
	STA Objects_Timer,X
	TYA
	EOR #$01
	STA Objects_Frame,X
loc_41_B1C8:
	JMP Object_DeleteIfOffscreen
Objects_SharedSub94:
	JSR Object_CalcOffscreenH
	JSR Object_CalcOffscreenV
	JMP Object_Draw
Obj_EB_Sub1:
	JSR ExtraObj_FindSlot
	JMP loc_41_ADF3
Obj_EC_Data1:
	.byte $F8, $08
Obj_EC_Init:
	LDY a:$005B
	LDA Obj_EC_Data1,Y
	STA Objects_XVel,X
	LDA #$00
	STA Objects_OffscreenH,X
	STA Objects_OffscreenV,X
	LDA #$FF
	STA Temp_07
	LDA #$03
	STA Temp_00
loc_41_B1F4:
	JSR Obj_EC_Sub1
	DEC Temp_00
	BNE loc_41_B1F4
	RTS
Obj_EC_Sub1:
	JSR ExtraObj_FindSlot
	LDA #$18
	STA ExtraObj_ID,Y
	LDA Objects_Y,X
	SEC
	SBC Objects_Var5,X
	STA ExtraObj_Y,Y
	LDA Objects_YHi,X
	SBC #$00
	STA Objects_Var3+5,Y
	LDA Objects_X,X
	STA ExtraObj_X,Y
	LDA Objects_XHi,X
	STA $05A5,X
	TXA
	STA ExtraObj_SpawnIndex,Y
	LDA Objects_Var5,X
	STA $058D,Y
	LDA Temp_07
	BMI loc_41_B23B
	TAX
	STY Temp_08
	LDA ExtraObj_Var1,X
	AND #$F0
	ORA Temp_08
	STA ExtraObj_Var1,X
	LDX Object_Slot
loc_41_B23B:
	LDA Temp_07
	ASL A
	ASL A
	ASL A
	ASL A
	ORA #$0F
	STA ExtraObj_Var1,Y
	LDA Objects_Var5,X
	CLC
	ADC #$10
	STA Objects_Var5,X
	STY Temp_07
	RTS
Obj_EC_Main:
	JSR Obj_EC_Sub2
	LDA Objects_State,X
	CMP #$02
	BNE loc_41_B28D
	LDA Objects_Frozen
	BNE loc_41_B2B5
	JSR Object_PlayerContact
	LDA Frame_Counter
	AND #$08
	ASL A
	ASL A
	ASL A
	STA Objects_SpriteAttr,X
	JSR Object_MoveXY
	LDA a:Objects_Collision,X
	AND #$04
	BEQ loc_41_B27A
	JSR Object_LandOnFloor
loc_41_B27A:
	LDA a:Objects_Collision,X
	AND #$03
	BEQ loc_41_B28A
	LDA Objects_XVel,X
	EOR #$FF
	CLC
	ADC #$01
	STA Objects_XVel,X
loc_41_B28A:
	JMP Object_DeleteIfOffscreen
loc_41_B28D:
	LDA Objects_Var5,X
	BEQ loc_41_B2B5
	LDA Objects_Y,X
	SEC
	SBC Objects_Var5,X
	STA Objects_Y,X
	LDA Objects_YHi,X
	SEC
	SBC #$00
	STA Objects_YHi,X
	LDA #$00
	STA Objects_Var5,X
	LDA $06C4,X
	BEQ loc_41_B2B5
	LDA #$02
	STA Objects_State,X
	LDA #$00
	STA $06C4,X
loc_41_B2B5:
	RTS
Obj_EC_Sub2:
	LDA Objects_Y,X
	PHA
	SEC
	SBC Objects_Var5,X
	STA Objects_Y,X
	LDA Objects_YHi,X
	PHA
	SBC #$00
	STA Objects_YHi,X
	JSR Objects_SharedSub94
	PLA
	STA Objects_YHi,X
	PLA
	STA Objects_Y,X
	RTS
Obj_ED_Init:
	JSR Obj_ED_Sub6
	BCC loc_41_B2D9
	LDA #$05
	STA Objects_Var2,X
loc_41_B2D9:
	RTS
Obj_ED_Main:
	LDA Objects_Frozen
	BNE loc_41_B2FD
	LDA Block_ChangeType
	BNE loc_41_B2FD
	TXA
	CLC
	ADC Frame_Counter
	LSR A
	AND #$01
	BNE loc_41_B2FD
	LDA Objects_Var2,X
	JSR JumpTable_Dispatch
Obj_ED_Main_Table:
	.word loc_41_B4BA
	.word Obj_ED_Main_Table_01
	.word Obj_ED_Main_Table_02
	.word Obj_ED_Main_Table_03
	.word Obj_ED_Main_Table_04
	.word Obj_ED_Main_Table_05
loc_41_B2FD:
	RTS
Obj_ED_Main_Table_01:
	LDA #$00
	STA Temp_00
	STA Temp_01
	STA Temp_02
	STA Temp_03
	LDA #$14
	JSR Obj_ED_Sub3
	INC Objects_Var2,X
	JMP loc_41_B349
Obj_ED_Main_Table_02:
	JSR Objects_SharedSub6
	JSR Obj_ED_Sub2
	BCC loc_41_B332
	LDA #$15
	STA Block_ChangeType
	INC Objects_Var2,X
	LDA a:$00E5
	CMP #$4E
	BNE loc_41_B32C
	LDA #$04
	STA Objects_Var2,X
loc_41_B32C:
	LDA #$00
	STA Objects_Var5,X
	RTS
loc_41_B332:
	LDA #$20
	STA Sound_RequestSFX3
	INC Objects_Var6,X
	LDA #$00
	STA Temp_00
	STA Temp_01
	STA Temp_02
	STA Temp_03
	LDA #$15
	JSR Obj_ED_Sub3
loc_41_B349:
	LDA Objects_Y,X
	CLC
	ADC #$10
	STA Objects_Y,X
	LDA Objects_YHi,X
	ADC #$00
	STA Objects_YHi,X
	RTS
Obj_ED_Sub1:
	LDA $04A4
	BMI loc_41_B371
Obj_ED_Sub2:
	LDA $E5
	CMP #$4E
	BEQ loc_41_B371
	CMP #$4F
	BEQ loc_41_B371
Objects_SharedSub95:
	PHA
	ASL A
	ROL A
	ROL A
	AND #$03
	TAY
	PLA
	CMP $7CE3,Y
loc_41_B371:
	RTS
Obj_ED_Sub3:
	PHA
	LDA Objects_X,X
	CLC
	ADC Temp_00
	AND #$F0
	STA $0521
	LDA Objects_XHi,X
	ADC Temp_01
	STA $0520
	LDA Objects_Y,X
	CLC
	ADC Temp_02
	AND #$F0
	STA $0523
	LDA Objects_YHi,X
	ADC Temp_03
	STA $0522
	PLA
	ORA #$80
	STA Block_ChangeType
	RTS
Obj_ED_Data1:
	.byte $80, $40
loc_41_B39E:
	JMP Object_Delete
Obj_ED_Main_Table_03:
	LDA Objects_Var6,X
	BMI loc_41_B39E
	LDA #$20
	STA Sound_RequestSFX3
	LDA #$00
	STA Temp_00
	STA Temp_01
	LDA Objects_Var3,X
	AND #$7F
	JSR Obj_ED_Sub5
	LDA #$F0
	SEC
	SBC Temp_07
	STA Temp_02
	LDA #$FF
	SEC
	SBC Temp_08
	STA Temp_03
	LDA Objects_Y,X
	CLC
	ADC Temp_02
	STA $04A3
	LDA Objects_YHi,X
	ADC Temp_03
	STA $04A2
	LDA Objects_Var3,X
	ROL A
	ROL A
	AND #$01
	STA Temp_04
	BNE loc_41_B3F7
	LDA Objects_Var5,X
	BMI loc_41_B459
	LDA Objects_Var7,X
	EOR #$FF
	CLC
	ADC #$01
	SEC
	SBC #$01
	INC Objects_Var7,X
	JMP loc_41_B407
loc_41_B3F7:
	LDA Objects_Var5,X
	AND #$40
	BNE loc_41_B459
	LDA Objects_Var4,X
	CLC
	ADC #$01
	INC Objects_Var4,X
loc_41_B407:
	JSR Obj_ED_Sub5
	LDA Temp_07
	STA Temp_00
	LDA Temp_08
	STA Temp_01
	LDA #$33
	BNE loc_41_B418
; No caller found.
Obj_ED_Sub4:
	LDA #$14
loc_41_B418:
	JSR Obj_ED_Sub3
	LDA Objects_X,X
	CLC
	ADC Temp_07
	STA $04A5
	LDA Objects_XHi,X
	ADC Temp_08
	STA $04A4
	JSR Object_ProbeTile
	JSR Obj_ED_Sub1
	BCC loc_41_B459
	LDY Temp_04
	LDA Objects_Var5,X
	ORA Obj_ED_Data1,Y
	STA Objects_Var5,X
	LDY #$00
	STY Block_ChangeType
	AND #$C0
	CMP #$C0
	BNE loc_41_B459
	LDA #$00
	STA Objects_Var5,X
	STA Objects_Var7,X
	STA Objects_Var4,X
	INC Objects_Var3,X
	DEC Objects_Var6,X
loc_41_B459:
	LDA Block_ChangeType
	CMP #$B3
	BNE loc_41_B47D
	LDA $04A3
	CLC
	ADC #$10
	STA $04A3
	LDA $04A2
	ADC #$00
	STA $04A2
	JSR Object_ProbeTile
	CMP #$4E
	BEQ loc_41_B47D
	LDA #$94
	STA Block_ChangeType
loc_41_B47D:
	LDA Objects_Var3,X
	EOR #$80
	STA Objects_Var3,X
	RTS
Obj_ED_Sub5:
	PHA
	ASL A
	ASL A
	ASL A
	ASL A
	STA Temp_07
	PLA
	CMP #$80
	ROR A
	CMP #$80
	ROR A
	CMP #$80
	ROR A
	CMP #$80
	ROR A
	STA Temp_08
	RTS
Obj_ED_Main_Table_04:
	LDA #$00
	STA Temp_00
	STA Temp_01
	STA Temp_02
	STA Temp_03
	LDA #$15
	JSR Obj_ED_Sub3
	LDA #$02
	STA Objects_Var2,X
	RTS
Obj_ED_Main_Table_05:
	JSR Obj_ED_Sub6
	BCS loc_41_B4BA
	LDA #$02
	STA Objects_Var2,X
loc_41_B4BA:
	JMP Objects_SharedSub14
Obj_ED_Sub6:
	LDA Objects_X,X
	STA $04A5
	LDA Objects_XHi,X
	STA $04A4
	LDA Objects_Y,X
	STA $04A3
	LDA Objects_YHi,X
	STA $04A2
	JSR Object_ProbeTile
	JMP Obj_ED_Sub2
Obj_EE_Init:
	LDA #$50
	STA Music_Request
	LDA #$30
	STA $7C23,X
	LDA #$80
	STA Objects_Timer,X
	INC $0470,X
	INC Objects_Frame,X
	RTS
Obj_EE_Main:
	JSR Obj_EE_Sub3
	LDA Objects_Frozen
	BNE loc_41_B566
	LDA Objects_State,X
	CMP #$02
	BEQ loc_41_B517
	LDA #$02
	STA Objects_State,X
	LDA #$FF
	STA a:Objects_ScreenX,X
	STA a:Objects_ScreenY,X
	LDA #$00
	STA Objects_XVel,X
	STA Objects_YVel,X
	LDA Objects_Var1,X
	CMP #$04
	BCS loc_41_B517
	JMP loc_41_B686
loc_41_B517:
	JSR Obj_EE_Sub2
	LDA Objects_Var1,X
	JSR JumpTable_Dispatch
Obj_EE_Main_Table:
	.word Obj_EE_Main_Table_00
	.word Obj_EE_Main_Table_01
	.word Obj_EE_Main_Table_02
	.word Obj_EE_Main_Table_03
	.word Obj_EE_Main_Table_04
	.word Obj_EE_Main_Table_05
	.word Obj_EE_Main_Table_06
	.word loc_41_B53C
Obj_EE_Main_Table_06:
	LDA #<Object_WaitPhase
	STA FarCall_Target
	LDA #>Object_WaitPhase
	STA FarCall_Target+1
	LDA #.bank(Object_WaitPhase)
	JMP FarCall_MapA000
loc_41_B53C:
	LDA #<Object_CountdownPhase
	STA FarCall_Target
	LDA #>Object_CountdownPhase
	STA FarCall_Target+1
	LDA #.bank(Object_CountdownPhase)
	JMP FarCall_MapA000
Obj_EE_Main_Table_04:
	LDA #$01
	STA Objects_Frame,X
	LDA #$00
	STA Objects_YVel,X
	LDA #$00
	STA Objects_XVel,X
	LDA $0762,X
	BNE loc_41_B566
	LDA #$E0
	STA Objects_YVel,X
	LDA #$08
	STA Sound_RequestSFX1
	INC Objects_Var1,X
loc_41_B566:
	RTS
Obj_EE_Main_Table_05:
	LDA Objects_YHi,X
	BEQ loc_41_B566
	LDA Objects_Y,X
	CMP #$B0
	BCC loc_41_B566
	LDA World_Current
	CMP #$09
	BEQ loc_41_B580
	LDA Music_RequestB
	ORA #$04
	STA Music_RequestB
loc_41_B580:
	INC Objects_Var1,X
	RTS
Obj_EE_Main_Table_00:
	LDA Objects_Timer,X
	BNE loc_41_B5A7
	LDA #$10
	STA Objects_Timer,X
	LDA Random_Bytes+1
	AND #$3F
	CLC
	ADC a:$0020
	EOR #$FF
	CLC
	ADC #$01
	STA Objects_YVel,X
	JSR Obj_EE_Sub1
	LDA #$01
	STA Objects_Frame,X
	INC Objects_Var1,X
loc_41_B5A7:
	RTS
Obj_EE_Main_Table_01:
	LDA Objects_Timer,X
	BNE loc_41_B5A7
	LDA #$80
	STA Objects_Timer,X
	LDA #$00
	STA Objects_Frame,X
	DEC Objects_Var1,X
	RTS
Obj_EE_Data1:
	.byte $20, $E0
Obj_EE_Sub1:
	LDY Object_Slot
	JSR Object_FindFreeSlot
	LDA #$02
	STA Sound_RequestSFX3
	LDA #$75
	STA Objects_ID,X
	LDA #$02
	STA Objects_State,X
	LDA a:Objects_X,Y
	ROL A
	ROL A
	AND #$01
	TAY
	LDA Obj_EE_Data1,Y
	STA Objects_XVel,X
	LDY Object_Slot
	LDA a:Objects_X,Y
	CLC
	ADC #$08
	STA Objects_X,X
	LDA a:Objects_XHi,Y
	ADC #$00
	STA Objects_XHi,X
	LDA a:Objects_Y,Y
	CLC
	ADC #$0C
	STA Objects_Y,X
	LDA a:Objects_YHi,Y
	ADC #$00
	STA Objects_YHi,X
	LDA #$02
	STA Objects_Var1,X
	STA Objects_Var2,X
	LDA #$01
	STA Objects_SpriteAttr2,X
	LDX Object_Slot
	RTS
Obj_EE_Sub2:
	JSR Object_MoveXY
	LDA Objects_Var1,X
	CMP #$03
	BCC loc_41_B615
	RTS
loc_41_B615:
	LDA a:Objects_Collision,X
	AND #$04
	BEQ loc_41_B654
	LDA Objects_Var5,X
	BNE loc_41_B64E
	LDA Player_InAir
	BNE loc_41_B639
	INC Player_InAir
	LDA #$20
	STA $7C21
	LDA #$F0
	STA Player_YVel
	DEC Player_Y
	LDY Player_Y
	INY
	BNE loc_41_B639
	DEC Player_YHi
loc_41_B639:
	LDA #$0C
	STA $7C20
	LDA Sound_RequestSFX
	ORA #$08
	STA Sound_RequestSFX
	LDA #$00
	STA Objects_Frame,X
	INC Objects_Var5,X
loc_41_B64E:
	JSR Object_LandOnFloor
	JMP loc_41_B659
loc_41_B654:
	LDA #$00
	STA Objects_Var5,X
loc_41_B659:
	LDA $0762,X
	BNE loc_41_B6B0
	JSR Object_PlayerInteract
	LDA $0788,X
	BEQ loc_41_B6B0
	LDA Player_YVel
	BMI loc_41_B6B0
	LDA #$04
	STA Sound_RequestSFX1
	INC Objects_Var6,X
	LDA Objects_Var6,X
	CLC
	ADC #$08
	JSR ScorePopup_Spawn
	LDA #$D0
	STA Player_YVel
	LDA Objects_Var6,X
	CMP #$03
	BCC loc_41_B6A2
loc_41_B686:
	LDA #$04
	STA Objects_Var1,X
	LDA #<Objects_SharedSub100
	STA FarCall_Target
	LDA #>Objects_SharedSub100
	STA FarCall_Target+1
	LDA #.bank(Objects_SharedSub100)
	JSR FarCall_MapA000
	LDA #$01
	STA $05D3
	LDA #$80
	STA $0762,X
	RTS
loc_41_B6A2:
	LDA #$FF
	STA $0762,X
	LDA #$02
	STA Objects_Var1,X
	LDA #$40
	STA Objects_Timer,X
loc_41_B6B0:
	RTS
Obj_EE_Data2:
	.byte $40, $C0
Obj_EE_Main_Table_02:
	LDA Objects_Timer,X
	BNE loc_41_B6CF
	LDA Objects_X,X
	ROL A
	ROL A
	AND #$01
	TAY
	LDA Obj_EE_Data2,Y
	STA Objects_XVel,X
	LDA #$B0
	STA Objects_YVel,X
	INC Objects_Var1,X
	LDA #$01
	STA Objects_Frame,X
loc_41_B6CF:
	RTS
Obj_EE_Main_Table_03:
	LDA Objects_X,X
	CMP #$08
	BCS loc_41_B6DE
	LDA #$08
	STA Objects_X,X
	LDA #$00
	STA Objects_XVel,X
loc_41_B6DE:
	CMP #$E0
	BCC loc_41_B6EA
	LDA #$E0
	STA Objects_X,X
	LDA #$00
	STA Objects_XVel,X
loc_41_B6EA:
	LDA a:Objects_Collision,X
	AND #$04
	BEQ loc_41_B6F9
	LDA #$00
	STA Objects_Var1,X
	STA Objects_XVel,X
	STA Objects_YVel,X
loc_41_B6F9:
	RTS
Obj_EE_Sub3:
	LDA Objects_X,X
	AND #$80
	EOR #$80
	LSR A
	STA Objects_SpriteAttr,X
	LDA Objects_X,X
	PHA
	CLC
	ADC #$10
	STA Objects_X,X
	LDA Objects_XHi,X
	PHA
	ADC #$00
	STA Objects_XHi,X
	LDA Objects_Y,X
	PHA
	CLC
	ADC #$10
	STA Objects_Y,X
	LDA Objects_YHi,X
	PHA
	ADC #$00
	STA Objects_YHi,X
	LDA Objects_Frame,X
	ASL A
	CLC
	ADC #$7D
	PHA
	JSR Object_CalcOffscreenH
	JSR Object_CalcOffscreenV
	JSR Object_DrawPrepare
	PLA
	TAX
	TYA
	CLC
	ADC #$10
	TAY
	JSR Object_DrawSpritePair
	LDX Object_Slot
	PLA
	STA Objects_YHi,X
	PLA
	STA Objects_Y,X
	PLA
	STA Objects_XHi,X
	PLA
	STA Objects_X,X
	LDY #$02
	JSR Objects_SharedSub21
	JSR Object_CalcOffscreenV
	JSR Object_DrawByFrame
	LDA Objects_SpriteAttr,X
	AND #$40
	BEQ loc_41_B78E
	LDY Objects_SpriteOffset,X
	LDA Sprite_RAM+9,Y
	PHA
	LDA Sprite_RAM+17,Y
	STA Sprite_RAM+9,Y
	PLA
	STA Sprite_RAM+17,Y
	LDA Sprite_RAM+13,Y
	PHA
	LDA Sprite_RAM+21,Y
	STA Sprite_RAM+13,Y
	PLA
	STA Sprite_RAM+21,Y
	LDA Sprite_RAM+3,Y
	CLC
	ADC #$10
	STA Sprite_RAM+3,Y
	LDA Sprite_RAM+7,Y
	CLC
	ADC #$10
	STA Sprite_RAM+7,Y
loc_41_B78E:
	RTS
Obj_EF_Init:
	INC $0470,X
	LDA #$40
	STA $7C23,X
	RTS
Obj_EF_Main:
	JSR Object_PlayerDistX
	LDA Objects_SharedData90,Y
	STA Objects_SpriteAttr,X
	JSR Obj_EF_Sub6
	LDA Objects_Frozen
	BNE loc_41_B78E
	JSR Obj_EF_Sub7
	LDA Objects_State,X
	CMP #$02
	BEQ loc_41_B7CE
	LDA #$02
	STA Objects_State,X
	LDA #$FF
	STA a:Objects_ScreenX,X
	STA a:Objects_ScreenY,X
	LDA #$00
	STA Objects_XVel,X
	STA Objects_YVel,X
	LDA Objects_Var1,X
	CMP #$04
	BCS loc_41_B7CE
	JMP loc_41_B9C3
loc_41_B7CE:
	LDA Objects_Var1,X
	JSR JumpTable_Dispatch
Obj_EF_Main_Table:
	.word Obj_EF_Main_Table_00
	.word Obj_EF_Main_Table_01
	.word Obj_EF_Main_Table_02
	.word Obj_EF_Main_Table_03
	.word Obj_EF_Main_Table_04
	.word Obj_EF_Main_Table_05
Obj_EF_Main_Table_00:
	LDA Objects_Timer,X
	BNE loc_41_B7E9
	LDA #$80
	STA Objects_Timer,X
loc_41_B7E9:
	CMP #$40
	BCS loc_41_B807
	AND #$08
	LSR A
	LSR A
	LSR A
	STA Objects_Frame,X
	BEQ loc_41_B806
	LDA Objects_Timer,X
	AND #$07
	BNE loc_41_B806
	LDA #$20
	STA Sound_RequestSFX1
	JSR Obj_EF_Sub4
loc_41_B806:
	RTS
loc_41_B807:
	LDY #$02
	JMP Obj_EF_Sub5
Obj_EF_Main_Table_01:
	LDA Objects_Timer,X
	BEQ loc_41_B867
	CMP #$20
	BCS loc_41_B861
	LDA #$00
	STA Objects_Frame,X
	STA $0762,X
Obj_EF_Sub1:
	JSR Obj_EF_Sub2
	LDA #$23
	STA Objects_SpriteAttr2,X
	INC Objects_YVel,X
	JSR Object_MoveYCapped
	JMP loc_41_B806
Obj_EF_Sub2:
	LDA $04E3
	BNE loc_41_B840
	LDA #$04
	STA Sound_RequestSFX3
	LDY #$00
	JSR Obj_EF_Sub3
	INY
	JSR Obj_EF_Sub3
loc_41_B840:
	LDA Objects_X,X
	STA ExtraObj_X
	CLC
	ADC #$10
	STA ExtraObj_X+1
	RTS
Obj_EF_Sub3:
	LDA #$98
	STA ExtraObj_Y,Y
	LDA #$01
	STA Objects_Var3+5,Y
	LDA #$16
	STA ExtraObj_ID,Y
	LDA #$17
	STA ExtraObj_Var1,Y
	RTS
loc_41_B861:
	LDA #$02
	STA Objects_Frame,X
	RTS
loc_41_B867:
	LDA #$00
	STA Objects_YVel,X
	INC Objects_Var1,X
	LDA #$C0
	STA Objects_Timer,X
	RTS
Obj_EF_Data1:
	.byte $03, $18
Obj_EF_Sub4:
	LDA Objects_SpriteAttr,X
	AND #$40
	ROL A
	ROL A
	ROL A
	TAY
	LDA Obj_EF_Data1,Y
	STA Temp_00
	JSR ExtraObj_FindSlot
	LDA Objects_X,X
	CLC
	ADC Temp_00
	STA ExtraObj_X,Y
	LDA #$00
	STA Temp_00
	LDA #<Objects_SharedSub80
	STA FarCall_Target
	LDA #>Objects_SharedSub80
	STA FarCall_Target+1
	LDA #.bank(Objects_SharedSub80)
	JSR FarCall_MapA000
	LDA ExtraObj_YVel,Y
	ASL A
	STA ExtraObj_YVel,Y
	LDA ExtraObj_XVel,Y
	ASL A
	STA ExtraObj_XVel,Y
	RTS
Obj_EF_Data2:
	.byte $E8, $18, $FC, $04
Obj_EF_Main_Table_02:
	LDA Objects_Timer,X
	BEQ loc_41_B8D4
	JSR Obj_EF_Sub2
	LDY #$00
	JSR Obj_EF_Sub5
	RTS
Obj_EF_Sub5:
	JSR Object_OffsetFromPlayerX
	LDA Temp_0E
	CLC
	ADC #$02
	BPL loc_41_B8CB
	INY
loc_41_B8CB:
	LDA Obj_EF_Data2,Y
	STA Objects_XVel,X
	JSR Object_MoveX
	RTS
loc_41_B8D4:
	LDA #$08
	STA Sound_RequestSFX3
	LDA #$90
	STA Objects_YVel,X
	LDA #$00
	STA Objects_XVel,X
	INC Objects_Var1,X
	RTS
Obj_EF_Main_Table_03:
	JSR Object_MoveXY
	LDA a:Objects_Collision,X
	AND #$04
	BEQ loc_41_B8FA
	JSR Object_LandOnFloor
	LDA #$00
	STA Objects_Var1,X
	LDA #$40
	STA Objects_Timer,X
loc_41_B8FA:
	RTS
Obj_EF_Sub6:
	JSR Object_DrawPrepare
	JSR Object_DrawSpritePair
	TYA
	CLC
	ADC #$08
	TAY
	LDA Temp_01
	CLC
	ADC #$10
	STA Temp_01
	LDX #$8B
	JSR Object_DrawSpritePair
	TYA
	CLC
	ADC #$08
	TAY
	LDA Temp_00
	CLC
	ADC #$10
	STA Temp_00
	LDA Frame_Counter
	AND #$08
	BNE loc_41_B926
	INX
	INX
loc_41_B926:
	INX
	INX
	JSR Object_DrawSpritePair
	LDA Temp_02
	AND #$40
	BEQ loc_41_B95F
	LDA Sprite_RAM+3,Y
	SEC
	SBC #$10
	STA Sprite_RAM+3,Y
	LDA Sprite_RAM+7,Y
	SEC
	SBC #$10
	STA Sprite_RAM+7,Y
	LDA $01F1,Y
	PHA
	LDA $01F9,Y
	STA $01F1,Y
	PLA
	STA $01F9,Y
	LDA $01F5,Y
	PHA
	LDA $01FD,Y
	STA $01F5,Y
	PLA
	STA $01FD,Y
loc_41_B95F:
	JSR Object_FindFreeSlotRandom
	BEQ loc_41_B987
	LDA Temp_00
	STA Sprite_RAM,Y
	LDA #$AD
	STA Sprite_RAM+1,Y
	LDA Temp_02
	ORA Temp_03
	STA Sprite_RAM+2,Y
	CLC
	LDA Temp_02
	AND #$40
	ROL A
	ROL A
	ROL A
	TAX
	LDA Temp_01
	CLC
	ADC Obj_EF_Data3,X
	STA Sprite_RAM+3,Y
loc_41_B987:
	LDX Object_Slot
	RTS
Obj_EF_Data3:
	.byte $F8, $00
Obj_EF_Sub7:
	LDA $0762,X
	BNE loc_41_B9ED
	LDA Objects_Var1,X
	CMP #$04
	BCS loc_41_B9ED
	JSR Object_PlayerInteract
	LDA $0788,X
	BEQ loc_41_B9ED
	LDA Objects_Var1,X
	BNE loc_41_B9EE
	LDA Player_YVel
	BMI loc_41_B9ED
	LDA #$04
	STA Sound_RequestSFX1
	INC Objects_Var6,X
	LDA Objects_Var6,X
	CLC
	ADC #$08
	JSR ScorePopup_Spawn
	LDA #$D0
	STA Player_YVel
	LDA Objects_Var6,X
	CMP #$03
	BCC loc_41_B9DF
loc_41_B9C3:
	LDA #$04
	STA Objects_Var1,X
	LDA #<Objects_SharedSub100
	STA FarCall_Target
	LDA #>Objects_SharedSub100
	STA FarCall_Target+1
	LDA #.bank(Objects_SharedSub100)
	JSR FarCall_MapA000
	LDA #$01
	STA $05D3
	LDA #$80
	STA $0762,X
	RTS
loc_41_B9DF:
	LDA #$FF
	STA $0762,X
	LDA #$01
	STA Objects_Var1,X
	LDA #$40
	STA Objects_Timer,X
loc_41_B9ED:
	RTS
loc_41_B9EE:
	JMP Player_Hurt
Obj_EF_Main_Table_04:
	LDA #$02
	STA Objects_Frame,X
	LDA #$00
	STA Objects_YVel,X
	LDA #$00
	STA Objects_XVel,X
	LDA $0762,X
	BNE loc_41_BA0F
	LDA #$03
	STA Objects_Frame,X
	INC Objects_Var1,X
	LDA #$20
	STA Objects_Timer,X
loc_41_BA0F:
	RTS
Obj_EF_Main_Table_05:
	JSR Obj_EF_Sub1
	LDA Objects_Timer,X
	BNE loc_41_BA0F
	JMP Object_Delete
Obj_F0_Init:
	LDA #<Obj_F0_Sub2
	STA FarCall_Target
	LDA #>Obj_F0_Sub2
	STA FarCall_Target+1
	LDA #.bank(Obj_F0_Sub2)
	JMP FarCall_MapA000
Obj_F0_Main:
	LDA #<Obj_F0_Sub3
	STA FarCall_Target
	LDA #>Obj_F0_Sub3
	STA FarCall_Target+1
	LDA #.bank(Obj_F0_Sub3)
	JMP FarCall_MapA000
; A far-call stub like Obj_F0's (to bank 42); no caller found yet.
ObjGroup41_AttrFarStub:
	LDA #<ObjGroup41_AttrRoutine
	STA FarCall_Target
	LDA #>ObjGroup41_AttrRoutine
	STA FarCall_Target+1
	LDA #.bank(ObjGroup41_AttrRoutine)
	JMP FarCall_MapA000
Obj_F0_Sub1:
	LDA Objects_Y,X
	PHA
	CLC
	ADC Temp_00
	STA Objects_Y,X
	LDA Objects_YHi,X
	PHA
	ADC #$00
	STA Objects_YHi,X
	JSR Object_CalcOffscreenH
	JSR Object_CalcOffscreenV
	JSR Object_DrawPrepare
	LDX Object_Slot
	PLA
	STA Objects_YHi,X
	PLA
	STA Objects_Y,X
	LDA Temp_0C
	ASL A
	CLC
	ADC #$91
	STA Temp_05
	TAX
	LDA Temp_08
	STA Temp_03
	LDY Temp_0A
	JSR Object_DrawSpritePair
	LSR Temp_04
	TYA
	CLC
	ADC #$08
	TAY
	LDA Temp_0D
	ASL A
	CLC
	ADC #$91
	STA Temp_05
	TAX
	LDA #$10
	CLC
	ADC Temp_00
	STA Temp_00
	LDA Temp_09
	STA Temp_03
	LDY Temp_0B
	JSR Object_DrawSpritePair
	LDX Object_Slot
	LDA Player_YVel
	BPL loc_41_BA9D
	JSR Object_HitTestPlayer
loc_41_BA9D:
	RTS
Obj_F1_Data1:
	.byte $70, $90
Obj_F1_Main:
	JSR Object_DeleteIfOffscreen
	JSR Object_DrawByFrame
	JSR Object_HitTestPlayer
	LDA Objects_Var2,X
	BEQ loc_41_BAFD
	LDA Objects_Timer,X
	BNE loc_41_BB06
	LDA Objects_Frame,X
	CMP #$01
	BNE loc_41_BAEF
	LDA #$20
	STA Objects_Timer,X
	LDA Objects_SpriteAttr,X
	AND #$40
	ROL A
	ROL A
	ROL A
	TAY
	LDA Obj_F1_Data1,Y
	STA Player_XVel
	LDA #$BA
	STA Player_YVel
	STA a:Player_InAir
	LDA #$08
	STA Sound_RequestSFX3
	LDA Scroll_Y
	CMP #$EF
	BNE loc_41_BAE0
	DEC Scroll_Y
loc_41_BAE0:
	LDA #$01
	STA $05E0
	LDA #$00
	STA $0544
	INC Objects_Frame,X
	BNE loc_41_BB06
loc_41_BAEF:
	LDA #$00
	STA Objects_Frame,X
	STA Objects_Var2,X
	LDA #$40
	STA Objects_Timer,X
	BNE loc_41_BB06
loc_41_BAFD:
	JSR Object_PlayerDistX
	LDA Objects_SharedData90,Y
	STA Objects_SpriteAttr,X
loc_41_BB06:
	RTS
ObjGroup41_AttrWords_11:
	LDA Objects_Timer,X
	BNE loc_41_BB3D
	LDA Objects_Var2,X
	BNE loc_41_BB3D
	INC Objects_Var2,X
	INC Objects_Frame,X
	LDA #$FF
	STA $0544
	LDY #$33
	LDA Player_Power
	BEQ loc_41_BB22
	LDY #$31
loc_41_BB22:
	STY a:$00EE
	LDA Objects_SpriteAttr,X
	STA a:$00EF
	LDA Objects_Y,X
	SEC
	SBC #$08
	STA Player_Y
	LDA Objects_YHi,X
	SBC #$00
	STA Player_YHi
	LDA #$20
	STA Objects_Timer,X
loc_41_BB3D:
	RTS
Obj_F2_Init:
	LDA #$0A
	STA $7C23,X
	INC $0470,X
	RTS
Obj_F2_Main:
	LDA #<Obj_F2_Sub1
	STA FarCall_Target
	LDA #>Obj_F2_Sub1
	STA FarCall_Target+1
	LDA #.bank(Obj_F2_Sub1)
	JMP FarCall_MapA000
Obj_F3_Init:
	LDA #$F9
	STA CHRBank_Regs+4
	INC $0470,X
	TXA
	AND #$01
	STA Objects_Var6,X
	RTS
Obj_F3_Main:
	LDA Objects_Var1,X
	CMP #$02
	BCC loc_41_BB6C
	JSR Obj_F3_Sub3
loc_41_BB6C:
	LDA Objects_Frozen
	BNE loc_41_BB8B
	LDA Objects_Var1,X
	JSR JumpTable_Dispatch
Obj_F3_Main_Table:
	.word Obj_F3_Main_Table_00
	.word Obj_F3_Main_Table_01
	.word loc_41_BD41
	.word loc_41_BD4D
	.word Obj_F3_Main_Table_04
	.word Obj_F3_Main_Table_05
	.word Obj_F3_Main_Table_06
	.word Obj_F3_Main_Table_07
	.word loc_41_BD41
	.word loc_41_BD4D
	.word Obj_F3_Main_Table_0A
loc_41_BB8B:
	RTS
Obj_F3_Data1:
	.byte $40, $E0
Obj_F3_Data2:
	.byte $00, $FF
Obj_F3_Data3:
	.byte $00, $10, $F0, $20, $E0, $30, $D0, $40, $C0, $50, $B0, $60, $A0
Obj_F3_Data4:
	.byte $00, $00, $FF, $00, $FF, $00, $FF, $00, $FF, $00, $FF, $00, $FF
Obj_F3_Main_Table_00:
	LDA Objects_Timer,X
	BNE loc_41_BBBE
	LDA Objects_Var6,X
	EOR #$01
	STA Objects_Var6,X
	LDA #$FF
	STA Objects_Var3,X
	INC Objects_Var1,X
loc_41_BBBE:
	RTS
Obj_F3_Main_Table_01:
	LDY Objects_Var6,X
	LDA Player_X
	CLC
	ADC Obj_F3_Data1,Y
	AND #$F0
	STA $04A5
	LDA Player_XHi
	ADC Obj_F3_Data2,Y
	STA $04A4
	LDA Objects_Var3,X
	CLC
	ADC #$01
	CMP #$0D
	BCS loc_41_BC21
	STA Objects_Var3,X
	TAY
	LDA Player_Y
	CLC
	ADC Obj_F3_Data3,Y
	AND #$F0
	STA $04A3
	LDA Player_YHi
	ADC Obj_F3_Data4,Y
	STA $04A2
	JSR Obj_F3_Sub2
	BCC loc_41_BC23
	JSR Obj_F3_Sub2
	BCS loc_41_BC23
	JSR Obj_F3_Sub2
	BCS loc_41_BC23
	LDA $04A5
	STA Objects_X,X
	LDA $04A4
	STA Objects_XHi,X
	LDA $04A3
	CLC
	ADC #$10
	STA Objects_Y,X
	LDA $04A2
	ADC #$00
	STA Objects_YHi,X
	INC Objects_Var1,X
	RTS
loc_41_BC21:
	DEC Objects_Var1,X
loc_41_BC23:
	RTS
Obj_F3_Sub2:
	JSR Object_ProbeTile
	JSR Objects_SharedSub95
	PHP
	LDA $04A3
	SEC
	SBC #$10
	STA $04A3
	LDA $04A2
	SBC #$00
	STA $04A2
	PLP
	RTS
Obj_F3_Sub3:
	JSR Object_CalcOffscreenH
	JSR Object_CalcOffscreenV
	JSR Object_DrawPrepare
	TYA
	CLC
	ADC #$08
	TAY
	JSR Objects_SharedSub18
	LDX Object_Slot
	LDA Objects_Frame,X
	CMP #$02
	BNE loc_41_BC61
	LDA Objects_Var5,X
	ASL A
	ASL A
	TAX
	JSR Obj_F3_Sub4
loc_41_BC61:
	LDX Object_Slot
	RTS
Obj_F3_Sub4:
	LDA #$00
	STA Temp_04
	JSR Obj_F3_Sub5
	INX
	INX
	LDA #$04
	STA Temp_04
Obj_F3_Sub5:
	LDA Obj_F3_Data5,X
	STA Temp_00
	LDA Obj_F3_Data6,X
	STA Temp_01
	LDA Obj_F3_Data7,X
	STA Temp_02
	LDA Obj_F3_Data8,X
	STA Temp_03
	TXA
	PHA
	JSR Obj_F3_Sub6
	PLA
	TAX
	RTS
Obj_F3_Data5:
	.byte $F8
Obj_F3_Data6:
	.byte $FF, $10, $00, $F6, $FF, $12, $00, $F7, $FF, $10, $00, $F4, $FF, $08, $00, $F1
	.byte $FF, $04, $00, $EF, $FF, $FC, $FF
Obj_F3_Data7:
	.byte $08
Obj_F3_Data8:
	.byte $00, $08, $00, $06, $00, $04, $00, $FF, $FF, $FE, $FF, $FE, $FF, $FB, $FF, $FD
	.byte $FF, $F9, $FF, $06, $00, $06, $00
Obj_F3_Sub6:
	LDX Object_Slot
	LDA Objects_SpriteAttr,X
	AND #$40
	BEQ loc_41_BCD3
	LDA #$08
	SEC
	SBC Temp_00
	STA Temp_00
	LDA #$00
	SBC Temp_01
	STA Temp_01
loc_41_BCD3:
	LDA Objects_X,X
	CLC
	ADC Temp_00
	STA Temp_09
	LDA Objects_XHi,X
	ADC Temp_01
	STA Temp_0A
	LDA Objects_Y,X
	CLC
	ADC Temp_02
	STA Temp_0B
	LDA Objects_YHi,X
	ADC Temp_03
	STA Temp_0C
	LDY #$F8
	LDA Temp_09
	CMP Scroll_X
	LDA Temp_0A
	SBC Scroll_XHi
	BNE loc_41_BD18
	LDA Temp_0B
	CLC
	ADC #$10
	PHA
	LDA Temp_0C
	ADC #$00
	STA Temp_0D
	PLA
	CMP Camera_Y
	LDA Temp_0D
	SBC $0535
	STA Temp_0D
	BNE loc_41_BD18
	LDA Temp_0B
	SEC
	SBC Scroll_Y
	TAY
loc_41_BD18:
	STY Temp_0B
	LDA Objects_SpriteOffset,X
	CLC
	ADC Temp_04
	TAY
	LDA Temp_0B
	STA Sprite_RAM,Y
	LDA #$8D
	STA Sprite_RAM+1,Y
	LDA Temp_04
	ASL A
	ASL A
	ASL A
	ASL A
	ORA #$01
	STA Sprite_RAM+2,Y
	LDA Temp_09
	SEC
	SBC Scroll_X
	STA Sprite_RAM+3,Y
	LDX Object_Slot
	RTS
loc_41_BD41:
	LDA #$00
	STA Objects_Frame,X
	LDA #$D0
	STA Objects_YVel,X
	INC Objects_Var1,X
	RTS
loc_41_BD4D:
	LDA Objects_YHi,X
	CMP #$02
	BCS loc_41_BD60
	JSR Object_MoveXY
	LDA a:Objects_Collision,X
	AND #$04
	BEQ loc_41_BD67
	JSR Object_LandOnFloor
loc_41_BD60:
	LDA #$10
	STA Objects_Timer,X
	INC Objects_Var1,X
loc_41_BD67:
	RTS
Obj_F3_Main_Table_04:
	LDA Objects_Timer,X
	PHA
	AND #$07
	BNE loc_41_BD73
	INC Objects_Frame,X
loc_41_BD73:
	PLA
	BNE loc_41_BD7D
	LDA #$03
	STA Objects_Timer,X
	INC Objects_Var1,X
loc_41_BD7D:
	RTS
Obj_F3_Main_Table_05:
	JSR Object_PlayerInteract
	JSR Object_PlayerDistX
	LDA Objects_SharedData90,Y
	STA Objects_SpriteAttr,X
	LDA Objects_Timer,X
	BNE loc_41_BDB2
	LDA #$03
	STA Objects_Timer,X
	INC Objects_Var5,X
	LDA Objects_Var5,X
	CMP #$05
	BCC loc_41_BDB2
	LDA #<Obj_F3_Sub1
	STA FarCall_Target
	LDA #>Obj_F3_Sub1
	STA FarCall_Target+1
	LDA #.bank(Obj_F3_Sub1)
	JSR FarCall_MapA000
	LDA #$1F
	STA Objects_Timer,X
	INC Objects_Var1,X
loc_41_BDB2:
	RTS
Obj_F3_Main_Table_06:
	JSR Object_PlayerInteract
	LDA Objects_Timer,X
	BNE loc_41_BDB2
	LDA #$00
	STA Objects_Var5,X
	LDA #$10
	STA Objects_Timer,X
	INC Objects_Var1,X
	RTS
Obj_F3_Main_Table_07:
	LDA Objects_Timer,X
	PHA
	AND #$07
	BNE loc_41_BDD3
	DEC Objects_Frame,X
loc_41_BDD3:
	PLA
	BNE loc_41_BDDD
	LDA #$03
	STA Objects_Timer,X
	INC Objects_Var1,X
loc_41_BDDD:
	RTS
Obj_F3_Main_Table_0A:
	LDA #$00
	STA Objects_Var1,X
	RTS
Obj_F4_Init:
	LDA $7C2A
	CMP #$FF
	BNE loc_41_BDF7
	LDA #$01
	STA $03FC
	LDA #$80
	STA Music_RequestB
	JMP Object_Delete
loc_41_BDF7:
	RTS
Warp_Destinations:
	.byte $04
Warp_SetDestination_Data1:
	.byte $0F
Warp_SetDestination_Data2:
	.byte $B5
Warp_SetDestination_Data3:
	.byte $B9
Warp_SetDestination_Data4:
	.byte $C7
Warp_SetDestination_Data5:
	.byte $20
Warp_SetDestination_Data6:
	.byte $84, $00, $02, $F3, $AE, $D6, $C7, $60, $88, $00, $05, $57, $AD, $81, $CD, $60
	.byte $20, $00, $02, $81, $B8, $3F, $CF, $60, $80, $00, $09, $69, $B2, $F2, $D1, $50
	.byte $80, $00, $03, $22, $B6, $30, $D7, $50, $10, $00, $02, $FE, $BD, $60, $D9, $50
	.byte $80, $00, $0F, $11, $AB, $95, $DD, $20, $8B, $00, $0F, $5B, $B9, $4F, $DF, $60
	.byte $70, $00, $0F, $5B, $B9, $4F, $DF, $50, $70, $00
Obj_F4_Main:
	LDA Player_Y
	SEC
	SBC Objects_Y,X
	AND #$80
	LSR A
	LSR A
	STA Temp_00
	LDA Player_X
	AND #$C0
	LSR A
	LSR A
	LSR A
	ORA Temp_00
	TAY
	JSR Warp_SetDestination
	RTS
; Y = record: the next area (tileset, layout, objects) and two per-screen values from the table at $BDF8.
Warp_SetDestination:
	LDA Warp_Destinations,Y
	STA Level_NextTileset
	LDA Warp_SetDestination_Data1,Y
	STA Level_NextLayout
	LDA Warp_SetDestination_Data2,Y
	STA Level_NextLayout+1
	LDA Warp_SetDestination_Data3,Y
	STA Level_NextObjects
	LDA Warp_SetDestination_Data4,Y
	STA Level_NextObjects+1
	TXA
	PHA
	LDX Scroll_XHi
	LDA Warp_SetDestination_Data5,Y
	STA $03DC,X
	LDA Warp_SetDestination_Data6,Y
	STA $03EC,X
	PLA
	TAX
	RTS
Objects_SharedSub96:
	LDA #$03
	STA $0560
	LDA #$00
	STA $06D5
	LDY Temp_00
	LDA BitMask,Y
	STA Temp_00
	LDA $7C2A
	ORA Temp_00
	STA $7C2A
	LDY #$40
	CMP #$FF
	BNE loc_41_BEB3
	LDY #$48
loc_41_BEB3:
	JSR Warp_SetDestination
loc_41_BEB6:
	RTS
Obj_F5_Init:
	LDA #<Obj_F5_Sub3
	STA FarCall_Target
	LDA #>Obj_F5_Sub3
	STA FarCall_Target+1
	LDA #.bank(Obj_F5_Sub3)
	JMP FarCall_MapA000
Obj_F5_Main:
	LDA #$FA
	STA CHRBank_Regs+5
	LDA Objects_Var1,X
	CMP #$FF
	BEQ loc_41_BEB6
	LDA #<Obj_F5_Sub4
	STA FarCall_Target
	LDA #>Obj_F5_Sub4
	STA FarCall_Target+1
	LDA #.bank(Obj_F5_Sub4)
	JMP FarCall_MapA000
Obj_F5_Data2:
	.byte $00, $0C, $18, $24
Obj_F5_Data3:
	.byte $00, $03
Obj_F5_Data4:
	.byte $09, $0F
Obj_F5_Sub2:
	LDA $0762,X
	AND #$03
	STA Temp_08
	LDA Objects_X,X
	PHA
	SEC
	SBC #$08
	STA Objects_X,X
	LDA Objects_XHi,X
	PHA
	SBC #$00
	STA Objects_XHi,X
	JSR Object_CalcOffscreenH
	JSR Object_CalcOffscreenV
	JSR Object_DrawPrepare
	LDX Object_Slot
	LDA Objects_SpriteAttr,X
	AND #$40
	ASL A
	ROL A
	ROL A
	TAX
	LDA Obj_F5_Data3,X
	STA Temp_0C
	LDA Obj_F5_Data4,X
	STA Temp_0D
	LDX Object_Slot
	LDA Objects_Frame,X
	TAX
	LDA Obj_F5_Data2,X
	CLC
	ADC Temp_0C
	CLC
	ADC #$B1
	TAX
	LDA #$01
	STA Temp_0B
	LDA #$01
	STA Temp_0A
loc_41_BF30:
	LDA Temp_04
	LSR A
	BCS loc_41_BF91
	LDA Temp_07
	ASL A
	STA Temp_09
	LDA Temp_00
	BCS loc_41_BF41
	STA Sprite_RAM,Y
loc_41_BF41:
	BIT Temp_09
	BMI loc_41_BF48
	STA Sprite_RAM+4,Y
loc_41_BF48:
	BVS loc_41_BF4D
	STA Sprite_RAM+8,Y
loc_41_BF4D:
	LDA Temp_01
	STA Sprite_RAM+3,Y
	CLC
	ADC #$08
	STA Sprite_RAM+7,Y
	CLC
	ADC #$08
	STA Sprite_RAM+11,Y
	LDA ObjGroup41_SpriteTiles,X
	STA Sprite_RAM+1,Y
	LDA Obj_F5_Data1,X
	STA Sprite_RAM+5,Y
	LDA Objects_SharedData89,X
	STA Sprite_RAM+9,Y
	LDA Temp_08
	ORA Temp_02
	ORA Temp_03
	STA Sprite_RAM+2,Y
	STA Sprite_RAM+6,Y
	STA Sprite_RAM+10,Y
	BIT Temp_02
	BVC loc_41_BF91
	LDA Sprite_RAM+1,Y
	PHA
	LDA Sprite_RAM+9,Y
	STA Sprite_RAM+1,Y
	PLA
	STA Sprite_RAM+9,Y
loc_41_BF91:
	LDA Temp_00
	CLC
	ADC #$10
	STA Temp_00
	TYA
	CLC
	ADC #$0C
	TAY
	TXA
	CLC
	ADC #$06
	TAX
	DEC Temp_0A
	BPL loc_41_BF30
	LDA Temp_0B
	BEQ loc_41_BFCC
	LDA Temp_00
	SEC
	SBC #$20
	STA Temp_00
	LDA Temp_01
	CLC
	ADC #$18
	STA Temp_01
	ASL Temp_07
	ASL Temp_07
	ASL Temp_07
	LDA #$01
	STA Temp_0A
	TXA
	SEC
	SBC Temp_0D
	TAX
	DEC Temp_0B
	JMP loc_41_BF30
loc_41_BFCC:
	LDX Object_Slot
	PLA
	STA Objects_XHi,X
	PLA
	STA Objects_X,X
	RTS
Obj_F6_Main:
	LDA #<Obj_F6_Sub1
	STA FarCall_Target
	LDA #>Obj_F6_Sub1
	STA FarCall_Target+1
	LDA #.bank(Obj_F6_Sub1)
	JMP FarCall_MapA000
Obj_F7_Init:
	LDA #<Obj_F7_Sub1
	STA FarCall_Target
	LDA #>Obj_F7_Sub1
	STA FarCall_Target+1
	LDA #.bank(Obj_F7_Sub1)
	JMP FarCall_MapA000
Obj_F7_Main:
	LDA #<Obj_F7_Sub2
	STA FarCall_Target
	LDA #>Obj_F7_Sub2
	STA FarCall_Target+1
	LDA #.bank(Obj_F7_Sub2)
	JMP FarCall_MapA000
	.byte $FF, $FF, $FF, $FF
