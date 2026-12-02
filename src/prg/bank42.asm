; Bank 42 ($2A), mapped at $A000-$BFFF
; ROM file offset $54010

.segment "PRG42"

Objects_SharedSub97:
	LDA #<Object_MoveXY
	STA FarCall_Target
	LDA #>Object_MoveXY
	STA FarCall_Target+1
	LDA #$29
	JMP FarCall_MapA000
Objects_SharedSub98:
	LDA #<Object_PlayerContact
	STA FarCall_Target
	LDA #>Object_PlayerContact
	STA FarCall_Target+1
	LDA #$29
	JMP FarCall_MapA000
Obj_E1_Sub3:
	LDA World_Current
	JSR JumpTable_Dispatch
Obj_E1_Sub3_Table:
	.word loc_42_A065
	.word Obj_E1_Sub3_Table_01
	.word loc_42_A065
	.word loc_42_A65B
	.word Obj_E1_Sub3_Table_04
	.word loc_42_A65B
	.word Obj_E1_Sub3_Table_06
	.word loc_42_A065
	.word loc_42_A065
	.word loc_42_A065
Obj_E1_Sub3_Table_01:
	LDY Object_Slot
	LDX #$01
	JSR Object_ClearVars
	LDA a:Objects_Y,Y
	CLC
	ADC #$50
	STA Objects_Y,X
	LDA a:Objects_YHi,Y
	ADC #$00
	STA Objects_YHi,X
	LDA a:Objects_X,Y
	SEC
	SBC #$20
	STA Objects_X,X
	LDA a:Objects_XHi,Y
	SBC #$00
	STA Objects_XHi,X
	LDA #$01
	STA Objects_State,X
	LDA #$E2
	STA Objects_ID,X
	LDX Object_Slot
loc_42_A065:
	RTS
Obj_E1_Sub3_Table_06:
	LDA #$06
	STA $07C8
	STA $7C58
	LDA #$19
	STA $07C9
	STA $7C59
	LDA #$28
	STA $07CA
	STA $7C5A
	LDA #$06
	STA $07CC
	STA $7C5C
	LDA #$10
	STA $07CD
	STA $7C5D
	LDA #$28
	STA $07CE
	STA $7C5E
	LDA #$0F
	STA $07D0
	STA $7C60
	LDA #$10
	STA $07D1
	STA $7C61
	LDA #$20
	STA $07D2
	STA $7C62
	LDA #$20
	STA CHRBank_Regs+4
	INC $0470,X
	LDA #$1E
	STA $7C23,X
	LDA Objects_YHi,X
	BEQ loc_42_A0D3
	LDA Objects_Y,X
	CMP #$60
	BCC loc_42_A0D3
	LDA #$08
	STA Objects_Var1,X
	LDA #$80
	STA Music_RequestB
	LDA #$80
	STA Objects_Timer,X
loc_42_A0D3:
	RTS
Obj_E1_Sub4:
	LDA Objects_State,X
	CMP #$02
	BEQ loc_42_A0E3
	LDA #$02
	STA Objects_State,X
	JSR Obj_E1_Sub5
loc_42_A0E3:
	LDA #$89
	STA CHRBank_Regs+5
	LDA Objects_Var1,X
	BMI loc_42_A144
	LDA World_Current
	JSR JumpTable_Dispatch
Obj_E1_Sub4_Table1:
	.word loc_42_A065
	.word loc_42_A4C2
	.word loc_42_A44F
	.word loc_42_A568
	.word loc_42_A8B4
	.word loc_42_A525
	.word loc_42_B478
	.word loc_42_A065
	.word loc_42_A065
	.word loc_42_B8A4
Obj_E1_Sub5:
	LDA World_Current
	JSR JumpTable_Dispatch
Obj_E1_Sub5_Table:
	.word loc_42_A11A
	.word loc_42_A11A
	.word Obj_E1_Sub5_Table_02
	.word loc_42_A11E
	.word loc_42_A11A
	.word loc_42_A11E
	.word Obj_E1_Sub5_Table_06
loc_42_A11A:
	RTS
Obj_E1_Sub5_Table_02:
	INC Objects_Var1,X
	RTS
loc_42_A11E:
	JSR Obj_E1_Sub12
	BMI loc_42_A128
	LDA #$06
	STA Objects_State,Y
loc_42_A128:
	LDA #$02
	STA Objects_Var1,X
	LDA #$00
	STA Objects_XVel,X
	STA Objects_YVel,X
	LDA #$78
	STA Objects_Timer,X
	RTS
Obj_E1_Sub5_Table_06:
	LDA #$01
	STA Objects_Var1,X
	LDA #$1E
	STA $7C23,X
	JMP loc_42_B4C0
loc_42_A144:
	LDA Objects_Var1,X
	AND #$7F
	JSR JumpTable_Dispatch
Obj_E1_Sub5_Table_06_Table1:
	.word loc_42_A155
	.word loc_42_A178
	.word loc_42_A196
	.word loc_42_A1AE
	.word loc_42_A1BB
loc_42_A155:
	LDA #$02
	STA Objects_Frame,X
	JSR Obj_E1_Sub6
	LDA #$01
	JSR Obj_E1_Sub8
	LDA #$01
	STA $05D3
	LDA Objects_Var5,X
	BNE loc_42_A171
	LDA #$50
	STA Objects_Var5,X
loc_42_A171:
	DEC Objects_Var5,X
	BNE loc_42_A1CD
	INC Objects_Var1,X
loc_42_A178:
	JSR Obj_E1_Sub7
	LDA Objects_Var5,X
	BNE loc_42_A185
	LDA #$80
	STA Objects_Var5,X
loc_42_A185:
	DEC Objects_Var5,X
	BNE loc_42_A195
	LDA #$08
	STA Sound_RequestSFX3
	LDA #$40
	STA Objects_XVel,X
	INC Objects_Var1,X
loc_42_A195:
	RTS
loc_42_A196:
	JSR Obj_E1_Sub7
	JSR Object_MoveX
	LDA a:Objects_XHi,X
	CMP Scroll_XHi
	BEQ loc_42_A1AD
	LDA Music_RequestB
	ORA #$04
	STA Music_RequestB
	INC Objects_Var1,X
loc_42_A1AD:
	RTS
loc_42_A1AE:
	JSR Objects_SharedSub1
	BNE loc_42_A1BA
	LDA #$40
	STA Objects_Var5,X
	INC Objects_Var1,X
loc_42_A1BA:
	RTS
loc_42_A1BB:
	DEC Objects_Var5,X
	BNE loc_42_A1BA
	LDA #<Objects_SharedSub92
	STA FarCall_Target
	LDA #>Objects_SharedSub92
	STA FarCall_Target+1
	LDA #.bank(Objects_SharedSub92)
	JMP FarCall_MapC000
loc_42_A1CD:
	JSR Objects_SharedSub97
	LDA a:Objects_Collision,X
	AND #$04
	BEQ loc_42_A1E0
	LDA #$02
	STA Sound_RequestSFX1
	LDA #$E0
	STA Objects_YVel,X
loc_42_A1E0:
	RTS
Obj_E1_Data1:
	.byte $D1, $D5
Obj_E1_Data2:
	.byte $02, $FE
Obj_E1_Data3:
	.byte $10, $10
Obj_E1_Data4:
	.byte $00, $20
Obj_E1_Data5:
	.byte $04, $1C
Obj_E1_Data6:
	.byte $F0, $10
Obj_E1_Sub6:
	LDA Objects_SpriteAttr,X
	ROL A
	ROL A
	AND #$01
	TAY
	LDA Obj_E1_Data3,Y
	STA Temp_09
	LDA Obj_E1_Data4,Y
	STA Temp_0A
	LDA Obj_E1_Data5,Y
	STA Temp_0B
	LDA Obj_E1_Data6,Y
	STA Temp_0C
	LDA Objects_ScreenY,X
	LDA #<Obj_E1_Sub1
	STA FarCall_Target
	LDA #>Obj_E1_Sub1
	STA FarCall_Target+1
	LDA #.bank(Obj_E1_Sub1)
	JSR FarCall_MapA000
	LDY #$00
	LDA Objects_SpriteAttr,X
	AND #$40
	BEQ loc_42_A222
	INY
loc_42_A222:
	LDA Obj_E1_Data1,Y
	STA Temp_00
	LDA Obj_E1_Data2,Y
	STA Temp_01
	LDA #$03
	STA Temp_02
	LDY Objects_SpriteOffset,X
loc_42_A233:
	LDA Temp_00
	STA Sprite_RAM+1,Y
	LDA Objects_SpriteAttr2,X
	ORA Objects_SpriteAttr,X
	STA Sprite_RAM+2,Y
	LDA Objects_ScreenX,X
	STA Sprite_RAM+3,Y
	ASL Objects_OffscreenH,X
	BCS loc_42_A281
	LDA Objects_OffscreenV,X
	LSR A
	PHA
	BCS loc_42_A25A
	LDA Objects_ScreenY,X
	CLC
	ADC Temp_09
	STA Sprite_RAM,Y
loc_42_A25A:
	PLA
	LSR A
	BCS loc_42_A281
	LDA Temp_00
	CMP #$D5
	BNE loc_42_A281
	LDA Objects_ScreenY,X
	CLC
	ADC Temp_0A
	STA Sprite_RAM+4,Y
	LDA #$D7
	STA Sprite_RAM+5,Y
	LDA Sprite_RAM+2,Y
	STA Sprite_RAM+6,Y
	LDA Sprite_RAM+3,Y
	STA Sprite_RAM+7,Y
	INY
	INY
	INY
	INY
loc_42_A281:
	INY
	INY
	INY
	INY
	LDA Objects_ScreenX,X
	CLC
	ADC #$08
	STA Objects_ScreenX,X
	LDA Temp_00
	CLC
	ADC Temp_01
	STA Temp_00
	DEC Temp_02
	BNE loc_42_A233
	LDA Objects_Y,X
	PHA
	CLC
	ADC Temp_0B
	STA Objects_Y,X
	LDA Objects_YHi,X
	PHA
	ADC #$00
	STA Objects_YHi,X
	LDA Objects_SpriteAttr,X
	AND #$40
	BEQ loc_42_A2BC
	LDA Objects_X,X
	PHA
	CLC
	ADC #$08
	STA Objects_X,X
	LDA Objects_XHi,X
	PHA
	ADC #$00
	STA Objects_XHi,X
loc_42_A2BC:
	LDA #<Obj_E1_Sub2
	STA FarCall_Target
	LDA #>Obj_E1_Sub2
	STA FarCall_Target+1
	LDA #.bank(Obj_E1_Sub2)
	JSR FarCall_MapA000
	LDX Object_Slot
	LDA Objects_SpriteAttr,X
	AND #$40
	BEQ loc_42_A2D8
	PLA
	STA Objects_XHi,X
	PLA
	STA Objects_X,X
loc_42_A2D8:
	LDA #$01
	JSR Object_PickSpriteOffset
	TYA
	CLC
	ADC #$10
	TAY
	LDA Objects_ScreenY,X
	CLC
	ADC Temp_0C
	STA Sprite_RAM,Y
	LDA #$CD
	STA Sprite_RAM+1,Y
	LDA Objects_SpriteAttr2,X
	ORA Objects_SpriteAttr,X
	STA Sprite_RAM+2,Y
	LDA Objects_SpriteAttr,X
	EOR #$40
	AND #$40
	LSR A
	LSR A
	LSR A
	CLC
	ADC Objects_ScreenX,X
	STA Sprite_RAM+3,Y
	PLA
	STA Objects_YHi,X
	PLA
	STA Objects_Y,X
	RTS
Obj_E1_Data7:
	.byte $ED
Obj_E1_Data8:
	.byte $EF
Obj_E1_Data9:
	.byte $F1, $E1, $E3, $E5, $E7, $E9, $EB, $F3, $F5, $F7, $E7, $E9, $EB, $E1, $E3, $E5
Obj_E1_Sub7:
	LDA Frame_Counter
	AND #$0F
	BNE loc_42_A32F
	LDA Sound_RequestSFX3
	ORA #$10
	STA Sound_RequestSFX3
loc_42_A32F:
	AND #$03
	BNE loc_42_A350
	INC Objects_Frame,X
	LDA Objects_Frame,X
	CMP #$06
	BCC loc_42_A344
	LDA #$00
	STA Objects_Frame,X
	BEQ loc_42_A348
loc_42_A344:
	CMP #$04
	BNE loc_42_A350
loc_42_A348:
	LDA Objects_SpriteAttr,X
	EOR #$40
	STA Objects_SpriteAttr,X
loc_42_A350:
	JSR Object_DrawPrepare
	LDX Object_Slot
	LDA Objects_Frame,X
	ASL A
	CLC
	ADC Objects_Frame,X
	TAX
	LSR Temp_04
	BCS loc_42_A3BF
	LDA Temp_07
	ASL A
	STA Temp_0F
	LDA Temp_00
	CLC
	ADC #$10
	BCS loc_42_A371
	STA Sprite_RAM,Y
loc_42_A371:
	BIT Temp_0F
	BMI loc_42_A378
	STA Sprite_RAM+4,Y
loc_42_A378:
	BVS loc_42_A37D
	STA Sprite_RAM+8,Y
loc_42_A37D:
	LDA Temp_01
	STA Sprite_RAM+3,Y
	CLC
	ADC #$08
	STA Sprite_RAM+7,Y
	CLC
	ADC #$08
	STA Sprite_RAM+11,Y
	LDA Obj_E1_Data7,X
	STA Sprite_RAM+1,Y
	LDA Obj_E1_Data8,X
	STA Sprite_RAM+5,Y
	LDA Obj_E1_Data9,X
	STA Sprite_RAM+9,Y
	LDA Temp_02
	ORA #$01
	STA Sprite_RAM+2,Y
	STA Sprite_RAM+6,Y
	STA Sprite_RAM+10,Y
	BIT Temp_02
	BVC loc_42_A3BF
	LDA Sprite_RAM+1,Y
	PHA
	LDA Sprite_RAM+9,Y
	STA Sprite_RAM+1,Y
	PLA
	STA Sprite_RAM+9,Y
loc_42_A3BF:
	LDX Object_Slot
	RTS
Obj_E1_Data10:
	.byte $DD, $DF
Obj_E1_Data11:
	.byte $06, $00
