; Bank 1 ($01), mapped at $A000-$BFFF
; ROM file offset $02010

.segment "PRG01"

ObjGroup1_Init:
	.word Object_DoNothing
	.word Object_DoNothing
	.word Object_DoNothing
	.word Object_DoNothing
	.word Object_DoNothing
	.word Obj_05_Init
	.word Obj_06_Init
	.word Object_DoNothing
	.word Obj_08_Init
	.word Obj_05_Init
	.word Obj_0A_Init
	.word Obj_0B_Init
	.word Obj_0C_Init
	.word Obj_0B_Init
	.word Obj_0E_Init
	.word Obj_0F_Init
	.word Obj_0F_Init
	.word Obj_0F_Init
	.word Obj_0F_Init
	.word Obj_0F_Init
	.word Obj_0F_Init
	.word Obj_0F_Init
	.word Obj_16_Init
	.word Obj_17_Init
	.word Obj_05_Init
	.word Obj_19_Init
	.word Obj_1A_Init
	.word Obj_1B_Init
	.word Obj_1C_Init
	.word Object_DoNothing
	.word Obj_1E_Init
	.word Obj_1F_Init
	.word Obj_20_Init
	.word Obj_21_Init
	.word Obj_22_Init
	.word Obj_23_Init
ObjGroup1_Main:
	.word Object_DoNothing
	.word Obj_01_Main
	.word Obj_01_Main
	.word Obj_01_Main
	.word Obj_01_Main
	.word Obj_05_Main
	.word Obj_06_Main
	.word Obj_07_Main
	.word Obj_08_Main
	.word Obj_09_Main
	.word Obj_0A_Main
	.word Obj_0B_Main
	.word Obj_0C_Main
	.word Obj_0D_Main
	.word Obj_0E_Main
	.word Object_DoNothing
	.word Object_DoNothing
	.word Object_DoNothing
	.word Object_DoNothing
	.word Object_DoNothing
	.word Object_DoNothing
	.word Object_DoNothing
	.word Obj_16_Main
	.word Obj_17_Main
	.word Obj_05_Main
	.word Obj_19_Main
	.word Object_DoNothing
	.word Obj_1B_Main
	.word Object_DoNothing
	.word Obj_1D_Main
	.word Obj_1E_Main
	.word Obj_1F_Main
	.word Obj_20_Main
	.word Obj_21_Main
	.word Object_DoNothing
	.word Obj_23_Main
ObjGroup1_AttrWords:
	.word Object_DoNothing
	.word Object_DoNothing
	.word Object_DoNothing
	.word Object_DoNothing
	.word Object_DoNothing
	.word $0400
	.word Object_DoNothing
	.word $083F
	.word Object_DoNothing
	.word $0400
	.word Object_DoNothing
	.word ObjGroup1_AttrWords_0B
	.word ObjGroup1_AttrWords_0C
	.word ObjGroup1_AttrRoutine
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
	.word $0400
	.word ObjGroup1_AttrWords_19
	.word Object_DoNothing
	.word ObjGroup1_AttrWords_1B
	.word Object_DoNothing
	.word Object_DoNothing
	.word ObjGroup1_AttrWords_1E
	.word Object_DoNothing
	.word Object_DoNothing
	.word ObjGroup1_AttrWords_21
	.word Object_DoNothing
	.word ObjGroup1_AttrWords_23
ObjGroup1_Attr1:
	.byte $00, $34, $34, $34, $34, $39, $10, $12, $16, $39, $12, $12, $10, $11, $33, $00
	.byte $00, $00, $00, $00, $00, $00, $13, $27, $39, $12, $13, $10, $16, $13, $11, $12
	.byte $13, $33, $10, $33
ObjGroup1_Attr2:
	.byte $00, $00, $00, $00, $00, $C4, $10, $10, $00, $C4, $10, $10, $10, $10, $A1, $00
	.byte $00, $00, $00, $00, $00, $00, $11, $10, $C4, $10, $10, $10, $11, $00, $10, $10
	.byte $00, $00, $10, $10
ObjGroup1_Attr3:
	.byte $00, $A5, $A5, $A5, $A5, $85, $85, $C5, $A5, $85, $A5, $85, $85, $85, $85, $00
	.byte $00, $00, $00, $00, $00, $00, $81, $25, $85, $85, $01, $85, $25, $04, $8A, $8A
	.byte $85, $A5, $8A, $85
ObjGroup1_CHRBank:
	.byte $00, $00, $00, $00, $00, $3A, $00, $93, $93, $3A, $12, $00, $00, $00, $4C, $00
	.byte $00, $00, $00, $00, $00, $00, $00, $1A, $3A, $00, $00, $00, $CF, $00, $00, $CF
	.byte $00, $00, $00, $00
ObjGroup1_Attr4:
	.byte $00, $00, $00, $00, $00, $09, $00, $05, $00, $09, $01, $02, $02, $02, $09, $00
	.byte $00, $00, $00, $00, $00, $00, $07, $01, $09, $02, $00, $00, $07, $02, $00, $00
	.byte $00, $00, $00, $00
ObjGroup1_Attr5:
	.byte $00, $00, $00, $00, $00, $00, $14, $4C, $42, $00, $14, $20, $18, $20, $5A, $00
	.byte $00, $00, $00, $00, $00, $00, $6E, $00, $00, $22, $24, $14, $26, $06, $28, $2A
	.byte $2E, $32, $3E, $40
ObjGroup1_SpriteTiles:
	.byte $AD, $AF, $B9, $BB, $B9, $BB, $BD, $BD, $BD, $BD, $BD, $BD, $BD, $BD, $BD, $BD
	.byte $B7, $B9, $B9, $BB, $99, $9B, $9D, $9F, $55, $55, $7D, $7D, $69, $69, $5F, $5F
	.byte $51, $51, $53, $53, $59, $5B, $75, $77, $5D, $5D, $E1, $E1, $E5, $E5
Obj_20_Data1:
	.byte $49, $4F, $49, $4F, $91, $93, $95, $97, $A1, $A3, $A5, $A7, $B1, $B3, $B5, $B7
	.byte $53, $53, $55, $55, $FB, $F7, $F5, $F3, $BB, $B9, $B9, $BB, $BF, $BD, $C1, $C3
	.byte $C5, $C7, $C9, $CB, $CD, $CF, $D1, $D3, $D5, $F9, $DD, $DF, $81, $83, $85, $87
	.byte $91, $93, $95, $97, $A1, $A3, $A5, $A7, $B1, $B3, $B5, $B7, $B9, $BB, $BD, $BF
	.byte $99, $9B, $9D, $9F, $99, $9B, $8D, $8F
Obj_17_Data1:
	.byte $08, $F8
Obj_17_Init:
	INC $0694,X
	JSR Object_PlayerDistX
	LDA Obj_17_Data1,Y
	STA Objects_XVel,X
	LDA Objects_X,X
	SEC
	SBC #$30
	STA $7BF4,X
	CLC
	ADC #$60
	STA $7BF9,X
	RTS
Obj_17_Data2:
	.byte $01, $FF
Obj_17_Data3:
	.byte $08, $F8
Obj_17_Main:
	LDA Objects_Frozen
	BNE loc_01_A29E
	INC Objects_Var1,X
	LDA Frame_Counter
	AND #$07
	BNE loc_01_A266
	LDA Objects_Var2,X
	AND #$01
	TAY
	LDA Objects_YVel,X
	CLC
	ADC Obj_17_Data2,Y
	STA Objects_YVel,X
	CMP Obj_17_Data3,Y
	BNE loc_01_A266
	INC Objects_Var2,X
loc_01_A266:
	JSR Object_MoveX
	JSR Object_MoveY
	LDA Objects_X,X
	CMP $7BF4,X
	BEQ loc_01_A281
	CMP $7BF9,X
	BEQ loc_01_A281
	JSR Objects_SharedSub4
	LDA Objects_Collision,X
	AND #$03
	BEQ loc_01_A28A
loc_01_A281:
	JSR Object_TurnAround
	JSR Object_MoveX
	JSR Object_MoveX
loc_01_A28A:
	JSR Object_PlayerContact
	JSR Objects_SharedSub14
	TXA
	ASL A
	ASL A
	ADC $055B
	LSR A
	LSR A
	LSR A
	AND #$01
	STA Objects_Frame,X
loc_01_A29E:
	JMP Object_Draw
; No caller found.
Unused_Rts_01_A2A1:
	RTS
Obj_06_Init:
	LDA Gravity_Inverted
	BEQ loc_01_A2AF
	STA Objects_Inverted,X
	LDA $0573
	BEQ loc_01_A2AF
loc_01_A2AF:
	LDA $0573
	STA Objects_Var6,X
	BEQ loc_01_A2C0
	LDA $0574
	BNE loc_01_A2C7
	LDA #$20
	STA Player_YVel
loc_01_A2C0:
	STX Player_InAir
	LDA #$00
	STA $053D
loc_01_A2C7:
	LDA $0572
	STA Objects_Var5,X
	LSR A
	LSR A
	LSR A
	LSR A
	STA Objects_Frame,X
	LDA #$00
	STA $0572
	STA $0574
	STA Objects_SpriteAttr,X
	STA Objects_OffscreenV,X
	STA Objects_OffscreenH,X
	LDA #$0A
	STA Objects_TimerHold+6,X
	JMP Objects_SharedSub26
Objects_SharedData29:
	.byte $00, $00, $19, $1E, $0C, $0D, $1F, $0B, $0C, $0C, $0C
Objects_SharedData30:
	.byte $03, $06, $08, $07, $05, $04, $0B, $0E
Objects_SharedData31:
	.byte $00, $C0, $C0, $D0, $E0, $F0, $00, $10, $20, $30, $40, $E0, $E0, $E0
Obj_06_Main:
	LDY Objects_TimerHold+6,X
	BNE loc_01_A376
	LDA #$00
	STA Objects_State,X
	LDA Objects_Var5,X
	LSR A
	LSR A
	LSR A
	LSR A
	TAY
	LDA Objects_SharedData30,Y
	CMP #$07
	BNE loc_01_A32E
	LDY $055D
	BEQ loc_01_A32E
	LDA #$11
loc_01_A32E:
	STA Temp_0B
	LDA Objects_XHi,X
	STA Temp_0E
	LDA Objects_X,X
	STA Temp_0F
	LDA Objects_YHi,X
	STA Temp_0C
	LDA Objects_Y,X
	AND #$F0
	STA Temp_0D
	JSR Effect526_Spawn
	LDA Objects_Var6,X
	BNE loc_01_A375
	LDA #$C8
	STA Player_YVel
	STA $056F
	LDA Objects_Timer2,X
	BEQ loc_01_A375
	LDA #$90
	STA Player_YVel
	LDA Objects_Var5,X
	AND #$F0
	CMP #$10
	BNE loc_01_A375
	LDA $056B
	BNE loc_01_A375
loc_01_A368:
	LDA #$80
	STA $0568
	LDA Sound_RequestSFX
	ORA #$04
	STA Sound_RequestSFX
loc_01_A375:
	RTS
loc_01_A376:
	LDA Objects_TimerHold+6,X
	CMP #$0A
	BNE loc_01_A3EF
	LDA Objects_Var5,X
	AND #$0F
	TAY
	LDA Objects_SharedData29,Y
	BEQ loc_01_A3D5
	STA Temp_00
	LDY #$05
	LDA Temp_00
	STA Objects_ID,Y
	LDA Objects_Var5,X
	AND #$0F
	CMP #$08
	BCC loc_01_A3A4
	CMP #$0B
	BCS loc_01_A3A4
	SEC
	SBC #$07
	STA Objects_Frame,X
loc_01_A3A4:
	LDA Objects_X,X
	STA a:Objects_X,Y
	LDA Objects_XHi,X
	STA a:Objects_XHi,Y
	LDA #$01
	STA Objects_State,Y
	LDA Objects_YHi,X
	STA Temp_00
	LDA #$08
	STY Temp_01
	LDY Objects_Var6,X
	BEQ loc_01_A3C4
	DEC Temp_00
	LDA #$FF
loc_01_A3C4:
	LDY Temp_01
	CLC
	ADC Objects_Y,X
	STA a:Objects_Y,Y
	BCC loc_01_A3D0
	INC Temp_00
loc_01_A3D0:
	LDA Temp_00
	STA a:Objects_YHi,Y
loc_01_A3D5:
	LDA Objects_YHi,X
	STA Temp_0C
	LDA Objects_Y,X
	STA Temp_0D
	LDA Objects_XHi,X
	STA Temp_0E
	LDA Objects_X,X
	STA Temp_0F
	LDA Objects_Var6,X
	BEQ loc_01_A3EF
	LDA #$F3
	JSR TileMem_PointAtXY
