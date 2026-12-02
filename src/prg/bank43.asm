; Bank 43 ($2B), mapped at $A000-$BFFF
; ROM file offset $56010

.segment "PRG43"

	.byte $01, $00, $07, $00, $00, $01, $01, $00, $00, $00, $00, $00, $00, $01, $00, $07
	.byte $00, $00, $01, $00, $00, $00, $07, $03, $00
ExtraObj_UpdateAll:
	LDA #$00
	STA $0693
	LDX #$07
loc_43_A020:
	STX Object_Slot
	JSR ExtraObj_Update
	DEX
	BPL loc_43_A020
loc_43_A028:
	RTS
ExtraObj_Update:
	LDA ExtraObj_ID,X
	BEQ loc_43_A028
	LDA $05DE
	BEQ loc_43_A050
	LDA Objects_Frozen
	BNE loc_43_A050
	LDA ExtraObj_X,X
	CLC
	ADC $7952
	STA ExtraObj_X,X
	LDA ExtraObj_Y,X
	CLC
	ADC $7953
	STA ExtraObj_Y,X
	BCC loc_43_A050
	INC Objects_Var3+5,X
loc_43_A050:
	LDY Objects_Frozen
	BNE loc_43_A05C
	LDY $06AC,X
	BEQ loc_43_A05C
	DEC $06AC,X
loc_43_A05C:
	LDA #$00
	STA $04B5,X
	LDY ExtraObj_ID,X
	LDA ExtraObj_SharedData1,Y
	AND #$04
	BNE loc_43_A0B5
	LDA ExtraObj_SharedData1,Y
	AND #$02
	BNE loc_43_A07E
	LDA ExtraObj_X,X
	SEC
	SBC Scroll_X
	CMP #$F8
	BCS loc_43_A0B2
	BCC loc_43_A081
loc_43_A07E:
	JSR ExtraObj_Update_Sub16
loc_43_A081:
	LDA ExtraObj_Y,X
	CLC
	ADC #$10
	PHA
	LDA Objects_Var3+5,X
	ADC #$00
	STA Temp_00
	PLA
	CMP Camera_Y
	LDA Temp_00
	SBC $0535
	STA Temp_0D
	BEQ loc_43_A0D8
	LDY ExtraObj_ID,X
	LDA ExtraObj_SharedData1,Y
	AND #$01
	BEQ loc_43_A0B2
	LDA $04B5,X
	ORA #$01
	STA $04B5,X
	LDA Temp_0D
	BMI loc_43_A0D8
loc_43_A0B2:
	JMP ExtraObj_Delete
loc_43_A0B5:
	LDA Level_IsVertical
	BNE loc_43_A0D8
	TXA
	CLC
	ADC Frame_Counter
	LSR A
	BCS loc_43_A0D8
	AND #$01
	STA Temp_01
	JSR ExtraObj_Update_Sub18
	BPL loc_43_A0D8
	LDY ExtraObj_SpawnIndex,X
	LDA Level_SpawnState,Y
	AND #$7F
	STA Level_SpawnState,Y
	JMP ExtraObj_Delete
loc_43_A0D8:
	LDA ExtraObj_ID,X
	JSR JumpTable_Dispatch
ExtraObj_Update_Table1:
	.word loc_43_A028
	.word loc_43_A892
	.word loc_43_AB0B
	.word loc_43_AF0F
	.word loc_43_ABE2
	.word loc_43_ABE2
	.word loc_43_A766
	.word loc_43_A6F6
	.word loc_43_A667
	.word loc_43_A6A8
	.word loc_43_A615
	.word loc_43_A523
	.word loc_43_ABE2
	.word loc_43_A3CD
	.word loc_43_A49C
	.word loc_43_A409
	.word loc_43_A23A
	.word loc_43_A322
	.word loc_43_ABE2
	.word loc_43_A322
	.word loc_43_A1AF
	.word loc_43_A11A
	.word loc_43_AC93
	.word loc_43_AFE8
	.word loc_43_B09D
	.word loc_43_B255
ExtraObj_Update_Data1:
	.byte $49, $4F, $49, $4F
ExtraObj_Update_Data2:
	.byte $03, $43, $03, $03
loc_43_A11A:
	LDA #$12
	STA CHRBank_Regs+4
	JSR ExtraObj_Update_Sub1
	LDA Objects_Frozen
	BNE loc_43_A15F
	LDA ExtraObj_Y,X
	CLC
	ADC #$08
	STA ExtraObj_Y,X
	LDA ExtraObj_X,X
	SEC
	SBC #$08
	STA ExtraObj_X,X
	JSR ExtraObj_Update_Sub13
	BCC loc_43_A15F
	LDA ExtraObj_Y,X
	AND #$F0
	CLC
	ADC #$05
	STA ExtraObj_Y,X
	LDA ExtraObj_X,X
	AND #$F0
	ADC #$0B
	STA ExtraObj_X,X
	JSR ExtraObj_Delete
	LDY #$01
loc_43_A157:
	LDA $041A,Y
	BEQ loc_43_A160
	DEY
	BPL loc_43_A157
loc_43_A15F:
	RTS
loc_43_A160:
	LDA #$01
	STA $041A,Y
	LDA ExtraObj_X,X
	SEC
	SBC #$08
	SEC
	SBC Scroll_X
	STA $0420,Y
	LDA ExtraObj_Y,X
	CLC
	ADC #$04
	SBC Camera_Y
	STA $041D,Y
	LDA #$17
	STA $042C,Y
	RTS
ExtraObj_Update_Sub1:
	JSR ExtraObj_Update_Sub12
	JSR ExtraObj_SetSpritePos
	LDA #$B7
	STA Sprite_RAM+1,Y
	LDA Frame_Counter
	LSR A
	LSR A
	AND #$03
	STA Sprite_RAM+2,Y
	JMP ExtraObj_Update_Sub8
; No caller found.
Unused_Rts_43_A19A:
	RTS
ExtraObj_Update_Data3:
	.byte $01, $FF
ExtraObj_Update_Data4:
	.byte $10, $F0
ExtraObj_Update_Data5:
	.byte $00, $01, $02, $03, $04, $05, $06, $07, $08, $07, $06, $05, $04, $03, $02, $01
loc_43_A1AF:
	LDA Objects_Frozen
	BNE loc_43_A1FC
	LDA Frame_Counter
	AND #$07
	BNE loc_43_A1E9
	LDA ExtraObj_Var1,X
	AND #$01
	TAY
	LDA ExtraObj_XVel,X
	CLC
	ADC ExtraObj_Update_Data3,Y
	STA ExtraObj_XVel,X
	CMP ExtraObj_Update_Data4,Y
	BNE loc_43_A1D1
	INC ExtraObj_Var1,X
loc_43_A1D1:
	LDA ExtraObj_SpawnIndex,X
	AND #$01
	TAY
	LDA ExtraObj_YVel,X
	CLC
	ADC ExtraObj_Update_Data3,Y
	STA ExtraObj_YVel,X
	CMP ExtraObj_Update_Data4,Y
	BNE loc_43_A1E9
	INC ExtraObj_SpawnIndex,X
loc_43_A1E9:
	JSR ExtraObj_MoveY
	LDA ExtraObj_XVel,X
	BPL loc_43_A1F9
	JSR ExtraObj_Update_Sub13
	LDA $7A03,X
	BEQ loc_43_A1FC
loc_43_A1F9:
	JSR ExtraObj_MoveX
loc_43_A1FC:
	LDA $06AC,X
	BEQ loc_43_A237
	CMP #$30
	BCS loc_43_A209
	AND #$02
	BNE loc_43_A236
loc_43_A209:
	JSR ExtraObj_Update_Sub12
	JSR ExtraObj_SetSpritePos
	LDA $055B
	LSR A
	AND #$0F
	TAX
	LDA Sprite_RAM,Y
	CLC
	ADC ExtraObj_Update_Data5,X
	STA Sprite_RAM,Y
	TXA
	LDX Object_Slot
	CMP #$08
	LDA #$B5
	BCC loc_43_A22B
	LDA #$B7
loc_43_A22B:
	STA Sprite_RAM+1,Y
	LDA #$01
	STA Sprite_RAM+2,Y
	JMP ExtraObj_Update_Sub8
loc_43_A236:
	RTS
loc_43_A237:
	JMP ExtraObj_Delete
loc_43_A23A:
	LDA ExtraObj_Var1,X
	JSR JumpTable_Dispatch
Unused_Rts_43_A19A_Table1:
	.word loc_43_A244
	.word loc_43_A28F
