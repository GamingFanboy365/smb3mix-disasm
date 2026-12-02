; Bank 5 ($05), mapped at $A000-$BFFF
; ROM file offset $0A010

.segment "PRG05"

ObjGroup5_Init:
	.word Obj_90_Init
	.word Obj_90_Init
	.word Obj_90_Init
	.word Obj_93_Init
	.word Obj_94_Init
	.word Obj_94_Init
	.word Obj_94_Init
	.word Obj_94_Init
	.word Obj_98_Init
	.word Obj_98_Init
	.word Obj_98_Init
	.word Obj_98_Init
	.word Object_DoNothing
	.word Obj_9D_Init
	.word Obj_9E_Init
	.word Obj_9F_Init
	.word Obj_A0_Init
	.word Obj_A1_Init
	.word Obj_A2_Init
	.word Obj_A3_Init
	.word Obj_A0_Init
	.word Obj_A1_Init
	.word Obj_A2_Init
	.word Obj_A3_Init
	.word Object_DoNothing
	.word Object_DoNothing
	.word Object_DoNothing
	.word Object_DoNothing
	.word Obj_AC_Init
	.word Obj_AD_Init
	.word Obj_AE_Init
	.word Obj_AF_Init
	.word Obj_B0_Init
	.word Obj_B1_Init
	.word Obj_B2_Init
	.word Obj_B3_Init
ObjGroup5_Main:
	.word Obj_90_Main
	.word Obj_91_Main
	.word Obj_92_Main
	.word Obj_92_Main
	.word Obj_94_Main
	.word Obj_94_Main
	.word Obj_94_Main
	.word Obj_94_Main
	.word Obj_98_Main
	.word Obj_98_Main
	.word Obj_98_Main
	.word Obj_98_Main
	.word Object_DoNothing
	.word Obj_9D_Main
	.word Obj_9E_Main
	.word Obj_9F_Main
	.word Obj_A0_Main
	.word Obj_A0_Main
	.word Obj_A0_Main
	.word Obj_A0_Main
	.word Obj_A0_Main
	.word Obj_A0_Main
	.word Obj_A0_Main
	.word Obj_A0_Main
	.word Obj_A8_Main
	.word Obj_A8_Main
	.word Object_DoNothing
	.word Object_DoNothing
	.word Obj_9D_Main
	.word Obj_AD_Main
	.word Obj_AE_Main
	.word Obj_AF_Main
	.word Obj_B0_Main
	.word Obj_9D_Main
	.word Obj_9D_Main
	.word Obj_B3_Main
ObjGroup5_AttrWords:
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
	.byte $00, $00, $00, $00, $00, $00, $00, $00
ObjGroup5_Attr1:
	.byte $00, $00, $00, $00, $12, $12, $12, $12, $17, $17, $17, $17, $00, $19, $15, $15
	.byte $16, $16, $15, $15, $16, $16, $15, $15, $30, $30, $02, $32, $51, $15, $36, $17
	.byte $37, $51, $19, $11
ObjGroup5_Attr2:
	.byte $00, $00, $00, $00, $15, $15, $15, $15, $21, $21, $21, $21, $00, $00, $00, $14
	.byte $11, $11, $11, $11, $11, $11, $11, $11, $00, $00, $00, $14, $14, $14, $A4, $14
	.byte $01, $00, $00, $B0
ObjGroup5_Attr3:
	.byte $05, $05, $05, $05, $8A, $8A, $8A, $8A, $05, $05, $05, $05, $00, $A5, $A5, $05
	.byte $25, $25, $25, $25, $25, $25, $25, $25, $85, $85, $85, $85, $A5, $05, $85, $85
	.byte $85, $A5, $A5, $A5
ObjGroup5_CHRBank:
	.byte $CF, $CF, $CF, $CF, $00, $00, $00, $00, $1F, $1F, $1F, $1F, $00, $B7, $00, $0E
	.byte $CF, $CF, $CF, $CF, $CF, $CF, $CF, $CF, $5A, $5A, $36, $36, $B7, $36, $36, $32
	.byte $36, $B7, $B7, $0B
ObjGroup5_Attr4:
	.byte $00, $00, $00, $00, $00, $00, $00, $00, $05, $05, $05, $05, $00, $00, $12, $01
	.byte $27, $27, $27, $27, $27, $27, $27, $27, $00, $00, $00, $00, $00, $05, $00, $05
	.byte $05, $00, $00, $05
ObjGroup5_Attr5:
	.byte $00, $00, $00, $00, $00, $00, $00, $00, $06, $06, $06, $06, $10, $22, $10, $54
	.byte $34, $34, $34, $34, $44, $44, $44, $44, $10, $10, $7C, $7A, $10, $6A, $62, $5A
	.byte $1E, $10, $22, $16
ObjGroup5_SpriteTiles:
	.byte $AD, $AD, $AF, $AF, $AD, $AD, $A9, $AB, $AD, $AF, $A1, $A3, $A5, $A7, $81, $83
	.byte $8D, $8D, $8F, $8F, $B5, $B5, $BD, $BD, $BB, $BB, $BD, $BD, $99, $99, $A5, $A7
	.byte $A5, $A7, $DD, $71, $DF, $71, $D9, $71, $DB, $71, $CD, $D3, $CF, $D5, $71, $71
	.byte $71, $71, $CB, $D1, $E1, $E1, $E3, $E3, $E5, $E5, $E3, $E3, $E1, $E1, $71, $71
	.byte $E5, $E5, $71, $71, $F1, $F3, $E3, $E3, $F5, $F7, $E3, $E3, $F1, $F3, $71, $71
	.byte $F5, $F7, $71, $71, $B1, $B3, $B5, $B7, $B1, $B3, $99, $99, $9B, $9B, $93, $93
	.byte $95, $95, $81, $81, $83, $83, $85, $85, $87, $87, $91, $93, $8D, $8F, $89, $8B
	.byte $B3, $B5, $97, $9B, $99, $99, $9B, $97, $99, $99, $A5, $A7, $A9, $71
Obj_9E_Init:
	LDA Objects_X,X
	CLC
	ADC #$08
	STA Objects_X,X
	LDA Objects_Y,X
	STA Objects_Var1,X
	LDA Objects_YHi,X
	STA Objects_Var2,X
	RTS
Obj_9E_Data1:
	.byte $F0, $DC, $D0, $C8, $C0, $B8, $B2, $AC, $A6, $A0, $9A, $96, $92, $8C, $88, $84
	.byte $80, $04, $08, $0C, $10, $14
Obj_9E_Main:
	LDA CHRBank_Regs+4
	CMP #$1F
	BEQ loc_05_A260
	LDY #$12
	STY CHRBank_Regs+4
loc_05_A260:
	LDA Objects_Timer,X
	BEQ loc_05_A275
	STA Objects_OffscreenH,X
	CMP #$01
	BNE loc_05_A274
Obj_9E_Sub1:
	JSR Object_CalcOffscreenH
	LDA #$13
	JSR Objects_SharedSub8
loc_05_A274:
	RTS
loc_05_A275:
	LDA Objects_Frozen
	BEQ loc_05_A27C
	JMP loc_05_A301
loc_05_A27C:
	JSR Object_PlayerContact
	LDA #$00
	LDY Objects_YVel,X
	BMI loc_05_A287
	LDA #$80
loc_05_A287:
	STA Objects_SpriteAttr,X
	LDA Frame_Counter
	AND #$03
	BNE loc_05_A29F
	INC Objects_Frame,X
	LDA Objects_Frame,X
	CMP #$03
	BNE loc_05_A29F
	LDA #$00
	STA Objects_Frame,X
loc_05_A29F:
	LDA Objects_YVel,X
	BMI loc_05_A2E9
	JSR Object_DetectCollisions
	LDA $04A0
	CMP #$DA
	BEQ loc_05_A2B1
	CMP #$94
	BNE loc_05_A2E9
loc_05_A2B1:
	LDA Objects_Y,X
	SEC
	SBC Objects_Var1,X
	STA Temp_00
	LDA Objects_YHi,X
	SBC Objects_Var2,X
	LSR A
	ROR Temp_00
	LDA Temp_00
	LSR A
	LSR A
	LSR A
	TAY
	LDA Obj_9E_Data1,Y
	BMI loc_05_A2CF
	STA Objects_Timer4,X
	LDA #$80
loc_05_A2CF:
	STA Objects_YVel,X
	LDA Objects_Y,X
	PHA
	SBC #$04
	STA Objects_Y,X
	JSR Obj_9E_Sub1
	PLA
	STA Objects_Y,X
	LDA Random_Bytes+1,X
	AND #$3F
	ORA #$40
	STA Objects_Timer,X
	RTS
loc_05_A2E9:
	JSR Object_MoveY
	LDA Objects_Timer4,X
	BNE loc_05_A2FE
	LDA Objects_YVel,X
	BMI loc_05_A2F9
	CMP #$70
	BCS loc_05_A2FE
loc_05_A2F9:
	CLC
	ADC #$02
	STA Objects_YVel,X
loc_05_A2FE:
	JSR Object_DeleteIfOffscreen
loc_05_A301:
	JMP Object_DrawMirrored
Obj_B3_Data1:
	.byte $0A, $F6
Obj_94_Data1:
	.byte $00, $F0, $00, $10
Obj_94_Data2:
	.byte $10, $00, $F0, $00
Obj_94_Data3:
	.byte $FF, $00, $10, $0F
Obj_94_Data4:
	.byte $FF, $00, $00, $00
Obj_94_Data5:
	.byte $00, $FF, $00, $10
Obj_94_Data6:
	.byte $00, $FF, $00, $00
Obj_94_Init:
	LDA Objects_ID,X
	PHA
	ASL A
	AND #$02
	STA Objects_Var5,X
	PLA
	AND #$02
	STA Objects_Var6,X
	LDA #$03
	STA Temp_0E
loc_05_A332:
	LDY Temp_0E
	JSR Obj_94_Sub1
	BCS loc_05_A33D
	DEC Temp_0E
	BNE loc_05_A332
loc_05_A33D:
	LDA Temp_0E
	STA Objects_Var1,X
	RTS
Obj_94_Main:
	LDA #$86
	STA CHRBank_Regs+4
	LDA Objects_Var1,X
	PHA
	PHA
	CLC
	ADC Objects_Var5,X
	AND #$03
	TAY
	LDA Obj_94_Data1,Y
	LDY Objects_Var6,X
	BEQ loc_05_A35B
	ASL A
loc_05_A35B:
	STA Objects_XVel,X
	PLA
	TAY
	LDA Obj_94_Data2,Y
	LDY Objects_Var6,X
	BEQ loc_05_A368
	ASL A
loc_05_A368:
	STA Objects_YVel,X
	JSR Objects_SharedSub15
	JSR Object_PlayerInteract
	JSR Object_MoveX
	JSR Object_MoveYCapped
	JSR Object_DrawMirrored
	PLA
	TAY
	AND #$01
	BEQ loc_05_A384
	LDA Objects_X,X
	JMP loc_05_A386
loc_05_A384:
	LDA Objects_Y,X
loc_05_A386:
	AND #$0F
	BNE loc_05_A3A3
	JSR Obj_94_Sub1
	BCS loc_05_A3A3
	LDA Objects_Var1,X
	CLC
	ADC #$01
	AND #$03
	STA Objects_Var1,X
	JMP loc_05_A3C2
Obj_94_Data7:
	.byte $04, $02, $08, $01, $04, $01, $08, $02
loc_05_A3A3:
	JSR Object_DetectCollisions
	LDA Objects_Var5,X
	ASL A
	STA Temp_00
	LDA Objects_Var1,X
	CLC
	ADC Temp_00
	TAY
	LDA Objects_Collision,X
	AND Obj_94_Data7,Y
	BEQ loc_05_A3C2
	LDA Objects_Var1,X
	SEC
	SBC #$01
	AND #$03
	STA Objects_Var1,X
loc_05_A3C2:
	LDA Frame_Counter
	LSR A
	LSR A
	AND #$01
	STA Objects_Frame,X
	RTS
Obj_94_Sub1:
	TYA
	PHA
	CLC
	ADC Objects_Var5,X
	AND #$03
	TAY
	LDA Objects_X,X
	CLC
	ADC Obj_94_Data3,Y
	STA $04A5
	LDA Objects_XHi,X
	ADC Obj_94_Data4,Y
	STA $04A4
	PLA
	TAY
	LDA Objects_Y,X
	CLC
	ADC Obj_94_Data5,Y
	STA $04A3
	LDA Objects_YHi,X
	ADC Obj_94_Data6,Y
	STA $04A2
	JSR Object_ProbeTile
	LDY Level_Tileset
	CPY #$02
	BNE loc_05_A40C
	LDA $E5
	SEC
	SBC #$8A
	CMP #$FE
	BCS loc_05_A41D
loc_05_A40C:
	LDA $E5
	CMP #$85
	BEQ loc_05_A41D
	PHA
	ASL A
	ROL A
	ROL A
	AND #$03
	TAY
	PLA
	CMP $7CE3,Y
loc_05_A41D:
	RTS
Obj_B3_Init:
	JSR Object_PlayerDistX
	LDA Obj_B3_Data1,Y
	STA Objects_XVel,X
	RTS
Obj_B3_Data2:
	.byte $03, $01, $02, $01
Obj_B3_Main:
	LDA $055B
	LSR A
	LSR A
	AND #$03
	STA Objects_Frame,X
	TAY
	LDA Obj_B3_Data2,Y
	STA Objects_SpriteAttr2,X
	JSR Object_Draw
	LDA Sprite_RAM+2,Y
	AND #$3F
	STA Sprite_RAM+2,Y
	ORA #$C0
	STA Sprite_RAM+6,Y
	LDA Objects_State,X
	CMP #$02
	BNE loc_05_A482
	LDA Objects_Frozen
	BNE loc_05_A482
	LDA Frame_Counter
	LSR A
	NOP
	NOP
	AND #$01
	STA Objects_Frame,X
	JSR Object_DeleteIfOffscreen
	JSR Object_PlayerContact
	JSR Object_MoveXY
	LDA Objects_Collision,X
	AND #$04
	BEQ loc_05_A487
	JSR Object_LandOnFloor
	LDA Objects_Timer,X
	BNE loc_05_A482
	LDA $07A6
	CMP Objects_Var2,X
	BEQ loc_05_A482
	JSR Obj_B3_Sub1
