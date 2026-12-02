; Bank 8 ($08), mapped at $A000-$BFFF
; ROM file offset $10010

.segment "PRG08"

Player_SharedData1:
	.byte $00, $00, $00, $05, $00, $01, $02
Player_SharedData2:
	.byte $3E, $3F, $3E, $3F, $0C, $0D, $0E, $0D, $0C, $0D, $0E, $0D, $00, $01, $02, $01
	.byte $0C, $0D, $0E, $0D, $0C, $0D, $0E, $0D, $0C, $0D, $0E, $0D
Player_Update_Data2:
	.byte $0E, $27, $0E, $27, $0E, $27, $0B, $27, $0B, $27, $0B, $27
Player_SharedData3:
	.byte $32, $33, $05, $31
Player_Update_Data3:
	.byte $41, $30
Player_AirFlapInput_Data1:
	.byte $34, $35, $36, $34, $35, $36, $46, $47, $48, $46, $47, $48
Player_AirFlapInput_Data2:
	.byte $3C, $3D, $34, $3D, $46, $46, $49, $49
Player_AttackInput_Data1:
	.byte $03, $04, $03, $05, $03, $09, $04, $09, $05, $09
Player_Update_Data4:
	.byte $0F, $07
Player_AttackAnim_Data1:
	.byte $0E, $11, $10, $34, $35, $36, $15, $17, $16, $15
Player_GravityJumpHold_Data1:
	.byte $38, $37, $36, $37, $38, $36, $50, $50, $50, $0A, $09, $08, $4F, $4F, $4F, $4F
	.byte $51, $51
Player_SharedData4:
	.byte $4A, $52, $2C, $53, $2C, $53, $2C, $53, $28, $53, $2C, $53, $2C, $53
Player_Update_Data5:
	.byte $40, $4F, $4F, $50, $4F, $4F, $4F
Player_Update_Sub2:
	LDA #<Player_Update_Sub38
	STA FarCall_Target
	LDA #>Player_Update_Sub38
	STA FarCall_Target+1
	LDA #.bank(Player_Update_Sub38)
	JMP FarCall_MapC000
Player_Update:
	LDA #$04
	LDY Level_TilesetMinus1
	CPY #$0A
	BNE loc_08_A09E
	LDA #$3C
loc_08_A09E:
	STA CHRBank_Regs+3
	LDY Level_Tileset
	DEY
	STY Level_TilesetMinus1
	JSR Player_Update_Sub6
	JSR Player_Update_Sub7
	LDA $03D9
	BEQ loc_08_A0C6
	LDA $1E
	CMP #$03
	BEQ loc_08_A0C6
	DEC $03D9
	LDA #$FF
	STA $0541
	LDA #$0A
	STA Music_Request
loc_08_A0C6:
	LDY #$1C
	LDA #$F8
loc_08_A0CA:
	STA Sprite_RAM,Y
	STA Sprite_RAM+32,Y
	STA Sprite_RAM+64,Y
	STA Sprite_RAM+96,Y
	STA Sprite_RAM+128,Y
	STA Sprite_RAM+160,Y
	STA Sprite_RAM+192,Y
	STA Sprite_RAM+224,Y
	DEY
	DEY
	DEY
	DEY
	BPL loc_08_A0CA
	LDA $0553
	AND #$F0
	SEC
	SBC #$90
	STA $0553
	JSR Player_Update_Sub8
	LDA $F1
	ORA Player_PipeState
	ORA $0542
	ORA $0543
	ORA $053F
	STA a:Objects_Frozen
	BNE loc_08_A10C
	INC $055B
loc_08_A10C:
	LDA Block_ChangeType
	CMP #$01
	BNE loc_08_A14E
	LDA $1E
	CMP #$04
	BNE loc_08_A13F
	LDA $04BD
	SEC
	SBC #$01
	STA $04BD
	LDA $04BE
	SBC #$00
	STA $04BE
	ORA $04BD
	BNE loc_08_A13C
	LDA #<Level_Event544
	STA FarCall_Target
	LDA #>Level_Event544
	STA FarCall_Target+1
	LDA #.bank(Level_Event544)
	JSR FarCall_MapC000
loc_08_A13C:
	JMP loc_08_A14E
loc_08_A13F:
	LDA $0681
	CLC
	ADC #$05
	STA $0681
	INC $03D3
	INC $795A
loc_08_A14E:
	LDA $057B
	LDA #$00
	STA $057B
	LDX #$07
loc_08_A158:
	LDA $0500,X
	BEQ loc_08_A160
	DEC $0500,X
loc_08_A160:
	DEX
	BPL loc_08_A158
	LDA $055D
	BEQ loc_08_A194
	CMP #$01
	BNE loc_08_A18B
	LDY #$0A
	LDA $0541
	CMP #$20
	BCS loc_08_A178
	LDY $04EC
loc_08_A178:
	LDA Objects_State+5
	CMP #$00
	BEQ loc_08_A186
	LDA Objects_ID+5
	CMP #$20
	BEQ loc_08_A18B
loc_08_A186:
	STY Music_Request
	BNE loc_08_A191
loc_08_A18B:
	LDA Frame_Counter
	AND #$03
	BNE loc_08_A194
loc_08_A191:
	DEC $055D
loc_08_A194:
	RTS
Player_Update_Sub3:
	LDA #<Player_SetGraphics
	STA FarCall_Target
	LDA #>Player_SetGraphics
	STA FarCall_Target+1
	LDA #.bank(Player_SetGraphics)
	JMP FarCall_MapC000
Player_Update_Sub4:
	LDA #$1D
	JSR Player_Update_Sub5
	LDA #$00
	STA $0582
	JSR Player_Update_Sub26
	INC $0582
loc_08_A1B2:
	PLA
	PLA
	LDA #$00
	JMP Player_Update_Sub5
Player_Update_Sub5:
	STA Page_C000
	JMP MapPage_C000
Player_Update_Sub6:
	LDA $EB
	BEQ loc_08_A1C4
	RTS
loc_08_A1C4:
	LDA #<Player_Update_Sub40
	STA FarCall_Target
	LDA #>Player_Update_Sub40
	STA FarCall_Target+1
	LDA #.bank(Player_Update_Sub40)
	JMP FarCall_MapC000
Player_Update_Sub7:
	LDA $0555
	BEQ loc_08_A1E5
	LDA #<Player_Update_Sub42
	STA FarCall_Target
	LDA #>Player_Update_Sub42
	STA FarCall_Target+1
	LDA #.bank(Player_Update_Sub42)
	JSR FarCall_MapC000
	PLA
	PLA
loc_08_A1E5:
	RTS
Player_Event567_Data1:
	.byte $00, $3F, $07, $20
Player_Event567_Data2:
	.byte $20, $E0, $10, $00
Player_Event567_Data3:
	.byte $00, $FF, $00, $00, $00
; When $0567 is set: sound effect $10 and the player's position into $84/$85.
Player_Event567:
	LDA Player_PipeState
	BEQ loc_08_A24B
	LDA Sound_RequestSFX1
	ORA #$10
	STA Sound_RequestSFX1
	LDA Player_X
	STA Slope_Ptr
	LDA Player_Y
	AND #$F0
	STA Slope_Ptr+1
	DEC Slope_Ptr+1
	LDA Level_IsVertical
	BNE loc_08_A21B
	LDA Scroll_Y
	STA Camera_Y
	LDA $13
	STA $0535
loc_08_A21B:
	LDA $0373
	BNE loc_08_A225
	LDA #$02
	STA $0373
loc_08_A225:
	AND #$0F
	TAY
	LDA Player_Event567_Data1,Y
	STA $0500
	LDA $056D
	BEQ loc_08_A24B
	LDA #$01
	STA $0500
	LDA a:Player_Y
	CLC
	ADC Player_Event567_Data2,Y
	STA a:Player_Y
	LDA a:Player_YHi
	ADC Player_Event567_Data3,Y
	STA a:Player_YHi
loc_08_A24B:
	RTS
Player_Update_Sub8:
	LDA $0560
	BEQ loc_08_A259
	STA $03C7
	LDA #$00
	STA $0560
loc_08_A259:
	LDA $056E
	BEQ loc_08_A289
	CMP #$0F
	BMI loc_08_A27B
	CMP #$80
	BNE loc_08_A26B
	INC $056D
	BNE loc_08_A281
loc_08_A26B:
	CMP #$40
	BEQ loc_08_A276
	LDA #$C0
	STA $0570
	BNE loc_08_A281
loc_08_A276:
	INC $056B
	BNE loc_08_A281
loc_08_A27B:
	AND #$0F
	TAY
	DEY
	STY Player_Power
loc_08_A281:
	LDA #$00
	STA $056E
	JSR Player_Update_Sub11
loc_08_A289:
	LDA $F1
	ORA $0544
	BNE loc_08_A2C7
	LDA $07AF
	CMP #$03
	BPL loc_08_A2C7
	LDA Gravity_Inverted
	BNE loc_08_A2CD
	LDA $0537
	BNE loc_08_A2CA
	LDA Player_ScreenY
	AND #$F0
	CMP #$C0
	BNE loc_08_A2CA
loc_08_A2A9:
	LDA #$00
	STA Player_Power
	JSR Player_Die
	LDX Player_Current
	LDA $0734,X
	BNE loc_08_A2BE
	LDA #$04
	STA $F1
	BNE loc_08_A2C7
loc_08_A2BE:
	LDA #$C0
	STA $0500
	LDA #$02
	STA $F1
loc_08_A2C7:
	JMP loc_08_A327
loc_08_A2CA:
	JMP loc_08_A2DC
loc_08_A2CD:
	LDA $0537
	BEQ loc_08_A2DC
	LDA Player_ScreenY
	AND #$F0
	CMP #$E0
	BNE loc_08_A2DC
	BEQ loc_08_A2A9
loc_08_A2DC:
	LDA Debug_Unlocked
	CMP #$80
	BEQ loc_08_A30F
	LDA $05D3
	AND #$7F
	BNE loc_08_A327
	LDA $05CE
	ORA $05CF
	ORA $05D0
	BNE loc_08_A30F
	JSR Player_Die
	LDA #$03
	STA $F1
	LDA #$FF
	STA Slope_Ptr
	STA Slope_Ptr+1
loc_08_A302:
	LDA #$01
	STA $056E
	LDA #$50
	STA $0500
	JMP loc_08_A327
loc_08_A30F:
	LDA Player_ScreenX
	CMP #$F8
	BCC loc_08_A327
	LDA Level_IsVertical
	ORA $0547
	BNE loc_08_A327
	JSR Player_Die
	LDA #$01
	STA $F1
	JMP loc_08_A302
loc_08_A327:
	JSR Player_Update_Sub4
	JSR Player_Update_Sub13
	JSR Player_Update_Sub10
	JSR Player_Update_Sub16
	JSR Player_Update_Sub1
	JSR Player_Update_Sub18
	JSR Player_Update_Sub22
	JSR Player_Update_Sub24
	JSR Player_Update_Sub9
	LDA #<Player_Update_Sub34
	STA FarCall_Target
	LDA #>Player_Update_Sub34
	STA FarCall_Target+1
	LDA #.bank(Player_Update_Sub34)
	JSR FarCall_MapC000
	LDA #$00
	STA $0405
	RTS
Player_Update_Sub9:
	LDA $7C20
	BEQ loc_08_A367
	LDA #<Player_Update_Sub31
	STA FarCall_Target
	LDA #>Player_Update_Sub31
	STA FarCall_Target+1
	LDA #.bank(Player_Update_Sub31)
	JMP FarCall_MapC000
loc_08_A367:
	STA $7C1F
	RTS
Player_Update_Sub10:
	LDA #<Player_Update_Sub32
	STA FarCall_Target
	LDA #>Player_Update_Sub32
	STA FarCall_Target+1
	LDA #.bank(Player_Update_Sub32)
	JMP FarCall_MapC000
Player_Update_Sub11:
	LDA #<Player_Update_Sub37
	STA FarCall_Target
	LDA #>Player_Update_Sub37
	STA FarCall_Target+1
	LDA #.bank(Player_Update_Sub37)
	JMP FarCall_MapC000
Player_WalkInput_Data1:
	.byte $FF, $00, $02, $00, $FF, $00, $02, $00, $FF, $00, $02, $00, $FF, $00, $02, $00
	.byte $FF, $00, $02, $00, $FF, $00, $02, $00, $FF, $00, $02, $00, $FF, $00, $02, $00
	.byte $FF, $00, $02, $00, $FF, $00, $02, $00, $FF, $00, $02, $00, $FF, $00, $02, $00
	.byte $FF, $00, $02, $00, $FF, $00, $02, $00, $FF, $01, $01, $00, $FF, $00, $00, $00
	.byte $FF, $00, $00, $00, $FF, $00, $01, $00, $FF, $00, $00, $00, $FF, $00, $00, $00
Player_WalkInput_Data2:
	.byte $60, $E0, $00, $00, $60, $E0, $00, $00, $20, $E0, $00, $00, $20, $E0, $00, $00
	.byte $20, $E0, $00, $00, $20, $E0, $00, $00, $20, $E0, $00, $00, $20, $E0, $00, $00
	.byte $20, $E0, $00, $00, $20, $E0, $00, $00, $60, $E0, $00, $00, $60, $E0, $00, $00
	.byte $60, $E0, $00, $00, $60, $E0, $00, $00, $30, $00, $00, $00, $E0, $30, $80, $00
	.byte $A0, $E0, $C0, $00, $A0, $E0, $20, $00, $D0, $E0, $60, $00, $D0, $E0, $C0, $00
	.byte $10, $F0
