; Bank 29 ($1D), mapped at $C000-$DFFF
; ROM file offset $3A010

.segment "PRG29"

Player_FramePtrs:
Player_SetGraphics_Data1 = * + 1
	.word Player_FrameTiles
	.word Player_SetGraphics_Data1_00
	.word Player_SetGraphics_Data1_01
	.word Player_SetGraphics_Data1_02
	.word Player_SetGraphics_Data1_03
	.word Player_SetGraphics_Data1_04
	.word Player_SetGraphics_Data1_05
	.word Player_SetGraphics_Data1_06
	.word Player_SetGraphics_Data1_07
	.word Player_SetGraphics_Data1_08
	.word Player_SetGraphics_Data1_09
	.word Player_SetGraphics_Data1_0A
	.word Player_SetGraphics_Data1_0B
	.word Player_SetGraphics_Data1_0C
	.word Player_SetGraphics_Data1_0D
	.word Player_SetGraphics_Data1_0E
	.word Player_SetGraphics_Data1_0F
	.word Player_SetGraphics_Data1_10
	.word Player_SetGraphics_Data1_11
	.word Player_SetGraphics_Data1_12
	.word Player_SetGraphics_Data1_13
	.word Player_SetGraphics_Data1_14
	.word Player_SetGraphics_Data1_15
	.word Player_SetGraphics_Data1_16
	.word Player_SetGraphics_Data1_17
	.word Player_SetGraphics_Data1_18
	.word Player_SetGraphics_Data1_19
	.word Player_SetGraphics_Data1_1A
	.word Player_SetGraphics_Data1_1B
	.word Player_SetGraphics_Data1_1C
	.word Player_SetGraphics_Data1_1D
	.word Player_SetGraphics_Data1_1E
	.word Player_SetGraphics_Data1_1F
	.word Player_SetGraphics_Data1_20
	.word Player_SetGraphics_Data1_21
	.word Player_SetGraphics_Data1_22
	.word Player_SetGraphics_Data1_23
	.word Player_SetGraphics_Data1_24
	.word Player_SetGraphics_Data1_25
	.word Player_SetGraphics_Data1_26
	.word Player_SetGraphics_Data1_27
	.word Player_SetGraphics_Data1_28
	.word Player_SetGraphics_Data1_29
	.word Player_SetGraphics_Data1_2A
	.word Player_SetGraphics_Data1_2B
	.word Player_SetGraphics_Data1_2C
	.word Player_SetGraphics_Data1_2D
	.word Player_SetGraphics_Data1_2E
	.word Player_SetGraphics_Data1_2F
	.word Player_SetGraphics_Data1_30
	.word Player_SetGraphics_Data1_31
	.word Player_SetGraphics_Data1_32
	.word Player_SetGraphics_Data1_33
	.word Player_SetGraphics_Data1_34
	.word Player_SetGraphics_Data1_35
	.word Player_SetGraphics_Data1_36
	.word Player_SetGraphics_Data1_37
	.word Player_SetGraphics_Data1_38
	.word Player_SetGraphics_Data1_39
	.word Player_SetGraphics_Data1_3A
	.word Player_SetGraphics_Data1_3B
	.word Player_SetGraphics_Data1_3C
	.word Player_SetGraphics_Data1_3D
	.word Player_SetGraphics_Data1_3E
	.word Player_SetGraphics_Data1_3F
	.word Player_SetGraphics_Data1_40
	.word Player_SetGraphics_Data1_41
	.word Player_SetGraphics_Data1_42
	.word Player_SetGraphics_Data1_43
	.word Player_SetGraphics_Data1_44
	.word Player_SetGraphics_Data1_45
	.word Player_SetGraphics_Data1_46
	.word Player_SetGraphics_Data1_47
	.word Player_SetGraphics_Data1_48
	.word Player_SetGraphics_Data1_49
	.word Player_SetGraphics_Data1_4A
	.word Player_SetGraphics_Data1_4B
	.word Player_SetGraphics_Data1_4C
	.word Player_SetGraphics_Data1_4D
	.word Player_SetGraphics_Data1_4E
	.word Player_SetGraphics_Data1_4F
	.word Player_SetGraphics_Data1_50
	.word Player_SetGraphics_Data1_51
	.word Player_SetGraphics_Data1_52
	.word Player_SetGraphics_Data1_53
	.word Player_SetGraphics_Data1_54
	.word Player_SetGraphics_Data1_55
	.word Player_SetGraphics_Data1_56
	.word Player_SetGraphics_Data1_57
	.word Player_SetGraphics_Data1_58
	.word Player_SetGraphics_Data1_59
	.word Player_SetGraphics_Data1_5A
	.word Player_SetGraphics_Data1_5B
Player_FrameTiles:
	.byte $01, $03, $F1, $05, $07, $09
Player_SetGraphics_Data1_00:
	.byte $0B, $0D, $F1, $0F, $29, $2B
Player_SetGraphics_Data1_01:
	.byte $2D, $2F, $F1, $19, $1B, $1D
Player_SetGraphics_Data1_02:
	.byte $2D, $2F, $F1, $19, $1B, $09
Player_SetGraphics_Data1_03:
	.byte $21, $21, $F1, $23, $23, $F1
Player_SetGraphics_Data1_04:
	.byte $25, $25, $F1, $27, $27, $F1
Player_SetGraphics_Data1_05:
	.byte $01, $03, $F1, $05, $07, $F1
Player_SetGraphics_Data1_06:
	.byte $31, $33, $F1, $35, $37, $39
Player_SetGraphics_Data1_07:
	.byte $01, $03, $F1, $05, $07, $39
Player_SetGraphics_Data1_08:
	.byte $01, $03, $F1, $05, $07, $09
Player_SetGraphics_Data1_09:
	.byte $01, $03, $F1, $05, $07, $3B
Player_SetGraphics_Data1_0A:
	.byte $F1, $F1, $F1, $3D, $3F, $F1
Player_SetGraphics_Data1_0B:
	.byte $01, $03, $F1, $05, $07, $F1
Player_SetGraphics_Data1_0C:
	.byte $0B, $0D, $F1, $0F, $29, $F1
Player_SetGraphics_Data1_0D:
	.byte $2D, $2F, $F1, $19, $1B, $F1
Player_SetGraphics_Data1_0E:
	.byte $31, $33, $F1, $35, $37, $F1
Player_SetGraphics_Data1_0F:
	.byte $09, $2F, $F1, $1D, $1F, $F1
Player_SetGraphics_Data1_10:
	.byte $2D, $2F, $F1, $39, $3B, $F1
Player_SetGraphics_Data1_11:
	.byte $31, $31, $F1, $33, $33, $F1
Player_SetGraphics_Data1_12:
	.byte $35, $35, $F1, $37, $37, $F1
Player_SetGraphics_Data1_13:
	.byte $3D, $3D, $F1, $3F, $3F, $F1
Player_SetGraphics_Data1_14:
	.byte $2D, $2F, $F1, $19, $1B, $F1
Player_SetGraphics_Data1_15:
	.byte $0B, $0D, $F1, $0F, $29, $2B
Player_SetGraphics_Data1_16:
	.byte $2D, $2F, $F1, $19, $1B, $1D
Player_SetGraphics_Data1_17:
	.byte $2D, $2F, $F1, $A9, $AB, $F1
Player_SetGraphics_Data1_18:
	.byte $2D, $2F, $F1, $A9, $AD, $F1
Player_SetGraphics_Data1_19:
	.byte $01, $03, $05, $07, $09, $0B
Player_SetGraphics_Data1_1A:
	.byte $0D, $0F, $39, $3B, $3D, $3F
Player_SetGraphics_Data1_1B:
	.byte $19, $1B, $1D, $1F, $21, $23
Player_SetGraphics_Data1_1C:
	.byte $25, $27, $29, $2B, $2D, $2F
Player_SetGraphics_Data1_1D:
	.byte $31, $33, $F1, $35, $37, $F1
Player_SetGraphics_Data1_1E:
	.byte $25, $29, $2D, $33, $37, $0D
Player_SetGraphics_Data1_1F:
	.byte $25, $29, $2D, $33, $37, $0F
Player_SetGraphics_Data1_20:
	.byte $19, $1D, $21, $1B, $1F, $23
Player_SetGraphics_Data1_21:
	.byte $25, $29, $2D, $27, $2B, $2F
Player_SetGraphics_Data1_22:
	.byte $25, $29, $2D, $33, $37, $3B
Player_SetGraphics_Data1_23:
	.byte $01, $01, $F1, $03, $03, $F1
Player_SetGraphics_Data1_24:
	.byte $05, $05, $F1, $07, $07, $F1
Player_SetGraphics_Data1_25:
	.byte $09, $09, $F1, $0B, $0B, $F1
Player_SetGraphics_Data1_26:
	.byte $31, $33, $F1, $35, $37, $F1
Player_SetGraphics_Data1_27:
	.byte $31, $35, $F1, $39, $3D, $F1
Player_SetGraphics_Data1_28:
	.byte $01, $03, $F1, $05, $07, $09
Player_SetGraphics_Data1_29:
	.byte $01, $03, $F1, $0B, $0D, $0F
Player_SetGraphics_Data1_2A:
	.byte $01, $03, $F1, $21, $23, $25
Player_SetGraphics_Data1_2B:
	.byte $31, $33, $F1, $35, $37, $F1
Player_SetGraphics_Data1_2C:
	.byte $27, $19, $F1, $1D, $1F, $F1
Player_SetGraphics_Data1_2D:
	.byte $F1, $F1, $F1, $35, $37, $F1
Player_SetGraphics_Data1_2E:
	.byte $F1, $F1, $F1, $31, $33, $F1
Player_SetGraphics_Data1_2F:
	.byte $29, $2B, $F1, $2D, $2F, $F1
Player_SetGraphics_Data1_30:
	.byte $39, $3B, $F1, $3D, $3F, $F1
Player_SetGraphics_Data1_31:
	.byte $F1, $F1, $F1, $2F, $2F, $F1