loc_05_A482:
	LDA $07A6
	STA Objects_Var2,X
loc_05_A487:
	LDA Objects_Collision,X
	AND #$03
	BEQ Obj_B0_Init
Obj_B3_Sub1:
	LDA #$20
	STA Objects_Timer,X
	JSR Object_TurnAround
	JSR Object_MoveX
	JSR Object_MoveX
Obj_B0_Init:
	RTS
Obj_B0_Main:
	JSR Object_DeleteIfOffscreen
	JSR Obj_B0_Sub1
	LDA Objects_State,X
	CMP #$02
	BNE Obj_B0_Init
	LDA Objects_Frozen
	BNE Obj_B0_Init
	JSR Object_MoveX
	JMP Object_PlayerContact
Obj_B0_Sub1:
	LDA #$00
	STA Objects_Frame,X
	STA Objects_SpriteAttr,X
	LDA Objects_OffscreenH,X
	STA Object_LastCollision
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
	JSR Object_DrawByFrame
	PLA
	STA Objects_XHi,X
	PLA
	STA Objects_X,X
	JSR Object_CalcScreenPos
	LDA Objects_OffscreenV,X
	BNE loc_05_A52E
	LDA Objects_ScreenY,X
	STA Temp_00
	LDY Objects_SpriteOffset,X
	LDA Object_LastCollision
	BMI loc_05_A4F8
	LDA Temp_00
	CLC
	ADC #$08
	STA Sprite_RAM+16,Y
loc_05_A4F8:
	LDA Object_LastCollision
	AND #$10
	BNE loc_05_A507
	LDA Temp_00
	CLC
	ADC #$08
	STA Sprite_RAM+20,Y
loc_05_A507:
	LDA #$83
	STA Sprite_RAM+10,Y
	STA Sprite_RAM+14,Y
	LDA #$A3
	STA Sprite_RAM+17,Y
	LDA #$B1
	STA Sprite_RAM+21,Y
	LDA #$03
	STA Sprite_RAM+18,Y
	STA Sprite_RAM+22,Y
	LDX Object_Slot
	LDA Objects_ScreenX,X
	STA Sprite_RAM+19,Y
	CLC
	ADC #$18
	STA Sprite_RAM+23,Y
loc_05_A52E:
	RTS
Obj_9D_Init:
	LDA Objects_Y,X
	CLC
	ADC #$0F
	STA Objects_Y,X
	LDA Objects_YHi,X
	ADC #$00
	STA Objects_YHi,X
	RTS
Obj_B2_Init:
	DEC Objects_Y,X
	LDA Objects_Y,X
	CMP #$FF
	BNE loc_05_A547
	DEC Objects_YHi,X
loc_05_A547:
	RTS
Obj_9D_Data1:
	.byte $78, $08, $08, $60, $02, $02
Obj_9D_Data2:
	.byte $FF, $00, $01, $02, $01, $00
Obj_9D_Main:
	JSR Object_DeleteIfOffscreen
	LDA Objects_Frozen
	BNE loc_05_A584
	LDA Objects_Timer,X
	BNE loc_05_A584
	INC Objects_Var2,X
	LDA Objects_Var2,X
	CMP #$06
	BCC loc_05_A56A
	LDA #$00
loc_05_A56A:
	STA Objects_Var2,X
	TAY
	LDA Obj_9D_Data1,Y
	STA Objects_Timer,X
	CPY #$03
	BNE loc_05_A584
	LDA $04E3
	BNE loc_05_A584
	LDA Sound_RequestSFX3
	ORA #$02
	STA Sound_RequestSFX3
loc_05_A584:
	LDA Objects_ID,X
	CMP #$9D
	BEQ loc_05_A592
	CMP #$B2
	BEQ loc_05_A5FB
	JMP loc_05_A686
loc_05_A592:
	LDA Objects_X,X
	PHA
	LDY Objects_Var2,X
	BEQ loc_05_A5F7
	LDA $055B
	LSR A
	CPY #$03
	BEQ loc_05_A5A4
	LSR A
	LSR A
	LSR A
loc_05_A5A4:
	LSR A
	LDA #$00
	BCC loc_05_A5AB
	LDA #$40
loc_05_A5AB:
	STA Objects_SpriteAttr,X
	CPY #$03
	BEQ loc_05_A5C0
	LDA #$04
	LDY Objects_SpriteAttr,X
	BEQ loc_05_A5BB
	LDA #$FC
loc_05_A5BB:
	CLC
	ADC Objects_X,X
	STA Objects_X,X
loc_05_A5C0:
	LDY Objects_Var2,X
	LDA Obj_9D_Data2,Y
	PHA
	STA Objects_Frame,X
	JSR Object_DrawByFrame
	PLA
	CLC
	ADC #$06
	STA Objects_Frame,X
	LDA Objects_Y,X
	PHA
	SEC
	SBC #$10
	STA Objects_Y,X
	LDA Objects_YHi,X
	PHA
	SBC #$00
	STA Objects_YHi,X
	LDA Objects_SpriteOffset,X
	CLC
	ADC #$10
	STA Objects_SpriteOffset,X
	JSR Object_Draw
	PLA
	STA Objects_YHi,X
	PLA
	STA Objects_Y,X
	JSR Obj_9D_Sub1
loc_05_A5F7:
	PLA
	STA Objects_X,X
	RTS
loc_05_A5FB:
	LDA #$80
	STA Objects_SpriteAttr,X
	LDA Objects_X,X
	PHA
	LDY Objects_Var2,X
	BEQ loc_05_A66A
	LDA $055B
	LSR A
	CPY #$03
	BEQ loc_05_A612
	LSR A
	LSR A
	LSR A
loc_05_A612:
	LSR A
	LDA #$80
	BCC loc_05_A619
	LDA #$C0
loc_05_A619:
	STA Objects_SpriteAttr,X
	CPY #$03
	BEQ loc_05_A630
	LDA Objects_SpriteAttr,X
	ASL A
	ASL A
	LDA #$04
	BCC loc_05_A62B
	LDA #$FC
loc_05_A62B:
	CLC
	ADC Objects_X,X
	STA Objects_X,X
loc_05_A630:
	LDY Objects_Var2,X
	LDA Obj_9D_Data2,Y
	PHA
	STA Objects_Frame,X
	JSR Object_DrawByFrame
	PLA
	CLC
	ADC #$06
	STA Objects_Frame,X
	LDA Objects_Y,X
	PHA
	CLC
	ADC #$20
	STA Objects_Y,X
	LDA Objects_YHi,X
	PHA
	ADC #$00
	STA Objects_YHi,X
	LDA Objects_SpriteOffset,X
	CLC
	ADC #$10
	STA Objects_SpriteOffset,X
	JSR Object_Draw
	PLA
	STA Objects_YHi,X
	PLA
	STA Objects_Y,X
	JSR Object_CalcScreenPos
	JSR Obj_9D_Sub1
loc_05_A66A:
	PLA
	STA Objects_X,X
loc_05_A66D:
	RTS
Obj_9D_Data3:
	.byte $71, $71, $71, $F3, $F5, $F7, $01, $01, $71, $E9, $EB, $ED, $EF, $F1, $01, $01
	.byte $FF, $C1, $C3, $C5, $C7, $C9, $01, $01
loc_05_A686:
	LDA #$00
	STA Temp_0F
	LDY Objects_Var2,X
	BEQ loc_05_A66D
	LDA Obj_9D_Data2,Y
	STA Objects_Frame,X
	JSR Object_CalcScreenPos
	LDA Objects_ScreenY,X
	SEC
	SBC #$01
	STA Temp_00
	LDA Objects_ScreenX,X
	STA Temp_01
loc_05_A6A2:
	LDA Temp_01
	JSR Obj_9D_Sub2
	BCS loc_05_A70A
	LDA Temp_0F
	ASL A
	ASL A
	ADC Objects_SpriteOffset,X
	TAY
	LDA Temp_00
	STA Sprite_RAM,Y
	LDA Temp_01
	STA Sprite_RAM+3,Y
	LDA $055B
	STA Temp_02
	LDA Objects_Var2,X
	LSR Temp_02
	CMP #$03
	BEQ loc_05_A6CE
	LSR Temp_02
	LSR Temp_02
	LSR Temp_02
loc_05_A6CE:
	LSR Temp_02
	PHP
	LDA Objects_ID,X
	TAX
	LDA #$01
	CPX #$B1
	BNE loc_05_A6DD
	LDA #$41
loc_05_A6DD:
	PLP
	BCC loc_05_A6E2
	ORA #$81
loc_05_A6E2:
	STA Sprite_RAM+2,Y
	LDX Object_Slot
	LDA Temp_0F
	STA Temp_0E
	LDA Objects_ID,X
	CMP #$B1
	BNE loc_05_A6F9
	LDA #$05
	SEC
	SBC Temp_0F
	STA Temp_0E
loc_05_A6F9:
	LDA Objects_Frame,X
	ASL A
	ASL A
	ASL A
	ADC Temp_0E
	TAX
	LDA Obj_9D_Data3,X
	STA Sprite_RAM+1,Y
	LDX Object_Slot
loc_05_A70A:
	LDA Temp_01
	CLC
	ADC #$08
	STA Temp_01
	INC Temp_0F
	LDA Temp_0F
	CMP #$06
	BNE loc_05_A6A2
Obj_9D_Sub1:
	LDA Objects_Var2,X
	CMP #$03
	BNE loc_05_A722
	JSR Object_PlayerContact
loc_05_A722:
	RTS
Obj_A3_Init:
	LDY #$21
	LDA #$10
	BNE loc_05_A72D
Obj_A1_Init:
	LDY #$19
	LDA #$08
loc_05_A72D:
	CLC
	ADC Objects_Y,X
	STA Objects_Y,X
	LDA #$80
	STA Objects_SpriteAttr,X
	BNE loc_05_A73F
Obj_A2_Init:
	LDY #$21
	BNE loc_05_A73F
Obj_A0_Init:
	LDY #$19
loc_05_A73F:
	LDA Objects_Y,X
	STA Objects_Var1,X
	TYA
	STA $0774,X
	SEC
	SBC #$10
	STA Objects_Var5,X
	LDA Objects_YHi,X
	STA Objects_Var4,X
	LDA Objects_X,X
	CLC
	ADC #$08
	STA Objects_X,X
	RTS
Obj_A0_Data1:
	.byte $00, $01, $00, $01, $80, $81, $80, $81
Obj_A0_Data2:
	.byte $40, $00
Obj_A0_Data3:
	.byte $00, $80
Obj_A0_Main:
	JSR Object_DeleteIfOffscreen
	LDA Objects_Var2,X
	LDY Objects_SpriteAttr,X
	BPL loc_05_A773
	CLC
	ADC #$02
loc_05_A773:
	AND #$03
	BNE loc_05_A782
	JSR Object_CalcScreenPos
	LDA #$01
	STA Objects_OffscreenH,X
	JMP loc_05_A894
loc_05_A782:
	JSR Object_PlayerDistX
	LDA Objects_SpriteAttr,X
	AND #$BF
	ORA Obj_A0_Data2,Y
	STA Objects_SpriteAttr,X
	LDA Objects_SpriteOffset,X
	CLC
	ADC #$08
	STA Objects_SpriteOffset,X
	LDA Objects_Var3,X
	LSR A
	LSR A
	LSR A
	AND #$01
	STA Objects_Frame,X
	LDA Objects_ID,X
	SEC
	SBC #$A0
	TAY
	LDA Obj_A0_Data1,Y
	STA Objects_Var6,X
	AND #$01
	STA Temp_01
	LDA Objects_Var1,X
	SEC
	SBC Objects_Y,X
	LDY Temp_01
	BEQ loc_05_A7C5
	CMP Objects_Var5,X
	BCC loc_05_A7CF
	BCS loc_05_A7C9
loc_05_A7C5:
	CMP #$11
	BCS loc_05_A7CF
loc_05_A7C9:
	INC Objects_Frame,X
	INC Objects_Frame,X
loc_05_A7CF:
	JSR Object_DrawByFrame
	JSR Object_PlayerDistY
	STY Temp_00
	LDY Objects_SpriteOffset,X
	LDA Objects_Var6,X
	BMI loc_05_A802
	LDA Objects_SpriteAttr,X
	BMI loc_05_A7F3
	LDA Sprite_RAM+2,Y
	AND #$BF
	STA Sprite_RAM+2,Y
	ORA #$40
	STA Sprite_RAM+6,Y
	BNE loc_05_A817
loc_05_A7F3:
	LDA Sprite_RAM+10,Y
	AND #$BF
	STA Sprite_RAM+10,Y
	ORA #$40
	STA Sprite_RAM+14,Y
	BNE loc_05_A833
loc_05_A802:
	LDA Objects_SpriteAttr,X
	BMI loc_05_A823
	LDX Temp_00
	LDA Sprite_RAM+2,Y
	AND #$7F
	ORA Obj_A0_Data3,X
	STA Sprite_RAM+2,Y
	STA Sprite_RAM+6,Y
loc_05_A817:
	LDA #$02
	STA Sprite_RAM+10,Y
	LDA #$42
	STA Sprite_RAM+14,Y
	BNE loc_05_A83D
loc_05_A823:
	LDX Temp_00
	LDA Sprite_RAM+10,Y
	AND #$7F
	ORA Obj_A0_Data3,X
	STA Sprite_RAM+10,Y
	STA Sprite_RAM+14,Y
loc_05_A833:
	LDA #$82
	STA Sprite_RAM+2,Y
	LDA #$C2
	STA Sprite_RAM+6,Y
loc_05_A83D:
	LDX Object_Slot
	LDA Objects_OffscreenV,X
	BNE loc_05_A894
	LDA #$01
	STA Temp_00
	LDA Objects_Var6,X
	AND #$01
	BEQ loc_05_A854
	LDA Objects_Var5,X
	STA Temp_00
loc_05_A854:
	LDA Objects_OffscreenH,X
	BMI loc_05_A865
	LDA Objects_Var1,X
	SEC
	SBC Temp_00
	SEC
	SBC Camera_Y
	STA $01F8,Y
