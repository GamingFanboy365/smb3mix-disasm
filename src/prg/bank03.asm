; Bank 3 ($03), mapped at $A000-$BFFF
; ROM file offset $06010

.segment "PRG03"

ObjGroup3_Init:
	.word Obj_48_Init
	.word Obj_49_Init
	.word Obj_4A_Init
	.word Obj_4B_Init
	.word Obj_4B_Init
	.word Object_DoNothing
	.word Obj_4E_Init
	.word Object_DoNothing
	.word Obj_50_Init
	.word Object_DoNothing
	.word Obj_52_Init
	.word Obj_53_Init
	.word Obj_54_Init
	.word Obj_55_Init
	.word Obj_56_Init
	.word Obj_57_Init
	.word Obj_58_Init
	.word Obj_49_Init
	.word Obj_5A_Init
	.word Obj_5B_Init
	.word Obj_5B_Init
	.word Obj_5D_Init
	.word Obj_5D_Init
	.word Obj_5D_Init
	.word Object_DoNothing
	.word Obj_61_Init
	.word Obj_62_Init
	.word Object_DoNothing
	.word Obj_64_Init
	.word Obj_65_Init
	.word Obj_65_Init
	.word Obj_67_Init
	.word Obj_68_Init
	.word Obj_68_Init
	.word Obj_61_Init
	.word Obj_6B_Init
ObjGroup3_Main:
	.word Obj_48_Main
	.word Obj_49_Main
	.word Obj_4A_Main
	.word Obj_4B_Main
	.word Obj_4B_Main
	.word Object_DoNothing
	.word Obj_4E_Main
	.word Object_DoNothing
	.word Obj_50_Main
	.word Obj_51_Main
	.word Obj_52_Main
	.word Obj_53_Main
	.word Obj_54_Main
	.word Obj_50_Main
	.word Obj_56_Main
	.word Obj_56_Main
	.word Obj_58_Main
	.word Obj_49_Main
	.word Obj_5A_Main
	.word Obj_5B_Main
	.word Obj_5B_Main
	.word Obj_5D_Main
	.word Obj_5D_Main
	.word Obj_5D_Main
	.word Obj_60_Main
	.word Obj_61_Main
	.word Obj_61_Main
	.word Object_DoNothing
	.word Obj_64_Main
	.word Obj_65_Main
	.word Obj_65_Main
	.word Obj_67_Main
	.word Obj_68_Main
	.word Obj_68_Main
	.word Obj_61_Main
	.word Obj_6B_Main
ObjGroup3_AttrWords:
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
	.word Object_DoNothing
	.word Object_DoNothing
	.word Object_DoNothing
	.word Object_DoNothing
	.word $0000
	.word $0000
	.word $0000
	.word $0000
	.word $0000
	.word $0000
	.word Object_DoNothing
	.word Object_DoNothing
	.word Object_DoNothing
	.word Object_DoNothing
	.word Object_DoNothing
	.word Object_DoNothing
	.word Object_DoNothing
	.word Object_DoNothing
	.word $0870
	.word $0871
	.word Object_DoNothing
	.word Object_DoNothing
ObjGroup3_Attr1:
	.byte $11, $12, $11, $37, $37, $00, $17, $11, $13, $11, $13, $11, $13, $13, $21, $21
	.byte $11, $11, $56, $56, $56, $56, $56, $56, $16, $13, $13, $25, $11, $30, $30, $26
	.byte $13, $11, $12, $13
ObjGroup3_Attr2:
	.byte $10, $11, $11, $24, $24, $00, $20, $11, $14, $11, $14, $11, $11, $14, $00, $00
	.byte $11, $11, $21, $21, $21, $21, $21, $21, $12, $11, $11, $11, $11, $00, $00, $00
	.byte $10, $10, $11, $11
ObjGroup3_Attr3:
	.byte $84, $25, $85, $85, $85, $00, $85, $25, $05, $A5, $A5, $A5, $85, $05, $25, $25
	.byte $05, $25, $A5, $A5, $A5, $A5, $A5, $A5, $A5, $25, $25, $25, $05, $85, $85, $A5
	.byte $05, $25, $25, $05
ObjGroup3_CHRBank:
	.byte $00, $0E, $13, $B3, $B3, $00, $00, $0A, $36, $12, $05, $12, $00, $0B, $5A, $5A
	.byte $0E, $0E, $00, $12, $12, $12, $12, $12, $CF, $1A, $1A, $1A, $CF, $00, $00, $9B
	.byte $0B, $0B, $1A, $CF
ObjGroup3_Attr4:
	.byte $01, $09, $00, $05, $05, $00, $05, $05, $01, $00, $00, $12, $00, $01, $27, $27
	.byte $09, $09, $05, $05, $05, $05, $05, $05, $09, $09, $02, $05, $01, $00, $00, $05
	.byte $02, $02, $09, $09
ObjGroup3_Attr5:
	.byte $4E, $C2, $4C, $54, $54, $0A, $00, $0A, $44, $C8, $10, $28, $38, $3C, $AC, $AC
	.byte $BC, $C2, $E4, $E4, $E4, $E4, $E4, $E4, $CC, $CC, $CC, $D2, $DE, $0A, $0A, $B0
	.byte $2C, $32, $CC, $2A
ObjGroup3_SpriteTiles:
	.byte $A1, $A3, $A5, $A7, $A9, $AB, $B1, $B3, $B5, $B7, $91, $93, $9D, $9F, $9D, $9F
	.byte $AB, $AD, $85, $85, $87, $87, $9D, $9F, $81, $81, $83, $83, $8B, $8B, $A9, $A9
	.byte $FF, $FF, $FF, $FF, $95, $97, $99, $9B, $8D, $8D, $75, $75, $95, $97, $91, $93
	.byte $A1, $A1, $81, $83, $85, $87, $89, $89, $91, $93, $91, $93, $B1, $B3, $B5, $B7
	.byte $A7, $B9, $A7, $B9, $9D, $BF, $BB, $BD, $BB, $BD, $BB, $BD, $BD, $BF, $93, $95
	.byte $93, $97, $93, $97, $C1, $C1, $CF, $CD, $C1, $C1, $C5, $C7, $C1, $C1, $CF, $CD
	.byte $C1, $C1, $C5, $C7, $C1, $C1, $CF, $CD, $C1, $C1, $C5, $C7, $D3, $D3, $ED, $ED
	.byte $D9, $D9, $DD, $DD, $71, $71, $E7, $E9, $71, $71, $E9, $E7, $C1, $C1, $C7, $C7
	.byte $C1, $C1, $C5, $C5, $81, $81, $85, $87, $81, $81, $8D, $8F, $89, $89, $91, $93
	.byte $81, $81, $87, $85, $81, $81, $8F, $8D, $89, $89, $93, $91, $71, $71, $AD, $99
	.byte $71, $71, $9D, $9F, $A1, $A1, $A5, $A5, $A7, $A7, $AB, $AB, $81, $83, $87, $89
	.byte $C1, $C5, $C3, $C7, $C9, $CD, $CB, $CF, $D1, $D5, $D3, $E7, $AF, $AF, $99, $9B
	.byte $95, $97, $A1, $A3, $A5, $A7, $A5, $A7, $95, $97, $B9, $BF, $B1, $B1, $B3, $B3
	.byte $B1, $B1, $81, $83, $8D, $A1, $81, $83, $87, $89, $81, $83, $87, $89, $E7, $E9
	.byte $E7, $EF, $E7, $EF, $B1, $B3, $BB, $BD, $B1, $B3, $BB, $BD, $B1, $B3, $BB, $BD
Obj_60_Main:
	LDA #$03
	JMP loc_03_A517
Obj_52_Data1:
	.byte $30, $16, $2A, $2A, $2A, $17, $2A, $36, $27, $30, $07
Obj_52_Init:
	LDA $7956
	STA Objects_Var1,X
	TAY
	LDA Obj_52_Data1,Y
	STA $07CD
	LDA #$30
	STA $07CC
	LDA #$0F
	STA $07CE
	LDA #$06
	STA a:$005E
	LDA #$1F
	STA Objects_Timer,X
	RTS
Obj_52_Data2:
	.byte $00, $81, $82, $03, $80, $81, $82, $83, $00, $81, $02, $03, $00, $01
Obj_52_Main:
	LDA Objects_Timer,X
	BEQ loc_03_A2F4
	CMP #$18
	BNE loc_03_A2F3
	LDA Sound_RequestSFX
	ORA #$80
	STA Sound_RequestSFX
	JSR Obj_52_Sub1
loc_03_A2F3:
	RTS
loc_03_A2F4:
	LDA Objects_Var2,X
	BNE loc_03_A319
	JSR Objects_SharedSub60
	JSR Object_HitTestPlayer1
	BCC loc_03_A311
	LDA #$02
	STA Sound_RequestSFX
	STA $05D3
	INC Objects_Var2,X
	LDA #$D0
	STA Objects_YVel,X
	JSR Obj_52_Sub1
loc_03_A311:
	LDA #$00
	STA Objects_Frame,X
	JMP Object_Draw
loc_03_A319:
	LDA Objects_Timer2,X
	BEQ loc_03_A327
	CMP #$01
	BEQ loc_03_A354
	AND #$0C
	BNE loc_03_A36E
	RTS
loc_03_A327:
	JSR Object_CalcScreenPos
	LDA Objects_ScreenY,X
	CMP #$F0
	BCC loc_03_A341
	LDA #$00
	STA Objects_YVel,X
	LDA Scroll_Y
	CLC
	ADC #$08
	STA Objects_Y,X
	LDA $13
	ADC #$00
	STA Objects_YHi,X
loc_03_A341:
	JSR Object_MoveY
	INC Objects_YVel,X
	BMI loc_03_A36E
	LDA #$70
	STA Objects_Timer2,X
	LDA #$10
	STA Sound_RequestSFX6
	BNE loc_03_A36E
loc_03_A354:
	LDA $7956
	CMP #$0A
	BEQ loc_03_A361
	SEC
	SBC #$01
	JSR Counter_Inc99
loc_03_A361:
	LDX Object_Slot
	JSR Object_Erase
loc_03_A366:
	LDA Music_CurrentB
	BNE loc_03_A366
	JMP Objects_SharedSub74
loc_03_A36E:
	LDA $7956
	TAY
	STA Objects_Frame,X
	LDA #$02
	CPY #$0A
	BNE loc_03_A37D
	LDA #$03
loc_03_A37D:
	STA Objects_SpriteAttr2,X
	LDA Obj_52_Data2,Y
	BPL loc_03_A388
	JMP Object_DrawMirrored
loc_03_A388:
	JMP Object_Draw
Obj_52_Sub1:
	JSR ExtraObj_FindSlot
	LDA #$16
	STA ExtraObj_ID,Y
	LDA Objects_X,X
	STA ExtraObj_X,Y
	LDA Objects_Y,X
	STA ExtraObj_Y,Y
	LDA Objects_YHi,X
	STA Objects_Var3+5,Y
	LDA #$1F
	STA ExtraObj_Var1,Y
	RTS
Obj_53_Init:
	LDA Objects_Y,X
	STA Objects_Var1,X
	LDA Objects_YHi,X
	STA Objects_Var2,X
	RTS
Obj_53_Main:
	LDA Objects_Timer,X
	BEQ loc_03_A3C1
	STA Objects_OffscreenH,X
	LSR A
	BNE loc_03_A3C0
	LDA #$58
	STA Objects_YVel,X
loc_03_A3C0:
	RTS
loc_03_A3C1:
	LDA Objects_Frozen
	BNE loc_03_A40F
	JSR Object_PlayerContact
	LDA Objects_YVel,X
	EOR #$80
	AND #$80
	STA Objects_SpriteAttr,X
	LDA Frame_Counter
	AND #$03
	BNE loc_03_A3E4
	INC Objects_Frame,X
	LDY Objects_Frame,X
	CPY #$03
	BNE loc_03_A3E4
	STA Objects_Frame,X
loc_03_A3E4:
	LDA Objects_YVel,X
	BPL loc_03_A3FC
	LDA Objects_Y,X
	CMP Objects_Var1,X
	LDA Objects_YHi,X
	SBC Objects_Var2,X
	BCS loc_03_A3FC
	LDA Random_Bytes+1,X
	AND #$3F
	ORA #$40
	STA Objects_Timer,X
loc_03_A3FC:
	JSR Object_MoveY
	LDA Objects_YVel,X
	BPL loc_03_A407
	CMP #$91
	BCC loc_03_A40C
loc_03_A407:
	SEC
	SBC #$02
	STA Objects_YVel,X
loc_03_A40C:
	JSR Object_DeleteIfOffscreen
loc_03_A40F:
	JMP Object_DrawMirrored
Obj_6B_Init:
	RTS
Obj_6B_Data1:
	.byte $10, $F0
Objects_SharedSub58:
	LDA Objects_State,X
	CMP #$02
	RTS
Obj_6B_Main:
	JSR Objects_SharedSub58
	BEQ loc_03_A423
	JMP loc_03_A515
loc_03_A423:
	JSR Object_DeleteIfOffscreen
	LDA Objects_Frozen
	BEQ loc_03_A42D
	JMP loc_03_A4B4
loc_03_A42D:
	LDA Objects_Var1,X
	BEQ loc_03_A449
	DEC Objects_Var1,X
	BNE loc_03_A45E
	LDA #$A0
	STA Objects_YVel,X
	LDA #$70
	STA Objects_Timer,X
	JSR Object_PlayerDistX
	LDA Obj_6B_Data1,Y
	STA Objects_XVel,X
	JMP loc_03_A45E
loc_03_A449:
	LDA Objects_Timer,X
	BNE loc_03_A45E
	JSR Object_PlayerDistX
	LDA Temp_0F
	CLC
	ADC #$30
	CMP #$60
	BCS loc_03_A45E
	LDA #$28
	STA Objects_Var1,X
loc_03_A45E:
	JSR Object_MoveX
	JSR Object_MoveY
	LDA Objects_YVel,X
	BMI loc_03_A46E
	CMP #$70
	BCS loc_03_A480
	BCC loc_03_A471
loc_03_A46E:
	JSR Math_Negate
loc_03_A471:
	LSR A
	LSR A
	LDY Objects_YVel,X
	BPL loc_03_A479
	LSR A
	LSR A
loc_03_A479:
	CLC
	ADC #$01
	ADC Objects_YVel,X
	STA Objects_YVel,X
loc_03_A480:
	JSR Object_DetectCollisions
	JSR Object_PlayerInteract
	LDA Objects_Collision,X
	AND #$08
	BEQ loc_03_A490
	LDA #$01
	STA Objects_YVel,X