Player_SetGraphics_Data1_32:
	.byte $F1, $F1, $F1, $2B, $2D, $F1
Player_SetGraphics_Data1_33:
	.byte $29, $2B, $F1, $0D, $0F, $27
Player_SetGraphics_Data1_34:
	.byte $29, $2B, $F1, $09, $0B, $25
Player_SetGraphics_Data1_35:
	.byte $29, $2B, $F1, $01, $03, $3F
Player_SetGraphics_Data1_36:
	.byte $29, $2B, $F1, $01, $03, $05
Player_SetGraphics_Data1_37:
	.byte $29, $2B, $F1, $01, $03, $07
Player_SetGraphics_Data1_38:
	.byte $29, $2B, $F1, $31, $33, $3D
Player_SetGraphics_Data1_39:
	.byte $29, $2B, $F1, $35, $37, $3D
Player_SetGraphics_Data1_3A:
	.byte $29, $2B, $F1, $39, $3B, $3D
Player_SetGraphics_Data1_3B:
	.byte $29, $2B, $F1, $0D, $1F, $25
Player_SetGraphics_Data1_3C:
	.byte $29, $2B, $F1, $0D, $2D, $2F
Player_SetGraphics_Data1_3D:
	.byte $F1, $F1, $F1, $05, $07, $F1
Player_SetGraphics_Data1_3E:
	.byte $F1, $F1, $F1, $01, $03, $F1
Player_SetGraphics_Data1_3F:
	.byte $F1, $F1, $F1, $19, $1B, $F1
Player_SetGraphics_Data1_40:
	.byte $F1, $F1, $F1, $21, $23, $F1
Player_SetGraphics_Data1_41:
	.byte $F1, $F1, $F1, $1D, $1F, $F1
Player_SetGraphics_Data1_42:
	.byte $05, $07, $F1, $A9, $AB, $F1
Player_SetGraphics_Data1_43:
	.byte $05, $07, $F1, $A9, $AD, $F1
Player_SetGraphics_Data1_44:
	.byte $29, $2B, $F1, $01, $03, $05
Player_SetGraphics_Data1_45:
	.byte $F1, $F1, $F1, $25, $27, $F1
Player_SetGraphics_Data1_46:
	.byte $F1, $F1, $F1, $29, $2B, $F1
Player_SetGraphics_Data1_47:
	.byte $F1, $F1, $F1, $29, $2F, $F1
Player_SetGraphics_Data1_48:
	.byte $F1, $F1, $F1, $25, $2D, $F1
Player_SetGraphics_Data1_49:
	.byte $F1, $F1, $F1, $09, $0B, $F1
Player_SetGraphics_Data1_4A:
	.byte $F1, $F1, $F1, $0D, $0D, $F1
Player_SetGraphics_Data1_4B:
	.byte $F1, $F1, $F1, $31, $33, $F1
Player_SetGraphics_Data1_4C:
	.byte $F1, $F1, $F1, $35, $37, $F1
Player_SetGraphics_Data1_4D:
	.byte $F1, $F1, $F1, $0F, $3F, $F1
Player_SetGraphics_Data1_4E:
	.byte $19, $1B, $F1, $1D, $21, $F1
Player_SetGraphics_Data1_4F:
	.byte $19, $1B, $F1, $1D, $21, $23
Player_SetGraphics_Data1_50:
	.byte $1D, $1F, $F1, $2B, $3B, $F1
Player_SetGraphics_Data1_51:
	.byte $F1, $F1, $F1, $39, $3B, $F1
Player_SetGraphics_Data1_52:
	.byte $01, $03, $F1, $05, $07, $F1
Player_SetGraphics_Data1_53:
	.byte $09, $0B, $F1, $0D, $0F, $F1
Player_SetGraphics_Data1_54:
	.byte $09, $0B, $F1, $0D, $0F, $3F
Player_SetGraphics_Data1_55:
	.byte $F1, $F1, $F1, $21, $23, $F1
Player_SetGraphics_Data1_56:
	.byte $11, $13, $F1, $21, $23, $F1
Player_SetGraphics_Data1_57:
	.byte $15, $17, $F1, $25, $27, $F1
Player_SetGraphics_Data1_58:
	.byte $F1, $F1, $F1, $19, $1B, $F1
Player_SetGraphics_Data1_59:
	.byte $F1, $F1, $F1, $1D, $1F, $F1
Player_SetGraphics_Data1_5A:
	.byte $11, $13, $F1, $21, $23, $F1
Player_SetGraphics_Data1_5B:
	.byte $15, $17, $F1, $25, $27, $3D
Player_SetGraphics_Data2:
	.res 18, $00
	.byte $02, $02, $00, $00, $00, $00, $00, $00, $01, $01, $01, $01, $01, $01, $01, $01
	.byte $01, $01, $01, $01, $01, $01, $01, $02, $02, $02, $02, $02, $02, $02, $02, $02
	.byte $02, $02
	.res 29, $03
	.byte $00, $03, $04, $04, $04, $02, $04, $04, $02, $02, $04, $04, $F8, $0A, $F8, $12
	.byte $08, $0A, $08, $12, $01, $09, $00, $08, $02, $0A, $FE, $06
Player_SetGraphics_Data3:
	.byte $97
Player_Update_Data26:
	.byte $9C, $9C, $A1, $A6, $AB
Player_Update_Data27:
	.byte $B0, $B5, $BA, $BA, $BF, $C4, $C9, $CE, $D3, $D8, $D8, $DD, $E2, $E7, $EC
Player_SharedData8:
	.byte $00, $07, $0E
; CHR banks for the player's frame ($EE), character and power.
Player_SetGraphics:
	LDX $EE
	LDA Player_SetGraphics_Data2,X
	STA Temp_00
	LDY Player_Current
	LDA Player_Character,Y
	TAY
	LDA Player_Power
	CLC
	ADC Player_SharedData8,Y
	TAY
	LDA Player_SetGraphics_Data3,Y
	CLC
	ADC Temp_00
	STA CHRBank_Regs+2
	LDA Player_X
	SEC
	SBC Scroll_X
	STA Player_ScreenX
	LDA Player_Y
	SEC
	SBC Camera_Y
	STA Player_ScreenY
	LDA Player_YHi
	SBC $0535
	STA $0537
	LDA Player_HurtTimer
	BEQ loc_29_C3B1
	DEC Player_HurtTimer
	AND #$02
	BEQ loc_29_C3B1
	JMP loc_29_C5BC
loc_29_C3B1:
	LDA $0543
	BNE loc_29_C3CB
	LDA $0541
	BEQ loc_29_C3EC
	LDA Frame_Counter
	AND #$01
	BEQ loc_29_C3CB
	DEC $0541
	BNE loc_29_C3CB
	LDA #$00
	STA $05D4
loc_29_C3CB:
	LDA Frame_Counter
	AND #$0F
	LDY $0543
	BNE loc_29_C3E8
	LDY $0541
	CPY #$20
	BNE loc_29_C3E6
	LDY $055D
	BNE loc_29_C3E6
	LDY $04EC
	STY Music_Request
loc_29_C3E6:
	BCS loc_29_C3EA
loc_29_C3E8:
	LSR A
	LSR A
loc_29_C3EA:
	AND #$03
loc_29_C3EC:
	STA Temp_00
	LDA Player_PipeState
	LDA $057E
	ORA $0580
	BEQ loc_29_C3FF
	LDA #$20
	ORA Temp_00
	STA Temp_00
loc_29_C3FF:
	TXA
	ASL A
	TAX
	LDA Player_FramePtrs,X
	STA $E1
	LDA Player_SetGraphics_Data1,X
	STA $E2
	LDX Player_SpriteOffset
	LDY #$00
	LDA ($E1),Y
	STA Sprite_RAM+13,X
	INY
	LDA ($E1),Y
	STA Sprite_RAM+17,X
	INY
	LDA ($E1),Y
	STA Sprite_RAM+21,X
	INY
	LDA ($E1),Y
	STA Sprite_RAM+1,X
	INY
	LDA ($E1),Y
	STA Sprite_RAM+5,X
	INY
	LDA ($E1),Y
	STA Sprite_RAM+9,X
	LDA $EF
	AND #$C0
	ORA Temp_00
	STA Sprite_RAM+2,X
	STA Sprite_RAM+6,X
	STA Sprite_RAM+10,X
	STA Sprite_RAM+14,X
	STA Sprite_RAM+18,X
	STA Sprite_RAM+22,X
	LDA Sprite_RAM+1,X
	CMP Sprite_RAM+5,X
	BNE loc_29_C467
	LDA Sprite_RAM+14,X
	AND #$BF
	STA Sprite_RAM+2,X
	STA Sprite_RAM+14,X
	ORA #$40
	STA Sprite_RAM+6,X
	STA Sprite_RAM+18,X
loc_29_C467:
	LDA Player_ScreenY
	STA Sprite_RAM+12,X
	STA Sprite_RAM+16,X
	STA Sprite_RAM+20,X
	CLC
	ADC #$10
	STA Sprite_RAM,X
	STA Sprite_RAM+4,X
	STA Sprite_RAM+8,X
	LDA Player_ScreenX
	STA Sprite_RAM+3,X
	STA Sprite_RAM+15,X
	CLC
	ADC #$08
	STA Sprite_RAM+7,X
	STA Sprite_RAM+19,X
	CLC
	ADC #$08
	STA Sprite_RAM+11,X
	STA Sprite_RAM+23,X
	LDA $EF
	AND #$40
	BEQ loc_29_C4EF
	LDA Sprite_RAM+1,X
	PHA
	LDA Sprite_RAM+5,X
	STA Sprite_RAM+1,X
	PLA
	STA Sprite_RAM+5,X
	LDA Sprite_RAM+11,X
	CLC
	ADC #$E8
	STA Sprite_RAM+11,X
	STA Sprite_RAM+23,X
	LDA Sprite_RAM+13,X
	PHA
	LDA Sprite_RAM+17,X
	STA Sprite_RAM+13,X
	PLA
	STA Sprite_RAM+17,X
	LDA $053D
	BEQ loc_29_C4EF
	LDA Sprite_RAM+3,X
	CLC
	ADC #$08
	STA Sprite_RAM+3,X
	STA Sprite_RAM+15,X
	LDA Sprite_RAM+7,X
	CLC
	ADC #$08
	STA Sprite_RAM+7,X
	STA Sprite_RAM+19,X
	LDA Sprite_RAM+11,X
	CLC
	ADC #$08
	STA Sprite_RAM+11,X
	STA Sprite_RAM+23,X