loc_05_A865:
	LDA Objects_OffscreenH,X
	AND #$40
	BNE loc_05_A878
	LDA Objects_Var1,X
	SEC
	SBC Temp_00
	SEC
	SBC Camera_Y
	STA $01FC,Y
loc_05_A878:
	LDA #$77
	STA $01F9,Y
	STA $01FD,Y
	LDA #$22
	STA $01FA,Y
	STA $01FE,Y
	LDA Sprite_RAM+3,Y
	STA $01FB,Y
	LDA Sprite_RAM+7,Y
	STA $01FF,Y
loc_05_A894:
	LDA Objects_Frozen
	BEQ loc_05_A899
	RTS
loc_05_A899:
	JSR Object_PlayerContact
	INC Objects_Var3,X
	LDA Objects_Var2,X
	AND #$03
	JSR JumpTable_Dispatch
Obj_A0_Main_Table:
	.word Obj_A0_Main_Table_00
	.word Obj_A0_Main_Table_01
	.word Obj_A0_Main_Table_02
	.word Obj_A0_Main_Table_03
Obj_A0_Main_Table_01:
	LDA Objects_Var1,X
	SEC
	SBC $0774,X
	PHA
	LDA Objects_Var4,X
	SBC #$00
	STA Temp_00
	PLA
	CMP Objects_Y,X
	LDA Temp_00
	SBC Objects_YHi,X
	BCS loc_05_A91F
	LDA #$F0
	BNE loc_05_A8E1
Obj_A0_Main_Table_03:
	LDA Objects_Y,X
	CLC
	ADC #$01
	PHA
	LDA Objects_YHi,X
	ADC #$00
	STA Temp_00
	PLA
	CMP Objects_Var1,X
	LDA Temp_00
	SBC Objects_Var4,X
	BCS loc_05_A91F
	LDA #$10
loc_05_A8E1:
	STA Objects_YVel,X
	JMP Object_MoveY
Obj_A0_Main_Table_02:
	LDA Objects_Var6,X
	BPL loc_05_A903
	LDA Objects_SpriteAttr,X
	BMI loc_05_A903
	LDA #$00
	STA Objects_Var3,X
	LDA Objects_Timer,X
	CMP #$10
	BEQ loc_05_A900
	CMP #$40
	BNE loc_05_A903
loc_05_A900:
	JSR Obj_A0_Sub1
loc_05_A903:
	LDA Objects_Timer,X
	BNE loc_05_A968
	LDA Objects_SpriteAttr,X
	BPL loc_05_A91F
	LDA Objects_Var6,X
	LSR A
	BCS loc_05_A91F
	JSR Object_PlayerDistX
	LDA Temp_0F
	CLC
	ADC #$1B
	CMP #$37
	BCC loc_05_A92E
loc_05_A91F:
	INC Objects_Var2,X
	LDA #$30
	LDY Objects_ID,X
	CPY #$A4
	BCC loc_05_A92B
	ASL A
loc_05_A92B:
	STA Objects_Timer,X
loc_05_A92E:
	RTS
Obj_A0_Main_Table_00:
	LDA Objects_Var6,X
	BPL loc_05_A94C
	LDA Objects_SpriteAttr,X
	BPL loc_05_A94C
	LDA #$00
	STA Objects_Var3,X
	LDA Objects_Timer,X
	CMP #$10
	BEQ loc_05_A949
	CMP #$40
	BNE loc_05_A94C
loc_05_A949:
	JSR Obj_A0_Sub1
loc_05_A94C:
	LDA Objects_Timer,X
	BNE loc_05_A968
	LDA Objects_SpriteAttr,X
	BMI loc_05_A91F
	LDA Objects_Var6,X
	LSR A
	BCS loc_05_A91F
	JSR Object_PlayerDistX
	LDA Temp_0F
	CLC
	ADC #$1B
	CMP #$37
	BCS loc_05_A91F
loc_05_A968:
	RTS
Objects_SharedData82:
	.byte $0B, $05
Objects_SharedData83:
	.byte $0B, $0E
Obj_A0_Sub1:
	LDY #$00
	LDA Objects_SpriteAttr,X
	BPL loc_05_A976
	LDY #$10
loc_05_A976:
	STY Temp_00
	LDY #$03
	JSR ExtraObj_FindSlotBelow
Objects_SharedSub79:
	LDA Objects_X,X
	CLC
	ADC #$03
	STA ExtraObj_X,Y
Objects_SharedSub80:
	LDA Objects_Y,X
	CLC
	ADC Temp_00
	STA ExtraObj_Y,Y
	LDA Objects_YHi,X
	ADC #$00
	STA Objects_Var3+5,Y
	LDA #$05
	STA ExtraObj_ID,Y
	STY Temp_00
	JSR Object_PlayerDistY
	STY Temp_05
	JSR Object_PlayerDistX
	STY Temp_06
	LDX #$00
	LDA Temp_0F
	CLC
	ADC #$50
	CMP #$A0
	BCC loc_05_A9B1
	INX
loc_05_A9B1:
	LDY Temp_00
	LDA Objects_SharedData82,X
	LSR Temp_05
	BCC loc_05_A9BD
	JSR Math_Negate
loc_05_A9BD:
	STA ExtraObj_XVel,Y
	LDA Objects_SharedData83,X
	LSR Temp_06
	BCC loc_05_A9CA
	JSR Math_Negate
loc_05_A9CA:
	STA ExtraObj_YVel,Y
	LDA #$00
	STA ExtraObj_YFrac,Y
	STA ExtraObj_XFrac,Y
	LDX Object_Slot
	RTS
Obj_9D_Sub2:
	STX Temp_03
	STY Temp_02
	STA Temp_01
	LDX Object_Slot
	LDA Objects_OffscreenV,X
	BNE loc_05_A9FA
	LDY #$40
	LDA Objects_ScreenX,X
	BMI loc_05_A9ED
	LDY #$C0
loc_05_A9ED:
	CPY Temp_01
	EOR Objects_OffscreenH,X
	BMI loc_05_A9F8
	BCC loc_05_A9FA
	BCS loc_05_A9FD
loc_05_A9F8:
	BCC loc_05_A9FD
loc_05_A9FA:
	SEC
	BCS loc_05_A9FE
loc_05_A9FD:
	CLC
loc_05_A9FE:
	LDY Temp_02
	LDA Temp_01
	LDX Temp_03
	RTS
Obj_AC_Init:
	DEC Objects_Y,X
	LDY Objects_Y,X
	INY
	BNE Obj_B1_Init
	DEC Objects_YHi,X
Obj_B1_Init:
	RTS
Obj_AD_Data1:
	.byte $60, $20
Obj_AD_Init:
	INC Objects_Var2,X
Obj_AD_Sub1:
	JSR Object_PlayerDistX
	LDA Obj_AD_Data1,Y
	STA Objects_SpriteAttr,X
	RTS
Obj_AD_Data2:
	.byte $00, $20, $16, $20, $20, $10
Obj_AD_Main:
	LDA Objects_State,X
	CMP #$02
	BEQ loc_05_AA2D
	JMP loc_05_ABB5
loc_05_AA2D:
	LDA Objects_SpriteAttr,X
	ORA #$20
	STA Objects_SpriteAttr,X
	JSR Object_DeleteIfOffscreen
	LDA Objects_SpriteOffset,X
	CLC
	ADC #$08
	STA Objects_SpriteOffset,X
	JSR Object_Draw
	LDA Objects_Frame,X
	CMP #$01
	BNE loc_05_AA73
	JSR Object_IsOffscreen
	BNE loc_05_AA73
	LDA Objects_ScreenY,X
	SEC
	SBC #$08
	STA $01F8,Y
	LDA Objects_SpriteAttr,X
	ASL A
	ASL A
	LDA #$00
	BCS loc_05_AA63
	LDA #$08
loc_05_AA63:
	CLC
	ADC Objects_ScreenX,X
	STA $01FB,Y
	LDA #$A1
	STA $01F9,Y
	LDA #$01
	STA $01FA,Y
loc_05_AA73:
	LDA Objects_Frozen
	BNE loc_05_AAB4
	JSR Obj_AD_Sub3
	LDA Objects_Var1,X
	JSR JumpTable_Dispatch
Obj_AD_Main_Table:
	.word Obj_AD_Main_Table_00
	.word loc_05_AAA5
	.word Obj_AD_Main_Table_02
	.word Obj_AD_Main_Table_03
	.word Obj_AD_Main_Table_04
	.word Obj_AD_Main_Table_05
	.word Obj_AD_Main_Table_06
Obj_AD_Main_Table_00:
	LDA Objects_Timer,X
	BNE loc_05_AAB4
	JSR Obj_AD_Sub1
	LDA Objects_Y,X
	CLC
	ADC #$08
	AND #$F0
	SEC
	SBC #$06
	STA Objects_Y,X
	BCS loc_05_AAA5
	DEC Objects_YHi,X
loc_05_AAA5:
	LDA Objects_Timer,X
	BNE loc_05_AAB4
	INC Objects_Var1,X
	LDY Objects_Var1,X
	LDA Obj_AD_Data2,Y
	STA Objects_Timer,X
loc_05_AAB4:
	RTS
Obj_AD_Main_Table_02:
	LDA #$00
	JSR Obj_AD_Sub2
	LDA Objects_Timer,X
	LSR A
	BCS loc_05_AAC9
	DEC Objects_Y,X
	LDY Objects_Y,X
	INY
	BNE loc_05_AAC9
	DEC Objects_YHi,X
loc_05_AAC9:
	RTS
Obj_AD_Main_Table_03:
	LDA #$01
Obj_AD_Sub2:
	STA Objects_Frame,X
	JMP loc_05_AAA5
Obj_AD_Main_Table_04:
	LDA #$02
	JSR Obj_AD_Sub2
	LDA Objects_Timer,X
	CMP #$1F
	BNE loc_05_AAE1
	JSR Obj_AD_Sub4
loc_05_AAE1:
	RTS
Obj_AD_Main_Table_05:
	LDA Objects_Timer,X
	BNE loc_05_AAFB
	LDA Objects_Var2,X
	BNE loc_05_AAF1
	LDA #$00
	STA Objects_State,X
	RTS
loc_05_AAF1:
	LDA #$00
	STA Objects_Var1,X
	LDA #$40
	STA Objects_Timer,X
	RTS
loc_05_AAFB:
	INC Objects_Y,X
	BNE loc_05_AB01
	INC Objects_YHi,X
loc_05_AB01:
	LDA #$00
	STA Objects_Frame,X
	RTS
Obj_AD_Main_Table_06:
	LDA Objects_Timer,X
	BNE loc_05_AB12
	LDA #$06
	STA Objects_State,X
	RTS
loc_05_AB12:
	LDA #$03
	STA Objects_Frame,X
	RTS
Obj_AD_Sub3:
	LDA Objects_Var1,X
	CMP #$06
	BEQ loc_05_AB64
	INC $05D4
	JSR Object_PlayerInteract
	DEC $05D4
	LDA $0788,X
	BEQ loc_05_AB64
	LDA Player_YVel
	BMI loc_05_AB64
	CMP #$10
	BCS loc_05_AB46
	LDA #$00
	STA Player_InAir
	LDA Objects_Y,X
	SEC
	SBC #$1F
	STA Player_Y
	LDA Objects_YHi,X
	SBC #$00
	STA Player_YHi
	RTS
loc_05_AB46:
	LDA #$06
	STA Objects_Var1,X
	LDA #$0C
	STA Objects_Timer,X
	LDA #$D0
	STA Player_YVel
	LDA Sound_RequestSFX1
	ORA #$08
	STA Sound_RequestSFX1
	LDA $05D4
	INC $05D4
	JSR Object_AwardPoints
loc_05_AB64:
	RTS
Obj_AD_Data3:
	.byte $00, $F0, $E0, $F0, $00, $F0, $E0, $F0
Obj_AD_Sub4:
	JSR ExtraObj_FindSlot
	LDA Objects_Y,X
	SEC
	SBC #$08
	STA ExtraObj_Y,Y
	LDA Objects_YHi,X
	SBC #$00
	STA Objects_Var3+5,Y
	LDA Objects_X,X
	STA ExtraObj_X,Y
	LDA $79A9
	CMP #$0E
	LDA #$10
	BCC loc_05_AB8F
	LDA #$18
loc_05_AB8F:
	STA Temp_02
	LDA Objects_SpriteAttr,X
	ASL A
	ASL A
	STY Temp_00
	LDA Temp_02
	BCS loc_05_AB9E
	LDA #$F0
loc_05_AB9E:
	STA ExtraObj_YVel,Y
	LDA Random_Bytes+1,X
	AND #$07
	TAY
	LDA Obj_AD_Data3,Y
	LDY Temp_00
	STA ExtraObj_XVel,Y
	LDA #$0A
	STA ExtraObj_ID,Y
	RTS
loc_05_ABB5:
	LDY #$02
	LDA $055B
	AND #$10
	BEQ loc_05_ABBF
	INY
loc_05_ABBF:
	TYA
	STA Objects_Frame,X
	LDA #$20
	STA Objects_SpriteAttr,X
	JMP Objects_SharedSub17
Obj_AE_Init:
	LDA Objects_Y,X
	SEC
	SBC #$01
	STA Objects_Y,X
	LDA Objects_YHi,X
	SBC #$00
	STA Objects_YHi,X
loc_05_ABD8:
	RTS
	.byte $60, $70, $80, $90, $A0, $B0, $C0, $D0
Obj_AE_Main:
	JSR Object_DeleteIfOffscreen
	JSR Object_Draw
	LDA Objects_OffscreenH,X
	PHA
	ASL A
	ASL A
	STA Objects_OffscreenH,X
	LDA Objects_X,X
	PHA
	CLC
	ADC #$10
	STA Objects_X,X
	LDA Objects_XHi,X
	PHA
	ADC #$00
	STA Objects_XHi,X
	LDA Objects_SpriteOffset,X
	CLC
	ADC #$08
	STA Objects_SpriteOffset,X
	JSR Object_Draw
	PLA
	STA Objects_XHi,X
	PLA
	STA Objects_X,X
	PLA
	STA Objects_OffscreenH,X
	JSR Object_CalcScreenPos
	LDA Objects_Frozen
	BNE loc_05_ABD8
	LDA Objects_XVel,X
	BEQ loc_05_AC45
	BPL loc_05_AC25
	JSR Math_Negate