Player_Update_Data6:
	.byte $07, $06, $05, $04, $03, $02, $01, $01, $01
Player_SharedData5:
	.byte $00, $02, $04, $08
Player_Update_Data7:
	.byte $40, $80
Player_Update_Sub12:
	LDY #$01
	STY Temp_0E
	LDA $057A
	AND Player_Update_Data7,X
	BNE loc_08_A481
	LDA Level_TilesetMinus1
	CMP #$04
	BNE loc_08_A44F
	LDA Temp_00,X
	CMP #$E2
	BCS loc_08_A462
loc_08_A44F:
	LDA Temp_00,X
	ASL A
	ROL A
	ROL A
	AND #$03
	TAY
	LDA Temp_00,X
	CMP $7CE3,Y
	BCS loc_08_A482
	CMP #$D7
	BNE loc_08_A466
loc_08_A462:
	LDY #$00
	BEQ loc_08_A47F
loc_08_A466:
	TYA
	ORA Temp_02
	TAY
	LDA Tile_TypeTable,Y
	LDY #$00
	CMP Temp_00,X
	BCS loc_08_A47F
	INY
	LDA Temp_00,X
	CMP #$E0
	BEQ loc_08_A47E
	CMP #$E1
	BNE loc_08_A47F
loc_08_A47E:
	INY
loc_08_A47F:
	STY Temp_0E
loc_08_A481:
	CLC
loc_08_A482:
	RTS
Player_Update_Sub13:
	LDA $EF
	STA $0562
	LDA Player_InAir
	STA $0502
	LDA $0547
	BNE loc_08_A49A
	LDA $7C21
	BEQ loc_08_A4A2
	DEC $7C21
loc_08_A49A:
	LDA #$00
	STA Player_XVel
	STA Pad_HeldNow
	STA Pad_PressedNow
loc_08_A4A2:
	LDA $0538
	BEQ loc_08_A4AD
	LDA Pad_PressedNow
	AND #$BF
	STA Pad_PressedNow
loc_08_A4AD:
	LDA $7A6D
	LDY Player_Power
	BEQ loc_08_A4C8
	LDA $0684
	ORA $0538
	ORA $056D
	BNE loc_08_A4C8
	LDA Player_InAir
	BEQ loc_08_A4D6
	LDA $056B
	BEQ loc_08_A4CF
loc_08_A4C8:
	LDA #$00
	STA $0565
	BEQ loc_08_A4F0
loc_08_A4CF:
	LDA $0565
	BNE loc_08_A4ED
	BEQ loc_08_A4F0
loc_08_A4D6:
	LDA #$00
	STA $0565
	LDA $0559
	BEQ loc_08_A4E5
	LDA $055F
	BNE loc_08_A4F0
loc_08_A4E5:
	LDA Pad_HeldNow
	AND #$0F
	CMP #$04
	BNE loc_08_A4F0
loc_08_A4ED:
	STY $0565
loc_08_A4F0:
	LDY #$14
	LDA Player_Power
	BEQ loc_08_A4FD
	LDA $0565
	BNE loc_08_A4FD
	LDY #$0A
loc_08_A4FD:
	STY Temp_09
	LDA #$08
	STA Temp_0A
	JSR Player_DetectTiles
	STA $0600
	STA Temp_00
	LDA $0601
	STA Temp_01
	LDA $057E
	STA $057D
	BEQ loc_08_A534
	LDY #$00
	LDA Temp_00
	CMP #$41
	BEQ loc_08_A531
	CMP #$02
	BEQ loc_08_A531
	CMP #$80
	BEQ loc_08_A531
	INY
	LDA $057E
	BNE loc_08_A531
	STY $057E
loc_08_A531:
	STY $057D
loc_08_A534:
	LDA Temp_00
	AND #$C0
	ASL A
	ROL A
	ROL A
	TAY
	LDA Temp_00
	CMP $7CE7,Y
	BCC loc_08_A55F
	LDA Player_InAir
	ORA $056B
	ORA Player_PipeState
	BNE loc_08_A55F
	STA Player_XVel
	STA Pad_PressedNow
	LDA #$01
	STA $057B
	CLC
	ADC Player_X
	STA Player_X
	BCC loc_08_A55F
	INC Player_XHi
loc_08_A55F:
	LDA Level_TilesetMinus1
	ASL A
	ASL A
	STA Temp_02
	LDX #$00
	JSR Player_Update_Sub12
	BCS loc_08_A570
	TYA
	BNE loc_08_A5C4
loc_08_A570:
	LDA $056B
	BEQ loc_08_A5D9
	LDA Player_InAir
	BNE loc_08_A57D
	BCS loc_08_A5D9
	BCC loc_08_A5BD
loc_08_A57D:
	BCS loc_08_A583
	LDA Player_YVel
	BMI loc_08_A594
loc_08_A583:
	ROR A
	STA Temp_0F
	LDX #$01
	JSR Player_Update_Sub12
	BCS loc_08_A590
	TYA
	BEQ loc_08_A5BD
loc_08_A590:
	LDA Temp_0F
	BMI loc_08_A5C4
loc_08_A594:
	LDY Player_YVel
	CPY #$F4
	BPL loc_08_A59C
	LDY #$F4
loc_08_A59C:
	LDA Frame_Counter
	AND #$07
	BNE loc_08_A5A3
	INY
loc_08_A5A3:
	STY Player_YVel
	LDA Pad_PressedNow
	AND #$7F
	STA Pad_PressedNow
	LDA Pad_HeldNow
	TAY
	AND #$F7
	STA Pad_HeldNow
	TYA
	AND #$88
	CMP #$88
	BNE loc_08_A5D9
	LDA #$CC
	STA Player_YVel
loc_08_A5BD:
	LDY #$00
	STY $056C
	BEQ loc_08_A5CB
loc_08_A5C4:
	LDY Temp_0E
	CPY $056B
	BEQ loc_08_A5D9
loc_08_A5CB:
	TYA
	ORA $056B
	STY $056B
	CMP #$02
	BEQ loc_08_A5D9
	JSR Player_Update_Sub2
loc_08_A5D9:
	LDA $EF
	AND #$7F
	STA $EF
	LDY Level_TilesetMinus1
	LDA #$43
	SEC
	SBC Temp_00
	BEQ loc_08_A5FE
	CPY #$04
	BEQ loc_08_A5F1
	CPY #$01
	BNE loc_08_A631
loc_08_A5F1:
	CMP #$01
	BEQ loc_08_A5FE
	LDA #$9A
	SEC
	SBC Temp_00
	CMP #$04
	BCS loc_08_A631
loc_08_A5FE:
	LDA $1E
	CMP #$04
	BEQ loc_08_A631
	LDA Pad_PressedNow
	AND #$08
	BEQ loc_08_A631
	LDA Player_InAir
	BNE loc_08_A631
	LDY #$01
	LDA $0375
	BEQ loc_08_A617
	LDY #$03
loc_08_A617:
	STY $03C7
	LDY #$00
	STY $0713
	STY Player_XVel
	LDA Player_X
	AND #$08
	BEQ loc_08_A629
	LDY #$10
loc_08_A629:
	TYA
	CLC
	ADC Player_X
	AND #$F0
	STA Player_X
loc_08_A631:
	LDA $056B
	ORA $0684
	ORA $056D
	BNE loc_08_A656
	LDA Temp_00
	JSR Player_Update_Sub14
	BNE loc_08_A656
	LDA $0561
	BNE loc_08_A660
	LDA Pad_HeldNow
	AND #$0C
	BEQ loc_08_A656
	LDY Player_InAir
	BNE loc_08_A660
	AND #$08
	BNE loc_08_A660
loc_08_A656:
	LDA #$00
	STA $0561
	STA $055E
	BEQ loc_08_A6DE
loc_08_A660:
	LDA $055E
	BEQ loc_08_A66E
	LDA Player_YVel
	BMI loc_08_A6DE
	LDA #$00
	STA $055E
loc_08_A66E:
	LDA #$01
	STA $0561
	LDA #$00
	STA Player_XVel
	STA Player_YVel
	LDY #$10
	LDA Pad_HeldNow
	AND #$0C
	BEQ loc_08_A6A1
	AND #$08
	BEQ loc_08_A69F
	LDY #$10
	LDA Player_Power
	BEQ loc_08_A68D
	LDY #$00
loc_08_A68D:
	STY Temp_09
	LDA #$08
	STA Temp_0A
	JSR Player_DetectTiles
	JSR Player_Update_Sub14
	BNE loc_08_A6A1
	LDY #$F0
	STY Player_InAir
loc_08_A69F:
	STY Player_YVel
loc_08_A6A1:
	LDY #$10
	LDA Pad_HeldNow
	AND #$03
	BEQ loc_08_A6B1
	AND #$02
	BEQ loc_08_A6AF
	LDY #$F0
loc_08_A6AF:
	STY Player_XVel
loc_08_A6B1:
	LDA $0561
	BEQ loc_08_A6D2
	LDA Pad_PressedNow
	BPL loc_08_A6C5
	LDA #$00
	STA $0561
	INC $055E
	JMP loc_08_AA33
loc_08_A6C5:
	LDA Player_InAir
	BNE loc_08_A6D2
	LDA Pad_HeldNow
	AND #$0C
	BNE loc_08_A6D2
	STA $0561
loc_08_A6D2:
	JSR Player_LimitSpeedX
	JSR Player_MoveY
	JSR Player_ClimbAnim
	JMP Player_Update_Sub3
loc_08_A6DE:
	LDA $055F
	BEQ loc_08_A6EB
	LDA Player_XVel
	CLC
	ADC $055F
	STA Player_XVel
loc_08_A6EB:
	JSR Player_LimitSpeedX
	LDA $055F
	BEQ loc_08_A6FB
	LDA Player_XVel
	SEC
	SBC $055F
	STA Player_XVel
loc_08_A6FB:
	LDA #$00
	STA $055F
	LDY #$02
	LDA Player_XVel
	BPL loc_08_A70A
	JSR Math_Negate
	DEY
loc_08_A70A:
	BNE loc_08_A70D
	TAY
loc_08_A70D:
	STA Temp_02
	STY $0569
	LDA Player_InAir
	BEQ loc_08_A741
	LDA Player_YHi
	BPL loc_08_A722
	LDA Player_Y
	BMI loc_08_A722
	LDA Player_YVel
	BMI loc_08_A741
loc_08_A722:
	LDA Level_IsVertical
	BNE loc_08_A73E
	LDA Gravity_Inverted
	BEQ loc_08_A73E
	LDA Player_YVel
	BPL loc_08_A73E
	LDA Player_YHi
	CMP #$01
	BCC loc_08_A73E
	LDA Player_Y
	AND #$F0
	CMP #$E0
	BCS loc_08_A741
loc_08_A73E:
	JSR Player_MoveY
loc_08_A741:
	JSR Player_Update_Sub15
	LDA Player_Power
	LDY $056B
	BEQ loc_08_A74E
	CLC
	ADC #$07
loc_08_A74E:
	ASL A
	TAY
	LDA Player_MoveByMode,Y
	STA Temp_00
	LDA Player_Update_Data8,Y
	STA Temp_01
	LDA #$00
	STA $04BF
	LDA Debug_Unlocked
	CMP #$80
	BNE loc_08_A77D
	LDY Player_Current
	LDA a:Pad_Held,Y
	AND #$20
	BEQ loc_08_A77D
	LDA #<Player_Update_Sub44
	STA FarCall_Target
	LDA #>Player_Update_Sub44
	STA FarCall_Target+1
	LDA #.bank(Player_Update_Sub44)
	JSR FarCall_MapC000
loc_08_A77D:
	JMP (Temp_00)
Player_MoveByMode:
Player_Update_Data8 = * + 1
	.word Player_MoveMode00
	.word Player_MoveMode01
	.word Player_MoveMode02
	.word Player_MoveMode03
	.word Player_MoveMode04
	.word Player_MoveMode05
	.word Player_MoveMode02
	.word Player_MoveMode07
	.word Player_MoveMode07
	.word Player_MoveMode09
	.word Player_MoveMode07
	.word Player_MoveMode0B
	.word Player_MoveMode0C
	.word Player_MoveMode09
Player_MoveMode00:
	JSR Player_SelectSpeed
	JSR Player_StartJump
	JSR Player_CarryFrame
	LDA $0580
	LSR A
	BCS loc_08_A7BF
	LDA $0404
	BNE loc_08_A7BF
	LDA Player_InAir
	BEQ loc_08_A7BF
	LDA #$40
	LDY $0564
	BEQ loc_08_A7BD
	LDA #$4E
loc_08_A7BD:
	STA $EE
loc_08_A7BF:
	RTS
Player_Update_Sub14:
	PHA
	LDA Level_Tileset
	CMP #$02
	BNE loc_08_A7DA
	PLA
	PHA
	SEC
	SBC #$88
	CMP #$02
	BCC loc_08_A7DE
	PLA
	PHA
	SEC
	SBC #$9B
	CMP #$09
	BCC loc_08_A7DE
loc_08_A7DA:
	PLA
	CMP #$85
	RTS
loc_08_A7DE:
	PLA
	LDA #$00
	RTS
Player_MoveMode07:
	JSR Player_AccelX
	JSR Player_SwimInput
	JSR Player_AirFlapInput
	JMP Player_CarryFrame
Player_MoveMode01:
	JSR Player_SelectSpeed
	JSR Player_StartJump
	JSR Player_Gravity
	JMP Player_CarryFrame
Player_MoveMode02:
	JSR Player_SelectSpeed
	JSR Player_StartJump
	JSR Player_Gravity
	JSR Player_AttackAnim
	JMP Player_CarryFrame