loc_29_C4EF:
	LDA Gravity_Inverted
	BEQ loc_29_C527
	LDA Player_ScreenY
	STA Sprite_RAM,X
	STA Sprite_RAM+4,X
	STA Sprite_RAM+8,X
	CLC
	ADC #$10
	STA Sprite_RAM+12,X
	STA Sprite_RAM+16,X
	STA Sprite_RAM+20,X
	LDA Sprite_RAM+2,X
	ORA #$80
	STA Sprite_RAM+2,X
	STA Sprite_RAM+14,X
	STA Sprite_RAM+10,X
	LDA Sprite_RAM+6,X
	ORA #$80
	STA Sprite_RAM+6,X
	STA Sprite_RAM+18,X
	STA Sprite_RAM+22,X
loc_29_C527:
	LDA $056D
	BEQ loc_29_C578
	LDY #$F4
	LDA Player_Power
	BNE loc_29_C534
	LDY #$F4
loc_29_C534:
	STY Temp_00
	LDY $056D
	DEY
	LDA a:Objects_Var1,Y
	BEQ loc_29_C546
	LDA Temp_00
	CLC
	ADC #$08
	STA Temp_00
loc_29_C546:
	LDA Player_InAir
	BEQ loc_29_C55D
	LDA Player_YVel
	BPL loc_29_C550
	EOR #$FF
loc_29_C550:
	LSR A
	LSR A
	LSR A
	LSR A
	SEC
	SBC #$03
	EOR #$FF
	BPL loc_29_C55D
	LDA #$00
loc_29_C55D:
	CLC
	ADC Temp_00
	CLC
	ADC Player_ScreenY
	STA Sprite_RAM+12,X
	STA Sprite_RAM+16,X
	STA Sprite_RAM+20,X
	CLC
	ADC #$10
	STA Sprite_RAM,X
	STA Sprite_RAM+4,X
	STA Sprite_RAM+8,X
loc_29_C578:
	LDA $EE
	CMP #$2D
	BNE loc_29_C59E
	LDA Sprite_RAM,X
	STA Sprite_RAM+20,X
	LDA #$F8
	LDY $EF
	BEQ loc_29_C58C
	LDA #$10
loc_29_C58C:
	CLC
	ADC Sprite_RAM+15,X
	STA Sprite_RAM+23,X
	LDA #$1B
	STA Sprite_RAM+21,X
	LDA Sprite_RAM+14,X
	STA Sprite_RAM+22,X
loc_29_C59E:
	LDA $EF
	AND #$80
	BEQ loc_29_C5BC
	LDA Sprite_RAM,X
	STA Sprite_RAM+12,X
	STA Sprite_RAM+16,X
	STA Sprite_RAM+20,X
	CLC
	ADC #$F0
	STA Sprite_RAM,X
	STA Sprite_RAM+4,X
	STA Sprite_RAM+8,X
loc_29_C5BC:
	LDA #$00
	STA $0579
	LDY #$FF
	LDA $0537
	BPL loc_29_C5D6
	LDA Player_ScreenY
	CLC
	ADC #$10
	LDA #$00
	ADC $0537
	BNE loc_29_C5E4
	BEQ loc_29_C5FB
loc_29_C5D6:
	BNE loc_29_C5E4
	LDA Player_ScreenY
	CMP #$C0
	BCS loc_29_C5E4
	CMP #$B0
	BCS loc_29_C5F1
	BCC loc_29_C5FB
loc_29_C5E4:
	INC $0579
	TYA
	STA Sprite_RAM+12,X
	STA Sprite_RAM+16,X
	STA Sprite_RAM+20,X
loc_29_C5F1:
	TYA
	STA Sprite_RAM,X
	STA Sprite_RAM+4,X
	STA Sprite_RAM+8,X
loc_29_C5FB:
	LDY #$05
loc_29_C5FD:
	LDA Sprite_RAM+1,X
	CMP #$F1
	BNE loc_29_C609
	LDA #$F8
	STA Sprite_RAM,X
loc_29_C609:
	INX
	INX
	INX
	INX
	DEY
	BPL loc_29_C5FD
	LDA Player_PipeState
	BEQ loc_29_C662
	LDA Slope_Ptr
	SEC
	SBC Scroll_X
	STA Sprite_RAM+3
	STA Sprite_RAM+7
	CLC
	ADC #$08
	STA Sprite_RAM+11
	STA Sprite_RAM+15
	LDA Slope_Ptr+1
	SEC
	SBC Camera_Y
	PHA
	CMP #$F0
	BCC loc_29_C636
	LDA #$00
loc_29_C636:
	STA Sprite_RAM
	STA Sprite_RAM+8
	PLA
	CLC
	ADC #$10
	STA Sprite_RAM+4
	STA Sprite_RAM+12
	LDA #$77
	STA Sprite_RAM+1
	STA Sprite_RAM+5
	STA Sprite_RAM+9
	STA Sprite_RAM+13
	LDA #$20
	STA Sprite_RAM+2
	STA Sprite_RAM+6
	STA Sprite_RAM+10
	STA Sprite_RAM+14
loc_29_C662:
	RTS
Player_Update_Sub26:
	LDA $0544
	BEQ loc_29_C677
	DEC $0544
	JSR Player_SetGraphics
	LDA $05DC
	BEQ loc_29_C676
	JSR Player_Update_Sub17
loc_29_C676:
	RTS
loc_29_C677:
	LDA $F1
	BEQ loc_29_C67E
	JMP loc_29_CBD1
loc_29_C67E:
	LDA $0568
	BPL loc_29_C6CF
	LDA #$00
	STA $0684
	STA Player_XVel
	INC $0568
	LDA $0568
	STA Player_YVel
	BNE loc_29_C697
	INC $0568
loc_29_C697:
	LDA Gravity_Inverted
	BEQ loc_29_C6AA
	LDA Player_YHi
	CMP #$01
	BCC loc_29_C6AA
	LDA Player_Y
	CMP #$B0
	BCC loc_29_C6AA
	BCS loc_29_C6BB
loc_29_C6AA:
	LDA Player_YHi
	BPL loc_29_C6CF
	LDA #$01
	STA Player_YHi
	LDA #$B0
	STA Player_Y
	LDA #$D0
	STA $0568
loc_29_C6BB:
	LDA $0375
	BEQ loc_29_C6C6
	LDA #$03
	STA $03C7
	RTS
loc_29_C6C6:
	LDA #$00
	STA $0713
	INC a:Level_ExitRequest
	RTS
loc_29_C6CF:
	LDA $0542
	BEQ loc_29_C6D8
	JSR Player_Update_Sub30
	RTS
loc_29_C6D8:
	LDA $0543
	BEQ loc_29_C6EE
	CMP #$1F
	BNE loc_29_C6E7
	DEC $0543
	JMP loc_29_C6EE
loc_29_C6E7:
	JSR Player_SetGraphics
	DEC $0543
	RTS
loc_29_C6EE:
	LDA $053F
	BEQ loc_29_C72F
	CMP #$30
	BCS loc_29_C756
	LSR A
	LSR A
	TAX
	LDY Player_Power
	BNE loc_29_C706
	STX Temp_00
	LDA #$0B
	SEC
	SBC Temp_00
	TAX
loc_29_C706:
	AND #$01
	PHP
	LDA Player_Update_Data2,X
	STA $EE
	JSR Player_SetGraphics
	LDY Player_Current
	LDA Player_Character,Y
	TAY
	LDA Player_SharedData8,Y
	TAY
	LDA Player_Update_Data26,Y
	PLP
	BEQ loc_29_C728
	LDA Player_Update_Data27,Y
	CLC
	ADC #$01
loc_29_C728:
	STA CHRBank_Regs+2
	DEC $053F
	RTS
loc_29_C72F:
	LDA $0547
	BEQ loc_29_C78B
	LDA $056D
	BEQ loc_29_C743
	LDA #$00
	STA $056D
	LDA #$18
	STA $0542
loc_29_C743:
	LDA #$14
	STA Player_XVel
	LDA Player_InAir
	BNE loc_29_C751
	DEC $0547
	JMP Player_Update_Sub28
loc_29_C751:
	JSR Player_LimitSpeedX
	BNE loc_29_C78B
loc_29_C756:
	SEC
	SBC #$30
	INC $053F
	LDA $053F
	SEC
	SBC #$30
	AND #$1F
	BEQ loc_29_C784
loc_29_C766:
	TAY
	LDA Player_Power
	PHA
	TYA
	AND #$08
	BEQ loc_29_C773
	LDA $F3
	STA Player_Power
loc_29_C773:
	LDY Player_Power
	LDA Player_Update_Data5,Y
	STA $EE
	JSR Player_Update_Sub11
	JSR Player_SetGraphics
	PLA
	STA Player_Power
	RTS
loc_29_C784:
	LDA #$00
	STA $053F
	BEQ loc_29_C766
loc_29_C78B:
	LDA $0548
	BNE loc_29_C793
	JMP loc_29_C84B
loc_29_C793:
	PHA
	LDA #$00
	STA $5B
	INC Scroll_X
	BNE loc_29_C79E
	INC Scroll_XHi
loc_29_C79E:
	LDA Scroll_XHi
	BNE loc_29_C7A8
	LDA Scroll_X
	CMP #$60
	BCC loc_29_C7C1
loc_29_C7A8:
	INC $053E
	LDA $053E
	CLC
	ADC $0553
	BCC loc_29_C7C1
	INC Scroll_Y
	LDA Objects_Y+4
	SEC
	SBC #$01
	STA Objects_Y+4
	BCS loc_29_C7C1
	DEC Objects_YHi+4