loc_05_AC25:
	ASL A
	ASL A
	ASL A
	ASL A
	ADC #$60
	ADC Objects_Var4,X
	STA Objects_Var4,X
	BCC loc_05_AC45
	LDA Objects_XVel,X
	ASL A
	LDA #$01
	BCC loc_05_AC3C
	LDA #$FF
loc_05_AC3C:
	CLC
	ADC Objects_Frame,X
	AND #$03
	STA Objects_Frame,X
loc_05_AC45:
	LDA Objects_Var1,X
	BEQ loc_05_AC4C
	JMP loc_05_ACD3
loc_05_AC4C:
	LDA Frame_Counter
	AND #$07
	BNE loc_05_AC5E
	LDA Objects_XVel,X
	BEQ loc_05_AC5E
	BPL loc_05_AC5C
	INC Objects_XVel,X
	INC Objects_XVel,X
loc_05_AC5C:
	DEC Objects_XVel,X
loc_05_AC5E:
	JSR Obj_AE_Sub1
	JSR Object_DetectCollisions
	LDA $04A1
	CMP #$9D
	BNE loc_05_AC71
	LDA #$00
	STA Objects_XVel,X
	INC Objects_Collision,X
loc_05_AC71:
	JSR Obj_AE_Sub2
	JSR Object_MoveX
	LDA Objects_XVel,X
	BEQ loc_05_AC80
	LDA Objects_Timer,X
	BNE loc_05_ACD2
loc_05_AC80:
	JSR Object_CalcScreenPos
	JSR Object_HitTestPlayer1
	BCC loc_05_ACD2
	LDA Player_ScreenY
	ADC #$17
	CMP Objects_ScreenY,X
	BCS loc_05_ACB2
	LDA Player_YVel
	BMI loc_05_ACB1
	LDA Objects_Collision,X
	BNE loc_05_AC9C
	LDA #$05
	STA Objects_XVel,X
loc_05_AC9C:
	LDA #$10
	STA Objects_Timer,X
	STA $0404
	LDA #$00
	STA Player_YVel
	STA Player_InAir
	LDA Objects_Y,X
	SEC
	SBC #$1E
	STA Player_Y
loc_05_ACB1:
	RTS
loc_05_ACB2:
	LDA #$FC
	LDY Player_Power
	BNE loc_05_ACBA
	LDA #$0C
loc_05_ACBA:
	CLC
	ADC Player_ScreenY
	CMP Objects_ScreenY,X
	BCC loc_05_ACCE
	LDA Player_YVel
	BPL loc_05_ACCD
	LDA #$FB
	STA Objects_XVel,X
	LDA #$10
	STA Player_YVel
loc_05_ACCD:
	RTS
loc_05_ACCE:
	LDA #$00
	STA Player_XVel
loc_05_ACD2:
	RTS
loc_05_ACD3:
	JMP Object_MoveXY
Obj_AE_Sub1:
	LDA #$E2
	LDY Objects_XVel,X
	BEQ loc_05_AD0F
	BPL loc_05_ACE0
	LDA #$1E
loc_05_ACE0:
	LDY #$00
	CMP #$00
	BPL loc_05_ACE7
	DEY
loc_05_ACE7:
	STA Temp_00
	LDA Objects_X,X
	PHA
	CLC
	ADC Temp_00
	STA Objects_X,X
	LDA Objects_XHi,X
	PHA
	TYA
	ADC Objects_XHi,X
	STA Objects_XHi,X
	JSR Object_DetectCollisions
	PLA
	STA Objects_XHi,X
	PLA
	STA Objects_X,X
	LDA $04A1
	CMP #$9D
	BEQ loc_05_AD0F
	CMP #$81
	BEQ loc_05_AD0F
	INC Objects_Var1,X
loc_05_AD0F:
	RTS
Obj_AE_Sub2:
	LDA Objects_OffscreenV,X
	BNE Obj_AF_Init
	LDA Objects_OffscreenH,X
	AND #$C0
	CMP #$C0
	BEQ Obj_AF_Init
	JSR Object_CalcBoxB
	TXA
	BEQ Obj_AF_Init
	DEX
loc_05_AD25:
	LDA Objects_State,X
	CMP #$02
	BNE loc_05_AD7D
	LDA Objects_ID,X
	CMP #$AE
	BNE loc_05_AD7D
	LDA Objects_OffscreenV,X
	BNE loc_05_AD7D
	LDA Objects_OffscreenH,X
	AND #$C0
	CMP #$C0
	BEQ loc_05_AD7D
	JSR Object_CalcScreenPos
	JSR Object_CalcBoxA
	JSR Box_Overlap
	BCC loc_05_AD7D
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
	BNE loc_05_AD7D
	LSR Temp_01
	LDA #$FF
	BCS loc_05_AD6F
	LDA #$01
loc_05_AD6F:
	STX Temp_0F
	LDX Object_Slot
	STA Objects_XVel,X
	PHA
	LDX Temp_0F
	PLA
	EOR #$FF
	STA Objects_XVel,X
loc_05_AD7D:
	DEX
	BPL loc_05_AD25
	LDX Object_Slot
Obj_AF_Init:
	RTS
Obj_AF_Data1:
	.byte $08, $F8, $08, $F8
Obj_AF_Data2:
	.byte $40, $C0, $40, $C0
Obj_AF_Main:
	LDA Objects_State,X
	CMP #$02
	BEQ loc_05_AD9A
	LDA #$01
	STA Objects_Frame,X
	JMP Obj_AF_Sub3
loc_05_AD9A:
	JSR Object_DeleteIfOffscreen
	LDA Objects_Var4,X
	BEQ loc_05_ADA5
	JSR Object_PlayerContact
loc_05_ADA5:
	LDA Objects_Frozen
	BNE loc_05_ADBD
	LDY #$00
	BNE loc_05_ADC4
	LDA $077A
	BPL loc_05_ADB3
	DEY
loc_05_ADB3:
	CLC
	ADC Objects_X,X
	STA Objects_X,X
	TYA
	ADC Objects_XHi,X
	STA Objects_XHi,X
loc_05_ADBD:
	JSR Obj_AF_Sub3
	LDA Objects_Frozen
	BNE loc_05_ADF3
loc_05_ADC4:
	LDY #$00
	LDA Frame_Counter
	AND #$0C
	BEQ loc_05_ADCD
	INY
loc_05_ADCD:
	TYA
	STA Objects_Frame,X
	LDA Objects_Var4,X
	JSR JumpTable_Dispatch
Obj_AF_Main_Table:
	.word Obj_AF_Main_Table_00
	.word Obj_AF_Main_Table_01
	.word loc_05_AE87
	.word Obj_AF_Main_Table_03
	.word Obj_AF_Main_Table_04
	.word loc_05_AE87
	.word Obj_AF_Main_Table_06
Obj_AF_Main_Table_00:
	LDA #$00
	STA Objects_Frame,X
	LDA Objects_X,X
	CMP #$B0
	BCC loc_05_ADF3
	JSR Obj_AF_Sub1
loc_05_ADF3:
	RTS
Obj_AF_Main_Table_01:
	JSR Obj_AF_Sub2
	LDA Objects_Timer,X
	BNE loc_05_AE0C
	INC Objects_Var4,X
	LDA #$40
	STA Objects_YVel,X
	LDA #$14
	STA Objects_XVel,X
loc_05_AE07:
	LDA #$10
	STA Objects_Timer,X
loc_05_AE0C:
	RTS
Obj_AF_Main_Table_04:
	JSR Obj_AF_Sub2
	LDA Objects_Timer,X
	BNE loc_05_AE23
	INC Objects_Var4,X
	LDA #$40
	STA Objects_YVel,X
	LDA #$EC
	STA Objects_XVel,X
	JMP loc_05_AE07
loc_05_AE23:
	RTS
Obj_AF_Data3:
	.byte $40, $60, $80, $A0
Obj_AF_Main_Table_03:
	JSR Object_MoveX
	JSR Object_MoveY
	DEC Objects_YVel,X
	LDA Objects_Y,X
	CMP #$10
	BCS loc_05_AE59
	LDA #$10
	STA Objects_Y,X
	INC Objects_Var4,X
	LDA #$01
	STA $0774,X
	STA Objects_Var7+5,X
	LDA #$00
	STA Objects_XVel,X
	LDA #$C0
	STA Objects_YVel,X
loc_05_AE4D:
	LDA Random_Bytes+1,X
	AND #$03
	TAY
	LDA Obj_AF_Data3,Y
	STA Objects_Timer,X
loc_05_AE59:
	RTS
Obj_AF_Main_Table_06:
	JSR Object_MoveX
	JSR Object_MoveY
	DEC Objects_YVel,X
	LDA Objects_Y,X
	CMP #$10
	BCS loc_05_AE86
	LDA #$10
	STA Objects_Y,X
Obj_AF_Sub1:
	LDA #$01
	STA Objects_Var4,X
	LDA #$01
	STA $0774,X
	LDA #$00
	STA Objects_Var7+5,X
	LDA #$00
	STA Objects_XVel,X
	LDA #$C0
	STA Objects_YVel,X
	JMP loc_05_AE4D
loc_05_AE86:
	RTS
loc_05_AE87:
	LDA Objects_Timer,X
	BNE loc_05_AE97
	INC Objects_Var4,X
	LDY Objects_Var4,X
	LDA #$20
	STA Objects_Timer,X
loc_05_AE97:
	RTS
Obj_AF_Sub2:
	JSR Object_MoveX
	JSR Object_MoveY
	LDA Objects_Var7+5,X
	AND #$01
	TAY
	LDA Objects_XVel,X
	CMP Obj_AF_Data2,Y
	BNE loc_05_AEAF
	INC Objects_Var7+5,X
	INY
loc_05_AEAF:
	CLC
	ADC Obj_AF_Data1,Y
	STA Objects_XVel,X
	LDA $0774,X
	AND #$01
	TAY
	LDA Objects_YVel,X
	CMP Obj_AF_Data2,Y
	BNE loc_05_AEC6
	INC $0774,X
	INY
loc_05_AEC6:
	CLC
	ADC Obj_AF_Data1,Y
	STA Objects_YVel,X
loc_05_AECC:
	RTS
Obj_AF_Data4:
	.byte $97, $91
Obj_AF_Data5:
	.byte $08, $00
Obj_AF_Sub3:
	LDA Objects_SpriteAttr,X
	AND #$DF
	LDY Objects_Var4,X
	BNE loc_05_AEDD
	ORA #$20
loc_05_AEDD:
	STA Objects_SpriteAttr,X
	LDA Objects_OffscreenH,X
	STA Object_LastCollision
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
	JSR Object_CalcScreenPos
	LDY Objects_SpriteOffset,X
	LDA Objects_OffscreenV,X
	BNE loc_05_AECC
	LDA Objects_ScreenY,X
	STA Temp_00
	LDA Objects_Frame,X
	TAX
	LDA Object_LastCollision
	BMI loc_05_AF22
	LDA Temp_00
	CLC
	ADC Obj_AF_Data5,X
	STA Sprite_RAM+16,Y
loc_05_AF22:
	LDA Object_LastCollision
	AND #$10
	BNE loc_05_AF32
	LDA Temp_00
	CLC
	ADC Obj_AF_Data5,X
	STA Sprite_RAM+20,Y
loc_05_AF32:
	LDA Obj_AF_Data4,X
	STA Sprite_RAM+17,Y
	STA Sprite_RAM+21,Y
	LDA Sprite_RAM+2,Y
	AND #$7F
	STA Temp_0E
	STA Sprite_RAM+18,Y
	LDA Sprite_RAM+6,Y
	AND #$7F
	STA Temp_0F
	STA Sprite_RAM+22,Y
	LDX Object_Slot
	LDA Objects_ScreenX,X
	STA Temp_01
	STA Sprite_RAM+19,Y
	CLC
	ADC #$18
	STA Sprite_RAM+23,Y
	LDA Objects_Frame,X
	BEQ loc_05_AF9E
	JSR Object_FindFreeSlotRandom
	LDA Temp_00
	CLC
	ADC #$10
	STA Sprite_RAM,Y
	LDA Temp_01
	STA Sprite_RAM+3,Y
	LDA Temp_0E
	ORA #$80
	STA Sprite_RAM+2,Y
	LDA #$91
	STA Sprite_RAM+1,Y
	JSR Object_FindFreeSlotRandom
	LDA Temp_00
	CLC
	ADC #$10
	STA Sprite_RAM,Y
	LDA Temp_01
	CLC
	ADC #$18
	STA Sprite_RAM+3,Y
	LDA Temp_0F
	ORA #$80
	STA Sprite_RAM+2,Y
	LDA #$91
	STA Sprite_RAM+1,Y
loc_05_AF9E:
	RTS
Obj_A8_Data1:
	.byte $00, $F8, $00, $08
Obj_A8_Data2:
	.byte $F8, $00, $F8, $00
Obj_A8_Main:
	JSR Obj_A8_Sub1
	LDA Objects_ScreenY,X
	CMP #$C8
	BCC loc_05_AFB6
loc_05_AFB0:
	LDA #$00
	STA Objects_State,X
loc_05_AFB5:
	RTS
loc_05_AFB6:
	LDA Objects_Frozen
	BNE loc_05_AFB5
	LDA $055B
	AND #$03
	BNE loc_05_AFC5
	DEC Objects_Var1,X
	BEQ loc_05_AFB0
loc_05_AFC5:
	JSR Object_DeleteIfOffscreen
	LDY Objects_Var2,X
	LDA Obj_A8_Data1,Y
	STA Objects_XVel,X
	LDA Obj_A8_Data2,Y
	STA Objects_YVel,X
	JSR Object_MoveY
	JSR Object_MoveX
	JSR Object_HitTestPlayer1
	BCC loc_05_B054
	LDA Player_ScreenY
	CLC
	ADC #$18
	CMP Objects_ScreenY,X
	BCS loc_05_B055
	LDA Player_YVel
	BMI loc_05_B054
	LDY Objects_ID,X
	CPY #$A9
	BNE loc_05_B00A
	CMP #$10
	BCC loc_05_B00A
	LDA #$02
	STA Sound_RequestSFX6
	LDA #$08
	STA Objects_Timer,X
	LDA Objects_Var2,X
	CLC
	ADC #$01
	AND #$03
	STA Objects_Var2,X