Obj_E1_Sub8:
	TAY
	LDA Obj_E1_Data10,Y
	STA Temp_00
	LDA Obj_E1_Data11,Y
	STA Temp_01
	LDA #$01
	JSR Object_PickSpriteOffset
	TYA
	CLC
	ADC #$14
	TAY
	LDA Objects_ScreenY,X
	CLC
	ADC Temp_01
	STA Sprite_RAM,Y
	LDA Temp_00
	STA Sprite_RAM+1,Y
	LDA Objects_SpriteAttr2,X
	ORA Objects_SpriteAttr,X
	STA Sprite_RAM+2,Y
	LDA Objects_SpriteAttr,X
	AND #$40
	LSR A
	LSR A
	CLC
	ADC Objects_ScreenX,X
	SEC
	SBC #$04
	STA Sprite_RAM+3,Y
	RTS
Obj_E1_Sub9:
	LDA #$02
	STA Temp_00
	LDA Objects_SpriteAttr,X
	AND #$40
	LSR A
	LSR A
	LSR A
	LSR A
	CLC
	ADC #$B1
	STA Temp_01
	LDY Objects_SpriteOffset,X
loc_42_A417:
	LDA Sprite_RAM,Y
	CLC
	ADC #$02
	STA Sprite_RAM,Y
	LDA Temp_01
	STA Sprite_RAM+1,Y
	LDA Objects_SpriteAttr,X
	ORA #$03
	STA Sprite_RAM+2,Y
	INY
	INY
	INY
	INY
	AND #$40
	BEQ loc_42_A446
	LDA Temp_00
	CMP #$02
	BNE loc_42_A43F
	INY
	INY
	INY
	INY
loc_42_A43F:
	DEC Temp_01
	DEC Temp_01
	JMP loc_42_A44A
loc_42_A446:
	INC Temp_01
	INC Temp_01
loc_42_A44A:
	DEC Temp_00
	BPL loc_42_A417
	RTS
loc_42_A44F:
	LDA Objects_Var1,X
	AND #$7F
	JSR JumpTable_Dispatch
Obj_E1_Sub4_Table:
	.word Obj_E1_Sub4_Table_00
	.word loc_42_A178
	.word Obj_E1_Sub4_Table_02
Obj_E1_Sub4_Table_02:
	JSR Obj_E1_Sub6
	LDA $04E3
	AND #$F7
	STA $04E3
	LDA #$00
	STA Objects_Var1,X
	DEC Objects_Var7,X
	LDA Objects_Var7,X
	BPL loc_42_A487
	LDY Objects_Var3,X
	LDA a:Objects_Var2,Y
	CLC
	ADC #$01
	STA a:Objects_Var2,Y
	LDA #$C0
	STA Objects_YVel,X
	LDA #$00
	STA Objects_XVel,X
loc_42_A487:
	RTS
Obj_E1_Sub4_Table_00:
	JSR Obj_E1_Sub6
	LDY Objects_Var3,X
	LDA Objects_State,Y
	CMP #$02
	BEQ loc_42_A4B2
	LDA #$01
	STA Objects_Frame,X
	LDA #$00
	STA Temp_00
	JSR Obj_E1_Sub8
	JSR Objects_SharedSub97
	LDA Objects_Collision,X
	AND #$04
	BEQ loc_42_A4B1
	JSR Object_LandOnFloor
	LDA #$80
	STA Objects_Var1,X
loc_42_A4B1:
	RTS
loc_42_A4B2:
	JSR Objects_SharedSub98
	LDA #$00
	STA Objects_Frame,X
	LDA #$00
	STA Temp_00
	JSR Obj_E1_Sub8
	RTS
loc_42_A4C2:
	JSR Obj_E1_Sub6
	LDA #$8A
	STA CHRBank_Regs+4
	LDA #$0F
	STA $07CF
	STA $7C5F
	LDA #$0F
	STA $07D0
	STA $7C60
	LDA #$2A
	STA $07D1
	STA $7C61
	LDA #$30
	STA $07D2
	STA $7C62
	LDY #$01
	LDA Objects_State,Y
	BNE loc_42_A4FA
	LDA #$00
	STA Objects_Var5,X
	LDA #$80
	STA Objects_Var1,X
loc_42_A4FA:
	LDA #$00
	STA Objects_Frame,X
	STA Temp_00
	LDA a:Objects_Var1,Y
	CMP #$05
	BNE loc_42_A50D
	INC Objects_Frame,X
	BNE Obj_E1_Sub10
loc_42_A50D:
	LDA Objects_Var7,Y
	CMP #$40
	BCS Obj_E1_Sub10
	INC Temp_00
	INC Objects_Frame,X
	INC Objects_Frame,X
Obj_E1_Sub10:
	LDA Temp_00
	JSR Obj_E1_Sub8
	RTS
loc_42_A522:
	JMP loc_42_A144
loc_42_A525:
	INC $06E2,X
	LDA #$90
	STA CHRBank_Regs+4
	LDA #$0F
	STA $07CF
	STA $7C5F
	LDA #$0F
	STA $07D0
	STA $7C60
	LDA #$30
	STA $07D1
	STA $7C61
	LDA #$2A
	STA $07D2
	STA $7C62
	LDA Objects_Var1,X
	BMI loc_42_A522
	AND #$7F
	JSR JumpTable_Dispatch
Obj_E1_Sub10_Table1:
	.word Obj_E1_Step
	.word loc_42_A665
	.word loc_42_A749
	.word loc_42_A5A6
	.word loc_42_A5C5
	.word loc_42_A61C
	.word loc_42_A630
	.word $0000
	.word loc_42_A860
loc_42_A568:
	INC $06E2,X
	LDA #$0F
	STA $07CF
	STA $7C5F
	LDA #$0F
	STA $07D0
	STA $7C60
	LDA #$30
	STA $07D1
	STA $7C61
	LDA #$2A
	STA $07D2
	STA $7C62
	LDA Objects_Var1,X
	BMI loc_42_A522
	AND #$7F
	JSR JumpTable_Dispatch
Obj_E1_Sub10_Table2:
	.word Obj_E1_Step
	.word loc_42_A665
	.word loc_42_A749
	.word loc_42_A798
	.word loc_42_A7B2
	.word loc_42_A7DB
	.word loc_42_A80C
	.word loc_42_A84A
	.word loc_42_A860
loc_42_A5A6:
	LDA #$E8
	STA Objects_YVel,X
	JSR Obj_E1_Sub16
	JSR Objects_SharedSub97
	JSR Objects_SharedSub98
	LDA Objects_YHi,X
	BPL loc_42_A5C4
	LDA Objects_Y,X
	CMP #$D0
	BCS loc_42_A5C4
	INC Objects_Var1,X
	LDA #$00
	STA Objects_Var5,X
loc_42_A5C4:
	RTS
loc_42_A5C5:
	LDA Frame_Counter
	AND #$1F
	BNE loc_42_A5DA
	JSR Obj_E1_Sub11
	INC Objects_Var5,X
	LDA Objects_Var5,X
	CMP #$04
	BCC loc_42_A5DA
	INC Objects_Var1,X
loc_42_A5DA:
	RTS
Obj_E1_Sub11:
	JSR Object_FindFreeSlot
	LDA #$10
	STA Sound_RequestSFX3
	LDA #$50
	STA Objects_ID,X
	LDA #$30
	STA Objects_Timer4,X
	INC Objects_Var4,X
	INC Objects_Var5,X
	LDA #$00
	STA Objects_Y,X
	STA Objects_YHi,X
	LDA #$00
	STA Objects_YVel,X
	LDA Random_Bytes+1
	CMP #$E0
	BCC loc_42_A606
	AND #$1F
loc_42_A606:
	CLC
	ADC #$10
	AND #$F0
	STA Objects_X,X
	LDA a:Objects_XHi,Y
	LDA #$00
	STA Objects_XHi,X
	LDA #$03
	STA Objects_SpriteAttr2,X
	LDX Object_Slot
	RTS
loc_42_A61C:
	LDY #$04
loc_42_A61E:
	LDA Objects_ID,Y
	CMP #$50
	BNE loc_42_A62A
	LDA Objects_State,Y
	BNE loc_42_A62F
loc_42_A62A:
	DEY
	BPL loc_42_A61E
	INC Objects_Var1,X
loc_42_A62F:
	RTS
loc_42_A630:
	LDA #$18
	STA Objects_YVel,X
	JSR Obj_E1_Sub16
	JSR Objects_SharedSub97
	JSR Objects_SharedSub98
	LDA Objects_YHi,X
	BMI loc_42_A650
	LDA Objects_Y,X
	CMP #$10
	BCC loc_42_A650
	LDA #$00
	STA Objects_Var1,X
	STA Objects_Var5,X
	STA Objects_YVel,X
loc_42_A650:
	RTS
Obj_E1_Data12:
	.byte $E0, $20
Obj_E1_Data13:
	.byte $FF, $01
Obj_E1_Data14:
	.byte $00, $40
Obj_E1_Data15:
	.byte $F8, $08
Obj_E1_Data16:
	.byte $FF, $01
loc_42_A65B:
	LDA #$03
	STA $7C23,X
	LDA #$08
	STA Objects_Var1,X
	RTS
loc_42_A665:
	JSR Obj_E1_Step
	LDA #$FF
	STA Objects_ScreenX,X
	STA Objects_ScreenY,X
	LDA Objects_Timer,X
	BNE loc_42_A675
	DEC Objects_Var1,X
loc_42_A675:
	RTS
Obj_E1_Sub12:
	LDY #$04
loc_42_A678:
	LDA Objects_State,Y
	BEQ loc_42_A684
	LDA Objects_ID,Y
	CMP #$1D
	BEQ loc_42_A687
loc_42_A684:
	DEY
	BPL loc_42_A678
loc_42_A687:
	RTS
Obj_E1_Step:
	JSR Obj_E1_Sub16
	JSR Obj_E1_Sub14
	LDA Objects_Timer,X
	BNE loc_42_A6C3
	JSR Obj_E1_Sub12
	BPL loc_42_A6A7
	INC Objects_Var1,X
	LDA #$08
	STA Sound_RequestSFX1
	LDA #$03
	STA Temp_01
	LDA #$1D
	BNE loc_42_A6B9
loc_42_A6A7:
	JSR Object_OffsetFromPlayerX
	LDA Temp_0E
	CLC
	ADC #$02
	CMP #$04
	BCS loc_42_A6C3
	LDA #$01
	STA Temp_01
	LDA #$8E
loc_42_A6B9:
	STA Temp_00
	JSR Obj_E1_Sub13
	LDA #$14
	STA Objects_Timer,X
loc_42_A6C3:
	RTS
Obj_E1_Sub13:
	JSR Object_FindFreeSlot
	TXA
	TAY
	LDX Object_Slot
	LDA Objects_X,X
	CLC
	ADC #$04
	STA a:Objects_X,Y
	LDA Objects_XHi,X
	ADC #$00
	STA a:Objects_XHi,Y
	LDA Objects_Y,X
	STA a:Objects_Y,Y
	LDA Objects_YHi,X
	STA a:Objects_YHi,Y
	LDA Temp_00
	STA Objects_ID,Y
	LDA Temp_01
	STA Objects_SpriteAttr2,Y
	RTS
Obj_E1_Sub14:
	LDY Objects_Var5,X
	LDA Obj_E1_Data14,Y
	STA Objects_SpriteAttr,X
	LDA Objects_XVel,X
	CMP Obj_E1_Data12,Y
	BEQ loc_42_A705
	CLC
	ADC Obj_E1_Data13,Y
	STA Objects_XVel,X
loc_42_A705:
	LDA Objects_X,X
	CPY #$00
	BEQ loc_42_A711
	CMP #$B8
	BCS loc_42_A715
	BCC Obj_E1_Sub15
loc_42_A711:
	CMP #$30
	BCS Obj_E1_Sub15
loc_42_A715:
	LDA Objects_Var5,X
	EOR #$01
	STA Objects_Var5,X
Obj_E1_Sub15:
	LDY Objects_Var6,X
	LDA Objects_YVel,X
	CMP Obj_E1_Data15,Y
	BNE loc_42_A72F
	LDA Objects_Var6,X
	EOR #$01
	STA Objects_Var6,X
loc_42_A72F:
	CLC
	ADC Obj_E1_Data16,Y
	STA Objects_YVel,X
	JSR Object_MoveX
	JSR Object_MoveYCapped
	RTS
Obj_E1_Sub16:
	JSR Obj_E1_Sub6
	JSR Obj_E1_Sub9
	LDA Objects_Frozen
	BEQ loc_42_A748
	PLA
	PLA
loc_42_A748:
	RTS
loc_42_A749:
	LDA Objects_Timer,X
	BEQ loc_42_A76C
	PHA
	AND #$0F
	BNE loc_42_A75B
	LDA Sound_RequestSFX3
	ORA #$10
	STA Sound_RequestSFX3
loc_42_A75B:
	PLA
	AND #$04
	BNE loc_42_A76B
	LDA Objects_SpriteAttr,X
	EOR #$40
	STA Objects_SpriteAttr,X
	JSR Obj_E1_Sub16
loc_42_A76B:
	RTS
loc_42_A76C:
	DEC $7C23,X
	BEQ Obj_E1_Sub17
	INC Objects_Var1,X
	RTS
Obj_E1_Sub17:
	LDA #$80
	STA Objects_Var1,X
	LDA #$00
	STA Objects_Var5,X
	LDA Sound_RequestSFX
	ORA #$08
	STA Sound_RequestSFX
	LDA #<Objects_SharedSub62
	STA FarCall_Target
	LDA #>Objects_SharedSub62
	STA FarCall_Target+1
	LDA #.bank(Objects_SharedSub62)
	JSR FarCall_MapA000
	LDA #$9E
	STA $7C28
	RTS
loc_42_A798:
	JSR Obj_E1_Sub16
	JSR Objects_SharedSub97
	JSR Objects_SharedSub98
	LDA Objects_Y,X
	CMP #$70
	BCC loc_42_A7B1
	INC Objects_Var1,X
	LDA #$00
	STA a:Objects_YVel,X
	STA Objects_Var5,X
loc_42_A7B1:
	RTS
loc_42_A7B2:
	JSR Obj_E1_Sub16
	JSR Obj_E1_Sub14
	JSR Objects_SharedSub98
	LDA Objects_X,X
	CMP #$14
	BCS loc_42_A7DA
	INC Objects_Var1,X
	LDA #$08
	STA Sound_RequestSFX3
	LDA #$40
	STA Objects_SpriteAttr,X
	LDA #$40
	STA Objects_XVel,X
	LDA #$03
	SEC
	SBC $7C23,X
	STA Objects_Var5,X