loc_29_C7C1:
	PLA
	JSR JumpTable_Dispatch
Player_Update_Table:
	.word Player_Update_Table_00
	.word Player_Update_Table_01
	.word Player_Update_Table_02
	.word Player_Update_Table_03
	.word Player_Update_Table_04
Player_Update_Table_00:
	RTS
Player_Update_Table_01:
	LDA #$EF
	STA Camera_Y
	LDA Scroll_X
	CMP #$80
	BCC loc_29_C7E2
	LDA #$A0
	STA Player_YVel
	INC $0548
loc_29_C7E2:
	LDA #$01
	STA $EF
	LDA #$20
	STA Player_XVel
	JMP Player_Update_Sub28
Player_Update_Table_02:
	LDA Player_X
	CMP #$36
	BCC loc_29_C811
	JSR Player_MoveY
	JSR Player_LimitSpeedX
	LDA Player_YVel
	CLC
	ADC #$04
	STA Player_YVel
	CMP #$0F
	BMI Player_Update_Sub27
	INC $0548
Player_Update_Sub27:
	LDY Player_Power
	LDA Player_Update_Data5,Y
	STA $EE
	JMP Player_SetGraphics
loc_29_C811:
	JMP Player_Update_Sub28
Player_Update_Table_03:
	LDA #$02
	STA $EF
	LDA #$EC
	STA Player_YVel
	JSR Player_Update_Sub28
	LDA Scroll_Y
	CMP #$70
	BCC loc_29_C82D
	LDA #$03
	STA $03C7
	INC $0548
loc_29_C82D:
	RTS
Player_Update_Table_04:
	JSR Player_MoveY
	LDA Player_YVel
	BMI loc_29_C83D
	LDA #$00
	STA $0548
	STA $05D3
loc_29_C83D:
	LDA Player_YVel
	CLC
	ADC #$04
	STA Player_YVel
	JSR Player_Update_Sub16
	JSR Player_Update_Sub27
	RTS
loc_29_C84B:
	LDA $07AF
	CMP #$03
	BMI loc_29_C86E
	CMP #$07
	BMI loc_29_C861
	LDA Player_Y
	CLC
	ADC #$02
	STA Player_Y
	BCC loc_29_C861
	INC Player_YHi
loc_29_C861:
	LDY Player_Power
	LDA Player_Update_Data5,Y
	STA $EE
	JSR Player_SetGraphics
	JMP loc_29_C911
loc_29_C86E:
	LDA Player_PipeState
	BPL loc_29_C876
	JMP loc_29_C9B1
loc_29_C876:
	BNE loc_29_C87B
	JMP loc_29_C8F9
loc_29_C87B:
	LDA $0500
	BNE loc_29_C8AD
	LDA Player_PipeState
	AND #$1C
	CMP #$14
	BNE loc_29_C891
	LDA #$05
	STA $0373
	JMP loc_29_C8A2
loc_29_C891:
	LSR A
	LSR A
	STA $03C7
	CMP #$01
	BNE loc_29_C8A2
	INC Level_ExitRequest
	LDA #$00
	STA $0713
	RTS
loc_29_C8A2:
	LDA Player_PipeState
	AND #$03
	ORA #$80
	STA Player_PipeState
	RTS
loc_29_C8AD:
	LDA Player_PipeState
	AND #$03
	CMP #$02
	BPL loc_29_C8D8
	LDA $0500
	CMP #$10
	BMI loc_29_C8D7
	PHA
	JSR Player_PipeWalk
	PLA
	CMP #$24
	BPL loc_29_C8D7
	LDX Player_SpriteOffset
	LDA #$F8
	STA Sprite_RAM,X
	STA Sprite_RAM+4,X
	STA Sprite_RAM+12,X
	STA Sprite_RAM+16,X
loc_29_C8D7:
	RTS
loc_29_C8D8:
	JSR Player_Update_Sub29
	LDA $0500
	CMP #$10
	BCS loc_29_C8F8
	LDA Player_SpriteOffset
	LDX Player_YVel
	BPL loc_29_C8EC
	CLC
	ADC #$0C
loc_29_C8EC:
	TAX
	LDA #$F8
	STA Sprite_RAM,X
	STA Sprite_RAM+4,X
	STA Sprite_RAM+8,X
loc_29_C8F8:
	RTS
loc_29_C8F9:
	JMP loc_08_A1B2
Player_Update_Data28:
	.byte $FB, $FB, $FB, $FB, $F9, $FB, $FB
Player_Update_Data29:
	.byte $06, $06, $06, $06, $08, $06, $06
Player_Update_Data30:
	.byte $01, $F7, $F7, $F7, $03, $F7, $F7
loc_29_C911:
	LDY Objects_SpriteOffset+5
	LDX Player_Power
	LDA $EF
	PHP
	LDA Player_Update_Data29,X
	PLP
	BNE loc_29_C922
	LDA Player_Update_Data28,X
loc_29_C922:
	CLC
	ADC Player_ScreenX
	STA Sprite_RAM+3,Y
	CLC
	ADC #$08
	STA Sprite_RAM+7,Y
	LDA Player_YHi
	STA Temp_00
	LDA Player_Update_Data30,X
	BPL loc_29_C939
	DEC Temp_00
loc_29_C939:
	CLC
	ADC Player_ScreenY
	BCC loc_29_C940
	INC Temp_00
loc_29_C940:
	LDX Temp_00
	CPX #$01
	BPL loc_29_C961
	STA Sprite_RAM,Y
	STA Sprite_RAM+4,Y
	LDA #$99
	STA Sprite_RAM+1,Y
	STA Sprite_RAM+5,Y
	LDA Frame_Counter
	AND #$06
	LSR A
	STA Sprite_RAM+2,Y
	ORA #$40
	STA Sprite_RAM+6,Y
loc_29_C961:
	RTS
Player_Update_Data31:
	.byte $00, $40
Player_Update_Sub28:
	LDA $EF
	AND #$02
	BEQ loc_29_C975
	JSR Player_MoveY
	LDY Player_Power
	LDA Player_SharedData4,Y
	JMP loc_29_C995
loc_29_C975:
	LDA $EF
	AND #$01
	TAY
	LDA Player_Update_Data31,Y
	ORA $EF
	STA $EF
	JSR Player_LimitSpeedX
	LDA Frame_Counter
	AND #$06
	LSR A
	STA Temp_00
Player_SharedSub3:
	LDA Player_Power
	ASL A
	ASL A
	ORA Temp_00
	TAY
	LDA Player_SharedData2,Y
loc_29_C995:
	STA $EE
	JSR Player_SetGraphics
	RTS
Player_Update_Data32:
Player_Update_Data33 = * + 1
	.word loc_29_C9C8
	.word Player_Update_Data33_00
	.word Player_Update_Data33_01
	.word Player_Update_Data33_02
	.word Player_Update_Data33_03
	.word Player_Update_Data33_04
Player_PipeWalk_Data1:
	.word loc_63_F808
Player_SharedData9:
	.word loc_63_F808
Player_Update_Data33_02_Data1:
	.byte $00, $01
Player_Update_Data33_02_Data2:
	.byte $01, $FF
Player_Update_Data33_02_Data3:
	.byte $00, $FF
loc_29_C9B1:
	LDA #$08
	STA $79E0
	LDA $0373
	ASL A
	TAY
	LDA Player_Update_Data32,Y
	STA Temp_00
	LDA Player_Update_Data33,Y
	STA Temp_01
	JMP (Temp_00)
loc_29_C9C8:
	RTS
Player_Update_Data33_00:
	LDA #$83
	STA Player_PipeState
	JSR Player_PipeDir
	LDA $0500
	BNE loc_29_C9D9
	JMP Player_StopAll
loc_29_C9D9:
	CMP #$20
	LDA Player_SpriteOffset
	BCC loc_29_C9E3
	JMP loc_29_C8EC
loc_29_C9E3:
	RTS
Player_Update_Data33_01:
	LDA #$82
	STA Player_PipeState
	STA Player_InAir
	LDA #$30
	STA Player_YVel
	LDA Player_PipeState
	PHA
	LDA #$00
	STA Player_PipeState
	JSR Player_MoveY
	PLA
	STA Player_PipeState
	JSR Player_PipeDir
	LDA $0500
	BNE loc_29_CA15
	LDA #$00
	STA $0565
	STA Player_PipeState
	STA Player_XVel
	LDA #$38
	STA Player_YVel
loc_29_CA15:
	RTS
Player_Update_Data33_02:
	LDA #$80
	STA Player_PipeState
	LDA #$40
	STA $EF
	LDY #$00
loc_29_CA21:
	LDA Frame_Counter
	LSR A
	BCC loc_29_CA42
	LDA Player_Update_Data33_02_Data1,Y
	STA $5B
	LDA Scroll_X
	LDX Scroll_XHi
	BNE loc_29_CA35
	CMP #$80
	BCC loc_29_CA42
loc_29_CA35:
	CLC
	ADC Player_Update_Data33_02_Data2,Y
	STA Scroll_X
	LDA Player_Update_Data33_02_Data3,Y
	ADC Scroll_XHi
	STA Scroll_XHi
loc_29_CA42:
	JSR Player_PipeWalk
	LDX Player_SpriteOffset
	LDA #$F8
	STA Sprite_RAM+8,X
	LDA $0500
	BNE loc_29_CA55
	JSR Player_StopAll
loc_29_CA55:
	RTS
Player_Update_Data33_03:
	LDA #$81
	STA Player_PipeState
	LDA #$00
	STA $EF
	LDY #$01
	JMP loc_29_CA21
Player_Update_Data33_04_Data1:
	.byte $1F, $00
Player_Update_Data33_04:
	LDA Level_IsVertical
	BNE loc_29_CAE9
	LDA #$FE
	LDX #$01
	LDY Player_YVel
	BMI loc_29_CA76
	LDA #$02
	DEX
