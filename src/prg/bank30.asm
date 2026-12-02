; Bank 30 ($1E), mapped at $C000-$DFFF
; ROM file offset $3C010

.segment "PRG30"

Object_Run_Sub8:
	LDA Player_Power
	CMP #$04
	BEQ loc_30_C00C
	LDA #$00
	STA Objects_TimerHold,X
	RTS
loc_30_C00C:
	LDY Object_GroupIndex
	LDA ObjGroup_Attr4,Y
	AND #$10
	BEQ loc_30_C026
	LDA #$00
	STA Objects_TimerHold,X
	LDA #$1F
	STA Objects_Timer,X
	LDA #$08
	STA Objects_State,X
loc_30_C025:
	RTS
loc_30_C026:
	LDA Objects_State,X
	CMP #$06
	BNE loc_30_C030
	JMP loc_30_C0B5
loc_30_C030:
	LDA Objects_Frozen
	PHA
	INC Objects_Frozen
	LDA #<Object_Run_Sub1
	STA FarCall_Target
	LDA #>Object_Run_Sub1
	STA FarCall_Target+1
	LDA #.bank(Object_Run_Sub1)
	JSR FarCall_MapC000
	PLA
	STA Objects_Frozen
	LDA Objects_TimerHold,X
	BEQ loc_30_C025
	CMP #$FF
	BEQ loc_30_C080
	DEC Objects_TimerHold,X
	CMP #$30
	BCS loc_30_C059
	AND #$02
	BNE loc_30_C070
loc_30_C059:
	LDY Objects_SpriteOffset,X
	LDA #$06
	STA Temp_00
loc_30_C060:
	LDA Sprite_RAM+2,Y
	AND #$FC
	STA Sprite_RAM+2,Y
	INY
	INY
	INY
	INY
	DEC Temp_00
	BNE loc_30_C060
loc_30_C070:
	JSR Object_Run_Sub9
	LDA #<Object_DeleteIfOffscreen
	STA FarCall_Target
	LDA #>Object_DeleteIfOffscreen
	STA FarCall_Target+1
	LDA #.bank(Object_DeleteIfOffscreen)
	JMP FarCall_MapC000
loc_30_C080:
	LDA #<Object_Run_Sub4
	STA FarCall_Target
	LDA #>Object_Run_Sub4
	STA FarCall_Target+1
	LDA #.bank(Object_Run_Sub4)
	JSR FarCall_MapC000
	LDA #<Object_Run_Sub3
	STA FarCall_Target
	LDA #>Object_Run_Sub3
	STA FarCall_Target+1
	LDA #.bank(Object_Run_Sub3)
	JSR FarCall_MapC000
	LDA a:Objects_Collision,X
	AND #$04
	BEQ loc_30_C0AE
	LDA #<Object_LandOnFloor
	STA FarCall_Target
	LDA #>Object_LandOnFloor
	STA FarCall_Target+1
	LDA #.bank(Object_LandOnFloor)
	JSR FarCall_MapC000
loc_30_C0AE:
	LDA a:Objects_Collision,X
	AND #$03
	BEQ loc_30_C0C4
loc_30_C0B5:
	LDA #$02
	STA Objects_State,X
	LDA #$60
	STA Objects_ID,X
	LDA #$00
	STA Objects_TimerHold,X
loc_30_C0C4:
	JMP loc_30_C059
ObjectRAM_ShiftPrevB:
	LDA $041A
	STA $041B
	LDA $041D
	STA $041E
	LDA $0429
	STA $042A
	LDA $0420
	STA $0421
	LDA $0423
	STA $0424
	LDA $0426
	STA $0427
	LDA $042C
	STA $042D
loc_30_C0F1:
	RTS
Object_Run_Sub9:
	LDA #<Object_HitTestPlayer1
	STA FarCall_Target
	LDA #>Object_HitTestPlayer1
	STA FarCall_Target+1
	LDA #.bank(Object_HitTestPlayer1)
	JSR FarCall_MapC000
	BCC loc_30_C0F1
	LDA Player_ScreenY
	CLC
	ADC #$18
	CMP Objects_ScreenY,X
	BCS loc_30_C113
	LDA Player_YVel
	BMI loc_30_C112
	JSR Object_Run_Sub10
	SEC
loc_30_C112:
	RTS
loc_30_C113:
	LDA #$F8
	LDY Player_Power
	BEQ loc_30_C11E
	LDY $0565
	BEQ loc_30_C120
loc_30_C11E:
	LDA #$08
loc_30_C120:
	CLC
	ADC Player_ScreenY
	CLC
	ADC #$08
	CMP Objects_ScreenY,X
	BCC loc_30_C134
	LDA Player_YVel
	BPL loc_30_C132
	LDA #$10
	STA Player_YVel
loc_30_C132:
	CLC
	RTS
loc_30_C134:
	LDA #<Object_PlayerDistX
	STA FarCall_Target
	LDA #>Object_PlayerDistX
	STA FarCall_Target+1
	LDA #.bank(Object_PlayerDistX)
	JSR FarCall_MapC000
	INY
	LDA Pad_HeldNow
	AND #$03
	STA Temp_00
	CPY Temp_00
	CLC
	BNE loc_30_C153
	LDA Object_Run_Data9,Y
	STA Player_XVel
	RTS
loc_30_C153:
	LDA #$00
	STA Player_XVel
	LDY Object_GroupIndex
	LDA ObjGroup_Attr4,Y
	AND #$20
	BNE loc_30_C1A2
	LDA Objects_TimerHold,X
	CMP #$FF
	BEQ loc_30_C1A2
	LDA Sound_RequestSFX1
	ORA #$08
	STA Sound_RequestSFX1
	LDA #$FF
	STA Objects_TimerHold,X
	LDA #$0C
	STA $0545
	LDA #<Object_PlayerDistX
	STA FarCall_Target
	LDA #>Object_PlayerDistX
	STA FarCall_Target+1
	LDA #.bank(Object_PlayerDistX)
	JSR FarCall_MapC000
	LDA Object_Run_Data7,Y
	STA $EF
	LDA Object_Run_Data8,Y
	STA Objects_XVel,X
	EOR Player_XVel
	BMI loc_30_C1A2
	LDA Player_XVel
	STA Temp_00
	ASL Temp_00
	ROR A
	CLC
	ADC Object_Run_Data8,Y
	STA Objects_XVel,X