loc_03_A490:
	LDA Objects_Collision,X
	AND #$04
	BEQ loc_03_A4AB
	LDA Objects_YVel,X
	CMP #$20
	BCC loc_03_A4A4
	LDA Sound_RequestSFX
	ORA #$08
	STA Sound_RequestSFX
loc_03_A4A4:
	JSR Object_LandOnFloor
	LDA #$00
	STA Objects_XVel,X
loc_03_A4AB:
	LDA Objects_Collision,X
	AND #$03
	BEQ loc_03_A4B4
	JSR Object_TurnAround
loc_03_A4B4:
	JSR Object_DrawMirrored
	LDA Sprite_RAM,Y
	SEC
	SBC #$01
	STA Sprite_RAM,Y
	LDA Sprite_RAM+4,Y
	SBC #$01
	STA Sprite_RAM+4,Y
	JSR Object_IsOffscreen
	BNE loc_03_A514
	LDA Objects_YVel,X
	ASL A
	LDA #$02
	BCS loc_03_A4DB
	LDA Objects_Var1,X
	BEQ loc_03_A514
	LSR A
	LSR A
	LSR A
loc_03_A4DB:
	TAX
	LDA Sprite_RAM,Y
	SEC
	SBC Obj_6B_Data2,X
	STA Sprite_RAM,Y
	LDA Sprite_RAM+4,Y
	SEC
	SBC Obj_6B_Data2,X
	STA Sprite_RAM+4,Y
	LDX Object_Slot
	LDA Objects_ScreenY,X
	STA Sprite_RAM+8,Y
	LDA Objects_ScreenX,X
	CLC
	ADC #$04
	STA Sprite_RAM+11,Y
	LDA $055B
	LSR A
	LSR A
	LSR A
	LSR A
	LDA #$03
	BCC loc_03_A50C
	LDA #$43
loc_03_A50C:
	STA Sprite_RAM+10,Y
	LDA #$FF
	STA Sprite_RAM+9,Y
loc_03_A514:
	RTS
loc_03_A515:
	LDA #$04
loc_03_A517:
	STA Temp_0F
	LDA Sound_RequestSFX3
	ORA #$01
	STA Sound_RequestSFX3
	JSR Object_Erase
loc_03_A524:
	JSR Objects_SharedSub59
	DEC Temp_0F
	BPL loc_03_A524
	RTS
Obj_6B_Data2:
	.byte $01, $00, $02, $04, $05, $02
Objects_SharedData60:
	.byte $FC, $FC, $04, $04, $00
Objects_SharedData61:
	.byte $FF, $FF, $00, $00, $00, $00, $08, $00, $08, $04
Objects_SharedData62:
	.byte $C0, $C0, $D0, $D0, $D0
Objects_SharedData63:
	.byte $F8, $08, $F8, $08, $00
Objects_SharedSub59:
	LDY #$07
	JSR ExtraObj_FindSlotBelow
	LDA Objects_Y,X
	STA Temp_00
	LDA Objects_YHi,X
	STA Temp_02
	LDA Objects_X,X
	STA Temp_01
	LDX Temp_0F
	LDA Temp_00
	CLC
	ADC Objects_SharedData60,X
	STA ExtraObj_Y,Y
	LDA Temp_02
	ADC Objects_SharedData61,X
	STA Objects_Var3+5,Y
	LDA Temp_01
	STA ExtraObj_X,Y
	LDA Objects_SharedData62,X
	STA ExtraObj_XVel,Y
	LDA Objects_SharedData63,X
	STA ExtraObj_YVel,Y
	LDA #$13
	CPX #$04
	BNE loc_03_A588
	LDA #$06
loc_03_A588:
	STA ExtraObj_ID,Y
	LDA #$FF
	STA ExtraObj_Var1,Y
	STA $06AC,Y
	LDX Object_Slot
	LDA Objects_ID,X
	CMP #$60
	BEQ loc_03_A5A1
	LDA #$00
	STA $06AC,Y
loc_03_A5A1:
	RTS
Obj_68_Data1:
	.byte $08, $F8
Obj_68_Init:
	JSR Object_PlayerDistX
	LDA Obj_68_Data1,Y
	STA Objects_XVel,X
	LDA #$80
	STA Objects_SpriteAttr,X
	DEC Objects_Y,X
	LDY Objects_Y,X
	INY
	BNE loc_03_A5BA
	DEC Objects_YHi,X
loc_03_A5BA:
	RTS
Obj_68_Main:
	JSR Object_DeleteIfOffscreen
	JSR Obj_68_Sub1
	LDA Objects_Frozen
	BNE loc_03_A627
	JSR Object_PlayerInteract
	LDA Objects_ID,X
	CMP #$70
	BNE loc_03_A5D2
	JMP loc_00_D4E6
loc_03_A5D2:
	LDY #$00
	LDA Frame_Counter
	AND #$08
	BEQ loc_03_A5DB
	INY
loc_03_A5DB:
	TYA
	STA Objects_Frame,X
	JSR Object_MoveX
	LDA #$FF
	STA Objects_YVel,X
	JSR Object_DetectCollisions
	LDA Objects_Collision,X
	AND #$08
	BNE loc_03_A602
	INC Objects_Var4,X
	LDA Objects_Var4,X
	CMP #$02
	BCS loc_03_A613
	JSR Object_TurnAround
	JSR Object_MoveX
	JMP loc_03_A607
loc_03_A602:
	LDA #$00
	STA Objects_Var4,X
loc_03_A607:
	JSR Object_PlayerDistX
	LDA Temp_0F
	CLC
	ADC #$30
	CMP #$60
	BCS loc_03_A627
loc_03_A613:
	LDA #$05
	STA Objects_State,X
	LDA Object_GroupIndex
	ASL A
	TAY
	LDA ObjGroup3_AttrWords,Y
	STA Objects_ID,X
	LDA #$00
	STA Objects_XVel,X
loc_03_A627:
	LDA Objects_Collision,X
	AND #$03
	BEQ loc_03_A630
	JSR Object_TurnAround
loc_03_A630:
	RTS
Obj_68_Sub1:
	JSR Object_FaceMotion
	LDA Objects_Frame,X
	CMP #$02
	BCC loc_03_A643
	LDA Objects_SpriteAttr,X
	AND #$BF
	STA Objects_SpriteAttr,X
loc_03_A643:
	JMP Object_Draw
Obj_54_Init:
	RTS
Obj_54_Main:
	LDA CHRBank_Regs+4
	CMP #$86
	BEQ loc_03_A66C
	CMP #$1F
	BEQ loc_03_A66C
	JSR Objects_SharedSub13
	LDY #$5A
	LDA Level_IsVertical
	BNE loc_03_A669
	LDA Level_TilesetMinus1
	CMP #$0E
	BEQ loc_03_A667
	CMP #$01
	BNE loc_03_A66C
loc_03_A667:
	LDY #$12
loc_03_A669:
	STY CHRBank_Regs+4
loc_03_A66C:
	JSR Object_IsOffscreen
	BNE loc_03_A68D
	JSR Object_Draw
	LDA Objects_Frozen
	BNE loc_03_A690
	LDA Objects_Var4,X
	BNE loc_03_A6A9
	JSR Object_HitTestPlayer1
	LDA $0788,X
	BNE loc_03_A691
	LDA Block_ChangeType
	BNE loc_03_A690
	JSR Obj_54_Sub2
loc_03_A68D:
	JSR Object_Erase
loc_03_A690:
	RTS
loc_03_A691:
	DEC Objects_Var1,X
	BNE loc_03_A699
	INC Objects_Var4,X
	RTS
loc_03_A699:
	LDA Frame_Counter
	AND #$07
	STA Objects_Timer3,X
	LDA $0788,X
	BEQ loc_03_A6A8
	JSR Obj_54_Sub1
loc_03_A6A8:
	RTS
loc_03_A6A9:
	JSR Object_MoveXY
	LDA Objects_Collision,X
	AND #$04
	BEQ loc_03_A6C1
	LDA #$1F
	STA Objects_Timer,X
	LDA #$08
	STA Objects_State,X
	LDA #$01
	STA Sound_RequestSFX3
loc_03_A6C1:
	JSR Object_HitTestPlayer1
	BCC loc_03_A6DB
Obj_54_Sub1:
	LDA Player_YVel
	BMI loc_03_A6DB
	LDA Objects_Y,X
	SEC
	SBC #$1F
	STA Player_Y
	LDA Objects_YHi,X
	SBC #$00
	STA Player_YHi
	LDA #$00
	STA Player_InAir
loc_03_A6DB:
	RTS
Obj_54_Sub2:
	LDA #$0F
	STA Block_ChangeType
	LDA Objects_Y,X
	CLC
	ADC #$01
	STA $0523
	LDA Objects_YHi,X
	ADC #$00
	STA $0522
	LDA Objects_XHi,X
	STA $0520
	LDA Objects_X,X
	STA $0521
	RTS
Obj_55_Data1:
	.byte $08, $F8
Obj_50_Data1:
	.byte $10, $F0
Obj_55_Init:
	JSR Object_PlayerDistX
	LDA Obj_55_Data1,Y
	STA Objects_XVel,X
	RTS
Obj_50_Init:
	JSR Object_PlayerDistX
	LDA Obj_50_Data1,Y
	STA Objects_XVel,X
	INC Objects_Var4,X
	RTS
Obj_50_Main:
	JSR Object_DeleteIfOffscreen
	LDA Objects_Var1,X
	CMP #$02
	BEQ loc_03_A727
	JSR Object_Draw
	LDA Objects_Frozen
	BNE loc_03_A732
	JSR Object_FaceMotion
loc_03_A727:
	LDA Objects_Var1,X
	JSR JumpTable_Dispatch
Obj_50_Main_Table:
	.word Obj_50_Main_Table_00
	.word Obj_50_Main_Table_01
	.word Obj_50_Main_Table_02
loc_03_A732:
	RTS
Obj_50_Main_Table_00:
	JSR Object_MoveXY
	LDA Objects_Var4,X
	BEQ loc_03_A749
	LDA Objects_Timer4,X
	ORA Objects_Var1,X
	BNE loc_03_A749
	INC Objects_Var1,X
	LDA #$60
	STA Objects_Timer,X
loc_03_A749:
	LDA Objects_Collision,X
	AND #$04
	BEQ loc_03_A77A
	LDA #$E0
	STA Objects_YVel,X
	LDY #$00
	LDA Frame_Counter
	AND #$08
	BEQ loc_03_A75C
	INY
loc_03_A75C:
	TYA
	STA Objects_Frame,X
	JSR Object_LandOnFloor
	LDA Objects_Var4,X
	BEQ loc_03_A77A
	INC Objects_Var3,X
	LDA Objects_Var3,X
	AND #$3F
	BNE loc_03_A77A
	JSR Object_PlayerDistX
	LDA Obj_50_Data1,Y
	STA Objects_XVel,X
loc_03_A77A:
	LDA Objects_Collision,X
	AND #$03
	BEQ loc_03_A783
	JSR Object_TurnAround
loc_03_A783:
	JSR Object_PlayerInteract
	BCC loc_03_A7A8
	LDA $0788,X
	BEQ loc_03_A7A8
	LDA $056D
	BEQ loc_03_A795
	JMP loc_03_A83B
loc_03_A795:
	INC Objects_Var1,X
	LDA #$FF
	STA Objects_Timer,X
	LDA #$08
	STA Objects_Timer2,X
	LDA #$D0
	STA Player_YVel
	JMP loc_03_A848
loc_03_A7A8:
	RTS
	.byte $10, $20, $30, $40, $FC, $F8, $F4, $F0
Obj_50_Main_Table_01:
	LDY #$02
	LDA Frame_Counter
	AND #$08
	BEQ loc_03_A7BA
	INY
loc_03_A7BA:
	TYA
	STA Objects_Frame,X
	LDA Objects_Timer,X
	BNE loc_03_A7E2
loc_03_A7C3:
	LDA #$00
	STA Objects_Var3,X
	LDA #$02
	STA Objects_Var1,X
	LDA #$28
	STA Objects_Timer,X
	LDA Sound_RequestSFX
	ORA #$08
	STA Sound_RequestSFX
	INC $79E4,X
	LDA #$10
	STA $7C28
	RTS
loc_03_A7E2:
	CMP #$40
	BCS loc_03_A7E9
	STA $0762,X
loc_03_A7E9:
	JSR Object_MoveXY
	LDA Objects_Collision,X
	AND #$04
	BEQ loc_03_A816
	LDA Objects_XVel,X
	PHP
	BPL loc_03_A7FA
	JSR Math_Negate
loc_03_A7FA:
	LSR A
	PLP
	BPL loc_03_A801
	JSR Math_Negate
loc_03_A801:
	STA Objects_XVel,X
	LDA Objects_YVel,X
	PHA
	JSR Object_LandOnFloor
	PLA
	BMI loc_03_A816
	LSR A
	JSR Math_Negate
	CMP #$FC
	BCS loc_03_A816
	STA Objects_YVel,X
loc_03_A816:
	LDA Objects_Collision,X
	AND #$03
	BEQ loc_03_A826
	LDA Objects_XVel,X
	JSR Math_Negate
	STA Objects_XVel,X
	ASL A
	ROR Objects_XVel,X
loc_03_A826:
	JSR Object_HitTestPlayer1
	BCC loc_03_A83A
	LDA Objects_Timer2,X
	BNE loc_03_A83A
	LDA $056D
	BNE loc_03_A83B
	LDA #$04
	STA Objects_State,X
loc_03_A83A:
	RTS
loc_03_A83B:
	LDA #$D0
	STA Player_YVel
	LDA #$06
	STA Objects_State,X
	LDA #$F0
	STA Objects_YVel,X
loc_03_A848:
	LDA $05D4
	INC $05D4
	JSR Object_AwardPoints
	LDA Sound_RequestSFX1
	ORA #$08
	STA Sound_RequestSFX1
	RTS
Obj_50_Data2:
	.byte $FC, $04, $08, $04, $FC, $F8, $00, $08, $08, $00, $F8, $F8
Obj_50_Data3:
	.byte $F8, $F8, $00, $08, $08, $00, $08, $04, $FC, $F8, $FC, $04
Obj_50_Main_Table_02:
	LDA Objects_Frozen
	BNE loc_03_A878
	INC Objects_Var2,X
loc_03_A878:
	LDA Objects_Timer,X
	BNE loc_03_A880
	JMP Object_Erase