loc_05_B00A:
	LDA #$00
	STA Player_YVel
	STA Player_InAir
	LDA #$01
	STA $07AE
	LDA Objects_Y,X
	SEC
	SBC #$1F
	STA Player_Y
	LDA Objects_YHi,X
	SBC #$00
	STA Player_YHi
	LDY #$00
	LDA $0746
	BPL loc_05_B02A
	DEY
loc_05_B02A:
	CLC
	ADC Player_X
	STA Player_X
	TYA
	ADC Player_XHi
	STA Player_XHi
	JSR Obj_A8_Sub2
	BCC loc_05_B054
	STA Temp_00
	LDA #$00
	STA Objects_State,X
	LDY Level_TilesetMinus1
	LDA Tileset_PropC,Y
	CMP #$FF
	BEQ loc_05_B054
	SEC
	SBC Temp_00
	CMP #$02
	BCS loc_05_B054
	JSR Player_Hurt
loc_05_B054:
	RTS
loc_05_B055:
	LDA #$F8
	LDY Player_Power
	BNE loc_05_B05D
	LDA #$08
loc_05_B05D:
	CLC
	ADC Player_ScreenY
	CMP Objects_ScreenY,X
	BCC loc_05_B06D
	LDA Player_YVel
	BPL loc_05_B06C
	LDA #$10
	STA Player_YVel
loc_05_B06C:
	RTS
loc_05_B06D:
	LDA Objects_XVel,X
	BEQ loc_05_B084
	LDA Player_X
	SEC
	SBC Objects_X,X
	EOR Objects_XVel,X
	BMI loc_05_B07F
	LDA Objects_XVel,X
	STA Player_XVel
	RTS
loc_05_B07F:
	LDA #$00
	STA Player_XVel
	RTS
loc_05_B084:
	JMP loc_05_B69C
Obj_A8_Data3:
	.byte $A3, $A5, $A7, $A9, $A3, $AB, $AD, $A9, $A3, $A5, $A7, $A9, $A9, $AD, $AB, $A3
	.byte $A3, $AF, $AF, $A9
Obj_A8_Data4:
	.byte $02, $02, $02, $42, $02
Obj_A8_Data5:
	.byte $02, $02, $04, $04
Obj_A8_Sub1:
	JSR Object_CalcScreenPos
	LDA Level_IsVertical
	BEQ loc_05_B0B3
	LDA #$00
	STA Objects_OffscreenH,X
	BEQ loc_05_B0B6
loc_05_B0B3:
	JSR Object_CalcOffscreenH
loc_05_B0B6:
	LDA Objects_Var1,X
	CMP #$20
	BCS loc_05_B0C8
	LSR A
	LSR A
	LSR A
	TAY
	LDA $055B
	AND Obj_A8_Data5,Y
	BEQ loc_05_B121
loc_05_B0C8:
	LDA Objects_ScreenX,X
	STA Temp_01
	LDY Objects_Var2,X
	LDA Objects_Timer,X
	BEQ loc_05_B0D5
	LDY #$04
loc_05_B0D5:
	STY Temp_02
	LDY Objects_SpriteOffset,X
	LDA #$00
	STA Temp_00
loc_05_B0DE:
	ASL Objects_OffscreenH,X
	BCS loc_05_B0E8
	LDA Objects_ScreenY,X
	STA Sprite_RAM,Y
loc_05_B0E8:
	LDA Temp_01
	STA Sprite_RAM+3,Y
	CLC
	ADC #$08
	STA Temp_01
	LDA Temp_02
	ASL A
	ASL A
	ADC Temp_00
	TAX
	LDA Obj_A8_Data3,X
	STA Sprite_RAM+1,Y
	LDX Temp_02
	LDA Obj_A8_Data4,X
	CPX #$04
	BNE loc_05_B110
	LDX Temp_00
	CPX #$02
	BNE loc_05_B110
	LDA #$42
loc_05_B110:
	STA Sprite_RAM+2,Y
	LDX Object_Slot
	INY
	INY
	INY
	INY
	INC Temp_00
	LDA Temp_00
	CMP #$04
	BNE loc_05_B0DE
loc_05_B121:
	RTS
Obj_A8_Sub2:
	LDA Level_IsVertical
	BNE loc_05_B12A
	CMP #$01
	RTS
loc_05_B12A:
	LDA #$06
	LDY $0565
	BNE loc_05_B135
	LDY Player_Power
	BNE loc_05_B137
loc_05_B135:
	LDA #$12
loc_05_B137:
	ADC Player_Y
	AND #$F0
	STA Temp_02
	LDA Player_YHi
	ADC #$00
	CMP #$10
	BCS loc_05_B166
	ADC #$60
	STA Temp_01
	LDA Player_X
	CLC
	ADC #$08
	LSR A
	LSR A
	LSR A
	LSR A
	ORA Temp_02
	STA Temp_00
	LDY #$00
	LDA (Temp_00),Y
	PHA
	ASL A
	ROL A
	ROL A
	AND #$03
	TAY
	PLA
	CMP $7CE7,Y
	RTS
loc_05_B166:
	CLC
	RTS
Obj_9F_Sub1:
	LDA #$00
	LDY Objects_XVel,X
	BMI loc_05_B170
	LDA #$40
loc_05_B170:
	STA Objects_SpriteAttr,X
	RTS
Obj_9F_Data1:
	.byte $08, $F8
Obj_9F_Init:
	JSR Object_PlayerDistX
	LDA Obj_9F_Data1,Y
	STA Objects_XVel,X
loc_05_B17E:
	RTS
Obj_9F_Main:
	LDA Objects_XVel,X
	BPL loc_05_B186
	JSR Math_Negate
loc_05_B186:
	CMP #$10
	LDA #$01
	BCC loc_05_B18E
	ADC #$00
loc_05_B18E:
	STA Objects_SpriteAttr2,X
	JSR Object_DeleteIfOffscreen
	JSR Obj_9F_Sub1
	LDA Objects_Var3,X
	LSR A
	LSR A
	LSR A
	AND #$01
	STA Objects_Frame,X
	JSR Object_Draw
	LDA Objects_Frozen
	BNE loc_05_B17E
	INC Objects_Var3,X
	JSR Object_MoveY
	JSR Object_MoveX
	LDA $0788,X
	STA Object_LastCollision
	INC $05D4
	JSR Object_PlayerContact
	DEC $05D4
	LDA $0788,X
	BEQ loc_05_B231
	CMP Object_LastCollision
	BEQ loc_05_B1D5
	LDA #$0C
	LDY Player_Power
	BEQ loc_05_B1D3
	LDA #$14
loc_05_B1D3:
	STA Objects_YVel,X
loc_05_B1D5:
	INC Objects_Var3,X
	INC Objects_Var3,X
	LDA #$F4
	LDY Player_Power
	BNE loc_05_B1E3
	LDA #$F0
loc_05_B1E3:
	CMP Objects_YVel,X
	BPL loc_05_B1EB
	DEC Objects_YVel,X
	DEC Objects_YVel,X
loc_05_B1EB:
	INC Objects_YVel,X
	LDA #$05
	STA $0404
	LDA Player_YVel
	BMI loc_05_B230
	LDY #$00
	LDA $0746
	BPL loc_05_B1FE
	DEY
loc_05_B1FE:
	CLC
	ADC Player_X
	STA Player_X
	TYA
	ADC Player_XHi
	STA Player_XHi
	LDA Objects_Y,X
	SEC
	SBC #$1B
	STA Player_Y
	LDA Objects_YHi,X
	SBC #$00
	STA Player_YHi
	LDA #$00
	STA Player_YVel
	STA Player_InAir
	LDA Pad_HeldNow
	AND #$03
	BNE loc_05_B230
	JSR Objects_SharedSub16
	LDA Player_XVel
	BEQ loc_05_B230
	BPL loc_05_B22E
	INC Player_XVel
	INC Player_XVel
loc_05_B22E:
	DEC Player_XVel
loc_05_B230:
	RTS
loc_05_B231:
	LDA Objects_YVel,X
	BEQ loc_05_B23D
	BPL loc_05_B23B
	INC Objects_YVel,X
	INC Objects_YVel,X
loc_05_B23B:
	DEC Objects_YVel,X
loc_05_B23D:
	RTS
Obj_93_Init:
	LDA #$02
	STA Objects_SpriteAttr,X
Obj_90_Init:
	LDA #$00
	STA $C6,X
	STA Objects_Var1,X
	STA Objects_Var4,X
	LDA Objects_Y,X
	SEC
	SBC #$0C
	STA Objects_Y,X
	LDA Objects_YHi,X
	SBC #$00
	STA Objects_YHi,X
	RTS
Obj_91_Main:
	LDA #$30
	STA Objects_Var1,X
Objects_SharedSub81:
	JSR Objects_SharedSub87
	JSR Objects_SharedSub84
	JSR Objects_SharedSub86
	JMP loc_05_B2F9
Obj_92_Data1:
	.byte $20, $50, $20, $50
Obj_92_Data2:
	.byte $F8, $08, $08, $F8
Obj_92_Data3:
	.byte $00, $40, $00, $C0
Obj_92_Main:
	JSR Objects_SharedSub81
	LDA Objects_Frozen
	BNE loc_05_B2A3
	LDA Objects_Var2,X
	AND #$01
	ORA Objects_SpriteAttr,X
	TAY
	LDA Objects_Timer,X
	BNE loc_05_B292
	LDA Obj_92_Data1,Y
	STA Objects_Timer,X
	INC Objects_Var2,X
loc_05_B292:
	AND #$00
	BNE loc_05_B2A3
	LDA Objects_Var1,X
	CMP Obj_92_Data3,Y
	BEQ loc_05_B2A3
	CLC
	ADC Obj_92_Data2,Y
	STA Objects_Var1,X
loc_05_B2A3:
	RTS
Objects_SharedData84:
	.byte $18, $18, $17, $17, $16, $15, $14, $13, $11, $0F, $0D, $0B, $09, $07, $05, $02
	.byte $00
Objects_SharedData85:
	.byte $00, $01, $01, $02, $FF, $FF, $FE, $00, $FF, $FF, $FE, $01, $01, $02
Obj_90_Data1:
	.byte $01, $FF
Obj_90_Data2:
	.byte $10, $F0
Obj_90_Main:
	LDA Objects_Timer,X
	BNE loc_05_B2EF
	LDA Frame_Counter
	AND #$01
	BNE loc_05_B2EF
	LDY Objects_Var4,X
	LDA Objects_XVel,X
	CLC
	ADC Obj_90_Data1,Y
	STA Objects_XVel,X
	CMP Obj_90_Data2,Y
	BNE loc_05_B2EF
	LDA Objects_Var4,X
	EOR #$01
	STA Objects_Var4,X
	LDA #$A0
	STA Objects_Timer,X
loc_05_B2EF:
	LDA #$00
	STA Objects_XVel,X
	JSR Obj_90_Sub1
	JSR Objects_SharedSub86
loc_05_B2F9:
	JSR Objects_SharedSub15
	LDA $0579
	BNE loc_05_B34E
	LDA Objects_ID,X
	SEC
	SBC #$90
	STA Temp_0E
	LDY #$06
loc_05_B30B:
	STY Temp_00
	CPY #$06
	BNE loc_05_B316
	LDA Temp_06
	JMP loc_05_B31D
loc_05_B316:
	TYA
	ASL A
	ASL A
	CLC
	ADC Objects_SpriteOffset,X
loc_05_B31D:
	STA Temp_0F
	LDA Player_Y
	SEC
	SBC Camera_Y
	CLC
	ADC #$18
	LDY Player_YVel
	BPL loc_05_B32F
	SEC
	SBC #$10
loc_05_B32F:
	LDY Temp_0F
	SEC
	SBC Sprite_RAM,Y
	CMP #$09
	BCS loc_05_B349
	LDA Player_X
	SEC
	SBC Scroll_X
	CLC
	ADC #$08
	SEC
	SBC Sprite_RAM+3,Y
	CMP #$09
	BCC loc_05_B34F
loc_05_B349:
	LDY Temp_00
	DEY
	BPL loc_05_B30B
loc_05_B34E:
	RTS
loc_05_B34F:
	LDA $F1
	BNE loc_05_B34E
	LDA Sprite_RAM,Y
	CMP #$F8
	BEQ loc_05_B349
	LDA Temp_0E
	BEQ loc_05_B3C7
	LDA Objects_Var1,X
	BNE loc_05_B38C
	LDA Player_YVel
	BPL loc_05_B36B
	LDA #$00
	STA Player_YVel
	RTS
loc_05_B36B:
	LDA Pad_HeldNow
	AND #$03
	BNE loc_05_B37D
	LDA Player_XVel
	BEQ loc_05_B37D
	BPL loc_05_B37B
	INC Player_XVel
	INC Player_XVel
loc_05_B37B:
	DEC Player_XVel
loc_05_B37D:
	LDA #$00
	STA Player_YVel
	STA Player_InAir
	JSR Objects_SharedSub83
	LDA #$10
	STA $0404
	RTS
loc_05_B38C:
	LDA Objects_Var1,X
	LDY Temp_00
	CPY #$04
	BCC loc_05_B396
	EOR #$80
loc_05_B396:
	ASL A
	BCS loc_05_B3BA
	LDA Temp_05
	ASL A
	ASL A
	ASL A
	STA Player_YVel
	LDA Temp_04
	EOR #$FF
Objects_SharedSub82:
	ASL A
	ASL A
	ASL A
	BPL loc_05_B3B1
	CMP #$C0
	BCS loc_05_B3B7
	LDA #$C0
	BNE loc_05_B3B7
loc_05_B3B1:
	CMP #$40
	BCC loc_05_B3B7
	LDA #$40
loc_05_B3B7:
	STA Player_XVel
	RTS
loc_05_B3BA:
	LDA Temp_04
	JSR Objects_SharedSub82
	LDA Temp_05
	ASL A
	ASL A
	ASL A
	STA Player_YVel
	RTS