loc_42_A7DA:
	RTS
loc_42_A7DB:
	JSR Obj_E1_Sub16
	JSR Objects_SharedSub98
	JSR Object_MoveX
	LDA Objects_X,X
	CMP #$90
	BCC loc_42_A80B
	LDA Objects_XVel,X
	SEC
	SBC #$02
	STA Objects_XVel,X
	BNE loc_42_A80B
	LDA #$00
	STA Objects_SpriteAttr,X
	LDA #$C0
	STA Objects_XVel,X
	LDA $04E3
	AND #$F7
	STA $04E3
	LDA #$08
	STA Sound_RequestSFX3
	INC Objects_Var1,X
loc_42_A80B:
	RTS
loc_42_A80C:
	JSR Obj_E1_Sub16
	JSR Objects_SharedSub98
	JSR Object_MoveX
	LDA Objects_X,X
	CMP #$30
	BCS loc_42_A841
	LDA Objects_XVel,X
	CLC
	ADC #$04
	STA Objects_XVel,X
	BNE loc_42_A841
	LDA #$40
	STA Objects_SpriteAttr,X
	DEC Objects_Var5,X
	BEQ loc_42_A842
	LDA #$40
	STA Objects_XVel,X
	LDA $04E3
	AND #$F7
	STA $04E3
	LDA #$08
	STA Sound_RequestSFX3
	DEC Objects_Var1,X
loc_42_A841:
	RTS
loc_42_A842:
	INC Objects_Var1,X
	LDA #$00
	STA Objects_Frame,X
	RTS
loc_42_A84A:
	JSR Obj_E1_Sub16
	JSR Objects_SharedSub98
	LDA Objects_Y,X
	SEC
	SBC #$02
	STA Objects_Y,X
	CMP #$20
	BCS loc_42_A85F
	LDA #$00
	STA Objects_Var1,X
loc_42_A85F:
	RTS
loc_42_A860:
	JSR Obj_E1_Sub16
	JSR Obj_E1_Sub15
	LDA $056D
	BNE loc_42_A86F
	LDA #$00
	STA Player_XVel
loc_42_A86F:
	LDA Objects_Timer,X
	BNE loc_42_A879
	LDA #$78
	STA Objects_Timer,X
loc_42_A879:
	CMP #$01
	BNE loc_42_A881
	LDA #$00
	STA Objects_Var1,X
loc_42_A881:
	RTS
Obj_E1_Sub3_Table_04:
	LDY Object_Slot
	LDX #$02
	JSR Object_ClearVars
	LDA a:Objects_Y,Y
	CLC
	ADC #$80
	STA Objects_Y,X
	LDA a:Objects_YHi,Y
	ADC #$00
	STA Objects_YHi,X
	LDA a:Objects_X,Y
	SEC
	SBC #$20
	STA Objects_X,X
	LDA a:Objects_XHi,Y
	SBC #$00
	STA Objects_XHi,X
	LDA #$01
	STA Objects_State,X
	LDA #$EF
	STA Objects_ID,X
	LDX Object_Slot
	RTS
loc_42_A8B4:
	JSR Obj_E1_Sub6
	LDY #$02
	LDA Objects_State,Y
	BEQ loc_42_A8ED
	LDA Objects_Frame,Y
	CMP #$01
	BEQ loc_42_A8C7
	LDA #$00
loc_42_A8C7:
	STA Temp_00
	JSR Obj_E1_Sub10
	LDY #$02
	LDA a:Objects_Var1,Y
	BEQ loc_42_A8E7
	CMP #$04
	BCS loc_42_A8DB
	CMP #$01
	BNE loc_42_A8E1
loc_42_A8DB:
	LDA #$01
	STA Objects_Frame,X
	RTS
loc_42_A8E1:
	LDA #$00
	STA Objects_Frame,X
	RTS
loc_42_A8E7:
	LDA #$02
	STA Objects_Frame,X
	RTS
loc_42_A8ED:
	LDA #$80
	STA Objects_Var1,X
	RTS
Obj_F0_Sub2:
	LDA Obj_F0_Data1
	ASL A
	ASL A
	STA Temp_00
	LDA Obj_F0_Data2
	ORA Temp_00
	STA Objects_Var5,X
	LDA Obj_F0_Data3
	ASL A
	ASL A
	STA Temp_00
	LDA Obj_F0_Data4
	ORA Temp_00
	STA Objects_Var6,X
	LDA Obj_F0_Data5
	ASL A
	ASL A
	STA Temp_00
	LDA Obj_F0_Data6
	ORA Temp_00
	STA Objects_Var3,X
	LDA Objects_Y,X
	SEC
	SBC #$01
	STA Objects_Y,X
	LDA Objects_YHi,X
	SBC #$00
	STA Objects_YHi,X
	RTS
Obj_F0_Data1:
	.byte $00
Obj_F0_Data2:
	.byte $10, $20, $30, $00, $10, $20, $30, $00, $10, $30, $30, $00, $30, $20, $30, $00
Obj_F0_Data3:
	.byte $30
Obj_F0_Data4:
	.byte $00, $10, $20, $00, $10, $20, $30, $00, $10, $30, $30, $00, $00, $10, $30, $30
Obj_F0_Data5:
	.byte $00
Obj_F0_Data6:
	.byte $10, $20, $30, $10, $20, $30, $00, $00, $10, $20, $30, $00, $10, $20, $30, $00
Obj_F0_Data7:
Obj_F0_Data8 = * + 1
	.word Obj_F0_Data1
	.word Obj_F0_Data3
	.word Obj_F0_Data5
Obj_F0_Data9:
	.byte $6F
Obj_F0_Data10:
	.byte $06, $77, $06, $4B, $04
Obj_F0_PosTable:
	.byte $F4
	.byte $7B, $F9, $7B, $FE, $7B
Obj_F0_Data11:
	.byte $23, $23, $21, $21
Obj_F0_Sub3:
	LDA Objects_Frozen
	BNE loc_42_A9DF
	LDA Objects_Var7,X
	ORA Objects_Var4,X
	BEQ loc_42_A9B2
	LDA Objects_Var7,X
	SEC
	SBC #$01
	STA Objects_Var7,X
	LDA Objects_Var4,X
	SBC #$00
	STA Objects_Var4,X
	INC $03D3
	LDA Objects_Var7,X
	AND #$07
	BNE loc_42_A9A2
	LDA #$01
	STA Sound_RequestSFX
loc_42_A9A2:
	LDA Objects_Var7,X
	ORA Objects_Var4,X
	BNE loc_42_A9AF
	LDA #$40
	STA Objects_Timer,X
loc_42_A9AF:
	JMP loc_42_A9DF
loc_42_A9B2:
	LDA Objects_Timer,X
	CMP #$01
	BNE loc_42_A9BC
	JMP loc_42_AA9E
loc_42_A9BC:
	BCS loc_42_A9DF
	LDA $7BF4,X
	AND $7BF9,X
	AND $7BFE,X
	CMP #$C0
	BEQ loc_42_AA12
	JSR Objects_SharedSub15
	LDA $04E1
	BEQ loc_42_A9D7
	CMP #$40
	BNE loc_42_A9DF
loc_42_A9D7:
	LDA Sound_RequestSFX1
	ORA #$40
	STA Sound_RequestSFX1
loc_42_A9DF:
	LDA #$00
	JSR Obj_F0_Sub5
	LDA #$01
	JSR Obj_F0_Sub5
	LDA #$02
	JSR Obj_F0_Sub5
	JSR Obj_F0_Sub6
	RTS
Obj_F0_Data12:
	.byte $01, $04, $10, $40
Obj_F0_Data13:
	.byte $0A, $64, $FF, $2C
Obj_F0_Data14:
	.byte $00, $00, $FF, $01
Obj_F0_Data15:
	.byte $01
Obj_F0_Data16:
	.byte $00, $02, $00, $03, $00, $04, $01, $08, $01, $0C, $01, $10, $02, $20, $02, $30
	.byte $02, $00, $03
loc_42_AA12:
	LDA Objects_Var5,X
	LDA #$00
	STA Temp_00
	LDA Objects_Var5,X
	JSR Obj_F0_Sub4
	LDA Objects_Var6,X
	JSR Obj_F0_Sub4
	LDA Objects_Var3,X
	JSR Obj_F0_Sub4
	LDA Temp_00
	AND #$3F
	STA Temp_01
	LDX #$00
loc_42_AA33:
	LDA Obj_F0_Data15,X
	CMP Temp_01
	BEQ loc_42_AA4F
	INX
	INX
	CPX #$14
	BNE loc_42_AA33
	LDA #$80
	STA Sound_RequestSFX6
	LDX Object_Slot
	LDA #$40
	STA Objects_Timer,X
	JMP loc_42_A9DF
loc_42_AA4F:
	LDY Obj_F0_Data16,X
	LDX Object_Slot
	LDA Obj_F0_Data13,Y
	STA Temp_02
	LDA Obj_F0_Data14,Y
	STA Temp_03
	CPY #$02
	BCS loc_42_AA6A
	LDA Temp_00
	BPL loc_42_AA6A
	ASL Temp_02
	ROL Temp_03
loc_42_AA6A:
	LDA Temp_03
	BPL loc_42_AA7D
	LDA #$80
	STA Sound_RequestSFX6
	LDA Player_Power
	BEQ loc_42_AA7A
	JSR Player_Hurt
loc_42_AA7A:
	JMP loc_42_AA87
loc_42_AA7D:
	LDA Temp_02
	STA Objects_Var7,X
	LDA Temp_03
	STA Objects_Var4,X
loc_42_AA87:
	LDA #$40
	STA Objects_Timer,X
	JMP loc_42_A9DF
Obj_F0_Sub4:
	AND #$C0
	ASL A
	ROL A
	ROL A
	TAY
	LDA Obj_F0_Data12,Y
	CLC
	ADC Temp_00
	STA Temp_00
	RTS
loc_42_AA9E:
	LDA $7BF4,X
	AND #$3F
	STA $7BF4,X
	LDA $7BF9,X
	AND #$3F
	STA $7BF9,X
	LDA $7BFE,X
	AND #$3F
	STA $7BFE,X
	RTS
Obj_F0_Sub5:
	ASL A
	TAY
	LDA Obj_F0_Data7,Y
	STA Temp_00
	LDA Obj_F0_Data8,Y
	STA Temp_01
	LDA Obj_F0_Data9,Y
	CLC
	ADC Object_Slot
	STA Temp_02
	LDA Obj_F0_Data10,Y
	ADC #$00
	STA Temp_03
	LDA Obj_F0_PosTable,Y
	CLC
	ADC Object_Slot
	STA Temp_04
	LDA Obj_F0_PosTable+1,Y
	ADC #$00
	STA Temp_05
	LDY #$00
	LDA (Temp_04),Y
	CMP #$C0
	BEQ loc_42_AB1B
	CLC
	ADC #$01
	CMP #$90
	BEQ loc_42_AAF4
	AND #$8F
	BNE loc_42_AB1B
loc_42_AAF4:
	LDA (Temp_02),Y
	CLC
	ADC #$01
	AND #$0F
	TAY
	LDA (Temp_00),Y
	ASL A
	ASL A
	STA Temp_07
	INY
	LDA (Temp_00),Y
	ORA Temp_07
	STA Temp_07
	DEY
	TYA
	ORA Temp_07
	LDY #$00
	STA (Temp_02),Y
	LDA (Temp_04),Y
	BPL loc_42_AB19
	LDA #$C0
	BNE loc_42_AB1B
loc_42_AB19:
	LDA #$00
loc_42_AB1B:
	STA (Temp_04),Y
	RTS
Obj_F0_Sub6:
	LDA #$00
	STA Objects_Var2,X
	LDA Objects_Var5,X
	JSR Obj_F0_Sub7
	TXA
	JSR Object_PickSpriteOffset2
	STY Temp_0A
	TYA
	CLC
	ADC #$08
	STA Temp_0B
	LDA Temp_0B
	PHA
	LDA $7BF4,X
	AND #$3F
	STA Temp_00
	LDA #<Obj_F0_Sub1
	STA FarCall_Target
	LDA #>Obj_F0_Sub1
	STA FarCall_Target+1
	LDA #.bank(Obj_F0_Sub1)
	JSR FarCall_MapA000
	INC Objects_Var2,X
	LDA Objects_Var6,X
	JSR Obj_F0_Sub7
	PLA
	CLC
	ADC #$08
	STA Temp_0A
	LDA #$00
	JSR Object_PickSpriteOffset
	TYA
	CLC
	ADC #$10
	STA Temp_0B
	LDA Objects_X,X
	PHA
	CLC
	ADC #$40
	STA Objects_X,X
	LDA Objects_XHi,X
	PHA
	ADC #$00
	STA Objects_XHi,X
	LDA $7BF9,X
	AND #$3F
	STA Temp_00
	LDA #<Obj_F0_Sub1
	STA FarCall_Target
	LDA #>Obj_F0_Sub1
	STA FarCall_Target+1
	LDA #.bank(Obj_F0_Sub1)
	JSR FarCall_MapA000
	INC Objects_Var2,X
	LDA Objects_Var3,X
	JSR Obj_F0_Sub7
	LDA #$01
	JSR Object_PickSpriteOffset
	TYA
	CLC
	ADC #$10
	STA Temp_0A
	LDA #$02
	JSR Object_PickSpriteOffset
	TYA
	CLC
	ADC #$10
	STA Temp_0B
	LDA Objects_X,X
	CLC
	ADC #$40
	STA Objects_X,X
	LDA Objects_XHi,X
	ADC #$00
	STA Objects_XHi,X
	LDA $7BFE,X
	AND #$3F
	STA Temp_00
	LDA #<Obj_F0_Sub1
	STA FarCall_Target
	LDA #>Obj_F0_Sub1
	STA FarCall_Target+1
	LDA #.bank(Obj_F0_Sub1)
	JSR FarCall_MapA000
	PLA
	STA Objects_XHi,X
	PLA
	STA Objects_X,X
	RTS
Obj_F0_Sub7:
	LSR A
	LSR A
	LSR A
	LSR A
	PHA
	AND #$03
	STA Temp_0C
	TAY
	LDA Obj_F0_Data11,Y
	STA Temp_08
	PLA
	AND #$0C
	LSR A
	LSR A
	STA Temp_0D
	TAY
	LDA Obj_F0_Data11,Y
	STA Temp_09
	RTS