loc_03_A880:
	JSR Obj_50_Sub2
	JSR Object_CalcScreenPos
	LDA #$05
	STA Temp_0F
loc_03_A88A:
	LDA Objects_ScreenY,X
	STA Temp_00
	LDA Objects_ScreenX,X
	CLC
	ADC #$04
	STA Temp_01
	LDA Objects_Var2,X
	LSR A
	PHA
	AND #$03
	STA Temp_02
	LDX Temp_0F
	PLA
	AND #$04
	BEQ loc_03_A8A9
	TXA
	CLC
	ADC #$06
	TAX
loc_03_A8A9:
	LDA Temp_00
	CLC
	ADC Obj_50_Data3,X
	STA Temp_00
	LDA Temp_01
	CLC
	ADC Obj_50_Data2,X
	STA Temp_01
	DEC Temp_02
	BPL loc_03_A8A9
	LDX Object_Slot
	JSR Objects_SharedSub63
	BCS loc_03_A8EA
	LDA Temp_0F
	ASL A
	ASL A
	ADC Objects_SpriteOffset,X
	TAY
	LDA Temp_00
	STA Sprite_RAM,Y
	LDA Temp_01
	STA Sprite_RAM+3,Y
	LDA #$73
	STA Sprite_RAM+1,Y
	LDA Frame_Counter
	LSR A
	LSR A
	CLC
	ADC Object_Slot
	AND #$03
	STA Sprite_RAM+2,Y
	JSR Objects_SharedSub68
loc_03_A8EA:
	DEC Temp_0F
	BPL loc_03_A88A
	JSR Object_IsOffscreen
	BNE loc_03_A955
	JSR Obj_50_Sub1
	LDA #$00
	STA Temp_0C
	INC $0504
	JSR Objects_SharedSub24
	DEC $0504
	BCC loc_03_A955
	LDA Objects_ID,Y
	CMP #$E0
	BEQ loc_03_A913
	LDA ObjBox_ByID,Y
	AND #$80
	BNE loc_03_A955
loc_03_A913:
	LDA $0762,Y
	BNE loc_03_A955
	LDA Sound_RequestSFX1
	ORA #$08
	STA Sound_RequestSFX1
	LDA $7C23,Y
	BEQ loc_03_A932
	SEC
	SBC #$01
	STA $7C23,Y
	LDA #$3C
	STA $0762,Y
	BNE loc_03_A955
loc_03_A932:
	LDA #$06
	STA Objects_State,Y
	LDA #$D0
	STA a:Objects_YVel,Y
	LDA #$00
	STA a:Objects_XVel,Y
	LDA Objects_ID,Y
	CMP #$E0
	BNE loc_03_A94C
	LDA #$04
	BNE loc_03_A952
loc_03_A94C:
	LDA Objects_Var3,X
	INC Objects_Var3,X
loc_03_A952:
	JSR Objects_SharedSub2
loc_03_A955:
	RTS
Obj_50_Sub1:
	LDA Objects_ScreenX,X
	SEC
	SBC #$18
	STA Temp_02
	LDA Objects_ScreenY,X
	SEC
	SBC #$18
	STA Temp_06
	LDA #$40
	STA Temp_03
	STA Temp_07
	RTS
Obj_50_Sub2:
	LDA #<Obj_50_Sub3
	STA FarCall_Target
	LDA #>Obj_50_Sub3
	STA FarCall_Target+1
	LDA #.bank(Obj_50_Sub3)
	JMP FarCall_MapC000
Obj_4A_Main:
	LDY Objects_Timer,X
	BEQ loc_03_A987
	STY $7C21
	DEY
	BNE loc_03_A986
	JSR Objects_SharedSub74
loc_03_A986:
	RTS
loc_03_A987:
	LDA Objects_Var1,X
	BEQ loc_03_A999
	STA $7C21
	JSR Objects_SharedSub1
	BNE loc_03_A998
	LDA #$40
	STA Objects_Timer,X
loc_03_A998:
	RTS
loc_03_A999:
	LDA Objects_Frozen
	BNE loc_03_A9C0
	LDA Objects_YVel,X
	BMI loc_03_A9C0
	JSR Object_HitTestPlayer1
	BCC loc_03_A9C0
	INC Objects_Var1,X
	LDA #$1E
	STA $7C28
	LDA $05D3
	ORA #$01
	STA $05D3
	INC $0740
	LDA Music_RequestB
	ORA #$20
	STA Music_RequestB
loc_03_A9C0:
	JSR Object_Draw
Objects_SharedSub60:
	JSR Object_MoveXY
	LDA Objects_Collision,X
	AND #$04
	BEQ Obj_4A_Init
	JSR Objects_SharedSub3
	LDA Objects_YVel,X
	PHA
	JSR Object_LandOnFloor
	PLA
	LSR A
	LSR A
	JSR Math_Negate
	CMP #$FE
	BCS Obj_4A_Init
	STA Objects_YVel,X
Obj_4A_Init:
	RTS
Obj_4B_Init:
	LDA Objects_YHi,X
	STA Objects_Var2,X
	LDA #$01
	STA Objects_YHi,X
	STA $0470,X
	LDA #$25
	STA $7C23,X
	LDA #$07
	STA Objects_Frame,X
	RTS
Obj_4B_Data1:
	.byte $10, $F0
Obj_4B_Data2:
	.byte $20, $E0, $18, $E8
Obj_4B_Data3:
	.byte $0A, $06, $07, $07, $07, $07, $06, $0A, $10, $14, $15, $15, $15, $15, $14, $10
Obj_4B_Main:
	LDA #$4D
	STA CHRBank_Regs+4
	LDA Level_TilesetMinus1
	CMP #$0B
	BNE loc_03_AA1D
	STA Objects_Var6,X
loc_03_AA1D:
	LDA $7C23,X
	CMP #$20
	BNE loc_03_AA33
	DEC $7C23,X
	LDA #$05
	STA Objects_Var1,X
	LDA #$50
	STA Objects_Timer,X
	JMP Obj_4B_Sub7
loc_03_AA33:
	JSR Obj_4B_Sub7
	JSR Object_DeleteIfOffscreen
	JSR Objects_SharedSub58
	BEQ loc_03_AA56
	LDA Objects_Var1,X
	BEQ loc_03_AA56
	LDA #$02
	STA Objects_State,X
	LDA #$70
	STA Objects_Y,X
	STA Objects_X,X
	LDA #$01
	STA Objects_YHi,X
	LSR A
	JMP loc_03_AE96
loc_03_AA55:
	RTS
loc_03_AA56:
	LDA Objects_Frozen
	BNE loc_03_AA55
	LDA Objects_Var1,X
	CMP #$05
	BEQ loc_03_AAD2
	LDY Objects_Timer2,X
	BEQ loc_03_AA8B
	DEY
	BNE loc_03_AA6B
	JSR Obj_4B_Sub1
loc_03_AA6B:
	LDY #$08
	LDA Frame_Counter
	AND #$04
	BEQ loc_03_AA74
	INY
loc_03_AA74:
	LDA Objects_ID,X
	CMP #$4C
	BNE loc_03_AA86
	LDA Objects_Var1,X
	CMP #$03
	BNE loc_03_AA86
	TYA
	CLC
	ADC #$0A
	TAY
loc_03_AA86:
	TYA
	STA Objects_Frame,X
	RTS
loc_03_AA8B:
	LDA Objects_Var7,X
	BEQ loc_03_AACC
	DEC Objects_Var7,X
	LSR A
	LSR A
	LSR A
	TAY
	LDA Obj_4B_Data3,Y
	STA Objects_Frame,X
	LDA Objects_Var7,X
	CMP #$10
	BNE loc_03_AAB5
	LDA #$D3
	STA Objects_YVel,X
	LDA Objects_Var6,X
	BNE loc_03_AAB5
	JSR Object_PlayerDistX
	LDA Obj_4B_Data1,Y
	STA Objects_XVel,X
loc_03_AAB5:
	LDA Frame_Counter
	LSR A
	BCC loc_03_AAC6
	LDA Objects_XVel,X
	BEQ loc_03_AAC6
	BPL loc_03_AAC4
	INC Objects_XVel,X
	INC Objects_XVel,X
loc_03_AAC4:
	DEC Objects_XVel,X
loc_03_AAC6:
	JSR Obj_4B_Sub8
	JMP Obj_4B_Sub3
loc_03_AACC:
	JSR Obj_4B_Sub8
	INC Objects_Var3,X
loc_03_AAD2:
	LDA Objects_Var1,X
	JSR JumpTable_Dispatch
Obj_4B_Main_Table:
	.word Obj_4B_Main_Table_00
	.word Obj_4B_Main_Table_01
	.word Obj_4B_Main_Table_02
	.word Obj_4B_Main_Table_03
	.word Obj_4B_Main_Table_04
	.word Obj_4B_Main_Table_05
	.word Obj_4B_Main_Table_06
Obj_4B_Main_Table_00:
	LDA #$07
	STA Objects_Frame,X
	STA Objects_OffscreenH,X
	JSR Objects_SharedSub61
	BCC loc_03_AAF9
	STA Objects_Var1,X
Obj_4B_Sub1:
	LDA #$2F
	STA Objects_Var7,X
loc_03_AAF9:
	RTS
Objects_SharedSub61:
	LDA Scroll_X
	CMP #$07
	BCS loc_03_AB1E
	LDA #$00
	STA Scroll_X
	LDY #$00
	STY Player_XVel
	LDA Player_InAir
	BNE loc_03_AB1E
	STA $055D
	LDA #$50
	STA Music_Request
	INC $06D5
	LDA #$02
	STA $03D5
	SEC
	RTS
loc_03_AB1E:
	CLC
	RTS
Obj_4B_Main_Table_01:
	INC Objects_Var1,X
	RTS
Obj_4B_Data4:
	.byte $10, $F0
Obj_4B_Data5:
	.byte $30, $D0
Obj_4B_Data6:
	.byte $01, $FF
Obj_4B_Data7:
	.byte $02, $FE
Obj_4B_Main_Table_02:
	LDA Objects_Var6,X
	BEQ loc_03_AB53
	JSR Object_PlayerDistX
	LDA Objects_XVel,X
	CMP Obj_4B_Data4,Y
	BEQ loc_03_AB43
	CLC
	ADC Obj_4B_Data6,Y
	STA Objects_XVel,X
	INC Objects_Var3,X
loc_03_AB43:
	INC Objects_Var5,X
	LDA Objects_Var5,X
	BNE loc_03_AB50
	LDA #$3F
	STA Objects_Var7,X
loc_03_AB50:
	JMP Obj_4B_Sub2
loc_03_AB53:
	INC Objects_Var5,X
	LDA Objects_Var5,X
	BNE loc_03_AB6D
	LDA #$3F
	STA Objects_Var7,X
	JSR Object_PlayerDistX
	LDA Obj_4B_Data8,Y
	STA Objects_XVel,X
	JMP loc_03_AA8B
Obj_4B_Data8:
	.byte $20, $E0
loc_03_AB6D:
	AND #$3F
	BNE Obj_4B_Sub2
	JSR Object_PlayerDistX
	LDA Obj_4B_Data1,Y
	STA Objects_XVel,X
Obj_4B_Sub2:
	LDA Objects_Var3,X
	AND #$03
	BNE Obj_4B_Sub3
	INC Objects_Frame,X
	LDA Objects_Frame,X
	CMP #$06
	BCC Obj_4B_Sub3
	LDA #$00
	STA Objects_Frame,X
Obj_4B_Sub3:
	JSR Object_MoveXY
	LDA Objects_Collision,X
	AND #$04
	BEQ loc_03_AB9B
	JSR Object_LandOnFloor
loc_03_AB9B:
	LDA Objects_Collision,X
	AND #$08
	BEQ loc_03_ABC4
	LDA #$01
	STA Objects_YVel,X
	LDA Objects_X,X
	CLC
	ADC #$08
	STA $04A5
	LDA Objects_XHi,X
	STA $04A4
	LDA Objects_Y,X
	ADC #$0C
	STA $04A3
	LDA #$01
	STA $04A2
	LDA $04A0
	JSR Obj_4B_Sub3_Sub1
loc_03_ABC4:
	LDA Objects_Collision,X
	AND #$03
	BNE loc_03_ABDC
Obj_4B_Sub4:
	LDA Objects_XVel,X
	BPL loc_03_ABD6
	LDA Objects_ScreenX,X
	CMP #$08
	BCS loc_03_ABDF
	BCC loc_03_ABDC
loc_03_ABD6:
	LDA Objects_ScreenX,X
	CMP #$E0
	BCC loc_03_ABDF
loc_03_ABDC:
	JSR Object_TurnAround
loc_03_ABDF:
	RTS
Obj_4B_Main_Table_03:
	LDA Objects_ID,X
	CMP #$4C
	BNE loc_03_ABEA
	JMP loc_03_AC6B
loc_03_ABEA:
	LDA Objects_Var4,X
	BEQ loc_03_AC1B
	LDA Frame_Counter
	AND #$03
	BNE loc_03_AC01
	LDA Objects_XVel,X
	BEQ loc_03_AC01
	BPL loc_03_ABFF
	INC Objects_XVel,X
	INC Objects_XVel,X
loc_03_ABFF:
	DEC Objects_XVel,X
loc_03_AC01:
	LDA #$0B
	STA Objects_Frame,X
	DEC Objects_Var4,X
	BNE loc_03_AC12
	LDA #$A0
	STA Objects_YVel,X
	JSR Obj_4B_Sub5
loc_03_AC12:
	LDA Objects_Var6,X
	BEQ loc_03_AC1A
	JSR Object_MoveX
loc_03_AC1A:
	RTS
loc_03_AC1B:
	LDA Objects_Collision,X
	AND #$04
	BNE loc_03_AC24
	JSR Object_MoveX
loc_03_AC24:
	JSR Obj_4B_Sub2
	LDA Objects_Collision,X
	AND #$04
	BEQ loc_03_AC64
	LDA Objects_Var6,X
	BEQ loc_03_AC48
	JSR Object_PlayerDistX
	LDA Objects_XVel,X
	CMP Obj_4B_Data4,Y
	BEQ loc_03_AC45
	CLC
	ADC Obj_4B_Data6,Y
	STA Objects_XVel,X
	INC Objects_Var3,X
loc_03_AC45:
	JMP loc_03_AC4E
loc_03_AC48:
	LDA Frame_Counter
	AND #$3F
	BEQ Obj_4B_Sub5
loc_03_AC4E:
	LDA Frame_Counter
	CLC
	ADC #$1F
	ASL A
	BNE loc_03_AC64
	LDA #$18
	STA Objects_Var4,X
	RTS