loc_01_A3EF:
	JSR Object_MoveYCapped
	JSR Objects_SharedSub26
	LDY Objects_TimerHold+6,X
	LDA Objects_SharedData31,Y
	LDY Objects_Var6,X
	BEQ loc_01_A408
	JSR Math_Negate
	STA Objects_YVel,X
	JMP loc_01_A417
loc_01_A408:
	STA Objects_YVel,X
	STA Player_YVel
	LDA Pad_PressedNow
	AND #$80
	BEQ loc_01_A417
	LDA #$0B
	STA Objects_Timer2,X
loc_01_A417:
	DEC Objects_TimerHold+6,X
	RTS
Objects_SharedData32:
	.byte $01, $02, $03, $03, $01, $03, $03, $01
Objects_SharedData33:
	.byte $08, $10
Objects_SharedData34:
	.byte $79
Objects_SharedData35:
	.byte $7B, $79, $7B, $77, $77, $75, $75, $79, $7B, $77, $77, $75, $75, $7B, $7B
Objects_SharedSub26:
	LDA Objects_Var5,X
	LSR A
	LSR A
	LSR A
	LSR A
	TAY
	LDA Objects_SharedData32,Y
	STA Temp_00
	TYA
	ASL A
	TAY
	LDA Objects_SharedData34,Y
	STA Temp_01
	LDA Objects_SharedData35,Y
	STA Temp_02
	LDA #$00
	LDY Temp_01
	CPY Temp_02
	BNE loc_01_A459
	LDA #$40
loc_01_A459:
	STA Temp_03
	LDA #$05
	CLC
	ADC Objects_FlickerCycle
	TAY
	LDA Objects_SharedData4,Y
	PHA
	TXA
	SEC
	SBC #$06
	TAY
	PLA
	CLC
	ADC Objects_SharedData33,Y
	TAY
	LDA Objects_X,X
	SEC
	SBC a:Scroll_X
	STA Objects_ScreenX,X
	STA Sprite_RAM+3,Y
	CLC
	ADC #$08
	STA Sprite_RAM+7,Y
	LDA Objects_Y,X
	SEC
	SBC Camera_Y
	SEC
	SBC #$01
	STA Objects_ScreenY,X
	STA Sprite_RAM,Y
	STA Sprite_RAM+4,Y
	LDA Temp_01
	STA Sprite_RAM+1,Y
	LDA Temp_02
	STA Sprite_RAM+5,Y
	LDA Temp_00
	STA Sprite_RAM+2,Y
	ORA Temp_03
	STA Sprite_RAM+6,Y
	RTS
Obj_0A_Data1:
	.byte $10, $F0
Obj_0A_Data2:
	.byte $40, $00
Obj_0A_Init:
	JSR Object_PlayerDistX
	LDA Obj_0A_Data1,Y
	STA Objects_XVel,X
	LDA Obj_0A_Data2,Y
	STA Objects_SpriteAttr,X
	RTS
Obj_0A_Main:
	LDA Objects_Frozen
	BNE loc_01_A4D6
	TXA
	ASL A
	ASL A
	ADC $055B
	LSR A
	LSR A
	LSR A
	AND #$01
	STA Objects_Frame,X
	JSR Object_MoveX
	JSR Object_PlayerContact
	JSR Objects_SharedSub14
loc_01_A4D6:
	JMP Object_Draw
Obj_0B_Main:
	JSR Objects_SharedSub29
	LDA Objects_Collision,X
	AND #$04
	BEQ loc_01_A4E9
	LDA Objects_XVel,X
	BNE loc_01_A4E9
	JSR Objects_SharedSub31
loc_01_A4E9:
	JSR Objects_SharedSub32
	JSR Object_DrawMirrored
	JSR Object_DeleteIfOffscreen
	JMP Objects_SharedSub28
ObjGroup1_AttrWords_0B:
	LDA #$0D
	JSR ScorePopup_Spawn
	LDA #$00
	STA Objects_State,X
	RTS
Obj_0C_Data1:
	.byte $00, $03, $02, $02
Obj_0C_Init:
	LDA Gravity_Inverted
	STA Objects_Inverted,X
	JSR Objects_SharedSub30
	LDA #$10
	STA Objects_Timer2,X
	LDY #$10
	LDA $0573
	BEQ loc_01_A520
	LDY #$00
	LDA #$3D
	STA Objects_Timer,X
loc_01_A520:
	STY Objects_YVel,X
	STY Objects_Collision,X
	JSR Objects_SharedSub31
	LDA $057C
	AND #$7F
	BEQ loc_01_A548
	LDY #$00
	CMP #$01
	BEQ loc_01_A546
	CMP #$02
	BNE loc_01_A546
	LDA Objects_XVel,X
	CMP #$80
	ROR A
	CMP #$80
	ROR A
	CMP #$80
	ROR A
	TAY
	BNE loc_01_A546
loc_01_A546:
	STY Objects_XVel,X
loc_01_A548:
	LDA $057C
	AND #$03
	STA Objects_Frame,X
	TAY
	LDA Obj_0C_Data1,Y
	STA Objects_SpriteAttr2,X
	RTS
Obj_0C_Main:
	LDA Objects_Var1,X
	BEQ loc_01_A575
	JSR Object_DrawMirrored
	LDA #$EC
	STA Objects_XVel,X
	LDA #$20
	STA Objects_YVel,X
	JSR Object_MoveX
	JSR Object_MoveYCapped
	DEC Objects_Var1,X
	BNE loc_01_A574
	JMP Object_Delete
loc_01_A574:
	RTS
loc_01_A575:
	LDA $057C
	BPL loc_01_A57F
	LDA Frame_Counter
	STA $0762,X
loc_01_A57F:
	JSR Objects_SharedSub29
	JSR Objects_SharedSub32
	LDA Objects_Collision,X
	TAY
	AND #$04
	BEQ loc_01_A5A3
	LDA Objects_Frame,X
	BNE loc_01_A595
	LDA #$C0
	STA Objects_YVel,X
loc_01_A595:
	CMP #$02
	BNE loc_01_A5A3
	LDA Frame_Counter
	AND #$3F
	BNE loc_01_A5A3
	LDA #$F0
	STA Objects_YVel,X
loc_01_A5A3:
	JSR Object_DrawMirrored
	JSR Object_DeleteIfOffscreen
	JMP Objects_SharedSub28
ObjGroup1_AttrWords_0C_Data1:
	.byte $00, $05, $04, $06
ObjGroup1_AttrWords_0C:
	LDA Objects_Frame,X
	BNE loc_01_A5D4
	LDA $055D
	BNE loc_01_A5C7
	LDA Music_Request
	ORA #$0A
	STA Music_Request
	LDA #$20
	STA Sound_RequestSFX
loc_01_A5C7:
	LDA #$FF
	STA $0541
	LDA #$00
	STA $05D4
	JMP loc_01_A68A
loc_01_A5D4:
	TAY
	LDA ObjGroup1_AttrWords_0C_Data1,Y
	CMP Player_Power
	BEQ loc_01_A5F9
	TAY
	INY
	STY $056E
	LDA Player_Power
	STA $F3
loc_01_A5E5:
	LDA #$30
	STA $053F
	LDA Sound_RequestSFX
	ORA #$20
	STA Sound_RequestSFX
	LDA #$00
	STA $0564
	BNE loc_01_A5FC
loc_01_A5F9:
	JSR Sound_PlaySFX20
loc_01_A5FC:
	JMP loc_01_A68A
Obj_0B_Init:
	LDA Gravity_Inverted
	STA Objects_Inverted,X
	JSR Objects_SharedSub30
	LDA #$10
	STA Objects_Timer2,X
	LDA $057C
	BEQ loc_01_A61D
	JSR Objects_SharedSub27
	LDY #$C8
	JSR Obj_0B_Sub1
	JMP loc_01_A624
loc_01_A61D:
	LDY #$10
	LDA $0573
	BEQ Obj_0B_Sub1
loc_01_A624:
	LDA #$3D
	STA Objects_Timer,X
	RTS
Obj_0B_Sub1:
	STY Objects_YVel,X
	STY Objects_Collision,X
	RTS
Objects_SharedSub27:
	LDY #$10
	LDA Player_X
	AND #$10
	BNE loc_01_A639
	LDY #$F0
loc_01_A639:
	STY Objects_XVel,X
	RTS
Obj_0D_Main:
	LDA Objects_Inverted,X
	ROR A
	ROR A
	STA Objects_SpriteAttr,X
	JSR Objects_SharedSub29
	LDA Objects_Collision,X
	AND #$04
	BEQ loc_01_A654
	LDA Objects_XVel,X
	BNE loc_01_A654
	JSR Objects_SharedSub31
loc_01_A654:
	JSR Objects_SharedSub32
	JSR Object_DrawMirrored
	JSR Object_DeleteIfOffscreen
Objects_SharedSub28:
	LDA Objects_Timer2,X
	BNE loc_01_A665
	JSR Object_HitTestPlayer
loc_01_A665:
	RTS
ObjGroup1_AttrRoutine:
	LDA #$01
	STA Temp_00
	JSR Sound_PlaySFX20
	LDA Player_Power
	BNE loc_01_A68A
	LDA #$02
	STA $056E
	LDA $056D
	BEQ loc_01_A67E
	JMP loc_01_A5E5
loc_01_A67E:
	LDA #$2F
	STA $053F
	LDA Objects_ID,X
	CMP #$23
	BEQ loc_01_A665
loc_01_A68A:
	LDA #$09
	JSR ScorePopup_Spawn
	LDA #$00
	STA Objects_State,X
	RTS
Sound_PlaySFX20:
	LDA Sound_RequestSFX
	ORA #$20
	STA Sound_RequestSFX
	RTS
loc_01_A69E:
	JMP loc_01_A73B
loc_01_A6A1:
	JMP loc_01_A738
Objects_SharedSub29:
	LDA Objects_Timer,X
	BEQ loc_01_A69E
	CMP #$2D
	BNE loc_01_A6B5
	LDA Sound_RequestSFX
	ORA #$02
	STA Sound_RequestSFX
loc_01_A6B5:
	BCS loc_01_A6A1
	LDA #$08
	STA $79EA,X
	DEC Objects_Var5,X
	BPL loc_01_A6EE
	LDA #$02
	STA Objects_Var5,X
	LDA Objects_Frozen
	BNE loc_01_A6EE
	LDA Objects_Inverted,X
	BEQ loc_01_A6E1
	LDA Objects_Y,X
	CLC
	ADC #$01
	STA Objects_Y,X
	LDA Objects_YHi,X
	ADC #$00
	STA Objects_YHi,X
	JMP loc_01_A6EE
Objects_SharedData36:
	.byte $0F, $FF
loc_01_A6E1:
	LDA Objects_Y,X
	SEC
	SBC #$01
	STA Objects_Y,X
	LDA Objects_YHi,X
	SBC #$00
	STA Objects_YHi,X
loc_01_A6EE:
	JSR Object_DrawMirrored
	LDA Player_PipeState
	BNE loc_01_A732
	LDY #$00
	JSR Object_IsOffscreen
	BNE loc_01_A732
	STY Temp_00
	LDY Objects_Inverted,X
	LDA Objects_Y,X
	AND #$F0
	CLC
	ADC Objects_SharedData36,Y
	SEC
	SBC Camera_Y
	LDY Temp_00
	STA Sprite_RAM,Y
	STA Sprite_RAM+4,Y
	LDA #$77
	STA Sprite_RAM+1,Y
	STA Sprite_RAM+5,Y
	LDA #$20
	STA Sprite_RAM+2,Y
	STA Sprite_RAM+6,Y
	LDA a:Objects_ScreenX,X
	STA Sprite_RAM+3,Y
	CLC
	ADC #$08
	STA Sprite_RAM+7,Y
loc_01_A732:
	JSR Objects_SharedSub28
	JSR Object_DeleteIfOffscreen
loc_01_A738:
	PLA
	PLA
	RTS
loc_01_A73B:
	LDA Objects_Frozen
	BEQ loc_01_A744
	JSR Object_DrawMirrored
	PLA
	PLA
loc_01_A744:
	RTS
Objects_SharedSub30:
	LDY #$00
	LDA Objects_X,X
	SEC
	SBC Scroll_X
	CMP Player_ScreenX
	BCC loc_01_A751
	INY
loc_01_A751:
	STY $0583
	RTS
Objects_SharedSub31:
	LDY #$10
	LDA $0583
	BNE loc_01_A75E
	LDY #$F0
loc_01_A75E:
	STY Objects_XVel,X
	RTS
Objects_SharedSub32:
	JSR Object_MoveXY
	LDA Objects_Collision,X
	TAY
	AND #$04
	BEQ loc_01_A76E
	JSR Object_LandOnFloor