loc_30_C1A2:
	RTS
Object_Run_Data7:
	.byte $00, $40
Object_Run_Data8:
	.byte $D0
Object_Run_Data9:
	.byte $30, $04, $FC
Object_Run_Sub10:
	LDA #$1C
	STA Temp_00
	LDA Objects_ID,X
	CMP #$EC
	BNE loc_30_C1BC
	LDA Temp_00
	CLC
	ADC Objects_Var5,X
	STA Temp_00
loc_30_C1BC:
	LDA Objects_Y,X
	SEC
	SBC Temp_00
	STA Player_Y
	LDA Objects_YHi,X
	SBC #$00
	STA Player_YHi
	LDY #$00
	STY Player_InAir
	LDA Objects_TimerHold,X
	CMP #$FF
	BNE loc_30_C1E4
	LDA $0746
	BPL loc_30_C1DA
	DEY
loc_30_C1DA:
	CLC
	ADC Player_X
	STA Player_X
	TYA
	ADC Player_XHi
	STA Player_XHi
loc_30_C1E4:
	RTS
Player_DetectTiles_Sub1:
	LDA $0559
	BNE loc_30_C224
	LDA Temp_0F
	STA $04A5
	LDA Temp_0E
	STA $04A4
	LDA Temp_0D
	CLC
	ADC #$10
	CLC
	ADC Scroll_Y
	STA $04A3
	LDA Temp_0C
	STA $04A2
	LDA #<Object_ProbeTile
	STA FarCall_Target
	LDA #>Object_ProbeTile
	STA FarCall_Target+1
	LDA #.bank(Object_ProbeTile)
	JSR FarCall_MapC000
	LDA $E5
	PHA
	ASL A
	ROL A
	ROL A
	AND #$03
	TAY
	PLA
	CMP $7CE3,Y
	BCC loc_30_C223
	DEC Object_LastCollision
loc_30_C223:
	RTS
loc_30_C224:
	INC $0558
	LDA Temp_0F
	STA $04A5
	LDA Temp_0E
	STA $04A4
	LDA Temp_0D
	CLC
	ADC #$10
	CLC
	ADC Scroll_Y
	STA $04A3
	LDA Temp_0C
	STA $04A2
	LDA #<Object_ProbeTile
	STA FarCall_Target
	LDA #>Object_ProbeTile
	STA FarCall_Target+1
	LDA #.bank(Object_ProbeTile)
	JSR FarCall_MapC000
	TXA
	PHA
	TYA
	PHA
	LDA $E6
	PHA
	LDA #$00
	STA Temp_00
	LDA #$FF
	STA $E6
	LDA a:$00E5
	STA Temp_01
	LDA #<Player_SharedSub4
	STA FarCall_Target
	LDA #>Player_SharedSub4
	STA FarCall_Target+1
	LDA #$00
	JSR FarCall_MapC000
	LDA $E6
	CMP #$01
	BMI loc_30_C27D
	LDA a:Player_InAir
	BNE loc_30_C27D
	DEC $0558
loc_30_C27D:
	PLA
	STA $E6
	PLA
	TAY
	PLA
	TAX
	RTS
Spawn_CheckRow_Sub1:
	LDA $0559
	BNE loc_30_C2E1
	LDA $799C
	CMP #$04
	BNE loc_30_C2E1
	TYA
	AND #$02
	BNE loc_30_C2E1
	LDA $E5
	PHA
	TYA
	PHA
	LDA $04A3
	PHA
	LDA #$A0
	CLC
	ADC Scroll_Y
	STA $04A3
	LDA $04A2
	PHA
	LDA #$00
	ADC #$00
	STA $04A2
	LDA #<Object_ProbeTile
	STA FarCall_Target
	LDA #>Object_ProbeTile
	STA FarCall_Target+1
	LDA #.bank(Object_ProbeTile)
	JSR FarCall_MapC000
	LDA $E5
	ASL A
	ROL A
	ROL A
	AND #$03
	TAY
	LDA $E5
	CMP $7CE3,Y
	BCC loc_30_C2D4
	LDA Objects_Collision,X
	AND #$7F
	STA Objects_Collision,X
loc_30_C2D4:
	PLA
	STA $04A2
	PLA
	STA $04A3
	PLA
	TAY
	PLA
	STA $E5
loc_30_C2E1:
	RTS
Objects_SharedSub90:
	LDY #$01
	LDA $05CE
	ORA $05CF
	BNE loc_30_C2ED
	INY
loc_30_C2ED:
	ORA $05D0
	BEQ loc_30_C311
	TYA
	TAX
	LDA Objects_SharedSub90_Data1,X
	STA $0681
loc_30_C2FA:
	DEC $05CE,X
	BPL loc_30_C307
	LDA #$09
	STA $05CE,X
	DEX
	BPL loc_30_C2FA
loc_30_C307:
	LDX Object_Slot
	LDA Sound_RequestSFX
	ORA #$10
	STA Sound_RequestSFX
loc_30_C311:
	RTS
Objects_SharedSub91:
	LDY Player_Current
	LDA Player_Offset10,Y
	TAY
	LDA #$FF
	STA $795C,Y
	RTS
Objects_SharedSub92:
	JSR Objects_SharedSub91
	LDA #$00
	STA $0713
	STA $05DD
	LDA #$01
	STA a:Level_ExitRequest
	LDA $0786
	BNE loc_30_C337
	INC $073A
loc_30_C337:
	RTS
Player_Update_Data45:
Player_Update_Data46 = * + 1
	.word loc_30_C36B
	.word Player_Update_Data46_00
	.word Player_Update_Data46_01
	.word Player_Update_Data46_02
	.word Player_Update_Data46_03
	.word Player_Update_Data46_04
	.word Player_Update_Sub42_Sub1
	.word Player_Update_Sub42_Sub2