loc_29_CA76:
	STA $0779
	CLC
	ADC Scroll_Y
	STA Scroll_Y
	STA Camera_Y
	LDY Player_YVel
	BPL loc_29_CA8B
	BCS loc_29_CAA8
	LDA #$00
	BEQ loc_29_CA91
loc_29_CA8B:
	CMP #$EF
	BCC loc_29_CAA8
	LDA #$EF
loc_29_CA91:
	STA Scroll_Y
	LDA #$00
	LDY Player_YVel
	BMI loc_29_CA9C
	CLC
	ADC #$01
loc_29_CA9C:
	EOR Gravity_Inverted
	CLC
	ADC #$01
	STA $0373
	JMP Player_Event567
loc_29_CAA8:
	LDA Player_Update_Data33_04_Data1,X
	STA Temp_09
	LDA #$08
	STA Temp_0A
	JSR Player_DetectTiles
	SEC
	SBC #$B3
	CMP #$02
	BCC loc_29_CAD0
	LDA #$10
	CPX #$00
	BEQ loc_29_CAC5
	DEC Player_YHi
	LDA #$F0
loc_29_CAC5:
	CLC
	ADC Player_Y
	AND #$F0
	STA Player_Y
	BCC loc_29_CAD0
	INC Player_YHi
loc_29_CAD0:
	RTS
Player_Update_Data33_04_Data2:
	.byte $1E
Player_Update_Data33_04_Data3:
	.byte $12, $02, $12, $1E, $02, $02, $02, $1E, $0E, $1E, $02, $02, $0E, $02, $02
Player_Update_Data33_04_Data4:
	.byte $02, $FE, $02, $FE
Player_Update_Data33_04_Data5:
	.byte $02, $03, $01, $00
loc_29_CAE9:
	LDA Player_PipeState
	AND #$03
	PHA
	TAY
	LDX #$00
	CPY #$02
	BMI loc_29_CB12
	LDX #$12
	LDA Player_Update_Data33_04_Data4,Y
	BPL loc_29_CB0A
	LDA Player_ScreenY
	CMP #$68
	LDA #$00
	BCC loc_29_CB15
	DEC Player_XHi,X
	JMP loc_29_CB12
loc_29_CB0A:
	LDA Player_ScreenY
	CMP #$38
	LDA #$00
	BCS loc_29_CB15
loc_29_CB12:
	LDA Player_Update_Data33_04_Data4,Y
loc_29_CB15:
	CLC
	ADC Player_X,X
	AND #$FE
	STA Player_X,X
	BCC loc_29_CB20
	INC Player_XHi,X
loc_29_CB20:
	AND #$0F
	TAX
	CPY #$02
	BMI loc_29_CB5E
	LDA Player_X
	AND #$F0
	ORA #$08
	STA Player_X
	LDA #$01
	STA $5B
	LDA Player_Update_Data33_04_Data4,Y
	BPL loc_29_CB3D
	DEC $5B
	DEC $0535
loc_29_CB3D:
	STA $0779
	CLC
	ADC Camera_Y
	STA Camera_Y
	BCC loc_29_CB4C
	INC $0535
loc_29_CB4C:
	LDY $0535
	JSR Coord_AddYWrap
	STA Scroll_Y
	STY $13
	LDA Player_Y
	SEC
	SBC Camera_Y
	STA Player_ScreenY
loc_29_CB5E:
	PLA
	CPX #$00
	BNE loc_29_CBA8
	ASL A
	ASL A
	LDX #$01
	TAY
loc_29_CB68:
	LDA Player_Update_Data33_04_Data2,Y
	STA Temp_09
	LDA Player_Update_Data33_04_Data3,Y
	STA Temp_0A
	JSR Player_DetectTiles
	STA Temp_00
	SEC
	SBC #$92
	CMP #$02
	BCS loc_29_CB81
	JMP loc_29_CBA9
loc_29_CB81:
	LDA Temp_00
	CMP #$9E
	BNE loc_29_CB8A
	JMP loc_29_CBA9
loc_29_CB8A:
	LDA Temp_00
	SEC
	SBC #$50
	CMP #$04
	BCS loc_29_CBA3
	STX Temp_00
	LDA Player_PipeState
	AND #$82
	EOR #$02
	ORA Temp_00
	STA Player_PipeState
	LDX #$00
loc_29_CBA3:
	INY
	INY
	DEX
	BPL loc_29_CB68
loc_29_CBA8:
	RTS
loc_29_CBA9:
	LDA Player_PipeState
	AND #$03
	TAY
	BNE loc_29_CBB8
	LDA Player_X
	CLC
	ADC #$10
	STA Player_X
loc_29_CBB8:
	LDA Player_Update_Data33_04_Data5,Y
	EOR Gravity_Inverted
	CLC
	ADC #$01
	STA $0373
	JMP Player_Event567
Player_Update_Data34:
Player_Update_Data35 = * + 1
	.word loc_29_C9C8
	.word Player_Update_Data35_00
	.word Player_Update_Data35_01
	.word loc_29_CD5E
	.word loc_29_CD5E
loc_29_CBD1:
	LDA $F1
	ASL A
	TAY
	LDA Player_Update_Data34,Y
	STA Temp_00
	LDA Player_Update_Data35,Y
	STA Temp_01
	JMP (Temp_00)
loc_29_CBE2:
	LDA $0537
	BNE loc_29_CC06
	BEQ loc_29_CBFB
Player_Update_Data35_00:
	LDA Gravity_Inverted
	BNE loc_29_CBE2
	LDA $0537
	BNE loc_29_CBFB
	LDA Player_ScreenY
	AND #$F0
	CMP #$B0
	BEQ loc_29_CC06
loc_29_CBFB:
	LDA $0500
	BNE loc_29_CC03
	JMP loc_29_CDBE
loc_29_CC03:
	JMP loc_29_CDC7
loc_29_CC06:
	LDA $0500
	BNE loc_29_CC10
	LDA #$40
	STA $0500
loc_29_CC10:
	CMP #$01
	BNE loc_29_CC16
	BEQ loc_29_CC1C
loc_29_CC16:
	RTS
Player_Update_Data35_01:
	LDA $0500
	BNE loc_29_CC16
loc_29_CC1C:
	INC Level_ExitRequest
	LDA #$01
	STA $0713
	LDX Player_Current
	LDA $0734,X
	BNE loc_29_CC16
	JSR Sprites_HideAll
	LDX #$00
	STX $03FD
	JSR Player_Update_Data35_01_Sub1
	LDY #$05
loc_29_CC38:
	LDA Slope_Ptr
	CLC
	ADC #$10
	STA Sprite_RAM,X
	LDA Player_Update_Data35_01_Data4,Y
	STA Sprite_RAM+1,X
	LDA #$01
	STA Sprite_RAM+2,X
	LDA Player_AnimX2,Y
	STA Sprite_RAM+3,X
	INX
	INX
	INX
	INX
	DEY
	BPL loc_29_CC38
	LDY #$04
loc_29_CC5A:
	LDA Player_Update_Data35_01_Data3,Y
	STA Sprite_RAM,X
	LDA Player_Update_Data35_01_Data1,Y
	STA Sprite_RAM+1,X
	LDA #$01
	STA Sprite_RAM+2,X
	LDA Player_Update_Data35_01_Data2,Y
	STA Sprite_RAM+3,X
	INX
	INX
	INX
	INX
	DEY
	BPL loc_29_CC5A
loc_29_CC78:
	JSR DrawPPUStringNow
	JSR Level_UpdateCHRBanks
	LDA $03FD
	ASL A
	ASL A
	ASL A
	ASL A
	CLC
	ADC #$75
	STA Sprite_RAM+252
	LDA #$0F
	STA Sprite_RAM+253
	LDA #$01
	STA Sprite_RAM+254
	LDA #$60
	STA Sprite_RAM+255
	LDA Pad_PressedNow
	AND #$0C
	BEQ loc_29_CCA8
	LDA $03FD
	EOR #$01
	STA $03FD
loc_29_CCA8:
	LDA Pad_PressedNow
	AND #$90
	BEQ loc_29_CCE6
	LDA $03FD
	BNE loc_29_CCE9
	LDA #$40
	STA Sound_RequestSFX
loc_29_CCB8:
	JSR DrawPPUStringNow
	JSR Level_UpdateCHRBanks
	LDA $04E2
	BNE loc_29_CCB8
	JSR Sprites_HideAll
	LDX Player_Current
	LDA #$05
	STA $0734,X
	LDA #$00
	STA $0681
	STA $0715
	STA $0716
	STA $0717
	LDA Player_Offset10,X
	TAX
	LDA #$FF
	STA $795C,X
	RTS
loc_29_CCE6:
	JMP loc_29_CC78
loc_29_CCE9:
	LDA $072C
	CMP #$01
	BEQ loc_29_CCFD
	LDA Player_Current
	EOR #$01
	TAX
	LDA $0734,X
	CMP #$FF
	BNE loc_29_CD02
loc_29_CCFD:
	LDA #$00
	STA $7957
loc_29_CD02:
	RTS
Player_Update_Data35_01_Data1:
	.byte $0D, $0B, $1D, $1F, $2F
Player_Update_Data35_01_Data2:
	.byte $68, $70, $78, $68, $70
Player_Update_Data35_01_Data3:
	.byte $75, $75, $75, $85, $85
Player_Update_Data35_01_Data4:
	.byte $01, $03, $05, $07, $09, $0B
Player_AnimTiles2:
	.byte $21, $23, $25, $27, $29, $2B, $2D, $31, $33, $35, $37, $39, $3B, $3D, $3F
Player_AnimX2:
	.byte $60, $68, $70, $78, $80, $88, $90, $60, $68, $70, $78, $80, $88, $90, $98
Player_PipeExitCheck:
	LDA Gravity_Inverted
	BEQ loc_29_CD42
	LDA $0537
	BNE loc_29_CD5C
	BEQ loc_29_CD5A