loc_01_A76E:
	TYA
	AND #$08
	BEQ loc_01_A777
	LDA #$04
	STA Objects_YVel,X
loc_01_A777:
	LDA $04A0
	CMP #$F3
	BNE loc_01_A78E
	LDA #$D0
	STA Objects_YVel,X
	LDA Objects_X,X
	ASL A
	ASL A
	ASL A
	ASL A
	EOR Objects_XVel,X
	AND #$80
	BNE loc_01_A7AC
loc_01_A78E:
	TYA
	AND #$03
	BEQ loc_01_A7B2
	CPX #$05
	BNE loc_01_A7AC
	LSR A
	LDA Objects_X,X
	AND #$0F
	LDY #$03
	BCS loc_01_A7A2
	LDY #$03
loc_01_A7A2:
	STY Temp_00
	CLC
	ADC Temp_00
	CMP #$08
	BCS loc_01_A7AC
	RTS
loc_01_A7AC:
	JSR Object_TurnAround
	JSR Object_FlipH
loc_01_A7B2:
	RTS
Obj_19_Init:
	LDA Gravity_Inverted
	STA Objects_Inverted,X
	LDA #$10
	STA Objects_Timer2,X
	LDA $057C
	BEQ loc_01_A7C9
	JSR Objects_SharedSub27
	JMP loc_01_A7D0
loc_01_A7C9:
	LDY #$10
	LDA $0573
	BEQ loc_01_A7D6
loc_01_A7D0:
	LDA #$3D
	STA Objects_Timer,X
	RTS
loc_01_A7D6:
	STY Objects_YVel,X
	STY Objects_Collision,X
	RTS
Obj_19_Main:
	LDA Objects_Inverted,X
	ROR A
	ROR A
	STA Objects_SpriteAttr,X
	LDA $057C
	BPL loc_01_A7ED
	LDA Frame_Counter
	STA $0762,X
loc_01_A7ED:
	JSR Objects_SharedSub29
	JSR Objects_SharedSub32
	JSR Object_DrawMirrored
	JSR Object_DeleteIfOffscreen
	LDA Objects_YVel,X
	BNE loc_01_A7FF
	STA Objects_XVel,X
loc_01_A7FF:
	JMP Objects_SharedSub28
ObjGroup1_AttrWords_19:
	LDA Player_Power
	CMP #$02
	BEQ loc_01_A816
	LDA #$30
	STA $053F
	LDA #$03
	STA $056E
	LDA Player_Power
	STA $F3
loc_01_A816:
	JSR Sound_PlaySFX20
	LDA #$00
	STA Objects_State,X
	STA $0570
	JMP loc_01_A68A
Obj_1B_Init:
	LDA $0573
	STA Objects_Var6,X
	LDY #$F0
	CMP #$02
	BEQ loc_01_A832
	LDY #$10
loc_01_A832:
	STY Player_XVel
	LDA $0572
	STA Objects_Var5,X
	LDA #$00
	STA Objects_OffscreenV,X
	STA Objects_OffscreenH,X
	STA $0572
	STA Objects_SpriteAttr,X
	LDA #$0A
	STA Objects_TimerHold+6,X
	JSR Objects_SharedSub26
	RTS
Obj_1B_Main:
	LDY Objects_TimerHold+6,X
	BNE loc_01_A88C
	LDA #$00
	STA Objects_State,X
	LDA Objects_Var5,X
	LSR A
	LSR A
	LSR A
	LSR A
	TAY
	LDA Objects_SharedData30,Y
	STA Temp_0B
	LDA Objects_XHi,X
	STA Temp_0E
	LDA Objects_X,X
	STA Temp_0F
	LDA Objects_YHi,X
	STA Temp_0C
	LDA Objects_Y,X
	STA Temp_0D
	JSR Effect526_Spawn
	LDY #$0A
	LDA Objects_XVel,X
	BPL loc_01_A883
	LDY #$F6
loc_01_A883:
	TYA
	CLC
	ADC Objects_ScreenX,X
	STA Objects_ScreenX,X
	JMP Object_HitTestPlayer
loc_01_A88C:
	LDA Objects_TimerHold+6,X
	CMP #$05
	BNE loc_01_A8A0
	LDA Objects_ScreenX,X
	STA $07A5
	LDA Objects_ScreenY,X
	STA $07A4
	JMP loc_01_A8D9
loc_01_A8A0:
	CMP #$0A
	BNE loc_01_A8D9
	LDA Objects_Var5,X
	AND #$0F
	TAY
	LDA Objects_SharedData29,Y
	BEQ loc_01_A8D9
	STA Temp_00
	LDY #$05
	LDA Objects_State,Y
	LDA Temp_00
	STA Objects_ID,Y
	LDA Objects_X,X
	STA a:Objects_X,Y
	LDA Objects_XHi,X
	STA a:Objects_XHi,Y
	LDA Objects_Y,X
	SEC
	SBC #$01
	STA a:Objects_Y,Y
	LDA Objects_YHi,X
	SBC #$00
	STA a:Objects_YHi,Y
	LDA #$01
	STA Objects_State,Y
loc_01_A8D9:
	JSR Object_MoveX
	JSR Objects_SharedSub26
	LDY Objects_TimerHold+6,X
	LDA Objects_SharedData31,Y
	LDY Objects_Var6,X
	CPY #$02
	BEQ loc_01_A8EF
	JSR Math_Negate
loc_01_A8EF:
	STA Objects_XVel,X
	DEC Objects_TimerHold+6,X
	RTS
ObjGroup1_AttrWords_1B:
	LDY #$10
	LDA Player_X
	CMP Objects_X,X
	BPL loc_01_A8FF
	LDY #$F0
loc_01_A8FF:
	STY Player_XVel
	LDY #$0F
	LDA Player_X
	PHA
	AND #$0F
	CMP #$08
	BPL loc_01_A90E
	LDY #$00
loc_01_A90E:
	STY Temp_00
	PLA
	AND #$F0
	ORA Temp_00
	STA Player_X
	RTS
Obj_1E_Data1:
	.byte $04, $E0, $E0, $E0
Obj_1E_Data2:
	.byte $08, $FF, $FF, $FF
Obj_1E_Init:
	LDA Gravity_Inverted
	STA Objects_Inverted,X
	LDA #$00
	STA Objects_XVel,X
	STA Objects_Var6,X
	LDA #$0C
	LDY $0573
	BEQ loc_01_A938
	LDA #$F3
	DEC Objects_YHi,X
loc_01_A938:
	CLC
	ADC Objects_Y,X
	STA Objects_Y,X
	BCC loc_01_A941
	INC Objects_YHi,X
loc_01_A941:
	LDA Obj_1E_Data2,Y
	STA Objects_Timer,X
	LDA Obj_1E_Data1,Y
	STA Objects_YVel,X
	LDA #$10
	STA Objects_Timer2,X
	LDA $057C
	BEQ loc_01_A95B
	LDA #$02
	STA Objects_SpriteAttr2,X
loc_01_A95B:
	RTS
Obj_1E_Data3:
	.byte $02, $FE
Obj_1E_Data4:
	.byte $20, $E0
Obj_1E_Data5:
	.byte $0A, $F6, $08
Obj_1E_Main:
	LDA Objects_Timer,X
	BEQ loc_01_A97B
	JSR Object_MoveY
	INC Objects_YVel,X
	LDA Objects_YVel,X
	CMP #$00
	BEQ loc_01_A976
	JMP loc_01_A9A4
loc_01_A976:
	LDA #$00
	STA Objects_Timer,X
loc_01_A97B:
	LDA Objects_Var6,X
	AND #$01
	TAY
	LDA Objects_XVel,X
	CLC
	ADC Obj_1E_Data3,Y
	STA Objects_XVel,X
	CMP Obj_1E_Data4,Y
	BNE loc_01_A991
	INC Objects_Var6,X
loc_01_A991:
	LDA Objects_XVel,X
	BPL loc_01_A996
	INY
loc_01_A996:
	LDA Obj_1E_Data5,Y
	CLC
	ADC #$06
	STA Objects_YVel,X
	JSR Object_MoveX
	JSR Object_MoveY
loc_01_A9A4:
	LDA #$40
	LDY Objects_XVel,X
	BEQ loc_01_A9B9
	BPL loc_01_A9AE
	LDA #$00
loc_01_A9AE:
	STA Objects_SpriteAttr,X
	LDA Objects_Inverted,X
	ROR A
	ROR A
	STA Objects_SpriteAttr,X
loc_01_A9B9:
	JSR Object_DrawMirrored
	JSR Object_DeleteIfOffscreen
	JMP Objects_SharedSub28
ObjGroup1_AttrWords_1E:
	LDA Player_Power
	CMP #$03
	BNE loc_01_A9CD
	JSR Sound_PlaySFX20
	BNE loc_01_A9E3
loc_01_A9CD:
	LDA Sound_RequestSFX
	ORA #$20
	STA Sound_RequestSFX
	LDA #$30
	STA $053F
	LDA #$04
	STA $056E
	LDA Player_Power
	STA $F3
loc_01_A9E3:
	LDA #$00
	STA $0570
	JMP loc_01_A68A
Obj_1F_Init:
	LDA #$20
	STA Objects_SpriteAttr,X
	LDA #$01
	STA Objects_SpriteAttr2,X
	RTS
Obj_1F_Data1:
	.byte $20, $28
Obj_1F_Main:
	LDA #$F0
	STA Objects_YVel,X
	JSR Object_MoveYCapped
	LDA Objects_YHi,X
	BMI loc_01_AA16
	JSR Object_DetectCollisions
	LDA $0633
	PHA
	ASL A
	ROL A
	ROL A
	AND #$03
	TAY
	PLA
	CMP $7CE3,Y
	BCC loc_01_AA1C
loc_01_AA16:
	LDA #$00
	STA Objects_State,X
	RTS
loc_01_AA1C:
	LDA Objects_Y,X
	AND #$0F
	BNE loc_01_AA28
	STA Objects_SpriteAttr,X
	JSR Obj_1F_Sub1
loc_01_AA28:
	LDA Objects_Y,X
	AND #$08
	LSR A
	LSR A
	LSR A
	STA Objects_Frame,X
	JMP Object_DrawMirrored
Obj_1F_Sub1:
	LDA Objects_XHi,X
	ASL A
	TAY
	LDA TileMem_ScreenPtrs,Y
	STA Temp_00
	LDA TileMem_ScreenPtrs+1,Y
	STA Temp_01
	LDA Objects_YHi,X
	BEQ loc_01_AA49
	INC Temp_01
loc_01_AA49:
	LDA Objects_Y,X
	AND #$F0
	STA Temp_02
	LDA Objects_X,X
	LSR A
	LSR A
	LSR A
	LSR A
	ORA Temp_02
	TAY
	LDA #$85
	STA (Temp_00),Y
	LDA Objects_OffscreenH,X
	CMP #$03
	BCS loc_01_AAC3
	LDA Objects_Y,X
	LDY Objects_YHi,X
	BNE loc_01_AA6E
	CMP #$F0
	BCC loc_01_AA71
	INY
loc_01_AA6E:
	CLC
	ADC #$10
loc_01_AA71:
	ASL A
	ADC #$00
	ASL A
	ADC #$00
	PHA
	AND #$03
	ORA Obj_1F_Data1,Y
	LDY PPU_BufferLen
	STA PPU_Buffer,Y
	STA PPU_Buffer+5,Y
	PLA
	AND #$C0
	STA Temp_00
	LDA Objects_X,X
	LSR A
	LSR A
	LSR A
	ORA Temp_00
	STA PPU_Buffer+1,Y
	CLC
	ADC #$01
	STA PPU_Buffer+6,Y
	LDA #$82
	STA PPU_Buffer+2,Y
	STA PPU_Buffer+7,Y
	LDA #$C4
	STA PPU_Buffer+3,Y
	LDA #$C4
	STA PPU_Buffer+4,Y
	LDA #$C6
	STA PPU_Buffer+8,Y
	LDA #$C6
	STA PPU_Buffer+9,Y
	LDA #$00
	STA PPU_Buffer+10,Y
	TYA
	CLC
	ADC #$0A
	STA PPU_BufferLen
loc_01_AAC3:
	RTS
Obj_08_Init:
	LDA Objects_Y,X
	BNE loc_01_AACA
	DEC Objects_YHi,X
loc_01_AACA:
	DEC Objects_Y,X
loc_01_AACC:
	RTS
Obj_08_Main:
	JSR Object_DeleteIfOffscreen
	LDA $055D
	BEQ loc_01_AACC
	LDA Objects_Frozen
	BNE loc_01_AB09
	LDA Player_InAir
	BNE loc_01_AB09
	LDA Pad_HeldNow
	AND #$08
	BEQ loc_01_AB09
	JSR Object_OffsetFromPlayerX
	LDA Temp_0E
	CLC
	ADC #$02
	CMP #$04
	BCS loc_01_AB09
	JSR Object_OffsetFromPlayerY
	INC Temp_0E
	BNE loc_01_AB09
	LDY #$01
	LDA $0375
	BEQ loc_01_AAFF
	LDY #$03