Player_Update_Sub35:
	LDA $0538
	ASL A
	TAY
	LDA Player_Update_Data45,Y
	STA Temp_00
	LDA Player_Update_Data46,Y
	STA Temp_01
	LDA #$00
	STA $0538
	JMP (Temp_00)
Player_Update_Data46_00:
	LDY Player_Power
	LDA ObjGroup_Init,Y
	AND #$02
	BNE loc_30_C36B
	INC $0538
loc_30_C36B:
	RTS
Player_Update_Data46_01:
	LDA #$83
	LDY #$01
	JMP loc_30_C5EA
Player_Update_Data46_02:
	LDA #$82
	LDY #$02
	JMP loc_30_C5EA
Player_Update_Data46_03:
	LDA #$80
	LDY #$03
	JMP loc_30_C5EA
Player_Update_Data46_04:
	LDA #$81
	LDY #$04
	JMP loc_30_C5EA
Player_Update_Sub42_Sub1:
	LDA #$01
	STA $0548
	STA $03D8
	LSR A
	STA Scroll_Y
	RTS
Player_Update_Sub42_Sub2:
	LDA #$04
	STA $0548
	LDA #$40
	STA $EF
	STA Player_InAir
	LDA #$90
	STA Player_YVel
	STA Player_X
	LDA Scroll_Y
	CLC
	ADC #$80
	STA Player_Y
	LDA #$00
	ADC #$00
	STA Player_YHi
	RTS
Player_Update_Sub36:
	LDY #$01
	LDA Level_Tileset
	CMP #$03
	BEQ loc_30_C3CD
	CMP #$0E
	BEQ loc_30_C3CD
	CMP #$05
	BNE loc_30_C3CB
	LDA $7CEB
	CMP #$02
	BEQ loc_30_C3CD
loc_30_C3CB:
	LDY #$00
loc_30_C3CD:
	STY $0559
	RTS
	.byte $00
Player_Update_Data47:
	.byte $16
Player_Update_Data48:
	.byte $36
Player_Update_Data49:
	.byte $0F, $00, $2A, $36, $0F, $00, $27, $36, $16, $00, $17, $36, $0F, $00, $21, $31
	.byte $02, $00, $20, $36, $0F, $00, $30, $27, $0F, $00, $16, $36, $0F
Player_Update_Sub37:
	LDY #$07
	LDA $0570
	BNE loc_30_C40B
	LDA Player_Power
	TAY
	CMP #$02
	BPL loc_30_C40B
	LDX Player_Current
	LDY Player_Character,X
	CPY #$02
	BCC loc_30_C40B
	LDY #$07
loc_30_C40B:
	LDX PPU_BufferLen
	TXA
	CLC
	ADC #$06
	STA PPU_BufferLen
	LDA #$3F
	STA PPU_Buffer,X
Objects_SharedSub90_Data1:
	LDA #$11
	STA PPU_Buffer+1,X
	LDA #$03
	STA PPU_Buffer+2,X
	LDA #$00
	STA PPU_Buffer+6,X
	TYA
	ASL A
	ASL A
	TAY
	LDA Player_Update_Data47,Y
	STA PPU_Buffer+3,X
	STA $07C4
	LDA Player_Update_Data48,Y
	STA PPU_Buffer+4,X
	STA $07C5
	LDA Player_Update_Data49,Y
	STA PPU_Buffer+5,X
	STA $07C6
	RTS
Player_Update_Sub38:
	LDA Player_ScreenY
	CMP #$B8
	BCS loc_30_C4A8
	LDA $79E0
	BNE loc_30_C490
	STA Temp_00
	LDA Player_Power
	BEQ loc_30_C45F
	LDA $0565
	BEQ loc_30_C463
loc_30_C45F:
	LDA #$0A
	STA Temp_00
loc_30_C463:
	LDA #$01
	STA $040E
	LSR A
	STA $0417
	LDA $05DC
	BEQ loc_30_C47E
	LDA Player_ScreenY
	CMP #$88
	BCC loc_30_C47E
	LDA #$93
	STA $0417
	BNE loc_30_C488
loc_30_C47E:
	LDA Player_Y
	CLC
	ADC Temp_00
	AND #$F0
	CLC
	ADC #$02
loc_30_C488:
	STA $0411
	LDA Player_X
	STA $0414
loc_30_C490:
	LDA Player_YVel
	BMI loc_30_C4A8
	LDA #$00
	STA Player_YVel
	LDY Player_InAir
	BEQ loc_30_C49E
	STA Player_XVel
loc_30_C49E:
	LDY #$02
loc_30_C4A0:
	LDA $04A6,Y
	BEQ loc_30_C4AF
loc_30_C4A5:
	DEY
	BPL loc_30_C4A0
loc_30_C4A8:
	RTS
Player_Update_Data50:
	.byte $10, $16, $13
Player_Update_Data51:
	.byte $00, $04, $0B
loc_30_C4AF:
	LDA Random_Bytes+1,Y
	ORA #$10
	STA $04A6,Y
	LDA Player_Y
	ADC Player_Update_Data50,Y
	STA $04AC,Y
	LDA Player_YHi
	ADC #$00
	STA $04A9,Y
	LDA Player_X
	ADC Player_Update_Data51,Y
	STA $04B2,Y
	LDA Player_XHi
	ADC #$00
	STA $04AF,Y
	JMP loc_30_C4A5
Player_Update_Data52:
	.byte $10
Player_Update_Data53:
	.byte $00, $00, $00, $00, $20, $00, $F0
Player_Update_Sub39:
	LDA Gravity_Inverted
	BEQ loc_30_C4EE
	TXA
	AND #$02
	BEQ loc_30_C4EE
	TXA
	EOR #$01
	TAX