Obj_4B_Sub5:
	JSR Object_PlayerDistX
	LDA Obj_4B_Data1,Y
	STA Objects_XVel,X
loc_03_AC64:
	RTS
Obj_4B_Data9:
	.byte $20, $E0
Obj_4B_Data10:
	.byte $01, $FF
Obj_4B_Data11:
	.byte $10, $F0
loc_03_AC6B:
	JSR Object_PlayerDistX
	LDA Objects_XVel,X
	CMP Obj_4B_Data9,Y
	BEQ loc_03_AC7B
	CLC
	ADC Obj_4B_Data10,Y
	STA Objects_XVel,X
loc_03_AC7B:
	JSR Obj_4B_Sub4
	LDA $7C03,X
	JSR JumpTable_Dispatch
Obj_4B_Table:
	.word Obj_4B_Table_00
	.word Obj_4B_Table_01
Obj_4B_Table_00:
	JSR Object_MoveX
	JSR Object_MoveY
	LDY #$00
	LDA Objects_Y,X
	CMP #$10
	BCC loc_03_AC97
	INY
loc_03_AC97:
	LDA Objects_YVel,X
	CMP Obj_4B_Data11,Y
	BEQ loc_03_ACA4
	CLC
	ADC Obj_4B_Data10,Y
	STA Objects_YVel,X
loc_03_ACA4:
	LDA Objects_Y,X
	CMP #$20
	BCS loc_03_ACBD
	INC $7C08,X
	LDA $7C08,X
	BNE loc_03_ACBD
	JSR Obj_4B_Sub6
	INC $7C03,X
	LDA #$18
	STA Objects_Timer,X
loc_03_ACBD:
	LDA #$03
	BNE loc_03_ACEB
Obj_4B_Table_01:
	LDA Objects_Timer,X
	BEQ loc_03_ACCC
	LDA #$0C
	STA Objects_Frame,X
	RTS
loc_03_ACCC:
	JSR Object_MoveX
	JSR Object_MoveY
	LDA Objects_Y,X
	CMP #$50
	BCC loc_03_ACE9
	LDA #$00
	STA $7C03,X
	LDA Random_Bytes+1,X
	AND #$03
	BNE loc_03_ACE9
	LDA #$3F
	STA Objects_Var7,X
loc_03_ACE9:
	LDA #$01
loc_03_ACEB:
	AND Frame_Counter
	BNE loc_03_ACFE
	INC Objects_Frame,X
	LDA Objects_Frame,X
	CMP #$12
	BCC loc_03_ACFE
	LDA #$0C
	STA Objects_Frame,X
loc_03_ACFE:
	RTS
Obj_4B_Main_Table_04:
	INC Objects_Var3,X
	JSR Obj_4B_Sub2
	LDA Objects_Collision,X
	AND #$04
	BEQ loc_03_AD32
	LDA Objects_Var6,X
	BEQ loc_03_AD24
	JSR Object_PlayerDistX
	LDA Objects_XVel,X
	CMP Obj_4B_Data5,Y
	BEQ loc_03_AD23
	CLC
	ADC Obj_4B_Data7,Y
	STA Objects_XVel,X
	INC Objects_Var3,X
loc_03_AD23:
	RTS
loc_03_AD24:
	LDA Frame_Counter
	AND #$1F
	BNE loc_03_AD32
	JSR Object_PlayerDistX
	LDA Obj_4B_Data2,Y
	STA Objects_XVel,X
loc_03_AD32:
	RTS
Obj_4B_Sub6:
	LDA #$20
	JSR Objects_SharedSub66
	LDA Temp_00
	STA Objects_YVel,X
	LDA Temp_01
	STA Objects_XVel,X
	RTS
Obj_4B_Data12:
	.byte $C9, $D1, $C3, $C3, $CB, $C9, $D5, $DB, $DF, $EB, $C3, $C3, $83, $8B, $71, $83
	.byte $8B, $71, $95, $9B, $A3, $A9
Obj_4B_Data13:
	.byte $C3, $CB, $C9, $C9, $D1, $C3, $D5, $DB, $EB, $DF, $C3, $C3, $83, $8B, $71, $83
	.byte $8B, $71, $95, $9B, $A3, $A9
Obj_4B_Data14:
	.byte $08, $10, $10, $10, $10, $08, $10, $10, $10, $10, $10, $10, $08, $10, $10, $08
	.byte $10, $10, $10, $10, $10, $10
Obj_4B_Data15:
	.byte $10, $10, $08, $08, $10, $10, $10, $10, $10, $10, $10, $10, $08, $10, $10, $08
	.byte $10, $10, $10, $10, $10, $10, $00, $02, $08, $0E, $10, $0E, $08, $02, $04, $03
	.byte $00, $03, $04, $07, $08, $07
loc_03_ADA9:
	RTS
Obj_4B_Sub7:
	LDA Objects_OffscreenH,X
	STA Object_LastCollision
	LDA Objects_Y,X
	PHA
	LDA Objects_Var4,X
	BEQ loc_03_ADBC
	INC Objects_Y,X
	INC Objects_Y,X
loc_03_ADBC:
	LDA Objects_X,X
	PHA
	CLC
	ADC #$08
	STA Objects_X,X
	LDA Objects_XHi,X
	PHA
	ADC #$00
	STA Objects_XHi,X
	ASL Objects_OffscreenH,X
	JSR Objects_SharedSub17
	PLA
	STA Objects_XHi,X
	PLA
	STA Objects_X,X
	PLA
	STA Objects_Y,X
	JSR Object_CalcScreenPos
	LDY Objects_SpriteOffset,X
	LDA Objects_OffscreenV,X
	BNE loc_03_ADA9
	LDA Objects_ScreenY,X
	STA Temp_00
	LDA Objects_Frame,X
	TAX
	LDA Object_LastCollision
	BMI loc_03_ADFB
	LDA Temp_00
	CLC
	ADC Obj_4B_Data14,X
	STA Sprite_RAM+16,Y
loc_03_ADFB:
	LDA Object_LastCollision
	AND #$10
	BNE loc_03_AE0B
	LDA Temp_00
	CLC
	ADC Obj_4B_Data15,X
	STA Sprite_RAM+20,Y
loc_03_AE0B:
	LDA Obj_4B_Data12,X
	STA Sprite_RAM+17,Y
	LDA Obj_4B_Data13,X
	STA Sprite_RAM+21,Y
	LDA Sprite_RAM+2,Y
	STA Sprite_RAM+18,Y
	ORA #$40
	STA Sprite_RAM+22,Y
	LDX Object_Slot
	LDA Objects_ScreenX,X
	STA Temp_01
	STA Sprite_RAM+19,Y
	CLC
	ADC #$18
	STA Sprite_RAM+23,Y
	RTS
Obj_4B_Sub8:
	LDA Objects_Var1,X
	CMP #$05
	BCS loc_03_AE81
	JSR Object_PlayerInteract
	LDA $0788,X
	BEQ loc_03_AE81
	LDA Objects_Frame,X
	CMP #$07
	BNE loc_03_AE4A
	JMP loc_03_B71A
loc_03_AE4A:
	LDA Player_YVel
	BMI loc_03_AE81
	LDA Sound_RequestSFX1
	ORA #$04
	STA Sound_RequestSFX1
	LDA Objects_Var1,X
	CLC
	ADC #$07
	JSR ScorePopup_Spawn
	LDA #$D0
	STA Player_YVel
	LDA Objects_Var1,X
	INC Objects_Var1,X
	CMP #$04
	BEQ loc_03_AE7C
	LDA #$00
	STA Objects_YVel,X
	STA Objects_XVel,X
	STA Objects_Var4,X
	STA Objects_Var3,X
	LDA #$30
	STA Objects_Timer2,X
	RTS
loc_03_AE7C:
	LDA #$80
	STA Objects_Timer,X
loc_03_AE81:
	RTS
Obj_4B_Main_Table_05:
	LDA #$00
	STA Objects_XVel,X
	JSR Obj_4B_Sub3
	LDA #$08
	STA Objects_OffscreenH,X
	STA Objects_Frame,X
	LDA Objects_Timer,X
	BNE loc_03_AEB4
loc_03_AE96:
	STA Objects_SpriteAttr,X
	LDA #$01
	STA $05D3
	LDA #$04
	STA Music_RequestB
	INC Objects_Var1,X
	LDA Sound_RequestSFX
	ORA #$08
	STA Sound_RequestSFX
	JSR Objects_SharedSub62
	LDA #$FF
	STA Objects_Y,X
loc_03_AEB4:
	STA $0762,X
	RTS
Obj_4B_Main_Table_06:
	LDA #$08
	STA Objects_OffscreenH,X
	STA Objects_Frame,X
	JSR Objects_SharedSub1
	BNE loc_03_AECF
	LDA Objects_Timer,X
	BNE loc_03_AECF
	LDA #$40
	STA Objects_Timer,X
loc_03_AECF:
	LDA Objects_Timer,X
	CMP #$01
	BEQ loc_03_AED7
	RTS
loc_03_AED7:
	JMP Objects_SharedSub74
Objects_SharedData64:
	.byte $E0, $E9, $00, $17, $20, $17, $00, $E9
Objects_SharedSub62:
	LDY #$07
loc_03_AEE4:
	LDA #$0D
	STA ExtraObj_ID,Y
	LDA Objects_X,X
	CLC
	ADC #$04
	STA ExtraObj_X,Y
	LDA Objects_Y,X
	CLC
	ADC #$10
	STA ExtraObj_Y,Y
	LDA Objects_YHi,X
	ADC #$00
	STA Objects_Var3+5,Y
	LDA #$00
	STA ExtraObj_Var1,X
	LDA Objects_SharedData64,Y
	STA ExtraObj_XVel,Y
	TYA
	CLC
	ADC #$02
	AND #$07
	TAX
	LDA Objects_SharedData64,X
	STA ExtraObj_YVel,Y
	LDA #$3F
	STA $06AC,Y
	LDX Object_Slot
	DEY
	BPL loc_03_AEE4
	RTS
Obj_57_Init:
	LDA #$10
	CLC
	ADC Objects_X,X
	STA Objects_X,X
Obj_56_Init:
	LDA Objects_X,X
	CLC
	ADC #$01
	STA Objects_Var1,X
	LDA Objects_Y,X
	CLC
	ADC #$07
	STA Objects_Y,X
	RTS
Obj_56_Main:
	JSR Object_DeleteIfOffscreen
	JSR Obj_56_Sub1
	JSR Object_PlayerContact
	LDA Objects_Frozen
	BNE loc_03_AF8F
	INC Objects_Var3,X
	LDA Objects_Var3,X
	LDY #$00
	AND #$08
	BEQ loc_03_AF53
	INY
loc_03_AF53:
	TYA
	STA Objects_Frame,X
	LDA Objects_Var2,X
	AND #$03
	JSR JumpTable_Dispatch
Obj_56_Main_Table:
	.word Obj_56_Main_Table_00
	.word Obj_56_Main_Table_01
	.word Obj_56_Main_Table_02
	.word Obj_56_Main_Table_03
Obj_56_Main_Table_01:
	LDA Objects_Var1,X
	SEC
	SBC #$19
	CMP Objects_X,X
	BCS loc_03_AF88
	LDA #$F0
	BNE loc_03_AF7E
Obj_56_Main_Table_03:
	LDA Objects_X,X
	CLC
	ADC #$01
	CMP Objects_Var1,X
	BCS loc_03_AF88
	LDA #$10
loc_03_AF7E:
	STA Objects_XVel,X
	JMP Object_MoveX
Obj_56_Main_Table_02:
	LDA Objects_Timer,X
	BNE loc_03_AF97
loc_03_AF88:
	INC Objects_Var2,X
	LDA #$38
	STA Objects_Timer,X
loc_03_AF8F:
	RTS
Obj_56_Main_Table_00:
	LDA Objects_Timer,X
	BNE loc_03_AF97
	BEQ loc_03_AF88
loc_03_AF97:
	RTS
Obj_56_Data1:
	.byte $10, $00
Obj_56_Sub1:
	LDA #$20
	LDY Objects_ID,X
	CPY #$56
	BEQ loc_03_AFA5
	LDA #$60
loc_03_AFA5:
	STA Objects_SpriteAttr,X
	LDA Objects_X,X
	PHA
	LDA Objects_SpriteAttr,X
	AND #$40
	BEQ loc_03_AFBC
	ASL Objects_OffscreenH,X
	LDA Objects_X,X
	CLC
	ADC #$08
	STA Objects_X,X
loc_03_AFBC:
	JSR Object_Draw
	PLA
	STA Objects_X,X
	JSR Object_CalcScreenPos
	LDY #$00
	LDA Objects_SpriteAttr,X
	AND #$40
	BEQ loc_03_AFCF
	INY
loc_03_AFCF:
	LDA Objects_ScreenX,X
	CLC
	ADC Obj_56_Data1,Y
	STA Temp_01
	LDA Objects_OffscreenH,X
	AND Obj_56_Data2,Y
	BNE loc_03_AFF5
	LDY Objects_SpriteOffset,X
	LDA Temp_01
	STA Sprite_RAM+19,Y
	LDA Objects_OffscreenV,X
	STA Temp_00
	LDA Objects_ScreenY,X
	LSR Temp_00
	BCS loc_03_AFF5
	STA Sprite_RAM+16,Y
loc_03_AFF5:
	LDA Sprite_RAM+2,Y
	AND #$FC
	ORA #$02
	STA Sprite_RAM+18,Y
	LDA #$85
	STA Sprite_RAM+17,Y
	RTS
Obj_56_Data2:
	.byte $20, $80
Obj_67_Data1:
	.byte $C1, $C9, $D1
Obj_67_Data2:
	.byte $C3, $CB, $D3
Obj_67_Main:
	JSR Objects_SharedSub58
	BNE loc_03_B05C
	JSR Object_DeleteIfOffscreen
	LDA Objects_Frozen
	BNE loc_03_B05C
	JSR Object_PlayerContact
	LDA Objects_OffscreenH,X
	AND #$E0
	CMP #$E0
	BNE loc_03_B02D
	LDA #$FF
	STA Objects_Var1,X
	LDA #$05
	STA Objects_Var2,X
loc_03_B02D:
	DEC Objects_Var1,X
	LDA Objects_Var1,X
	CMP #$50
	BCC loc_03_B053
	LDY #$00
	AND #$0C
	BEQ loc_03_B03C
	INY