loc_43_A244:
	LDA $0561
	BEQ loc_43_A28A
	BIT Pad_PressedNow
	BVC loc_43_A28A
	JSR ExtraObj_Update_Sub14
	LDA Temp_0E
	CMP #$F8
	BCC loc_43_A28A
	JSR ExtraObj_Update_Sub15
	LDA Temp_0E
	CLC
	ADC #$04
	CMP #$08
	BCS loc_43_A28A
	INC ExtraObj_Var1,X
	LDA #$21
	STA $06AC,X
	LDA #$A0
	STA Sound_RequestSFX
	LDA #$30
	STA $0544
	LDA ExtraObj_X,X
	SEC
	SBC Player_X
	CLC
	ADC #$10
	STA Player_XVel
	LDA Level_IsVertical
	BNE loc_43_A28A
	ROL A
	ROL A
	AND #$01
	STA $5B
loc_43_A28A:
	RTS
ExtraObj_Update_Data6:
	.byte $30, $31, $32, $31
loc_43_A28F:
	LDA $06AC,X
	BNE loc_43_A29A
	LDA #$00
	STA ExtraObj_Var1,X
	RTS
loc_43_A29A:
	AND #$07
	BNE loc_43_A2E5
	LDA $06AC,X
	SEC
	SBC #$02
	LSR A
	LSR A
	LSR A
	TAY
	LDA ExtraObj_X,X
	STA $0521
	LDA $05A5,X
	STA $0520
	LDA ExtraObj_Y,X
	STA $0523
	LDA Objects_Var3+5,X
	STA $0522
	LDA ExtraObj_Update_Data6,Y
	STA Block_ChangeType
	CPY #$02
	BNE loc_43_A2E5
	LDA $057E
	EOR #$01
	STA $057E
	LDA #<Player_ClimbAnim
	STA FarCall_Target
	LDA #>Player_ClimbAnim
	STA FarCall_Target+1
	LDA #.bank(Player_ClimbAnim)
	JSR FarCall_MapA000
	LDA $EF
	EOR #$40
	STA $EF
loc_43_A2E5:
	LDA Player_X
	STA Temp_00
	LDA #<Player_LimitSpeedX
	STA FarCall_Target
	LDA #>Player_LimitSpeedX
	STA FarCall_Target+1
	LDA #.bank(Player_LimitSpeedX)
	JSR FarCall_MapA000
	LDA Level_IsVertical
	BNE loc_43_A321
	LDA #$00
	STA Temp_01
	LDA Player_X
	SEC
	SBC Temp_00
	BEQ loc_43_A321
	STA Temp_00
	BPL loc_43_A30C
	DEC Temp_01
loc_43_A30C:
	LDA Scroll_X
	CLC
	ADC Temp_00
	STA Scroll_X
	LDA Scroll_XHi
	ADC Temp_01
	STA Scroll_XHi
	BPL loc_43_A321
	LDA #$00
	STA Scroll_X
	STA Scroll_XHi
loc_43_A321:
	RTS
loc_43_A322:
	LDA Objects_Frozen
	BNE loc_43_A347
	INC ExtraObj_SpawnIndex,X
	JSR ExtraObj_MoveAccel
	LDA ExtraObj_ID,X
	CMP #$13
	BNE loc_43_A347
	LDA ExtraObj_XVel,X
	BMI loc_43_A33C
	CMP #$70
	BCS loc_43_A347
loc_43_A33C:
	LDA ExtraObj_Var1,X
	BNE loc_43_A344
	INC ExtraObj_XVel,X
loc_43_A344:
	INC ExtraObj_XVel,X
loc_43_A347:
	JSR ExtraObj_Update_Sub12
	LDA ExtraObj_ID,X
	CMP #$13
	BNE loc_43_A391
	LDA ExtraObj_Var1,X
	BEQ loc_43_A37B
	JSR ExtraObj_SetSpritePos
	LDA #$4B
	STA Sprite_RAM+1,Y
	LDA #$03
	STA Temp_00
	LDA $06AC,X
	BEQ loc_43_A36C
	LSR A
	AND #$03
	STA Temp_00
loc_43_A36C:
	LDA $055B
	ASL A
	ASL A
	ASL A
	ASL A
	AND #$C0
	ORA Temp_00
	STA Sprite_RAM+2,Y
	RTS
loc_43_A37B:
	JSR ExtraObj_Update_Sub3
	LDA #$75
	STA Sprite_RAM+1,Y
	STA Sprite_RAM+5,Y
	LDA #$03
	STA Sprite_RAM+2,Y
	LDA #$43
	STA Sprite_RAM+6,Y
	RTS
loc_43_A391:
	LDA ExtraObj_XVel,X
	CMP #$20
	BMI loc_43_A3A6
	JSR ExtraObj_Delete
	INC $03D3
	JSR ScorePopup_FindSlot
	LDA #$89
	JMP loc_43_A5C6
loc_43_A3A6:
	JSR ExtraObj_SetSpritePos
	LDA Sprite_RAM+3,Y
	CLC
	ADC #$04
	STA Sprite_RAM+3,Y
	LDA ExtraObj_SpawnIndex,X
	LSR A
	LSR A
	AND #$03
	TAX
	LDA ExtraObj_Update_Data1,X
	STA Sprite_RAM+1,Y
	LDA ExtraObj_Update_Data2,X
	STA Sprite_RAM+2,Y
	LDX Object_Slot
	RTS
ExtraObj_Update_Data7:
	.byte $07, $03, $01, $00
loc_43_A3CD:
	LDA ExtraObj_Var1,X
	BNE loc_43_A405
	LDA $06AC,X
	BEQ loc_43_A406
	LSR A
	LSR A
	LSR A
	LSR A
	AND #$03
	TAY
	LDA Frame_Counter
	AND ExtraObj_Update_Data7,Y
	BNE loc_43_A3EB
	JSR ExtraObj_MoveY
	JSR ExtraObj_MoveX
loc_43_A3EB:
	JSR ExtraObj_Update_Sub12
	JSR ExtraObj_SetSpritePos
	LDA #$73
	STA Sprite_RAM+1,Y
	LDA $055B
	LSR A
	LSR A
	NOP
	CLC
	ADC Object_Slot
	AND #$03
	STA Sprite_RAM+2,Y
	RTS
loc_43_A405:
	RTS
loc_43_A406:
	JMP ExtraObj_Delete
loc_43_A409:
	LDA #$1B
	STA CHRBank_Regs+5
	LDA Objects_Frozen
	BNE loc_43_A465
	LDA $058D,X
	BEQ loc_43_A41F
	LDA Frame_Counter
	LSR A
	BCC loc_43_A41F
	DEC $058D,X
loc_43_A41F:
	LDA ExtraObj_Var1,X
	BEQ loc_43_A459
	LDY ExtraObj_SpawnIndex,X
	LDA Objects_State,Y
	CMP #$02
	BNE loc_43_A44F
	LDA Objects_ID,Y
	CMP #$67
	BNE loc_43_A44F
	LDA a:Objects_Var1,Y
	CMP #$4F
	BCC loc_43_A44F
	LDA $055B
	INC ExtraObj_X,X
	AND #$02
	BNE loc_43_A44C
	DEC ExtraObj_X,X
	DEC ExtraObj_X,X
loc_43_A44C:
	JMP loc_43_A465
loc_43_A44F:
	LDA #$00
	STA ExtraObj_Var1,X
	LDA #$C0
	STA $058D,X
loc_43_A459:
	LDA Frame_Counter
	AND #$03
	BNE loc_43_A465
	JSR ExtraObj_MoveY
	JSR ExtraObj_MoveX
loc_43_A465:
	LDA $058D,X
	BNE loc_43_A46D
	JMP ExtraObj_Delete
loc_43_A46D:
	CMP #$30
	BCS loc_43_A47A
	TXA
	ASL A
	ADC $058D,X
	AND #$02
	BNE loc_43_A497
loc_43_A47A:
	JSR ExtraObj_Update_Sub12
	JSR ExtraObj_SetSpritePos
	LDA $055B
	LSR A
	LSR A
	LSR A
	LDA #$D9
	BCC loc_43_A48C
	LDA #$DB
loc_43_A48C:
	STA Sprite_RAM+1,Y
	LDA #$01
	STA Sprite_RAM+2,Y
	JMP ExtraObj_Update_Sub8
loc_43_A497:
	RTS
ExtraObj_Update_Data8:
	.byte $00, $01, $00, $FF
loc_43_A49C:
	LDA Objects_Frozen
	BNE loc_43_A4DF
	LDA $06AC,X
	BNE loc_43_A4A8
	JMP ExtraObj_Delete
loc_43_A4A8:
	LDA ExtraObj_Var1,X
	BNE loc_43_A4CD
	JSR ExtraObj_MoveX
	LDA ExtraObj_XVel,X
	BMI loc_43_A4BF
	SEC
	SBC #$07
	STA ExtraObj_XVel,X
	BPL loc_43_A4CA
	BMI loc_43_A4C7