loc_30_C4EE:
	STX Player_PipeState
	LDA Sound_RequestSFX1
	ORA #$10
	STA Sound_RequestSFX1
	LDA #$04
	CPY #$03
	BEQ loc_30_C519
	LDA #$05
	CPY #$02
	BEQ loc_30_C519
	LDA #$02
	CPY #$00
	BEQ loc_30_C519
	LDA #$01
	LDY $0375
	BNE loc_30_C517
	LDY $06D5
	BEQ loc_30_C519
loc_30_C517:
	LDA #$03
loc_30_C519:
	ASL A
	ASL A
	ORA Player_PipeState
	STA Player_PipeState
	LDA #$3C
	LDY $056D
	BEQ loc_30_C52A
	LDA #$01
loc_30_C52A:
	STA $0500
	TXA
	ASL A
	TAX
	LDA Player_X
	CLC
	ADC Player_Update_Data52,X
	CPX #$04
	BPL loc_30_C53C
	AND #$F0
loc_30_C53C:
	STA Slope_Ptr
	LDA Gravity_Inverted
	BEQ loc_30_C553
	LDA Player_Y
	CPX #$04
	BNE loc_30_C55D
	LDY Player_Power
	BNE loc_30_C55D
	CLC
	ADC #$10
	JMP loc_30_C561
loc_30_C553:
	LDA Player_Y
	CPX #$06
	BNE loc_30_C55D
	LDY Player_Power
	BEQ loc_30_C561
loc_30_C55D:
	CLC
	ADC Player_Update_Data53,X
loc_30_C561:
	AND #$F0
	CPX #$04
	BMI loc_30_C56A
	SEC
	SBC #$01
loc_30_C56A:
	STA Slope_Ptr+1
	RTS
Player_Update_Data54:
	.byte $18, $70, $D8, $80
Player_Update_Sub40:
	LDA #$00
	STA $0557
	LDA #$28
	STA Player_SpriteOffset
	LDX Player_Current
	LDA Player_SavedPower,X
	STA Player_Power
	JSR Player_Update_Sub37
	LDA #$40
	STA $EF
	LDY $03D7
	BMI loc_30_C5A5
	LDA Player_Update_Data54,Y
	STA Player_X
	LDA $0538
	CMP #$04
	BEQ loc_30_C5A5
	CMP #$05
	BNE loc_30_C5A5
	LDA Player_X
	AND #$F0
	STA Player_X
loc_30_C5A5:
	LDA Player_X
	STA $EB
	JSR Player_Update_Sub35
	LDA $03DA
	CMP #$08
	BNE loc_30_C5BD
	LDA #$7F
	STA $03C6
	LDA #$FF
	STA $0564
loc_30_C5BD:
	JSR Player_Update_Sub36
Player_Update_Sub41:
	LDA Level_IsVertical
	BEQ loc_30_C5DF
	LDY Player_YHi
	LDA Player_Update_Data62,Y
	STA $0535
	LDA Player_Update_Data63,Y
	STA Camera_Y
	LDA Player_Y
	LDY Player_YHi
	JSR Player_Update_Sub46
	STY Player_YHi
	STA Player_Y
	RTS
loc_30_C5DF:
	LDA Scroll_Y
	STA Camera_Y
	LDA $13
	STA $0535
	RTS
loc_30_C5EA:
	STA Player_PipeState
	STY $0373
	JMP Player_Event567
Player_Update_Sub42:
	JSR Player_Update_Sub35
	LDA #$00
	STA $0555
	STA $0576
	STA $05DC
	STA $055F
	STA $0557
	JSR Player_Update_Sub37
	JSR Player_Update_Sub41
	JSR Player_Update_Sub36
	LDA $0548
	BEQ loc_30_C61F
	LDA #$00
	STA Player_XVel
	STA $0538
	JSR Player_Update_Sub42_Sub2
loc_30_C61F:
	LDA $0538
	CMP #$06
	BNE loc_30_C629
	JSR Player_Update_Sub42_Sub1
loc_30_C629:
	JSR Player_Event567
	RTS
Objects_Update_Sub15:
	LDA $056D
	BEQ loc_30_C660
	LDX #$04
loc_30_C634:
	LDA Objects_State,X
	BEQ loc_30_C63C
	DEX
	BNE loc_30_C634
loc_30_C63C:
	LDA #<Object_ClearVars
	STA FarCall_Target
	LDA #>Object_ClearVars
	STA FarCall_Target+1
	LDA #.bank(Object_ClearVars)
	JSR FarCall_MapC000
	LDA #$E6
	STA Objects_ID,X
	LDA #$02
	STA Objects_State,X
	LDA #$02
	STA Objects_Var2,X
	LDA #$FF
	STA Objects_Var7,X
	INX
	STX $056D
loc_30_C660:
	RTS
Player_Update_Sub43:
	LDY #$00
	STY Temp_00
	LDA $053B
	BNE loc_30_C6C2
	LDA $0602
	CMP #$4D
	BEQ loc_30_C69E
	CMP #$4E
	BEQ loc_30_C69E
	INC Temp_00
	LDA $0601
	CMP #$4F
	BEQ loc_30_C69E
	CMP #$50
	BEQ loc_30_C69E
	LDA Player_InAir
	BNE loc_30_C696
	LDA $0603
	CMP #$4F
	BEQ loc_30_C69D
	DEC Temp_00
	LDA $0603
	CMP #$4D
	BEQ loc_30_C69D
loc_30_C696:
	LDA #$01
	RTS
Player_Update_Data55:
	.byte $04, $FF
Player_Update_Data56:
	.byte $00, $FF
loc_30_C69D:
	INY
loc_30_C69E:
	LDA Player_Y
	CLC
	ADC Player_Update_Data55,Y
	STA Player_Y
	LDA Player_YHi
	ADC Player_Update_Data56,Y
	STA Player_YHi
	LDA Player_X
	STA $053A
	ASL Temp_00
	LDA #$80
	ORA Temp_00
	STA $053B
	JMP loc_30_C727
Player_Update_Data57:
	.byte $4D
Player_Update_Data58:
	.byte $4E, $4F, $50