loc_03_B03C:
	TYA
	STA Objects_Frame,X
	LDA $055B
	AND #$1F
	BNE loc_03_B050
	LDA Objects_Var2,X
	BEQ loc_03_B050
	DEC Objects_Var2,X
	JSR Obj_67_Sub1
loc_03_B050:
	JMP loc_03_B05C
loc_03_B053:
	LDA #$05
	STA Objects_Var2,X
	LDA #$02
	STA Objects_Frame,X
loc_03_B05C:
	LDA #$00
	STA Objects_SpriteAttr,X
	JSR Object_DrawByFrame
	LDA Objects_OffscreenH,X
	AND #$20
	BNE loc_03_B0AE
	LDY Objects_SpriteOffset,X
	LDA Objects_ScreenX,X
	CLC
	ADC #$10
	STA Sprite_RAM+19,Y
	STA Sprite_RAM+23,Y
	LDA Objects_OffscreenV,X
	STA Temp_00
	LDA Objects_ScreenY,X
	LSR Temp_00
	BCS loc_03_B087
	STA Sprite_RAM+16,Y
loc_03_B087:
	LSR Temp_00
	BCS loc_03_B091
	CLC
	ADC #$10
	STA Sprite_RAM+20,Y
loc_03_B091:
	LDA Sprite_RAM+2,Y
	ORA #$40
	STA Sprite_RAM+18,Y
	STA Sprite_RAM+22,Y
	LDA Objects_Frame,X
	TAX
	LDA Obj_67_Data1,X
	STA Sprite_RAM+17,Y
	LDA Obj_67_Data2,X
	STA Sprite_RAM+21,Y
	LDX Object_Slot
loc_03_B0AE:
	RTS
Obj_67_Data3:
	.byte $03, $0D, $06, $0B, $08
Obj_67_Data4:
	.byte $FB, $05, $FD, $03, $00
Obj_67_Data5:
	.byte $F5, $F5, $F0, $F0, $EE
Obj_67_Sub1:
	JSR Object_IsOffscreen
	BNE loc_03_B0CD
	LDY #$07
loc_03_B0C5:
	LDA ExtraObj_ID,Y
	BEQ loc_03_B0CE
	DEY
	BPL loc_03_B0C5
loc_03_B0CD:
	RTS
loc_03_B0CE:
	LDA #$0F
	STA ExtraObj_ID,Y
	LDA #$C0
	STA $058D,Y
	LDA Objects_Y,X
	CLC
	ADC #$07
	STA ExtraObj_Y,Y
	LDA Objects_YHi,X
	ADC #$00
	STA Objects_Var3+5,Y
	LDA Objects_Var2,X
	STA Temp_00
	LDA Objects_X,X
	CLC
	LDX Temp_00
	ADC Obj_67_Data3,X
	STA ExtraObj_X,Y
	LDA Obj_67_Data5,X
	STA ExtraObj_XVel,Y
	LDA Obj_67_Data4,X
	STA ExtraObj_YVel,Y
	LDA #$01
	STA ExtraObj_Var1,Y
	LDX Object_Slot
	TXA
	STA ExtraObj_SpawnIndex,Y
	RTS
Obj_67_Init:
	LDA #$FF
	STA Objects_Var1,X
	LDA #$05
	STA Objects_Var2,X
	INC $0694,X
Obj_65_Init:
	RTS
Obj_65_Data1:
	.byte $FD, $FD, $FE, $FF, $00, $00, $00, $00, $00
Obj_65_Data2:
	.byte $03, $02, $01, $00, $00, $00, $00, $00, $00
Obj_65_Main:
	JSR Object_DeleteIfOffscreen
	JSR Object_IsOffscreen
	ORA Objects_Frozen
	BNE loc_03_B194
	JSR Object_PlayerDistX
	LDA Temp_0F
	CLC
	ADC #$08
	CMP #$20
	BCS loc_03_B189
	JSR Object_PlayerDistY
	LDA Objects_ID,X
	CMP #$66
	BEQ loc_03_B154
	LDA Temp_0F
	JSR Math_Negate
	STA Temp_0F
	DEY
loc_03_B154:
	CPY #$00
	BNE loc_03_B189
	LDA Temp_0F
	LSR A
	LSR A
	LSR A
	LSR A
	LSR A
	TAY
	LDA Objects_ID,X
	CMP #$66
	BNE loc_03_B174
	LDA Player_YVel
	CMP #$3B
	BPL loc_03_B189
	CLC
	ADC Obj_65_Data2,Y
	JMP loc_03_B183
loc_03_B174:
	LDA $0563
	BNE loc_03_B189
	LDA Player_YVel
	CMP #$C4
	BMI loc_03_B189
	CLC
	ADC Obj_65_Data1,Y
loc_03_B183:
	STA Player_YVel
	LDA #$01
	STA Player_InAir
loc_03_B189:
	INC Objects_Var1,X
	LDA Objects_Var1,X
	AND #$0F
	BNE loc_03_B194
	JSR Obj_65_Sub1
loc_03_B194:
	RTS
Obj_65_Sub1:
	LDY #$05
	JSR ExtraObj_FindSlotBelow
	LDA #$28
	STA $06AC,Y
	LDA #$0E
	STA ExtraObj_ID,Y
	LDA #$00
	STA ExtraObj_Var1,Y
	STY Temp_00
	TYA
	ADC Random_Bytes+1,Y
	AND #$17
	CLC
	ADC Objects_X,X
	LDY Temp_00
	STA ExtraObj_X,Y
	LDA Objects_ID,X
	CMP #$66
	BEQ loc_03_B1D4
	LDA Objects_Y,X
	SBC #$08
	STA ExtraObj_Y,Y
	LDA Objects_YHi,X
	SBC #$00
	STA Objects_Var3+5,Y
	LDA #$80
	STA ExtraObj_XVel,Y
	RTS
loc_03_B1D4:
	LDA Objects_Y,X
	ADC #$03
	STA ExtraObj_Y,Y
	LDA Objects_YHi,X
	STA Objects_Var3+5,Y
	LDA #$7F
	STA ExtraObj_XVel,Y
	RTS
Obj_64_Data1:
	.byte $0C, $F4
Obj_64_Init:
	JSR Object_PlayerDistX
	LDA Obj_64_Data1,Y
	STA Objects_XVel,X
Obj_64_Main:
	JSR Object_DeleteIfOffscreen
	JSR Object_FaceMotion
	JSR Object_Draw
	LDA Objects_Frozen
	BNE loc_03_B223
	JSR Object_MoveXY
	JSR Object_PlayerContact
	LDA $0694,X
	BEQ loc_03_B21A
	JSR Object_PlayerDistX
	LDY #$D0
	LDA Temp_0F
	CLC
	ADC #$40
	CMP #$80
	BCS loc_03_B218
	LDY #$A0
loc_03_B218:
	STY Objects_YVel,X
loc_03_B21A:
	LDA Frame_Counter
	LSR A
	LSR A
	AND #$01
	STA Objects_Frame,X
loc_03_B223:
	RTS
Obj_62_Init:
	RTS
Obj_61_Init:
	LDA #$04
	STA Objects_Var4,X
	JSR Objects_SharedSub64
	RTS
Obj_61_Data1:
	.byte $02, $FE
Obj_61_Data2:
	.byte $24, $DC, $00, $10, $00, $01, $FF
Obj_61_Data3:
	.byte $40, $00
Obj_61_Main:
	LDA Objects_ID,X
	CMP #$62
	BNE loc_03_B250
	JSR Object_DeleteIfOffscreen
	LDA Objects_Frozen
	BEQ loc_03_B24A
	JMP Object_DrawMirrored
loc_03_B24A:
	JSR Object_PlayerContact
	JMP loc_03_B25A
loc_03_B250:
	JSR Objects_SharedSub69
	LDA Objects_Frozen
	BEQ loc_03_B25A
	JMP loc_03_B559
loc_03_B25A:
	LDA Objects_Timer,X
	BEQ loc_03_B271
	STA $0762,X
	CMP #$01
	BNE loc_03_B26E
	LDA #$00
	STA Objects_Var4,X
	JSR Obj_61_Sub1
loc_03_B26E:
	JMP loc_03_B32B
loc_03_B271:
	LDA Objects_Var1,X
	AND #$01
	TAY
	LDA Objects_YVel,X
	CLC
	ADC Obj_61_Data1,Y
	STA Objects_YVel,X
	CMP Obj_61_Data2,Y
	BNE loc_03_B285
	INC Objects_Var1,X
loc_03_B285:
	LDA Objects_YVel,X
	LDY Objects_SpriteAttr,X
	BEQ loc_03_B28F
	JSR Math_Negate
loc_03_B28F:
	LDY Objects_YVel,X
	BMI loc_03_B2AC
	TXA
	LSR A
	BCC loc_03_B2A1
	LDY #$00
	LDA $EF
	BNE loc_03_B29E
	INY
loc_03_B29E:
	JMP loc_03_B2A4
loc_03_B2A1:
	JSR Object_PlayerDistX
loc_03_B2A4:
	LDA Obj_61_Data3,Y
	STA Objects_SpriteAttr,X
	LDA #$00
loc_03_B2AC:
	STA Objects_XVel,X
	JSR Object_DetectCollisions
	LDA Objects_Collision,X
	AND #$03
	BNE loc_03_B2BA
	JSR Object_MoveX
loc_03_B2BA:
	LDA Objects_YVel,X
	PHA
	CMP #$08
	BMI loc_03_B2E3
	LDA Player_Y
	PHA
	SBC #$17
	STA Player_Y
	LDA Player_YHi
	PHA
	SBC #$00
	STA Player_YHi
	JSR Object_PlayerDistY
	PLA
	STA Player_YHi
	PLA
	STA Player_Y
	DEY
	BEQ loc_03_B2DF
	PLA
	LDA #$08
	PHA
loc_03_B2DF:
	LDA #$08
	STA Objects_YVel,X
loc_03_B2E3:
	LDA Objects_Collision,X
	AND #$0C
	BNE loc_03_B2F5
	LDA Objects_YVel,X
	BPL loc_03_B2F2
	LDA $0694,X
	BEQ loc_03_B2F5
loc_03_B2F2:
	JSR Object_MoveY
loc_03_B2F5:
	PLA
	STA Objects_YVel,X
	JSR Object_DeleteIfOffscreen
	LDA #$01
	LDY Objects_YVel,X
	BPL loc_03_B302
	LSR A
loc_03_B302:
	STA Objects_Frame,X
	LDA Objects_ID,X
	CMP #$62
	BEQ loc_03_B32E
	CMP #$6A
	BNE loc_03_B32B
	INC Objects_Var6,X
	LDA Objects_Var6,X
	AND #$3F
	BNE loc_03_B32B
	LDA Objects_Var4,X
	CMP #$04
	BNE loc_03_B328
	LDA #$40
	STA Objects_Timer,X
	BNE loc_03_B32B
loc_03_B328:
	INC Objects_Var4,X
loc_03_B32B:
	JMP loc_03_B515
loc_03_B32E:
	JMP Object_DrawMirrored
Obj_61_Data4:
	.byte $F8, $08, $08, $F8
Obj_61_Data5:
	.byte $08, $08, $F8, $F8
Obj_61_Data6:
	.byte $00, $00, $01, $01
Obj_61_Data7:
	.byte $00, $01, $01, $00
Obj_61_Sub1:
	LDA #$03
	STA Temp_00
loc_03_B345:
	JSR ExtraObj_FindSlot
	LDA #$14
	STA ExtraObj_ID,Y
	LDA Objects_X,X
	CLC
	ADC #$04
	STA ExtraObj_X,Y
	LDA Objects_Y,X
	STA ExtraObj_Y,Y
	LDA Objects_YHi,X
	STA Objects_Var3+5,Y
	LDX Temp_00
	LDA Obj_61_Data4,X
	STA ExtraObj_XVel,Y
	LDA Obj_61_Data5,X
	STA ExtraObj_YVel,Y
	LDA Obj_61_Data6,X
	STA ExtraObj_Var1,Y
	LDA Obj_61_Data7,X
	STA ExtraObj_SpawnIndex,Y
	LDA #$FF
	STA $06AC,Y
	LDX Object_Slot
	DEC Temp_00
	BPL loc_03_B345
	RTS
; Flips the sprite to face the way the object moves (unchanged when still).
Object_FaceMotion:
	LDA Objects_SpriteAttr,X
	AND #$BF
	LDY Objects_XVel,X
	BEQ loc_03_B395
	BMI loc_03_B392
	ORA #$40
loc_03_B392:
	STA Objects_SpriteAttr,X
loc_03_B395:
	RTS
Objects_SharedSub63:
	LDA Objects_OffscreenV,X
	BNE loc_03_B3B6
	LDA Objects_ScreenY,X
	CMP #$D0
	BCS loc_03_B3B6
	LDY #$40
	LDA Objects_ScreenX,X
	BMI loc_03_B3A9
	LDY #$C0
loc_03_B3A9:
	CPY Temp_01
	EOR Objects_OffscreenH,X
	BMI loc_03_B3B4
	BCC loc_03_B3B6
	BCS loc_03_B3B8
loc_03_B3B4:
	BCC loc_03_B3B8
loc_03_B3B6:
	SEC
	RTS
loc_03_B3B8:
	CLC
	RTS
Obj_49_Init:
	JSR Objects_SharedSub64
	LDA #$00
	STA Objects_XVel,X
	BEQ loc_03_B3CB
Obj_58_Init:
	JSR Objects_SharedSub64
	LDA Random_Bytes+1,X
	STA Objects_Var1,X
loc_03_B3CB:
	LDA #$04
	STA Objects_Var4,X
	RTS
Objects_SharedSub64:
	LDY #$01
loc_03_B3D3:
	LDA $0691,Y
	BEQ loc_03_B3E0
	DEY
	BPL loc_03_B3D3
	PLA
	PLA
	JMP loc_00_D616
loc_03_B3E0:
	LDA #$01
	STA $0691,Y
	JSR Object_CalcScreenPos
	LDA Objects_ScreenY,X
	STA Temp_00
	LDA Objects_ScreenX,X
	STA Temp_01
	TYA
	STA Objects_Var7,X
	LSR A
	ROR A
	LSR A
	LSR A
	TAX
	LDY #$1F
loc_03_B3FB:
	LDA Temp_00
	STA $7B8C,X
	LDA Temp_01
	STA $7B4C,X
	INX
	DEY
	BPL loc_03_B3FB
	LDX Object_Slot
	RTS
Obj_58_Main:
	JSR Objects_SharedSub69
	LDA Objects_Frozen
	BEQ loc_03_B416
	JMP loc_03_B76C