loc_29_CD42:
	LDA Level_IsVertical
	BNE loc_29_CD4D
	LDA Player_YHi
	CMP #$02
	BCS loc_29_CD5C
loc_29_CD4D:
	LDA $0537
	BNE loc_29_CD5A
	LDA Player_ScreenY
	AND #$F0
	CMP #$B0
	BEQ loc_29_CD5C
loc_29_CD5A:
	CLC
	RTS
loc_29_CD5C:
	SEC
	RTS
loc_29_CD5E:
	JSR Player_PipeExitCheck
	BCS loc_29_CD6E
	LDA $0500
	BNE loc_29_CD6B
	JMP loc_29_CDBE
loc_29_CD6B:
	JMP loc_29_CDC7
loc_29_CD6E:
	DEC Slope_Ptr+1
	LDA Slope_Ptr
	CMP #$60
	BCC loc_29_CD80
	CLC
	ADC Slope_Ptr+1
	STA Slope_Ptr
	LDA #$70
	STA $0500
loc_29_CD80:
	LDA $0500
	BEQ loc_29_CDBB
	LDA #$32
	STA CHRBank_Regs+2
	LDX Player_SpriteOffset
	LDY #$06
	LDA $F1
	CMP #$04
	BNE loc_29_CD97
Player_Update_Data35_01_Sub1:
	LDY #$0E
loc_29_CD97:
	LDA Slope_Ptr
	STA Sprite_RAM,X
	LDA Player_AnimTiles2,Y
	STA Sprite_RAM+1,X
	LDA #$01
	STA Sprite_RAM+2,X
	LDA Player_AnimX2,Y
	STA Sprite_RAM+3,X
	INX
	INX
	INX
	INX
	DEY
	CPY #$06
	BEQ loc_29_CDBA
	CPY #$FF
	BNE loc_29_CD97
loc_29_CDBA:
	RTS
loc_29_CDBB:
	JMP loc_29_CC1C
loc_29_CDBE:
	INC Player_YVel
	INC Player_YVel
	LDX #$00
	JSR Player_MoveY
loc_29_CDC7:
	LDA #$4B
	STA $EE
	JSR Player_SetGraphics
	RTS
Player_PipeWalk:
	LDA Player_PipeState
	AND #$01
	TAY
	LDA Player_PipeWalk_Data1,Y
	STA Player_XVel
	JSR Player_LimitSpeedX
	DEC Player_Y
	DEC Player_Y
	LDA Frame_Counter
	AND #$0C
	LSR A
	LSR A
	STA Temp_00
	JSR Player_SharedSub3
	INC Player_Y
	INC Player_Y
	RTS
Player_PipeDir:
	LDA Player_PipeState
	EOR Gravity_Inverted
	JMP loc_29_CDFD
Player_Update_Sub29:
	LDA Player_PipeState
loc_29_CDFD:
	AND #$01
	TAY
	LDA Player_SharedData9,Y
	STA Player_YVel
	JSR Player_MoveY
	JSR Player_SharedSub2
	JMP Player_SetGraphics
Player_StopAll:
	LDA #$00
	STA Player_PipeState
	STA Player_XVel
	STA Player_YVel
	STA Player_InAir
	RTS
Player_Update_Data36:
	.byte $47, $45, $43, $41
Player_Update_Sub30:
	DEC $0542
	AND #$0C
	LSR A
	LSR A
	TAY
	LDA Player_Update_Data36,Y
	STA Temp_01
	LDY Player_SpriteOffset
	LDA #$C1
	STA Temp_00
loc_29_CE32:
	LDA Player_ScreenY
	CLC
	ADC #$08
	STA Sprite_RAM,Y
	LDA Temp_01
	STA Sprite_RAM+1,Y
	LDA Temp_00
	STA Sprite_RAM+2,Y
	LDA Player_X
	SEC
	SBC Scroll_X
	STA Sprite_RAM+3,Y
	LDA Temp_00
	AND #$F0
	BEQ loc_29_CE5B
	LDA Sprite_RAM+3,Y
	CLC
	ADC #$08
	STA Sprite_RAM+3,Y
loc_29_CE5B:
	INY
	INY
	INY
	INY
	LDA Temp_00
	SEC
	SBC #$C0
	STA Temp_00
	BCS loc_29_CE32
	RTS
Block_AdjustPos:
	LDA Level_IsVertical
	BEQ loc_29_CE9F
	LDA $0523
	LDY $0522
	JSR Coord_AddYWrap
	STA $0523
	STY $0522
	LDA TileMem_VScreenLo,Y
	STA TileMem_Ptr
	LDA TileMem_VScreenHi,Y
	STA TileMem_Ptr+1
	LDA $0523
	AND #$F0
	STA Temp_05
	LDA $0521
	LSR A
	LSR A
	LSR A
	LSR A
	ORA Temp_05
	STA Temp_04
	LDA #$00
	STA Temp_06
	BEQ loc_29_CEE5
loc_29_CE9F:
	LDA $0520
	ASL A
	TAX
	LDA TileMem_ScreenPtrs,X
	STA TileMem_Ptr
	LDA TileMem_ScreenPtrs+1,X
	STA TileMem_Ptr+1
	LDA #$00
	STA Temp_06
	LDA $0522
	BEQ loc_29_CEB9
	INC TileMem_Ptr+1
loc_29_CEB9:
	LDA $0523
	AND #$F0
	STA Temp_05
	LDA $0521
	LSR A
	LSR A
	LSR A
	LSR A
	ORA Temp_05
	STA Temp_04
	LDA $0522
	BNE loc_29_CED9
	LDA $0523
	AND #$F0
	CMP #$F0
	BNE loc_29_CEE5
loc_29_CED9:
	LDA $0523
	CLC
	ADC #$10
	STA Temp_05
	LDA #$01
	STA Temp_06
loc_29_CEE5:
	LDA Block_ChangeType
	BNE loc_29_CEEB
loc_29_CEEA:
	RTS
loc_29_CEEB:
	AND #$80
	BEQ Block_ApplyChange
	LDA Block_ChangeType
	AND #$7F
	STA Block_ChangeType
	JSR Block_ApplyChange
	LDA $0521
	CMP Scroll_X
	LDA $0520
	SBC Scroll_XHi
	BNE loc_29_CEEA
	JMP loc_29_D268
; Carries out Block_ChangeType at the block position in $0520-$0523.
Block_ApplyChange:
	LDA Block_ChangeType
	JSR JumpTable_Dispatch
Block_ApplyChange_Table:
	.word Block_ApplyChange_Table_00
	.word loc_29_CFEF
	.word loc_29_CFEF
	.word loc_29_CFEF
	.word loc_29_CFEF
	.word loc_29_CFEF
	.word loc_29_CFEF
	.word loc_29_CFEF
	.word loc_29_CFEF
	.word loc_29_CFEF
	.word loc_29_CFEF
	.word loc_29_CFEF
	.word loc_29_CFEF
	.word loc_29_CFEF
	.word loc_29_CFEF
	.word loc_29_CFEF
	.word loc_29_CFEF
	.word loc_29_CFEF
	.word loc_29_CFEF
	.word loc_29_CFEF
	.word loc_29_CFEF
	.word loc_29_CFEF
	.word loc_29_CFEF
	.word loc_29_CFEF
	.word loc_29_CFEF
	.word loc_29_CFEF
	.word loc_29_CFEF
	.word loc_29_CFEF
	.word loc_29_CFEF
	.word loc_29_CFEF
	.word loc_29_CFEF
	.word loc_29_CFEF
	.word loc_29_D1A4
	.word loc_29_D1A4
	.word loc_29_D1A4
	.word loc_29_D1A4
	.word loc_29_D1A4
	.word loc_29_D1A4
	.word loc_29_D1A4
	.word loc_29_D1A4
	.word $0000
	.word $0000
	.word $0000
	.word $0000
	.word $0000
	.word $0000
	.word $0000
	.word $0000
	.word loc_29_D3BD
	.word loc_29_D3BD
	.word loc_29_D3BD
	.word Block_ApplyChange_Table_33
Block_ApplyChange_Data1:
	.byte $41, $80, $BC, $72, $2E, $71, $67, $5F, $D7, $89, $6B, $C8, $80, $E2, $5B, $66
	.byte $40, $F2, $FE, $4E, $4F, $75, $D0, $FD
Block_ApplyChange_Data2:
	.byte $05, $07, $06, $08, $05, $07, $06, $08, $B8, $BA, $B9, $BB, $C0, $C2, $C1, $C3
	.byte $B8, $BA, $B9, $BB, $B8, $BA, $B9, $BB, $B4, $B6, $B5, $B7, $D8, $DA, $D9, $DB
	.byte $FF, $FF, $E6, $E7, $60, $61, $6D, $6F, $B4, $B6, $B5, $B7, $52, $50, $62, $60
	.byte $05, $07, $06, $08, $18, $1A, $19, $1B, $5C, $5E, $5D, $5F, $92, $CA, $93, $CB
	.byte $DC, $DE, $DD, $DF, $E0, $E2, $E1, $E3, $F8, $FA, $F9, $FB, $D5, $D5, $B2, $B2
	.byte $B2, $B2, $B2, $B2, $98, $9A, $99, $9B, $2A, $2B, $FF, $FF, $F1, $F3, $F0, $F2
loc_29_CFEF:
	LDX Block_ChangeType
	DEX
	LDY Temp_04
	LDA Block_ApplyChange_Data1,X
	STA (TileMem_Ptr),Y
	LDA $0521
	CMP Scroll_X
	LDA $0520
	SBC Scroll_XHi
	BNE loc_29_D03E
	TXA
	ASL A
	ASL A
	TAX
	LDY #$00
loc_29_D00C:
	LDA Block_ApplyChange_Data2,X
	STA $036E,Y
	INX
	INY
	CPY #$04
	BNE loc_29_D00C
	LDA Temp_05
	ASL A
	ADC #$00
	ASL A
	ADC #$00
	PHA
	AND #$0F
	ORA #$20
	LDY Temp_06
	BEQ loc_29_D02B
	ORA #$08