Player_MoveMode09:
	LDA $056D
	BNE Player_MoveMode07
	JSR Player_AccelX
	JSR Player_SwimInput
	JSR Player_AirFlapInput
	JSR Player_AttackAnim
	JMP Player_CarryFrame
Player_MoveMode03:
	JSR Player_SelectSpeed
	JSR Player_StartJump
	JSR Player_GravityJumpHold
	JSR Player_AttackInput
	JMP Player_CarryFrame
Player_MoveMode04:
	JSR Player_SelectSpeed
	JSR Player_StartJump
	JSR Player_Gravity
	JSR Player_AttackAnim
	JMP Player_CarryFrame
Player_MoveMode0B_Data1:
	.byte $07, $07
Player_MoveMode0B_Data2:
	.byte $24, $12, $21
Player_MoveMode0B_Data3:
	.byte $02, $02, $02, $01, $00, $01, $02, $02
Player_MoveMode0B_Data4:
	.byte $10, $F0
Player_MoveMode0B:
	LDA $0547
	BEQ loc_08_A855
	LDA #$84
	STA Pad_HeldNow
	BNE loc_08_A85C
loc_08_A855:
	LDA $056D
	BNE Player_MoveMode07
	LDX #$FF
loc_08_A85C:
	LDA Pad_HeldNow
	AND #$0C
	BEQ loc_08_A888
	STA Player_InAir
	LSR A
	LSR A
	LSR A
	TAX
	LDA Player_MoveMode0B_Data4,X
	BPL loc_08_A874
	LDY $0537
	BPL loc_08_A874
	LDA #$00
loc_08_A874:
	LDY Pad_HeldNow
	BPL loc_08_A879
	ASL A
loc_08_A879:
	CMP #$E1
	BCC loc_08_A883
	LDY Player_InAir
	BNE loc_08_A883
	LDA #$E0
loc_08_A883:
	STA Player_YVel
	JMP loc_08_A895
loc_08_A888:
	LDY Player_YVel
	BEQ loc_08_A895
	INY
	LDA Player_YVel
	BMI loc_08_A893
	DEY
	DEY
loc_08_A893:
	STY Player_YVel
loc_08_A895:
	LDA Pad_HeldNow
	AND #$03
	BEQ loc_08_A8AB
	LSR A
	TAY
	LDA Player_MoveMode0B_Data4,Y
	LDY Pad_HeldNow
	BPL loc_08_A8A5
	ASL A
loc_08_A8A5:
	STA Player_XVel
	LDX #$02
	BNE loc_08_A8C3
loc_08_A8AB:
	LDY Player_XVel
	BEQ loc_08_A8BB
	INY
	LDA Player_XVel
	BMI loc_08_A8B6
	DEY
	DEY
loc_08_A8B6:
	STY Player_XVel
	JMP loc_08_A8C3
loc_08_A8BB:
	LDA Player_InAir
	BNE loc_08_A8C3
	LDA #$15
	BNE loc_08_A8F9
loc_08_A8C3:
	TXA
	BMI loc_08_A8EF
	LDA Frame_Counter
	LSR A
	LSR A
	LDY #$00
	BIT Pad_HeldNow
	BMI loc_08_A8D2
	LSR A
	INY
loc_08_A8D2:
	AND #$07
	TAY
	BNE loc_08_A8E6
	LDA Frame_Counter
	AND Player_MoveMode0B_Data1,Y
	BNE loc_08_A8E6
	LDA Sound_RequestSFX1
	ORA #$04
	STA Sound_RequestSFX1
loc_08_A8E6:
	LDA Player_MoveMode0B_Data2,X
	CLC
	ADC Player_MoveMode0B_Data3,Y
	BNE loc_08_A8F9
loc_08_A8EF:
	LDY #$1F
	LDA Frame_Counter
	AND #$08
	BEQ loc_08_A8F8
	INY
loc_08_A8F8:
	TYA
loc_08_A8F9:
	STA $EE
	RTS
Player_MoveMode05:
	JSR Player_SelectSpeed
	JSR Player_StartJump
	JSR Player_GravityJumpHold
	JMP Player_CarryFrame
Player_MoveMode0C:
	JSR Player_AccelX
	JSR Player_SwimInput
	JSR Player_AirFlapInput
	JMP Player_CarryFrame
Player_SelectSpeed_Data1:
	.byte $00, $16, $15, $14, $13, $12, $11, $10, $0F, $0E, $0D
; Picks the speed table entry ($0539, B held, or $0693).
Player_SelectSpeed:
	LDA $0539
	BEQ loc_08_A931
	INC $056A
	LDY #$0A
	BIT Pad_HeldNow
	BVC loc_08_A936
	LDY #$01
	BNE loc_08_A936
loc_08_A931:
	LDY $0693
	BEQ loc_08_A93D
loc_08_A936:
	LDA Player_SelectSpeed_Data1,Y
	TAY
	JMP loc_08_A95E
loc_08_A93D:
	LDY #$18
	BIT Pad_HeldNow
	BVC loc_08_A95E
	LDA Player_InAir
	ORA $0538
	BNE loc_08_A953
	LDA Temp_02
	CMP #$28
	BMI loc_08_A953
	INC $0571
loc_08_A953:
	LDY #$28
	LDA $03C6
	CMP #$7F
	BNE loc_08_A95E
	LDY #$38
loc_08_A95E:
	STY Temp_0D
loc_08_A960:
	LDY $057F
	BEQ loc_08_A973
	INC $056A
	DEY
	TYA
	ASL A
	ASL A
	ASL A
	CLC
	ADC #$40
	TAY
	BNE loc_08_A979
loc_08_A973:
	LDA Player_Power
	ASL A
	ASL A
	ASL A
	TAY
loc_08_A979:
	BIT Pad_HeldNow
	BVC Player_WalkInput
	INY
	INY
	INY
	INY
; Left/right on the pad, or slowing down when neither is held on the ground.
Player_WalkInput:
	LDA Pad_HeldNow
	AND #$03
	BNE loc_08_A993
	LDA Player_InAir
	BNE loc_08_A9DC
	LDA Player_XVel
	BEQ loc_08_A9DC
	BMI loc_08_A9AE
	BPL loc_08_A9C6
loc_08_A993:
	INY
	INY
	AND $0569
	BNE loc_08_A9A8
	DEY
	LDA Temp_02
	CMP Temp_0D
	BEQ loc_08_A9DC
	BMI loc_08_A9A8
	LDA Player_InAir
	BNE loc_08_A9DC
	DEY
loc_08_A9A8:
	LDA Pad_HeldNow
	AND #$01
	BNE loc_08_A9C6
loc_08_A9AE:
	LDA #$00
	SEC
	SBC Player_WalkInput_Data2,Y
	STA Temp_00
	LDA Player_WalkInput_Data1,Y
	EOR #$FF
	STA Temp_01
	LDA Temp_00
	BNE loc_08_A9D0
	INC Temp_01
	JMP loc_08_A9D0
loc_08_A9C6:
	LDA Player_WalkInput_Data2,Y
	STA Temp_00
	LDA Player_WalkInput_Data1,Y
	STA Temp_01
loc_08_A9D0:
	LDA Temp_00
	CLC
	ADC $0553
	LDA Player_XVel
	ADC Temp_01
	STA Player_XVel
loc_08_A9DC:
	RTS
Player_AccelX:
	LDY #$38
	LDA #$08
	STA Temp_0D
	LDA Player_InAir
	BEQ loc_08_A9EF
	LDA #$18
	STA Temp_0D
	INY
	INY
	INY
	INY
loc_08_A9EF:
	LDA Player_InAir
	PHA
	LDA #$00
	STA Player_InAir
	JSR Player_WalkInput
	LDA $03D1
	BEQ loc_08_AA10
	LDA Player_XVel
	CMP #$06
	BMI loc_08_AA08
	LDA #$06
	BNE loc_08_AA0E
loc_08_AA08:
	CMP #$FA
	BPL loc_08_AA10
	LDA #$FA
loc_08_AA0E:
	STA Player_XVel
loc_08_AA10:
	PLA
	STA Player_InAir
	RTS
Player_SharedData6:
	.byte $D0, $CE, $CC, $CA, $CA, $CA