ObjGroup41_AttrRoutine:
	LDA Objects_Var2,X
	ASL A
	TAY
	LDA Obj_F0_PosTable,Y
	CLC
	ADC Object_Slot
	STA Temp_00
	LDA Obj_F0_PosTable+1,Y
	ADC #$00
	STA Temp_01
	LDY #$00
	LDA (Temp_00),Y
	BMI loc_42_AC10
	ORA #$80
	STA (Temp_00),Y
	LDA #$04
	STA Sound_RequestSFX1
	LDA #$00
	STA Player_YVel
loc_42_AC10:
	RTS
Obj_F2_Sub1:
	LDA #$8B
	STA CHRBank_Regs+5
	LDA Objects_Var1,X
	CMP #$06
	BCS loc_42_AC1F
	JSR Obj_F2_Sub5
loc_42_AC1F:
	LDA Objects_Frozen
	BNE loc_42_AC10
	LDA Objects_State,X
	CMP #$02
	BEQ loc_42_AC33
	LDA Objects_Var1,X
	CMP #$06
	BCS loc_42_AC33
	JMP loc_42_ADF1
loc_42_AC33:
	LDA Objects_Var1,X
	JSR JumpTable_Dispatch
Obj_F2_Sub1_Table:
	.word Obj_F2_Sub1_Table_00
	.word Obj_F2_Sub1_Table_01
	.word Obj_F2_Sub1_Table_02
	.word Obj_F2_Sub1_Table_03
	.word Obj_F2_Sub1_Table_04
	.word Obj_F2_Sub1_Table_05
	.word Obj_F2_Sub1_Table_06
	.word Object_WaitPhase
	.word Object_CountdownPhase
Obj_F2_Sub1_Table_00:
	LDA #$F0
	STA Objects_XVel,X
	INC Objects_Var1,X
Obj_F2_Sub1_Table_01:
	LDA Frame_Counter
	ASL A
	ASL A
	AND #$80
	STA Temp_00
	LDA Objects_Frame,X
	AND #$7F
	ORA Temp_00
	STA Objects_Frame,X
	JSR Obj_F2_Sub3
	LDA a:Objects_Collision,X
	AND #$04
	BEQ loc_42_AC82
	AND #$FB
	STA a:Objects_Collision,X
	LDA #$E0
	STA Objects_YVel,X
	LDA Objects_Frame,X
	EOR #$01
	STA Objects_Frame,X
	LDA #$02
	STA Sound_RequestSFX1
loc_42_AC82:
	JMP loc_42_ADA0
Obj_F2_Sub1_Table_02:
	JSR Obj_F2_Sub3
	LDY #$82
	LDA Objects_YVel,X
	BMI loc_42_AC90
	LDY #$00
loc_42_AC90:
	TYA
	STA Objects_Frame,X
	LDA a:Objects_Collision,X
	AND #$04
	BEQ loc_42_ACA9
	AND #$FB
	STA a:Objects_Collision,X
	LDA #$B0
	STA Objects_YVel,X
	LDA #$80
	STA Sound_RequestSFX1
loc_42_ACA9:
	JMP loc_42_ADA0
Obj_F2_Data1:
	.byte $00, $01, $02, $01
Obj_F2_Sub1_Table_03:
	JSR Obj_F2_Sub3
	LDA a:Objects_Collision,X
	AND #$FB
	STA a:Objects_Collision,X
	LDA Frame_Counter
	LSR A
	LSR A
	AND #$03
	TAY
	LDA Obj_F2_Data1,Y
	STA Objects_Frame,X
	LDA Objects_ScreenY,X
	CMP #$20
	BCC loc_42_ACDC
	LDA Objects_YVel,X
	CMP #$D8
	BMI loc_42_ACDC
	SEC
	SBC #$08
	STA Objects_YVel,X
	JMP loc_42_ACE2
loc_42_ACDC:
	LDA Objects_YVel,X
	CMP #$00
	BPL loc_42_ACE2
loc_42_ACE2:
	LDA Objects_Timer,X
	BNE loc_42_ACFD
	JSR Object_PlayerDistX
	LDA Temp_0F
	CLC
	ADC #$04
	CMP #$08
	BCS loc_42_ACFD
	LDA #$50
	STA Objects_YVel,X
	LDA #$00
	STA Objects_XVel,X
	INC Objects_Var1,X
loc_42_ACFD:
	JMP loc_42_ADA0
Obj_F2_Sub1_Table_04:
	JSR Obj_F2_Sub3
	LDA Frame_Counter
	LSR A
	AND #$03
	TAY
	LDA Obj_F2_Data1,Y
	ORA #$80
	STA Objects_Frame,X
	LDA Objects_Timer,X
	BEQ loc_42_AD24
	CMP #$01
	BNE loc_42_AD3D
	DEC Objects_Var1,X
	LDA #$80
	STA Objects_Timer,X
	JMP Obj_F2_Sub2
loc_42_AD24:
	LDA a:Objects_Collision,X
	AND #$04
	BEQ loc_42_AD3D
	LDA #$0C
	STA $7C20
	LDA Sound_RequestSFX
	ORA #$08
	STA Sound_RequestSFX
	LDA #$40
	STA Objects_Timer,X
loc_42_AD3D:
	JMP loc_42_ADA0
Obj_F2_Sub1_Table_05:
	LDA #$00
	STA Objects_XVel,X
	JSR Obj_F2_Sub3
	LDA Objects_Timer,X
	BNE loc_42_AD5C
	LDA Objects_Var6,X
	CLC
	ADC #$01
	STA Objects_Var1,X
	LDA #$10
	STA Objects_Timer,X
	JSR Obj_F2_Sub2
loc_42_AD5C:
	JMP loc_42_ADA0
Obj_F2_Sub2:
	JSR Object_PlayerDistX
	LDA Objects_SharedData91,Y
	STA Objects_SpriteAttr,X
	LDA Obj_F2_Data2,Y
	STA Objects_XVel,X
	RTS
Obj_F2_Data2:
	.byte $20, $E0
Obj_F2_Sub3:
	JSR Objects_SharedSub97
	LDA Objects_XHi,X
	BPL loc_42_AD80
	LDA #$00
	STA Objects_X,X
	STA Objects_XHi,X
	JMP Obj_F2_Sub4
loc_42_AD80:
	LDA Objects_X,X
	CMP #$E0
	BCC loc_42_AD8D
	LDA #$E0
	STA Objects_X,X
	JMP Obj_F2_Sub4
loc_42_AD8D:
	RTS
Obj_F2_Sub4:
	LDA Objects_XVel,X
	EOR #$FF
	CLC
	ADC #$01
	STA Objects_XVel,X
	LDA Objects_SpriteAttr,X
	EOR #$40
	STA Objects_SpriteAttr,X
	RTS
loc_42_ADA0:
	LDA a:Objects_Collision,X
	AND #$04
	BEQ loc_42_ADAA
	JSR Object_LandOnFloor
loc_42_ADAA:
	LDA a:Objects_Collision,X
	AND #$03
	BEQ loc_42_ADB4
	JSR Obj_F2_Sub4
loc_42_ADB4:
	LDA Objects_Var1,X
	CMP #$05
	BCS loc_42_AE22
	LDA $0762,X
	BNE loc_42_AE22
	LDA #<Object_PlayerInteract
	STA FarCall_Target
	LDA #>Object_PlayerInteract
	STA FarCall_Target+1
	LDA #$29
	JSR FarCall_MapA000
	LDA $0788,X
	BEQ loc_42_AE22
	LDA Player_YVel
	BMI loc_42_AE22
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
	BCC loc_42_AE14
loc_42_ADF1:
	LDA #$06
	STA Objects_Var1,X
	LDA #$01
	STA $05D3
	LDA #$40
	STA Objects_Timer,X
	LDA Sound_RequestSFX
	ORA #$08
	STA Sound_RequestSFX
	LDA #<Objects_SharedSub62
	STA FarCall_Target
	LDA #>Objects_SharedSub62
	STA FarCall_Target+1
	LDA #.bank(Objects_SharedSub62)
	JMP FarCall_MapA000
loc_42_AE14:
	LDA #$60
	STA $0762,X
	LDA #$40
	STA Objects_Timer,X
	LDA #$05
	STA Objects_Var1,X
loc_42_AE22:
	RTS
Obj_F2_Sub1_Table_06:
	LDA $1E
	CMP #$03
	BNE loc_42_AE36
	LDA #<Level_Event544
	STA FarCall_Target
	LDA #>Level_Event544
	STA FarCall_Target+1
	LDA #.bank(Level_Event544)
	JMP FarCall_MapC000
loc_42_AE36:
	LDA Objects_Timer,X
	BNE loc_42_AE4C
	LDA World_Current
	CMP #$09
	BEQ loc_42_AE4A
	LDA Music_RequestB
	ORA #$04
	STA Music_RequestB
loc_42_AE4A:
	INC Objects_Var1,X
loc_42_AE4C:
	RTS
Obj_F2_Data3:
	.byte $D1, $D7, $DD
Obj_F2_Sub5:
	LDA $0762,X
	BEQ loc_42_AE58
	DEC $0762,X
loc_42_AE58:
	JSR Object_CalcScreenPos
	LDA Objects_Frame,X
	AND #$80
	LSR A
	LSR A
	LSR A
	LSR A
	STA Temp_03
	LDY Objects_SpriteOffset,X
	LDA #$00
	STA Temp_02
	LDA Objects_ScreenX,X
	STA Temp_0A
	LDA Objects_ScreenY,X
	STA Temp_0B
	JSR Obj_F2_Sub6
	LDA #$00
	JSR Object_PickSpriteOffset
	LDA #$80
	STA Temp_02
	LDA Objects_ScreenX,X
	STA Temp_0A
	LDA Objects_ScreenY,X
	CLC
	ADC #$10
	STA Temp_0B
	JSR Obj_F2_Sub6
	LDA Objects_Frame,X
	AND #$7F
	TAY
	LDA Obj_F2_Data3,Y
	STA Temp_00
	LDA #$01
	JSR Object_PickSpriteOffset
	LDA Objects_ScreenX,X
	CLC
	ADC #$08
	STA Temp_0A
	LDA Objects_ScreenY,X
	CLC
	ADC #$1F
	STA Temp_0B
	LDA #$02
	STA Temp_01
	LDA Objects_SpriteAttr,X
	AND #$40
	BEQ loc_42_AECA
	LDA Temp_00
	CLC
	ADC #$04
	STA Temp_00
	LDA #$FE
	STA Temp_01
	LDA Temp_0A
	SEC
	SBC #$08
	STA Temp_0A
loc_42_AECA:
	LDA #$03
	STA Temp_09
loc_42_AECE:
	LDA Temp_0B
	STA Sprite_RAM,Y
	LDA Temp_00
	STA Sprite_RAM+1,Y
	CLC
	ADC Temp_01
	STA Temp_00
	LDA Objects_SpriteAttr2,X
	ORA Objects_SpriteAttr,X
	STA Sprite_RAM+2,Y
	LDA Temp_0A
	STA Sprite_RAM+3,Y
	CLC
	ADC #$08
	STA Temp_0A
	INY
	INY
	INY
	INY
	DEC Temp_09
	BNE loc_42_AECE
	LDA Objects_ScreenY,X
	CLC
	ADC #$08
	STA Objects_ScreenY,X
	RTS
Obj_F2_Sub6:
	LDA #$C1
	CLC
	ADC Temp_03
	STA Temp_00
	LDA #$02
	STA Temp_01
	LDA Objects_SpriteAttr,X
	AND #$40
	BEQ loc_42_AF1D
	LDA Temp_00
	CLC
	ADC #$06
	STA Temp_00
	LDA #$FE
	STA Temp_01
loc_42_AF1D:
	LDA #$04
	STA Temp_09
loc_42_AF21:
	LDA Temp_0B
	STA Sprite_RAM,Y
	LDA Temp_00
	STA Sprite_RAM+1,Y
	CLC
	ADC Temp_01
	STA Temp_00
	LDA $0762,X
	AND #$03
	EOR #$03
	ORA Objects_SpriteAttr,X
	ORA Temp_02
	STA Sprite_RAM+2,Y
	LDA Temp_0A
	STA Sprite_RAM+3,Y
	CLC
	ADC #$08
	STA Temp_0A
	INY
	INY
	INY
	INY
	DEC Temp_09
	BNE loc_42_AF21
	RTS
Obj_E0_Sub2:
	LDA #$25
	STA $07CC
	STA $7C5C
	LDA #$10
	STA $07CD
	STA $7C5D
	LDA #$0F
	STA $07CE
	STA $7C5E
	LDA #$02
	STA $7C23,X
	RTS
Obj_E0_Sub3:
	LDA #$87
	STA CHRBank_Regs+5
	LDA Objects_State,X
	CMP #$06
	BEQ loc_42_AF8B
	LDA Objects_Var1,X
	JSR JumpTable_Dispatch
Obj_E0_Sub3_Table:
	.word Obj_E0_Sub3_Table_00
	.word Obj_E0_Sub3_Table_01
	.word Object_WaitPhase
	.word Object_CountdownPhase
	.word Obj_E0_Sub3_Table_04
loc_42_AF8B:
	LDA #<Obj_E0_Sub1
	STA FarCall_Target
	LDA #>Obj_E0_Sub1
	STA FarCall_Target+1
	LDA #.bank(Obj_E0_Sub1)
	JSR FarCall_MapA000
	LDA #$01
	STA $05D3
	STA Objects_Var1,X
	LDA a:Objects_YHi,X
	BEQ loc_42_AFC6
	LDA a:Objects_Y,X
	AND #$F0
	CMP #$C0
	BNE loc_42_AFC6
	JSR Objects_SharedSub100
	LDA World_Current
	CMP #$09
	BEQ loc_42_AFBF
	LDA Music_RequestB
	ORA #$04
	STA Music_RequestB
loc_42_AFBF:
	LDA #$02
	STA Objects_State,X
	INC Objects_Var1,X
loc_42_AFC6:
	RTS
Obj_E0_Sub3_Table_00:
	JSR Object_CalcOffscreenH
	JSR Object_CalcOffscreenV
	JSR Object_IsOffscreen
	BNE loc_42_AFDC
	LDA #$50
	STA Music_Request
	INC $06D5
	INC Objects_Var1,X
loc_42_AFDC:
	RTS
Obj_E0_Data4:
	.byte $40, $C0