loc_43_A4BF:
	CLC
	ADC #$07
	STA ExtraObj_XVel,X
	BMI loc_43_A4CA
loc_43_A4C7:
	INC ExtraObj_Var1,X
loc_43_A4CA:
	JMP loc_43_A4DF
loc_43_A4CD:
	INC ExtraObj_SpawnIndex,X
	LDA ExtraObj_SpawnIndex,X
	AND #$30
	BEQ loc_43_A4DF
	DEC ExtraObj_Y,X
	BNE loc_43_A4DF
	DEC Objects_Var3+5,X
loc_43_A4DF:
	LDA $055B
	AND #$0C
	LSR A
	LSR A
	TAY
	LDA ExtraObj_Update_Data8,Y
	STA Temp_00
	JSR ExtraObj_Update_Sub12
	JSR ExtraObj_SetSpritePos
	LDA ExtraObj_X,X
	CLC
	ADC Temp_00
	SEC
	SBC Scroll_X
	STA Sprite_RAM+3,Y
	LDA #$17
	STA Sprite_RAM+1,Y
	LDA #$01
	STA Sprite_RAM+2,Y
	RTS
ExtraObj_MoveAccel:
	JSR ExtraObj_MoveY
	JSR ExtraObj_MoveX
	LDA ExtraObj_XVel,X
	BMI loc_43_A518
	CMP #$6E
	BCS loc_43_A51E
loc_43_A518:
	INC ExtraObj_XVel,X
	INC ExtraObj_XVel,X
loc_43_A51E:
	RTS
ExtraObj_Update_Data9:
	.byte $10, $00
ExtraObj_Update_Data10:
	.byte $10, $20
loc_43_A523:
	LDA #$36
	STA CHRBank_Regs+4
	LDA Objects_Frozen
	BNE loc_43_A53D
	JSR ExtraObj_MoveAccel
	JSR ExtraObj_Update_Sub2
	LDA ExtraObj_Var1,X
	BNE loc_43_A53D
	DEC ExtraObj_XVel,X
	DEC ExtraObj_XVel,X
loc_43_A53D:
	JSR ExtraObj_Update_Sub12
	BNE loc_43_A51E
	JSR ExtraObj_Update_Sub3
	LDA #$03
	STA Sprite_RAM+2,Y
	STA Sprite_RAM+6,Y
	LDA #$AF
	STA Sprite_RAM+5,Y
	LDA #$AD
	STA Sprite_RAM+1,Y
	LDA ExtraObj_Var1,X
	ORA a:$00F1
	ORA $0579
	BNE loc_43_A5C0
	LDY #$00
	LDA Player_Power
	BEQ loc_43_A56E
	LDA $0565
	BNE loc_43_A56E
	INY
loc_43_A56E:
	LDA ExtraObj_Y,X
	SEC
	SBC Player_Y
	SEC
	SBC ExtraObj_Update_Data9,Y
	CMP ExtraObj_Update_Data10,Y
	BCS loc_43_A5C0
	LDA ExtraObj_X,X
	CLC
	ADC #$08
	SEC
	SBC Player_X
	CMP #$14
	BCS loc_43_A5C0
	LDA $0541
	BNE loc_43_A5A1
	LDA Player_YVel
	BMI loc_43_A5BD
	LDA ExtraObj_Y,X
	SEC
	SBC Camera_Y
	SEC
	SBC #$13
	CMP Player_ScreenY
	BCC loc_43_A5BD
loc_43_A5A1:
	LDA #$01
	STA ExtraObj_Var1,X
	LDA #$00
	STA ExtraObj_YVel,X
	STA ExtraObj_XVel,X
	LDA #$D0
	STA Player_YVel
	LDA Sound_RequestSFX1
	ORA #$08
	STA Sound_RequestSFX1
	JMP loc_43_A5C1
loc_43_A5BD:
	JMP loc_43_A9CD
loc_43_A5C0:
	RTS
loc_43_A5C1:
	JSR ScorePopup_FindSlot
	LDA #$85
loc_43_A5C6:
	CLC
	ADC $05D4
	STA ScorePopup_Value,Y
	INC $05D4
	LDA #$30
	STA $0795,Y
	LDA ExtraObj_Y,X
	SEC
	SBC Camera_Y
	SBC #$06
	CMP #$C0
	BCC loc_43_A5E4
	LDA #$05
loc_43_A5E4:
	STA ScorePopup_Y,Y
	LDA ExtraObj_X,X
	SEC
	SBC Scroll_X
	STA ScorePopup_X,Y
	RTS
ExtraObj_Update_Sub2:
	LDA $05DC
	BEQ loc_43_A60C
	LDY #$00
	LDA $0779
	BPL loc_43_A5FE
	DEY
loc_43_A5FE:
	CLC
	ADC ExtraObj_Y,X
	STA ExtraObj_Y,X
	TYA
	ADC Objects_Var3+5,X
	STA Objects_Var3+5,X
loc_43_A60C:
	RTS
ExtraObj_Update_Data11:
	.byte $A1, $95, $9F, $95
ExtraObj_Update_Data12:
	.byte $02, $82, $02, $02
loc_43_A615:
	LDA Objects_Frozen
	BNE loc_43_A62A
	JSR ExtraObj_Update_Sub2
	JSR ExtraObj_MoveY
	LDA ExtraObj_XVel,X
	BEQ loc_43_A627
	INC ExtraObj_XVel,X
loc_43_A627:
	JSR ExtraObj_MoveX
loc_43_A62A:
	JSR ExtraObj_Update_Sub8
	JSR ExtraObj_Update_Sub12
	BNE loc_43_A666
	LDA ExtraObj_YVel,X
	AND #$80
	STA Temp_00
	LDA $055B
	LSR A
	CLC
	ADC Object_Slot
	AND #$03
	TAX
	LDA ExtraObj_Update_Data11,X
	STA Sprite_RAM+1,Y
	LDA ExtraObj_Update_Data12,X
	EOR Temp_00
	STA Sprite_RAM+2,Y
	LDX Object_Slot
; Sprite at offset Y placed at the extra object's position on screen.
ExtraObj_SetSpritePos:
	LDA ExtraObj_Y,X
	SEC
	SBC Camera_Y
	STA Sprite_RAM,Y
	LDA ExtraObj_X,X
	SEC
	SBC Scroll_X
	STA Sprite_RAM+3,Y
loc_43_A666:
	RTS
loc_43_A667:
	LDA Objects_Frozen
	BNE loc_43_A671
	JSR ExtraObj_MoveY
	JSR ExtraObj_MoveX
loc_43_A671:
	JSR ExtraObj_Update_Sub12
	LDA $06AC,X
	TAX
	LDA #$FD
	CPX #$E0
	BCS loc_43_A686
	LDA #$F9
	CPX #$C0
	BCS loc_43_A686
	LDA #$FB
loc_43_A686:
	STA Sprite_RAM+1,Y
	LDX Object_Slot
	JSR ExtraObj_SetSpritePos
	TXA
	LSR A
	ROR A
	AND #$80
	STA Temp_00
	LDA Frame_Counter
	LSR A
	LSR A
	LSR A
	ROR A
	AND #$80
	ORA #$01
	EOR Temp_00
	STA Sprite_RAM+2,Y
	JMP ExtraObj_Update_Sub8
; No caller found.
Unused_Rts_43_A6A7:
	RTS
loc_43_A6A8:
	JSR ExtraObj_MoveAccel
	JSR ExtraObj_Update_Sub12
	LDA #$02
	STA Sprite_RAM+2,Y
	STA Sprite_RAM+6,Y
	TXA
	ASL A
	TAX
	LDA #$A9
	STA Sprite_RAM+1,Y
	LDA #$AB
	STA Sprite_RAM+5,Y
	LDX Object_Slot
ExtraObj_Update_Sub3:
	JSR ExtraObj_SetSpritePos
	LDA Sprite_RAM,Y
	STA Sprite_RAM+4,Y
	LDA Sprite_RAM+3,Y
	CLC
	ADC #$08
	STA Sprite_RAM+7,Y
	RTS
ExtraObj_Update_Sub4:
	JSR ExtraObj_Update_Sub3
	LDA $04B5,X
	STA Object_LastCollision
	ASL Object_LastCollision
	BCC loc_43_A6EB
	LDA #$F8
	STA Sprite_RAM,Y
loc_43_A6EB:
	ASL Object_LastCollision
	BCC loc_43_A6F5
	LDA #$F8
	STA Sprite_RAM+4,Y
loc_43_A6F5:
	RTS
loc_43_A6F6:
	LDA Objects_Frozen
	BNE loc_43_A70A
	LDA ExtraObj_Var1,X
	AND #$01
	BEQ loc_43_A707
	JSR ExtraObj_MoveAccel
	JMP loc_43_A70A