loc_01_AAFF:
	STY $03C7
	LDA #$00
	STA $0713
	STA Player_XVel
loc_01_AB09:
	JMP Object_DrawByFrame
Obj_05_Init:
	LDA #$22
	STA $7C23,X
	INC $0470,X
	RTS
Obj_09_Main:
	LDA #$3A
	STA CHRBank_Regs+4
	LDA #$3B
	STA CHRBank_Regs+5
	JSR Objects_SharedSub39
	LDA Objects_Var1,X
	BEQ loc_01_AB29
	JSR Objects_SharedSub33
loc_01_AB29:
	LDA Objects_Var1,X
	JSR JumpTable_Dispatch
Obj_09_Main_Table:
	.word loc_01_AD6B
	.word Obj_09_Main_Table_01
	.word Obj_09_Main_Table_02
	.word Obj_09_Main_Table_03
	.word Obj_09_Main_Table_04
	.word Obj_09_Main_Table_05
	.word Obj_09_Main_Table_06
	.word Obj_09_Main_Table_07
	.word Obj_09_Main_Table_08
	.word Obj_09_Main_Table_09
	.word loc_01_B390
	.word loc_01_B43A
	.word loc_01_B46A
	.word Obj_09_Main_Table_0D
	.word Obj_09_Main_Table_0E
	.word Obj_09_Main_Table_0F
Obj_09_Main_Table_01:
	LDA #$40
	STA Objects_Timer,X
	LDA #$03
	STA Objects_Var5,X
loc_01_AB58:
	INC Objects_Var1,X
	RTS
Obj_09_Data1:
	.byte $00, $00, $03, $02
Obj_09_Main_Table_02:
	JSR Objects_SharedSub34
	LDA Objects_Timer,X
	PHA
	LSR A
	LSR A
	LSR A
	LSR A
	TAY
	LDA Obj_09_Data1,Y
	STA Objects_Frame,X
	PLA
	BEQ loc_01_AB7C
	CMP #$20
	BNE loc_01_AB7B
	JSR Objects_SharedSub35
loc_01_AB7B:
	RTS
loc_01_AB7C:
	DEC Objects_Var5,X
	BEQ loc_01_AB58
	LDA #$40
	STA Objects_Timer,X
	RTS
Obj_09_Main_Table_03:
	LDA #$01
	STA Objects_Frame,X
	LDA Objects_Timer,X
	BEQ loc_01_ABA6
	CMP #$01
	BNE loc_01_ABA5
	LDA #$82
	STA Objects_YVel,X
	LDA #$01
	STA Sound_RequestSFX1
	LDA #$06
	STA Objects_Frame,X
	INC Objects_Var1,X
loc_01_ABA5:
	RTS
loc_01_ABA6:
	LDA #$30
	STA Objects_Timer,X
	RTS
Obj_09_Main_Table_04:
	JSR Object_MoveXY
	LDA Objects_YVel,X
	BMI loc_01_ABB7
	LDA #$FF
	STA Objects_YVel,X
loc_01_ABB7:
	LDA Objects_YHi,X
	BPL loc_01_ABC3
	LDA Objects_Y,X
	CMP #$C0
	BCS loc_01_ABC3
	INC Objects_Var1,X
loc_01_ABC3:
	RTS
Obj_09_Main_Table_05:
	LDA Player_X
	CLC
	ADC #$0C
	AND #$E0
	STA Objects_X,X
	LDA #$00
	STA Objects_YVel,X
	INC Objects_Var1,X
	RTS
Obj_09_Main_Table_06:
	LDA #$02
	STA Objects_Var2,X
	JSR Objects_SharedSub36
	LDA Objects_YVel,X
	CMP #$40
	BPL loc_01_ABE5
	INC Objects_YVel,X
	INC Objects_YVel,X
loc_01_ABE5:
	JSR Objects_SharedSub37
	LDA Objects_Collision,X
	AND #$04
	BEQ loc_01_AC0C
	JSR Object_LandOnFloor
	LDA #$2C
	STA $7C20
	LDA #$08
	STA Sound_RequestSFX
	LDA #$35
	STA Objects_Timer,X
	LDA #$07
	STA Objects_Frame,X
	LDA Block_ChangeType
	BNE loc_01_AC0C
	INC Objects_Var1,X
loc_01_AC0C:
	JSR Object_DetectCollisions
	LDA $0633
	CMP #$DB
	BNE loc_01_AC1D
	JSR Objects_SharedSub41
	LDA #$08
	STA Objects_Var1,X
loc_01_AC1D:
	RTS
Obj_09_Main_Table_07:
	LDA Objects_Timer,X
	BNE loc_01_AC27
	LDA #$01
	STA Objects_Var1,X
loc_01_AC27:
	RTS
Obj_09_Main_Table_08:
	LDA #$06
	STA Objects_Frame,X
	LDA $04E3
	BNE loc_01_AC3A
	LDA #$20
	STA Sound_RequestSFX3
	JSR Obj_09_Sub1
loc_01_AC3A:
	LDA #$D0
	STA Objects_YVel,X
	JSR Object_MoveYCapped
	LDA Objects_YHi,X
	BPL loc_01_AC73
	LDA Objects_Y,X
	CMP #$C0
	BCS loc_01_AC73
	INC Objects_Var6,X
	LDA Objects_Var6,X
	CMP #$03
	BCC loc_01_AC71
	LDA #$0A
	STA Objects_Var1,X
	LDA #$10
	STA Music_RequestB
	LDA #$01
	STA $05D3
	LDA #$06
	STA Objects_Frame,X
	LDA Objects_SpriteAttr2,X
	ORA #$80
	STA Objects_SpriteAttr2,X
	RTS
loc_01_AC71:
	INC Objects_Var1,X
loc_01_AC73:
	RTS
Obj_09_Sub1:
	LDA #$00
	STA Objects_OffscreenH,X
	STA Objects_OffscreenV,X
	JSR ExtraObj_FindSlot
	LDA #$16
	STA ExtraObj_ID,Y
	LDA Objects_X,X
	CLC
	ADC #$08
	STA ExtraObj_X,Y
	LDA Objects_Y,X
	CLC
	ADC #$20
	STA ExtraObj_Y,Y
	LDA Objects_YHi,X
	ADC #$00
	STA Objects_Var3+5,Y
	LDA #$1F
	STA ExtraObj_Var1,Y
	RTS
Obj_09_Main_Table_09:
	LDA Player_X
	CLC
	ADC #$18
	AND #$C0
	STA Objects_X,X
	LDA #$00
	STA Objects_YVel,X
	LDA #$06
	STA Objects_Var1,X
	RTS
Obj_09_Main_Table_0D:
	LDA Objects_Timer,X
	BNE loc_01_ACD2
	LDA #<Objects_SharedSub91
	STA FarCall_Target
	LDA #>Objects_SharedSub91
	STA FarCall_Target+1
	LDA #.bank(Objects_SharedSub91)
	JSR FarCall_MapC000
	LDA #$00
	STA $0713
	LDA #$01
	STA $0787
	STA a:Level_ExitRequest
loc_01_ACD2:
	RTS
Obj_09_Main_Table_0E:
	LDA #$06
	STA Objects_Frame,X
	JSR Object_MoveXY
	LDA Objects_Collision,X
	AND #$04
	BEQ loc_01_ACED
	INC Objects_Var1,X
	LDA #$08
	STA Sound_RequestSFX
	LDA #$10
	STA Objects_Timer,X
loc_01_ACED:
	RTS
Obj_09_Main_Table_0F:
	LDA #$07
	LDY Objects_Timer,X
	BNE loc_01_ACF7
	LDA #$04
loc_01_ACF7:
	STA Objects_Frame,X
	RTS
Objects_SharedData37:
	.byte $10, $F0
Obj_05_Main:
	LDA #$3A
	STA CHRBank_Regs+4
	LDA #$3B
	STA CHRBank_Regs+5
	LDA Objects_Frozen
	BNE loc_01_AD45
	LDA $79FE
	BEQ loc_01_AD13
	DEC $79FE
loc_01_AD13:
	LDA $79FF
	AND #$1F
	BEQ loc_01_AD1D
	DEC $79FF
loc_01_AD1D:
	JSR Obj_05_Sub1
	JSR Obj_05_Sub2
Objects_SharedSub33:
	JSR Object_PlayerContact
	LDA $0788,X
	BEQ loc_01_AD45
	LDA #$08
	STA Objects_Timer2,X
	LDA Player_YVel
	BMI loc_01_AD45
	LDA #$D0
	STA Player_YVel
	JSR Objects_SharedSub40
	LDA Objects_SharedData37,Y
	STA Player_XVel
	LDA #$02
	STA Sound_RequestSFX1
loc_01_AD45:
	LDA Objects_Var1,X
	BEQ loc_01_AD52
	JSR Objects_SharedSub39
	LDA Objects_Var1,X
	CMP #$01
	BEQ loc_01_AD57
loc_01_AD52:
	LDA #$FF
	STA Objects_OffscreenH,X
loc_01_AD57:
	RTS
Obj_05_Sub1:
	LDA Objects_Var1,X
	JSR JumpTable_Dispatch
Obj_05_Sub1_Table:
	.word loc_01_AD6B
	.word Obj_05_Sub1_Table_01
	.word loc_01_B390
	.word loc_01_B43A
	.word loc_01_B46A
	.word Obj_05_Sub1_Table_05
	.word loc_01_AD57
loc_01_AD6B:
	JSR Objects_SharedSub39
	LDA Objects_OffscreenH,X
	BNE loc_01_ADB3
	LDA Scroll_X
	CMP #$07
	BCS loc_01_ADB3
	LDA #$00
	STA Scroll_X
	STA Player_XVel
	LDA Player_InAir
	BNE loc_01_ADB3
	LDY Objects_ID,X
	CPY #$09
	BNE loc_01_AD8E
	LDA #$B0
	BNE loc_01_AD9D
loc_01_AD8E:
	LDA #$EF
	STA Scroll_Y
	LDA #$50
	LDY Objects_ID,X
	CPY #$05
	BNE loc_01_AD9D
	LDA #$54
loc_01_AD9D:
	STA Music_Request
	INC $06D5
	LDA #$02
	STA $03D5
	LDA #$03
	STA Objects_Var2,X
	LDA #$30
	STA Objects_Timer4,X
	INC Objects_Var1,X
loc_01_ADB3:
	RTS
Obj_05_Sub1_Table_01:
	JSR Obj_05_Sub4
	LDA $055B
	AND #$1F
	ORA $79FE
	BNE loc_01_ADD3
	LDA Objects_SpriteAttr,X
	PHA
	JSR Objects_SharedSub34
	PLA
	CMP Objects_SpriteAttr,X
	BEQ loc_01_ADD3
	ORA #$13
	STA $79FF
loc_01_ADD3:
	LDA Objects_Var2,X
	JSR JumpTable_Dispatch
Obj_05_Table:
	.word Obj_05_Table_00
	.word Obj_05_Table_01
	.word Obj_05_Table_02
	.word Obj_05_Table_03
Obj_05_Data1:
	.byte $08, $05, $04, $05, $08
Obj_05_Data2:
	.byte $40, $40, $00, $00, $00
Obj_05_Table_00:
	JSR Obj_05_Sub3
	LDA $79FF
	AND #$1F
	BEQ loc_01_AE07
	LSR A
	LSR A
	AND #$07
	TAY
	LDA $79FF
	AND #$40
	EOR Obj_05_Data2,Y
	STA Objects_SpriteAttr,X
	LDA Obj_05_Data1,Y
loc_01_AE07:
	STA Objects_Frame,X
	LDA $054E
	CMP #$01
	BNE loc_01_AE1B
	LDA #$00
	STA Objects_Timer,X
	STA Objects_Timer4,X
	BNE loc_01_AE20
loc_01_AE1B:
	LDA Objects_Timer,X
	BNE loc_01_AE51
loc_01_AE20:
	JSR Objects_SharedSub36
	LDA Objects_YVel,X
	CMP #$40
	BPL loc_01_AE2B
	INC Objects_YVel,X
loc_01_AE2B:
	LDA Objects_Collision,X
	AND #$04
	BEQ loc_01_AE40
	JSR Object_LandOnFloor
	LDA #$10
	LDY Objects_Timer4,X
	BNE loc_01_AE3D
	LDA #$B0
loc_01_AE3D:
	STA Objects_Timer,X
loc_01_AE40:
	RTS