Objects_SharedData91:
	.byte $40, $00
Obj_E0_Data5:
	.byte $F0, $10
Obj_E0_Sub3_Table_01:
	LDA #<Obj_E0_Sub1
	STA FarCall_Target
	LDA #>Obj_E0_Sub1
	STA FarCall_Target+1
	LDA #.bank(Obj_E0_Sub1)
	JSR FarCall_MapA000
	LDA Objects_Frozen
	BNE loc_42_AFC6
	LDA $0762,X
	BNE loc_42_B06C
	LDA Objects_Var3,X
	BEQ loc_42_B016
	LDA #$03
	STA Objects_Frame,X
	DEC Objects_Var3,X
	BNE loc_42_B05F
	JSR Obj_E0_Sub5
	LDA Random_Bytes+1
	AND #$3F
	CLC
	ADC #$78
	STA Objects_Var6,X
loc_42_B016:
	LDA Objects_Var6,X
	BNE loc_42_B020
	LDA #$0A
	STA Objects_Var3,X
loc_42_B020:
	DEC Objects_Var6,X
	LDY Objects_Var2,X
	LDA Obj_E0_Data5,Y
	STA a:Objects_XVel,X
	JSR Objects_SharedSub97
	LDA Objects_Collision,X
	AND #$03
	BNE loc_42_B03A
	LDA Objects_Collision,X
	AND #$04
	BNE loc_42_B051
loc_42_B03A:
	LDA a:Objects_XVel,X
	EOR #$FF
	CLC
	ADC #$01
	STA a:Objects_XVel,X
	JSR Object_MoveX
	JSR Object_MoveX
	LDA Objects_Var2,X
	EOR #$01
	STA Objects_Var2,X
loc_42_B051:
	JSR Object_LandOnFloor
	LDA Objects_Frame,X
	AND #$01
	STA Objects_Frame,X
	JSR Objects_SharedSub19
loc_42_B05F:
	JSR Object_PlayerDistX
	LDA Objects_SharedData91,Y
	STA Objects_SpriteAttr,X
	JSR Obj_E0_Sub4
	RTS
loc_42_B06C:
	LDA #$02
	STA Objects_Frame,X
	LDA Frame_Counter
	ASL A
	ASL A
	ASL A
	AND #$40
	STA Objects_SpriteAttr,X
	RTS
Obj_E0_Sub4:
	LDA Objects_Var7,X
	BEQ loc_42_B09C
	DEC Objects_Var7,X
	BNE loc_42_B0A1
	LDA Objects_ScreenX,X
	AND #$80
	ASL A
	ROL A
	TAY
	LDA Obj_E0_Data4,Y
	STA Objects_Var7,X
	LDA #$B0
	STA Objects_YVel,X
	LDA #$04
	STA Objects_Var1,X
	RTS
loc_42_B09C:
	LDA #$FA
	STA Objects_Var7,X
loc_42_B0A1:
	RTS
Obj_E0_Sub5:
	JSR Object_FindFreeSlot
	LDA #$50
	STA Objects_ID,X
	LDA #$80
	STA Objects_Timer4,X
	INC Objects_Var4,X
	INC Objects_Var5,X
	LDY Object_Slot
	LDA a:Objects_Y,Y
	CLC
	ADC #$10
	STA Objects_Y,X
	LDA a:Objects_YHi,Y
	ADC #$00
	STA Objects_YHi,X
	LDA #$D0
	STA Objects_YVel,X
	LDA Objects_SpriteAttr2,X
	AND #$40
	PHP
	LDA #$10
	LDY #$0B
	PLP
	BNE loc_42_B0DA
	DEY
	LDA #$F0
loc_42_B0DA:
	STY Temp_00
	STA Objects_XVel,X
	ASL A
	LDA #$FF
	STA Temp_01
	LDY Object_Slot
	LDA #$F8
	BCC loc_42_B0ED
	LDA #$08
	INC Temp_01
loc_42_B0ED:
	CLC
	ADC a:Objects_X,Y
	STA Objects_X,X
	LDA a:Objects_XHi,Y
	ADC Temp_01
	STA Objects_XHi,X
	LDA #$03
	STA Objects_SpriteAttr2,X
	RTS
Object_WaitPhase:
	JSR Objects_SharedSub1
	BNE loc_42_B10C
	LDA #$40
	STA Objects_Var5,X
	INC Objects_Var1,X
loc_42_B10C:
	RTS
Object_CountdownPhase:
	DEC Objects_Var5,X
	BNE loc_42_B10C
	LDA World_Current
	CMP #$09
	BNE Objects_SharedSub99
	LDY #$04
loc_42_B11B:
	LDA Object_CountdownPhase_Data1,Y
	CMP Objects_ID,X
	BEQ loc_42_B126
	DEY
	BPL loc_42_B11B
loc_42_B126:
	INY
	STY Temp_00
	LDA #<Objects_SharedSub96
	STA FarCall_Target
	LDA #>Objects_SharedSub96
	STA FarCall_Target+1
	LDA #.bank(Objects_SharedSub96)
	JSR FarCall_MapA000
	JMP Object_Delete
Object_CountdownPhase_Data1:
	.byte $E0, $E4, $00, $EE, $F2
Objects_SharedSub99:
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
Objects_SharedSub100:
	LDX #$04
loc_42_B156:
	LDA Objects_State,X
	BEQ loc_42_B19C
	LDA Objects_ID,X
	CMP #$E0
	BEQ loc_42_B19C
	CMP #$E3
	BEQ loc_42_B19C
	CMP #$E4
	BEQ loc_42_B19C
	CMP #$E5
	BEQ loc_42_B19C
	CMP #$EE
	BEQ loc_42_B19C
	CMP #$E1
	BEQ loc_42_B19C
	CMP #$F5
	BEQ loc_42_B19C
	LDY #$00
	JSR Objects_SharedSub21
	LDY #$00
	JSR Objects_SharedSub22
	JSR Object_IsOffscreen
	BNE loc_42_B197
	LDA #$1F
	STA Objects_Timer,X
	LDA #$00
	STA Objects_TimerHold,X
	LDA #$08
	BNE loc_42_B199
loc_42_B197:
	LDA #$00
loc_42_B199:
	STA Objects_State,X
loc_42_B19C:
	DEX
	BPL loc_42_B156
	LDX Object_Slot
	RTS
Obj_E0_Sub3_Table_04:
	LDA #<Obj_E0_Sub1
	STA FarCall_Target
	LDA #>Obj_E0_Sub1
	STA FarCall_Target+1
	LDA #.bank(Obj_E0_Sub1)
	JSR FarCall_MapA000
	LDA Objects_Frozen
	BNE loc_42_B1F9
	LDA Objects_Var7,X
	STA Objects_XVel,X
	JSR Objects_SharedSub97
	LDA Objects_XVel,X
	BPL loc_42_B1CB
	LDA Objects_X,X
	CMP #$08
	BCS loc_42_B1D7
	LDA #$08
	STA Objects_X,X
	BNE loc_42_B1DE
loc_42_B1CB:
	LDA Objects_X,X
	CMP #$E8
	BCC loc_42_B1D7
	LDA #$E8
	STA Objects_X,X
	BNE loc_42_B1DE
loc_42_B1D7:
	LDA a:Objects_Collision,X
	AND #$03
	BEQ loc_42_B1E2
loc_42_B1DE:
	LDA #$00
	STA Objects_XVel,X
loc_42_B1E2:
	LDA a:Objects_Collision,X
	AND #$04
	BEQ loc_42_B1F9
	LDA #$01
	STA Objects_Var1,X
	LDA #$00
	STA Objects_XVel,X
	STA Objects_YVel,X
	STA Objects_Var7,X
	JSR Object_LandOnFloor
loc_42_B1F9:
	RTS
Obj_E2_Sub6:
	LDX #$00
	LDA Objects_State,X
	BNE loc_42_B228
	JSR Object_ClearVars
	LDA #$10
	STA Objects_Y,X
	LDA #$00
	STA Objects_YHi,X
	LDA #$68
	STA Objects_X,X
	LDA #$00
	STA Objects_XHi,X
	LDA #$02
	STA Objects_State,X
	LDA #$8A
	STA Objects_ID,X
	LDA #$23
	STA Objects_SpriteAttr2,X
	LDA #$10
	STA Sound_RequestSFX1
loc_42_B228:
	LDX Object_Slot
	RTS
loc_42_B22B:
	LDA #$01
	STA Objects_Var5,X
	STA Objects_Var6,X
	LDA #<Obj_E2_Sub5
	STA FarCall_Target
	LDA #>Obj_E2_Sub5
	STA FarCall_Target+1
	LDA #.bank(Obj_E2_Sub5)
	JSR FarCall_MapA000
	DEC Objects_Var7,X
	BNE loc_42_B24C
	LDA #$10
	STA Sound_RequestSFX1
	INC Objects_Var1,X
loc_42_B24C:
	RTS
Obj_E2_Sub7:
	LDA Objects_SpriteAttr,X
	AND #$7F
	STA Objects_SpriteAttr,X
	LDA Objects_State,X
	CMP #$02
	BEQ loc_42_B25F
	JMP loc_42_B443
loc_42_B25F:
	LDA Objects_Var1,X
	CMP #$07
	BEQ loc_42_B2C7
	LDA $7BF4,X
	BEQ loc_42_B26D
	DEC $7BF4,X
loc_42_B26D:
	LDA Objects_Var1,X
	CMP #$05
	BCS loc_42_B283
	LDA Objects_Timer2,X
	BEQ loc_42_B283
loc_42_B278:
	LDA #$05
	STA Objects_Var1,X
	LDA #$20
	STA Objects_Var7,X
	BNE loc_42_B22B
loc_42_B283:
	LDA #<Obj_E2_Sub5
	STA FarCall_Target
	LDA #>Obj_E2_Sub5
	STA FarCall_Target+1
	LDA #.bank(Obj_E2_Sub5)
	JSR FarCall_MapA000
	LDA Objects_Frozen
	BNE loc_42_B2E2
	LDA Objects_Var1,X
	CMP #$05
	BCS loc_42_B2C7
	JSR Objects_SharedSub98
	LDA #$00
	STA Objects_Var6,X
	LDA Objects_Var7,X
	BNE loc_42_B2AC
	LDA #$F0
	STA Objects_Var7,X
loc_42_B2AC:
	DEC Objects_Var7,X
	BNE loc_42_B2B4
	JSR Obj_E2_Sub6
loc_42_B2B4:
	CMP #$30
	BCS loc_42_B2C7
	INC Objects_Var6,X
	AND #$07
	BNE loc_42_B2C7
	JSR Obj_E2_Sub10
	LDA #$90
	STA Sound_RequestSFX
loc_42_B2C7:
	LDA Objects_Frozen
	BNE loc_42_B2E2
	LDA Objects_Var1,X
	JSR JumpTable_Dispatch
Obj_E2_Sub7_Table:
	.word Obj_E2_Sub7_Table_00
	.word loc_42_B2EC
	.word loc_42_B30C
	.word loc_42_B2EC
	.word loc_42_B30C
	.word loc_42_B22B
	.word Obj_E2_Sub7_Table_06
	.word Obj_E2_Sub7_Table_07
	.word Obj_E2_Sub7_Table_08
loc_42_B2E2:
	RTS
Obj_E2_Data2:
	.byte $F8, $08
Obj_E2_Sub7_Table_00:
	INC Objects_Var1,X
Obj_E2_Sub8:
	LDA #$78
	STA $7BF4,X
loc_42_B2EC:
	LDA #$00
	STA Objects_Var3,X
	LDA #$01
	STA a:Objects_Var2,X
	LDA $7BF4,X
	BNE loc_42_B30B
	LDA Objects_Var1,X
	LSR A
	TAY
	LDA Obj_E2_Data2,Y
	STA Objects_XVel,X
	LDA #$40
	STA $7BF4,X
	INC Objects_Var1,X
loc_42_B30B:
	RTS
loc_42_B30C:
	LDA Frame_Counter
	LSR A
	LSR A
	LSR A
	LSR A
	AND #$01
	STA Objects_Var3,X
	STA a:Objects_Var2,X
	JSR Object_MoveX
	LDA $7BF4,X
	BNE loc_42_B30B
	JSR Obj_E2_Sub8
	LDA Objects_Var1,X
	CLC
	ADC #$01
	CMP #$05
	BCC loc_42_B330
	LDA #$01
loc_42_B330:
	STA Objects_Var1,X
	RTS
Obj_E2_Data3:
	.byte $F8, $F0, $E0, $D0, $C0
Obj_E2_Data4:
	.byte $C0, $C8, $D0, $D8, $E0
Obj_E2_Sub9:
	JSR ExtraObj_FindSlot
	LDA Temp_00
	STA ExtraObj_Y,Y
	LDA Temp_01
	STA Objects_Var3+5,Y
	LDA Temp_02
	STA ExtraObj_X,Y
	LDA #$00
	STA Temp_00
	JSR Obj_E2_Sub11
	LDA #$C0
	STA ExtraObj_XVel,Y
	RTS
Obj_E2_Sub10:
	LDA Objects_Var7,X
	LSR A
	LSR A
	LSR A
	TAY
	LDA Obj_E2_Data3,Y
	STA Temp_00
	LDA Obj_E2_Data4,Y
	STA Temp_01
	JSR ExtraObj_FindSlot
	LDA Objects_Y,X
	CLC
	ADC #$10
	STA ExtraObj_Y,Y
	LDA Objects_YHi,X
	ADC #$00
	STA Objects_Var3+5,Y
	LDA Objects_X,X
	CLC
	ADC #$10
	STA ExtraObj_X,Y
Obj_E2_Sub11:
	LDA #$07
	STA ExtraObj_ID,Y
	LDA #$03
	STA ExtraObj_Var1,Y
	LDA Temp_01
	STA ExtraObj_XVel,Y
	LDA Temp_00
	STA ExtraObj_YVel,Y
	RTS
Obj_E2_Data5:
	.byte $20, $15, $0A
Obj_E2_Sub7_Table_06:
	LDA Objects_SpriteAttr2,X
	ORA #$20
	STA Objects_SpriteAttr2,X
	LDA #$10
	STA Objects_YVel,X
	JSR Object_MoveYCapped
	INC Objects_Var7,X
	LDA Objects_Var7,X
	CMP #$30
	BCC loc_42_B3CA
	LDA #$00
	LDA #$0C
	STA Objects_Var5,X
	LDY $7C23,X
	LDA Obj_E2_Data5,Y
	STA Objects_Var6,X
	INC Objects_Var1,X