loc_03_B416:
	LDA #$00
	STA Objects_Frame,X
	LDA Objects_Timer,X
	BEQ loc_03_B44A
	CMP #$10
	BNE loc_03_B434
	DEC Objects_Var4,X
	BNE loc_03_B431
	LSR Objects_XVel,X
	ASL Objects_XVel,X
	LDA #$FF
	STA Objects_Var2,X
loc_03_B431:
	JSR Objects_SharedSub65
loc_03_B434:
	INC Objects_Frame,X
	LDA Objects_Timer,X
	SEC
	SBC #$08
	CMP #$10
	BCS loc_03_B444
	INC Objects_Frame,X
loc_03_B444:
	JSR Obj_58_Sub2
	JMP loc_03_B559
loc_03_B44A:
	JSR Obj_58_Sub1
loc_03_B44D:
	JSR Object_DeleteIfOffscreen
	JMP loc_03_B515
Obj_58_Data1:
	.byte $0A, $F6, $10, $F0
Obj_58_Data2:
	.byte $01, $FF, $01, $FF
Objects_SharedData65:
	.byte $40, $00
Obj_58_Data3:
	.byte $12, $EE
Obj_58_Data4:
	.byte $01, $FF
Obj_58_Sub1:
	LDA Objects_Var2,X
	BEQ loc_03_B47A
	DEC Objects_Var2,X
	CMP #$40
	BCS loc_03_B48E
	STA $0762,X
	CMP #$01
	BNE loc_03_B48E
	LDA #$55
	STA Objects_ID,X
	JMP loc_03_A7C3
loc_03_B47A:
	INC Objects_Var6,X
	LDA Objects_Var6,X
	AND #$7F
	BNE loc_03_B48E
	LDA Objects_Var4,X
	BEQ loc_03_B48E
	LDA #$20
	STA Objects_Timer,X
loc_03_B48E:
	JSR Object_PlayerDistX
	LDA Objects_SharedData65,Y
	STA Objects_SpriteAttr,X
	LDA Objects_Var4,X
	BNE loc_03_B49E
	INY
	INY
loc_03_B49E:
	INC Objects_Var3,X
	LDA Objects_Var3,X
	LSR A
	BCC loc_03_B4B4
	LDA Objects_XVel,X
	CMP Obj_58_Data1,Y
	BEQ loc_03_B4B4
	CLC
	ADC Obj_58_Data2,Y
	STA Objects_XVel,X
loc_03_B4B4:
	JSR Object_MoveX
	LDA Player_Y
	PHA
	CLC
	ADC #$00
	STA Player_Y
	LDA Player_YHi
	PHA
	ADC #$00
	STA Player_YHi
	JSR Object_PlayerDistY
	PLA
	STA Player_YHi
	PLA
	STA Player_Y
	LDA Objects_Var3,X
	LSR A
	BCC loc_03_B4E2
	LDA Objects_YVel,X
	CMP Obj_58_Data3,Y
	BEQ loc_03_B4E2
	CLC
	ADC Obj_58_Data4,Y
	STA Objects_YVel,X
loc_03_B4E2:
	JMP Object_MoveY
Obj_58_Sub2:
	LDA Objects_Var7,X
	LSR A
	ROR A
	LSR A
	LSR A
	CLC
	ADC #$1F
	TAY
	LDX #$1F
loc_03_B4F2:
	LDA $7B4C,Y
	SEC
	SBC $077A
	STA $7B4C,Y
	LDA $7B8C,Y
	SEC
	SBC $0779
	STA $7B8C,Y
	DEY
	DEX
	BPL loc_03_B4F2
	LDX Object_Slot
	RTS
Objects_SharedData66:
	.byte $65, $67, $65, $67
Objects_SharedData67:
	.byte $01, $01, $C1, $C1
loc_03_B515:
	JSR Object_CalcOffscreenH
	LDA Objects_Var7,X
	LSR A
	ROR A
	LSR A
	LSR A
	PHA
	TAY
	LDA Objects_X,X
	SEC
	SBC Scroll_X
	CLC
	ADC $077A
	STA $7B4C,Y
	LDA Objects_Y,X
	SEC
	SBC Camera_Y
	CLC
	ADC $0779
	STA $7B8C,Y
	PLA
	CLC
	ADC #$1E
	TAY
	LDX #$1E
loc_03_B541:
	LDA $7B4C,Y
	SEC
	SBC $077A
	STA $7B4D,Y
	LDA $7B8C,Y
	SEC
	SBC $0779
	STA $7B8D,Y
	DEY
	DEX
	BPL loc_03_B541
loc_03_B559:
	LDX Object_Slot
	LDA Objects_ID,X
	CMP #$6A
	BEQ loc_03_B566
	CMP #$61
	BNE loc_03_B56C
loc_03_B566:
	JSR Object_DrawMirrored
	JMP loc_03_B578
loc_03_B56C:
	CMP #$58
	BNE loc_03_B575
	LDA Objects_Frame,X
	BEQ loc_03_B566
loc_03_B575:
	JSR Object_Draw
loc_03_B578:
	LDA Objects_SpriteOffset,X
	CLC
	ADC #$08
	STA Temp_04
	LDA Objects_Var7,X
	LSR A
	ROR A
	LSR A
	LSR A
	CLC
	ADC #$07
	STA Temp_03
	LDA Objects_Var4,X
	BNE loc_03_B594
	JMP loc_03_B627
loc_03_B594:
	STA Temp_0F
loc_03_B596:
	LDY Temp_03
	LDA $7B8C,Y
	STA Temp_00
	LDA $7B4C,Y
	CLC
	ADC #$04
	STA Temp_01
	JSR Objects_SharedSub63
	BCS loc_03_B612
	LDY Temp_04
	LDA Temp_00
	STA Sprite_RAM,Y
	LDA Temp_01
	STA Sprite_RAM+3,Y
	LDA Objects_ID,X
	CMP #$61
	BCS loc_03_B5F0
	CMP #$58
	BNE loc_03_B5DD
	LDA Temp_0F
	ASL A
	ADC $055B
	LSR A
	LSR A
	AND #$03
	TAX
	LDA Objects_SharedData66,X
	STA Sprite_RAM+1,Y
	LDA Objects_SharedData67,X
	STA Sprite_RAM+2,Y
	LDX Object_Slot
	JMP loc_03_B60F
loc_03_B5DD:
	LDA $055B
	LSR A
	LSR A
	NOP
	NOP
	LDA #$8B
	BCC loc_03_B5EA
	LDA #$89
loc_03_B5EA:
	STA Sprite_RAM+1,Y
	JMP loc_03_B604
loc_03_B5F0:
	LDA Temp_0F
	ASL A
	ADC $055B
	LDX #$B5
	AND #$08
	BNE loc_03_B5FE
	LDX #$B7
loc_03_B5FE:
	TXA
	STA Sprite_RAM+1,Y
	LDX Object_Slot
loc_03_B604:
	LDY Objects_SpriteOffset,X
	LDA Sprite_RAM+2,Y
	LDY Temp_04
	STA Sprite_RAM+2,Y
loc_03_B60F:
	JSR Objects_SharedSub67
loc_03_B612:
	LDA Temp_03
	CLC
	ADC #$08
	STA Temp_03
	LDA Temp_04
	CLC
	ADC #$04
	STA Temp_04
	DEC Temp_0F
	BEQ loc_03_B627
	JMP loc_03_B596
loc_03_B627:
	LDX Object_Slot
	RTS
Obj_F3_Sub1:
	JSR ExtraObj_FindSlot
	LDA #$80
	STA Sound_RequestSFX
	BNE loc_03_B637
Objects_SharedSub65:
	JSR ExtraObj_FindSlot
loc_03_B637:
	LDA #$12
	STA ExtraObj_ID,Y
	LDA #$14
	JSR Objects_SharedSub66
	LDA Temp_00
	STA ExtraObj_XVel,Y
	LDA Temp_01
	STA ExtraObj_YVel,Y
	LDA Objects_X,X
	CLC
	ADC #$04
	STA ExtraObj_X,Y
	LDA Objects_Y,X
	STA ExtraObj_Y,Y
	LDA Objects_YHi,X
	STA Objects_Var3+5,Y
	RTS
Obj_F5_Sub1:
	LDA #$0F
Objects_SharedSub66:
	STA Temp_01
	TXA
	PHA
	TYA
	PHA
	JSR Object_PlayerDistY
	STY Temp_02
	LDA Temp_0F
	BPL loc_03_B672
	JSR Math_Negate
loc_03_B672:
	STA Temp_0C
	JSR Object_PlayerDistX
	STY Temp_03
	LDA Temp_0F
	BPL loc_03_B680
	JSR Math_Negate
loc_03_B680:
	STA Temp_0D
	LDY #$00
	LDA Temp_0D
	CMP Temp_0C
	BCS loc_03_B693
	INY
	PHA
	LDA Temp_0C
	STA Temp_0D
	PLA
	STA Temp_0C
loc_03_B693:
	LDA #$00
	STA Temp_0B
	STA Temp_00
	LDX Temp_01
loc_03_B69B:
	LDA Temp_0B
	CLC
	ADC Temp_0C
	CMP Temp_0D
	BCC loc_03_B6A8
	SBC Temp_0D
	INC Temp_00
loc_03_B6A8:
	STA Temp_0B
	DEX
	BNE loc_03_B69B
	TYA
	BEQ loc_03_B6BA
	LDA Temp_00
	PHA
	LDA Temp_01
	STA Temp_00
	PLA
	STA Temp_01
loc_03_B6BA:
	LDA Temp_00
	LDY Temp_02
	BEQ loc_03_B6C5
	JSR Math_Negate
	STA Temp_00
loc_03_B6C5:
	LDA Temp_01
	LDY Temp_03
	BEQ loc_03_B6D0
	JSR Math_Negate
	STA Temp_01
loc_03_B6D0:
	PLA
	TAY
	PLA
	TAX
	RTS
Objects_SharedData68:
	.byte $12, $04
Objects_SharedData69:
	.byte $0E, $18
Objects_SharedSub67:
	LDA Temp_0F
	CLC
	ADC Frame_Counter
	LSR A
	BCC loc_03_B728
	LDA Objects_Var5,X
	BNE loc_03_B728
Objects_SharedSub68:
	LDY #$00
	LDA Player_Power
	BEQ loc_03_B6F2
	LDA $0565
	BNE loc_03_B6F2
	INY
loc_03_B6F2:
	LDA Temp_00
	CMP #$C3
	BCS loc_03_B728
	CLC
	ADC #$08
	SEC
	SBC Player_ScreenY
	SEC
	SBC Objects_SharedData68,Y
	CMP Objects_SharedData69,Y
	BCS loc_03_B728
	LDA Temp_01
	CLC
	ADC #$04
	SEC
	SBC Player_ScreenX
	SBC #$00
	CMP #$10
	BCS loc_03_B728
	LDA $0541
	BNE loc_03_B728
loc_03_B71A:
	ORA a:$00F1
	ORA $0579
	ORA $057D
	BNE loc_03_B728
	JSR Player_Hurt
loc_03_B728:
	RTS
Obj_49_Data1:
	.byte $08, $F8
Obj_49_Data2:
	.byte $00, $01, $00, $01
Obj_49_Data3:
	.byte $E8, $DC
Obj_49_Data4:
	.byte $50, $70, $00, $70, $50, $00, $00, $00
Obj_49_Main:
	LDA Objects_TimerHold,X
	BEQ loc_03_B746
	LDA #$00
	STA Objects_TimerHold,X
	JSR Object_Defeat
loc_03_B746:
	LDA Objects_XVel,X
	LSR A
	AND #$40
	LDY Objects_Inverted,X
	BEQ loc_03_B752
	ORA #$80
loc_03_B752:
	STA Objects_SpriteAttr,X
	LDA $055B
	LSR A
	AND #$03
	TAY
	LDA Obj_49_Data2,Y
	STA Objects_Frame,X
	JSR Objects_SharedSub4
	JSR Objects_SharedSub69
	LDA Objects_Frozen
	BEQ loc_03_B76F
loc_03_B76C:
	JMP loc_03_B559
loc_03_B76F:
	LDA Objects_Timer,X
	BNE loc_03_B7C0
	JSR Object_MoveX
	JSR Object_MoveY
	LDA Objects_YVel,X
	BMI loc_03_B782
	CMP #$18
	BCS loc_03_B784
loc_03_B782:
	INC Objects_YVel,X
loc_03_B784:
	LDA Objects_Collision,X
	AND #$04
	BEQ loc_03_B7C0
	LDA Objects_Timer4,X
	BNE loc_03_B7C0
	LDA #$15
	STA Objects_Timer,X
	JSR Object_LandOnFloor
	LDA Random_Bytes+1,X
	AND #$01
	TAY
	LDA Obj_49_Data3,Y
	STA Objects_YVel,X
	JSR Object_PlayerDistY
	CPY #$00
	BNE loc_03_B7B5
	LDA Random_Bytes+1,X
	AND #$07
	TAY
	LDA Obj_49_Data4,Y
	STA Objects_Timer4,X
loc_03_B7B5:
	JSR Object_PlayerDistX
	LDA Obj_49_Data1,Y
	STA Objects_XVel,X
	JMP loc_03_B7C0
loc_03_B7C0:
	JMP loc_03_B44D
	JSR Object_FaceMotion
Objects_SharedSub69:
	LDA Objects_Var5,X
	BEQ loc_03_B7DD
	LDY Objects_Frozen
	BEQ loc_03_B7D4
	PLA
	PLA
	JMP loc_03_B559
loc_03_B7D4:
	JSR JumpTable_Dispatch
Objects_SharedSub69_Table1:
	.word loc_03_B7DD
	.word loc_03_B804
	.word loc_03_B817
loc_03_B7DD:
	JSR Objects_SharedSub58
	BEQ loc_03_B7F7
	LDA #$01
	STA Objects_Var5,X
	LSR A
	STA Objects_XVel,X
	STA $C7,X
	LDA #$10
	STA $0762,X
	LDA #$08
	STA Objects_Timer2,X
	RTS
loc_03_B7F7:
	LDA Objects_ID,X
	CMP #$59
	BNE loc_03_B801
	JMP Object_PlayerInteract
loc_03_B801:
	JMP Object_PlayerContact
loc_03_B804:
	LDA Objects_Timer2,X
	BNE loc_03_B811
	INC Objects_Var5,X
	LDA #$FF
	STA Objects_Timer2,X
loc_03_B811:
	PLA
	PLA
	JMP loc_03_B44D