Obj_05_Data3:
	.byte $08, $10, $18, $20, $28, $30, $38, $40, $48, $50, $50, $50, $50, $50, $50, $50
loc_01_AE51:
	LDA $79FF
	AND #$1F
	BNE loc_01_AE5B
	INC Objects_Frame,X
loc_01_AE5B:
	LDA Objects_Timer,X
	CMP #$01
	BEQ loc_01_AEDC
	CMP #$80
	BNE loc_01_AE8F
	LDA #$01
	STA Objects_Var2,X
	LDA #$A0
	STA Objects_YVel,X
	JSR Objects_SharedSub40
	STY Temp_00
	LDA Temp_0F
	BPL loc_01_AE7A
	JSR Math_Negate
loc_01_AE7A:
	LSR A
	LSR A
	LSR A
	LSR A
	AND #$0F
	TAY
	LDA Obj_05_Data3,Y
	LDY Temp_00
	DEY
	BNE loc_01_AE8C
	JSR Math_Negate
loc_01_AE8C:
	STA Objects_XVel,X
	RTS
loc_01_AE8F:
	LDA Frame_Counter
	AND #$0F
	BNE loc_01_AED9
	LDA Objects_ID,X
	CMP #$05
	BNE loc_01_AED9
	JSR ExtraObj_FindSlot
	LDA Objects_X,X
	STA ExtraObj_X,Y
	LDA Objects_Y,X
	STA ExtraObj_Y,Y
	LDA Objects_YHi,X
	STA Objects_Var3+5,Y
	LDA #$D0
	STA ExtraObj_XVel,Y
	STY Temp_00
	JSR Object_PlayerDistX
	LDA Obj_05_Data4,Y
	LDY Temp_00
	STA ExtraObj_YVel,Y
	LDA #$01
	STA ExtraObj_ID,Y
	TXA
	ASL A
	ASL A
	ASL A
	ASL A
	ORA #$0F
	STA ExtraObj_Var1,Y
	LDA #$00
	STA ExtraObj_SpawnIndex,Y
	LDA #$01
	STA $05A5,Y
loc_01_AED9:
	RTS
Obj_05_Data4:
	.byte $12, $EE
loc_01_AEDC:
	LDA #$F0
	STA Objects_YVel,X
	RTS
Obj_05_Data5:
	.byte $00, $80
Obj_05_Table_01:
	LDA Objects_X,X
	CMP #$C0
	BCC loc_01_AEED
	LDA #$C0
	STA Objects_X,X
loc_01_AEED:
	LDA Objects_YVel,X
	BPL loc_01_AEF4
	JSR Obj_05_Sub3
loc_01_AEF4:
	LDA #$00
	STA Objects_Frame,X
	JSR Objects_SharedSub36
	LDA Objects_YVel,X
	BMI loc_01_AF04
	CMP #$50
	BCS loc_01_AF0A
loc_01_AF04:
	INC Objects_YVel,X
	INC Objects_YVel,X
	INC Objects_YVel,X
loc_01_AF0A:
	LDA Objects_YVel,X
	BPL loc_01_AF12
	CMP #$E0
	BCC loc_01_AF3E
loc_01_AF12:
	JSR Objects_SharedSub40
	LDA Obj_05_Data5,Y
	EOR Objects_XVel,X
	BPL loc_01_AF3E
	JSR Object_PlayerDistY
	DEY
	BEQ loc_01_AF3E
	LDA #$02
	STA Objects_Var2,X
	LDA #$0A
	STA Objects_Timer,X
	LDA Objects_X,X
	CLC
	ADC #$08
	AND #$F0
	STA Objects_Var7+5,X
	LDA #$E0
	STA Objects_YVel,X
	LDA #$00
	STA Objects_XVel,X
	RTS
loc_01_AF3E:
	LDA Objects_Collision,X
	AND #$04
	BEQ loc_01_AF69
	JSR Object_LandOnFloor
	STA Objects_XVel,X
	LDA #$2C
	STA $7C20
	LDA #$08
	STA Sound_RequestSFX
	LDA #$35
	STA Objects_Timer,X
	LDA Random_Bytes+1,X
	AND #$1F
	ADC #$67
	STA Objects_Timer4,X
	STA Objects_Var4,X
	LDA #$03
	STA Objects_Var2,X
loc_01_AF69:
	RTS
Obj_05_Table_02:
	LDA #$00
	STA $79FE
	LDA #$06
	STA Objects_Frame,X
	LDA Objects_Timer,X
	BEQ loc_01_AF89
	LDA Objects_X,X
	CMP Objects_Var7+5,X
	BEQ loc_01_AF88
	INC Objects_X,X
	BCC loc_01_AF88
	DEC Objects_X,X
	DEC Objects_X,X
loc_01_AF88:
	RTS
loc_01_AF89:
	JSR Objects_SharedSub36
	LDA Objects_YVel,X
	BMI loc_01_AF94
	CMP #$70
	BCS loc_01_AF99
loc_01_AF94:
	CLC
	ADC #$06
	STA Objects_YVel,X
loc_01_AF99:
	JMP loc_01_AF3E
Obj_05_Table_03:
	JSR Objects_SharedSub36
	LDA Objects_YVel,X
	CMP #$40
	BPL loc_01_AFA9
	INC Objects_YVel,X
	INC Objects_YVel,X
loc_01_AFA9:
	JSR Objects_SharedSub37
	LDA Objects_Collision,X
	AND #$04
	BEQ loc_01_AFB5
	JSR Object_LandOnFloor
loc_01_AFB5:
	LDA Objects_Timer,X
	BEQ loc_01_AFC0
	LDA #$07
	STA Objects_Frame,X
	RTS
loc_01_AFC0:
	LDA Objects_Timer4,X
	BNE loc_01_AFE4
	LDA #$00
	STA Objects_Var2,X
	LDA Random_Bytes+1,X
	AND #$7F
	ORA #$80
	STA Objects_Timer4,X
	RTS
Obj_05_Data6:
	.byte $04, $05, $05, $05, $04, $05, $05, $05
Obj_05_Data7:
	.byte $00, $00, $00, $00, $00, $40, $40, $40
loc_01_AFE4:
	CMP #$20
	BCC loc_01_AFFE
	LSR A
	LSR A
	CLC
	ADC Objects_Var4,X
	AND #$07
	TAY
	LDA Obj_05_Data6,Y
	STA Objects_Frame,X
	LDA Obj_05_Data7,Y
	STA Objects_SpriteAttr,X
	RTS
loc_01_AFFE:
	CMP #$0C
	LDA #$05
	BCS loc_01_B006
	LDA #$08
loc_01_B006:
	STA Objects_Frame,X
Objects_SharedSub34:
	JSR Objects_SharedSub40
	LDA Objects_SharedData38,Y
	STA Objects_SpriteAttr,X
	RTS
Objects_SharedData38:
	.byte $40, $00
Obj_05_Data8:
	.byte $00, $00, $03, $02, $00, $00, $00, $00
Obj_05_Sub2:
	LDA $79FE
	BEQ loc_01_B039
	LSR A
	LSR A
	LSR A
	LSR A
	AND #$07
	TAY
	LDA Obj_05_Data8,Y
	STA Objects_Frame,X
	LDA $79FE
	CMP #$10
	BNE loc_01_B039
	JSR Objects_SharedSub35
loc_01_B039:
	RTS
Objects_SharedData39:
	.byte $F0, $10
Objects_SharedData40:
	.byte $F8, $18
Objects_SharedData41:
	.byte $00, $08, $10, $18, $08, $00, $00, $10
Objects_SharedSub35:
	LDY #$04
loc_01_B048:
	LDA Objects_State,Y
	BEQ loc_01_B051
	DEY
	BPL loc_01_B048
	RTS
loc_01_B051:
	TYA
	TAX
	JSR Object_ClearVars
	LDA #$02
	STA Objects_State,X
	LDA #$75
	STA Objects_ID,X
	LDA #$02
	STA Objects_Var1,X
	LDA #$10
	STA a:Objects_YVel,Y
	LDX Object_Slot
	LDA Objects_Y,X
	CLC
	ADC #$10
	STA a:Objects_Y,Y
	LDA Objects_YHi,X
	ADC #$00
	STA a:Objects_YHi,Y
	LDA Objects_SpriteAttr,X
	ASL A
	ASL A
	ROL A
	AND #$01
	TAX
	STX Temp_00
	LDA Objects_SharedData39,X
	STA a:Objects_XVel,Y
	LDX Object_Slot
	LDA Objects_XHi,X
	STA a:Objects_XHi,Y
	LDA Objects_X,X
	LDX Temp_00
	CLC
	ADC Objects_SharedData40,X
	STA a:Objects_X,Y
	LDA Random_Bytes+1,Y
	AND #$07
	TAX
	LDA Objects_SharedData41,X
	STA $0774,Y
	LDA #$01
	STA Objects_SpriteAttr2,Y
	ASL A
	STA Objects_Timer,Y
	LDA #$02
	STA Sound_RequestSFX3
	LDX Object_Slot
	RTS
Obj_05_Sub3:
	LDA $7A00
	BNE loc_01_B0CF
	LDA Random_Bytes+1,X
	AND #$3F
	ADC #$60
	STA $7A00
	LDA #$3F
	STA $79FE
	RTS
loc_01_B0CF:
	DEC $7A00
	RTS
Objects_SharedSub36:
	JSR Object_MoveX
	JSR Object_MoveY
	LDY Objects_X,X
	LDA Objects_XVel,X
	BEQ loc_01_B0EF
	BMI loc_01_B0E7
	CPY #$E0
	BCS loc_01_B0EB
	BCC loc_01_B0EF
loc_01_B0E7:
	CPY #$08
	BCS loc_01_B0EF
loc_01_B0EB:
	LDA #$00
	STA Objects_XVel,X
loc_01_B0EF:
	JSR Object_DetectCollisions
	LDA Objects_Var2,X
	CMP #$02
	BNE loc_01_B0FE
	LDA $04A0
	STA $79FC
loc_01_B0FE:
	LDA Objects_Collision,X
	PHA
	LDA Objects_X,X
	PHA
	CLC
	ADC #$10
	STA Objects_X,X
	JSR Object_DetectCollisions
	PLA
	STA Objects_X,X
	PLA
	ORA Objects_Collision,X
	STA Objects_Collision,X
	LDA Objects_Var2,X
	CMP #$02
	BNE loc_01_B120
	LDA $04A0
	STA $79FD
loc_01_B120:
	RTS
Objects_SharedData42:
	.byte $08, $18
Objects_SharedSub37:
	LDY #$01
loc_01_B125:
	LDA $79FC,Y
	CMP #$F4
	BEQ loc_01_B130
	CMP #$AA
	BNE loc_01_B160
loc_01_B130:
	LDA #$00
	STA $79FC,Y
	LDA #$02
	STA Block_ChangeType
	LDA Objects_Y,X
	CLC
	ADC #$30
	AND #$F0
	STA $0523
	LDA Objects_YHi,X
	ADC #$00
	STA $0522
	LDA Objects_X,X
	CLC
	ADC Objects_SharedData42,Y
	AND #$F0
	STA $0521
	LDA Objects_XHi,X
	ADC #$00
	STA $0520
	JMP Objects_SharedSub38
loc_01_B160:
	DEY
	BPL loc_01_B125
	RTS
Objects_SharedSub38:
	LDA #$01
	STA Sound_RequestSFX3
	JSR ObjectRAM_ShiftPrev
	LDA #$02
	STA $041A
	LDA $0523
	CLC
	SBC Camera_Y
	STA $041D
	CLC
	ADC #$08
	STA $0429
	LDA $0521
	SEC
	SBC Scroll_X
	STA $0420
	LDA #$00
	STA $0426
	STA $042C
	LDA #$FA
	STA $0423
	RTS
Objects_SharedData43:
	.byte $81, $83, $85, $71, $87, $89, $8B, $8D, $8F, $91, $93, $95, $00, $00, $00, $00
	.byte $81, $83, $85, $71, $87, $89, $8B, $8D, $97, $99, $9B, $9D, $00, $00, $00, $00
	.byte $9F, $A1, $A3, $A5, $A7, $A9, $AB, $AD, $8F, $91, $93, $95, $00, $00, $00, $00
	.byte $9F, $A1, $B1, $A5, $B3, $B5, $B7, $AD, $B9, $91, $93, $95, $00, $00, $00, $00
	.byte $71, $C3, $C3, $71, $C5, $C7, $C7, $C5, $C9, $CB, $CB, $C9, $00, $00, $00, $FF
	.byte $71, $CF, $D1, $71, $D3, $D5, $F7, $D9, $DB, $DD, $DF, $E1, $00, $00, $00, $00
	.byte $E3, $E5, $E5, $E3, $E7, $E9, $E9, $E7, $EB, $ED, $ED, $EB, $00, $00, $00, $FF
	.byte $71, $C3, $C3, $71, $C5, $C7, $C7, $C5, $EF, $F1, $F1, $EF, $00, $00, $00, $FF
	.byte $71, $CF, $D1, $71, $D3, $D5, $C1, $CD, $F9, $FB, $FD, $FF, $00, $00, $00, $00