loc_42_B3CA:
	RTS
Obj_E2_Sub7_Table_07:
	LDA Frame_Counter
	AND #$0F
	BNE loc_42_B426
	LDA Objects_Y,X
	CLC
	ADC #$20
	STA Temp_00
	LDA Objects_YHi,X
	ADC #$00
	STA Temp_01
	LDA Objects_Var5,X
	STA Temp_02
	JSR Obj_E2_Sub9
	LDA #$20
	STA Sound_RequestSFX1
	LDA Objects_Var5,X
	CLC
	ADC #$18
	STA Objects_Var5,X
	DEC Objects_Var6,X
	BNE loc_42_B426
	INC Objects_Var1,X
	LDA #$00
	STA Objects_Var5,X
	STA Objects_Var6,X
	STA Objects_Var3,X
	STA Objects_Var2,X
	STA $7BF4,X
	LDA #$30
	STA Objects_Var7,X
	LDY #$04
	LDA a:Objects_X,Y
	SEC
	SBC #$20
	STA Objects_X,X
	LDA a:Objects_XHi,Y
	SBC #$00
	STA Objects_XHi,X
	LDA #$10
	STA Sound_RequestSFX1
loc_42_B426:
	RTS
Obj_E2_Sub7_Table_08:
	LDA #$F0
	STA Objects_YVel,X
	JSR Object_MoveYCapped
	DEC Objects_Var7,X
	LDA Objects_Var7,X
	BNE loc_42_B442
	LDA #$00
	STA Objects_Var1,X
	LDA Objects_SpriteAttr2,X
	AND #$DF
	STA Objects_SpriteAttr2,X
loc_42_B442:
	RTS
loc_42_B443:
	LDA $7C23,X
	BEQ loc_42_B456
	DEC $7C23,X
	LDA #$02
	STA Objects_State,X
	JSR Object_LandOnFloor
	JMP loc_42_B278
loc_42_B456:
	LDA #$01
	STA Objects_Var5,X
	STA Objects_Var6,X
	LDA #<Obj_E2_Sub5
	STA FarCall_Target
	LDA #>Obj_E2_Sub5
	STA FarCall_Target+1
	LDA #.bank(Obj_E2_Sub5)
	JSR FarCall_MapA000
	LDA Objects_ScreenY,X
	CMP #$C0
	BCC loc_42_B442
	JMP Object_Delete
Obj_E1_Data17:
	.byte $10, $F0
Obj_E1_Data18:
	.byte $02, $FE
loc_42_B478:
	LDA Objects_Frozen
	BEQ loc_42_B47F
	JMP Obj_E1_Sub20
loc_42_B47F:
	LDA Objects_Var1,X
	AND #$7F
	JSR JumpTable_Dispatch
Obj_E1_Table:
	.word Obj_E1_Table_00
	.word Obj_E1_Table_01
	.word Obj_E1_Table_02
	.word Obj_E1_Table_03
	.word Obj_E1_Table_04
	.word Obj_E1_Table_05
	.word loc_42_A1AE
	.word Obj_E1_Table_07
	.word Obj_E1_Table_08
	.word Obj_E1_Table_09
	.word Obj_E1_Table_0A
Obj_E1_Table_00:
	JSR Obj_E1_Sub20
	JSR Obj_E1_Sub19
	JSR Obj_E1_Sub18
	LDA #<Object_PlayerInteract
	STA FarCall_Target
	LDA #>Object_PlayerInteract
	STA FarCall_Target+1
	LDA #$29
	JSR FarCall_MapA000
	LDA $0788,X
	BEQ loc_42_B4C5
	INC Objects_Var1,X
	LDA #$D0
	STA Player_YVel
	INC $7C23,X
loc_42_B4C0:
	LDA #$7F
	STA $0762,X
loc_42_B4C5:
	RTS
Obj_E1_Table_01:
	JSR Obj_E1_Sub20
	LDA #$FF
	STA Objects_ScreenX,X
	STA Objects_ScreenY,X
	LDA #$01
	STA Objects_Frame,X
	LDA $0762,X
	BNE loc_42_B4FF
	INC Objects_Var5,X
	LDA Objects_Var5,X
	CMP #$03
	BEQ loc_42_B500
	LDA Objects_Inverted,X
	EOR #$01
	STA Objects_Inverted,X
	STA Gravity_Inverted
	LDA #$01
	STA a:Player_InAir
	LDA #$08
	STA Sound_RequestSFX3
	LDA #$01
	STA $03D5
	INC Objects_Var1,X
loc_42_B4FF:
	RTS
loc_42_B500:
	LDA #$04
	STA Objects_Var1,X
	RTS
Obj_E1_Table_04:
	JSR Obj_E1_Sub20
	LDA Player_InAir
	BNE loc_42_B526
	LDA #$FF
	STA $7C21
	LDA #$00
	STA $0538
	LDA #$01
	STA $05D3
	JSR Obj_E1_Sub17
	LDA #$05
	STA Objects_Var1,X
	LDA #$90
	STA Objects_YVel,X
loc_42_B526:
	RTS
Obj_E1_Table_05:
	LDA #$FF
	STA $7C21
	LDA #$02
	STA Objects_Frame,X
	JSR Obj_E1_Sub6
	LDA #$01
	JSR Obj_E1_Sub8
	JSR Object_CalcOffscreenV
	JSR Object_MoveXY
	JSR Object_IsOffscreen
	BEQ loc_42_B54E
	INC Objects_Var1,X
	LDA Music_RequestB
	ORA #$04
	STA Music_RequestB
loc_42_B54E:
	RTS
Obj_E1_Data19:
	.byte $F0, $C0
Obj_E1_Data20:
	.byte $00, $00
Obj_E1_Data21:
	.byte $C0, $20
Obj_E1_Table_02:
	JSR Obj_E1_Sub20
	LDA Player_InAir
	BNE loc_42_B57A
	LDY Objects_Inverted,X
	LDA Obj_E1_Data19,Y
	STA Objects_Y,X
	LDA Obj_E1_Data20,Y
	STA Objects_YHi,X
	LDA Obj_E1_Data21,Y
	STA Objects_X,X
	LDA #$02
	STA $03D5
	LDA #$00
	STA Objects_Var1,X
	STA Objects_Frame,X
loc_42_B57A:
	RTS
Obj_E1_Table_03:
	LDA #$00
	STA Objects_Var1,X
	RTS
Obj_E1_Sub18:
	JSR Object_OffsetFromPlayerY
	LDA Temp_0F
	CLC
	ADC #$01
	EOR Objects_Inverted,X
	TAY
	LDA Objects_YVel,X
	CMP Obj_E1_Data17,Y
	BEQ loc_42_B599
	CLC
	ADC Obj_E1_Data18,Y
	STA Objects_YVel,X
loc_42_B599:
	JSR Object_MoveYCapped
	LDA Frame_Counter
	CMP #$5F
	BCS loc_42_B5AB
	LDA Frame_Counter
	AND #$1F
	BNE loc_42_B5AB
	JSR Obj_E1_Sub21
loc_42_B5AB:
	RTS
Obj_E1_Sub19:
	JSR Object_PlayerDistX
	LDA Objects_SharedData91,Y
	STA Objects_SpriteAttr,X
	RTS
Obj_E1_Sub20:
	LDA Objects_Inverted,X
	ROR A
	ROR A
	STA Temp_0C
	LDA Objects_OffscreenV,X
	STA Temp_0D
	LDA Objects_Frame,X
	ASL A
	ASL A
	ASL A
	ASL A
	STA Temp_0E
	JSR Object_FindFreeSlotRandom
	STY Temp_0F
	JSR Object_CalcOffscreenV
	JSR Object_DrawPrepare
	LDX Object_Slot
	LDA $0762,X
	AND #$03
	STA Temp_03
	LDX Temp_0F
	LDA Temp_0D
	AND #$01
	BEQ loc_42_B5EB
	LDA #$F8
	BNE loc_42_B5ED
loc_42_B5EB:
	LDA Temp_00
loc_42_B5ED:
	STA Sprite_RAM,X
	STA Sprite_RAM,Y
	STA Sprite_RAM+4,Y
	LDA Temp_0D
	AND #$01
	BEQ loc_42_B600
	LDA #$F8
	BNE loc_42_B605
loc_42_B600:
	LDA Temp_00
	CLC
	ADC #$10
loc_42_B605:
	STA Sprite_RAM+8,Y
	STA Sprite_RAM+12,Y
	STA Sprite_RAM+16,Y
	STA Sprite_RAM+20,Y
	LDA Temp_0C
	BEQ loc_42_B632
	LDA Sprite_RAM,X
	PHA
	LDA Sprite_RAM+8,Y
	STA Sprite_RAM,X
	STA Sprite_RAM,Y
	STA Sprite_RAM+4,Y
	PLA
	STA Sprite_RAM+8,Y
	STA Sprite_RAM+12,Y
	STA Sprite_RAM+16,Y
	STA Sprite_RAM+20,Y
loc_42_B632:
	LDA Temp_01
	STA Sprite_RAM+11,Y
	CLC
	ADC #$08
	STA Sprite_RAM+3,X
	STA Sprite_RAM+15,Y
	CLC
	ADC #$08
	STA Sprite_RAM+3,Y
	STA Sprite_RAM+19,Y
	CLC
	ADC #$08
	STA Sprite_RAM+7,Y
	STA Sprite_RAM+23,Y
	LDA #$A3
	CLC
	ADC Temp_0E
	STA Sprite_RAM+1,X
	LDA #$A5
	CLC
	ADC Temp_0E
	STA Sprite_RAM+1,Y
	LDA #$A7
	STA Sprite_RAM+5,Y
	LDA #$A9
	STA Sprite_RAM+9,Y
	LDA #$AB
	STA Sprite_RAM+13,Y
	LDA #$AD
	STA Sprite_RAM+17,Y
	LDA #$AF
	STA Sprite_RAM+21,Y
	LDA #$01
	ORA Temp_02
	ORA Temp_0C
	EOR Temp_03
	STA Sprite_RAM+2,X
	STA Sprite_RAM+2,Y
	LDA #$03
	ORA Temp_02
	ORA Temp_0C
	EOR Temp_03
	STA Sprite_RAM+6,Y
	STA Sprite_RAM+10,Y
	STA Sprite_RAM+14,Y
	STA Sprite_RAM+18,Y
	STA Sprite_RAM+22,Y
	LDA Temp_02
	AND #$40
	BEQ loc_42_B6D9
	LDA Sprite_RAM+1,X
	PHA
	LDA Sprite_RAM+1,Y
	STA Sprite_RAM+1,X
	PLA
	STA Sprite_RAM+1,Y
	LDA Sprite_RAM+7,Y
	SEC
	SBC #$18
	STA Sprite_RAM+7,Y
	LDA Sprite_RAM+9,Y
	PHA
	LDA Sprite_RAM+21,Y
	STA Sprite_RAM+9,Y
	PLA
	STA Sprite_RAM+21,Y
	LDA Sprite_RAM+13,Y
	PHA
	LDA Sprite_RAM+17,Y
	STA Sprite_RAM+13,Y
	PLA
	STA Sprite_RAM+17,Y
loc_42_B6D9:
	LDX Object_Slot
	RTS
Obj_E1_Data22:
	.byte $E0, $20
Obj_E1_Data23:
	.byte $10, $00, $00, $04
Obj_E1_Sub21:
	LDY Objects_Inverted,X
	LDA Obj_E1_Data23,Y
	STA Temp_00
	LDY Object_Slot
	JSR Object_FindFreeSlot
	LDA #$02
	STA Sound_RequestSFX3
	LDA #$75
	STA Objects_ID,X
	LDA a:Objects_Y,Y
	CLC
	ADC Temp_00
	STA Objects_Y,X
	LDA a:Objects_YHi,Y
	ADC #$00
	STA Objects_YHi,X
	LDA a:Objects_X,Y
	STA Objects_X,X
	LDA a:Objects_XHi,Y
	STA Objects_XHi,X
	LDA #$02
	STA Objects_SpriteAttr2,X
	JSR Object_OffsetFromPlayerX
	LDA Temp_0F
	ROL A
	ROL A
	ROL A
	TAY
	LDA Obj_E1_Data22,Y
	STA Objects_XVel,X
	LDA #$01
	STA Objects_Var1,X
	LDX Object_Slot
	RTS
Obj_E1_Table_07:
	LDA #$FF
	STA $7C21
	DEC Objects_Var5,X
	BNE loc_42_B73B
	LDA #$03
	STA $0560
loc_42_B73B:
	RTS
Obj_E1_Table_08:
	LDA #$FF
	STA $0544
	LDA #$40
	STA a:$00EF
	LDA Frame_Counter
	LSR A
	LSR A
	AND #$02
	STA Objects_Frame,X
	JSR Obj_E1_Sub6
	LDA #$01
	JSR Obj_E1_Sub8
	LDA Objects_Timer,X
	CMP #$48
	BNE loc_42_B761
	JMP loc_42_B7AE
loc_42_B761:
	LDA Objects_Timer,X
	BNE loc_42_B783
	LDA #$80
	STA Sound_RequestSFX
	LDA #$18
	STA Temp_01
	LDA #$00
	JSR Obj_E1_Sub22
	LDA #$10
	JSR Obj_E1_Sub22
	JSR Obj_E1_Sub23
	LDA #$40
	STA Objects_Timer,X
	INC Objects_Var1,X
loc_42_B783:
	RTS
Obj_E1_Sub22:
	STA Temp_00
	JSR ExtraObj_FindSlot
	LDA #$16
	STA ExtraObj_ID,Y
	LDA Objects_X,X
	SEC
	SBC #$08
	CLC
	ADC Temp_00
	STA ExtraObj_X,Y
	LDA Objects_Y,X
	CLC
	ADC Temp_01
	STA ExtraObj_Y,Y
	LDA Objects_YHi,X
	ADC #$00
	STA Objects_Var3+5,Y
	LDA #$1F
	STA ExtraObj_Var1,Y
	RTS
loc_42_B7AE:
	JSR Object_FindFreeSlot
	LDA #$F0
	STA Objects_Y,X
	LDA #$00
	STA Objects_YHi,X
	LDA #$00
	STA Objects_X,X
	LDA #$01
	STA Objects_XHi,X
	LDA #$02
	STA Objects_State,X
	LDA #$0C
	STA Objects_ID,X
	LDA #$48
	STA Objects_Var1,X
	LDX Object_Slot
	RTS