; No caller found.
Unused_Rts_03_B816:
	RTS
loc_03_B817:
	LDA Objects_Timer2,X
	BNE loc_03_B82C
	STA Objects_Var5,X
	ASL Objects_SpriteAttr,X
	LSR Objects_SpriteAttr,X
	LDA #$F0
	STA Objects_YVel,X
	JMP loc_03_B811
loc_03_B82C:
	ASL Objects_SpriteAttr,X
	SEC
	ROR Objects_SpriteAttr,X
	JSR Object_MoveX
	JSR Object_MoveY
	LDA Objects_YVel,X
	BMI loc_03_B841
	CMP #$18
	BCS loc_03_B845
loc_03_B841:
	INC Objects_YVel,X
	INC Objects_YVel,X
loc_03_B845:
	LDY #$08
	LDA $055B
	AND #$08
	BEQ loc_03_B850
	LDY #$F8
loc_03_B850:
	STY Objects_XVel,X
	JMP loc_03_B811
Objects_SharedData70:
	.byte $50
Objects_SharedData71:
	.byte $00, $4F, $03, $4F, $07, $4F, $0B, $4E, $0F, $4D, $13, $4C, $17, $4B, $1A, $49
	.byte $1E, $48, $22, $46, $25, $44, $29, $42, $2C, $40, $2F, $3D, $32, $3B, $35, $38
	.byte $38, $35, $3B, $32, $3D, $2F, $40, $2C, $42, $29, $44, $25, $46, $22, $48, $1E
	.byte $49, $1A, $4B, $17, $4C, $13, $4D, $0F, $4E, $0B, $4F, $07, $4F, $03, $4F
Obj_51_Main:
	LDA Objects_Frozen
	BNE loc_03_B8A6
	LDA $055B
	AND #$03
	BNE loc_03_B8A6
	INC a:Objects_Var2,X
	INC a:Objects_Var2,X
loc_03_B8A6:
	LDA a:Objects_Var2,X
	STA Objects_Var5,X
	LDA #$06
	STA Objects_Var6,X
loc_03_B8B1:
	LDA Objects_Var5,X
	JSR Obj_51_Sub1
	LDA Objects_Var6,X
	BEQ loc_03_B8D8
	CMP #$05
	BCC loc_03_B8CB
	LDA Objects_SpriteOffset,X
	CLC
	ADC #$08
	STA Objects_SpriteOffset,X
	BNE loc_03_B8D8
loc_03_B8CB:
	SEC
	SBC #$01
	JSR Object_PickSpriteOffset
	TYA
	CLC
	ADC #$10
	STA Objects_SpriteOffset,X
loc_03_B8D8:
	LDA Objects_Var5,X
	CLC
	ADC #$20
	STA Objects_Var5,X
	DEC Objects_Var6,X
	BPL loc_03_B8B1
	JMP Objects_SharedSub15
Obj_51_Sub1:
	STA Temp_00
	LDA Objects_Y,X
	PHA
	LDA Objects_YHi,X
	PHA
	LDA Objects_X,X
	PHA
	LDA Objects_XHi,X
	PHA
	LDA Temp_00
	JSR Objects_SharedSub71
	LDA a:Objects_X,X
	CLC
	ADC Temp_02
	STA a:Objects_X,X
	LDA a:Objects_XHi,X
	ADC Temp_03
	STA a:Objects_XHi,X
	LDA a:Objects_Y,X
	CLC
	ADC Temp_00
	STA a:Objects_Y,X
	LDA a:Objects_YHi,X
	ADC Temp_01
	STA a:Objects_YHi,X
	JSR Object_CalcOffscreenH
	JSR Object_CalcOffscreenV
	JSR Obj_51_Sub2
	PLA
	STA Objects_XHi,X
	PLA
	STA Objects_X,X
	PLA
	STA Objects_YHi,X
	PLA
	STA Objects_Y,X
	RTS
Obj_51_Sub2:
	JSR Object_CalcScreenPos
	JSR Object_PlayerContact
	LDA Frame_Counter
	LSR A
	LSR A
	LSR A
	LSR A
	EOR Objects_Var6,X
	AND #$01
	STA Objects_Frame,X
	JSR Object_PlayerDistX
	LDA Obj_51_Data1,Y
	STA Objects_SpriteAttr,X
	JMP Object_Draw
Obj_51_Data1:
	.byte $40, $00
Objects_SharedData72:
	.byte $00, $3E, $00, $3E
Objects_SharedData73:
	.byte $FF, $00, $00, $FF
Objects_SharedData74:
	.byte $00, $00, $FF, $FF
Objects_SharedSub70:
	LDA Temp_00
Objects_SharedSub71:
	PHA
	ASL A
	ROL A
	ROL A
	AND #$03
	TAY
	LDA Objects_SharedData74,Y
	STA Temp_03
	LDA Objects_SharedData73,Y
	STA Temp_01
	PLA
	AND #$3E
	EOR Objects_SharedData72,Y
	TAY
	LDA Objects_SharedData70,Y
	EOR Temp_01
	STA Temp_00
	LDA Objects_SharedData71,Y
	EOR Temp_03
	STA Temp_02
	RTS
Obj_5A_Init:
	LDA Objects_Y,X
	STA Objects_Var2,X
Objects_SharedSub72:
	LDA Objects_X,X
	CLC
	ADC #$04
	STA Objects_X,X
loc_03_B996:
	RTS
Obj_5A_Main:
	LDA CHRBank_Regs+4
	CMP #$1F
	BEQ loc_03_B9A3
	LDY #$12
	STY CHRBank_Regs+4
loc_03_B9A3:
	JSR Objects_SharedSub73
	LDA Objects_Frozen
	BNE loc_03_B996
	JSR Object_DeleteIfOffscreen
	JSR Object_PlayerContact
	LDA Objects_Var1,X
	JSR JumpTable_Dispatch
Obj_5A_Main_Table:
	.word Obj_5A_Main_Table_00
	.word Obj_5A_Main_Table_01
	.word Obj_5A_Main_Table_02
Obj_5A_Main_Table_00:
	JSR Object_IsOffscreen
	BNE loc_03_B9D2
	JSR Object_PlayerDistX
	LDA Temp_0F
	CLC
	ADC #$24
	CMP #$50
	BCS loc_03_B9D2
	INC Objects_Var1,X
	LDA #$00
	STA Objects_YVel,X
loc_03_B9D2:
	RTS
Obj_5A_Main_Table_01:
	JSR Object_MoveY
	LDA Objects_YVel,X
	CMP #$70
	BCS loc_03_B9E0
	ADC #$04
	STA Objects_YVel,X
loc_03_B9E0:
	JSR Object_DetectCollisions
	LDA Objects_Collision,X
	AND #$04
	BEQ loc_03_BA00
	JSR Object_LandOnFloor
	LDA #$18
	STA $7C20
	LDA Sound_RequestSFX
	ORA #$08
	STA Sound_RequestSFX
	LDA #$40
	STA Objects_Timer,X
	INC Objects_Var1,X
loc_03_BA00:
	RTS
Obj_5A_Main_Table_02:
	LDA Objects_Timer,X
	BNE loc_03_BA18
	LDA Objects_Y,X
	CMP Objects_Var2,X
	BNE loc_03_BA11
	LDA #$00
	STA Objects_Var1,X
	RTS
loc_03_BA11:
	LDA #$F0
	STA Objects_YVel,X
	JSR Object_MoveY
loc_03_BA18:
	RTS
Objects_SharedSub73:
	LDA #$00
	STA Objects_SpriteAttr,X
	JSR Object_DrawByFrame
	LDA Objects_OffscreenH,X
	AND #$20
	BNE loc_03_BA63
	LDY Objects_SpriteOffset,X
	LDA Objects_ScreenX,X
	CLC
	ADC #$10
	STA Sprite_RAM+19,Y
	STA Sprite_RAM+23,Y
	LDA Objects_OffscreenV,X
	STA Temp_00
	LDA Objects_ScreenY,X
	LSR Temp_00
	BCS loc_03_BA44
	STA Sprite_RAM+16,Y
loc_03_BA44:
	LSR Temp_00
	BCS loc_03_BA4E
	CLC
	ADC #$10
	STA Sprite_RAM+20,Y
loc_03_BA4E:
	LDA Sprite_RAM+2,Y
	ORA #$40
	STA Sprite_RAM+18,Y
	STA Sprite_RAM+22,Y
	LDA #$B1
	STA Sprite_RAM+17,Y
	LDA #$BB
	STA Sprite_RAM+21,Y
loc_03_BA63:
	LDA Objects_State,X
	CMP #$02
	BEQ loc_03_BA6C
	PLA
	PLA
loc_03_BA6C:
	RTS
Obj_5B_Init:
	JSR Objects_SharedSub72
	STA Objects_Var2,X
	RTS
Obj_5B_Main:
	JSR Objects_SharedSub73
	LDA Objects_Frozen
	BNE loc_03_BAB7
	JSR Objects_SharedSub15
	JSR Object_PlayerContact
	LDA Objects_Var1,X
	JSR JumpTable_Dispatch
Obj_5B_Main_Table:
	.word Obj_5B_Main_Table_00
	.word Obj_5B_Main_Table_01
	.word Obj_5B_Main_Table_02
Obj_5B_Main_Table_00:
	JSR Object_IsOffscreen
	BNE loc_03_BAB7
	JSR Object_PlayerDistX
	LDA Temp_0F
	CLC
	ADC #$70
	CMP #$E8
	BCS loc_03_BAB7
	LDA Objects_ID,X
	SEC
	SBC #$5B
	STA Temp_00
	CPY Temp_00
	BEQ loc_03_BAB7
	TYA
	STA Objects_Var4,X
	INC Objects_Var1,X
	LDA #$00
	STA Objects_XVel,X
	LDA #$3B
	STA Objects_Timer,X
loc_03_BAB7:
	RTS
Obj_5B_Data1:
	.byte $02, $FE
Obj_5B_Data2:
	.byte $20, $E0
Obj_5B_Data3:
	.byte $F8, $08
Obj_5B_Main_Table_01:
	LDA Objects_Timer,X
	BNE loc_03_BACA
	INC Objects_Var1,X
	LDA #$40
	STA Objects_Timer,X
loc_03_BACA:
	JSR Object_MoveX
	LDY Objects_Var4,X
	LDA Objects_XVel,X
	CMP Obj_5B_Data2,Y
	BEQ loc_03_BADD
	CLC
	ADC Obj_5B_Data1,Y
	STA Objects_XVel,X
loc_03_BADD:
	RTS
Obj_5B_Main_Table_02:
	LDA Objects_Timer,X
	BNE loc_03_BAF9
	LDA Objects_X,X
	CMP Objects_Var2,X
	BNE loc_03_BAEE
	LDA #$00
	STA Objects_Var1,X
	RTS
loc_03_BAEE:
	LDY Objects_Var4,X
	LDA Obj_5B_Data3,Y
	STA Objects_XVel,X
	JSR Object_MoveX
loc_03_BAF9:
	RTS
Obj_5D_Data1:
	.byte $00, $10, $10
Obj_5D_Data2:
	.byte $10, $10, $F0
Obj_5D_Init:
	LDA Objects_ID,X
	SEC
	SBC #$5D
	TAY
	LDA Obj_5D_Data1,Y
	STA Objects_XVel,X
	LDA Obj_5D_Data2,Y
	STA Objects_YVel,X
	JMP Objects_SharedSub72
Obj_5D_Main:
	JSR Objects_SharedSub73
	LDA Objects_Frozen
	BNE loc_03_BB5D
	JSR Objects_SharedSub15
	JSR Object_PlayerContact
	LDA Objects_Var1,X
	AND #$03
	JSR JumpTable_Dispatch
Obj_5D_Main_Table:
	.word loc_03_BB30
	.word loc_03_BB4B
	.word loc_03_BB30
	.word loc_03_BB4B
loc_03_BB30:
	LDA Objects_Timer,X
	BNE loc_03_BB4A
	LDA Objects_XVel,X
	JSR Math_Negate
	STA Objects_XVel,X
	LDA Objects_YVel,X
	JSR Math_Negate
	STA Objects_YVel,X
	INC Objects_Var1,X
	LDA #$80
	STA Objects_Timer,X
loc_03_BB4A:
	RTS
loc_03_BB4B:
	LDA Objects_Timer,X
	BNE loc_03_BB57
	INC Objects_Var1,X
	LDA #$3C
	STA Objects_Timer,X
loc_03_BB57:
	JSR Object_MoveX
	JSR Object_MoveY
loc_03_BB5D:
	RTS
Obj_4E_Data1:
	.byte $2A, $16
Obj_4E_Data2:
	.byte $25
Obj_4E_Init:
	LDA #$86
	STA CHRBank_Regs+4
	LDA Obj_4E_Data2
	STA $07D2
	LDA #$20
	STA $07D1
	LDA #$27
	STA a:Objects_Var2,X
	LDA $0787
	BEQ loc_03_BB80
	LDA #$20
	STA a:Objects_Var2,X
loc_03_BB80:
	INC Objects_Var6,X
	LDA #$2F
	STA $7C23,X
	RTS
Obj_4E_Main:
	LDA $0787
	BEQ loc_03_BB91
	JSR Object_DeleteIfOffscreen
loc_03_BB91:
	LDA Objects_Frozen
	BEQ loc_03_BB98
	JMP Obj_4E_Sub1
loc_03_BB98:
	LDA Objects_Var4,X
	AND #$0F
	CMP #$06
	BEQ loc_03_BBE7
	LDA Objects_State,X
	CMP #$06
	BNE loc_03_BBEA
	LDA $0762,X
	BNE loc_03_BBC4
	LDA a:Objects_Var2,X
	AND #$F0
	BEQ loc_03_BBD3
	LDA $7C23,X
	CMP #$10
	BCS loc_03_BBBE
	JMP loc_03_BBD3
loc_03_BBBE:
	SEC
	SBC #$10
	STA $7C23,X
loc_03_BBC4:
	LDA #$02
	STA Objects_State,X
	LDA #$00
	STA a:Objects_XVel,X
	STA a:Objects_YVel,X
	BEQ loc_03_BBEA
loc_03_BBD3:
	LDA #$00
	STA a:Objects_Var1,X
	LDA #$02
	STA Objects_Var5,X
	LDA #$01
	STA $05D3
	LDA #$06
	STA Objects_Var4,X
loc_03_BBE7:
	JMP loc_03_BDD3