loc_29_D02B:
	STA $036C
	PLA
	AND #$F0
	STA Temp_01
	LDA $0521
	LSR A
	LSR A
	LSR A
	ORA Temp_01
	STA $036D
loc_29_D03E:
	LDA #$00
	STA Block_ChangeType
Block_ApplyChange_Table_00:
	RTS
Unused_29_D04D_Data1:
	.byte $00, $00, $C4, $FC, $00, $00, $C4, $FC, $00
; No caller found.
Unused_29_D04D:
	LDA #$00
	STA Block_ChangeType
	LDY Temp_04
	LDA #$42
	STA (TileMem_Ptr),Y
	TYA
	CLC
	ADC #$10
	TAY
	BCC loc_29_D061
	INC TileMem_Ptr+1
loc_29_D061:
	LDA #$42
	STA (TileMem_Ptr),Y
	LDY #$00
	LDX PPU_BufferLen
loc_29_D06A:
	LDA Unused_29_D04D_Data1,Y
	STA PPU_Buffer,X
	INX
	INY
	CPY #$09
	BNE loc_29_D06A
	LDX PPU_BufferLen
	LDA Temp_05
	ASL A
	ADC #$00
	ASL A
	ADC #$00
	PHA
	AND #$0F
	ORA #$20
	LDY Temp_06
	BEQ loc_29_D08C
	ORA #$08
loc_29_D08C:
	STA PPU_Buffer,X
	STA PPU_Buffer+4,X
	PLA
	AND #$F0
	STA Temp_01
	LDA $0521
	LSR A
	LSR A
	LSR A
	ORA Temp_01
	STA PPU_Buffer+1,X
	CLC
	ADC #$01
	STA PPU_Buffer+5,X
	LDA PPU_BufferLen
	CLC
	ADC #$08
	STA PPU_BufferLen
	RTS
Block_ApplyChange_Data3:
	.byte $00, $1D, $3A, $57, $74, $91, $98, $9F, $A6
Block_ApplyChange_Data4:
	.byte $00, $00, $04, $FF, $A6, $A7, $FF, $00, $00, $04, $8D, $B2, $BC, $8D, $00, $00
	.byte $04, $9D, $B3, $BD, $9D, $00, $00, $04, $FF, $AE, $AF, $FF, $00, $00, $00, $04
	.byte $09, $28, $36, $49, $00, $00, $04, $EC, $ED, $EE, $EF, $00, $00, $04, $E8, $E9
	.byte $EA, $EB, $00, $00, $04, $F8, $F9, $FA, $FB, $00, $00, $00, $04, $05, $07, $05
	.byte $07, $00, $00, $04, $06, $08, $06, $08, $00, $00, $04, $05, $07, $05, $07, $00
	.byte $00, $04, $06, $08, $06, $08, $00, $00, $00, $04, $04, $0D, $0D, $0E, $00, $00
	.byte $04, $24, $FE, $FE, $27, $00, $00, $04, $24, $FE, $FE, $27, $00, $00, $04, $34
	.byte $48, $48, $37, $00, $00, $00, $04, $00, $01, $02, $03, $00, $00, $04, $10, $11
	.byte $12, $10, $00, $00, $04, $20, $21, $22, $23, $00, $00, $04, $30, $31, $32, $33
	.byte $00, $00, $00, $04, $FF, $FF, $FF, $FF, $00, $00, $04, $FF, $FF, $FF, $FF, $00
	.byte $00, $04, $FF, $FF, $FF, $FF, $00, $00, $04, $8C, $8D, $8E, $8F, $00, $00, $04
	.byte $9C, $9D, $9E, $9F, $00, $00, $04, $AC, $AD, $AE, $AF, $00, $00, $04, $AC, $AD
	.byte $AE, $AF, $00, $96, $92
Block_ApplyChange_Data5:
	.byte $92
Block_ApplyChange_Data6:
	.byte $93, $94, $95, $96, $97, $98, $99, $80, $80, $80, $80, $53, $54, $55, $56, $7A
	.byte $7B, $7C, $7D, $80, $80, $80, $80, $80, $80, $AD, $AE, $80, $80, $AD, $AE, $AD
	.byte $AE, $BA, $BB
loc_29_D1A4:
	LDX #$00
	LDA Block_ChangeType
	CMP #$20
	BNE loc_29_D1B7
	LDY Temp_04
	LDA (TileMem_Ptr),Y
	CMP #$96
	BEQ loc_29_D1BD
	BNE loc_29_D1BC
loc_29_D1B7:
	SEC
	SBC #$21
	TAX
	INX
loc_29_D1BC:
	INX
loc_29_D1BD:
	LDY Block_ApplyChange_Data3,X
	STX Temp_0A
	LDX PPU_BufferLen
	LDA #$1D
	STA Temp_00
loc_29_D1C9:
	LDA Block_ApplyChange_Data4,Y
	STA PPU_Buffer,X
	INX
	INY
	DEC Temp_00
	BNE loc_29_D1C9
	LDA Temp_0A
	ASL A
	ASL A
	STA Temp_0A
	LDA #$00
	STA Temp_02
loc_29_D1DF:
	LDA Temp_04
	AND #$F0
	LDY Temp_06
	BEQ loc_29_D1EA
	CLC
	ADC #$10
loc_29_D1EA:
	STA Temp_05
	LDA Temp_04
	AND #$0F
	ASL A
	STA Temp_07
	LDA Temp_05
	ASL A
	ADC #$00
	ASL A
	ADC #$00
	PHA
	AND #$03
	ORA #$20
	LDY Temp_06
	BEQ loc_29_D206
	ORA #$08
loc_29_D206:
	STA Temp_08
	LDX #$00
	LDA Temp_02
	BEQ loc_29_D210
	LDX #$0E
loc_29_D210:
	TXA
	CLC
	ADC PPU_BufferLen
	TAX
	LDA Temp_08
	STA PPU_Buffer,X
	STA PPU_Buffer+7,X
	PLA
	AND #$F0
	ORA Temp_07
	STA Temp_03
	STA PPU_Buffer+1,X
	CLC
	ADC #$20
	STA PPU_Buffer+8,X
	LDY Temp_04
	LDX Temp_0A
	LDA Block_ApplyChange_Data5,X
	STA (TileMem_Ptr),Y
	INY
	LDA Block_ApplyChange_Data6,X
	STA (TileMem_Ptr),Y
	LDA Temp_04
	CLC
	ADC #$10
	STA Temp_04
	LDA TileMem_Ptr+1
	ADC #$00
	STA TileMem_Ptr+1
	INC Temp_0A
	INC Temp_0A
	INC Temp_02
	LDA Temp_02
	CMP #$02
	BNE loc_29_D1DF
	LDA PPU_BufferLen
	CLC
	ADC #$1C
	STA PPU_BufferLen
	LDA #$00
	STA Block_ChangeType
	INC $0377
	RTS
loc_29_D268:
	LDA #$00
	STA Temp_05
	LDA $0522
	BNE loc_29_D278
	LDA $0523
	CMP #$F0
	BCC loc_29_D293
loc_29_D278:
	LDA #$10
	STA Temp_05
	LDA Temp_04
	CLC
	ADC #$10
	AND #$EE
	SEC
	SBC #$10
	BCS loc_29_D290
	LDY $0522
	BEQ loc_29_D290
	DEC a:TileMem_Ptr+1
loc_29_D290:
	JMP loc_29_D297
loc_29_D293:
	LDA Temp_04
	AND #$EE
loc_29_D297:
	TAY
	LDA $0523
	CLC
	ADC Temp_05
	LSR A
	LSR A
	AND #$38
	STA Temp_04
	LDA $0521
	ROL A
	ROL A
	ROL A
	ROL A
	AND #$07
	ORA Temp_04
	STA Temp_04
	LDA (TileMem_Ptr),Y
	STA Temp_00
	INY
	LDA (TileMem_Ptr),Y
	STA Temp_01
	TYA
	CLC
	ADC #$0F
	TAY
	BCC loc_29_D2C3
	INC TileMem_Ptr+1
loc_29_D2C3:
	LDA (TileMem_Ptr),Y
	STA Temp_02
	INY
	LDA (TileMem_Ptr),Y
	STA Temp_03
	LDA Temp_01
	JSR Attr_PackBits
	LDA Temp_02
	JSR Attr_PackBits
	LDA Temp_03
	JSR Attr_PackBits
	LDX PPU_BufferLen
	LSR Temp_05
	LDA #$23
	CLC
	ADC Temp_05
	STA PPU_Buffer,X
	LDA Temp_04
	CLC
	ADC #$C0
	STA PPU_Buffer+1,X
	LDA #$01
	STA PPU_Buffer+2,X
	LDA Temp_00
	STA PPU_Buffer+3,X
	LDA #$00
	STA PPU_Buffer+4,X
	TXA
	CLC
	ADC #$04
	STA PPU_BufferLen
	RTS
Attr_PackBits:
	LSR Temp_00
	LSR Temp_00
	AND #$C0
	ORA Temp_00
	STA Temp_00
	RTS
Block_ApplyChange_Data7:
	.byte $00, $37, $6E
Block_ApplyChange_Data8:
	.byte $00, $00, $06, $0A, $30, $30, $30, $30, $0B, $00, $00, $06, $31, $34, $34, $34
	.byte $34, $33, $00, $00, $06, $31, $34, $34, $34, $34, $33, $00, $00, $06, $31, $34
	.byte $34, $34, $34, $33, $00, $00, $06, $31, $34, $34, $34, $34, $33, $00, $00, $06
	.byte $0E, $32, $32, $32, $32, $0F, $00, $00, $00, $06, $05, $0A, $30, $30, $0B, $06
	.byte $00, $00, $06, $07, $31, $34, $34, $33, $08, $00, $00, $06, $05, $31, $34, $34
	.byte $33, $06, $00, $00, $06, $07, $31, $34, $34, $33, $08, $00, $00, $06, $05, $31
	.byte $34, $34, $33, $06, $00, $00, $06, $07, $0E, $32, $32, $0F, $08, $00, $00, $00
	.byte $06, $05, $06, $0A, $0B, $05, $06, $00, $00, $06, $07, $08, $31, $33, $07, $08
	.byte $00, $00, $06, $05, $06, $31, $33, $05, $06, $00, $00, $06, $07, $08, $31, $33
	.byte $07, $08, $00, $00, $06, $05, $06, $31, $33, $05, $06, $00, $00, $06, $07, $08
	.byte $0E, $0F, $07, $08, $00