loc_43_A707:
	JSR ExtraObj_MoveY
loc_43_A70A:
	JSR ExtraObj_Update_Sub12
	LDA ExtraObj_Var1,X
	AND #$02
	BNE loc_43_A741
	JSR ExtraObj_Update_Sub5
	LDA ExtraObj_Var1,X
	AND #$01
	BNE loc_43_A721
loc_43_A71E:
	JMP ExtraObj_Update_Sub8
loc_43_A721:
	RTS
ExtraObj_Update_Sub5:
	LDA #$95
	STA Sprite_RAM+1,Y
	STA Sprite_RAM+5,Y
	JSR ExtraObj_Update_Sub3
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
	RTS
loc_43_A741:
	LDA #$91
	STA Sprite_RAM+1,Y
	STA Sprite_RAM+5,Y
	JSR ExtraObj_Update_Sub3
	LDA #$03
	STA Sprite_RAM+2,Y
	EOR #$40
	STA Sprite_RAM+6,Y
	BNE loc_43_A71E
ExtraObj_Update_Data13:
	.byte $01, $FF
ExtraObj_Update_Data14:
	.byte $10, $F0
ExtraObj_Update_Data15:
	.byte $00, $04, $08, $0C, $10, $14, $18, $1C, $20, $24
loc_43_A766:
	LDA #$4F
	STA CHRBank_Regs+5
	LDA Objects_Frozen
	BEQ loc_43_A772
	JMP loc_43_A834
loc_43_A772:
	LDA ExtraObj_Var1,X
	BNE loc_43_A77A
	JMP loc_43_A806
loc_43_A77A:
	BPL loc_43_A782
	JSR ExtraObj_MoveAccel
	JMP loc_43_A834
loc_43_A782:
	LDY $0541
	BNE loc_43_A7A7
	LDY $056B
	BNE loc_43_A7A7
	INC $0693
	CMP #$05
	BCS loc_43_A79C
	LDA Frame_Counter
	AND #$0F
	BNE loc_43_A79C
	INC ExtraObj_Var1,X
loc_43_A79C:
	LDA Pad_PressedNow
	AND #$FF
	BEQ loc_43_A7BD
	DEC ExtraObj_Var1,X
	BNE loc_43_A7BD
loc_43_A7A7:
	LDA #$FF
	STA ExtraObj_Var1,X
	LDA #$E0
	STA ExtraObj_XVel,X
	LDA #$08
	LDY Random_Bytes+1,X
	BPL loc_43_A7BA
	LDA #$F8
loc_43_A7BA:
	STA ExtraObj_YVel,X
loc_43_A7BD:
	INC ExtraObj_SpawnIndex,X
	LDA ExtraObj_SpawnIndex,X
	LSR A
	LSR A
	AND #$1F
	CMP #$10
	AND #$0F
	BCC loc_43_A7D1
	EOR #$0F
	ADC #$00
loc_43_A7D1:
	CLC
	LDY $0565
	BNE loc_43_A7DB
	LDY Player_Power
	BNE loc_43_A7DF
loc_43_A7DB:
	LSR A
	CLC
	ADC #$08
loc_43_A7DF:
	ADC Player_Y
	STA ExtraObj_Y,X
	LDA Player_YHi
	ADC #$00
	STA Objects_Var3+5,X
	LDA ExtraObj_SpawnIndex,X
	AND #$1F
	CMP #$10
	AND #$0F
	BCC loc_43_A7FA
	EOR #$0F
	ADC #$00
loc_43_A7FA:
	SEC
	SBC #$03
	CLC
	ADC Player_X
	STA ExtraObj_X,X
	JMP loc_43_A834
loc_43_A806:
	JSR ExtraObj_MoveY
	JSR ExtraObj_MoveX
	LDA ExtraObj_XVel,X
	CMP #$10
	BPL loc_43_A816
	INC ExtraObj_XVel,X
loc_43_A816:
	LDA Frame_Counter
	AND #$00
	BNE loc_43_A834
	LDA ExtraObj_SpawnIndex,X
	AND #$01
	TAY
	LDA ExtraObj_YVel,X
	CLC
	ADC ExtraObj_Update_Data13,Y
	STA ExtraObj_YVel,X
	CMP ExtraObj_Update_Data14,Y
	BNE loc_43_A834
	INC ExtraObj_SpawnIndex,X
loc_43_A834:
	JSR ExtraObj_Update_Sub12
	BNE loc_43_A874
	LDA ExtraObj_Var1,X
	BEQ loc_43_A84F
	BMI loc_43_A84F
	TXA
	ASL A
	ASL A
	ASL A
	ASL A
	EOR ExtraObj_SpawnIndex,X
	AND #$10
	BEQ loc_43_A84F
	LDY ExtraObj_Update_Data15,X
loc_43_A84F:
	JSR ExtraObj_SetSpritePos
	LDA #$FF
	STA Sprite_RAM+1,Y
	LDX #$03
	LDA $055B
	AND #$08
	BEQ loc_43_A862
	LDX #$43
loc_43_A862:
	TXA
	STA Sprite_RAM+2,Y
	LDX Object_Slot
	LDA ExtraObj_Var1,X
	BEQ loc_43_A875
	BPL loc_43_A874
	LDA #$83
	STA Sprite_RAM+2,Y
loc_43_A874:
	RTS
loc_43_A875:
	JMP ExtraObj_Update_Sub8
ExtraObj_Update_Data16:
	.byte $08, $F8, $08, $F8, $10, $F8, $FC, $1C
ExtraObj_Update_Data17:
	.byte $03, $03, $03, $03, $FA, $FA, $14, $14
ExtraObj_Update_Data18:
	.byte $12, $0A, $00, $00
ExtraObj_Update_Data19:
	.byte $10, $16, $10, $16, $00, $10
loc_43_A892:
	LDA Objects_Frozen
	BEQ loc_43_A899
	JMP ExtraObj_Update_Sub6
loc_43_A899:
	LDA ExtraObj_Var1,X
	AND #$0F
	BNE loc_43_A8A3
	JMP loc_43_A92C
loc_43_A8A3:
	DEC ExtraObj_Var1,X
	LDA ExtraObj_Var1,X
	LSR A
	LSR A
	LSR A
	LSR A
	TAY
	STY Temp_01
	LDA Objects_State,Y
	CMP #$02
	BNE loc_43_A8BE
	LDA Objects_OffscreenH,Y
	AND #$C0
	BEQ loc_43_A8C1
loc_43_A8BE:
	JMP ExtraObj_Delete
loc_43_A8C1:
	LDA Objects_SpriteAttr,Y
	AND #$40
	STA Temp_02
	ASL A
	ASL A
	ROL A
	AND #$01
	STA Temp_00
	LDA ExtraObj_ID,X
	CMP #$01
	BEQ loc_43_A8DA
	INC Temp_00
	INC Temp_00
loc_43_A8DA:
	LDA Objects_ID,Y
	CMP #$86
	BNE loc_43_A8E8
	LDA Temp_00
	CLC
	ADC #$04
	STA Temp_00
loc_43_A8E8:
	LDA Objects_ID,Y
	CMP #$05
	BNE loc_43_A8F6
	LDA Temp_00
	CLC
	ADC #$06
	STA Temp_00
loc_43_A8F6:
	LDA a:Objects_X,Y
	LDY Temp_00
	CLC
	ADC ExtraObj_Update_Data16,Y
	STA ExtraObj_X,X
	LDY Temp_01
	LDA a:Objects_Y,Y
	CLC
	LDY Temp_00
	ADC ExtraObj_Update_Data17,Y
	STA ExtraObj_Y,X
	LDA #$00
	LDY ExtraObj_YVel,X
	BMI loc_43_A919
	LDA #$40
loc_43_A919:
	CMP Temp_02
	BEQ loc_43_A929
	LDA ExtraObj_YVel,X
	JSR Math_Negate
	STA ExtraObj_YVel,X
	INC $058D,X
loc_43_A929:
	JMP ExtraObj_Update_Sub6
loc_43_A92C:
	INC ExtraObj_SpawnIndex,X
	JSR ExtraObj_MoveAccel
ExtraObj_Update_Sub6:
	JSR ExtraObj_Update_Sub12
	BEQ loc_43_A938
	RTS
loc_43_A938:
	STY Temp_01
	LDA ExtraObj_YVel,X
	LDY ExtraObj_ID,X
	CPY #$01
	BEQ loc_43_A946
	EOR #$80
loc_43_A946:
	LSR A
	AND #$40
	STA Temp_00
	CPY #$01
	BNE loc_43_A957
	LDY Temp_01
	JSR ExtraObj_Update_Sub11
	JMP loc_43_A984