loc_05_B3C7:
	LDY Temp_00
	LDA $C6,X
	CMP #$10
	BCC loc_05_B3D8
	CMP #$30
	BCS loc_05_B3D8
	TYA
	CLC
	ADC #$07
	TAY
loc_05_B3D8:
	LDA Player_YVel
	BMI loc_05_B3E2
	LDA Frame_Counter
	AND #$03
	BNE loc_05_B3F2
loc_05_B3E2:
	LDA Objects_SharedData85,Y
	LDY Player_YVel
	BPL loc_05_B3ED
	JSR Math_Negate
	ASL A
loc_05_B3ED:
	CLC
	ADC Objects_Var1,X
	STA Objects_Var1,X
loc_05_B3F2:
	LDA Temp_04
	EOR Temp_05
	BPL loc_05_B3FE
	LDA Temp_04
	BPL loc_05_B402
	BMI loc_05_B405
loc_05_B3FE:
	LDA Temp_04
	BPL loc_05_B405
loc_05_B402:
	JSR Math_Negate
loc_05_B405:
	LDY Player_YVel
	BPL loc_05_B414
	JSR Math_Negate
	ASL A
	STA Player_XVel
	LDA #$00
	STA Player_YVel
	RTS
loc_05_B414:
	LDY #$20
	STA Temp_00
	ASL Temp_00
	ROR A
	NOP
	NOP
	NOP
	NOP
	NOP
	NOP
	CLC
	ADC Player_XVel
	CLC
	ADC Objects_XVel,X
	STA Player_XVel
	BPL loc_05_B430
	JSR Math_Negate
	LDY #$E0
loc_05_B430:
	CMP #$20
	BCC loc_05_B436
	STY Player_XVel
loc_05_B436:
	LDA #$10
	STA Player_YVel
Objects_SharedSub83:
	LDY Temp_0F
	LDA Player_Y
	PHA
	LDA Sprite_RAM,Y
	CLC
	ADC Camera_Y
	SEC
	SBC #$18
	STA Player_Y
	PLA
	CMP Player_Y
	BCS loc_05_B452
	DEC Player_YHi
loc_05_B452:
	LDA #$08
	STA $0404
	RTS
Obj_90_Sub1:
	JSR Objects_SharedSub87
	LDA $C6,X
	CLC
	ADC #$07
	AND #$3F
	LDY Objects_Var1,X
	BMI loc_05_B475
	CMP #$10
	BCC loc_05_B481
	CMP #$18
	BCS loc_05_B475
	LDA #$08
	STA $C6,X
	JMP loc_05_B47D
loc_05_B475:
	AND #$20
	BEQ loc_05_B481
	LDA #$38
	STA $C6,X
loc_05_B47D:
	LDA #$00
	STA Objects_Var1,X
loc_05_B481:
	LDA Frame_Counter
	AND #$07
	BNE Objects_SharedSub84
	LDA Objects_Var1,X
	BEQ Objects_SharedSub84
	BMI loc_05_B491
	DEC Objects_Var1,X
	BPL Objects_SharedSub84
loc_05_B491:
	INC Objects_Var1,X
Objects_SharedSub84:
	LDA $C6,X
	AND #$0F
	TAY
	LDA Objects_SharedData84,Y
	STA Temp_09
	TYA
	EOR #$FF
	AND #$0F
	CLC
	ADC #$01
	TAY
	LDA Objects_SharedData84,Y
	STA Temp_08
	LDA $C6,X
	AND #$10
	BEQ loc_05_B4BB
	LDA Temp_08
	PHA
	LDA Temp_09
	STA Temp_08
	PLA
	STA Temp_09
loc_05_B4BB:
	LDA Temp_09
	CMP #$03
	BCS loc_05_B4CD
	LSR A
	STA Temp_01
	STA Temp_05
	LDA #$00
	STA Temp_03
	JMP loc_05_B4E9
loc_05_B4CD:
	LDY #$FF
	SEC
loc_05_B4D0:
	SBC #$03
	INY
	BCS loc_05_B4D0
	ADC #$03
	STA Temp_03
	STY Temp_01
	STY Temp_03
	STY Temp_05
	TAY
	BEQ loc_05_B4E9
	INC Temp_01
	DEY
	BEQ loc_05_B4E9
	INC Temp_05
loc_05_B4E9:
	LDA Temp_08
	CMP #$03
	BCS loc_05_B4FB
	LSR A
	STA Temp_00
	STA Temp_04
	LDA #$00
	STA Temp_02
	JMP loc_05_B515
loc_05_B4FB:
	LDY #$FF
	SEC
loc_05_B4FE:
	SBC #$03
	INY
	BCS loc_05_B4FE
	ADC #$03
	STY Temp_00
	STY Temp_02
	STY Temp_04
	TAY
	BEQ loc_05_B515
	INC Temp_00
	DEY
	BEQ loc_05_B515
	INC Temp_04
loc_05_B515:
	LDA $C6,X
	AND #$30
	BEQ loc_05_B53D
	CMP #$10
	BEQ loc_05_B526
	CMP #$30
	BEQ Objects_SharedSub85
	JSR Objects_SharedSub85
loc_05_B526:
	LDX #$01
loc_05_B528:
	LDA Temp_00,X
	JSR Math_Negate
	STA Temp_00,X
	LDA Temp_02,X
	JSR Math_Negate
	STA Temp_02,X
	LDA Temp_04,X
	JSR Math_Negate
	STA Temp_04,X
loc_05_B53D:
	LDX Object_Slot
	RTS
Objects_SharedSub85:
	LDX #$00
	BEQ loc_05_B528
Objects_SharedSub86:
	JSR Object_FindFreeSlotRandom
	JSR Objects_SharedSub88
	LDY Objects_SpriteOffset,X
	LDA Temp_0D
	STA Sprite_RAM,Y
	CLC
	ADC Temp_00
	STA Sprite_RAM+4,Y
	CLC
	ADC Temp_02
	STA Sprite_RAM+8,Y
	CLC
	ADC Temp_04
	STA Sprite_RAM+12,Y
	LDA Temp_0D
	SEC
	SBC Temp_00
	STA Sprite_RAM+16,Y
	SEC
	SBC Temp_02
	STA Sprite_RAM+20,Y
	SEC
	SBC Temp_04
	LDY Temp_06
	STA Sprite_RAM,Y
	LDY Objects_SpriteOffset,X
	LDA Temp_0E
	STA Sprite_RAM+3,Y
	CLC
	ADC Temp_01
	STA Sprite_RAM+7,Y
	CLC
	ADC Temp_03
	STA Sprite_RAM+11,Y
	CLC
	ADC Temp_05
	STA Sprite_RAM+15,Y
	LDA Temp_0E
	SEC
	SBC Temp_01
	STA Sprite_RAM+19,Y
	SEC
	SBC Temp_03
	STA Sprite_RAM+23,Y
	SEC
	SBC Temp_05
	LDY Temp_06
	STA Sprite_RAM+3,Y
	LDY Objects_SpriteOffset,X
	LDX #$06
loc_05_B5AF:
	CPX #$00
	BNE loc_05_B5B5
	LDY Temp_06
loc_05_B5B5:
	LDA Sprite_RAM,Y
	CMP #$C2
	BCS loc_05_B5C3
	LDA Temp_0C
	AND Objects_SharedData88,X
	BEQ loc_05_B5CA
loc_05_B5C3:
	LDA #$F8
	STA Sprite_RAM,Y
	BNE loc_05_B5DA
loc_05_B5CA:
	LDA #$01
	CPX #$06
	BNE loc_05_B5D2
	LDA #$02
loc_05_B5D2:
	STA Sprite_RAM+2,Y
	LDA #$ED
	STA Sprite_RAM+1,Y
loc_05_B5DA:
	INY
	INY
	INY
	INY
	DEX
	BPL loc_05_B5AF
	LDX Object_Slot
	RTS
Objects_SharedSub87:
	LDA Objects_Frozen
	BNE loc_05_B60A
	LDA a:Objects_Var1,X
	PHA
	ASL A
	ASL A
	ASL A
	ASL A
	CLC
	ADC Objects_Var5,X
	STA Objects_Var5,X
	PLA
	PHP
	LSR A
	LSR A
	LSR A
	LSR A
	CMP #$08
	BCC loc_05_B603
	ORA #$F0
loc_05_B603:
	PLP
	ADC $C6,X
	AND #$3F
	STA $C6,X
loc_05_B60A:
	RTS
Objects_SharedData86:
	.byte $05, $03, $01, $01, $03, $05
Objects_SharedData87:
	.byte $80, $40, $20, $10, $08, $04, $02
Objects_SharedData88:
	.byte $80, $40, $20, $02, $04, $08, $10
Objects_SharedSub88:
	LDA #$00
	STA Temp_0C
	STA Temp_0A
	LDA Temp_01
	CLC
	ADC Temp_03
	CLC
	ADC Temp_05
	STA Temp_0B
	PHA
	LDA Objects_X,X
	SEC
	SBC Temp_0B
	STA Temp_0B
	PLA
	BPL loc_05_B63C
	DEC Temp_0A
loc_05_B63C:
	LDA Objects_XHi,X
	SBC Temp_0A
	STA Temp_0A
	LDY #$00
loc_05_B644:
	LDA Temp_0B
	CMP Scroll_X
	LDA Temp_0A
	SBC Scroll_XHi
	BEQ loc_05_B655
	LDA Objects_SharedData87,Y
	ORA Temp_0C
	STA Temp_0C
loc_05_B655:
	STX Temp_0E
	LDX Objects_SharedData86,Y
	LDA Temp_00,X
	PHA
	CLC
	ADC Temp_0B
	STA Temp_0B
	LDX Temp_0E
	STY Temp_0F
	LDY #$00
	PLA
	BPL loc_05_B66C
	DEY
loc_05_B66C:
	TYA
	ADC Temp_0A
	STA Temp_0A
	LDY Temp_0F
	INY
	CPY #$07
	BNE loc_05_B644
	LDA Objects_X,X
	SEC
	SBC Scroll_X
	STA Temp_0E
	LDA Objects_Y,X
	SEC
	SBC Camera_Y
	STA Temp_0D
	LDA Objects_YHi,X
	ADC #$00
	CMP #$01
	BNE loc_05_B695
	LDA Temp_0D
	CMP #$E0
	BCC loc_05_B699
loc_05_B695:
	LDA #$FF
	STA Temp_0C
loc_05_B699:
	RTS
	.byte $04, $FC
loc_05_B69C:
	JSR Object_PlayerDistX
	INY
	LDA Pad_HeldNow
	AND #$03
	STA Temp_00
	LDA #$00
	CPY Temp_00
	BNE loc_05_B6AF
	LDA loc_05_B699,Y
loc_05_B6AF:
	STA Player_XVel
	RTS
Objects_Update_Sub1:
	JSR Objects_Update_Sub11
	LDA $0572
	BEQ loc_05_B6E8
	LDX #$06
	LDA Objects_State,X
	BEQ loc_05_B6CF
	INX
	LDA Objects_State,X
	BEQ loc_05_B6CF
	LDA #$00
	STA $0572
	JMP loc_05_B6E8
loc_05_B6CF:
	LDY #$06
	LDA $0573
	AND #$7F
	CMP #$02
	BMI loc_05_B6DC
	LDY #$1B
loc_05_B6DC:
	TYA
	STA Objects_ID,X
	LDA #$01
	STA Objects_State,X
	JMP loc_05_B6F3
loc_05_B6E8:
	LDA Level_IsVertical
	BEQ loc_05_B6F0
	JMP Objects_Update_Sub5
loc_05_B6F0:
	JMP Objects_Update_Sub2
loc_05_B6F3:
	RTS
Objects_Update_Data1:
	.byte $10
Objects_Update_Data2:
	.byte $E0
Objects_Update_Data3:
	.byte $01, $FF
Objects_Update_Sub2:
	LDY $5B
	LDA Scroll_X
	CLC
	ADC Objects_Update_Data1,Y
	AND #$F0
	STA Temp_05
	LDA Scroll_XHi
	ADC Objects_Update_Data3,Y
	STA Temp_06
	CMP $22
	BEQ loc_05_B714
	BCC loc_05_B714
	JMP loc_05_B867
loc_05_B714:
	LDX Temp_06
	LDA $7A2C,X
	BMI loc_05_B734
	STA Temp_01
	TAX
	ASL A
	CLC
	ADC Temp_01
	TAY
	DEY
	DEX
loc_05_B725:
	INX
	INY
	INY
	INY
	LDA $7A6C,Y
	LSR A
	LSR A
	LSR A
	LSR A
	CMP Temp_06
	BEQ loc_05_B735
loc_05_B734:
	RTS
loc_05_B735:
	LDA $7A6B,Y
	CMP #$FF
	BEQ loc_05_B734
	LDA Level_SpawnState,X
	CMP #$00
	BMI loc_05_B725
	LDA $7A6C,Y
	ASL A
	ASL A
	ASL A
	ASL A
	CMP Temp_05
	BNE loc_05_B725
	STX Temp_01
	STA Temp_00
	LDA $7A6B,Y
	CMP #$E0
	BCC loc_05_B75C
	JMP loc_05_B802
loc_05_B75C:
	CMP #$D4
	BNE loc_05_B773
	LDA $7A6D,Y
	PHA
	AND #$01
	TAX
	INX
	STX $7958
	PLA
	AND #$7F
	STA $7959
	BPL loc_05_B77E
loc_05_B773:
	CMP #$D3
	BNE loc_05_B78B
	TYA
	PHA
	JSR Objects_Update_Sub3
	PLA
	TAY
loc_05_B77E:
	LDX Temp_01
	LDA Level_SpawnState,X
	ORA #$80
	STA Level_SpawnState,X
	JMP loc_05_B725
loc_05_B78B:
	LDA $7A6B,Y
	CMP #$D6
	BNE loc_05_B79B
	LDA $7A6D,Y
	STA $7956
	JMP loc_05_B77E
loc_05_B79B:
	LDX #$02
loc_05_B79D:
	CMP Objects_Update_Data18,X
	BEQ loc_05_B7AA
	DEX
	BPL loc_05_B79D
	LDX Temp_01
	JMP loc_05_B7B4
loc_05_B7AA:
	TYA
	PHA
	JSR Objects_Update_Sub13
	PLA
	TAY
	JMP loc_05_B77E