; A pressed on the ground (or within $0404's grace frames) starts a jump.
Player_StartJump:
	LDA $0404
	BEQ loc_08_AA22
	DEC $0404
loc_08_AA22:
	LDA Pad_PressedNow
	AND #$80
	STA Temp_00
	BEQ loc_08_AA95
	LDA $0404
	BNE loc_08_AA33
	LDA Player_InAir
	BNE loc_08_AA95
loc_08_AA33:
	LDA #$01
	LDX Player_Power
	BNE loc_08_AA3B
	LDA #$80
loc_08_AA3B:
	STA Sound_RequestSFX1
	LDA $0541
	BEQ loc_08_AA5E
	LDA $03C6
	CMP #$7F
	BEQ loc_08_AA5E
	LDA $0684
	BNE loc_08_AA5E
	LDA Player_Power
	BEQ loc_08_AA5E
	CMP #$04
	BEQ loc_08_AA5E
	STA Player_InAir
	LDA #$00
	STA $0404
loc_08_AA5E:
	LDA Player_XVel
	BPL loc_08_AA65
	JSR Math_Negate
loc_08_AA65:
	LSR A
	LSR A
	LSR A
	LSR A
	TAX
	LDA #$C8
	SEC
	SBC Player_SharedData5,X
	STA Player_YVel
	LDA #$01
	STA Player_InAir
	LDA #$00
	STA a:$00F0
	STA $0404
	LDA $03C6
	CMP #$7F
	BNE loc_08_AA95
	LDY Player_Power
	CPY #$05
	BEQ loc_08_AA95
	LDA $0564
	BNE loc_08_AA95
	LDA #$80
	STA $0564
loc_08_AA95:
	LDA Player_InAir
	BNE loc_08_AAAC
	LDY Player_Power
	LDA Player_SharedData1,Y
	AND #$01
	BNE loc_08_AB20
	LDA #$00
	STA $0564
	JMP loc_08_AB20
Player_SharedData7:
	.byte $05, $01
loc_08_AAAC:
	LDY $05E0
	LDA Player_SharedData7,Y
	TAY
	LDA Player_YVel
	BPL loc_08_AB35
loc_08_AAB7:
	CMP #$E0
	BPL loc_08_AAC8
	LDA $056F
	BNE loc_08_AACD
	LDA Pad_HeldNow
	BPL loc_08_AAC8
	LDY #$01
	BNE loc_08_AACD
loc_08_AAC8:
	LDA #$00
	STA $056F
loc_08_AACD:
	TYA
	CLC
	ADC Player_YVel
	STA Player_YVel
	LDA $F0
	BEQ loc_08_AAD9
	DEC $F0
loc_08_AAD9:
	LDX Player_Power
	LDA Player_SharedData1,X
	AND #$01
	BEQ loc_08_AAF0
	LDA Pad_HeldNow
	AND #$80
	BEQ loc_08_AAF0
	LDA $F0
	BNE loc_08_AAF0
	LDA #$10
	STA $F0
loc_08_AAF0:
	LDA $F0
	BEQ loc_08_AB20
	LDA Player_YVel
	CMP #$E8
	BMI loc_08_AB20
	LDY #$E8
	LDA $0564
	BEQ loc_08_AB0F
	CMP #$0F
	BCS loc_08_AB1E
	LDY #$F0
	AND #$08
	BNE loc_08_AB1E
	LDY #$00
	BEQ loc_08_AB1E
loc_08_AB0F:
	JSR Player_SharedSub1
	STA Temp_00
	LDA Player_YVel
	BMI loc_08_AB20
	CMP Temp_00
	BCC loc_08_AB20
	LDY Temp_00
loc_08_AB1E:
	STY Player_YVel
loc_08_AB20:
	LDA $0693
	BEQ loc_08_AB34
	LSR A
	TAY
	LDA Player_YVel
	BPL loc_08_AB34
	CMP Player_SharedData6,Y
	BMI loc_08_AB34
	LDA #$20
	STA Player_YVel
loc_08_AB34:
	RTS
loc_08_AB35:
	LDA #$00
	STA $05E0
	JMP loc_08_AAB7
Player_SharedSub1:
	LDA #$10
	LDY Player_Power
	CPY #$05
	BNE loc_08_AB47
	LDA #$08
loc_08_AB47:
	RTS
Player_SwimInput_Data1:
	.byte $E0, $F6, $A0, $E2
Player_SwimInput_Data2:
	.byte $20, $0A, $60, $1E
; A pressed: a stroke (sound effect 4), upward speed by $03D1 and whether in the air.
Player_SwimInput:
	LDA Pad_PressedNow
	BPL loc_08_AB85
	LDA Sound_RequestSFX1
	ORA #$04
	STA Sound_RequestSFX1
	LDA $03D1
	BEQ loc_08_AB6B
	LDY #$01
	LDA Player_InAir
	BNE loc_08_AB72
	LDY #$03
	BNE loc_08_AB72
loc_08_AB6B:
	LDA Pad_HeldNow
	AND #$0C
	LSR A
	LSR A
	TAY
loc_08_AB72:
	LDA Player_InAir
	BNE loc_08_AB7D
	LDA Player_SwimInput_Data1,Y
	STA Player_InAir
	BNE loc_08_AB83
loc_08_AB7D:
	LDA Player_YVel
	SEC
	SBC Player_SwimInput_Data2,Y
loc_08_AB83:
	STA Player_YVel
loc_08_AB85:
	LDA Player_InAir
	BEQ loc_08_ABB7
	LDA Player_YVel
	BMI loc_08_AB93
	LDA Frame_Counter
	AND #$02
	BNE loc_08_AB95
loc_08_AB93:
	INC Player_YVel
loc_08_AB95:
	LDY #$20
	LDA Player_YVel
	BPL loc_08_ABAE
	LDY $0537
	BPL loc_08_ABAC
	LDY a:Player_ScreenY
	CPY #$F8
	BCS loc_08_ABAC
	CLC
	ADC #$10
	STA Player_YVel
loc_08_ABAC:
	LDY #$E0
loc_08_ABAE:
	CLC
	ADC #$20
	CMP #$40
	BCC loc_08_ABB7
	STY Player_YVel
loc_08_ABB7:
	RTS
; A pressed in the air: counts presses in $056C.
Player_AirFlapInput:
	LDA Player_InAir
	BEQ loc_08_ABF5
	LDA Pad_PressedNow
	BPL loc_08_ABD3
	LDA $056C
	BNE loc_08_ABD0
loc_08_ABC5:
	LDA #$00
	STA $056C
	STA $0575
	STA $056A
loc_08_ABD0:
	INC $056C
loc_08_ABD3:
	LDA $056C
	BNE loc_08_ABF6
	LDA Player_XVel
	BNE loc_08_ABE6
	LDA Frame_Counter
	AND #$30
	LSR A
	LSR A
	LSR A
	LSR A
	STA $EC
loc_08_ABE6:
	LDY $EC
	LDA Player_Power
	BNE loc_08_ABF0
	INY
	INY
	INY
	INY
loc_08_ABF0:
	LDA Player_AirFlapInput_Data2,Y
	STA $EE
loc_08_ABF5:
	RTS
loc_08_ABF6:
	LDA $0575
	CMP #$06
	BCC loc_08_AC04
	DEC $056C
	BNE loc_08_ABC5
	LDA #$05
loc_08_AC04:
	LDY Player_Power
	BNE loc_08_AC0B
	CLC
	ADC #$06
loc_08_AC0B:
	TAY
	LDA Player_AirFlapInput_Data1,Y
	STA $EE
	RTS
Player_CarryFrame:
	LDA $056D
	BEQ loc_08_AC1A
	JSR Player_SetCarryFrame
loc_08_AC1A:
	RTS
Player_Update_Sub15:
	LDA Player_XVel
	BPL loc_08_AC22
	JSR Math_Negate
loc_08_AC22:
	LSR A
	LSR A
	LSR A
	TAY
	INC $056A
	LDA $056A
	CMP Player_Update_Data6,Y
	BMI loc_08_AC45
	LDA #$00
	STA $056A
	INC $EC
	INC $0575
	LDA $EC
	CMP #$04
	BMI loc_08_AC45
	LDA #$00
	STA $EC
loc_08_AC45:
	LDA Pad_HeldNow
	AND #$03
	BNE loc_08_AC53
	LDA Player_XVel
	BNE loc_08_AC53
	LDA #$02
	STA $EC
loc_08_AC53:
	LDA $0507
	BNE loc_08_AC68
	LDA Pad_HeldNow
	AND #$03
	BEQ loc_08_AC68
	LDY #$00
	AND #$02
	BNE loc_08_AC66
	LDY #$40
loc_08_AC66:
	STY $EF
loc_08_AC68:
	LDA Player_Power
	ASL A
	ASL A
	ORA $EC
	TAY
	LDA Player_SharedData2,Y
	STA $EE
	LDA $056B
	BNE loc_08_ACA0
	LDA Player_XVel
	CLC
	ADC #$01
	CMP #$03
	BCC loc_08_ACA0
	LDA $0569
	AND Pad_HeldNow
	BEQ loc_08_ACA0
	LDY Player_Power
	BEQ loc_08_AC8F
	LDY #$01
loc_08_AC8F:
	LDA Player_InAir
	BNE loc_08_ACA0
	LDA Sound_RequestSFX3
	ORA #$80
	STA Sound_RequestSFX3
	LDA Player_Update_Data3,Y
	STA $EE
loc_08_ACA0:
	LDA $0565
	BEQ loc_08_ACB2
	LDY Player_Power
	LDA Player_SharedData1,Y
	AND #$01
	TAY
	LDA Player_Update_Data4,Y
	STA $EE
loc_08_ACB2:
	LDA $0538
	BEQ loc_08_ACD0
	LDA Player_InAir
	BNE loc_08_ACC1
	LDA Pad_HeldNow
	AND #$0B
	BEQ Player_SetCarryFrame
loc_08_ACC1:
	LDA #$00
	STA $0538
Player_SetCarryFrame:
	LDA #$31
	LDY Player_Power
	BNE loc_08_ACCE
	LDA #$33
loc_08_ACCE:
	STA $EE
loc_08_ACD0:
	RTS
Player_ClimbAnim:
	LDA $0561
	BEQ loc_08_ACF2
	LDA Player_Power
	ASL A
	CLC
	ADC $057E
	TAY
	LDA Player_SharedData4,Y
	STA $EE
	LDA Pad_HeldNow
	AND #$0F
	BEQ loc_08_ACF2
	LDA Frame_Counter
	AND #$08
	ASL A
	ASL A
	ASL A
	STA $EF
loc_08_ACF2:
	RTS
; Gravity in the air, lighter while A is held.
Player_GravityJumpHold:
	LDA $0580
	LSR A
	BCS loc_08_AD73
	LDA $0404
	BNE loc_08_AD73
	LDA Player_InAir
	BEQ loc_08_AD73
	LDA $0565
	BNE loc_08_AD56
	LDA Pad_HeldNow
	BPL loc_08_AD2D
	LDA Sound_RequestSFX1
	CMP #$01
	BEQ loc_08_AD23
	LDA $0564
	BNE loc_08_AD1B
	LDA Player_YVel
	BMI loc_08_AD23
loc_08_AD1B:
	LDA Sound_RequestSFX
	ORA #$B0
	STA Sound_RequestSFX
loc_08_AD23:
	LDA $0501
	BNE loc_08_AD2D
	LDA #$0A
	STA $0501
loc_08_AD2D:
	LDA $0501
	LSR A
	LSR A
	STA Temp_00
	LDA #$00
	LDY $0564
	BNE loc_08_AD3D
	LDA #$06
loc_08_AD3D:
	LDY Player_YVel
	BMI loc_08_AD44
	CLC
	ADC #$03
loc_08_AD44:
	LDY Player_Power
	CPY #$05
	BNE loc_08_AD4D
	CLC
	ADC #$06
loc_08_AD4D:
	CLC
	ADC Temp_00
	TAY
	LDA Player_GravityJumpHold_Data1,Y
	STA $EE
loc_08_AD56:
	LDA $0564
	ORA a:$00F0
	BEQ loc_08_AD73
	LDY #$FF
	LDA Player_XVel
	BPL loc_08_AD69
	LDY #$01
	JSR Math_Negate
loc_08_AD69:
	CMP #$18
	BMI loc_08_AD73
	TYA
	CLC
	ADC Player_XVel
	STA Player_XVel
loc_08_AD73:
	RTS
Player_Gravity:
	LDA $0580
	LSR A
	BCS loc_08_AD99
	LDA $0404
	BNE loc_08_AD99
	LDA Player_InAir
	BEQ loc_08_AD99
	LDA $0565
	BNE loc_08_AD99
	LDA #$38
	LDY $0564
	BNE loc_08_AD97
	LDA #$4F
	LDY Player_YVel
	BMI loc_08_AD97
	LDA #$06
loc_08_AD97:
	STA $EE
loc_08_AD99:
	RTS
; B pressed: starts the attack timer $0507 (with sound effect $B0).
Player_AttackInput:
	LDA $053C
	BNE loc_08_ADE3
	LDA Pad_HeldNow
	AND #$04
	BNE loc_08_ADE2
	BIT Pad_PressedNow
	BVC loc_08_ADBB
	LDA $0507
	BNE loc_08_ADBB
	LDA #$12
	STA $0507
	LDA Sound_RequestSFX
	ORA #$B0
	STA Sound_RequestSFX
loc_08_ADBB:
	LDA $0507
	BEQ loc_08_ADE2
	LSR A
	LSR A
	TAY
	LDA Player_InAir
	BEQ loc_08_ADCC
	INY
	INY
	INY
	INY
	INY
loc_08_ADCC:
	LDA Player_AttackInput_Data1,Y
	STA $EE
	LDA $0507
	CMP #$0B
	BEQ loc_08_ADDC
	CMP #$03
	BNE loc_08_ADE2
loc_08_ADDC:
	LDA $EF
	EOR #$40
	STA $EF
loc_08_ADE2:
	RTS
loc_08_ADE3:
	LDA #$00
	STA $053C
	RTS
Player_AttackAnim:
	LDA $0503
	BEQ loc_08_ADFD
	LSR A
	LSR A
	LDY Player_InAir
	BEQ loc_08_ADF7
	CLC
	ADC #$03
loc_08_ADF7:
	TAY
	LDA Player_AttackAnim_Data1,Y
	STA $EE
loc_08_ADFD:
	RTS
Player_Update_Sub16:
	LDA a:Player_ScreenX
	ORA a:Player_ScreenY
	BEQ loc_08_ADFD
	LDA Level_IsVertical
	BEQ loc_08_AE0E
	JMP loc_08_AF92
loc_08_AE0E:
	LDA $06D5
	BEQ loc_08_AE16
	JMP loc_08_AEB5
loc_08_AE16:
	LDY $05DC
	BEQ loc_08_AE37
	BMI loc_08_AE37
	LDA $79A7
	PHA
	SEC
	SBC Scroll_X
	STA $077A
	PLA
	STA Scroll_X
	LDA $79A5
	STA Scroll_XHi
	LDA $79A2
	STA $5B
	JMP loc_08_AEEF
loc_08_AE37:
	LDA Player_X
	SEC
	SBC Scroll_X
	BPL loc_08_AE7C
	LDA Scroll_XHi
	STA Temp_00
	LDA #$80
	CLC
	ADC Scroll_X
	STA Temp_01
	BCC loc_08_AE4D
	INC Temp_00
loc_08_AE4D:
	LDA Player_XHi
	CMP Temp_00
	BMI loc_08_AEB5
	LDA Player_X
	SEC
	SBC Temp_01
	BEQ loc_08_AEB5
	BMI loc_08_AEB5
	STA $077A
	CLC
	ADC Scroll_X
	STA Scroll_X
	BCC loc_08_AE68
	INC Scroll_XHi
loc_08_AE68:
	LDA #$00
	STA $5B
	LDA Scroll_XHi
	CMP $22
	BMI loc_08_AEB5
	LDA #$00
	STA Scroll_X
	STA $077A
	JMP loc_08_AEB5
loc_08_AE7C:
	LDA Scroll_XHi
	STA Temp_00
	LDA #$70
	CLC
	ADC Scroll_X
	STA Temp_01
	BCC loc_08_AE8B
	INC Temp_00
loc_08_AE8B:
	LDA Temp_00
	CMP Player_XHi
	BMI loc_08_AEB5
	LDA Player_X
	SEC
	SBC Temp_01
	BPL loc_08_AEB5
	STA $077A
	CLC
	ADC Scroll_X
	STA Scroll_X
	BCS loc_08_AEA4
	DEC Scroll_XHi
loc_08_AEA4:
	LDA #$01
	STA $5B
	LDA Scroll_XHi
	BPL loc_08_AEB5
	LDA #$00
	STA Scroll_XHi
	STA Scroll_X
	STA $077A
loc_08_AEB5:
	LDA Player_ScreenX
	LDY Player_XVel
	BMI loc_08_AEC4
	CMP #$E8
	BCC loc_08_AEEF
	LDA #$E8
	JMP loc_08_AECA
loc_08_AEC4:
	CMP #$11
	BCS loc_08_AEEF
	LDA #$10
loc_08_AECA:
	STA Player_ScreenX
	LDY #$00
	SEC
	SBC Player_X
	BPL loc_08_AED5
	LDY #$FF
loc_08_AED5:
	CLC
	ADC Player_X
	STA Player_X
	BCC loc_08_AEDD
	INY
loc_08_AEDD:
	TYA
	CLC
	ADC Player_XHi
	STA Player_XHi
	LDA Player_XVel
	PHP
	AND #$0F
	PLP
	BPL loc_08_AEED
	ORA #$F0
loc_08_AEED:
	STA Player_XVel
loc_08_AEEF:
	LDA $03D5
	BEQ loc_08_AEFB
	CMP #$01
	BEQ loc_08_AF3F
	JMP loc_08_AF87
loc_08_AEFB:
	LDA $05DC
	BEQ loc_08_AF2D
Player_Update_Sub17:
	LDA $79A8
	PHA
	SEC
	SBC Scroll_Y
	STA $0779
	PLA
	STA Scroll_Y
	STA Camera_Y
	LDA Player_InAir
	BEQ loc_08_AF2C
	LDA $0561
	ORA $05DE
	BNE loc_08_AF2C
	LDA $0779
	BPL loc_08_AF23
	DEC Player_YHi
loc_08_AF23:
	CLC
	ADC Player_Y
	STA Player_Y
	BCC loc_08_AF2C
	INC Player_YHi
loc_08_AF2C:
	RTS
loc_08_AF2D:
	LDA Scroll_Y
	CMP #$EF
	BNE loc_08_AF3F
	LDA $0564
	ORA $0561
	PHP
	LDA #$EF
	PLP
	BEQ loc_08_AF89
loc_08_AF3F:
	LDA Player_Y
	SEC
	SBC Camera_Y
	STA Temp_00
	LDA Player_YHi
	SBC $0535
	BMI loc_08_AF59
	LDA Temp_00
	SEC
	SBC #$30
	BCS loc_08_AF6B
	CMP #$FC
	BCS loc_08_AF5B
loc_08_AF59:
	LDA #$FC
loc_08_AF5B:
	STA $0779
	CLC
	ADC Scroll_Y
	BCS loc_08_AF68
	LDA #$00
	STA $0779
loc_08_AF68:
	JMP loc_08_AF85
loc_08_AF6B:
	LDA Temp_00
	SEC
	SBC #$58
	BCC loc_08_AF87
	STA $0779
	CLC
	ADC Scroll_Y
	BCS loc_08_AF7E
	CMP #$EF
	BCC loc_08_AF85
loc_08_AF7E:
	LDA #$00
	STA $0779
	LDA #$EF
loc_08_AF85:
	STA Scroll_Y
loc_08_AF87:
	LDA Scroll_Y
loc_08_AF89:
	STA Camera_Y
	LDA #$00
	STA $0535
	RTS
loc_08_AF92:
	LDA #$00
	STA Player_XHi
	LDY $22
	LDA Player_Update_Data62,Y
	STA Temp_00
	LDA Player_Update_Data63,Y
	STA Temp_01
	LDA Player_Y
	SEC
	SBC Camera_Y
	TAY
	LDA Player_YHi
	SBC $0535
	BNE loc_08_B02C
	TYA
	SEC
	SBC #$30
	BCS loc_08_AFE0
	DEC $0535
	CMP #$FC
	BCS loc_08_AFBF
	LDA #$FC
loc_08_AFBF:
	STA $0779
	CLC
	ADC Camera_Y
	STA Camera_Y
	LDA #$00
	STA $5B
	ADC $0535
	BPL loc_08_AFDA
	LDA #$00
	STA Camera_Y
	STA $0779
loc_08_AFDA:
	STA $0535
	JMP loc_08_B01F
loc_08_AFE0:
	TYA
	SBC #$58
	BCC loc_08_B02C
	CMP #$04
	BCC loc_08_AFEB
	LDA #$04
loc_08_AFEB:
	STA $0779
	CLC
	ADC Camera_Y
	STA Camera_Y
	LDA #$00
	ADC $0535
	STA $0535
	CMP Temp_00
	PHP
	LDA #$01
	STA $5B
	PLP
	BCC loc_08_B01F
	BNE loc_08_B010
	LDA Camera_Y
	CMP Temp_01
	BCC loc_08_B01F
loc_08_B010:
	LDA Temp_00
	STA $0535
	LDA Temp_01
	STA Camera_Y
	LDA #$00
	STA $0779
loc_08_B01F:
	LDA Camera_Y
	LDY $0535
	JSR Coord_AddYWrap
	STA Scroll_Y
	STY $13
loc_08_B02C:
	RTS
Player_Update_Data9:
	.byte $20
Player_Update_Data10:
	.byte $04, $20, $0B, $1B, $0E, $0E, $0E, $20, $04, $20, $0B, $1B, $01, $0E, $01, $06
	.byte $08, $06, $08, $1B, $0E, $0E, $0E, $06, $08, $06, $08, $1B, $01, $0E, $01, $00
	.byte $04, $00, $0B, $05, $0E, $12, $0E, $00, $04, $00, $0B, $05, $01, $12, $01, $1A
	.byte $08, $1A, $08, $05, $0E, $12, $0E, $1A, $08, $1A, $08, $05, $01, $12, $01, $20
	.byte $04, $20, $0B, $1B, $0D, $14, $0D, $20, $04, $20, $0B, $1B, $02, $14, $02, $10
	.byte $08, $10, $08, $1B, $0D, $14, $0D, $10, $08, $10, $08, $1B, $02, $14, $02, $00
	.byte $04, $00, $0B, $05, $0D, $0C, $0D, $00, $04, $00, $0B, $05, $02, $0C, $02, $10
	.byte $08, $10, $08, $05, $0D, $0C, $0D, $10, $08, $10, $08, $05, $02, $0C, $02
Player_Update_Data11:
	.byte $20
Player_Update_Data12:
	.byte $08, $05, $08, $18, $03, $0C, $03, $20, $08, $05, $08, $18, $0D, $0C, $0D, $00
	.byte $08, $1B, $08, $08, $03, $14, $03, $00, $08, $1B, $08, $08, $0D, $14, $0D, $20
	.byte $08, $12, $08, $18, $03, $17, $03, $20, $08, $12, $08, $18, $0D, $17, $0D, $00
	.byte $08, $0E, $08, $08, $03, $09, $03, $00, $08, $0E, $08, $08, $0D, $09, $0D, $20
	.byte $04, $20, $0B, $00, $04, $00, $0B
Player_Update_Data13:
	.byte $12, $05
Player_Update_Data14:
	.byte $02, $0E, $03, $0D
Player_Update_Data15:
	.byte $04, $0D
Player_Update_Data16:
	.byte $02, $00, $00, $80, $80, $01, $01, $00, $01, $01, $00, $01, $00, $00, $00, $00
	.byte $01, $01, $01, $01, $01
Player_DetectTiles:
	LDA #$00
	STA Object_LastCollision
	LDA Level_IsVertical
	BEQ loc_08_B11F
	JMP loc_08_B1C7
loc_08_B11F:
	LDA $0581
	BEQ loc_08_B161
	BPL loc_08_B140
	LDA Player_Y
	CLC
	ADC Temp_09
	SEC
	SBC Camera_Y
	CMP #$20
	BCS loc_08_B140
	AND #$F0
	STA Temp_0D
	LDA #$00
	STA Temp_0C
	STA Object_LastCollision
	BEQ loc_08_B170
loc_08_B140:
	LDA $0537
	BNE loc_08_B161
	LDA Player_Y
	CLC
	ADC Temp_09
	SEC
	SBC Camera_Y
	CMP #$A0
	BCC loc_08_B161
	SBC #$10
	AND #$F0
	STA Temp_0D
	LDA #$01
	STA Temp_0C
	STA Object_LastCollision
	BNE loc_08_B170
loc_08_B161:
	LDA Player_YHi
	STA Temp_0C
	LDA Temp_09
	CLC
	ADC Player_Y
	STA Temp_0D
	BCC loc_08_B170
	INC Temp_0C
loc_08_B170:
	LDA Temp_0C
	BEQ loc_08_B183
	CMP #$01
	BNE loc_08_B17E
	LDA Temp_0D
	CMP #$B0
	BCC loc_08_B183
loc_08_B17E:
	LDA #$00
	STA $E6
	RTS
loc_08_B183:
	LDA Player_XHi
	STA Temp_0E
	LDA Temp_0A
	BPL loc_08_B18D
	DEC Temp_0E
loc_08_B18D:
	LDA Player_X
	CLC
	ADC Temp_0A
	STA Temp_0F
	BCC loc_08_B198
	INC Temp_0E
loc_08_B198:
	STY Temp_09
	STX Temp_0A
	JSR TileMem_PointAt
	LDX Temp_0A
	LDY Player_PipeState
	BNE loc_08_B1A9
	JSR Slope_LookupTile
loc_08_B1A9:
	LDY Object_LastCollision
	BEQ loc_08_B1C4
	LDY $799C
	CPY #$04
	BNE loc_08_B1C4
	PHA
	LDA #<Player_DetectTiles_Sub1
	STA FarCall_Target
	LDA #>Player_DetectTiles_Sub1
	STA FarCall_Target+1
	LDA #.bank(Player_DetectTiles_Sub1)
	JSR FarCall_MapC000
	PLA
loc_08_B1C4:
	LDY Temp_09
	RTS
loc_08_B1C7:
	LDA Player_YHi
	STA Temp_0C
	LDA Temp_09
	CLC
	ADC Player_Y
	STA Temp_0D
	BCC loc_08_B1D6
	INC Temp_0C
loc_08_B1D6:
	LDA Temp_0C
	BPL loc_08_B1DD
	LDA #$00
	RTS
loc_08_B1DD:
	LDA Player_X
	CLC
	ADC Temp_0A
	STA Temp_0F
	STY Temp_09
	JSR Player_DetectTiles_Sub2
	LDY Player_PipeState
	BNE loc_08_B1F1
	JSR Slope_LookupTile
loc_08_B1F1:
	LDY #$00
	STY Temp_0E
	LDY Temp_09
	RTS
Player_Update_Sub18:
	LDA #$00
	STA $0563
	STA $0558
	LDA Player_PipeState
	BEQ loc_08_B206
	RTS
loc_08_B206:
	LDA #<Slope_Heights
	STA Slope_Ptr
	LDA #>Slope_Heights
	STA Slope_Ptr+1
	LDA $0559
	BEQ loc_08_B229
	LDA Level_Tileset
	CMP #$03
	BEQ loc_08_B226
	CMP #$0E
	BEQ loc_08_B226
	LDA #$EE
	STA Slope_Ptr
	LDA #$7C
	STA Slope_Ptr+1
loc_08_B226:
	JMP loc_08_B887
loc_08_B229:
	LDY #$46
	LDA Player_Power
	BEQ loc_08_B236
	LDA $0565
	BNE loc_08_B236
	LDY #$06
loc_08_B236:
	LDA Gravity_Inverted
	BEQ loc_08_B240
	TYA
	CLC
	ADC #$20
	TAY
loc_08_B240:
	LDX #$03
	LDA Player_YVel
	BPL loc_08_B24B
	TYA
	CLC
	ADC #$10
	TAY
loc_08_B24B:
	LDA Player_X
	AND #$0F
	CMP #$08
	BMI loc_08_B258
	TYA
	CLC
	ADC #$08
	TAY
loc_08_B258:
	TYA
	PHA
	LDA Player_Update_Data9,Y
	STA Temp_09
	LDA Player_Update_Data10,Y
	STA Temp_0A
	JSR Player_DetectTiles
	STA $0601,X
	PHA
	AND #$C0
	ASL A
	ROL A
	ROL A
	STA $0606,X
	PLA
	JSR Player_Update_Sub20
	PLA
	TAY
	DEY
	DEY
	DEX
	BMI loc_08_B281
	JMP loc_08_B258
loc_08_B281:
	LDY #$02
	JSR Player_Update_Sub19
	BCC loc_08_B2C9
	LDA $057B
	BNE loc_08_B2C9
	INC $056A
	LDY #$01
	LDX #$00
	LDA Player_X
	AND #$0F
	CMP #$08
	BPL loc_08_B29F
	LDY #$FF
	INX
loc_08_B29F:
	LDA Player_Power
	BNE loc_08_B2A5
	INX
	INX
loc_08_B2A5:
	LDA Player_Update_Data14,X
	CLC
	ADC Player_X
	AND #$0F
	BEQ loc_08_B2C9
	TYA
	BPL loc_08_B2B4
	DEC Player_XHi
loc_08_B2B4:
	CLC
	ADC Player_X
	STA Player_X
	BCC loc_08_B2BD
	INC Player_XHi
loc_08_B2BD:
	INY
	LDA Player_XVel
	BPL loc_08_B2C4
	DEY
	DEY
loc_08_B2C4:
	TYA
	BNE loc_08_B2C9
	STA Player_XVel
loc_08_B2C9:
	LDA Level_Tileset
	CMP #$05
	BEQ loc_08_B2F5
loc_08_B2D0:
	LDA #$00
	STA $053B
	LDA Player_YVel
	BPL loc_08_B309
	LDA Player_InAir
	BEQ loc_08_B309
	LDY #$00
	JSR Player_Update_Sub19
	BCC loc_08_B2F4
	INY
	STY $0563
	LDA $79AA
	JSR Math_Negate
	BPL loc_08_B2F2
	LDA #$01
loc_08_B2F2:
	STA Player_YVel
loc_08_B2F4:
	RTS
loc_08_B2F5:
	LDA Player_YVel
	BMI loc_08_B2D0
	LDA #<Player_Update_Sub43
	STA FarCall_Target
	LDA #>Player_Update_Sub43
	STA FarCall_Target+1
	LDA #.bank(Player_Update_Sub43)
	JSR FarCall_MapC000
	BNE loc_08_B2D0
	RTS
loc_08_B309:
	LDX $0607
	LDA $0602
	CMP $7CE3,X
	BCS loc_08_B32C
	LDX $0606
	LDA $0601
	CMP $7CE3,X
	BCS loc_08_B32C
	LDA Player_InAir
	BNE loc_08_B375
	STA Player_YVel
	LDA #$01
	STA Player_InAir
	JMP loc_08_B375
loc_08_B32C:
	LDA Object_LastCollision
	BEQ loc_08_B34A
	LDA Player_Y
	SEC
	SBC Camera_Y
	AND #$F0
	CLC
	ADC #$01
	CLC
	ADC Camera_Y
	STA Player_Y
	LDA #$00
	ADC #$00
	STA Player_YHi
	BPL loc_08_B365
loc_08_B34A:
	LDA Gravity_Inverted
	BNE loc_08_B376
	LDA Player_Y
	AND #$0F
	CMP #$06
	BCS loc_08_B375
	LDA Player_Y
	AND #$0F
	BEQ loc_08_B365
	CMP #$01
	BEQ loc_08_B363
	DEC Player_Y
loc_08_B363:
	DEC Player_Y
loc_08_B365:
	LDA #$00
	STA Player_InAir
	STA Player_YVel
	LDA $0541
	BNE loc_08_B375
	LDA #$00
	STA $05D4
loc_08_B375:
	RTS
loc_08_B376:
	LDA Player_Y
	AND #$0F
	CMP #$0A
	BCC loc_08_B375
	LDA Player_Y
	AND #$0F
	CMP #$0F
	BEQ loc_08_B365
	CMP #$0E
	BEQ loc_08_B363
	INC Player_Y
	INC Player_Y
	JMP loc_08_B365
Player_Update_Sub19:
	LDX $0607,Y
	LDA $0602,Y
	CMP $7CE7,X
	BCS loc_08_B3A5
	LDX $0606,Y
	LDA $0601,Y
	CMP $7CE7,X
loc_08_B3A5:
	RTS
Player_Update_Sub20:
	TYA
	PHA
	LDY $056D
	BNE loc_08_B3E0
	LDY Level_Tileset
	CPY #$09
	BNE loc_08_B3E0
	LDA #$54
	CMP $0601,X
	BNE loc_08_B3E0
	LDA Player_XVel
	BNE loc_08_B3E0
	BIT Pad_PressedNow
	BVC loc_08_B3E0
	CPX #$02
	BCS loc_08_B3E0
	LDA Block_ChangeType
	BNE loc_08_B3E0
	LDA #$01
	STA $053C
	LDA #$02
	JSR Block_RequestChange
	TXA
	PHA
	JSR Player_Update_Sub21
	PLA
	TAX
	JMP loc_08_B4CC
loc_08_B3E0:
	LDA $0601,X
	LDY $1E
	CPY #$04
	BNE loc_08_B3EF
	CMP #$01
	BNE loc_08_B3EF
	BEQ loc_08_B3F3
loc_08_B3EF:
	CMP #$40
	BNE loc_08_B40B
loc_08_B3F3:
	LDA #$01
	JSR Block_RequestChange
	JSR TileMem_ReadAt
	LDA Sound_RequestSFX
	ORA #$01
	STA Sound_RequestSFX
	LDA #$00
	STA $0602
	JMP loc_08_B4CC
loc_08_B40B:
	CMP #$F2
	BNE loc_08_B43C
	CPX #$02
	BPL loc_08_B43C
	LDA #$09
	CMP Block_ChangeType
	BEQ loc_08_B43C
	JSR Block_RequestChange
	LDA Level_IsVertical
	BNE loc_08_B427
	LDA #$10
	STA $7C20
loc_08_B427:
	LDA Sound_RequestSFX
	ORA #$08
	STA Sound_RequestSFX
	LDA #$DF
	STA $055D
	LDA #$A0
	STA Music_Request
	JMP loc_08_B4CC
loc_08_B43C:
	CPX #$02
	BPL loc_08_B49D
	LDY $054E
	BNE loc_08_B49D
	LDY Level_Tileset
	CPY #$08
	BNE loc_08_B454
	CMP #$FD
	BNE loc_08_B454
	LDA #$17
	BNE loc_08_B461
loc_08_B454:
	LDY Level_Tileset
	CPY #$0A
	BEQ loc_08_B49D
	CMP #$FE
	BNE loc_08_B49D
	LDA #$09
loc_08_B461:
	LDY Block_ChangeType
	BNE loc_08_B49D
	JSR Block_RequestChange
	LDA Sound_RequestSFX6
	ORA #$02
	STA Sound_RequestSFX6
	JSR Player_RecordTileHit
	JMP loc_08_B4CC
Player_RecordTileHit:
	LDA $0549
	STA $054E
	LDA Temp_0C
	STA $054A
	LDA Temp_0D
	STA $054B
	LDA Temp_0E
	STA $054C
	LDA Temp_0F
	STA $054D
	LDA #$00
	STA $054F
	LDA $0601,X
	STA $0552
	RTS
loc_08_B49D:
	LDY Level_Tileset
	SEC
	SBC Tileset_PropB,Y
	CMP #$03
	BCS loc_08_B4C9
	STA Temp_02
	TXA
	PHA
	LDA Temp_02
	JSR Player_Update_Sub47
	PLA
	TAX
	LDA #$01
	JSR Block_RequestChange
	LDA #$10
	STA Sound_RequestSFX6
	LDA #$90
	STA $0681
	LDA #$01
	STA $0682
	BNE loc_08_B4CC
loc_08_B4C9:
	JSR Player_ProbeTile
loc_08_B4CC:
	PLA
	TAY
	RTS
Player_Update_Sub21:
	LDA #<Player_Update_Sub45
	STA FarCall_Target
	LDA #>Player_Update_Sub45
	STA FarCall_Target+1
	LDA #.bank(Player_Update_Sub45)
	JMP FarCall_MapC000
Player_ProbeTile_Data1:
	.byte $00, $00, $00, $01, $02, $03, $0C, $0D, $0E, $0F, $01, $02, $03, $04, $05, $04
	.byte $00, $06, $01, $02, $03, $04, $05, $08, $09, $07, $0A, $04, $09, $00, $00, $0B
Player_ProbeTile_Data2:
	.byte $00, $10, $40, $40, $40, $40, $20, $20, $20, $20, $20, $20, $20, $20, $20, $20
	.byte $20, $30, $20, $20, $20, $20, $20, $60, $20, $20, $20, $20, $20, $10, $40, $70
Player_ProbeTile_Data3:
	.byte $01, $01, $04, $04, $11, $03, $01, $01
Player_ProbeTile_Data4:
	.byte $00, $01, $02, $06, $0A, $1B, $1E, $1F
Player_ProbeTile_Data5:
	.byte $BC, $71, $2E, $72, $60, $44, $03, $E2
Player_ProbeTile_Data6:
	.byte $0F, $0F, $0F, $02, $02, $02, $02, $02
Player_ProbeTile_Data7:
	.byte $01, $02, $04, $08, $0F
Player_ProbeTile:
	TYA
	PHA
	LDY #$02
	CPX #$04
	BEQ loc_08_B54D
	LDA Player_YVel
	BPL loc_08_B559
loc_08_B54D:
	INY
	INY
	INY
	INY
	LDA Level_TilesetMinus1
	CMP #$08
	BNE loc_08_B559
	INY
loc_08_B559:
	LDA $0601,X
	SEC
	SBC Player_ProbeTile_Data5,Y
	CMP Player_ProbeTile_Data3,Y
	BCC loc_08_B56B
loc_08_B565:
	DEY
	BPL loc_08_B559
	JMP loc_08_B5F5
loc_08_B56B:
	CLC
	ADC Player_ProbeTile_Data4,Y
	STA Temp_05
	LDA Player_ProbeTile_Data7,X
	AND Player_ProbeTile_Data6,Y
	BEQ loc_08_B565
	LDA #$10
	STA $79E0
	LDY Temp_05
	LDA Player_ProbeTile_Data1,Y
	JSR Player_BlockHit
	TYA
	BNE loc_08_B58C
	JMP loc_08_B5F5
loc_08_B58C:
	BMI loc_08_B5B4
	LDY Temp_05
	ORA Player_ProbeTile_Data2,Y
	STA $0572
	LDA Sound_RequestSFX1
	ORA #$02
	STA Sound_RequestSFX1
	LDA #$02
	STA Temp_0B
	CPX #$02
	BMI loc_08_B5B4
	LDY #$02
	LDA Player_X
	AND #$0F
	CMP #$08
	BMI loc_08_B5B1
	INY
loc_08_B5B1:
	JMP loc_08_B5C5
loc_08_B5B4:
	LDY #$00
	LDA $0559
	BEQ loc_08_B5C0
	TXA
	BEQ loc_08_B5C5
	BNE loc_08_B5C4
loc_08_B5C0:
	LDA Player_YVel
	BPL loc_08_B5C5
loc_08_B5C4:
	INY
loc_08_B5C5:
	STY $0573
	LDY #$06
	LDA Objects_State,Y
	BEQ loc_08_B5D0
	INY
loc_08_B5D0:
	LDA Temp_0D
	AND #$F0
	STA Temp_0D
	STA a:Objects_Y,Y
	LDA Temp_0C
	STA a:Objects_YHi,Y
	LDA Temp_0E
	STA a:Objects_XHi,Y
	LDA Temp_0F
	STA a:Objects_X,Y
	JSR Effect526_Spawn
	LDA $0573
	BEQ loc_08_B5F5
	LDA #$F3
	JSR TileMem_PointAtXY
loc_08_B5F5:
	PLA
	TAY
	RTS
Player_BlockHit:
	STA Temp_00
	CMP #$0F
	BNE loc_08_B603
	LDA $054E
	BNE loc_08_B62A
loc_08_B603:
	LDA $0572
	BNE loc_08_B62A
	LDY #$06
	LDA Objects_State,Y
	ORA $0526
	BEQ loc_08_B61A
	LDA Objects_State+1,Y
	ORA $0527
	BNE loc_08_B62A
loc_08_B61A:
	LDY #$05
	LDA Objects_Timer,Y
	BEQ loc_08_B62D
	LDA Temp_0F
	AND #$F0
	CMP a:Objects_X,Y
	BNE loc_08_B62D
loc_08_B62A:
	LDY #$00
	RTS
loc_08_B62D:
	LDA Temp_0F
	AND #$F0
	STA Temp_0F
	LDA Temp_00
	ASL A
	TAY
	LDA Player_BlockHit_Data1,Y
	STA Temp_00
	LDA Player_BlockHit_Data2,Y
	STA Temp_01
	JMP (Temp_00)
Player_BlockHit_Data1:
Player_BlockHit_Data2 = * + 1
	.word Player_BlockHit_Data1_00
	.word Player_BlockHit_Data2_00
	.word Player_BlockHit_Data2_01
	.word Player_BlockHit_Data2_02
	.word loc_08_B6A4
	.word Player_BlockHit_Data2_04
	.word Player_HitBlockAbove
	.word Player_BlockHit_Data2_06
	.word Player_BlockHit_Data2_07
	.word Player_BlockHit_Data2_08
	.word Player_BlockHit_Data2_09
	.word Player_BlockHit_Data2_0A
	.word loc_08_B68B
	.word loc_08_B68B
	.word loc_08_B68B
	.word Player_BlockHit_Data2_0E
Player_BlockHit_Data1_00:
	LDY #$01
	RTS
Player_BlockHit_Data2_00:
	LDA #$00
	STA $057C
	LDY #$05
	LDA Player_Power
	BEQ loc_08_B674
	LDY #$02
loc_08_B674:
	RTS
Player_BlockHit_Data2_01:
	LDA #$00
	STA $057C
	LDY #$05
	LDA Player_Power
	BEQ loc_08_B682
	LDY #$03
loc_08_B682:
	RTS
Player_BlockHit_Data2_02:
	LDA #$80
	STA $057C
	LDY #$04
	RTS
loc_08_B68B:
	LDA #$00
	STA $057C
	LDA Player_Power
	BEQ loc_08_B6A1
	TYA
	LSR A
	SEC
	SBC #$04
	TAY
	SEC
	SBC #$07
	STA $057C
	RTS
loc_08_B6A1:
	LDY #$05
	RTS
loc_08_B6A4:
	JSR Player_BlockCoin
	LDY #$01
	LDA Temp_0F
	ORA Temp_0E
	CMP $0578
	BNE loc_08_B6C3
	LDA $0506
	BEQ loc_08_B6C3
	LDA $0577
	BMI loc_08_B6C3
	DEC $0577
	LDA #$17
	STA Temp_05
loc_08_B6C3:
	RTS
Player_BlockHit_Data2_04:
	LDA #$80
	STA $057C
	LDY #$04
	LDA $0541
	BNE loc_08_B6D3
	JMP loc_08_B6A4
loc_08_B6D3:
	RTS
Player_HitBlockAbove:
	JSR Player_BumpBlock
	CPX #$04
	BEQ loc_08_B6E2
	LDA Player_Power
	BNE loc_08_B6E2
	LDY #$01
	RTS
loc_08_B6E2:
	LDA Sound_RequestSFX3
	ORA #$01
	STA Sound_RequestSFX3
	JSR ObjectRAM_ShiftPrev
	LDA #$02
	STA $041A
	LDA Temp_0D
	AND #$F0
	CLC
	SBC Camera_Y
	STA $041D
	CLC
	ADC #$08
	STA $0429
	LDA Temp_0F
	SEC
	SBC Scroll_X
	STA $0420
	LDA #$00
	STA $0426
	STA $042C
	LDA #$FA
	STA $0423
	LDA #$01
	STA $0681
	LDY #$02
	STY Temp_0B
	LDY #$80
	RTS
Player_BlockHit_Data2_06:
	LDY #$00
	LDA Sound_RequestSFX
	ORA #$04
	STA Sound_RequestSFX
	LDY #$06
	RTS
Player_BlockHit_Data2_07:
	LDA Temp_0F
	ORA Temp_0E
	STA $0578
	LDA #$09
	STA $0577
	LDA #$C8
	STA $0506
	JMP loc_08_B6A4
Player_BlockHit_Data2_08:
	JSR TileMem_ReadAt
	LDA #$00
	STA $057C
	LDY #$07
	RTS
Player_BlockHit_Data2_09:
	LDY #$05
loc_08_B752:
	LDA ExtraObj_ID,Y
	BEQ loc_08_B75D
	DEY
	BPL loc_08_B752
	JMP loc_08_B767
loc_08_B75D:
	LDA #$16
	STA ExtraObj_ID,Y
	LDA #$20
	STA ExtraObj_Var1,Y
loc_08_B767:
	LDA Temp_0D
	AND #$F0
	SEC
	SBC #$10
	PHP
	CPY #$00
	BMI loc_08_B776
	STA ExtraObj_Y,Y
loc_08_B776:
	STA $0523
	PLP
	LDA Temp_0C
	SBC #$00
	CPY #$00
	BMI loc_08_B785
	STA Objects_Var3+5,Y
loc_08_B785:
	STA $0522
	LDA Temp_0F
	CPY #$00
	BMI loc_08_B791
	STA ExtraObj_X,Y
loc_08_B791:
	STA $0521
	LDA Temp_0E
	STA $0520
	LDA #$12
	STA Block_ChangeType
	LDY #$01
	RTS
Player_BlockHit_Data2_0A:
	JSR Player_HitBlockAbove
	BEQ loc_08_B7AA
	LDA #$0C
	STA Temp_0B
loc_08_B7AA:
	RTS
; Counts a coin ($03D3, $795A) and starts the coin effect.
Player_BlockCoin:
	INC $03D3
	INC $795A
	LDA Temp_0D
	STA Temp_00
	LDA Temp_0F
	ORA #$04
	STA Temp_01
	JMP Effect42F_Spawn
Player_BumpBlock:
	LDA $055D
	BNE loc_08_B7E4
	LDA Temp_0D
	PHA
	SEC
	SBC #$10
	STA Temp_0D
	STX Temp_04
	JSR TileMem_PointAt
	LDX Temp_04
	CMP #$40
	BNE loc_08_B7E1
	LDA #$02
	JSR Block_RequestChange
	PLA
	STA Temp_0D
	JMP Player_BlockCoin
loc_08_B7E1:
	PLA
	STA Temp_0D
loc_08_B7E4:
	RTS
Player_BlockHit_Data2_0E:
	LDY #$01
	JSR Player_RecordTileHit
	RTS
Player_Update_Data17:
	.byte $1C
Player_Update_Data18:
	.byte $FA, $1C, $15, $04, $FA, $04, $15
Player_Update_Sub22:
	LDA $0507
	CMP #$09
	BNE loc_08_B825
	LDY #$00
	LDA $EF
	BNE loc_08_B802
	LDY #$02
loc_08_B802:
	LDA Gravity_Inverted
	BEQ loc_08_B80B
	INY
	INY
	INY
	INY
loc_08_B80B:
	LDA Player_Update_Data17,Y
	STA Temp_09
	LDA Player_Update_Data18,Y
	STA Temp_0A
	JSR Player_DetectTiles
	LDX #$04
	STA $0601,X
	JSR Player_ProbeTile
	LDA #$01
	STA $0573
loc_08_B825:
	RTS
Objects_SharedSub89:
	LDX #$04
	STA $0601,X
	LDA $0572
	BNE loc_08_B87F
	JSR Player_ProbeTile
	LDA $0572
	BEQ loc_08_B840
	LDA #$01
	STA $0573
	STA $0574
loc_08_B840:
	LDA Level_TilesetMinus1
	CMP #$0A
	BNE loc_08_B87F
	LDX #$04
	LDA Objects_Timer,X
	BNE loc_08_B87F
	LDA Temp_0C
	STA Objects_YHi,X
	LDA Temp_0D
	SEC
	SBC #$10
	BCS loc_08_B85B
	DEC Objects_YHi,X
loc_08_B85B:
	AND #$E0
	ORA #$10
	STA Objects_Y,X
	LDA Temp_0E
	STA Objects_XHi,X
	LDA Temp_0F
	AND #$E0
	STA Objects_X,X
	SEC
	SBC Scroll_X
	TAY
	LDA Objects_XHi,X
	SBC Scroll_XHi
	BNE loc_08_B87F
	CPY #$E0
	BCS loc_08_B87F
	LDA $0605
	STA Objects_Var6,X
loc_08_B87F:
	RTS
loc_08_B880:
	JMP loc_08_B95D
Player_Update_Data19:
	.byte $FF, $00
Player_Update_Data20:
	.byte $FF, $10
loc_08_B887:
	LDY #$26
	LDA $0565
	BNE loc_08_B894
	LDA Player_Power
	BEQ loc_08_B894
	LDY #$06
loc_08_B894:
	LDA Gravity_Inverted
	BEQ loc_08_B89E
	TYA
	CLC
	ADC #$10
	TAY
loc_08_B89E:
	LDA Player_X
	AND #$0F
	CMP #$08
	BPL loc_08_B8AB
	TYA
	CLC
	ADC #$08
	TAY
loc_08_B8AB:
	LDX #$03
loc_08_B8AD:
	JSR Player_Update_Sub23
	JSR Player_Update_Sub20
	DEY
	DEY
	DEX
	BPL loc_08_B8AD
	LDX #$00
	LDY #$00
	LDA $060A,X
	CMP #$04
	BEQ loc_08_B880
	PHA
	LDA Gravity_Inverted
	BEQ loc_08_B8D0
	PLA
	CMP #$07
	BEQ loc_08_B880
	BNE loc_08_B8D5
loc_08_B8D0:
	PLA
	CMP #$08
	BEQ loc_08_B880
loc_08_B8D5:
	LDY Player_InAir
	BNE loc_08_B8E2
	LDY $799A
	BNE loc_08_B8E2
	CMP #$00
	BEQ loc_08_B945
loc_08_B8E2:
	LDY #$00
	STY $799A
	INX
	LDA $060A,X
	PHA
	LDA Gravity_Inverted
	BEQ loc_08_B8F8
	PLA
	CMP #$08
	BEQ loc_08_B901
	BNE loc_08_B8FD
loc_08_B8F8:
	PLA
	CMP #$07
	BEQ loc_08_B901
loc_08_B8FD:
	CMP #$04
	BNE loc_08_B942
loc_08_B901:
	LDX Player_Power
	BEQ loc_08_B90D
	LDX #$01
	LDA $0565
	BEQ loc_08_B90D
	DEX
loc_08_B90D:
	LDA Gravity_Inverted
	BEQ loc_08_B92B
	LDA Player_Y
	SEC
	SBC Player_Update_Data13,X
	CLC
	ADC #$01
	AND #$0F
	STA Temp_00
	LDA Player_Y
	SEC
	SBC Temp_00
	BCS loc_08_B93D
	DEC Player_YHi
	JMP loc_08_B93D
loc_08_B92B:
	LDA Player_Y
	CLC
	ADC Player_Update_Data13,X
	JSR Math_Negate
	AND #$0F
	CLC
	ADC Player_Y
	BCC loc_08_B93D
	INC Player_YHi
loc_08_B93D:
	STA Player_Y
	JMP loc_08_B98A
loc_08_B942:
	JMP loc_08_B9A0
loc_08_B945:
	LDA Gravity_Inverted
	BEQ loc_08_B954
	LDA Player_Y
	AND #$0F
	CMP #$06
	BCS loc_08_B9A0
	BMI loc_08_B95C
loc_08_B954:
	LDA Player_Y
	AND #$0F
	CMP #$0A
	BMI loc_08_B9A0
loc_08_B95C:
	INY
loc_08_B95D:
	LDA Gravity_Inverted
	BEQ loc_08_B979
	LDA Player_Y
	AND #$F0
	CLC
	ADC #$0F
	SEC
	SBC Player_Update_Data20,Y
	STA Player_Y
	LDA Player_YHi
	SBC Player_Update_Data19,Y
	STA Player_YHi
	JMP loc_08_B98A
loc_08_B979:
	LDA Player_Y
	AND #$F0
	CLC
	ADC Player_Update_Data20,Y
	STA Player_Y
	LDA Player_YHi
	ADC Player_Update_Data19,Y
	STA Player_YHi
loc_08_B98A:
	LDA Player_Update_Data21,X
	LDY Player_Power
	BEQ loc_08_B994
	CLC
	ADC #$20
loc_08_B994:
	LDY Gravity_Inverted
	BEQ loc_08_B99C
	CLC
	ADC #$10
loc_08_B99C:
	TAY
	JSR Player_Update_Sub23
loc_08_B9A0:
	LDY #$02
	JSR Player_Update_Sub19
	BCC loc_08_B9E5
	LDA $057B
	BNE loc_08_B9E5
	LDX #$00
	LDY #$01
	LDA Player_X
	AND #$0F
	CMP #$08
	BPL loc_08_B9BB
	INX
	LDY #$FF
loc_08_B9BB:
	LDA Player_Update_Data15,X
	CLC
	ADC Player_X
	AND #$0F
	BEQ loc_08_B9E5
	TYA
	BPL loc_08_B9CA
	DEC Player_XHi
loc_08_B9CA:
	CLC
	ADC Player_X
	STA Player_X
	BCC loc_08_B9D3
	INC Player_XHi
loc_08_B9D3:
	INY
	LDA Player_XVel
	BPL loc_08_B9DA
	DEY
	DEY
loc_08_B9DA:
	TYA
	BNE loc_08_B9E5
	STA Player_XVel
	STA $0538
	INC $056A
loc_08_B9E5:
	LDX #$00
	LDY $060A
	LDA Player_Update_Data16,Y
	EOR Gravity_Inverted
	BMI loc_08_B9F5
	BEQ loc_08_B9F5
	INX
loc_08_B9F5:
	LDA Player_X
	CLC
	ADC Player_Update_Data12
	AND #$0F
	STA Temp_00
	LDA $060A,X
	TAY
	LSR A
	LSR A
	LSR A
	LSR A
	CLC
	ADC Slope_Ptr+1
	STA Slope_Ptr+1
	TYA
	ASL A
	ASL A
	ASL A
	ASL A
	ORA Temp_00
	STA Temp_00
	LDA Player_Update_Data1,Y
	STA Temp_0F
	LDY Temp_00
	TXA
	BNE loc_08_BA22
	JMP loc_08_BAD3
loc_08_BA22:
	LDA $060B
	CMP #$00
	BNE loc_08_BA53
	LDA Player_InAir
	BNE loc_08_BA52
	LDX #$04
	LDY #$40
	LDA Gravity_Inverted
	BEQ loc_08_BA3B
	TYA
	CLC
	ADC #$04
	TAY
loc_08_BA3B:
	LDA Player_X
	AND #$0F
	CMP #$08
	BPL loc_08_BA45
	INY
	INY
loc_08_BA45:
	JSR Player_Update_Sub23
	CMP #$03
	BEQ loc_08_BA52
	LDA #$00
	STA Player_YVel
	INC Player_InAir
loc_08_BA52:
	RTS
loc_08_BA53:
	LDX Player_Power
	BEQ loc_08_BA5F
	LDX #$01
	LDA $0565
	BEQ loc_08_BA5F
	DEX
loc_08_BA5F:
	LDA Gravity_Inverted
	BEQ loc_08_BA7B
	LDA (Slope_Ptr),Y
	AND #$0F
	STA Temp_01
	LDA Player_Y
	SEC
	SBC Player_Update_Data13,X
	AND #$0F
	STA Temp_00
	SEC
	SBC Temp_01
	BMI loc_08_BAC1
	BPL loc_08_BA92
loc_08_BA7B:
	LDA Player_Y
	CLC
	ADC Player_Update_Data13,X
	AND #$0F
	STA Temp_00
	LDA (Slope_Ptr),Y
	LSR A
	LSR A
	LSR A
	LSR A
	STA Temp_01
	SEC
	SBC Temp_00
	BMI loc_08_BAC1
loc_08_BA92:
	INC $0563
	PHA
	LDA Player_YVel
	BPL loc_08_BAA6
	LDA $79AA
	JSR Math_Negate
	BPL loc_08_BAA4
	LDA #$00
loc_08_BAA4:
	STA Player_YVel
loc_08_BAA6:
	LDY $060B
	CPY #$03
	BNE loc_08_BAB2
	LDY $057B
	BNE loc_08_BAC2
loc_08_BAB2:
	LDA Gravity_Inverted
	BNE loc_08_BAC4
	PLA
	CLC
	ADC Player_Y
	STA Player_Y
	BCC loc_08_BAC1
	INC Player_YHi
loc_08_BAC1:
	RTS
loc_08_BAC2:
	PLA
	RTS
loc_08_BAC4:
	PLA
	STA Temp_00
	LDA Player_Y
	SEC
	SBC Temp_00
	STA Player_Y
	BCS loc_08_BAD2
	DEC Player_YHi
loc_08_BAD2:
	RTS
loc_08_BAD3:
	LDX Temp_0F
	LDA Player_Y
	STA Temp_0D
	LDA Player_YHi
	STA Temp_0C
	LDA $0558
	BEQ loc_08_BAEF
	LDA Temp_0D
	SEC
	SBC Scroll_Y
	STA Temp_0D
	LDA Temp_0C
	SBC #$00
	STA Temp_0C
loc_08_BAEF:
	LDA Player_InAir
	BEQ loc_08_BB14
	LDA Player_YVel
	CMP #$E4
	BMI loc_08_BB0A
	LDA Gravity_Inverted
	BEQ loc_08_BB0B
	LDA Temp_0D
	ASL A
	ASL A
	ASL A
	ASL A
	CMP (Slope_Ptr),Y
	BEQ loc_08_BB14
	BCC loc_08_BB14
loc_08_BB0A:
	RTS
loc_08_BB0B:
	LDA Temp_0D
	AND #$0F
	SEC
	SBC (Slope_Ptr),Y
	BMI loc_08_BB0A
loc_08_BB14:
	LDA #$00
	STA Player_InAir
	STA Player_YVel
	STA $05D4
	LDA Gravity_Inverted
	BEQ loc_08_BB2D
	LDA (Slope_Ptr),Y
	LSR A
	LSR A
	LSR A
	LSR A
	STA Temp_00
	JMP loc_08_BB33
loc_08_BB2D:
	LDA (Slope_Ptr),Y
	AND #$0F
	STA Temp_00
loc_08_BB33:
	LDA Temp_0D
	AND #$F0
	CLC
	ADC Temp_00
	STA Temp_0D
	BCC loc_08_BB40
	INC Temp_0C
loc_08_BB40:
	TXA
	BEQ loc_08_BB47
	EOR Player_XVel
	AND #$80
loc_08_BB47:
	STA $0539
	LDA $056B
	BEQ loc_08_BB56
	LDA #$00
	STA $0538
	BEQ loc_08_BBB3
loc_08_BB56:
	TXA
	LDY $0538
	BEQ loc_08_BB65
	BPL loc_08_BB61
	JSR Math_Negate
loc_08_BB61:
	CMP #$00
	BMI loc_08_BBA3
loc_08_BB65:
	LDA $0538
	BNE loc_08_BB86
	TXA
	BEQ loc_08_BBB3
	LDY Player_Power
	LDA Player_SharedData1,Y
	AND #$02
	BNE loc_08_BBB3
	LDA $056D
	BNE loc_08_BBB3
	LDA Pad_HeldNow
	AND #$07
	CMP #$04
	BNE loc_08_BBB3
	JSR Player_SetCarryFrame
loc_08_BB86:
	TXA
	CLC
	ADC $0538
	STA $0538
	BPL loc_08_BB93
	JSR Math_Negate
loc_08_BB93:
	CMP #$40
	BMI loc_08_BBA3
	LDY #$40
	LDA $0538
	BPL loc_08_BBA0
	LDY #$C0
loc_08_BBA0:
	STY $0538
loc_08_BBA3:
	DEC $0538
	BPL loc_08_BBAE
	INC $0538
	INC $0538
loc_08_BBAE:
	LDA $0538
	STA Player_XVel
loc_08_BBB3:
	LDA Player_XVel
	BEQ loc_08_BBBA
	STX $055F
loc_08_BBBA:
	LDA Temp_0D
	STA Player_Y
	LDA Temp_0C
	STA Player_YHi
	LDA $0558
	BEQ loc_08_BBDB
	INC Temp_0D
	LDA Temp_0D
	CLC
	ADC Scroll_Y
	STA Player_Y
	LDA Temp_0C
	ADC #$00
	STA Player_YHi
	LDA #$00
	STA $0558
loc_08_BBDB:
	RTS
Player_Update_Data21:
	.byte $00, $02
Player_Update_Sub23:
	LDA Player_Update_Data11,Y
	STA Temp_09
	LDA Player_Update_Data12,Y
	STA Temp_0A
	JSR Player_DetectTiles
	STA $0601,X
	AND #$C0
	ASL A
	ROL A
	ROL A
	STA $0606,X
	LDA $E6
	STA $060A,X
	RTS
Player_Update_Data22:
	.byte $00, $00, $80, $00, $80, $80, $00, $C0, $40, $00, $C0, $00, $C0, $80
Player_Update_Data23:
	.byte $08, $04, $04
Player_Update_Data24:
	.byte $01, $02, $04, $08
Player_Update_Data25:
	.byte $10, $F0, $01, $0F
Player_Update_Sub24:
	LDA $0570
	ORA $0507
	ORA $053D
	BNE loc_08_BC70
	LDY Level_TilesetMinus1
	LDA Player_Update_Data22,Y
	STA Temp_0F
	LDA Player_InAir
	BNE loc_08_BC73
	LDA $0603
	LDY Level_IsVertical
	BEQ loc_08_BC3C
	LDY #$02
	CMP #$9E
	BEQ loc_08_BC4A
	LDY #$00
loc_08_BC3C:
	CMP #$B5
	BEQ loc_08_BC4A
	BIT Temp_0F
	BVC loc_08_BC73
	LDY #$03
	CMP #$BF
	BNE loc_08_BC73
loc_08_BC4A:
	LDX #$00
	LDA Player_X
	AND #$0F
	CMP #$08
	BMI loc_08_BC55
	INX
loc_08_BC55:
	LDA $1E
	CMP #$04
	BEQ loc_08_BC73
	LDA Pad_HeldNow
	AND Player_Update_Data24,X
	BEQ loc_08_BC73
	TYA
	BNE loc_08_BC6D
	LDY #$01
	LDA $06D5
	BEQ loc_08_BC6D
	DEY
loc_08_BC6D:
	JSR Player_Update_Sub25
loc_08_BC70:
	JMP loc_08_BD1A
loc_08_BC73:
	LDX #$02
	LDA $0601
	LDY Player_InAir
	BEQ loc_08_BC8D
	LDY $0563
	BEQ loc_08_BC70
	LDY $0565
	BEQ loc_08_BC89
	JMP loc_08_BD1A
loc_08_BC89:
	INX
	LDA $0602
loc_08_BC8D:
	STA Temp_00
	STX Temp_02
	LDA #$B0
	SEC
	SBC Temp_00
	CMP #$04
	LDY $06D5
	BEQ loc_08_BC9F
	AND #$01
loc_08_BC9F:
	TAY
	BCC loc_08_BCC3
	LDY Temp_0F
	BPL loc_08_BCB1
	LDA #$BE
	SEC
	SBC Temp_00
	CMP #$02
	LDY #$06
	BCC loc_08_BCC3
loc_08_BCB1:
	LDA #$B4
	LDY Level_IsVertical
	BEQ loc_08_BCBA
	LDA #$92
loc_08_BCBA:
	SEC
	SBC Temp_00
	CMP #$02
	BCS loc_08_BD1A
	LDY #$04
loc_08_BCC3:
	STY Temp_00
	AND #$01
	ASL A
	ASL A
	ASL A
	ASL A
	STA Temp_01
	LDA $1E
	CMP #$04
	BEQ loc_08_BD1A
	LDA Pad_HeldNow
	AND Player_Update_Data24,X
	BEQ loc_08_BD1A
	LDA Player_PipeState
	BNE loc_08_BD1A
	LDY #$00
	LDA Player_InAir
	ORA $0559
	BNE loc_08_BCEE
	INY
	LDA Player_Power
	BNE loc_08_BCEE
	INY
loc_08_BCEE:
	LDA Player_X
	AND #$0F
	PHA
	CLC
	ADC Player_Update_Data23,Y
	AND #$10
	BNE loc_08_BCFF
	PLA
	ORA #$F0
	PHA
loc_08_BCFF:
	PLA
	CLC
	ADC Temp_01
	SEC
	SBC #$03
	CMP #$0A
	BCS loc_08_BD1A
	LDA Temp_00
	LSR A
	TAY
	JSR Player_Update_Sub25
	JSR Player_SharedSub2
	JSR Player_Update_Sub3
	PLA
	PLA
	RTS
loc_08_BD1A:
	LDY Level_TilesetMinus1
	LDA Player_InAir
	BNE loc_08_BD45
	LDA $055D
	BNE loc_08_BD45
	LDX #$01
loc_08_BD28:
	LDA Player_Update_Data61,Y
	BEQ loc_08_BD45
	SEC
	SBC $0601,X
	CMP #$02
	BCS loc_08_BD42
	EOR Gravity_Inverted
	TAX
	LDA Player_Update_Data25,X
	STA $055F
	JMP loc_08_BD45
loc_08_BD42:
	DEX
	BPL loc_08_BD28
loc_08_BD45:
	LDX #$02
loc_08_BD47:
	LDA Tileset_PropC,Y
	CMP #$FF
	BEQ loc_08_BD68
	SEC
	SBC $0600,X
	CMP #$02
	BCC loc_08_BD5B
	DEX
	BPL loc_08_BD47
	BMI loc_08_BD68
loc_08_BD5B:
	LDA $056D
	BEQ loc_08_BD65
	LDA $0563
	BEQ loc_08_BD68
loc_08_BD65:
	JMP Player_Hurt
loc_08_BD68:
	LDX #$03
loc_08_BD6A:
	LDA $0601,X
	CPY #$07
	BEQ loc_08_BD75
	CPY #$01
	BNE loc_08_BD7C
loc_08_BD75:
	SEC
	SBC #$36
	CMP #$02
	BCC loc_08_BD84
loc_08_BD7C:
	LDA $0601,X
	CMP Tileset_PropD,Y
	BNE loc_08_BD91
loc_08_BD84:
	LDA $056D
	BEQ loc_08_BD8E
	LDA $0563
	BEQ loc_08_BD94
loc_08_BD8E:
	JMP Player_Hurt
loc_08_BD91:
	DEX
	BPL loc_08_BD6A
loc_08_BD94:
	LDA #$00
	STA $057F
	LDA Player_Power
	CMP #$04
	BEQ loc_08_BDF8
	LDA $0559
	BEQ loc_08_BDB7
	LDA $06D8
	CMP #$19
	BNE loc_08_BDB7
	LDA $0601
	AND #$C0
	BNE loc_08_BDB7
	LDA #$02
	STA $057F
loc_08_BDB7:
	LDA Level_TilesetMinus1
	CMP #$0B
	BNE loc_08_BDF8
	LDA Player_InAir
	BNE loc_08_BDF8
	LDX #$01
loc_08_BDC4:
	LDA $0601,X
	TAY
	SEC
	SBC #$22
	CMP #$03
	BCC loc_08_BDD7
	TYA
	SEC
	SBC #$4A
	CMP #$03
	BCS loc_08_BDDD
loc_08_BDD7:
	INC $057F
	JMP loc_08_BDF8
loc_08_BDDD:
	TYA
	SEC
	SBC #$36
	CMP #$05
	BCC loc_08_BDED
	CPY #$55
	BEQ loc_08_BDED
	CPY #$56
	BNE loc_08_BDF5
loc_08_BDED:
	LDA #$02
	STA $057F
	JMP loc_08_BDF8
loc_08_BDF5:
	DEX
	BPL loc_08_BDC4
loc_08_BDF8:
	LDY Level_TilesetMinus1
	LDA Tileset_PropE,Y
	BEQ loc_08_BE72
	LDA Player_YVel
	BMI loc_08_BE72
	LDX #$03
loc_08_BE06:
	LDA Tileset_PropE,Y
	SEC
	SBC $0601,X
	CMP #$02
	BCC loc_08_BE1C
	DEX
	BPL loc_08_BE06
	LDA #$00
	STA $0580
	JMP loc_08_BE72
loc_08_BE1C:
	LDA #$00
	STA $0565
	STA $0538
	LDA $0580
	BNE loc_08_BE2B
	LDA Player_Y
loc_08_BE2B:
	AND #$F0
	STA $0580
	LDA Player_Y
	SEC
	SBC $0580
	LDY #$E0
	TAX
	AND #$F0
	BNE loc_08_BE46
	TXA
	AND #$0F
	CMP #$03
	BCS loc_08_BE46
	LDY #$D0
loc_08_BE46:
	LDA Pad_PressedNow
	BMI loc_08_BE51
	INC $0580
	LDY #$06
	BNE loc_08_BE5C
loc_08_BE51:
	LDA #$01
	LDX Player_Power
	BNE loc_08_BE59
	LDA #$80
loc_08_BE59:
	STA Sound_RequestSFX1
loc_08_BE5C:
	STY Player_YVel
	LDA Player_XVel
	BPL loc_08_BE67
	EOR #$FF
	CLC
	ADC #$01
loc_08_BE67:
	CMP #$06
	BCC loc_08_BE72
	LDA Player_XVel
	CMP #$80
	ROR A
	STA Player_XVel
loc_08_BE72:
	RTS
Player_SharedSub2:
	LDY Player_Power
	BEQ loc_08_BE79
	LDY #$02
loc_08_BE79:
	LDA $056D
	BEQ loc_08_BE7F
	INY
loc_08_BE7F:
	LDA Player_SharedData3,Y
	STA $EE
	RTS
Player_Update_Sub25:
	LDA #<Player_Update_Sub39
	STA FarCall_Target
	LDA #>Player_Update_Sub39
	STA FarCall_Target+1
	LDA #.bank(Player_Update_Sub39)
	JMP FarCall_MapC000
; A = change: Block_ChangeType, with the block's position into $0520-$0523.
Block_RequestChange:
	STA Block_ChangeType
	LDA Temp_0C
	STA $0522
	LDA Temp_0D
	AND #$F0
	STA $0523
	LDA Temp_0E
	STA $0520
	LDA Temp_0F
	AND #$F0
	STA $0521
	RTS
Player_LimitSpeedX:
	LDX #$00
	LDY #$40
	LDA Player_XVel
	BPL loc_08_BEBD
	LDY #$C0
	EOR #$FF
	CLC
	ADC #$01
loc_08_BEBD:
	STA Temp_0F
	CMP #$40
	BMI Player_MoveAxis
	STY Player_XVel
	JMP Player_MoveAxis
loc_08_BEC8:
	LDA Player_XVel,X
	EOR #$FF
	CLC
	ADC #$01
	BNE loc_08_BED3
; X = 0: X position += XVel/16 (plus $0405); X = $12: the same for Y.
Player_MoveAxis:
	LDA Player_XVel,X
loc_08_BED3:
	CPX #$00
	BNE loc_08_BEDB
	CLC
	ADC $0405
loc_08_BEDB:
	PHA
	ASL A
	ASL A
	ASL A
	ASL A
	STA Temp_0B
	LDY #$00
	PLA
	LSR A
	LSR A
	LSR A
	LSR A
	CMP #$08
	BCC loc_08_BEF0
	DEY
	ORA #$F0
loc_08_BEF0:
	STA Temp_0A
	STY Temp_0C
	LDA $0747,X
	CLC
	ADC Temp_0B
	STA $0747,X
	LDA Player_X,X
	ADC Temp_0A
	STA Player_X,X
	LDA Player_XHi,X
	ADC Temp_0C
	STA Player_XHi,X
	RTS
Player_MoveY:
	LDA Player_YVel
	BMI loc_08_BF16
	CMP #$40
	BMI loc_08_BF16
	LDA #$40
	STA Player_YVel
loc_08_BF16:
	LDX #$12
	LDA Player_PipeState
	BNE Player_MoveAxis
	LDA Gravity_Inverted
	BNE loc_08_BEC8
	BEQ Player_MoveAxis
	.res 220, $FF