loc_30_C6C2:
	LDY #$00
	JSR Player_Update_Sub19
	BCS loc_30_C71F
	LDA $0602
	CMP #$4E
	BEQ loc_30_C6D7
	LDA $0601
	CMP #$50
	BNE loc_30_C6DD
loc_30_C6D7:
	LDA Player_Y
	AND #$F0
	STA Player_Y
loc_30_C6DD:
	LDA $053B
	AND #$02
	TAY
	BNE loc_30_C6EB
	LDA Player_XVel
	BMI loc_30_C727
	BPL loc_30_C6EF
loc_30_C6EB:
	LDA Player_XVel
	BPL loc_30_C727
loc_30_C6EF:
	LDA $0601
	CMP Player_Update_Data57,Y
	BEQ loc_30_C727
	LDA $0602
	CMP Player_Update_Data57,Y
	BEQ loc_30_C727
	LDA $0603
	CMP Player_Update_Data57,Y
	BEQ loc_30_C727
	LDA $0601
	CMP Player_Update_Data58,Y
	BEQ loc_30_C727
	LDA $0602
	CMP Player_Update_Data58,Y
	BEQ loc_30_C727
	LDA $0603
	CMP Player_Update_Data58,Y
	BEQ loc_30_C727
loc_30_C71F:
	LDA #$00
	STA $053B
	JMP loc_30_C696
loc_30_C727:
	LDA #$00
	STA Player_YVel
	LDA $053B
	AND #$40
	BNE loc_30_C770
	LDY #$00
	LDA Player_X
	SEC
	SBC $053A
	STA Temp_00
	LDA $053B
	AND #$02
	BEQ loc_30_C74C
	LDA Temp_00
	EOR #$FF
	CLC
	ADC #$01
	STA Temp_00
loc_30_C74C:
	LDA Temp_00
	BPL loc_30_C751
	INY
loc_30_C751:
	LDA Player_Update_Data59,Y
	STA Temp_01
	LDA Player_Y
	SEC
	SBC Temp_00
	STA Player_Y
	LDA Player_YHi
	SBC Temp_01
	STA Player_YHi
	LDA Player_X
	STA $053A
	LDA #$00
	STA Player_InAir
	STA $05D4
	RTS
loc_30_C770:
	LDA #$00
	RTS
Player_Update_Data59:
	.byte $00, $FF
Obj_50_Data4:
	.byte $E8, $E8, $E8, $F8, $F8, $F8, $F8, $F8, $08, $08, $08, $08, $08, $18, $18, $18
	.byte $18, $18, $28, $28, $28
Obj_50_Data5:
	.byte $F8, $08, $18, $E8, $F8, $08, $18, $28, $E8, $F8, $08, $18, $28, $E8, $F8, $08
	.byte $18, $28, $F8, $08, $18
Obj_50_Sub3:
	LDA Objects_Var5,X
	CMP #$15
	BCS loc_30_C825
	TAY
	LDX #$00
	LDA Obj_50_Data5,Y
	BPL loc_30_C7AF
	DEX
loc_30_C7AF:
	STX Temp_00
	LDX #$00
	LDA Obj_50_Data4,Y
	BPL loc_30_C7B9
	DEX
loc_30_C7B9:
	STX Temp_01
	LDX Object_Slot
	LDA Objects_X,X
	CLC
	ADC Obj_50_Data5,Y
	AND #$F0
	STA $04A5
	LDA Objects_XHi,X
	ADC Temp_00
	STA $0520
	STA $04A4
	LDA Objects_Y,X
	CLC
	ADC Obj_50_Data4,Y
	AND #$F0
	STA $04A3
	LDA Objects_YHi,X
	ADC Temp_01
	STA $04A2
	JSR Obj_50_Sub4
	LDA $E5
	CMP #$67
	BEQ loc_30_C7F1
	CMP #$F0
	BNE loc_30_C822
loc_30_C7F1:
	LDA Block_ChangeType
	BNE loc_30_C825
	LDA $04A5
	STA $0521
	LDA $04A4
	STA $0520
	LDA $04A3
	STA $0523
	LDA $04A2
	STA $0522
	LDA #$02
	STA Block_ChangeType
	JSR Obj_50_Sub5
	LDA $04E3
	AND #$01
	BNE loc_30_C825
	LDA #$01
	STA Sound_RequestSFX3
loc_30_C822:
	INC Objects_Var5,X
loc_30_C825:
	RTS
Obj_50_Sub4:
	LDA #<Object_ProbeTile
	STA FarCall_Target
	LDA #>Object_ProbeTile
	STA FarCall_Target+1
	LDA #.bank(Object_ProbeTile)
	JMP FarCall_MapC000
Obj_50_Sub5:
	LDA $0521
	CMP Scroll_X
	LDA $0520
	SBC Scroll_XHi
	BNE loc_30_C825
	JSR ObjectRAM_ShiftPrevB
	LDA #$02
	STA $041A
	LDA $0523
	SEC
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
	LDA #$00
	STA $0423
	RTS
Level_UpdateExtras_Sub29:
	LDA $79D0,X
	SEC
	SBC Temp_0C
	STA Temp_0E
	LDA $79C8,X
	SBC Temp_0D
	LSR A
	ROR Temp_0E
	LSR A
	ROR Temp_0E
	RTS
Level_UpdateExtras_Sub30:
	LDA $79D0,X
	CMP Scroll_X
	LDA $79C8,X
	SBC Scroll_XHi
	CLC
	ADC #$01
	CMP #$04
	BCS loc_30_C8F0
	LDA Frame_Counter
	AND #$07
	TAY
	CMP #$07
	BEQ Level_UpdateExtras_Sub31
	JSR Level_UpdateExtras_Sub31
	LDY #$00
Level_UpdateExtras_Sub31:
	LDA a:Player_X,Y
	STA Temp_0C
	LDA a:Player_XHi,Y
	STA Temp_0D
	JSR Level_UpdateExtras_Sub29
	LDA Temp_0E
	CMP #$10
	BPL loc_30_C8EF
	CMP #$F0
	BMI loc_30_C8EF
	LDA $79C0,X
	CMP a:Player_Y,Y
	LDA $79B8,X
	SBC a:Player_YHi,Y
	BMI loc_30_C8D1
	LDA $79B0,X
	CMP #$16
	BNE loc_30_C8EF
	LDA #$00
	BEQ loc_30_C8DA