loc_05_B7B4:
	CMP #$D9
	BNE loc_05_B7C3
	LDA $7A6D,Y
	STA $0549
	LDX Temp_01
	JMP loc_05_B725
loc_05_B7C3:
	CMP #$B4
	BCC loc_05_B7DD
	CMP #$BC
	BCC loc_05_B7D6
	SBC #$BC
	CLC
	ADC #$01
	JSR Objects_Update_Sub4
	JMP loc_05_B725
loc_05_B7D6:
	SEC
	SBC #$B3
	STA $055C
	RTS
loc_05_B7DD:
	CMP #$23
	BNE loc_05_B7F2
	LDX Player_Current
	LDA Player_Offset10,X
	TAX
	LDA $795B
	CMP $795C,X
	BEQ loc_05_B867
	BNE loc_05_B802
loc_05_B7F2:
	SEC
	SBC #$01
	CMP #$04
	BCS loc_05_B802
	TAX
	LDA $03FC
	AND BitMask_High4,X
	BNE loc_05_B867
loc_05_B802:
	LDX #$04
loc_05_B804:
	LDA Objects_State,X
	BEQ loc_05_B82D
	DEX
	BPL loc_05_B804
	LDA $7A6B,Y
	CMP #$41
	BNE loc_05_B817
	LDX #$05
	BNE loc_05_B82D
loc_05_B817:
	CMP #$23
	BNE loc_05_B81F
	LDX #$06
	BNE loc_05_B82D
loc_05_B81F:
	SEC
	SBC #$01
	CMP #$04
	BCS loc_05_B82A
	LDX #$06
	BNE loc_05_B82D
loc_05_B82A:
	JMP loc_05_B867
loc_05_B82D:
	LDA Temp_00
	STA Objects_X,X
	LDA Temp_06
	STA Objects_XHi,X
	INY
	LDA $7A6C,Y
	AND #$F0
	LSR A
	LSR A
	LSR A
	LSR A
	STA Objects_YHi,X
	LDA $7A6C,Y
	AND #$0F
	ASL A
	ASL A
	ASL A
	ASL A
	STA Objects_Y,X
	DEY
	DEY
	LDA $7A6C,Y
	STA Objects_ID,X
	LDY Temp_01
	LDA Level_SpawnState,Y
	ORA #$80
	STA Level_SpawnState,Y
	TYA
	STA Objects_SpawnIndex,X
	LDA #$01
	STA Objects_State,X
loc_05_B867:
	RTS
Objects_Update_Sub3:
	LDA $7A6D,Y
	CMP #$60
	BNE loc_05_B875
	LDA #$03
	STA $03D8
	RTS
loc_05_B875:
	PHA
	LDY #$14
	LDA #$00
loc_05_B87A:
	STA $799A,Y
	DEY
	BNE loc_05_B87A
	PLA
	PHA
	AND #$0F
	TAY
	PLA
	LSR A
	LSR A
	LSR A
	LSR A
	STA $799C
	CMP #$03
	BCS loc_05_B8A6
	CMP #$01
	BNE loc_05_B899
	TYA
	ORA #$10
	TAY
loc_05_B899:
	LDA #<Objects_Update_Sub14
	STA FarCall_Target
	LDA #>Objects_Update_Sub14
	STA FarCall_Target+1
	LDA #.bank(Objects_Update_Sub14)
	JSR FarCall_MapA000
loc_05_B8A6:
	STY $799D
	LDA Scroll_Y
	STA $79A8
	INC $0576
	RTS
	.byte $40, $00
Objects_Update_Sub4:
	STA Temp_0F
	TXA
	PHA
	LDA $79B7
	PHA
	LDA $79DF
	PHA
	LDX #$06
loc_05_B8C2:
	LDA $79B0,X
	STA $79B1,X
	LDA $79B8,X
	STA $79B9,X
	LDA $79C0,X
	STA $79C1,X
	LDA $79C8,X
	STA $79C9,X
	LDA $79D0,X
	STA $79D1,X
	LDA $79D8,X
	STA $79D9,X
	LDA $06BC,X
	STA $06BD,X
	LDA $06B4,X
	STA $06B5,X
	LDA $79F2,X
	STA $79F3,X
	DEX
	BPL loc_05_B8C2
	PLA
	TAX
	PLA
	BEQ loc_05_B908
	LDA Level_SpawnState,X
	AND #$7F
	STA Level_SpawnState,X
loc_05_B908:
	LDA $7A6D,Y
	AND #$F0
	LSR A
	LSR A
	LSR A
	LSR A
	STA $79B8
	LDA $7A6D,Y
	AND #$0F
	ASL A
	ASL A
	ASL A
	ASL A
	STA $79C0
	LDA Temp_06
	STA $79C8
	LDA Temp_00
	STA $79D0
	LDA #$00
	STA $06B4
	STA $79F2
	LDA #$60
	LDX Temp_0F
	CPX #$04
	BNE loc_05_B93C
	LDA #$00
loc_05_B93C:
	STA $06BC
	LDX Temp_01
	STX $79D8
	LDA Level_SpawnState,X
	ORA #$80
	STA Level_SpawnState,X
	LDA Temp_0F
	STA $79B0
	PLA
	TAX
	RTS
Objects_Update_Data4:
	.byte $E0
Objects_Update_Data5:
	.byte $20
Objects_Update_Data6:
	.byte $FF
Objects_Update_Data7:
	.byte $01
Objects_Update_Sub5:
	LDY $5B
	LDA Camera_Y
	CLC
	ADC Objects_Update_Data4,Y
	AND #$F0
	STA Temp_05
	LDA $0535
	ADC Objects_Update_Data6,Y
	STA Temp_06
	LDY $22
	CMP Objects_Update_Data21,Y
	BCC loc_05_B980
	BNE loc_05_B97D
	LDA Temp_05
	CMP Objects_Update_Data22,Y
	BCC loc_05_B980
loc_05_B97D:
	JMP loc_05_BA09
loc_05_B980:
	LDX Temp_06
	LDA $7A2C,X
	BMI loc_05_B99D
	STA Temp_01
	TAX
	ASL A
	CLC
	ADC Temp_01
	TAY
loc_05_B98F:
	INY
	INY
	INY
	LDA $7A6C,Y
	LSR A
	LSR A
	LSR A
	LSR A
	CMP Temp_06
	BEQ loc_05_B99E
loc_05_B99D:
	RTS
loc_05_B99E:
	LDA $7A6A,Y
	CMP #$FF
	BEQ loc_05_B99D
	LDA Level_SpawnState,X
	INX
	CMP #$00
	BMI loc_05_B98F
	LDA $7A6C,Y
	ASL A
	ASL A
	ASL A
	ASL A
	CMP Temp_05
	BNE loc_05_B98F
	DEX
	STX Temp_01
	STA Temp_00
	LDA $7A6A,Y
	CMP #$E0
	BCS loc_05_B9CE
	CMP #$B4
	BCC loc_05_B9CE
	SBC #$B3
	STA $055C
	RTS
loc_05_B9CE:
	LDX #$04
loc_05_B9D0:
	LDA Objects_State,X
	BEQ loc_05_B9DB
	DEX
	BPL loc_05_B9D0
	JMP loc_05_BA09
loc_05_B9DB:
	LDA Temp_00
	STA Objects_Y,X
	LDA Temp_06
	STA Objects_YHi,X
	LDA #$00
	STA Objects_XHi,X
	DEY
	LDA $7A6C,Y
	ASL A
	ASL A
	ASL A
	ASL A
	STA Objects_X,X
	DEY
	LDA $7A6C,Y
	STA Objects_ID,X
	LDY Temp_01
	LDA Level_SpawnState,Y
	ORA #$80
	STA Level_SpawnState,Y
	TYA
	STA Objects_SpawnIndex,X
	INC Objects_State,X
loc_05_BA09:
	RTS
Objects_Update_Sub6:
	LDA $055C
	BEQ loc_05_BA2E
	JSR JumpTable_Dispatch
Objects_Update_Table:
	.word Object_DoNothing
	.word Objects_Update_Table_01
	.word Objects_Update_Table_02
	.word Objects_Update_Table_03
	.word Objects_Update_Table_04
	.word Objects_Update_Table_05
	.word Objects_Update_Table_06
	.word Objects_Update_Table_07
	.word Objects_Update_Table_08
Objects_Update_Table_03:
	LDA #$00
	STA $7C1C
Objects_Update_Table_08:
	LDA #$00
	STA $055C
loc_05_BA2E:
	RTS
Objects_Update_Data8:
	.byte $FC, $F8, $FA, $F8
Objects_Update_Table_06:
	LDA $055B
	AND #$3F
	BNE loc_05_BA2E
	LDA #$24
	JSR Objects_Update_Sub10
	CPY #$04
	BCS loc_05_BAB0
	JSR Objects_Update_Sub8
	LDA #$00
	STA Objects_ID,X
	LDA Random_Bytes+1,X
loc_05_BA4E:
	AND #$7F
	CLC
	ADC #$40
	CLC
	ADC Camera_Y
	AND #$E0
	ORA #$08
	STA Temp_00
	PHP
	LDY #$04
loc_05_BA60:
	LDA Objects_State,Y
	BEQ loc_05_BA80
	LDA Objects_ID,Y
	CMP #$24
	BNE loc_05_BA80
	LDA a:Objects_Y,Y
	CMP Temp_00
	BNE loc_05_BA80
	LDA Random_Bytes+1,X
	CLC
	ADC #$30
	STA Random_Bytes+1,X
	PLP
	JMP loc_05_BA4E
loc_05_BA80:
	DEY
	BPL loc_05_BA60
	LDA Temp_00
	STA Objects_Y,X
	PLP
	LDA $13
	ADC #$00
	STA Objects_YHi,X
	LDA Scroll_X
	CLC
	ADC #$FF
	STA Objects_X,X
	LDA Scroll_XHi
	ADC #$00
	STA Objects_XHi,X
	LDA Random_Bytes+1,X
	AND #$03
	TAY
	LDA Objects_Update_Data8,Y
	STA Objects_XVel,X
	LDA #$01
	STA Objects_SpriteAttr2,X
	LDA #$24
	STA Objects_ID,X
loc_05_BAB0:
	RTS
; No caller found.
Unused_Rts_05_BAB1:
	RTS
Objects_Update_Table_07:
	LDY $7C1D
	BEQ loc_05_BAC5
	DEC $7C1D
	BNE loc_05_BAC4
	INC a:Level_ExitRequest
	LDA #$00
	STA $0713
loc_05_BAC4:
	RTS
loc_05_BAC5:
	LDY #$07
loc_05_BAC7:
	LDA ExtraObj_ID,Y
	BNE loc_05_BB03
	CPY #$05
	BCS loc_05_BADC
	LDA Objects_ID,Y
	CMP #$47
	BEQ loc_05_BADC
	LDA Objects_State,Y
	BNE loc_05_BB03
loc_05_BADC:
	DEY
	BPL loc_05_BAC7
	LDA #$01
	STA Objects_State
	LDA #$52
	STA Objects_ID
	LDA #$01
	STA Objects_YHi
	LDA #$70
	STA Objects_Y
	LDA #$30
	LDY Player_X
	BMI loc_05_BAF9
	LDA #$C0
loc_05_BAF9:
	ADC Scroll_X
	STA Objects_X
	LDA Scroll_XHi
	ADC #$00
	STA Objects_XHi
loc_05_BB03:
	RTS
Objects_Update_Data9:
	.byte $10, $18, $20, $28
Objects_Update_Data10:
	.byte $18, $1A, $1C, $1E
Objects_Update_Table_01:
	LDA $055B
	AND #$3F
	BNE loc_05_BB62
	LDA #$76
	JSR Objects_Update_Sub10
	CPY #$03
	BCS loc_05_BB62
	JSR Objects_Update_Sub8
	LDA #$76
	STA Objects_ID,X
	LDA Camera_Y
	CLC
	ADC #$C0
	STA Objects_Y,X
	LDA $13
	ADC #$00
	STA Objects_YHi,X
	LDA Random_Bytes+1,X
	PHP
	PHP
	AND #$03
	TAY
	LDA Objects_Update_Data9,Y
	PLP
	BPL loc_05_BB42
	EOR #$FF
loc_05_BB42:
	CLC
	ADC Scroll_X
	STA Objects_X,X
	LDA Scroll_XHi
	ADC #$00
	STA Objects_XHi,X
	LDA Random_Bytes+3,X
	AND #$03
	TAY
	LDA Objects_Update_Data10,Y
	PLP
	BPL loc_05_BB5C
	JSR Math_Negate
loc_05_BB5C:
	STA Objects_XVel,X
	LDA #$B8
	STA Objects_YVel,X
loc_05_BB62:
	RTS
Objects_Update_Data11:
	.byte $00, $FF
Objects_Update_Data12:
	.byte $08, $F0
Objects_Update_Table_02:
	INC $7C1D
	LDA $7C1D
	CMP #$AA
	BNE loc_05_BBCA
	LDA #$00
	STA $7C1D
	LDX #$02
	JSR Objects_Update_Sub9
	LDA Level_Tileset
	CMP #$0A
	BNE loc_05_BB86
	LDA #$8F
	BNE loc_05_BB88
loc_05_BB86:
	LDA #$77
loc_05_BB88:
	STA Objects_ID,X
	LDA Random_Bytes+1,X
	AND #$01
	TAY
	LDA Scroll_X
	CLC
	ADC Objects_Update_Data11,Y
	STA Objects_X,X
	LDA Scroll_XHi
	ADC #$00
	STA Objects_XHi,X
	LDA Objects_Update_Data12,Y
	LDY $05DC
	BEQ loc_05_BBAB
	CLC
	ADC $79A9
loc_05_BBAB:
	STA Objects_XVel,X
	LDA Random_Bytes+1,X
	AND #$F0
	ADC #$20
	AND #$7F
	ADC Camera_Y
	STA Objects_Y,X
	LDA $0535
	ADC #$00
	STA Objects_YHi,X
	LDA #$01
	STA Objects_Var5,X
	STA $0694,X
loc_05_BBCA:
	RTS
Objects_Update_Data13:
	.byte $00, $FF
Objects_Update_Data14:
	.byte $08, $F8