loc_43_A957:
	LDY Temp_01
	LDA ExtraObj_SpawnIndex,X
	AND #$0C
	LSR A
	LSR A
	TAX
	LDA Temp_00
	EOR ExtraObj_Update_Data30,X
	ORA #$01
	STA Sprite_RAM+2,Y
	STA Sprite_RAM+6,Y
	LDA Temp_00
	BEQ loc_43_A974
	INX
	INX
loc_43_A974:
	TXA
	AND #$03
	TAX
	LDA ExtraObj_Update_Data31,X
	STA Sprite_RAM+1,Y
	LDA ExtraObj_Update_Data32,X
	STA Sprite_RAM+5,Y
loc_43_A984:
	LDX Object_Slot
	JSR ExtraObj_Update_Sub3
	LDA ExtraObj_Var1,X
	AND #$0F
	BNE loc_43_A9EE
ExtraObj_Update_Sub7:
	LDA $04B5,X
	BEQ ExtraObj_Update_Sub8
	RTS
ExtraObj_Update_Sub8:
	TXA
	CLC
	ADC Frame_Counter
	LSR A
	BCC loc_43_A9EE
	LDA Gravity_Inverted
	ASL A
	TAY
	LDA Player_Power
	BEQ loc_43_A9AC
	LDA $0565
	BNE loc_43_A9AC
	INY
loc_43_A9AC:
	LDA ExtraObj_Y,X
	CLC
	ADC #$08
	SEC
	SBC Player_Y
	SEC
	SBC ExtraObj_Update_Data18,Y
	CMP ExtraObj_Update_Data19,Y
	BCS loc_43_AA23
	LDA ExtraObj_X,X
	CLC
	ADC #$06
	SEC
	SBC Player_X
	SBC #$00
	CMP #$10
	BCS loc_43_AA23
loc_43_A9CD:
	LDA Player_HurtTimer
	ORA $0570
	ORA Objects_Frozen
	ORA a:$00F1
	ORA $0579
	ORA $057D
	ORA Temp_0D
	BNE loc_43_AA23
	LDA ExtraObj_ID,X
	CMP #$06
	BNE loc_43_A9EF
	LDA #$05
	STA ExtraObj_Var1,X
loc_43_A9EE:
	RTS
loc_43_A9EF:
	LDA $0541
	BNE loc_43_AA14
	JSR Player_Hurt
	SEC
	RTS
ExtraObj_Delete:
	LDY ExtraObj_ID,X
	LDA ExtraObj_SharedData1,Y
	AND #$04
	BEQ loc_43_AA0E
	LDY ExtraObj_SpawnIndex,X
	LDA Level_SpawnState,Y
	AND #$7F
	STA Level_SpawnState,Y
loc_43_AA0E:
	LDA #$00
	STA ExtraObj_ID,X
	RTS
loc_43_AA14:
	LDA #$08
	STA Sound_RequestSFX1
loc_43_AA19:
	LDA #$16
	STA ExtraObj_ID,X
	LDA #$1F
	STA ExtraObj_Var1,X
loc_43_AA23:
	CLC
	RTS
ExtraObj_Update_Sub9:
	LDA ExtraObj_Y,X
	CLC
	ADC #$08
	SEC
	SBC Temp_00
	CMP #$10
	BCS loc_43_AA43
	LDA ExtraObj_X,X
	CLC
	ADC #$06
	SEC
	SBC Temp_01
	SBC #$00
	CMP Temp_02
	BCS loc_43_AA43
	SEC
	RTS
loc_43_AA43:
	CLC
	RTS
ExtraObj_Update_Sub10:
	PHA
	STY Temp_0E
	JSR ScorePopup_FindSlot
	PLA
	STA ScorePopup_Value,Y
	LDA ExtraObj_Y,X
	SEC
	SBC Camera_Y
	SEC
	SBC #$10
	CMP #$C0
	BCC loc_43_AA5F
	LDA #$05
loc_43_AA5F:
	STA ScorePopup_Y,Y
	LDA ExtraObj_X,X
	SEC
	SBC Scroll_X
	STA ScorePopup_X,Y
	LDA #$30
	STA $0795,Y
	LDY Temp_0E
	RTS
ExtraObj_Update_Data20:
	.byte $00, $40, $40, $C0, $C0, $80, $80, $00
ExtraObj_Update_Data21:
	.byte $A1, $A3, $B9, $B9
ExtraObj_Update_Data22:
	.byte $A3, $A1, $AF, $AF, $A1, $A3, $B9, $B9
ExtraObj_Update_Data23:
	.byte $40, $C0, $80, $00
ExtraObj_Update_Data24:
	.byte $00
ExtraObj_Update_Data25:
	.byte $06, $06, $00, $00
ExtraObj_Update_Sub11:
	LDA $05A5,X
	BEQ loc_43_AACB
	LDA ExtraObj_SpawnIndex,X
	LSR A
	LSR A
	AND #$03
	TAX
	LDA ExtraObj_Update_Data25,X
	BIT Temp_02
	BVC loc_43_AAA6
	EOR #$06
loc_43_AAA6:
	CLC
	ADC Temp_01
	STA Sprite_RAM+3,Y
	LDA ExtraObj_Update_Data24,X
	CLC
	ADC Sprite_RAM,Y
	STA Sprite_RAM,Y
	LDA #$D7
	STA Sprite_RAM+1,Y
	LDA Temp_02
	EOR ExtraObj_Update_Data23,X
	ORA #$02
	STA Sprite_RAM+2,Y
	LDA #$71
	STA Sprite_RAM+5,Y
	RTS
loc_43_AACB:
	LDA ExtraObj_SpawnIndex,X
	AND #$1C
	LSR A
	LSR A
	TAX
	LDA Temp_00
	EOR ExtraObj_Update_Data20,X
	ORA #$01
	STA Sprite_RAM+2,Y
	STA Sprite_RAM+6,Y
	LDA Temp_00
	BEQ loc_43_AAE8
	INX
	INX
	INX
	INX
loc_43_AAE8:
	TXA
	AND #$07
	TAX
	LDA ExtraObj_Update_Data21,X
	STA Sprite_RAM+1,Y
	LDA ExtraObj_Update_Data22,X
	STA Sprite_RAM+5,Y
	RTS
ExtraObj_Update_Data26:
	.byte $01, $FF
ExtraObj_Update_Data27:
	.byte $20, $E0
ExtraObj_Update_Data28:
	.byte $01, $FF
ExtraObj_Update_Data29:
	.byte $12, $EE
ExtraObj_Update_Data30:
	.byte $C0, $C0, $00, $00
ExtraObj_Update_Data31:
	.byte $8B, $8F
ExtraObj_Update_Data32:
	.byte $89, $8D, $8B, $8F
loc_43_AB0B:
	LDA #$4E
	STA CHRBank_Regs+4
	LDA Objects_Frozen
	BEQ loc_43_AB17
	JMP ExtraObj_Update_Sub6
loc_43_AB17:
	LDA ExtraObj_Var1,X
	AND #$0F
	BEQ loc_43_AB21
	JMP loc_43_A8A3
loc_43_AB21:
	INC ExtraObj_SpawnIndex,X
	LDA $04E3
	AND #$04
	BNE loc_43_AB33
	LDA Sound_RequestSFX3
	ORA #$04
	STA Sound_RequestSFX3
loc_43_AB33:
	LDA $058D,X
	BMI loc_43_AB64
	LDA $06AC,X
	BNE loc_43_AB64
	LDA $058D,X
	AND #$01
	TAY
	LDA ExtraObj_YVel,X
	CLC
	ADC ExtraObj_Update_Data26,Y
	STA ExtraObj_YVel,X
	CMP ExtraObj_Update_Data27,Y
	BNE loc_43_AB64
	LDA #$30
	STA $06AC,X
	INC $058D,X
	LDA $05A5,X
	BEQ loc_43_AB64
	LDA #$FF
	STA $058D,X
loc_43_AB64:
	LDA Frame_Counter
	LSR A
	BCS loc_43_AB8A
	LDA $05A5,X
	CMP #$01
	BCC loc_43_AB75
	LDY ExtraObj_XVel,X
	BEQ loc_43_AB8A
loc_43_AB75:
	AND #$01
	TAY
	LDA ExtraObj_XVel,X
	CLC
	ADC ExtraObj_Update_Data28,Y
	STA ExtraObj_XVel,X
	CMP ExtraObj_Update_Data29,Y
	BNE loc_43_AB8A
	INC $05A5,X