Objects_SharedData44:
	.byte $00, $08, $10, $18, $00, $08, $10, $18, $00, $08, $10, $18, $18, $10, $08, $00
	.byte $18, $10, $08, $00, $18, $10, $08, $00
Objects_SharedData45:
	.byte $00, $00, $00, $00, $10, $10, $10, $10, $20, $20, $20, $20, $20, $20, $20, $20
	.byte $10, $10, $10, $10, $00, $00, $00, $00
Objects_SharedData46:
	.byte $80, $40, $20, $10
Objects_SharedData47:
	.byte $01, $01, $01, $01, $02, $02, $02, $02, $04, $04, $04, $04
Objects_SharedData48:
	.byte $50, $54, $58, $5C, $60, $64, $68, $6C, $70, $74, $78, $7C, $00, $00, $00, $00
	.byte $DC, $D8, $D4, $D0, $EC, $E8, $E4, $E0, $FC, $F8, $F4, $F0
Objects_SharedSub39:
	JSR Object_CalcScreenPos
	LDA Objects_ScreenY,X
	STA Temp_00
	LDA Objects_ScreenX,X
	STA Temp_01
	LDA Objects_SpriteAttr,X
	STA Temp_02
	STA Temp_03
	LDA Objects_OffscreenH,X
	STA Temp_04
	LDA Objects_OffscreenV,X
	STA Temp_05
	LDY Objects_Frame,X
	CPY #$01
	BEQ loc_01_B2AB
	CPY #$07
	BNE loc_01_B2B2
loc_01_B2AB:
	LDA Temp_00
	CLC
	ADC #$04
	STA Temp_00
loc_01_B2B2:
	CPY #$08
	BEQ loc_01_B2C9
	CPY #$04
	BEQ loc_01_B2BE
	CPY #$06
	BCC loc_01_B2C9
loc_01_B2BE:
	LDA Objects_SpriteAttr,X
	AND #$80
	STA Temp_02
	ORA #$40
	STA Temp_03
loc_01_B2C9:
	LDA Objects_Frame,X
	ASL A
	ASL A
	ASL A
	ASL A
	STA Temp_0E
	LDA #$00
	STA Temp_0F
loc_01_B2D6:
	LDA Frame_Counter
	AND #$01
	ASL A
	ASL A
	ASL A
	ASL A
	CLC
	ADC Temp_0F
	TAY
	LDA Objects_SharedData48,Y
	TAY
	LDX Temp_0F
	LDA Temp_05
	AND Objects_SharedData47,X
	BNE loc_01_B340
	TXA
	AND #$03
	TAX
	LDA Temp_04
	AND Objects_SharedData46,X
	BNE loc_01_B340
	LDA Temp_0E
	CLC
	ADC Temp_0F
	TAX
	LDA Objects_SharedData43,X
	STA Sprite_RAM+1,Y
	LDX Temp_0F
	LDA Temp_02
	BPL loc_01_B311
	TXA
	CLC
	ADC #$0C
	TAX
loc_01_B311:
	LDA Temp_00
	CLC
	ADC Objects_SharedData45,X
	STA Sprite_RAM,Y
	LDX Temp_0F
	TXA
	AND #$03
	CMP #$02
	LDA Temp_02
	BCC loc_01_B327
	LDA Temp_03
loc_01_B327:
	ORA #$03
	STA Sprite_RAM+2,Y
	LDA Temp_02
	AND #$40
	BEQ loc_01_B337
	TXA
	CLC
	ADC #$0C
	TAX
loc_01_B337:
	LDA Temp_01
	CLC
	ADC Objects_SharedData44,X
	STA Sprite_RAM+3,Y
loc_01_B340:
	INC Temp_0F
	LDA Temp_0F
	CMP #$0C
	BNE loc_01_B2D6
	LDX Object_Slot
	RTS
Objects_SharedSub40:
	LDA Objects_X,X
	PHA
	CLC
	ADC #$08
	STA Objects_X,X
	JSR Object_PlayerDistX
	PLA
	STA Objects_X,X
	RTS
Obj_05_Sub4:
	LDA Objects_YHi,X
	CMP #$01
	BMI loc_01_B366
	LDA Objects_ScreenY,X
	CMP #$88
	BCS loc_01_B376
loc_01_B366:
	LDA Objects_State,X
	CMP #$02
	BEQ loc_01_B38F
	LDA #$02
	STA Objects_State,X
	LDA #$D0
	STA Objects_YVel,X
loc_01_B376:
	LDA #$02
	STA Objects_Var1,X
	LSR A
	STA $05D3
	LDA #$06
	STA Objects_Frame,X
	LDA #$00
	STA Objects_XVel,X
	STA $79FE
	LDA #$30
	STA Objects_Timer4,X
loc_01_B38F:
	RTS
loc_01_B390:
	LDY Objects_Timer4,X
	DEY
	BNE loc_01_B39B
	LDA #$10
	STA Music_RequestB
loc_01_B39B:
	LDA $7C23,X
	CMP #$01
	BPL loc_01_B3A9
	ASL Objects_SpriteAttr,X
	SEC
	ROR Objects_SpriteAttr,X
loc_01_B3A9:
	JSR Object_MoveY
	LDA Objects_YVel,X
	CMP #$25
	BPL loc_01_B3B4
	INC Objects_YVel,X
loc_01_B3B4:
	LDA Objects_ID,X
	CMP #$09
	BNE loc_01_B3FA
	JSR Object_DetectCollisions
	LDA $0633
	CMP #$DB
	BNE loc_01_B3FA
	INC Objects_Var1,X
	LDA #$04
	STA Objects_YHi,X
	LDA #$D0
	STA Objects_Timer,X
Objects_SharedSub41:
	LDA #$01
	STA $040F
	STA $0410
	STA $0418
	STA $0419
	LDA Objects_Y,X
	CLC
	ADC #$0C
	STA $0412
	STA $0413
	LDA Objects_X,X
	STA $0415
	CLC
	ADC #$10
	STA $0416
	LDA #$20
	STA Sound_RequestSFX3
	RTS
loc_01_B3FA:
	LDA Objects_YHi,X
	CMP #$04
	BMI loc_01_B41B
	INC Objects_Var1,X
	LDA #$D0
	STA Objects_Timer,X
	LDA #$80
	STA $7C20
	LDA #$08
	STA Sound_RequestSFX
	LDA Player_InAir
	BNE loc_01_B41B
	LDA #$C0
	STA Player_YVel
	INC Player_InAir
loc_01_B41B:
	LDA Objects_Y,X
	PHA
	CLC
	ADC #$10
	STA Objects_Y,X
	LDA Objects_YHi,X
	PHA
	ADC #$00
	STA Objects_YHi,X
	JSR Object_CalcOffscreenV
	PLA
	STA Objects_YHi,X
	PLA
	STA Objects_Y,X
	RTS
	.byte $60, $70, $E8, $E8, $80, $88
loc_01_B43A:
	LDA Objects_Timer,X
	BNE loc_01_B469
	LDA $1E
	CMP #$03
	BNE loc_01_B452
	LDA #<Level_Event544
	STA FarCall_Target
	LDA #>Level_Event544
	STA FarCall_Target+1
	LDA #.bank(Level_Event544)
	JMP FarCall_MapC000
loc_01_B452:
	LDA World_Current
	CMP #$09
	BEQ loc_01_B467
	LDA #$04
	LDY Objects_ID,X
	CPY #$09
	BNE loc_01_B464
	LDA #$08
loc_01_B464:
	STA Music_RequestB
loc_01_B467:
	INC Objects_Var1,X
loc_01_B469:
	RTS
loc_01_B46A:
	LDA World_Current
	CMP #$09
	BNE loc_01_B485
	LDA #$07
	STA Temp_00
	LDA #<Objects_SharedSub96
	STA FarCall_Target
	LDA #>Objects_SharedSub96
	STA FarCall_Target+1
	LDA #.bank(Objects_SharedSub96)
	JSR FarCall_MapA000
	JMP Object_Delete
loc_01_B485:
	JSR Objects_SharedSub1
	BNE loc_01_B491
	LDA #$40
	STA Objects_Timer,X
	INC Objects_Var1,X
loc_01_B491:
	RTS
Obj_05_Sub1_Table_05:
	LDA #$FF
	STA $0544
	LDA Player_ScreenX
	AND #$FE
	CMP #$80
	BEQ loc_01_B4A3
	BCC loc_01_B4BE
	BCS loc_01_B4D5
loc_01_B4A3:
	LDA #$00
	STA $06D5
	LDA #$00
	STA $0544
	LDY #$0D
	LDA Objects_ID,X
	CMP #$18
	BEQ loc_01_B4B8
	LDY #$D0
loc_01_B4B8:
	STY Music_Request
	INC Objects_Var1,X
	RTS
loc_01_B4BE:
	LDA #$01
	STA a:$005B
	LDA a:Scroll_X
	SEC
	SBC #$02
	STA a:Scroll_X
	LDA a:Scroll_XHi
	SBC #$00
	STA a:Scroll_XHi
	RTS
loc_01_B4D5:
	LDA #$00
	STA a:$005B
	LDA a:Scroll_X
	CLC
	ADC #$02
	STA a:Scroll_X
	LDA a:Scroll_XHi
	ADC #$00
	STA a:Scroll_XHi
	RTS
Obj_0F_Init:
	LDA Objects_ID,X
	CLC
	ADC #$5D
	STA Objects_ID,X
	SEC
	SBC #$6C
	STA Object_GroupIndex
	INC Objects_Inverted,X
	LDA #$04
	JMP loc_00_D56E
Obj_20_Init:
	LDA #$A0
	STA Music_Request
	LDA #$04
	STA Sound_RequestSFX
	JSR Object_ClearVars
	LDA #$01
	STA Objects_Var5,X
	LDA #$00
	STA Objects_Var3,X
	RTS
Obj_20_Data2:
	.byte $00, $FF
Obj_20_Data3:
	.byte $01, $FF
loc_01_B51F:
	JMP loc_01_B606
loc_01_B522:
	JMP loc_01_B63A
Obj_20_Main:
	LDA Objects_Frozen
	BNE loc_01_B51F
	LDA Objects_Var6,X
	BEQ loc_01_B594
	LDA Objects_Var3,X
	BEQ loc_01_B53E
	SEC
	SBC #$01
	STA Objects_Var5,X
	LDA #$00
	STA Objects_Var3,X
loc_01_B53E:
	LDA Block_ChangeType
	BNE loc_01_B594
	LDY #$24
	JSR Objects_SharedSub6
	CMP #$40
	BEQ loc_01_B522
	LDY Level_Tileset
	CPY #$05
	BNE loc_01_B55A
	SEC
	SBC #$4D
	CMP #$04
	BCC loc_01_B522
loc_01_B55A:
	LDA $E5
	SEC
	SBC #$42
	CMP #$02
	BCC loc_01_B522
	LDA $E5
	ASL A
	ROL A
	ROL A
	AND #$03
	TAY
	LDA $E5
	CMP $7CE3,Y
	BCS loc_01_B522
	LDA #$91
	STA Block_ChangeType
	LDA Objects_Y,X
	AND #$F0
	STA $0523
	LDA Objects_YHi,X
	STA $0522
	LDA Objects_X,X
	AND #$F0
	STA $0521
	LDA Objects_XHi,X
	STA $0520
	LDA #$00
	STA Objects_Var6,X
loc_01_B594:
	LDA Frame_Counter
	LSR A
	LSR A
	AND #$03
	STA Objects_Frame,X
	LDA Objects_Var5,X
	CMP #$02
	BCS loc_01_B5D3
	TAY
	LDA Pad_PressedNow
	AND #$03
	BEQ loc_01_B5B2
	LSR A
	CLC
	ADC #$03
	STA Objects_Var3,X
loc_01_B5B2:
	LDA Objects_Y,X
	CLC
	ADC Obj_20_Data3,Y
	STA Objects_Y,X
	AND #$0F
	PHP
	LDA Objects_YHi,X
	ADC Obj_20_Data2,Y
	STA Objects_YHi,X
	BMI loc_01_B639
	CMP #$01
	BCC loc_01_B5D0
	LDA Objects_Y,X
	CMP #$B0
	BCS loc_01_B639
loc_01_B5D0:
	JMP loc_01_B600