Objects_Update_Table_04:
	LDA $055B
	AND #$3F
	BNE loc_05_BBF5
	LDA #$9F
	JSR Objects_Update_Sub10
	CPY #$04
	BCS loc_05_BBF5
	JSR Objects_Update_Sub8
	LDA #$9F
	STA Objects_ID,X
	JSR Objects_Update_Sub7
	LDA Objects_Update_Data14,Y
	LDY Random_Bytes+2,X
	BPL loc_05_BBF3
	ASL A
loc_05_BBF3:
	STA Objects_XVel,X
loc_05_BBF5:
	RTS
Objects_Update_Sub7:
	LDA Random_Bytes+1,X
	AND #$01
	TAY
	LDA Scroll_X
	CLC
	ADC Objects_Update_Data13,Y
	STA Objects_X,X
	LDA Scroll_XHi
	ADC #$00
	STA Objects_XHi,X
	LDA Random_Bytes+1,X
	AND #$7F
	CLC
	ADC #$10
	ADC Camera_Y
	STA Objects_Y,X
	LDA $13
	ADC #$00
	STA Objects_YHi,X
	RTS
Objects_Update_Data15:
	.byte $18, $E8
Objects_Update_Data16:
	.byte $40, $00
Objects_Update_Data17:
	.byte $01, $00
Objects_Update_Table_05:
	LDA $055B
	AND #$7F
	BNE loc_05_BBF5
	JSR Objects_Update_Sub8
	LDA #$78
	STA Objects_ID,X
	JSR Objects_Update_Sub7
	LDA #$08
	STA Sound_RequestSFX
	LDA #$78
	STA Objects_ID,X
	LDA Objects_Update_Data15,Y
	STA Objects_XVel,X
	LDA Objects_Update_Data16,Y
	STA Objects_SpriteAttr,X
	LDA Objects_Update_Data17,Y
	STA Objects_Var2,X
	LDA #$03
	STA Objects_SpriteAttr2,X
	RTS
Objects_Update_Sub8:
	LDX #$04
Objects_Update_Sub9:
	LDA Objects_State,X
	BEQ loc_05_BC7C
	DEX
	BPL Objects_Update_Sub9
	PLA
	PLA
	RTS
Objects_Update_Sub10:
	STA Temp_00
	LDY #$00
	LDX #$04
loc_05_BC69:
	LDA Objects_State,X
	BEQ loc_05_BC76
	LDA Objects_ID,X
	CMP Temp_00
	BNE loc_05_BC76
	INY
loc_05_BC76:
	DEX
	BPL loc_05_BC69
	LDX Object_Slot
	RTS
loc_05_BC7C:
	JSR Object_ClearVars
	LDA #$02
	STA Objects_State,X
	RTS
Objects_Update_Sub11:
	LDA $0557
	BEQ loc_05_BC8B
	RTS
loc_05_BC8B:
	LDY #$09
loc_05_BC8D:
	STA ExtraObj_ID,Y
	CPY #$08
	BCS loc_05_BC97
	STA $79B0,Y
loc_05_BC97:
	CPY #$05
	BCS loc_05_BCA1
	STA ScorePopup_Value,Y
	STA $0795,Y
loc_05_BCA1:
	CPY #$03
	BEQ loc_05_BCBA
	BCS loc_05_BCBD
	STA $04A6,Y
	STA $040E,Y
	STA $041A,Y
	CPY #$02
	BCS loc_05_BCBA
	STA $0691,Y
	STA $7C0D,Y
loc_05_BCBA:
	STA Effect42F_Active,Y
loc_05_BCBD:
	DEY
	BPL loc_05_BC8D
	STA $04BF
	STA $7979
	STA $7C28
	STA $7C22
	STA $7C20
	STA $7C1F
	STA $7C21
	STA $055C
	STA $7C1D
	STA $79E0
	STA $077A
	STA $0779
	STA $054E
	LDY #$2F
loc_05_BCE9:
	STA Level_SpawnState,Y
	DEY
	BPL loc_05_BCE9
	STY $0557
	STA $0581
	STA $7A2C
	STA $056B
	STA $0539
	STA $05DE
	STA $05DF
	STA $05DD
	STA $79AA
	STA Temp_00
	TAX
	TAY
	INY
loc_05_BD0F:
	CPX #$10
	BEQ loc_05_BD55
	LDA $7A6C,Y
	CMP #$FF
	BEQ loc_05_BD3E
	LDA Level_IsVertical
	PHP
	LDA $7A6D,Y
	PLP
	BEQ loc_05_BD27
	LDA $7A6E,Y
loc_05_BD27:
	LSR A
	LSR A
	LSR A
	LSR A
	STA Temp_01
	CPX Temp_01
	BNE loc_05_BD3E
	INC Temp_00
	LDA Temp_00
	STA $7A2D,X
	INY
	INY
	INY
	JMP loc_05_BD0F
loc_05_BD3E:
	LDA Temp_00
	CPX #$0F
	BEQ loc_05_BD47
	STA $7A2D,X
loc_05_BD47:
	CMP $7A2C,X
	BNE loc_05_BD51
	LDA #$FF
	STA $7A2C,X
loc_05_BD51:
	INX
	JMP loc_05_BD0F
loc_05_BD55:
	LDX #$07
loc_05_BD57:
	LDA #$00
	STA Objects_State,X
	DEX
	BPL loc_05_BD57
	LDA #<Objects_Update_Sub15
	STA FarCall_Target
	LDA #>Objects_Update_Sub15
	STA FarCall_Target+1
	LDA #.bank(Objects_Update_Sub15)
	JSR FarCall_MapC000
	LDA #$4F
	STA CHRBank_Regs+5
	LDA Level_TilesetMinus1
	CMP #$0A
	BNE loc_05_BD82
	LDA #$01
	STA Objects_State+4
	LDA #$47
	STA Objects_ID+4
loc_05_BD82:
	LDA Level_IsVertical
	BNE loc_05_BDD6
	LDA Scroll_X
	PHA
	LDA Objects_Update_Data1
	SEC
	SBC Objects_Update_Data2
	CLC
	ADC Scroll_X
	AND #$F0
	STA Temp_0D
	LDA Scroll_XHi
	PHA
	ADC Objects_Update_Data3
	STA Temp_0E
	LDA #$01
	STA $5B
	LDA Scroll_X
	SEC
	SBC #$10
	STA Scroll_X
	BCS loc_05_BDAF
	DEC Scroll_XHi
loc_05_BDAF:
	LDA Scroll_X
	ADC #$10
	AND #$F0
	STA Scroll_X
	BCC loc_05_BDBB
	INC Scroll_XHi
loc_05_BDBB:
	JSR Objects_Update_Sub2
	JSR Objects_Update_Sub2
	LDA Temp_0E
	CMP Scroll_XHi
	BNE loc_05_BDAF
	LDA Temp_0D
	CMP Scroll_X
	BNE loc_05_BDAF
	PLA
	STA Scroll_XHi
	PLA
	STA Scroll_X
	PLA
	PLA
	RTS
loc_05_BDD6:
	JSR Objects_Update_Sub12
	LDA Camera_Y
	PHA
	CLC
	ADC Objects_Update_Data5
	AND #$F0
	STA Temp_0D
	LDA $0535
	PHA
	CLC
	ADC Objects_Update_Data7
	STA Temp_0E
	LDA #$00
	STA $5B
	LDA Camera_Y
	SEC
	SBC #$10
	STA Camera_Y
	BCS loc_05_BE01
	DEC $0535
loc_05_BE01:
	LDA Camera_Y
	ADC #$10
	AND #$F0
	STA Camera_Y
	BCC loc_05_BE10
	INC $0535
loc_05_BE10:
	JSR Objects_Update_Sub5
	JSR Objects_Update_Sub5
	LDA Temp_0E
	CMP $0535
	BNE loc_05_BE01
	LDA Temp_0D
	CMP Camera_Y
	BNE loc_05_BE01
	PLA
	STA $0535
	PLA
	STA Camera_Y
	PLA
	PLA
	RTS
Objects_Update_Sub12:
	LDX #$00
	LDY #$01
loc_05_BE33:
	LDA $7A6C,Y
	CMP #$FF
	BEQ loc_05_BE6F
	INY
	CMP #$D9
	BEQ loc_05_BE70
	CMP #$D7
	BEQ loc_05_BE47
	CMP #$D8
	BNE loc_05_BE69
loc_05_BE47:
	TXA
	PHA
	TYA
	PHA
	STX Temp_01
	LDA $7A6C,Y
	ASL A
	ASL A
	ASL A
	ASL A
	STA Temp_00
	LDA #$00
	STA Temp_06
	JSR Objects_Update_Sub13
	PLA
	TAY
	PLA
	TAX
loc_05_BE61:
	LDA Level_SpawnState,X
	ORA #$80
	STA Level_SpawnState,X
loc_05_BE69:
	INY
	INY
	INX
	JMP loc_05_BE33
loc_05_BE6F:
	RTS
loc_05_BE70:
	LDA $7A6D,Y
	STA $0549
	JMP loc_05_BE61
Objects_Update_Data18:
	.byte $D7, $D8, $D5
Objects_Update_Data19:
	.byte $03, $17, $10
Objects_Update_Sub13:
	LDA $7A6D,Y
	STA Temp_02
	LDA $7A6B,Y
	LDY #$02
loc_05_BE89:
	CMP Objects_Update_Data18,Y
	BEQ loc_05_BE91
	DEY
	BPL loc_05_BE89
loc_05_BE91:
	LDA Objects_Update_Data19,Y
	STA Temp_03
	LDY #$07
loc_05_BE98:
	LDA ExtraObj_ID,Y
	BEQ loc_05_BEB9
	DEY
	BPL loc_05_BE98
loc_05_BEA0:
	LDA Random_Bytes+1
	AND #$07
	TAY
	LDA ExtraObj_ID,Y
	LDX #$02
loc_05_BEAB:
	CMP Objects_Update_Data19,X
	BNE loc_05_BEB9
	DEX
	BPL loc_05_BEAB
	JSR Random_Next
	JMP loc_05_BEA0
loc_05_BEB9:
	LDA Temp_03
	STA ExtraObj_ID,Y
	LDA Temp_01
	STA ExtraObj_SpawnIndex,Y
	LDA Temp_00
	STA ExtraObj_X,Y
	LDA Temp_06
	STA $05A5,Y
	LDA Temp_03
	CMP #$10
	BNE loc_05_BEEC
	LDA Temp_02
	AND #$F0
	LSR A
	LSR A
	LSR A
	LSR A
	STA Objects_Var3+5,Y
	LDA Temp_02
	AND #$0F
	ASL A
	ASL A
	ASL A
	ASL A
	STA ExtraObj_Y,Y
	JMP loc_05_BEF1
loc_05_BEEC:
	LDA Temp_02
	STA ExtraObj_Y,Y
loc_05_BEF1:
	LDA #$00
	STA ExtraObj_YVel,Y
	STA ExtraObj_XVel,Y
	STA $058D,Y
	STA ExtraObj_Var1,Y
	LDX Temp_01
	RTS
Obj_98_Data1:
	.byte $F8, $08
Obj_98_Init:
	LDY $5B
	LDA Objects_ID,X
	PHA
	AND #$01
	BEQ loc_05_BF21
	LDA Level_IsVertical
	BNE loc_05_BF15
	LDY #$00
loc_05_BF15:
	TYA
	EOR #$01
	TAY
	LDA Obj_98_Data1,Y
	STA Objects_YVel,X
	JMP loc_05_BF2D
loc_05_BF21:
	LDA Level_IsVertical
	BEQ loc_05_BF28
	LDY #$00
loc_05_BF28:
	LDA Obj_98_Data1,Y
	STA Objects_XVel,X
loc_05_BF2D:
	TYA
	STA a:Objects_Var2,X
	PLA
	SEC
	SBC #$98
	CMP #$02
	BCC loc_05_BF44
	LDA Objects_SpriteAttr2,X
	ORA #$20
	STA Objects_SpriteAttr2,X
	INC $0468,X
loc_05_BF44:
	RTS
Obj_98_Main:
	JSR Obj_98_Sub1
	LDA Objects_Frozen
	BNE loc_05_BF92
	LDA Objects_State,X
	CMP #$02
	BNE loc_05_BF92
	JSR Object_MoveX
	JSR Object_MoveYCapped
	JSR Object_PlayerInteract
	JSR Objects_SharedSub15
	LDA Frame_Counter
	AND #$08
	ASL A
	ASL A
	ASL A
	STA Objects_SpriteAttr,X
	JSR Objects_SharedSub5
	LDA a:$00E5
	SEC
	SBC #$9B
	CMP #$09
	BCC loc_05_BF92
	LDA a:Objects_Var2,X
	EOR #$01
	STA a:Objects_Var2,X
	TAY
	LDA Objects_ID,X
	AND #$01
	BEQ loc_05_BF8B
	TXA
	CLC
	ADC #$12
	TAX
loc_05_BF8B:
	LDA Obj_98_Data1,Y
	STA Objects_XVel,X
	LDX Object_Slot
loc_05_BF92:
	RTS
Obj_98_Data2:
	.byte $02, $01
Obj_98_Sub1:
	LDA Objects_ID,X
	SEC
	SBC #$98
	LSR A
	STA Objects_Frame,X
	JSR Object_CalcOffscreenH
	JSR Object_CalcOffscreenV
	JSR Object_CalcScreenPos
	JSR Object_DrawByFrame
	LDA Objects_Frame,X
	BNE loc_05_BFE7
	LDA Objects_OffscreenV,X
	STA Temp_04
	LDA Objects_OffscreenH,X
	STA Temp_07
	TYA
	CLC
	ADC #$08
	TAY
	LDA Objects_SpriteAttr,X
	BPL loc_05_BFCB
	LDA Temp_00
	SEC
	SBC #$10
	STA Temp_00
loc_05_BFCB:
	LDX Object_Slot
	LDA Temp_03
	AND #$FC
	STA Temp_03
	LDA Objects_ID,X
	AND #$01
	TAX
	LDA Obj_98_Data2,X
	ORA Temp_03
	STA Temp_03
	LDX #$0E
	JSR Object_DrawSpritePair
	LDX Object_Slot
loc_05_BFE7:
	RTS
	.res 24, $FF