loc_43_AB8A:
	JSR ExtraObj_MoveY
	JSR ExtraObj_MoveX
	JSR ExtraObj_Update_Sub6
	LDA $058D,X
	BPL loc_43_ABD9
	TXA
	CLC
	ADC Frame_Counter
	LSR A
	BCS loc_43_ABD9
	LDA ExtraObj_Var1,X
	LSR A
	LSR A
	LSR A
	LSR A
	TAY
	LDA Objects_State,Y
	CMP #$02
	BNE loc_43_ABD9
	LDA Objects_ID,Y
	CMP #$82
	BNE loc_43_ABD9
	LDA ExtraObj_Y,X
	CLC
	ADC #$08
	SEC
	SBC a:Objects_Y,Y
	SEC
	SBC #$08
	CMP #$10
	BCS loc_43_ABD9
	LDA ExtraObj_X,X
	CLC
	ADC #$08
	SEC
	SBC a:Objects_X,Y
	SBC #$00
	CMP #$10
	BCS loc_43_ABD9
	JMP ExtraObj_Delete
loc_43_ABD9:
	RTS
ExtraObj_Update_Data33:
	.byte $65, $67, $65, $67
ExtraObj_Update_Data34:
	.byte $01, $01, $C1, $C1
loc_43_ABE2:
	LDA Objects_Frozen
	BNE loc_43_AC1D
	INC ExtraObj_SpawnIndex,X
	LDA ExtraObj_ID,X
	CMP #$05
	BEQ loc_43_AC17
	CMP #$12
	BEQ loc_43_AC17
	JSR ExtraObj_MoveAccel
	LDA ExtraObj_XVel,X
	CMP #$30
	BPL loc_43_AC04
	INC ExtraObj_XVel,X
	INC ExtraObj_XVel,X
loc_43_AC04:
	LDA ExtraObj_ID,X
	CMP #$0C
	BNE loc_43_AC0E
	JSR ExtraObj_Update_Sub13
loc_43_AC0E:
	JMP loc_43_AC1D
	JSR ExtraObj_MoveAccel
	JMP loc_43_AC1D
loc_43_AC17:
	JSR ExtraObj_MoveY
	JSR ExtraObj_MoveX
loc_43_AC1D:
	JSR ExtraObj_Update_Sub12
	BNE loc_43_AC8E
	JSR ExtraObj_SetSpritePos
	LDA ExtraObj_ID,X
	CMP #$12
	BNE loc_43_AC51
	LDA $055B
	LSR A
	LSR A
	PHP
	LDA CHRBank_Regs+4
	CMP #$F9
	BNE loc_43_AC42
	PLP
	LDA #$95
	BCC loc_43_AC49
	LDA #$97
	BNE loc_43_AC49
loc_43_AC42:
	PLP
	LDA #$89
	BCC loc_43_AC49
	LDA #$8B
loc_43_AC49:
	STA Sprite_RAM+1,Y
	LDA #$01
	JMP loc_43_AC6A
loc_43_AC51:
	LDA ExtraObj_YVel,X
	LSR A
	AND #$40
	PHA
	LDA ExtraObj_SpawnIndex,X
	LSR A
	LSR A
	AND #$03
	TAX
	LDA ExtraObj_Update_Data33,X
	STA Sprite_RAM+1,Y
	PLA
	EOR ExtraObj_Update_Data34,X
loc_43_AC6A:
	STA Sprite_RAM+2,Y
	LDX Object_Slot
	LDA Player_Power
	CMP #$06
	BNE loc_43_AC8B
	LDA $0565
	BEQ loc_43_AC8B
	LDA $0541
	PHA
	LDA #$10
	STA $0541
	JSR ExtraObj_Update_Sub8
	PLA
	STA $0541
	RTS
loc_43_AC8B:
	JMP ExtraObj_Update_Sub8
loc_43_AC8E:
	RTS
ExtraObj_Update_Data35:
	.byte $47, $45, $43, $41
loc_43_AC93:
	LDA ExtraObj_Var1,X
	BNE loc_43_AC9B
	JMP ExtraObj_Delete
loc_43_AC9B:
	LDA Objects_Frozen
	BNE loc_43_ACA2
	DEC ExtraObj_Var1,X
loc_43_ACA2:
	JSR ExtraObj_Update_Sub12
	BNE loc_43_ACD3
	JSR ExtraObj_Update_Sub3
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
	LDA ExtraObj_Var1,X
	LSR A
	LSR A
	LSR A
	TAX
	LDA ExtraObj_Update_Data35,X
	STA Sprite_RAM+1,Y
	STA Sprite_RAM+5,Y
	LDX Object_Slot
loc_43_ACD3:
	RTS
	.byte $08, $10, $00, $08, $10, $04, $0C, $14, $0C
ExtraObj_Update_Sub12:
	LDY #$07
	CPX #$09
	BEQ loc_43_ACE9
	CPX #$03
	BCC loc_43_ACE9
	LDY #$08
loc_43_ACE9:
	LDA loc_43_ACD3,X
	CLC
	ADC Player_SpriteOffset,Y
	TAY
	CPX #$00
	BNE loc_43_AD16
	JSR Object_FindFreeSlotRandom
	BNE loc_43_AD16
	LDA ExtraObj_ID,X
	CMP #$04
	BEQ loc_43_AD16
	CMP #$05
	BEQ loc_43_AD16
	CMP #$06
	BEQ loc_43_AD16
	CMP #$00
	BEQ loc_43_AD16
	LDA Random_Bytes+1,X
	AND #$03
	ASL A
	ASL A
	ASL A
	TAY
loc_43_AD16:
	LDA Temp_0D
	RTS
ExtraObj_MoveY:
	LDA ExtraObj_YVel,X
	ASL A
	ASL A
	ASL A
	ASL A
	CLC
	ADC ExtraObj_YFrac,X
	STA ExtraObj_YFrac,X
	PHP
	LDA ExtraObj_YVel,X
	LSR A
	LSR A
	LSR A
	LSR A
	CMP #$08
	BCC loc_43_AD35
	ORA #$F0
loc_43_AD35:
	PLP
	ADC ExtraObj_X,X
	STA ExtraObj_X,X
	RTS
ExtraObj_MoveX:
	LDA ExtraObj_XVel,X
	ASL A
	ASL A
	ASL A
	ASL A
	CLC
	ADC ExtraObj_XFrac,X
	STA ExtraObj_XFrac,X
	PHP
	LDA ExtraObj_XVel,X
	LSR A
	LSR A
	LSR A
	LSR A
	CMP #$08
	LDY #$00
	BCC loc_43_AD5C
	ORA #$F0
	DEY
loc_43_AD5C:
	PLP
	ADC ExtraObj_Y,X
	STA ExtraObj_Y,X
	TYA
	ADC Objects_Var3+5,X
	STA Objects_Var3+5,X
	RTS
ExtraObj_Update_Sub13:
	LDA #$01
	STA $7A03,X
	LDA ExtraObj_Y,X
	CLC
	ADC #$0C
	STA Temp_05
	AND #$F0
	STA Temp_02
	LDA Objects_Var3+5,X
	ADC #$00
	PHA
	LDA ExtraObj_X,X
	CLC
	ADC #$04
	SEC
	SBC Scroll_X
	CLC
	ADC Scroll_X
	STA Temp_04
	LDA Scroll_XHi
	ADC #$00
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
	LDA (Temp_00),Y
	PHA
	ASL A
	ROL A
	ROL A
	AND #$03
	TAY
	STY Temp_01
	PLA
	STA Temp_00
	CMP $7CE3,Y
	BCC loc_43_ADFF
	CMP $7CE7,Y
	BCC loc_43_ADEA
	LDA ExtraObj_ID,X
	CMP #$0C
	BEQ loc_43_ADCE
	SEC
	RTS
loc_43_ADCE:
	INC ExtraObj_Var1,X
	LDA ExtraObj_Var1,X
	CMP #$02
	BNE loc_43_ADDB
	JMP loc_43_AE21
loc_43_ADDB:
	DEC ExtraObj_Y,X
	DEC ExtraObj_Y,X
	DEC ExtraObj_Y,X
loc_43_ADE4:
	LDA #$D4
	STA ExtraObj_XVel,X
loc_43_ADE9:
	RTS
loc_43_ADEA:
	LDA ExtraObj_ID,X
	CMP #$19
	BEQ loc_43_ADE9
	CMP #$0C
	CLC
	BNE loc_43_ADE9
	LDA Temp_05
	AND #$0F
	CMP #$05
	BCC loc_43_ADE4
	RTS
loc_43_ADFF:
	LDA ExtraObj_ID,X
	CMP #$14
	CLC
	BNE loc_43_AE1B
	LDA Level_TilesetMinus1
	ASL A
	ASL A
	CLC
	ADC Temp_01
	TAY
	LDA Tile_TypeTable,Y
	CMP Temp_00
	BCC loc_43_AE1A
	DEC $7A03,X