loc_01_B5D3:
	AND #$01
	TAY
	LDA Pad_PressedNow
	AND #$0C
	BEQ loc_01_B5E5
	LSR A
	LSR A
	LSR A
	CLC
	ADC #$01
	STA Objects_Var3,X
loc_01_B5E5:
	LDA Objects_X,X
	CLC
	ADC Obj_20_Data3,Y
	STA Objects_X,X
	AND #$0F
	PHP
	LDA Objects_XHi,X
	ADC Obj_20_Data2,Y
	STA Objects_XHi,X
	BMI loc_01_B639
	SEC
	SBC #$01
	CMP $22
	BPL loc_01_B639
loc_01_B600:
	PLP
	BNE loc_01_B606
	INC Objects_Var6,X
loc_01_B606:
	JSR Object_CalcOffscreenH
	JSR Object_CalcOffscreenV
	JSR Object_CalcScreenPos
	JSR Object_IsOffscreen
	BNE loc_01_B638
	LDA Objects_Frame,X
	TAY
	LDA Obj_20_Data1,Y
	STA Temp_00
	LDY Objects_SpriteOffset,X
	LDA Objects_ScreenY,X
	STA Sprite_RAM,Y
	LDA Temp_00
	STA Sprite_RAM+1,Y
	LDA Objects_SpriteAttr2,X
	STA Sprite_RAM+2,Y
	LDA Objects_ScreenX,X
	CLC
	ADC #$04
	STA Sprite_RAM+3,Y
loc_01_B638:
	RTS
loc_01_B639:
	PLA
loc_01_B63A:
	LDA $055D
	BNE loc_01_B645
	LDA $04EC
	STA Music_Request
loc_01_B645:
	LDA #$00
	STA Objects_State,X
	RTS
Obj_23_Init:
	LDA $1E
	CMP #$03
	BEQ loc_01_B663
	CMP #$04
	BEQ loc_01_B663
	LDA Objects_X,X
	CLC
	ADC #$08
	STA Objects_X,X
	LDA Objects_XHi,X
	ADC #$00
	STA Objects_XHi,X
	RTS
loc_01_B663:
	JMP Object_Delete
Obj_23_Main:
	LDA Objects_Frozen
	BNE loc_01_B670
	JSR Object_HitTestPlayer
	JSR Object_DeleteIfOffscreen
loc_01_B670:
	JSR Object_CalcOffscreenH
	JSR Object_CalcOffscreenV
	JSR Object_CalcScreenPos
	LDA Objects_OffscreenV,X
	BNE loc_01_B6D1
	LDY Objects_SpriteOffset,X
	LDA Level_Tileset
	CMP #$0B
	BNE loc_01_B68C
	LDA #$5F
	BNE loc_01_B68E
loc_01_B68C:
	LDA #$73
loc_01_B68E:
	STA Sprite_RAM+1,Y
	STA Sprite_RAM+13,Y
	LDA #$51
	STA Sprite_RAM+5,Y
	STA Sprite_RAM+9,Y
	LDA Objects_SpriteAttr2,X
	STA Sprite_RAM+2,Y
	STA Sprite_RAM+6,Y
	STA Sprite_RAM+14,Y
	ORA #$40
	STA Sprite_RAM+10,Y
	LDA #$03
	STA Temp_00
	LDA Objects_ScreenX,X
	STA Temp_01
loc_01_B6B5:
	ASL Objects_OffscreenH,X
	BNE loc_01_B6D1
	LDA Objects_ScreenY,X
	STA Sprite_RAM,Y
	LDA Temp_01
	STA Sprite_RAM+3,Y
	CLC
	ADC #$08
	STA Temp_01
	INY
	INY
	INY
	INY
	DEC Temp_00
	BPL loc_01_B6B5
loc_01_B6D1:
	RTS
ObjGroup1_AttrWords_23:
	LDA Player_Power
	BNE loc_01_B6DC
	JSR ObjGroup1_AttrRoutine
	JMP loc_01_B6E1
loc_01_B6DC:
	LDA #$80
	STA Sound_RequestSFX
loc_01_B6E1:
	JSR ExtraObj_FindSlot
	LDA #$16
	STA ExtraObj_ID,Y
	LDA Objects_X,X
	CLC
	ADC #$08
	STA ExtraObj_X,Y
	LDA Objects_Y,X
	STA ExtraObj_Y,Y
	LDA Objects_YHi,X
	STA Objects_Var3+5,Y
	LDA #$1F
	STA ExtraObj_Var1,Y
Obj_1A_Init:
	LDA $0541
	CMP #$21
	BCC loc_01_B70C
	LDA #$21
	STA $0541
loc_01_B70C:
	LDA $1E
	CMP #$03
	BEQ loc_01_B72B
	CMP #$04
	BEQ loc_01_B72B
	LDA Objects_ID,X
	CMP #$1A
	BNE loc_01_B72E
	LDA World_Current
	CMP #$09
	BNE loc_01_B72E
	LDA Level_Tileset
	CMP #$0F
	BEQ loc_01_B72E
loc_01_B72B:
	JMP Object_Delete
loc_01_B72E:
	LDY Player_Current
	LDA Player_Offset10,Y
	TAY
	LDA $795B
	STA $795C,Y
	LDA $7CED
	STA $795D,Y
	LDA $7CEE
	STA $795E,Y
	LDA $7CEF
	STA $795F,Y
	LDA $7CF0
	STA $7960,Y
	LDA Level_Tileset
	AND #$0F
	STA Temp_01
	TYA
	PHA
	LDY #$02
	LDA #$40
	STA Temp_00
loc_01_B762:
	LDA Player_Cards,Y
	BEQ loc_01_B76D
	LDA Temp_01
	ORA Temp_00
	STA Temp_01
loc_01_B76D:
	LSR Temp_00
	DEY
	BPL loc_01_B762
	PLA
	TAY
	LDA Temp_01
	STA $7961,Y
	LDA a:Objects_X,X
	CLC
	ADC #$08
	STA $7962,Y
	LDA a:Objects_XHi,X
	ADC #$00
	STA $7963,Y
	LDA a:Objects_Y,X
	SEC
	SBC #$10
	STA $7964,Y
	LDA a:Objects_YHi,X
	SBC #$00
	STA $7965,Y
	JMP Object_Delete
Obj_1C_Init:
	LDA #$A4
	STA Objects_ID,X
	SEC
	SBC #$90
	STA Object_GroupIndex
	LDA Objects_X,X
	SEC
	SBC #$08
	STA Objects_X,X
	LDA #$05
	JMP loc_00_D56E
Obj_01_Main:
	LDA Objects_ID,X
	SEC
	SBC #$01
	TAY
	LDA Objects_Var1,X
	BEQ loc_01_B80C
	LDA #$FF
	STA Objects_Frozen
	STA $0544
	LDA Objects_Var5,X
	CMP #$20
	BEQ loc_01_B7F6
	AND #$07
	BNE loc_01_B7F2
	LDA Objects_Var5,X
	LSR A
	LSR A
	LSR A
	CLC
	ADC #$24
	STA Block_ChangeType
	LDA Objects_Y,X
	STA $0523
	LDA Objects_YHi,X
	STA $0522
	LDA Objects_X,X
	STA $0521
	LDA Objects_XHi,X
	STA $0520
loc_01_B7F2:
	INC Objects_Var5,X
	RTS
loc_01_B7F6:
	LDA #$00
	STA Objects_Frozen
	STA $0544
	LDA $03FC
	ORA BitMask_High4,Y
	STA $03FC
	LDA #$00
	STA Objects_State,X
	RTS
loc_01_B80C:
	LDA $03FC
	AND BitMask_Low4,Y
	BEQ loc_01_B833
	JSR Object_DeleteIfOffscreen
	LDA Objects_Frozen
	ORA Block_ChangeType
	BNE loc_01_B833
	JSR Object_CalcOffscreenH
	JSR Object_CalcOffscreenV
	JSR Object_IsOffscreen
	BNE loc_01_B833
	INC Objects_Var1,X
	LDA Sound_RequestSFX
	ORA #$02
	STA Sound_RequestSFX
loc_01_B833:
	RTS
Obj_22_Init:
	LDA Objects_YHi,X
	ASL A
	ASL A
	ASL A
	ASL A
	STA Temp_00
	LDA Objects_Y,X
	LSR A
	LSR A
	LSR A
	LSR A
	ORA Temp_00
	CMP Music_Current
	BEQ loc_01_B84C
	STA Music_Request
loc_01_B84C:
	JMP Object_Delete
Obj_07_Data1:
	.byte $04, $00
Obj_07_Data2:
	.byte $02, $F6
Obj_07_Data3:
	.byte $00, $04, $08, $04, $00, $FC, $F8, $FC
Obj_07_Main:
	LDA Objects_Frozen
	BNE loc_01_B883
	LDA Frame_Counter
	LSR A
	LSR A
	LSR A
	LSR A
	CLC
	ADC Object_Slot
	AND #$07
	TAY
	LDA Obj_07_Data3,Y
	STA Objects_YVel,X
	JSR Object_MoveYCapped
	JSR Objects_SharedSub34
	LDA Frame_Counter
	LSR A
	LSR A
	LSR A
	AND #$01
	STA Objects_Frame,X
	JSR Object_PlayerInteract
loc_01_B883:
	LDA Objects_SpriteOffset,X
	CLC
	ADC #$04
	STA Objects_SpriteOffset,X
	LDA Objects_SpriteAttr,X
	ASL A
	ROL A
	ROL A
	AND #$01
	STA Temp_0E
	LDA Objects_YHi,X
	PHA
	LDA Objects_Y,X
	PHA
	SEC
	SBC #$10
	STA Objects_Y,X
	BCS loc_01_B8A5
	DEC Objects_YHi,X
loc_01_B8A5:
	LDY #$01
	JSR Objects_SharedSub22
	JSR Object_DrawByFrame
	LDY Temp_0E
	LDA Objects_SpriteOffset,X
	CLC
	ADC Obj_07_Data1,Y
	TAY
	LDA Sprite_RAM,Y
	LDY Objects_SpriteOffset,X
	CLC
	ADC #$04
	STA $01FC,Y
	LDY Objects_SpriteOffset,X
	LDA Objects_Frame,X
	ASL A
	CLC
	ADC #$D9
	STA $01FD,Y
	LDA Sprite_RAM+6,Y
	STA $01FE,Y
	LDX Temp_0E
	LDA Sprite_RAM+7,Y
	CLC
	ADC Obj_07_Data2,X
	STA $01FF,Y
	LDX Object_Slot
	PLA
	STA Objects_Y,X
	PLA
	STA Objects_YHi,X
	JSR Object_CalcOffscreenV
	JMP Object_CalcScreenPos
Obj_1D_Main:
	LDA #$05
	STA Objects_State,X
	LDA #$60
	STA Objects_Timer4,X
	LDA #$E0
	STA Objects_XVel,X
	JSR Object_Draw
loc_01_B901:
	RTS
Obj_21_Init:
	LDA $1E
	CMP #$04
	BNE loc_01_B901
	JMP Object_Delete
Obj_21_Main:
	LDA #$F8
	STA CHRBank_Regs+4
	JSR Objects_SharedSub42
	LDA Objects_Frozen
	BNE loc_01_B92F
	JSR Object_HitTestPlayer
	LDA Frame_Counter
	AND #$03
	BNE loc_01_B92F
	LDA Objects_Frame,X
	CLC
	ADC #$01
	CMP #$03
	BCC loc_01_B92C
	LDA #$00
loc_01_B92C:
	STA Objects_Frame,X
loc_01_B92F:
	RTS
Objects_SharedSub42:
	LDA Objects_Inverted,X
	BEQ loc_01_B93A
	LDA #$80
	STA Objects_SpriteAttr,X
loc_01_B93A:
	LDA Objects_Frame,X
	ASL A
	STA Temp_0E
	JSR Object_DrawPrepare
	TXA
	CLC
	ADC Temp_0E
	TAX
	JSR Object_DrawSpritePair
	LDA Temp_06
	CLC
	ADC #$08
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
ObjGroup1_AttrWords_21:
	LDA $04E2
	AND #$06
	BNE loc_01_B970
	LDA #$02
	STA Sound_RequestSFX
loc_01_B970:
	LDA #$01
	STA $7C22
	STA a:Player_InAir
	STA $7C21
	JSR Object_OffsetFromPlayerY
	LDA Temp_0E
	SEC
	SBC #$05
	ASL A
	ASL A
	STA Player_YVel
	LDA Gravity_Inverted
	BEQ loc_01_B998
	LDA Player_YVel
	CLC
	ADC #$1C
	EOR #$FF
	CLC
	ADC #$01
	STA Player_YVel