loc_30_C8D1:
	LDA $79B0,X
	CMP #$17
	BNE loc_30_C8EF
	LDA #$01
loc_30_C8DA:
	CMP Gravity_Inverted,Y
	BEQ loc_30_C8EF
	PHA
	LDA a:Player_YVel,Y
	EOR #$FF
	CLC
	ADC #$01
	STA a:Player_YVel,Y
	PLA
	STA Gravity_Inverted,Y
loc_30_C8EF:
	RTS
loc_30_C8F0:
	LDY $79D8,X
	LDA #$00
	STA $79B0,X
	STA Level_SpawnState,Y
	RTS
Level_UpdateExtras_Sub32:
	LDA $06BC,X
	BNE loc_30_C94A
	LDA #$C0
	STA $06BC,X
	LDX #$04
loc_30_C908:
	LDA Objects_State,X
	BEQ loc_30_C911
	DEX
	BPL loc_30_C908
	RTS
loc_30_C911:
	LDY Object_Slot
	LDA #$AD
	STA Objects_ID,X
	LDA $79C0,Y
	SEC
	SBC #$06
	STA Objects_Y,X
	LDA $79B8,Y
	SBC #$00
	STA Objects_YHi,X
	LDA $79C8,Y
	STA Objects_XHi,X
	LDA $79D0,Y
	STA Objects_X,X
	LDA #$00
	STA Objects_Var1,X
	LDA #$28
	STA Objects_Timer,X
	LDA #$03
	STA Objects_SpriteAttr2,X
	JSR Object_PlayerDistX
	LDA Level_UpdateExtras_Data27,Y
	STA Objects_SpriteAttr,X
	LDX Object_Slot
loc_30_C94A:
	RTS
Level_UpdateExtras_Sub33:
	LDA $054F
	BNE loc_30_C958
	LDA #$00
	STA $0550
	STA $0551
loc_30_C958:
	LDA $054E
	JSR JumpTable_Dispatch
Level_UpdateExtras_Sub33_Table1:
	.word $0000
	.word loc_30_C974
	.word loc_30_CA3A
	.word loc_30_CA69
	.word loc_30_CA69
	.word loc_30_CA69
	.word loc_30_CA69
	.word loc_30_CA9C
	.word loc_30_CAFB
	.word loc_30_CB15
	.word loc_30_CB4B
loc_30_C974:
	LDA $054F
	BNE loc_30_C9A8
	LDA #$0D
	STA $0550
	LDA $054B
	AND #$F0
	CLC
	ADC #$20
	STA $054B
	LDA $054A
	ADC #$00
	STA $054A
	LDA $054D
	AND #$F0
	SEC
	SBC #$D0
	STA $054D
	LDA $054C
	SBC #$00
	STA $054C
	INC $054F
loc_30_C9A7:
	RTS
loc_30_C9A8:
	LDA $0551
	BEQ loc_30_C9B1
	DEC $0551
	RTS
loc_30_C9B1:
	LDA Block_ChangeType
	BNE loc_30_C9A7
	LDA #$02
	STA Block_ChangeType
	LDA $054A
	STA $0522
	LDA $054B
	STA $0523
	LDA $054C
	STA $0520
	LDA $054D
	STA $0521
	LDA #$02
	STA $0551
	LDA $0550
	AND #$01
	BEQ loc_30_CA1E
	LDA $054D
	CMP Scroll_X
	LDA $054C
	SBC Scroll_XHi
	BNE loc_30_CA19
	JSR ObjectRAM_ShiftPrevB
	LDA #$02
	STA $041A
	LDA $054B
	SEC
	SBC Camera_Y
	STA $041D
	CLC
	ADC #$08
	STA $0429
	LDA $054D
	SEC
	SBC Scroll_X
	STA $0420
	LDA #$00
	STA $0426
	STA $042C
	LDA #$00
	STA $0423
loc_30_CA19:
	LDA #$01
	STA Sound_RequestSFX3
loc_30_CA1E:
	LDA $054D
	CLC
	ADC #$10
	STA $054D
	LDA $054C
	ADC #$00
	STA $054C
	DEC $0550
	BNE loc_30_CA39
	LDA #$00
	STA $054E
loc_30_CA39:
	RTS
loc_30_CA3A:
	LDX #$05
	LDA #$01
	STA Objects_State,X
	LDA #$20
	STA Objects_ID,X
	LDA $054D
	STA Objects_X,X
	LDA $054C
	STA Objects_XHi,X
	LDA $054B
	SEC
	SBC #$10
	STA Objects_Y,X
	LDA $054A
	SBC #$00
	STA Objects_YHi,X
	LDA #$00
	STA $054E
	RTS
Level_UpdateExtras_Data46:
	.byte $01, $02, $04, $08
loc_30_CA69:
	LDA $054E
	SEC
	SBC #$03
	TAY
	LDA $03FC
	ORA Level_UpdateExtras_Data46,Y
	STA $03FC
	LDA #$00
	STA $054E
	RTS
Level_UpdateExtras_Sub34:
	CPX #$00
	BMI loc_30_CA99
	STA Temp_00
loc_30_CA85:
	LDA Objects_State,X
	BEQ loc_30_CA91
	LDA Objects_ID,X
	CMP Temp_00
	BEQ loc_30_CA9B
loc_30_CA91:
	DEX
	BPL loc_30_CA85
	LDA #$00
	STA $054E
loc_30_CA99:
	PLA
	PLA
loc_30_CA9B:
	RTS