Obj_E1_Sub23:
	TXA
	TAY
	JSR Object_FindFreeSlot
	LDA a:Objects_Y,Y
	CLC
	ADC #$18
	STA Objects_Y,X
	LDA a:Objects_YHi,Y
	ADC #$00
	STA Objects_YHi,X
	LDA a:Objects_X,Y
	SEC
	SBC #$04
	STA Objects_X,X
	LDA a:Objects_XHi,Y
	SBC #$00
	STA Objects_XHi,X
	LDA #$01
	STA Objects_State,X
	LDA #$21
	STA Objects_ID,X
	LDX Object_Slot
	RTS
Obj_E1_Sub24:
	LDA Frame_Counter
	ASL A
	ASL A
	ASL A
	ASL A
	AND #$40
	STA Objects_SpriteAttr,X
	RTS
Obj_E1_Sub25:
	LDA #$01
	STA Objects_Frame,X
	JSR Obj_E1_Sub6
	LDA #$01
	JMP Obj_E1_Sub8
Obj_E1_Table_09:
	LDA #$FF
	STA $7C21
	JSR Obj_E1_Sub25
	LDA Objects_Timer,X
	CMP #$30
	BCS loc_42_B83D
	CMP #$2F
	BNE loc_42_B83A
	LDA #$04
	STA Sound_RequestSFX
	LDA #$10
	STA Objects_Timer,X
	INC Objects_Var1,X
loc_42_B83A:
	JSR Obj_E1_Sub24
loc_42_B83D:
	RTS
Obj_E1_Table_0A:
	LDA #$FF
	STA $7C21
	JSR Obj_E1_Sub25
	JSR Obj_E1_Sub24
	LDA #$C0
	STA Objects_YVel,X
	JSR Object_MoveYCapped
	LDA Objects_YHi,X
	BNE loc_42_B883
	LDX #$05
loc_42_B856:
	LDA Objects_State,X
	CMP #$02
	BNE loc_42_B878
	LDA Objects_ID,X
	CMP #$21
	BNE loc_42_B878
	LDA #$04
	STA Temp_01
	LDA #$08
	JSR Obj_E1_Sub22
	LDA #$18
	JSR Obj_E1_Sub22
	JSR Object_Delete
	JMP loc_42_B87B
loc_42_B878:
	DEX
	BPL loc_42_B856
loc_42_B87B:
	LDX Object_Slot
	JSR Obj_E1_Sub26
	JMP Object_Delete
loc_42_B883:
	RTS
Obj_E1_Sub26:
	JSR Object_FindFreeSlot
	LDA #$40
	STA Objects_Y,X
	LDA #$01
	STA Objects_YHi,X
	LDA #$00
	STA Objects_X,X
	LDA #$01
	STA Objects_XHi,X
	LDA #$01
	STA Objects_State,X
	LDA #$35
	STA Objects_ID,X
	LDX Object_Slot
	RTS
loc_42_B8A4:
	LDA Objects_X,X
	CMP Scroll_X
	LDA Objects_XHi,X
	SBC Scroll_XHi
	BEQ loc_42_B8B1
	JMP Object_Delete
loc_42_B8B1:
	LDA #$90
	STA CHRBank_Regs+4
	LDA #$F0
	STA Objects_XVel,X
	LDY Objects_Var6,X
	LDA Objects_YVel,X
	CMP Obj_E1_Data15,Y
	BNE loc_42_B8CC
	LDA Objects_Var6,X
	EOR #$01
	STA Objects_Var6,X
loc_42_B8CC:
	CLC
	ADC Obj_E1_Data16,Y
	STA Objects_YVel,X
	JSR Object_MoveX
	JSR Object_MoveYCapped
	JSR Obj_E1_Sub6
	JMP Obj_E1_Sub9
Obj_F5_Data5:
	.byte $02, $15, $30, $0F, $01, $13, $03
Obj_F5_Sub3:
	LDA #$7F
	STA $7C23,X
	INC $0470,X
	LDY #$07
loc_42_B8EF:
	LDA Obj_F5_Data5,Y
	STA $07C8,Y
	STA $7C58,Y
	DEY
	BPL loc_42_B8EF
	LDA #$0B
	STA Music_Request
	JSR Object_FindFreeSlot
	LDA #$F5
	STA Objects_ID,Y
	LDA #$FF
	STA Objects_Var1,X
	LDX Object_Slot
	LDA #$04
	STA Objects_Var1,X
loc_42_B912:
	RTS
Obj_F5_Sub4:
	LDA #<Obj_F5_Sub2
	STA FarCall_Target
	LDA #>Obj_F5_Sub2
	STA FarCall_Target+1
	LDA #.bank(Obj_F5_Sub2)
	JSR FarCall_MapA000
	LDA Objects_Frozen
	BNE loc_42_B912
	JSR Obj_F5_Sub5
	LDA Objects_Var1,X
	JSR JumpTable_Dispatch
Obj_F5_Sub4_Table:
	.word Obj_F5_Sub4_Table_00
	.word Obj_F5_Sub4_Table_01
	.word Obj_F5_Sub4_Table_02
	.word Obj_F5_Sub4_Table_03
	.word Obj_F5_Sub4_Table_04
	.word Obj_F5_Sub4_Table_05
	.word Obj_F5_Sub4_Table_06
Obj_F5_Sub5:
	LDA Objects_ScreenX,X
	CLC
	ADC #$08
	STA Objects_ScreenX,X
	JSR Object_IsOffscreen
	BNE loc_42_B9A8
	LDA $0762,X
	BNE loc_42_B9A8
	LDA #<Object_PlayerInteract
	STA FarCall_Target
	LDA #>Object_PlayerInteract
	STA FarCall_Target+1
	LDA #$29
	JSR FarCall_MapA000
	LDA $0788,X
	BEQ loc_42_B9A8
	LDA Player_YVel
	BMI loc_42_B9A8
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
	BCC loc_42_B99A
	LDA #$06
	STA Objects_Var1,X
	JSR Objects_SharedSub100
	LDA #$01
	STA $05D3
	LDA #$FF
	STA $0762,X
	STA $7C21
	LDA #$7F
	STA $7C28
	STA Objects_Timer,X
	RTS
loc_42_B99A:
	LDA #$FF
	STA $0762,X
	LDA #$00
	STA Objects_Var1,X
	LDA #$40
	STA Objects_Timer,X
loc_42_B9A8:
	RTS
Obj_F5_Data6:
	.byte $E9, $17
Obj_F5_Sub4_Table_00:
	LDA #$00
	STA Objects_Frame,X
	JSR Object_PlayerDistX
	LDA Objects_SharedData91,Y
	STA Objects_SpriteAttr,X
	LDA Objects_Var5,X
	AND #$02
	BNE loc_42_B9D4
	LDA Objects_YHi,X
	BNE loc_42_B9E6
	LDA Objects_Y,X
	CMP #$B1
	BCS loc_42_B9E6
	LDA Objects_Var5,X
	ORA #$02
	STA Objects_Var5,X
	BNE loc_42_B9E6
loc_42_B9D4:
	LDA Objects_YHi,X
	BEQ loc_42_B9E6
	LDA Objects_Y,X
	CMP #$30
	BCC loc_42_B9E6
	LDA Objects_Var5,X
	AND #$FD
	STA Objects_Var5,X
loc_42_B9E6:
	LDA Objects_Var5,X
	AND #$01
	BNE loc_42_BA01
	LDA Objects_XHi,X
	BNE loc_42_BA13
	LDA Objects_X,X
	CMP #$31
	BCS loc_42_BA13
	LDA Objects_Var5,X
	ORA #$01
	STA Objects_Var5,X
	BNE loc_42_BA13
loc_42_BA01:
	LDA Objects_XHi,X
	BEQ loc_42_BA13
	LDA Objects_X,X
	CMP #$B0
	BCC loc_42_BA13
	LDA Objects_Var5,X
	AND #$FE
	STA Objects_Var5,X
loc_42_BA13:
	LDA Objects_Var5,X
	AND #$01
	TAY
	LDA Obj_F5_Data6,Y
	STA Objects_XVel,X
	LDA Objects_Var5,X
	AND #$02
	LSR A
	TAY
	LDA Obj_F5_Data6,Y
	STA Objects_YVel,X
	JSR Object_MoveX
	JSR Object_MoveYCapped
	LDA Objects_Y,X
	AND #$3F
	CMP #$30
	BNE loc_42_BA61
	LDA Objects_Var5,X
	AND #$04
	BEQ loc_42_BA69
	LDA Random_Bytes+1
	AND #$03
	STA Temp_00
	LDA Objects_Var5,X
	AND #$FC
	ORA Temp_00
	STA Objects_Var5,X
	INC Objects_Var1,X
	LDA #$40
	STA Objects_Timer,X
	LDA Objects_X,X
	CLC
	ADC #$08
	AND #$F0
	STA Objects_X,X
	RTS
loc_42_BA61:
	LDA Objects_Var5,X
	ORA #$04
	STA Objects_Var5,X
loc_42_BA69:
	RTS
Obj_F5_Sub4_Table_01:
	LDA $0762,X
	BNE loc_42_BA7B
	LDA Random_Bytes+1
	AND #$01
	CLC
	ADC #$01
	ASL A
	STA Objects_Var1,X
	RTS
loc_42_BA7B:
	LDA #$00
	STA Objects_Var1,X
	RTS
Obj_F5_Sub4_Table_02:
	LDA #$FF
	STA Objects_Timer,X
	INC Objects_Var1,X
Obj_F5_Sub4_Table_03:
	LDA #$01
	STA Objects_Frame,X
	LDA $04E3
	CMP #$08
	BEQ loc_42_BA98
	LDA #$08
	STA $04E3
loc_42_BA98:
	LDA Objects_Timer,X
	BNE loc_42_BAA1
	LDA #$00
	STA Objects_Var1,X
loc_42_BAA1:
	STX Temp_0A
	JSR Obj_F5_Sub6
	LDA $055B
	AND #$07
	BEQ loc_42_BAD6
	JSR Object_PlayerDistX
	CPY #$01
	BEQ loc_42_BABE
	LDA Player_XVel
	SEC
	SBC #$01
	STA Player_XVel
	JMP loc_42_BAC5
loc_42_BABE:
	LDA Player_XVel
	CLC
	ADC #$01
	STA Player_XVel
loc_42_BAC5:
	JSR Object_PlayerDistY
	CPY #$01
	BEQ loc_42_BAD6
	LDA Player_YVel
	SEC
	SBC #$06
	STA Player_YVel
	JMP loc_42_BAD6
loc_42_BAD6:
	RTS
Obj_F6_Sub1:
	JSR Object_MoveX
	JSR Object_MoveYCapped
	JSR Object_DeleteIfOffscreen
	LDA #<Object_Draw
	STA FarCall_Target
	LDA #>Object_Draw
	STA FarCall_Target+1
	LDA #$29
	JSR FarCall_MapA000
	LDA Objects_Var1,X
	BNE loc_42_BB0E
	LDA Objects_Timer,X
	BEQ loc_42_BB08
	CMP #$01
	BNE loc_42_BB07
	INC Objects_Frame,X
	LDA Objects_Frame,X
	CMP #$03
	BNE loc_42_BB07
	JMP Object_Delete
loc_42_BB07:
	RTS
loc_42_BB08:
	LDA #$08
	STA Objects_Timer,X
	RTS
loc_42_BB0E:
	LDA #<Object_PlayerInteract
	STA FarCall_Target
	LDA #>Object_PlayerInteract
	STA FarCall_Target+1
	LDA #$29
	JSR FarCall_MapA000
	RTS
Obj_F5_Sub6:
	LDA Random_Bytes+1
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
	LDA Temp_03
	CMP #$80
	ROR A
	STA Temp_03
	LDA Temp_02
	ROR A
	STA Temp_02
	LDY Temp_0A
	LDA a:Objects_X,Y
	CLC
	ADC Temp_02
	STA Temp_02
	LDA a:Objects_XHi,Y
	ADC Temp_03
	STA Temp_03
	LDA a:Objects_Y,Y
	CLC
	ADC Temp_00
	STA Temp_00
	LDA a:Objects_YHi,Y
	ADC Temp_01
	STA Temp_01
	JSR Object_FindFreeSlot
	LDA #$F6
	STA Objects_ID,X
	LDA Temp_00
	STA Objects_Y,X
	LDA Temp_01
	STA Objects_YHi,X
	LDA Temp_02
	STA Objects_X,X
	LDA Temp_03
	STA Objects_XHi,X
	LDA #$14
	JSR Obj_F5_Sub7
	LDA Temp_00
	STA Objects_YVel,X
	LDA Temp_01
	STA Objects_XVel,X
	LDA #$02
	STA Objects_SpriteAttr2,X
	LDX Object_Slot
	RTS
Obj_F5_Sub7:
	STA Temp_01
	TXA
	PHA
	TYA
	PHA
	LDY Temp_0A
	JSR Obj_F5_Sub9
	STY Temp_02
	LDA Temp_0F
	BPL loc_42_BBA7
	JSR Math_Negate
loc_42_BBA7:
	STA Temp_0C
	LDY Temp_0A
	JSR Obj_F5_Sub8
	STY Temp_03
	LDA Temp_0F
	BPL loc_42_BBB7
	JSR Math_Negate
loc_42_BBB7:
	STA Temp_0D
	LDY #$00
	LDA Temp_0D
	CMP Temp_0C
	BCS loc_42_BBCA
	INY
	PHA
	LDA Temp_0C
	STA Temp_0D
	PLA
	STA Temp_0C
loc_42_BBCA:
	LDA #$00
	STA Temp_0B
	STA Temp_00
	LDX Temp_01
loc_42_BBD2:
	LDA Temp_0B
	CLC
	ADC Temp_0C
	CMP Temp_0D
	BCC loc_42_BBDF
	SBC Temp_0D
	INC Temp_00
loc_42_BBDF:
	STA Temp_0B
	DEX
	BNE loc_42_BBD2
	TYA
	BEQ loc_42_BBF1
	LDA Temp_00
	PHA
	LDA Temp_01
	STA Temp_00
	PLA
	STA Temp_01
loc_42_BBF1:
	LDA Temp_00
	LDY Temp_02
	BEQ loc_42_BBFC
	JSR Math_Negate
	STA Temp_00