loc_43_AE1A:
	RTS
loc_43_AE1B:
	LDA #$00
	STA ExtraObj_Var1,X
	RTS
loc_43_AE21:
	LDA Sound_RequestSFX1
	ORA #$02
	STA Sound_RequestSFX1
	JMP loc_43_AA19
ExtraObj_Update_Sub14:
	LDA ExtraObj_X,X
	SEC
	SBC Player_X
	STA Temp_0E
	LDA $05A5,X
	SBC Player_XHi
	LSR A
	ROR Temp_0E
	LSR A
	ROR Temp_0E
	ASL A
	AND #$40
	STA Temp_0F
	RTS
ExtraObj_Update_Sub15:
	LDA ExtraObj_Y,X
	SEC
	SBC Player_Y
	STA Temp_0E
	LDA Objects_Var3+5,X
	SBC Player_YHi
	STA Temp_0F
	LSR A
	ROR Temp_0E
	LSR A
	ROR Temp_0E
	RTS
ExtraObj_Update_Data36:
	.byte $00, $08
ExtraObj_Update_Data37:
	.byte $80, $40
ExtraObj_Update_Sub16:
	LDY #$01
loc_43_AE61:
	LDA ExtraObj_X,X
	CLC
	ADC ExtraObj_Update_Data36,Y
	STA Temp_0E
	LDA $05A5,X
	ADC #$00
	STA Temp_0F
	LDA Temp_0E
	CMP Scroll_X
	LDA Temp_0F
	SBC Scroll_XHi
	BEQ loc_43_AE84
	LDA $04B5,X
	ORA ExtraObj_Update_Data37,Y
	STA $04B5,X
loc_43_AE84:
	DEY
	BPL loc_43_AE61
	RTS
ExtraObj_Update_Data38:
	.byte $04
ExtraObj_Update_Data39:
	.byte $C2
ExtraObj_Update_Data40:
	.byte $AC
ExtraObj_Update_Data41:
	.byte $B8
ExtraObj_Update_Data42:
	.byte $C5, $04, $22, $AB, $6C, $C5, $0D, $21, $AA, $42, $C1, $0E, $58, $AD, $47, $C1
	.byte $05, $BF, $A8, $42, $C0, $06, $4A, $AB, $57, $C2, $08, $C3, $BC, $93, $DB, $02
	.byte $6E, $AE, $9F, $C7, $02, $0F, $B5, $B9, $C7, $04, $81, $B5, $B5, $C9, $02, $38
	.byte $B2, $62, $C8, $02, $1D, $B0, $19, $C8, $02, $E1, $B2, $99, $C8, $04, $FB, $B5
	.byte $B6, $C8, $0A, $5F, $B6, $26, $CB, $05, $57, $AD, $BC, $CB, $05, $57, $AD, $81
	.byte $CD, $05, $57, $AD, $89, $CD, $07, $10, $B0, $F2, $D4, $03, $E7, $B3, $26, $D6
	.byte $05, $95, $B1, $65, $D6, $05, $0F, $B3, $AB, $D6, $08, $20, $B6, $CD, $DA
ExtraObj_Update_Sub17:
	LDA ExtraObj_X,X
	SEC
	SBC Player_X
	STA Temp_0E
	LDA $05A5,X
	SBC Player_XHi
	LSR A
	ROR Temp_0E
	LSR A
	ROR Temp_0E
	RTS
loc_43_AF0F:
	LDA $03C7
	BNE loc_43_AF74
	JSR ExtraObj_Update_Sub17
	LDA Temp_0E
	CMP #$04
	BPL loc_43_AF94
	CMP #$F9
	BMI loc_43_AF94
	LDA $058D,X
	BNE loc_43_AF74
	INC $058D,X
	LDA Level_NextTileset
	STA $06E1
	LDA Level_NextLayout
	STA $06DD
	LDA Level_NextLayout+1
	STA $06DE
	LDA Level_NextObjects
	STA $06DF
	LDA Level_NextObjects+1
	STA $06E0
	LDA ExtraObj_Y,X
	BEQ loc_43_AF75
	ASL A
	ASL A
	CLC
	ADC ExtraObj_Y,X
	SEC
	SBC #$05
	TAY
	LDA ExtraObj_Update_Data38,Y
	STA Level_NextTileset
	LDA ExtraObj_Update_Data39,Y
	STA Level_NextLayout
	LDA ExtraObj_Update_Data40,Y
	STA Level_NextLayout+1
	LDA ExtraObj_Update_Data41,Y
	STA Level_NextObjects
	LDA ExtraObj_Update_Data42,Y
	STA Level_NextObjects+1
loc_43_AF74:
	RTS
loc_43_AF75:
	LDA Level_Tileset
	STA Level_NextTileset
	LDA $7CED
	STA Level_NextLayout
	LDA $7CEE
	STA Level_NextLayout+1
	LDA $7CEF
	STA Level_NextObjects
	LDA $7CF0
	STA Level_NextObjects+1
	RTS
loc_43_AF94:
	LDA $058D,X
	BEQ loc_43_AF74
	DEC $058D,X
	LDA $06E1
	STA Level_NextTileset
	LDA $06DD
	STA Level_NextLayout
	LDA $06DE
	STA Level_NextLayout+1
	LDA $06DF
	STA Level_NextObjects
	LDA $06E0
	STA Level_NextObjects+1
	RTS
ExtraObj_Update_Data43:
	.byte $20, $D0
ExtraObj_Update_Data44:
	.byte $01, $FF
ExtraObj_Update_Sub18:
	LDA Temp_01
	STA Temp_00
	TAY
	LDA Scroll_X
	CLC
	ADC ExtraObj_Update_Data43,Y
	ROL Temp_00
	CMP ExtraObj_X,X
	PHP
	LDA Scroll_XHi
	LSR Temp_00
	ADC ExtraObj_Update_Data44,Y
	PLP
	SBC $05A5,X
	STA Temp_00
	LDY Temp_01
	BEQ loc_43_AFE5
	EOR #$80
	STA Temp_00
loc_43_AFE5:
	LDA Temp_00
loc_43_AFE7:
	RTS
loc_43_AFE8:
	LDA $03D2
	BEQ loc_43_AFF1
	DEC $03D2
	RTS
loc_43_AFF1:
	LDA Objects_Frozen
	BNE loc_43_AFE7
	LDA $1E
	CMP #$04
	BEQ loc_43_AFE7
	LDA $058D,X
	BNE loc_43_B066
	LDA ExtraObj_Y,X
	JSR JumpTable_Dispatch
ExtraObj_Update_Sub18_Table1:
	.word loc_43_B038
	.word loc_43_B038
	.word loc_43_B045
	.word loc_43_B045
	.word loc_43_B012
	.word loc_43_B026
loc_43_B012:
	LDA Player_XHi
	CMP $22
	BNE loc_43_B066
	LDA Player_X
	CMP #$E8
	BCC loc_43_B066
	LDA #$00
	STA Player_XVel
	STA Player_YVel
	BEQ loc_43_B059
loc_43_B026:
	LDA Player_XHi
	BNE loc_43_B066
	LDA Player_X
	CMP #$11
	BCS loc_43_B066
	LDA #$00
	STA Player_XVel
	STA Player_YVel
	BEQ loc_43_B059
loc_43_B038:
	JSR ExtraObj_Update_Sub17
	LDA Temp_0E
	CMP #$04
	BPL loc_43_B066
	CMP #$FD
	BMI loc_43_B066
loc_43_B045:
	LDA ExtraObj_Y,X
	AND #$01
	BEQ loc_43_B067
	LDA $0537
	BNE loc_43_B066
	LDA Player_ScreenY
	AND #$F0
	CMP #$B0
	BNE loc_43_B066
loc_43_B059:
	LDA #$03
	STA $0560
	INC $058D,X
	LDA #$08
	STA $03D2
loc_43_B066:
	RTS
loc_43_B067:
	LDA Player_YHi
	BPL loc_43_B066
	BNE loc_43_B059
ExtraObj_Update_Sub19:
	JSR ExtraObj_Update_Sub12
	JSR ExtraObj_Update_Sub4
	LDA #$85
	STA Sprite_RAM+1,Y
	LDA #$87
	STA Sprite_RAM+5,Y
	LDA #$02
	STA Temp_00
	LDA ExtraObj_Var1,X
	CMP #$EE
	BNE loc_43_B08C
	LDA #$82
	STA Temp_00
loc_43_B08C:
	LDA Temp_00
	STA Sprite_RAM+2,Y
	STA Sprite_RAM+6,Y
	RTS
ExtraObj_Update_Data45:
	.byte $00, $01, $00, $FF
ExtraObj_Update_Data46:
	.byte $00, $00, $00, $FF