Block_ApplyChange_Data9:
	.byte $00, $12, $24
loc_29_D3BD:
	LDA Block_ChangeType
	SEC
	SBC #$30
	TAX
	LDY Block_ApplyChange_Data7,X
	STX Temp_0A
	LDX PPU_BufferLen
	LDA #$37
	STA Temp_00
loc_29_D3D0:
	LDA Block_ApplyChange_Data8,Y
	STA PPU_Buffer,X
	INX
	INY
	DEC Temp_00
	BNE loc_29_D3D0
	LDA #$00
	STA Temp_02
loc_29_D3E0:
	LDA Temp_04
	AND #$F0
	LDY Temp_06
	BEQ loc_29_D3EB
	CLC
	ADC #$10
loc_29_D3EB:
	STA Temp_05
	LDA Temp_04
	AND #$0F
	ASL A
	STA Temp_07
	LDA Temp_05
	ASL A
	ADC #$00
	ASL A
	ADC #$00
	PHA
	AND #$03
	ORA #$20
	LDY Temp_06
	BEQ loc_29_D407
	ORA #$08
loc_29_D407:
	STA Temp_08
	LDX Temp_02
	LDA Block_ApplyChange_Data9,X
	TAX
	TXA
	CLC
	ADC PPU_BufferLen
	TAX
	LDA Temp_08
	STA PPU_Buffer,X
	STA PPU_Buffer+9,X
	PLA
	AND #$F0
	ORA Temp_07
	STA Temp_03
	STA PPU_Buffer+1,X
	CLC
	ADC #$20
	STA PPU_Buffer+10,X
	LDA Temp_04
	CLC
	ADC #$10
	STA Temp_04
	INC Temp_02
	LDA Temp_02
	CMP #$03
	BNE loc_29_D3E0
	LDA PPU_BufferLen
	CLC
	ADC #$36
	STA PPU_BufferLen
	LDA #$00
	STA Block_ChangeType
	INC $0377
	RTS
Block_ApplyChange_Table_33:
	LDA #$15
	STA Block_ChangeType
	LDA $0523
	PHA
	CLC
	ADC #$10
	STA $0523
	LDA $0522
	PHA
	ADC #$00
	STA $0522
	JSR Block_AdjustPos
	LDX PPU_BufferLen
	LDA $036C
	STA PPU_Buffer,X
	LDA $036D
	STA PPU_Buffer+1,X
	LDA #$02
	STA PPU_Buffer+2,X
	LDA $036E
	STA PPU_Buffer+3,X
	LDA $036F
	STA PPU_Buffer+4,X
	LDA $036C
	STA PPU_Buffer+5,X
	LDA $036D
	CLC
	ADC #$20
	STA PPU_Buffer+6,X
	LDA #$02
	STA PPU_Buffer+7,X
	LDA $0370
	STA PPU_Buffer+8,X
	LDA $0371
	STA PPU_Buffer+9,X
	LDA #$00
	STA PPU_Buffer+10,X
	TXA
	CLC
	ADC #$0A
	STA PPU_BufferLen
	PLA
	STA $0522
	PLA
	STA $0523
	LDA #$14
	STA Block_ChangeType
	JSR Block_AdjustPos
	RTS
Player_Update_Data37:
	.byte $00, $02, $03, $01, $00, $FE, $FD, $FF
Player_Update_Sub31:
	DEC $7C20
	AND #$03
	LDY Scroll_Y
	BPL loc_29_D4D9
	ORA #$04
loc_29_D4D9:
	TAY
	LDA Player_Update_Data37,Y
	PHA
	CLC
	ADC Camera_Y
	STA Camera_Y
	PLA
	STA $7C1F
	RTS
Player_Update_Sub32:
	LDY $0564
	BEQ loc_29_D50C
	CPY #$FF
	BEQ Player_Update_Sub33
	LDA Frame_Counter
	AND #$01
	BEQ loc_29_D4FD
	DEY
	STY $0564
loc_29_D4FD:
	TYA
	BNE Player_Update_Sub33
	STY $03C6
Player_Update_Sub33:
	LDA Sound_RequestSFX1
	ORA #$40
	STA Sound_RequestSFX1
	RTS
loc_29_D50C:
	LDA $03C6
	CMP #$7F
	BNE loc_29_D520
	JSR Player_Update_Sub33
	LDA $0571
	BEQ loc_29_D520
	LDY #$10
	JMP loc_29_D542
loc_29_D520:
	LDA $0505
	BNE loc_29_D54B
	SEC
	ROL $03C6
	LDA $0571
	BNE loc_29_D534
	ROR $03C6
	LSR $03C6
loc_29_D534:
	LDY #$18
	LDA $03C6
	BEQ loc_29_D548
	LDA $0571
	BEQ loc_29_D542
	LDY #$08
loc_29_D542:
	STY $0505
	JMP loc_29_D54B
loc_29_D548:
	STA $0564
loc_29_D54B:
	LDA #$00
	STA $0571
	RTS
Player_Update_Data38:
	.byte $39, $3A, $3B, $3A, $4C, $4D, $4C, $4D
Player_Update_Data39:
	.byte $00, $00, $00, $00, $C0, $C0, $C0, $C0, $80, $01
Player_Update_Data40:
	.byte $29, $2A, $2B, $2A, $2E, $2F, $2E, $2F
Player_Update_Data41:
	.byte $00, $40
Player_Update_Data42:
	.byte $3E, $32, $3E, $32, $0E, $04, $0E, $05, $02, $04, $02, $05
Player_Update_Data43:
	.byte $3E, $0E, $0E, $02, $0E, $0E, $0E
Player_Update_Data44:
	.byte $57, $58, $59, $5A, $5B, $5C
Player_Update_Sub34:
	LDA Player_XVel
	BPL loc_29_D58F
	EOR #$FF
	CLC
	ADC #$01
loc_29_D58F:
	CMP #$37
	BCC loc_29_D5B5
	LDA $0564
	BNE loc_29_D5B5
	LDA $0565
	ORA $056D
	ORA $0561
	ORA $0538
	BNE loc_29_D5B5
	LDY $EC
	LDA Player_Power
	BNE loc_29_D5B0
	INY
	INY
	INY
	INY
loc_29_D5B0:
	LDA Player_Update_Data38,Y
	STA $EE
loc_29_D5B5:
	LDA $053D
	BEQ loc_29_D5D4
	LDA Frame_Counter
	LSR A
	PHA
	AND #$07
	TAY
	LDA Player_Update_Data39,Y
	LDY Player_XVel
	BPL loc_29_D5CA
	EOR #$40
loc_29_D5CA:
	STA $EF
	PLA
	AND #$03
	CLC
	ADC #$1A
	STA $EE
loc_29_D5D4:
	LDA $0684
	BEQ loc_29_D5F4
	LDY $EC
	LDA $0502
	BEQ loc_29_D5E7
	LDY #$00
	LDA Player_Power
	BNE loc_29_D5E7
	INY
loc_29_D5E7:
	LDA Player_Power
	BNE loc_29_D5EF
	INY
	INY
	INY
	INY
loc_29_D5EF:
	LDA Player_Update_Data40,Y
	STA $EE
loc_29_D5F4:
	LDA $0546
	BNE loc_29_D60A
	LDA $0684
	BEQ loc_29_D617
	LDA $EF
	CMP $0562
	BEQ loc_29_D617
	LDA #$07
	STA $0546
loc_29_D60A:
	DEC $0546
	LDA #$05
	LDY Player_Power
	BNE loc_29_D615
	LDA #$32
loc_29_D615:
	STA $EE
loc_29_D617:
	LDA $056D
	BEQ loc_29_D62C
	LDY #$56
	LDA Player_Power
	BEQ loc_29_D62A
	LDY #$54
	CMP #$03
	BNE loc_29_D62A
	LDY #$55
loc_29_D62A:
	STY $EE
loc_29_D62C:
	LDA $0545
	BEQ loc_29_D643
	LDA #$00
	STA $0507
	LDY #$42
	LDA Player_Power
	BEQ loc_29_D63E
	LDY #$2D
loc_29_D63E:
	STY $EE
	DEC $0545
loc_29_D643:
	LDA $7C22
	BEQ loc_29_D677
	DEC $7C22
	LDY #$00
	LDA Player_Power
	BEQ loc_29_D65D
	LDY #$04
	CMP #$05
	BEQ loc_29_D65D
	CMP #$03
	BNE loc_29_D65D
	LDY #$08
loc_29_D65D:
	STY Temp_00
	LDA Frame_Counter
	AND #$0C
	LSR A
	LSR A
	PHA
	LSR A
	TAY
	LDA Player_Update_Data41,Y
	STA $EF
	PLA
	CLC
	ADC Temp_00
	TAY
	LDA Player_Update_Data42,Y
	STA $EE
loc_29_D677:
	LDA $7C21
	BEQ loc_29_D683
	LDY Player_Power
	LDA Player_Update_Data43,Y
	STA $EE
loc_29_D683:
	LDA $05E7
	BEQ loc_29_D6AA
	PHA
	LDA #$00
	STA $0507
	DEC $05E7
	LDY #$02
	LDA Player_Power
	BEQ loc_29_D69F
	LDY #$00
	CMP #$03
	BNE loc_29_D69F
	LDY #$04
loc_29_D69F:
	PLA
	CMP #$08
	BCS loc_29_D6A5
	INY
loc_29_D6A5:
	LDA Player_Update_Data44,Y
	STA $EE
loc_29_D6AA:
	JMP Player_SetGraphics
	.res 2387, $FF