loc_03_BBEA:
	LDA a:Objects_Var2,X
	AND #$F0
	BNE loc_03_BC2D
	JSR Obj_4E_Sub5
	BEQ loc_03_BC2D
	JSR Object_FindFreeSlot
	LDA #$02
	STA Objects_SpriteAttr2,X
	LDA #$8A
	STA Objects_ID,X
	LDA Scroll_X
	CLC
	ADC #$FF
	STA a:Objects_X,X
	LDA Scroll_XHi
	ADC #$00
	STA a:Objects_XHi,X
	LDA Scroll_Y
	CLC
	ADC #$28
	STA a:Objects_Y,X
	LDA #$00
	ADC #$00
	STA a:Objects_YHi,X
	LDA #$E0
	STA a:Objects_YVel,X
	LDA #$80
	STA Sound_RequestSFX1
	LDX Object_Slot
loc_03_BC2D:
	JSR Object_PlayerDistX
	LDA Objects_SharedData65,Y
	STA Objects_SpriteAttr,X
	JSR Object_MoveXY
	LDA Objects_Collision,X
	AND #$08
	BEQ loc_03_BC43
	LDA #$01
	STA Objects_YVel,X
loc_03_BC43:
	LDA Objects_Collision,X
	AND #$04
	BEQ loc_03_BC4C
	JSR Object_LandOnFloor
loc_03_BC4C:
	LDA a:Objects_Var2,X
	AND #$F0
	STA Temp_00
	LDA $7C23,X
	AND #$F0
	CMP Temp_00
	BEQ loc_03_BC68
	LDA #$05
	STA Temp_00
	JSR Obj_4E_Sub3
	LDA #$02
	STA Objects_Var5,X
loc_03_BC68:
	JSR Obj_4E_Sub1
	LDA $0762,X
	BEQ loc_03_BC73
	JSR Obj_4E_Sub2
loc_03_BC73:
	LDA a:Objects_Var2,X
	AND #$0F
	JSR JumpTable_Dispatch
Obj_4E_Main_Table:
	.word loc_03_BCE3
	.word Obj_4E_Main_Table_01
	.word Obj_4E_Main_Table_02
	.word Obj_4E_Main_Table_03
	.word Obj_4E_Main_Table_04
	.word Obj_4E_Main_Table_05
	.word loc_03_BDD3
	.word Obj_4E_Main_Table_07
Obj_4E_Sub1:
	JSR Object_DrawPrepare
	LDX Object_Slot
	LDA Objects_Var5,X
	ASL A
	STA Temp_0D
	LDA Objects_Var6,X
	CLC
	ADC #$03
	ASL A
	STA Temp_0E
	LDA Objects_SpriteAttr,X
	AND #$80
	BEQ loc_03_BCB0
	LDA Temp_0D
	PHA
	LDA Temp_0E
	STA Temp_0D
	PLA
	STA Temp_0E
loc_03_BCB0:
	LDX Temp_0D
	JSR Object_DrawSpritePair
	LSR Temp_04
	TYA
	CLC
	ADC #$08
	TAY
	LDA Temp_00
	CLC
	ADC #$10
	STA Temp_00
	LDX Temp_0E
	JSR Object_DrawSpritePair
	LDX Object_Slot
	RTS
Obj_4E_Main_Table_07:
	JSR Objects_SharedSub61
	BCC Obj_4E_Sub2
	LDA a:Objects_Var2,X
	AND #$F0
	STA a:Objects_Var2,X
Obj_4E_Sub2:
	LDA #$FF
	STA a:Objects_ScreenX,X
	STA a:Objects_ScreenY,X
	RTS
Obj_4E_Data3:
	.byte $0C, $F4
loc_03_BCE3:
	LDA Objects_Var3,X
	AND #$80
	EOR #$80
	ORA #$4B
	STA Objects_Var3,X
loc_03_BCEF:
	AND #$80
	ROL A
	ROL A
	TAY
	LDA Obj_4E_Data3,Y
	STA a:Objects_XVel,X
	LDA a:Objects_Var2,X
	AND #$F0
	ORA #$01
	STA a:Objects_Var2,X
Obj_4E_Main_Table_01:
	DEC Objects_Var3,X
	LDA Objects_Var3,X
	AND #$7F
	BEQ loc_03_BCE3
	LSR A
	LSR A
	AND #$01
	STA Objects_Var6,X
	LDA Random_Bytes+1
	CMP #$F0
	BCS loc_03_BD21
	RTS
Obj_4E_Data4:
	.byte $02, $03, $04, $04
loc_03_BD21:
	AND #$03
	TAY
	LDA Obj_4E_Data4,Y
	STA Temp_00
Obj_4E_Sub3:
	LDA a:Objects_Var2,X
	AND #$F0
	ORA Temp_00
	STA a:Objects_Var2,X
	LDA #$00
	STA a:Objects_Var1,X
	LDA #$00
	STA a:Objects_XVel,X
	RTS
Obj_4E_Main_Table_02:
	LDA a:Objects_Var1,X
	BNE loc_03_BD4C
	INC a:Objects_Var1,X
	LDA #$D8
	STA a:Objects_YVel,X
	RTS
loc_03_BD4C:
	LDA Objects_Collision,X
	AND #$04
	BEQ loc_03_BD5D
loc_03_BD52:
	LDA #$01
	STA a:Objects_Var1,X
	LDA Objects_Var3,X
	JMP loc_03_BCEF
loc_03_BD5D:
	RTS
Obj_4E_Main_Table_03:
	LDA a:Objects_Var1,X
	BNE loc_03_BD6E
	LDA Random_Bytes+1
	AND #$1F
	CLC
	ADC #$10
	STA a:Objects_Var1,X
loc_03_BD6E:
	DEC a:Objects_Var1,X
	BEQ loc_03_BD52
	RTS
Obj_4E_Main_Table_04:
	LDA a:Objects_Var1,X
	BNE loc_03_BD83
	LDA #$01
	STA Objects_Var5,X
	LDA #$18
	STA a:Objects_Var1,X
loc_03_BD83:
	DEC a:Objects_Var1,X
	LDA a:Objects_Var1,X
	BEQ loc_03_BD98
	CMP #$08
	BNE loc_03_BD97
	LDA #$90
	STA Sound_RequestSFX
	JSR Obj_4E_Sub4
loc_03_BD97:
	RTS
loc_03_BD98:
	LDA #$00
	STA Objects_Var5,X
	BEQ loc_03_BD52
Obj_4E_Main_Table_05:
	LDA a:Objects_Var1,X
	BNE loc_03_BD83
	LDA $7C23,X
	AND #$F0
	TAY
	ORA #$05
	STA a:Objects_Var2,X
	TYA
	LSR A
	LSR A
	LSR A
	LSR A
	TAY
	LDA Obj_4E_Data1,Y
	STA $07D2
	LDA #$20
	STA a:Objects_Var1,X
	STA $0762,X
	DEC a:Objects_Var1,X
	BNE loc_03_BDD2
	LDA a:Objects_Var2,X
	AND #$F0
	ORA #$01
	STA a:Objects_Var2,X
loc_03_BDD2:
	RTS
loc_03_BDD3:
	LDA a:Objects_Var1,X
	BNE loc_03_BE2B
	LDA Objects_State,X
	CMP #$02
	BEQ loc_03_BE20
	JSR Obj_4E_Sub1
	LDA a:Objects_YHi,X
	BEQ loc_03_BE1F
	LDA a:Objects_Y,X
	AND #$F0
	CMP #$C0
	BNE loc_03_BE1F
	LDA $0787
	BPL loc_03_BDF8
	JMP Object_Delete
loc_03_BDF8:
	LDA $1E
	CMP #$03
	BNE loc_03_BE0B
	LDA #<Level_Event544
	STA FarCall_Target
	LDA #>Level_Event544
	STA FarCall_Target+1
	LDA #.bank(Level_Event544)
	JMP FarCall_MapC000
loc_03_BE0B:
	LDA World_Current
	CMP #$09
	BEQ loc_03_BE1A
	LDA Music_RequestB
	ORA #$04
	STA Music_RequestB
loc_03_BE1A:
	LDA #$02
	STA Objects_State,X
loc_03_BE1F:
	RTS
loc_03_BE20:
	JSR Objects_SharedSub1
	BNE loc_03_BE2A
	LDA #$40
	STA a:Objects_Var1,X
loc_03_BE2A:
	RTS
loc_03_BE2B:
	DEC a:Objects_Var1,X
	BNE loc_03_BE2A
	LDA World_Current
	CMP #$09
	BNE loc_03_BE4B
	LDA #$00
	STA Temp_00
	LDA #<Objects_SharedSub96
	STA FarCall_Target
	LDA #>Objects_SharedSub96
	STA FarCall_Target+1
	LDA #.bank(Objects_SharedSub96)
	JSR FarCall_MapA000
	JMP Object_Delete
loc_03_BE4B:
	JMP Objects_SharedSub74
Obj_4E_Data5:
	.byte $E8, $18
Obj_4E_Data6:
	.byte $01, $01, $00, $01, $00, $00
Obj_4E_Sub4:
	LDY #$04
loc_03_BE58:
	LDA Objects_State,Y
	BEQ loc_03_BE61
	DEY
	BPL loc_03_BE58
	RTS
loc_03_BE61:
	TYA
	TAX
	JSR Object_ClearVars
	LDX Object_Slot
	LDA #$02
	STA Objects_State,Y
	LDA #$01
	STA Objects_SpriteAttr2,Y
	LDA #$32
	STA Objects_ID,Y
	LDA a:Objects_Var2,X
	AND #$F0
	LSR A
	LSR A
	LSR A
	STA Temp_00
	LDA Random_Bytes+1
	AND #$01
	ORA Temp_00
	TAX
	LDA Obj_4E_Data6,X
	STA Objects_Frame,Y
	LDX Object_Slot
	LDA Objects_Y,X
	STA a:Objects_Y,Y
	LDA Objects_YHi,X
	STA a:Objects_YHi,Y
	LDA Objects_X,X
	STA a:Objects_X,Y
	LDA Objects_XHi,X
	STA a:Objects_XHi,Y
	LDA Objects_SpriteAttr,X
	LDX #$00
	AND #$40
	BEQ loc_03_BEAF
	INX
loc_03_BEAF:
	LDA Obj_4E_Data5,X
	STA a:Objects_XVel,Y
	LDX Object_Slot
	RTS
Obj_4E_Sub5:
	LDY #$04
loc_03_BEBA:
	LDA Objects_State,Y
	BEQ loc_03_BEC7
	LDA Objects_ID,Y
	CMP #$8A
	BNE loc_03_BEC7
	RTS
loc_03_BEC7:
	DEY
	BPL loc_03_BEBA
	RTS
Objects_SharedSub74:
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
Obj_48_Init:
	LDY #$04
loc_03_BEE3:
	CPY Object_Slot
	BEQ loc_03_BEF9
	LDA Objects_State,Y
	BEQ loc_03_BEF9
	LDA Objects_ID,Y
	CMP #$48
	BNE loc_03_BEF9
	LDA #$00
	STA Objects_State,X
	RTS
loc_03_BEF9:
	DEY
	BPL loc_03_BEE3
	LDA #$FF
	STA Objects_Var5,X
	RTS
Obj_48_Main:
	LDA Objects_Var2,X
	JSR JumpTable_Dispatch
Obj_48_Main_Table:
	.word Obj_48_Main_Table_00
	.word Obj_48_Main_Table_01
	.word Obj_48_Main_Table_02
Obj_48_Data1:
	.byte $0F, $0F, $00, $0F
Obj_48_Main_Table_00:
	LDA Frame_Counter
	AND #$07
	BNE loc_03_BF41
	LDA #$1F
	STA Temp_00
loc_03_BF1B:
	LDA Temp_00
	BEQ loc_03_BF25
	AND #$0F
	CMP #$04
	BCC loc_03_BF39
loc_03_BF25:
	LDA Temp_00
	TAY
	AND #$03
	TAX
	LDA $07B3,Y
	SEC
	SBC #$10
	BPL loc_03_BF36
	LDA Obj_48_Data1,X
loc_03_BF36:
	STA $07B3,Y
loc_03_BF39:
	DEC Temp_00
	BPL loc_03_BF1B
	LDA #$00
	LDX Object_Slot
loc_03_BF41:
	RTS
Obj_48_Main_Table_01:
	LDA #$1F
	STA Temp_00
loc_03_BF46:
	LDA Temp_00
	BEQ loc_03_BF50
	AND #$0F
	CMP #$04
	BCC loc_03_BF64
loc_03_BF50:
	LDA Temp_00
	TAY
	LDA $07B3,Y
	CLC
	ADC #$10
	CMP $7C43,Y
	BCC loc_03_BF61
	LDA $7C43,Y
loc_03_BF61:
	STA $07B3,Y
loc_03_BF64:
	DEC Temp_00
	BPL loc_03_BF46
	LDA Objects_Timer,X
	BNE loc_03_BF7A
	DEC Objects_Var1,X
	BMI loc_03_BF78
	DEC Objects_Timer,X
	LDA #$00
	BEQ loc_03_BF7A
loc_03_BF78:
	INC Objects_Var2,X
loc_03_BF7A:
	LDY a:Objects_Var1,X
	BEQ loc_03_BF83
	LDX #$00
	BEQ loc_03_BF8A
loc_03_BF83:
	LDX #$00
	CMP #$80
	BCS loc_03_BF8A
	INX
loc_03_BF8A:
	AND Obj_48_Data2,X
	BNE loc_03_BF94
	LDA #$10
	STA Sound_RequestSFX
loc_03_BF94:
	LDX Object_Slot
	RTS
Obj_48_Data2:
	.byte $1F, $0F
Obj_48_Main_Table_02:
	LDA Block_ChangeType
	BNE loc_03_BFC4
	LDA #$00
	STA Objects_Var2,X
	LDA Objects_Var5,X
	STA $0522
	LDA Objects_Var6,X
	STA $0523
	LDA Objects_Var3,X
	STA $0520
	LDA Objects_Var7,X
	STA $0521
	LDA #$13
	STA Block_ChangeType
	LDA #$FF
	STA Objects_Var5,X
loc_03_BFC4:
	RTS
; No caller found.
Unused_03_BFC5:
	LDA $799C
	CMP #$04
	BNE loc_03_BFE0
	LDY #$00
	LDA $0779
	CMP #$FF
	BNE loc_03_BFD6
	DEY
loc_03_BFD6:
	CLC
	ADC Objects_Y,X
	STA Objects_Y,X
	TYA
	ADC Objects_YHi,X
	STA Objects_YHi,X
loc_03_BFE0:
	RTS
	.res 31, $FF