loc_42_BBFC:
	LDA Temp_01
	LDY Temp_03
	BEQ loc_42_BC07
	JSR Math_Negate
	STA Temp_01
loc_42_BC07:
	PLA
	TAY
	PLA
	TAX
	RTS
Obj_F5_Sub8:
	LDA a:Objects_X,Y
	SEC
	SBC Objects_X,X
	STA Temp_0F
	LDA a:Objects_XHi,Y
	PHA
	LDY #$00
	PLA
	SBC Objects_XHi,X
	BPL loc_42_BC20
	INY
loc_42_BC20:
	RTS
Obj_F5_Sub9:
	LDA a:Objects_Y,Y
	SEC
	SBC Objects_Y,X
	STA Temp_0F
	LDA a:Objects_YHi,Y
	PHA
	LDY #$00
	PLA
	SBC Objects_YHi,X
	BPL loc_42_BC35
	INY
loc_42_BC35:
	RTS
Obj_F5_Sub4_Table_04:
	LDA #$40
	STA Objects_Timer,X
	JSR Obj_F5_Sub10
	INC Objects_Var1,X
	LDA #$01
	STA Objects_Frame,X
Obj_F5_Sub4_Table_05:
	LDA Objects_Timer,X
	BNE loc_42_BC4E
	LDA #$00
	STA Objects_Var1,X
loc_42_BC4E:
	RTS
Obj_F5_Sub10:
	LDA #<Obj_F5_Sub1
	STA FarCall_Target
	LDA #>Obj_F5_Sub1
	STA FarCall_Target+1
	LDA #.bank(Obj_F5_Sub1)
	JSR FarCall_MapA000
	JSR Object_FindFreeSlot
	LDA #$02
	STA Sound_RequestSFX3
	LDA #$F6
	STA Objects_ID,X
	LDA #$01
	STA Objects_Var1,X
	LDA Temp_00
	STA Objects_YVel,X
	LDA Temp_01
	STA Objects_XVel,X
	LDY Object_Slot
	LDA a:Objects_X,Y
	STA Objects_X,X
	LDA a:Objects_XHi,Y
	STA Objects_XHi,X
	LDA a:Objects_Y,Y
	STA Objects_Y,X
	LDA a:Objects_YHi,Y
	STA Objects_YHi,X
	LDA #$02
	STA Objects_SpriteAttr2,X
	LDA #$03
	STA Objects_Frame,X
	LDX Object_Slot
	RTS
Obj_F5_Sub4_Table_06:
	LDA $04E2
	CMP #$08
	BEQ loc_42_BCA4
	LDA #$08
	STA Sound_RequestSFX
loc_42_BCA4:
	LDA Objects_Timer,X
	BNE loc_42_BCE0
	JSR Map_CallTileUpdate
	JSR Obj_F5_Sub11
	LDA Object_LastCollision
	CMP #$01
	BNE loc_42_BCCE
	LDA $045F
	CMP Objects_SpriteAttr2
	BNE loc_42_BCCE
	LDA #$80
	STA $0787
	LDA #$00
	STA $0713
	LDA #$01
	STA a:Level_ExitRequest
	RTS
loc_42_BCCE:
	LDA #$00
	STA $0786
	LDA #<Objects_SharedSub92
	STA FarCall_Target
	LDA #>Objects_SharedSub92
	STA FarCall_Target+1
	LDA #.bank(Objects_SharedSub92)
	JMP FarCall_MapC000
loc_42_BCE0:
	RTS
Obj_F5_Sub11:
	LDA Player_Cards
	ASL A
	ASL A
	STA a:Temp_00
	LDA Player_Cards+1
	ASL A
	ORA a:Temp_00
	STA a:Temp_00
	LDA Player_Cards+2
	ORA a:Temp_00
	STA a:Temp_00
	EOR $0786
	AND #$07
	TAY
	LDA $045F
	CLC
	ADC Obj_F5_Data7,Y
	STA $045F
	LDA Object_LastCollision
	ADC #$00
	STA Object_LastCollision
	RTS
Obj_F5_Data7:
	.byte $00, $01, $01, $02, $01, $02, $02, $03
Obj_F7_Sub1:
	LDA World_Current
	JSR JumpTable_Dispatch
Obj_F7_Sub1_Table:
	.word Obj_F7_Reset
	.word loc_42_BD5E
	.word Obj_F7_Sub1_Table_02
	.word Obj_F7_Sub1_Table_03
	.word loc_42_BD5E
	.word Obj_F7_Sub1_Table_05
	.word loc_42_BD5E
	.word loc_42_BD5E
	.word $0000
	.word loc_42_BD5E
Obj_F7_Sub1_Table_05:
	LDY #$07
	LDA #$00
loc_42_BD3B:
	LDA #$38
	STA $06BC,Y
	DEY
	DEY
	BPL loc_42_BD3B
	JSR Obj_F7_Reset
	LDA #$05
	STA Objects_Var2,X
	RTS
Obj_F7_Reset:
	LDA #$FF
	STA $7B4C
	STA $7B4D
	STA $7B4E
	STA $7B4F
	LDA #$03
	STA Objects_Var2,X
loc_42_BD5E:
	RTS
Obj_F7_Sub1_Table_03:
	JSR Obj_F7_Reset
	LDA #$09
	STA Objects_Var2,X
	LDA #$7F
	STA Objects_Var6,X
	STA Objects_Timer2,X
	RTS
Obj_F7_Sub1_Table_02:
	LDA #$01
	STA Objects_XHi,X
	LDA #$D0
	STA Objects_X,X
	RTS
Obj_F7_Sub2:
	LDA World_Current
	JSR JumpTable_Dispatch
Obj_F7_Sub2_Table:
	.word Obj_F7_Sub2_Table_00
	.word loc_42_BFA9
	.word Obj_F7_Sub2_Table_02
	.word Obj_F7_Sub2_Table_03
	.word loc_42_BFA9
	.word Obj_F7_Sub2_Table_05
	.word loc_42_BFA9
	.word loc_42_BFA9
	.word $0000
	.word Obj_F7_Sub2_Table_09
Obj_F7_Data1:
	.byte $E7, $E9, $95, $71, $D7, $D9, $D5, $71, $DB, $DD, $D5, $71
Obj_F7_Data2:
	.byte $00, $00, $00, $04, $00, $08, $00, $00
Obj_F7_Data3:
	.byte $00, $00, $00, $40, $00, $40, $00, $00
Obj_F7_Data4:
	.byte $01, $01, $01, $02, $01, $01, $01, $01
Obj_F7_Sub2_Table_03:
	JSR Obj_F7_Sub5
	LDA #$FD
	STA CHRBank_Regs+5
	LDA Objects_Var3,X
	BEQ loc_42_BDF1
	LDA #$00
	STA Objects_Var3,X
	JSR Objects_SharedSub100
	LDA #$02
	STA Objects_State,X
	LDA #$81
	STA Player_YVel
	STA Player_InAir
	LDA Player_Y
	SEC
	SBC #$08
	STA Player_Y
	LDA Player_YHi
	SBC #$00
	STA Player_YHi
	LDA #$00
	STA $056D
	LDA #$10
	STA Objects_Var1,X
	LDA #$08
	STA Sound_RequestSFX3
loc_42_BDF1:
	LDA Objects_Timer2,X
	BNE loc_42_BDF9
	JSR Obj_F7_Sub3
loc_42_BDF9:
	LDA Objects_Var1,X
	BEQ loc_42_BE27
	DEC Objects_Var1,X
	LDA Objects_Var1,X
	ASL A
	ASL A
	ASL A
	ASL A
	STA $0521
	LDA #$00
	STA $0520
	LDY #$40
	LDA Objects_Var1,X
	SEC
	SBC #$04
	CMP #$08
	BCS loc_42_BE1A
	LDY #$A0
loc_42_BE1A:
	STY $0523
	LDA #$00
	STA $0522
	LDA #$08
	STA Block_ChangeType
loc_42_BE27:
	RTS
Obj_F7_Data5:
	.byte $08, $E8
Obj_F7_Data6:
	.byte $40, $00
Obj_F7_Data7:
	.byte $08, $F8
Obj_F7_Sub3:
	LDA Random_Bytes+1
	AND #$01
	STA Objects_Var5,X
	TAY
	JSR Object_FindFreeSlot
	LDA #$10
	STA Sound_RequestSFX1
	LDA #$2B
	STA Objects_ID,X
	LDA Obj_F7_Data5,Y
	STA Objects_X,X
	LDA #$00
	STA Objects_XHi,X
	LDA Random_Bytes+2
	AND #$01
	TAY
	LDA Obj_F7_Data6,Y
	STA Objects_SpriteAttr,X
	LDA #$22
	STA Objects_SpriteAttr2,X
	LDA #$0C
	STA Objects_Y,X
	LDA #$00
	STA Objects_YHi,X
	LDA #$02
	STA Objects_State,X
	LDA Obj_F7_Data7,Y
	STA Objects_XVel,X
	LDX Object_Slot
	LDA Objects_Var6,X
	CMP #$40
	BCC loc_42_BE7F
	SEC
	SBC #$10
	STA Objects_Var6,X
loc_42_BE7F:
	STA Objects_Timer2,X
	RTS
Obj_F7_Sub4:
	LDY $056D
	BEQ loc_42_BE8F
	DEY
	TXA
	CMP Objects_Var7,Y
	BEQ loc_42_BEAD
loc_42_BE8F:
	LDA Objects_TimerHold,X
	CMP #$FF
	BEQ loc_42_BEAD
	LDA Objects_ID,X
	CMP #$8D
	BNE loc_42_BEA2
	LDA Objects_Var7,X
	BEQ loc_42_BEAF
loc_42_BEA2:
	LDA Objects_State,X
	CMP #$07
	BEQ loc_42_BEAD
	CMP #$06
	BNE loc_42_BEAF
loc_42_BEAD:
	SEC
	RTS
loc_42_BEAF:
	CLC
	RTS
Obj_F7_Sub2_Table_00:
	LDA #$FD
	STA CHRBank_Regs+4
Obj_F7_Sub5:
	LDA Objects_Var2,X
	BEQ loc_42_BF12
	LDY #$03
loc_42_BEBC:
	LDX $7B4C,Y
	BMI loc_42_BECF
	TYA
	PHA
	JSR Obj_F7_Sub4
	PLA
	TAY
	BCS loc_42_BECF
	LDA #$FF
	STA $7B4C,Y
loc_42_BECF:
	DEY
	BPL loc_42_BEBC
	LDX #$04
loc_42_BED4:
	JSR Obj_F7_Sub4
	BCC loc_42_BF0D
	LDY #$03
	TXA
loc_42_BEDC:
	CMP $7B4C,Y
	BEQ loc_42_BF0D
	DEY
	BPL loc_42_BEDC
	LDY #$03
loc_42_BEE6:
	LDA $7B4C,Y
	BPL loc_42_BF0A
	TXA
	STA $7B4C,Y
	LDY Object_Slot
	LDA a:Objects_Var2,Y
	SEC
	SBC #$01
	STA a:Objects_Var2,Y
	BNE loc_42_BF0D
	LDX Object_Slot
	LDA #$01
	STA Objects_Var3,X
	LDA #$00
	STA $055C
	BEQ loc_42_BF12
loc_42_BF0A:
	DEY
	BPL loc_42_BEE6
loc_42_BF0D:
	DEX
	BPL loc_42_BED4
	BMI loc_42_BF15
loc_42_BF12:
	JSR Obj_F7_Sub6
loc_42_BF15:
	LDY World_Current
	LDA Obj_F7_Data3,Y
	STA Temp_02
	LDA Obj_F7_Data4,Y
	STA Temp_03
	LDX Object_Slot
	LDA Objects_Var2,X
	STA Temp_01
	LDY Objects_SpriteOffset,X
	LDX #$00
	LDX World_Current
	LDA Obj_F7_Data2,X
	TAX
	LDA #$70
	STA Temp_00
loc_42_BF38:
	LDA #$08
	STA Sprite_RAM,Y
	LDA Obj_F7_Data1,X
	CMP #$71
	BNE loc_42_BF4D
	LDA Temp_01
	ASL A
	CLC
	ADC #$81
	CLC
	ADC Temp_02
loc_42_BF4D:
	STA Sprite_RAM+1,Y
	LDA Temp_03
	STA Sprite_RAM+2,Y
	LDA Temp_00
	STA Sprite_RAM+3,Y
	LDA Temp_00
	CLC
	ADC #$08
	STA Temp_00
	INY
	INY
	INY
	INY
	INX
	TXA
	AND #$03
	BNE loc_42_BF38
	LDX Object_Slot
	RTS
Obj_F7_Sub6:
	LDA Objects_Timer,X
	BEQ loc_42_BF85
	CMP #$01
	BNE loc_42_BF84
	JSR Object_ClearVars
	LDA #$52
	STA Objects_ID,X
	LDA #$01
	STA Objects_State,X
loc_42_BF84:
	RTS
loc_42_BF85:
	LDA #$80
	STA Objects_Timer,X
	RTS
Obj_F7_Sub2_Table_02:
	LDA #$04
	STA Player_HurtTimer
Obj_F7_Sub2_Table_09:
	LDY #$04
loc_42_BF92:
	LDA Objects_ID,Y
	CMP #$F3
	BNE loc_42_BFA6
	LDA a:Objects_Var1,Y
	BNE loc_42_BFA6
	LDA Random_Bytes+1,Y
	AND #$3F
	STA Objects_Timer,Y
loc_42_BFA6:
	DEY
	BPL loc_42_BF92
loc_42_BFA9:
	LDY #$04
loc_42_BFAB:
	CPY Object_Slot
	BEQ loc_42_BFB6
	LDA Objects_State,Y
	CMP #$02
	BEQ loc_42_BF84
loc_42_BFB6:
	DEY
	BPL loc_42_BFAB
	LDA #$00
	STA Player_HurtTimer
	JMP Obj_F7_Sub6
Obj_F7_Sub2_Table_05:
	JSR Obj_F7_Sub5
	LDA #$FD
	STA CHRBank_Regs+5
	LDA Objects_Var3,X
	BEQ loc_42_BFE5
	LDA #$00
	STA Objects_Var3,X
	JSR Objects_SharedSub100
	LDA #$02
	STA Objects_State,X
	LDY #$07
	LDA #$00
loc_42_BFDF:
	STA $79B0,Y
	DEY
	BPL loc_42_BFDF
loc_42_BFE5:
	RTS
	.res 26, $FF