loc_43_B09D:
	LDA a:Objects_Frozen
	BNE ExtraObj_Update_Sub19
	LDA ExtraObj_Var1,X
	CMP #$EE
	BEQ loc_43_B0DA
	LDY ExtraObj_SpawnIndex,X
	LDA Objects_State,Y
	CMP #$00
	BNE loc_43_B0C2
	JMP ExtraObj_Delete
loc_43_B0B6:
	JSR ExtraObj_Update_Sub19
	LDA #$00
	STA Sprite_RAM+2,Y
	STA Sprite_RAM+6,Y
	RTS
loc_43_B0C2:
	CMP #$06
	BNE loc_43_B0E0
	LDA a:Objects_XVel,Y
	STA ExtraObj_YVel,X
	LDA a:Objects_YVel,Y
	CMP #$80
	ROR A
	STA ExtraObj_XVel,X
	LDA #$EE
	STA ExtraObj_Var1,X
loc_43_B0DA:
	JSR ExtraObj_MoveAccel
	JMP ExtraObj_Update_Sub19
loc_43_B0E0:
	LDA Objects_TimerHold,Y
	BNE loc_43_B0B6
	JSR ExtraObj_Update_Sub19
	LDA Frame_Counter
	AND #$08
	BEQ loc_43_B107
	LDA Sprite_RAM+2,Y
	ORA #$40
	STA Sprite_RAM+2,Y
	STA Sprite_RAM+6,Y
	LDA Sprite_RAM+1,Y
	PHA
	LDA Sprite_RAM+5,Y
	STA Sprite_RAM+1,Y
	PLA
	STA Sprite_RAM+5,Y
loc_43_B107:
	JSR ExtraObj_Update_Sub7
	LDY ExtraObj_SpawnIndex,X
	LDA a:Objects_Y,Y
	SEC
	SBC $058D,X
	STA ExtraObj_Y,X
	LDA a:Objects_YHi,Y
	SBC #$00
	STA Objects_Var3+5,X
	LDA a:Objects_X,Y
	STA Temp_00
	LDA a:Objects_XHi,Y
	STA Temp_01
	LDA Frame_Counter
	LSR A
	LSR A
	CLC
	ADC Object_Slot
	AND #$03
	TAY
	LDA Temp_00
	CLC
	ADC ExtraObj_Update_Data45,Y
	STA ExtraObj_X,X
	LDA Temp_01
	ADC ExtraObj_Update_Data46,Y
	STA $05A5,X
	LDA #$08
	STA Temp_02
	LDY #$01
loc_43_B14A:
	LDA $7C0D,Y
	SEC
	SBC #$01
	CMP #$02
	BCS loc_43_B18F
	LDA $7C0F,Y
	STA Temp_00
	LDA $7C11,Y
	STA Temp_01
	JSR ExtraObj_Update_Sub9
	BCC loc_43_B18F
	LDA $7C0D,Y
	CMP #$02
	BEQ loc_43_B16F
	LDA #$03
	STA $7C0D,Y
loc_43_B16F:
	LDA Player_Power
	CMP #$04
	BNE loc_43_B17E
	LDY ExtraObj_SpawnIndex,X
	LDA #$FE
	STA Objects_TimerHold,Y
	RTS
loc_43_B17E:
	JSR ExtraObj_Update_Sub20
	LDA $7C15,Y
	ASL A
	LDA #$0C
	BCC loc_43_B18B
	LDA #$F4
loc_43_B18B:
	STA ExtraObj_YVel,X
	RTS
loc_43_B18F:
	DEY
	BPL loc_43_B14A
	LDA #$10
	STA Temp_02
	LDY #$04
loc_43_B198:
	LDA Objects_State,Y
	CMP #$04
	BEQ loc_43_B1A8
	CMP #$05
	BNE loc_43_B1E1
	LDA Objects_Timer2,Y
	BNE loc_43_B1E1
loc_43_B1A8:
	LDA a:Objects_Y,Y
	STA Temp_00
	LDA a:Objects_X,Y
	STA Temp_01
	JSR ExtraObj_Update_Sub9
	BCC loc_43_B1E1
	JSR ExtraObj_Update_Sub20
	LDA #$10
	STA Objects_Timer2,Y
	LDA $05D5,Y
	CLC
	ADC #$05
	JSR ExtraObj_Update_Sub10
	LDA Objects_State,Y
	CMP #$04
	BNE loc_43_B1D7
	TYA
	TAX
	JSR Object_KnockOut
	LDX Object_Slot
	RTS
loc_43_B1D7:
	LDA $05D5,Y
	CLC
	ADC #$01
	STA $05D5,Y
	RTS
loc_43_B1E1:
	DEY
	BPL loc_43_B198
	RTS
ExtraObj_Update_Sub20:
	TYA
	PHA
	LDA #$CC
	STA ExtraObj_XVel,X
	LDA Sound_RequestSFX1
	ORA #$08
	STA Sound_RequestSFX1
	LDY ExtraObj_SpawnIndex,X
	LDA Objects_Var5,Y
	SEC
	SBC #$10
	STA Objects_Var5,Y
	LDA ExtraObj_Var1,X
	BMI loc_43_B21A
	PHA
	AND #$0F
	STA Temp_07
	PLA
	LSR A
	LSR A
	LSR A
	LSR A
	TAY
	LDA ExtraObj_Var1,Y
	AND #$F0
	ORA Temp_07
	STA ExtraObj_Var1,Y
loc_43_B21A:
	LDA ExtraObj_Var1,X
	AND #$0F
	CMP #$0F
	BEQ loc_43_B24B
	TAY
	LDA ExtraObj_Var1,X
	AND #$F0
	STA Temp_07
	LDA ExtraObj_Var1,Y
	AND #$0F
	ORA Temp_07
	STA ExtraObj_Var1,Y
loc_43_B235:
	LDA ExtraObj_Var1,X
	AND #$0F
	CMP #$0F
	BEQ loc_43_B24B
	TAX
	LDA $058D,X
	SEC
	SBC #$10
	STA $058D,X
	JMP loc_43_B235
loc_43_B24B:
	LDX Object_Slot
	LDA #$EE
	STA ExtraObj_Var1,X
	PLA
	TAY
	RTS
loc_43_B255:
	JSR ExtraObj_Update_Sub21
	LDA Objects_Frozen
	BNE loc_43_B29E
	LDA ExtraObj_SpawnIndex,X
	JSR JumpTable_Dispatch
ExtraObj_Update_Table:
	.word ExtraObj_Update_Table_00
	.word ExtraObj_Update_Table_01
	.word ExtraObj_Update_Table_02
ExtraObj_Update_Table_00:
	JSR ExtraObj_Update_Sub8
	BCC loc_43_B273
	INC ExtraObj_SpawnIndex,X
	JMP loc_43_B2B8
loc_43_B273:
	JSR ExtraObj_Update_Sub15
	BPL loc_43_B29E
	JSR ExtraObj_Update_Sub14
	LDA Temp_0E
	CLC
	ADC #$02
	CMP #$04
	BCS loc_43_B29E
	LDA #$08
	STA Sound_RequestSFX1
	LDA #$50
	STA $06AC,X
	INC ExtraObj_SpawnIndex,X
	LDA #$00
	STA ExtraObj_XVel,X
	LDY ExtraObj_Var1,X
	LDA #$FF
	STA Objects_Var4,Y
loc_43_B29E:
	RTS
ExtraObj_Update_Table_01:
	JSR ExtraObj_Update_Sub8
	LDA $056E
	BNE loc_43_B2B8
	LDA $06AC,X
	BEQ loc_43_B2B8
	INC ExtraObj_XVel,X
	JSR ExtraObj_MoveX
	JSR ExtraObj_Update_Sub13
	BCS loc_43_B2B8
	RTS
loc_43_B2B8:
	LDA #$10
	STA $06AC,X
	STA $7C28
	LDA Sound_RequestSFX
	ORA #$08
	STA Sound_RequestSFX
	INC ExtraObj_SpawnIndex,X
	RTS
ExtraObj_Update_Table_02:
	JSR ExtraObj_Update_Sub8
	LDA $06AC,X
	BNE loc_43_B2D7
	JMP ExtraObj_Delete
loc_43_B2D7:
	RTS
ExtraObj_Update_Sub21:
	JSR ExtraObj_Update_Sub12
	JSR ExtraObj_Update_Sub3
	LDA ExtraObj_SpawnIndex,X
	AND #$02
	ASL A
	CLC
	ADC #$B9
	STA Sprite_RAM+1,Y
	CLC
	ADC #$02
	STA Sprite_RAM+5,Y
	LDA #$01
	STA Sprite_RAM+2,Y
	STA Sprite_RAM+6,Y
	RTS
	.res 3335, $FF