loc_30_CA9C:
	LDX #$04
	LDA #$48
	JSR Level_UpdateExtras_Sub34
	LDA Objects_Var5,X
	CMP #$FF
	BEQ loc_30_CACC
	LDA Block_ChangeType
	BNE loc_30_CAFA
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
loc_30_CACC:
	LDA $054A
	STA Objects_Var5,X
	LDA $054B
	AND #$F0
	STA Objects_Var6,X
	LDA $054C
	STA Objects_Var3,X
	LDA $054D
	AND #$F0
	STA Objects_Var7,X
	LDA #$01
	STA Objects_Var2,X
	LDA #$FF
	STA Objects_Timer,X
	LDA #$01
	STA Objects_Var1,X
	LDA #$00
	STA $054E
loc_30_CAFA:
	RTS
loc_30_CAFB:
	LDX #$04
	JSR Level_UpdateExtras_Sub35
	LDA #$00
	STA $054E
	RTS
Level_UpdateExtras_Sub35:
	LDA #$ED
	JSR Level_UpdateExtras_Sub34
	LDA Objects_Var2,X
	BNE loc_30_CB11
	INC Objects_Var2,X
loc_30_CB11:
	DEX
	JMP Level_UpdateExtras_Sub35
loc_30_CB15:
	INC $054F
	LDA $054F
	CMP #$0C
	BCC loc_30_CB4A
	LDA Block_ChangeType
	BNE loc_30_CB4A
	LDA $054B
	AND #$F0
	STA $0523
	LDA $054A
	STA $0522
	LDA $054D
	AND #$F0
	STA $0521
	LDA $054C
	STA $0520
	LDA #$16
	STA Block_ChangeType
	LDA #$00
	STA $054E
loc_30_CB4A:
	RTS
loc_30_CB4B:
	LDA $054F
	BNE loc_30_CB58
	LDA Gravity_Inverted
	EOR #$01
	STA Gravity_Inverted
loc_30_CB58:
	INC $054F
	LDA $054F
	CMP #$08
	BCC loc_30_CB98
	LDA Block_ChangeType
	BNE loc_30_CB98
	LDA $054B
	AND #$F0
	STA $0523
	LDA $054A
	STA $0522
	LDA $054D
	AND #$F0
	STA $0521
	LDA $054C
	STA $0520
	LDX $0552
	CPX #$FD
	BNE loc_30_CB8E
	LDA #$18
	BNE loc_30_CB90
loc_30_CB8E:
	LDA #$13
loc_30_CB90:
	STA Block_ChangeType
	LDA #$00
	STA $054E
loc_30_CB98:
	RTS
Level_Pause_Data1:
	.byte $28
Level_Pause_Data2:
	.byte $F1
Level_Pause_Data3:
	.byte $03
Level_Pause_Data4:
	.byte $60, $28, $F3, $03, $70, $28, $F5, $03, $80, $28, $F7, $03, $90, $28, $F9, $03
	.byte $A0
Level_Pause_Data5:
	.byte $58
Level_Pause_Data6:
	.byte $C1
Level_Pause_Data7:
	.byte $03
Level_Pause_Data8:
	.byte $60, $58, $C3, $03, $68, $58, $C5, $03, $70, $58, $C7, $03, $78, $58, $C9, $03
	.byte $80, $58, $CB, $03, $88, $68, $CD, $03, $60, $68, $CF, $03, $68, $68, $D1, $03
	.byte $70, $68, $DD, $03, $78, $68, $D9, $03, $88, $78, $C1, $03, $70, $78, $C3, $03
	.byte $78, $78, $C5, $03, $80, $78, $C7, $03, $88, $78, $C9, $03, $90, $78, $CB, $03
	.byte $98, $88, $CD, $03, $60, $88, $CF, $03, $68, $88, $D1, $03, $70, $88, $DD, $03
	.byte $78, $88, $D9, $03, $88, $98, $D3, $03, $80, $98, $D5, $03, $88, $98, $D7, $03
	.byte $90, $98, $DB, $03, $98, $A8, $E1, $03, $60, $A8, $E3, $03, $68, $A8, $E5, $03
	.byte $70, $A8, $E7, $03, $78, $A8, $E9, $03, $80, $A8, $EB, $03, $88, $A8, $ED, $03
	.byte $90
Level_Pause_Data9:
	.byte $01, $FF
Level_Pause_Data10:
	.byte $50, $68, $88, $A8
Level_Pause:
	LDA Debug_Unlocked
	CMP #$80
	BNE loc_30_CC41
	JSR Level_Pause_Sub1
loc_30_CC41:
	LDA #$FB
	LDY Level_Tileset
	BNE loc_30_CC4A
	LDA #$FC
loc_30_CC4A:
	STA CHRBank_Regs+5
	JSR Sprites_HideAll
	LDA #$03
	STA Temp_0D
	LDA #$00
	STA Temp_0E
	LDY #$64
	LDA Level_Tileset
	BNE loc_30_CC69
	LDA #$04
	STA Temp_0D
	LDA #$E0
	STA Temp_0E
	LDY #$80
loc_30_CC69:
	LDA Level_Pause_Data5,Y
	CLC
	ADC Temp_0E
	STA Sprite_RAM,Y
	LDA Level_Pause_Data6,Y
	STA Sprite_RAM+1,Y
	LDA Level_Pause_Data7,Y
	STA Sprite_RAM+2,Y
	LDA Level_Pause_Data8,Y
	STA Sprite_RAM+3,Y
	DEY
	DEY
	DEY
	DEY
	CPY #$FC
	BNE loc_30_CC69
	LDA Level_Tileset
	BEQ loc_30_CCBA
	LDY #$10
loc_30_CC93:
	LDX Level_Pause_Data1,Y
	LDA Frame_Counter
	AND #$20
	BNE loc_30_CC9E
	LDX #$F8
loc_30_CC9E:
	TXA
	STA Sprite_RAM+104,Y
	LDA Level_Pause_Data2,Y
	STA Sprite_RAM+105,Y
	LDA Level_Pause_Data3,Y
	STA Sprite_RAM+106,Y
	LDA Level_Pause_Data4,Y
	STA Sprite_RAM+107,Y
	DEY
	DEY
	DEY
	DEY
	BPL loc_30_CC93