loc_01_B998:
	JSR Object_OffsetFromPlayerX
	LDA Temp_0E
	CLC
	ADC #$02
	ASL A
	ASL A
	STA Player_XVel
	LDX #$00
	LDA #<Player_MoveAxis
	STA FarCall_Target
	LDA #>Player_MoveAxis
	STA FarCall_Target+1
	LDA #.bank(Player_MoveAxis)
	JSR FarCall_MapA000
	LDX Object_Slot
	LDA Objects_Timer,X
	BEQ loc_01_B9C1
	CMP #$01
	BNE loc_01_B9C6
	JMP loc_01_A368
loc_01_B9C1:
	LDA #$28
	STA Objects_Timer,X
loc_01_B9C6:
	RTS
Obj_0E_Init:
	LDA #$20
	STA $7C23,X
loc_01_B9CC:
	RTS
Objects_SharedData49:
	.byte $F0, $10
Obj_0E_Main:
	LDA Objects_Var1,X
	CMP #$07
	BCS loc_01_B9D8
	JSR Objects_SharedSub42
loc_01_B9D8:
	LDA Objects_Frozen
	BNE loc_01_B9CC
	LDA Objects_State,X
	CMP #$02
	BEQ loc_01_B9ED
	LDA Objects_Var1,X
	CMP #$06
	BCS loc_01_B9ED
	LDA #$06
	STA Objects_Var1,X
loc_01_B9ED:
	LDA Objects_Var1,X
	JSR JumpTable_Dispatch
Obj_0E_Main_Table:
	.word loc_01_BA04
	.word loc_01_BA97
	.word loc_01_BAB3
	.word loc_01_BB2A
	.word Obj_0E_Main_Table_04
	.word Obj_0E_Main_Table_05
	.word Obj_0E_Main_Table_06
	.word Obj_0E_Main_Table_07
	.word Obj_0E_Main_Table_08
loc_01_BA04:
	LDA #$00
	STA $0788,X
	JSR Object_PlayerInteract
	LDA $0788,X
	BEQ loc_01_BA37
	LDA #$01
	STA Sound_RequestSFX3
	LDA #$D0
	STA Player_YVel
	INC $7C23,X
	INC Objects_Var1,X
	LDA #$07
	STA Objects_Timer,X
	LDA #$03
	STA Objects_Frame,X
	JSR Object_OffsetFromPlayerX
	LDA Temp_0E
	ASL A
	ASL A
	EOR #$FF
	CLC
	ADC #$01
	STA Player_XVel
loc_01_BA37:
	LDA Objects_Var6,X
	CLC
	ADC Objects_XVel,X
	STA Objects_Var6,X
	AND #$E0
	BEQ loc_01_BA4F
	LDA Objects_Var6,X
	AND #$1F
	STA Objects_Var6,X
	JSR Objects_SharedSub44
loc_01_BA4F:
	JSR Objects_SharedSub43
	LDA a:Objects_Collision,X
	AND #$03
	BEQ loc_01_BA65
	LDA Objects_XVel,X
	ASL A
	ROL A
	AND #$01
	TAY
	LDA Objects_SharedData49,Y
	BNE loc_01_BA94
loc_01_BA65:
	JSR Object_PlayerDistX
	CPY #$01
	BEQ loc_01_BA7F
	LDA a:Objects_Collision,X
	AND #$01
	BNE loc_01_BA92
	LDA Objects_XVel,X
	CMP #$10
	BPL loc_01_BA94
	CLC
	ADC #$01
	JMP loc_01_BA94
loc_01_BA7F:
	LDA a:Objects_Collision,X
	AND #$02
	BNE loc_01_BA92
	LDA Objects_XVel,X
	CMP #$F0
	BMI loc_01_BA94
	SEC
	SBC #$01
	JMP loc_01_BA94
loc_01_BA92:
	LDA #$00
loc_01_BA94:
	STA Objects_XVel,X
	RTS
loc_01_BA97:
	LDA Objects_Timer,X
	BNE loc_01_BAB2
	LDA #$07
	STA Objects_Timer,X
	INC Objects_Frame,X
	LDA Objects_Frame,X
	CMP #$04
	BCC loc_01_BAB2
	INC Objects_Var1,X
	LDA #$60
	STA Objects_Timer,X
loc_01_BAB2:
	RTS
loc_01_BAB3:
	LDA Objects_Timer,X
	BNE loc_01_BABF
	LDA #$00
	STA Objects_Frame,X
	STA Objects_Var1,X
loc_01_BABF:
	JSR Object_OffsetFromPlayerX
	LDA Objects_ID,X
	CMP #$16
	BNE loc_01_BAD7
	LDA Temp_0E
	CMP #$02
	BEQ loc_01_BAE5
	BPL loc_01_BB29
	CMP #$FE
	BEQ loc_01_BAE9
	BMI loc_01_BB29
loc_01_BAD7:
	LDA Temp_0E
	CMP #$02
	BEQ loc_01_BAE5
	BPL loc_01_BB29
	CMP #$FA
	BEQ loc_01_BAE9
	BMI loc_01_BB29
loc_01_BAE5:
	LDA #$20
	BNE loc_01_BAEB
loc_01_BAE9:
	LDA #$E0
loc_01_BAEB:
	STA Temp_00
	JSR Object_OffsetFromPlayerY
	LDA Temp_0E
	CMP #$05
	BCC loc_01_BAFF
	SEC
	SBC #$05
	CMP #$02
	BCS loc_01_BB29
	BCC loc_01_BB1B
loc_01_BAFF:
	LDA #$30
	STA Objects_Timer,X
	LDA Sound_RequestSFX1
	ORA #$08
	STA Sound_RequestSFX1
	LDA #$0C
	STA $0545
	LDA Temp_00
	STA Objects_XVel,X
	LDA #$00
	STA Player_XVel
	INC Objects_Var1,X
loc_01_BB1B:
	LDA #$D0
	STA Player_YVel
	LDA #$60
	STA Objects_Timer,X
	LDA #$02
	STA Sound_RequestSFX1
loc_01_BB29:
	RTS
loc_01_BB2A:
	JSR Objects_SharedSub43
	LDA Objects_XVel,X
	BEQ loc_01_BB71
	BMI loc_01_BB37
	DEC Objects_XVel,X
	BPL loc_01_BB39
loc_01_BB37:
	INC Objects_XVel,X
loc_01_BB39:
	LDA $0634
	SEC
	SBC #$36
	CMP #$02
	BCS loc_01_BB63
	LDA Objects_ID,X
	CMP #$16
	BEQ loc_01_BB64
	LDA #$08
	STA Sound_RequestSFX
	LDA #$D0
	STA Objects_YVel,X
	LDA Objects_XVel,X
	EOR #$FF
	CLC
	ADC #$01
	STA Objects_XVel,X
	INC Objects_Var1,X
	LDA #$40
	STA $0762,X
loc_01_BB63:
	RTS
loc_01_BB64:
	LDA #$05
	JSR ScorePopup_Spawn
	LDA #$08
	STA Sound_RequestSFX1
	JMP loc_00_D151
loc_01_BB71:
	DEC Objects_Var1,X
	RTS
Objects_SharedSub43:
	JSR Object_MoveXY
	LDA a:Objects_Collision,X
	AND #$04
	BEQ loc_01_BB81
	JSR Object_LandOnFloor
loc_01_BB81:
	RTS
Objects_SharedSub44:
	LDA Objects_Frame,X
	CLC
	ADC #$01
	CMP #$03
	BCC loc_01_BB8E
	LDA #$00
loc_01_BB8E:
	STA Objects_Frame,X
	RTS
Obj_0E_Main_Table_04:
	JSR Objects_SharedSub43
	LDA a:Objects_Collision,X
	AND #$04
	BEQ loc_01_BBA2
	LDA #$00
	STA Objects_XVel,X
	INC Objects_Var1,X
loc_01_BBA2:
	RTS
Obj_0E_Main_Table_05:
	JSR Objects_SharedSub44
	LDA $0762,X
	BNE loc_01_BBD6
	INC Objects_Var3,X
	LDA Objects_Var3,X
	PHA
	CLC
	ADC #$08
	JSR ScorePopup_Spawn
	LDA #$08
	STA Sound_RequestSFX1
	PLA
	CMP #$03
	BCS loc_01_BBD7
	CMP #$02
	BNE loc_01_BBD2
	LDA #$00
	STA Temp_00
	JSR Obj_0E_Sub2
	INC Temp_00
	JSR Obj_0E_Sub2
loc_01_BBD2:
	LDA #$00
	STA Objects_Var1,X
loc_01_BBD6:
	RTS
loc_01_BBD7:
	INC Objects_Var1,X
	RTS
Obj_0E_Main_Table_06:
	LDA #$01
	STA $05D3
	LDA Frame_Counter
	AND #$07
	BNE loc_01_BBEB
	INC Objects_Var7,X
	JSR Obj_0E_Sub1
loc_01_BBEB:
	LDA Objects_Var7,X
	CMP #$0A
	BCC loc_01_BC30
	INC Objects_Var1,X
	LDA #$40
	STA Objects_Timer,X
	LDA $1E
	CMP #$03
	BNE loc_01_BC0C
	LDA #<Level_Event544
	STA FarCall_Target
	LDA #>Level_Event544
	STA FarCall_Target+1
	LDA #.bank(Level_Event544)
	JMP FarCall_MapC000
loc_01_BC0C:
	LDA World_Current
	CMP #$09
	BEQ loc_01_BC1B
	LDA Music_RequestB
	ORA #$04
	STA Music_RequestB
loc_01_BC1B:
	LDA Sound_RequestSFX
	ORA #$08
	STA Sound_RequestSFX
	LDA #<Objects_SharedSub62
	STA FarCall_Target
	LDA #>Objects_SharedSub62
	STA FarCall_Target+1
	LDA #.bank(Objects_SharedSub62)
	JMP FarCall_MapA000
loc_01_BC30:
	RTS
Obj_0E_Sub1:
	JSR ExtraObj_FindSlot
	LDA Random_Bytes+1
	AND #$0F
	STA Temp_00
	LDA Random_Bytes+2
	AND #$07
	STA Temp_01
	LDA #$16
	STA ExtraObj_ID,Y
	LDA #$1F
	STA ExtraObj_Var1,Y
	LDA Objects_Y,X
	CLC
	ADC Temp_01
	STA ExtraObj_Y,Y
	LDA Objects_YHi,X
	ADC #$00
	STA Objects_Var3+5,Y
	LDA Objects_X,X
	CLC
	ADC Temp_00
	STA ExtraObj_X,Y
	LDA #$08
	STA Sound_RequestSFX
	RTS
Obj_0E_Main_Table_07:
	JSR Objects_SharedSub1
	BNE loc_01_BC75
	LDA #$40
	STA Objects_Var5,X
	INC Objects_Var1,X
loc_01_BC75:
	RTS
Obj_0E_Main_Table_08:
	DEC Objects_Var5,X
	BNE loc_01_BC75
	LDA World_Current
	CMP #$09
	BNE loc_01_BC96
	LDA #$06
	STA Temp_00
	LDA #<Objects_SharedSub96
	STA FarCall_Target
	LDA #>Objects_SharedSub96
	STA FarCall_Target+1
	LDA #.bank(Objects_SharedSub96)
	JSR FarCall_MapA000
	JMP Object_Delete
loc_01_BC96:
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
Obj_16_Init:
	LDA #$01
	STA $7C23,X
	LDA CHRBank_Regs+4
	CMP #$4C
	BEQ loc_01_BCBD
	LDA #$F8
	STA CHRBank_Regs+4
loc_01_BCBD:
	RTS
Obj_16_Main:
	LDA Objects_Var1,X
	BEQ loc_01_BCC6
	LDA #$03
	BNE loc_01_BCCC
loc_01_BCC6:
	LDA Frame_Counter
	LSR A
	LSR A
	AND #$01
loc_01_BCCC:
	STA Objects_Frame,X
	JSR Object_DeleteIfOffscreen
	JSR Object_Draw
	LDA Objects_Var1,X
	JSR JumpTable_Dispatch
Obj_16_Main_Table:
	.word loc_01_BA04
	.word loc_01_BA97
	.word loc_01_BAB3
	.word loc_01_BB2A
Obj_0E_Data1:
	.byte $F0, $10
Obj_0E_Sub2:
	JSR Object_FindFreeSlot
	LDY Object_Slot
	LDA #$16
	STA Objects_ID,X
	LDA a:Objects_X,Y
	STA Objects_X,X
	LDA a:Objects_XHi,Y
	STA Objects_XHi,X
	LDA a:Objects_Y,Y
	STA Objects_Y,X
	LDA a:Objects_YHi,Y
	STA Objects_YHi,X
	LDA #$D0
	STA Objects_YVel,X
	LDY Temp_00
	LDA Obj_0E_Data1,Y
	STA Objects_XVel,X
	LDX Object_Slot
	RTS
	.res 752, $FF