loc_30_CCBA:
	LDY #$F8
	LDX $03FD
	LDA Level_Pause_Data10,X
	CLC
	ADC Temp_0E
	STA Sprite_RAM,Y
	LDA #$FF
	STA Sprite_RAM+1,Y
	LDA #$03
	STA Sprite_RAM+2,Y
	LDA #$50
	STA Sprite_RAM+3,Y
	LDA Pad_PressedNow
	AND #$0C
	BEQ loc_30_CCF8
	LSR A
	LSR A
	LSR A
	TAY
	LDA $03FD
	CLC
	ADC Level_Pause_Data9,Y
	BPL loc_30_CCEF
	LDA Temp_0D
	SEC
	SBC #$01
loc_30_CCEF:
	CMP Temp_0D
	BCC loc_30_CCF5
	LDA #$00
loc_30_CCF5:
	STA $03FD
loc_30_CCF8:
	LDX Player_Current
	LDA Pad_Pressed,X
	AND #$10
	BEQ loc_30_CD49
	LDA Level_Tileset
	BNE loc_30_CD12
	JSR Sprites_HideAll
	LDA #$00
	STA Objects_YHi+3
	LDA #$95
	STA CHRBank_Regs+5
loc_30_CD12:
	LDA #$02
	STA Sound_Pause
	LDA #$00
	STA $0376
	LDA $03FD
	BEQ loc_30_CD49
	CMP #$03
	BEQ loc_30_CD4A
	JSR MapState_Copy
	LDA $03FD
	CMP #$02
	BNE loc_30_CD34
	LDA #$00
	STA $7957
loc_30_CD34:
	LDA $0786
	AND #$30
	BEQ loc_30_CD49
	LDA Pad_PressedNow
	AND #$20
	BEQ loc_30_CD49
	INC Level_ExitRequest
	INC $0713
	INC $0785
loc_30_CD49:
	RTS
loc_30_CD4A:
	LDA World_Current
	CMP #$08
	BEQ loc_30_CD6C
	CMP #$09
	BNE loc_30_CD62
	LDX Player_Current
	LDA Player_XHi,X
	CMP #$21
	BCC loc_30_CD6C
	CMP #$A0
	BCS loc_30_CD6C
loc_30_CD62:
	LDA #$02
	STA Objects_YHi+3
	LDA #$04
	STA Sound_RequestSFX
	RTS
loc_30_CD6C:
	LDA #$80
	STA Sound_RequestSFX6
	RTS
Level_Pause_Sub1:
	LDA Pad_HeldNow
	AND #$88
	CMP #$88
	BNE loc_30_CD7F
	INC $0740
	BNE loc_30_CD87
loc_30_CD7F:
	LDA Pad_HeldNow
	AND #$84
	CMP #$84
	BNE loc_30_CD91
loc_30_CD87:
	LDA #$00
	STA $0713
	STA $0376
	INC Level_ExitRequest
loc_30_CD91:
	RTS
Player_Update_Data60:
	.byte $00, $30, $D0
Player_Update_Sub44:
	INC $04BF
	LDA Pad_HeldNow
	AND #$08
	BNE loc_30_CDAD
	LDA $03D5
	BNE loc_30_CDAD
	LDA Scroll_Y
	CMP #$EF
	BNE loc_30_CDAD
	LDA #$EE
	STA Scroll_Y
loc_30_CDAD:
	LDA Pad_HeldNow
	AND #$03
	TAY
	LDA Player_Update_Data60,Y
	STA Player_XVel
	LDA Pad_HeldNow
	LSR A
	LSR A
	AND #$03
	TAY
	LDA Player_Update_Data60,Y
	STA Player_YVel
	RTS
ExtraObj_FindSlotB:
	LDY #$05
loc_30_CDC6:
	LDA ExtraObj_ID,Y
	BEQ loc_30_CDD1
	DEY
	BPL loc_30_CDC6
	PLA
	PLA
	RTS
loc_30_CDD1:
	LDA #$00
	STA $04B5,Y
	RTS
Player_Update_Sub45:
	JSR ExtraObj_FindSlotB
	LDA #$04
	STA Sound_RequestSFX3
	LDA #$10
	STA $05E7
	LDA $0521
	AND #$F0
	STA ExtraObj_X,Y
	LDA $0523
	AND #$F0
	STA ExtraObj_Y,Y
	LDA $0522
	STA Objects_Var3+5,Y
	LDA #$16
	STA ExtraObj_ID,Y
	LDA #$20
	STA ExtraObj_Var1,Y
	RTS
; Objects_Frozen-like $0544 = $FF, music $20, and a sweep of object slots 4-0.
Level_Event544:
	LDA #$FF
	STA $0544
	LDA #$20
	STA Music_RequestB
	LDX #$04
loc_30_CE11:
	LDA Objects_State,X
	BEQ loc_30_CE20
	LDA #$1F
	STA Objects_Timer,X
	LDA #$08
	STA Objects_State,X
loc_30_CE20:
	DEX
	BNE loc_30_CE11
	LDX #$07
loc_30_CE25:
	LDA ExtraObj_ID,X
	BEQ loc_30_CE34
	LDA #$1F
	STA ExtraObj_Var1,X
	LDA #$16
	STA ExtraObj_ID,X
loc_30_CE34:
	DEX
	BNE loc_30_CE25
	LDX #$00
	LDA #<Object_ClearVars
	STA FarCall_Target
	LDA #>Object_ClearVars
	STA FarCall_Target+1
	LDA #.bank(Object_ClearVars)
	JSR FarCall_MapC000
	LDA #$02
	STA Objects_State,X
	LDA #$52
	STA Objects_ID,X
	LDA Player_X
	STA Objects_X,X
	LDA Player_XHi
	STA Objects_XHi,X
	LDA Player_Y
	STA Objects_Y,X
	LDA Player_YHi
	STA Objects_YHi,X
	INC Objects_Var2,X
	LDA #$D0
	STA Objects_YVel,X
	LDA #$0A
	STA $7956
	LDA #$00
	STA Objects_SpriteAttr,X
	RTS
	JSR ExtraObj_FindSlotB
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
	.res 4466, $FF
