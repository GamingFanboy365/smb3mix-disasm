; Bank 42 ($2A), mapped at $A000-$BFFF
; ROM file offset $54010

.segment "PRG42"

sub_42_A000:
	LDA #<sub_00_D1F1
	STA FarCall_Target
	LDA #>sub_00_D1F1
	STA FarCall_Target+1
	LDA #$29
	JMP FarCall_MapA000
sub_42_A00D:
	LDA #<sub_00_D329
	STA FarCall_Target
	LDA #>sub_00_D329
	STA FarCall_Target+1
	LDA #$29
	JMP FarCall_MapA000
sub_42_A01A:
	LDA World_Current
	JSR JumpTable_Dispatch
dat_42_A020:
	.word loc_42_A065
	.word loc_42_A034
	.word loc_42_A065
	.word loc_42_A65B
	.word loc_42_A882
	.word loc_42_A65B
	.word loc_42_A066
	.word loc_42_A065
	.word loc_42_A065
	.word loc_42_A065
loc_42_A034:
	LDY $CD
	LDX #$01
	JSR sub_00_D65E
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
	LDX $CD
loc_42_A065:
	RTS
loc_42_A066:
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
	STA $9A,X
	LDA #$80
	STA Music_RequestB
	LDA #$80
	STA $0508,X
loc_42_A0D3:
	RTS
sub_42_A0D4:
	LDA Objects_State,X
	CMP #$02
	BEQ loc_42_A0E3
	LDA #$02
	STA Objects_State,X
	JSR sub_42_A106
loc_42_A0E3:
	LDA #$89
	STA CHRBank_Regs+5
	LDA $9A,X
	BMI loc_42_A144
	LDA World_Current
	JSR JumpTable_Dispatch
dat_42_A0F2:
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
sub_42_A106:
	LDA World_Current
	JSR JumpTable_Dispatch
dat_42_A10C:
	.word loc_42_A11A
	.word loc_42_A11A
	.word loc_42_A11B
	.word loc_42_A11E
	.word loc_42_A11A
	.word loc_42_A11E
	.word loc_42_A138
loc_42_A11A:
	RTS
loc_42_A11B:
	INC $9A,X
	RTS
loc_42_A11E:
	JSR sub_42_A676
	BMI loc_42_A128
	LDA #$06
	STA Objects_State,Y
loc_42_A128:
	LDA #$02
	STA $9A,X
	LDA #$00
	STA Objects_XVel,X
	STA Objects_YVel,X
	LDA #$78
	STA $0508,X
	RTS
loc_42_A138:
	LDA #$01
	STA $9A,X
	LDA #$1E
	STA $7C23,X
	JMP loc_42_B4C0
loc_42_A144:
	LDA $9A,X
	AND #$7F
	JSR JumpTable_Dispatch
dat_42_A14B:
	.word loc_42_A155
	.word loc_42_A178
	.word loc_42_A196
	.word loc_42_A1AE
	.word loc_42_A1BB
loc_42_A155:
	LDA #$02
	STA Objects_Frame,X
	JSR sub_42_A1ED
	LDA #$01
	JSR sub_42_A3C6
	LDA #$01
	STA $05D3
	LDA $066F,X
	BNE loc_42_A171
	LDA #$50
	STA $066F,X
loc_42_A171:
	DEC $066F,X
	BNE loc_42_A1CD
	INC $9A,X
loc_42_A178:
	JSR sub_42_A321
	LDA $066F,X
	BNE loc_42_A185
	LDA #$80
	STA $066F,X
loc_42_A185:
	DEC $066F,X
	BNE loc_42_A195
	LDA #$08
	STA $04F3
	LDA #$40
	STA Objects_XVel,X
	INC $9A,X
loc_42_A195:
	RTS
loc_42_A196:
	JSR sub_42_A321
	JSR sub_00_DEBD
	LDA a:Objects_XHi,X
	CMP Scroll_XHi
	BEQ loc_42_A1AD
	LDA Music_RequestB
	ORA #$04
	STA Music_RequestB
	INC $9A,X
loc_42_A1AD:
	RTS
loc_42_A1AE:
	JSR sub_00_C41D
	BNE loc_42_A1BA
	LDA #$40
	STA $066F,X
	INC $9A,X
loc_42_A1BA:
	RTS
loc_42_A1BB:
	DEC $066F,X
	BNE loc_42_A1BA
	LDA #<sub_30_C31F
	STA FarCall_Target
	LDA #>sub_30_C31F
	STA FarCall_Target+1
	LDA #.bank(sub_30_C31F)
	JMP FarCall_MapC000
loc_42_A1CD:
	JSR sub_42_A000
	LDA a:$00D9,X
	AND #$04
	BEQ loc_42_A1E0
	LDA #$02
	STA $04F1
	LDA #$E0
	STA Objects_YVel,X
loc_42_A1E0:
	RTS
dat_42_A1E1:
	.byte $D1, $D5
dat_42_A1E3:
	.byte $02, $FE
dat_42_A1E5:
	.byte $10, $10
dat_42_A1E7:
	.byte $00, $20
dat_42_A1E9:
	.byte $04, $1C
dat_42_A1EB:
	.byte $F0, $10
sub_42_A1ED:
	LDA $065F,X
	ROL A
	ROL A
	AND #$01
	TAY
	LDA dat_42_A1E5,Y
	STA Temp_09
	LDA dat_42_A1E7,Y
	STA Temp_0A
	LDA dat_42_A1E9,Y
	STA Temp_0B
	LDA dat_42_A1EB,Y
	STA Temp_0C
	LDA $B5,X
	LDA #<sub_41_A369
	STA FarCall_Target
	LDA #>sub_41_A369
	STA FarCall_Target+1
	LDA #.bank(sub_41_A369)
	JSR FarCall_MapA000
	LDY #$00
	LDA $065F,X
	AND #$40
	BEQ loc_42_A222
	INY
loc_42_A222:
	LDA dat_42_A1E1,Y
	STA Temp_00
	LDA dat_42_A1E3,Y
	STA Temp_01
	LDA #$03
	STA Temp_02
	LDY $0585,X
loc_42_A233:
	LDA Temp_00
	STA Sprite_RAM+1,Y
	LDA $0460,X
	ORA $065F,X
	STA Sprite_RAM+2,Y
	LDA $AC,X
	STA Sprite_RAM+3,Y
	ASL $0637,X
	BCS loc_42_A281
	LDA $0667,X
	LSR A
	PHA
	BCS loc_42_A25A
	LDA $B5,X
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
	LDA $B5,X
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
	LDA $AC,X
	CLC
	ADC #$08
	STA $AC,X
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
	LDA $065F,X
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
	LDA #<sub_41_A372
	STA FarCall_Target
	LDA #>sub_41_A372
	STA FarCall_Target+1
	LDA #.bank(sub_41_A372)
	JSR FarCall_MapA000
	LDX $CD
	LDA $065F,X
	AND #$40
	BEQ loc_42_A2D8
	PLA
	STA Objects_XHi,X
	PLA
	STA Objects_X,X
loc_42_A2D8:
	LDA #$01
	JSR sub_00_D969
	TYA
	CLC
	ADC #$10
	TAY
	LDA $B5,X
	CLC
	ADC Temp_0C
	STA Sprite_RAM,Y
	LDA #$CD
	STA Sprite_RAM+1,Y
	LDA $0460,X
	ORA $065F,X
	STA Sprite_RAM+2,Y
	LDA $065F,X
	EOR #$40
	AND #$40
	LSR A
	LSR A
	LSR A
	CLC
	ADC $AC,X
	STA Sprite_RAM+3,Y
	PLA
	STA Objects_YHi,X
	PLA
	STA Objects_Y,X
	RTS
dat_42_A30F:
	.byte $ED
dat_42_A310:
	.byte $EF
dat_42_A311:
	.byte $F1, $E1, $E3, $E5, $E7, $E9, $EB, $F3, $F5, $F7, $E7, $E9, $EB, $E1, $E3, $E5
sub_42_A321:
	LDA Frame_Counter
	AND #$0F
	BNE loc_42_A32F
	LDA $04F3
	ORA #$10
	STA $04F3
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
	LDA $065F,X
	EOR #$40
	STA $065F,X
loc_42_A350:
	JSR sub_00_D757
	LDX $CD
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
	LDA dat_42_A30F,X
	STA Sprite_RAM+1,Y
	LDA dat_42_A310,X
	STA Sprite_RAM+5,Y
	LDA dat_42_A311,X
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
	LDX $CD
	RTS
dat_42_A3C2:
	.byte $DD, $DF
dat_42_A3C4:
	.byte $06, $00
sub_42_A3C6:
	TAY
	LDA dat_42_A3C2,Y
	STA Temp_00
	LDA dat_42_A3C4,Y
	STA Temp_01
	LDA #$01
	JSR sub_00_D969
	TYA
	CLC
	ADC #$14
	TAY
	LDA $B5,X
	CLC
	ADC Temp_01
	STA Sprite_RAM,Y
	LDA Temp_00
	STA Sprite_RAM+1,Y
	LDA $0460,X
	ORA $065F,X
	STA Sprite_RAM+2,Y
	LDA $065F,X
	AND #$40
	LSR A
	LSR A
	CLC
	ADC $AC,X
	SEC
	SBC #$04
	STA Sprite_RAM+3,Y
	RTS
sub_42_A402:
	LDA #$02
	STA Temp_00
	LDA $065F,X
	AND #$40
	LSR A
	LSR A
	LSR A
	LSR A
	CLC
	ADC #$B1
	STA Temp_01
	LDY $0585,X
loc_42_A417:
	LDA Sprite_RAM,Y
	CLC
	ADC #$02
	STA Sprite_RAM,Y
	LDA Temp_01
	STA Sprite_RAM+1,Y
	LDA $065F,X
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
	LDA $9A,X
	AND #$7F
	JSR JumpTable_Dispatch
dat_42_A456:
	.word loc_42_A488
	.word loc_42_A178
	.word loc_42_A45C
loc_42_A45C:
	JSR sub_42_A1ED
	LDA $04E3
	AND #$F7
	STA $04E3
	LDA #$00
	STA $9A,X
	DEC $076A,X
	LDA $076A,X
	BPL loc_42_A487
	LDY $044B,X
	LDA a:$007F,Y
	CLC
	ADC #$01
	STA a:$007F,Y
	LDA #$C0
	STA Objects_YVel,X
	LDA #$00
	STA Objects_XVel,X
loc_42_A487:
	RTS
loc_42_A488:
	JSR sub_42_A1ED
	LDY $044B,X
	LDA Objects_State,Y
	CMP #$02
	BEQ loc_42_A4B2
	LDA #$01
	STA Objects_Frame,X
	LDA #$00
	STA Temp_00
	JSR sub_42_A3C6
	JSR sub_42_A000
	LDA $D9,X
	AND #$04
	BEQ loc_42_A4B1
	JSR sub_00_C51B
	LDA #$80
	STA $9A,X
loc_42_A4B1:
	RTS
loc_42_A4B2:
	JSR sub_42_A00D
	LDA #$00
	STA Objects_Frame,X
	LDA #$00
	STA Temp_00
	JSR sub_42_A3C6
	RTS
loc_42_A4C2:
	JSR sub_42_A1ED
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
	STA $066F,X
	LDA #$80
	STA $9A,X
loc_42_A4FA:
	LDA #$00
	STA Objects_Frame,X
	STA Temp_00
	LDA a:$009A,Y
	CMP #$05
	BNE loc_42_A50D
	INC Objects_Frame,X
	BNE sub_42_A51C
loc_42_A50D:
	LDA $076A,Y
	CMP #$40
	BCS sub_42_A51C
	INC Temp_00
	INC Objects_Frame,X
	INC Objects_Frame,X
sub_42_A51C:
	LDA Temp_00
	JSR sub_42_A3C6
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
	LDA $9A,X
	BMI loc_42_A522
	AND #$7F
	JSR JumpTable_Dispatch
dat_42_A556:
	.word sub_42_A688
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
	LDA $9A,X
	BMI loc_42_A522
	AND #$7F
	JSR JumpTable_Dispatch
dat_42_A594:
	.word sub_42_A688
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
	JSR sub_42_A73C
	JSR sub_42_A000
	JSR sub_42_A00D
	LDA Objects_YHi,X
	BPL loc_42_A5C4
	LDA Objects_Y,X
	CMP #$D0
	BCS loc_42_A5C4
	INC $9A,X
	LDA #$00
	STA $066F,X
loc_42_A5C4:
	RTS
loc_42_A5C5:
	LDA Frame_Counter
	AND #$1F
	BNE loc_42_A5DA
	JSR sub_42_A5DB
	INC $066F,X
	LDA $066F,X
	CMP #$04
	BCC loc_42_A5DA
	INC $9A,X
loc_42_A5DA:
	RTS
sub_42_A5DB:
	JSR sub_00_C448
	LDA #$10
	STA $04F3
	LDA #$50
	STA Objects_ID,X
	LDA #$30
	STA $0686,X
	INC $0406,X
	INC $066F,X
	LDA #$00
	STA Objects_Y,X
	STA Objects_YHi,X
	LDA #$00
	STA Objects_YVel,X
	LDA $077C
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
	STA $0460,X
	LDX $CD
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
	INC $9A,X
loc_42_A62F:
	RTS
loc_42_A630:
	LDA #$18
	STA Objects_YVel,X
	JSR sub_42_A73C
	JSR sub_42_A000
	JSR sub_42_A00D
	LDA Objects_YHi,X
	BMI loc_42_A650
	LDA Objects_Y,X
	CMP #$10
	BCC loc_42_A650
	LDA #$00
	STA $9A,X
	STA $066F,X
	STA Objects_YVel,X
loc_42_A650:
	RTS
dat_42_A651:
	.byte $E0, $20
dat_42_A653:
	.byte $FF, $01
dat_42_A655:
	.byte $00, $40
dat_42_A657:
	.byte $F8, $08
dat_42_A659:
	.byte $FF, $01
loc_42_A65B:
	LDA #$03
	STA $7C23,X
	LDA #$08
	STA $9A,X
	RTS
loc_42_A665:
	JSR sub_42_A688
	LDA #$FF
	STA $AC,X
	STA $B5,X
	LDA $0508,X
	BNE loc_42_A675
	DEC $9A,X
loc_42_A675:
	RTS
sub_42_A676:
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
sub_42_A688:
	JSR sub_42_A73C
	JSR sub_42_A6EF
	LDA $0508,X
	BNE loc_42_A6C3
	JSR sub_42_A676
	BPL loc_42_A6A7
	INC $9A,X
	LDA #$08
	STA $04F1
	LDA #$03
	STA Temp_01
	LDA #$1D
	BNE loc_42_A6B9
loc_42_A6A7:
	JSR sub_00_DE6B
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
	JSR sub_42_A6C4
	LDA #$14
	STA $0508,X
loc_42_A6C3:
	RTS
sub_42_A6C4:
	JSR sub_00_C448
	TXA
	TAY
	LDX $CD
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
	STA $0460,Y
	RTS
sub_42_A6EF:
	LDY $066F,X
	LDA dat_42_A655,Y
	STA $065F,X
	LDA Objects_XVel,X
	CMP dat_42_A651,Y
	BEQ loc_42_A705
	CLC
	ADC dat_42_A653,Y
	STA Objects_XVel,X
loc_42_A705:
	LDA Objects_X,X
	CPY #$00
	BEQ loc_42_A711
	CMP #$B8
	BCS loc_42_A715
	BCC sub_42_A71D
loc_42_A711:
	CMP #$30
	BCS sub_42_A71D
loc_42_A715:
	LDA $066F,X
	EOR #$01
	STA $066F,X
sub_42_A71D:
	LDY $0677,X
	LDA Objects_YVel,X
	CMP dat_42_A657,Y
	BNE loc_42_A72F
	LDA $0677,X
	EOR #$01
	STA $0677,X
loc_42_A72F:
	CLC
	ADC dat_42_A659,Y
	STA Objects_YVel,X
	JSR sub_00_DEBD
	JSR sub_00_DE96
	RTS
sub_42_A73C:
	JSR sub_42_A1ED
	JSR sub_42_A402
	LDA $CE
	BEQ loc_42_A748
	PLA
	PLA
loc_42_A748:
	RTS
loc_42_A749:
	LDA $0508,X
	BEQ loc_42_A76C
	PHA
	AND #$0F
	BNE loc_42_A75B
	LDA $04F3
	ORA #$10
	STA $04F3
loc_42_A75B:
	PLA
	AND #$04
	BNE loc_42_A76B
	LDA $065F,X
	EOR #$40
	STA $065F,X
	JSR sub_42_A73C
loc_42_A76B:
	RTS
loc_42_A76C:
	DEC $7C23,X
	BEQ sub_42_A774
	INC $9A,X
	RTS
sub_42_A774:
	LDA #$80
	STA $9A,X
	LDA #$00
	STA $066F,X
	LDA Sound_RequestSFX
	ORA #$08
	STA Sound_RequestSFX
	LDA #<sub_03_AEE2
	STA FarCall_Target
	LDA #>sub_03_AEE2
	STA FarCall_Target+1
	LDA #.bank(sub_03_AEE2)
	JSR FarCall_MapA000
	LDA #$9E
	STA $7C28
	RTS
loc_42_A798:
	JSR sub_42_A73C
	JSR sub_42_A000
	JSR sub_42_A00D
	LDA Objects_Y,X
	CMP #$70
	BCC loc_42_A7B1
	INC $9A,X
	LDA #$00
	STA a:Objects_YVel,X
	STA $066F,X
loc_42_A7B1:
	RTS
loc_42_A7B2:
	JSR sub_42_A73C
	JSR sub_42_A6EF
	JSR sub_42_A00D
	LDA Objects_X,X
	CMP #$14
	BCS loc_42_A7DA
	INC $9A,X
	LDA #$08
	STA $04F3
	LDA #$40
	STA $065F,X
	LDA #$40
	STA Objects_XVel,X
	LDA #$03
	SEC
	SBC $7C23,X
	STA $066F,X
loc_42_A7DA:
	RTS
loc_42_A7DB:
	JSR sub_42_A73C
	JSR sub_42_A00D
	JSR sub_00_DEBD
	LDA Objects_X,X
	CMP #$90
	BCC loc_42_A80B
	LDA Objects_XVel,X
	SEC
	SBC #$02
	STA Objects_XVel,X
	BNE loc_42_A80B
	LDA #$00
	STA $065F,X
	LDA #$C0
	STA Objects_XVel,X
	LDA $04E3
	AND #$F7
	STA $04E3
	LDA #$08
	STA $04F3
	INC $9A,X
loc_42_A80B:
	RTS
loc_42_A80C:
	JSR sub_42_A73C
	JSR sub_42_A00D
	JSR sub_00_DEBD
	LDA Objects_X,X
	CMP #$30
	BCS loc_42_A841
	LDA Objects_XVel,X
	CLC
	ADC #$04
	STA Objects_XVel,X
	BNE loc_42_A841
	LDA #$40
	STA $065F,X
	DEC $066F,X
	BEQ loc_42_A842
	LDA #$40
	STA Objects_XVel,X
	LDA $04E3
	AND #$F7
	STA $04E3
	LDA #$08
	STA $04F3
	DEC $9A,X
loc_42_A841:
	RTS
loc_42_A842:
	INC $9A,X
	LDA #$00
	STA Objects_Frame,X
	RTS
loc_42_A84A:
	JSR sub_42_A73C
	JSR sub_42_A00D
	LDA Objects_Y,X
	SEC
	SBC #$02
	STA Objects_Y,X
	CMP #$20
	BCS loc_42_A85F
	LDA #$00
	STA $9A,X
loc_42_A85F:
	RTS
loc_42_A860:
	JSR sub_42_A73C
	JSR sub_42_A71D
	LDA $056D
	BNE loc_42_A86F
	LDA #$00
	STA Player_XVel
loc_42_A86F:
	LDA $0508,X
	BNE loc_42_A879
	LDA #$78
	STA $0508,X
loc_42_A879:
	CMP #$01
	BNE loc_42_A881
	LDA #$00
	STA $9A,X
loc_42_A881:
	RTS
loc_42_A882:
	LDY $CD
	LDX #$02
	JSR sub_00_D65E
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
	LDX $CD
	RTS
loc_42_A8B4:
	JSR sub_42_A1ED
	LDY #$02
	LDA Objects_State,Y
	BEQ loc_42_A8ED
	LDA Objects_Frame,Y
	CMP #$01
	BEQ loc_42_A8C7
	LDA #$00
loc_42_A8C7:
	STA Temp_00
	JSR sub_42_A51C
	LDY #$02
	LDA a:$009A,Y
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
	STA $9A,X
	RTS
sub_42_A8F2:
	LDA dat_42_A92D
	ASL A
	ASL A
	STA Temp_00
	LDA dat_42_A92E
	ORA Temp_00
	STA $066F,X
	LDA dat_42_A93E
	ASL A
	ASL A
	STA Temp_00
	LDA dat_42_A93F
	ORA Temp_00
	STA $0677,X
	LDA dat_42_A94F
	ASL A
	ASL A
	STA Temp_00
	LDA dat_42_A950
	ORA Temp_00
	STA $044B,X
	LDA Objects_Y,X
	SEC
	SBC #$01
	STA Objects_Y,X
	LDA Objects_YHi,X
	SBC #$00
	STA Objects_YHi,X
	RTS
dat_42_A92D:
	.byte $00
dat_42_A92E:
	.byte $10, $20, $30, $00, $10, $20, $30, $00, $10, $30, $30, $00, $30, $20, $30, $00
dat_42_A93E:
	.byte $30
dat_42_A93F:
	.byte $00, $10, $20, $00, $10, $20, $30, $00, $10, $30, $30, $00, $00, $10, $30, $30
dat_42_A94F:
	.byte $00
dat_42_A950:
	.byte $10, $20, $30, $10, $20, $30, $00, $00, $10, $20, $30, $00, $10, $20, $30, $00
dat_42_A960:
dat_42_A961 = * + 1
	.word dat_42_A92D
	.word dat_42_A93E
	.word dat_42_A94F
dat_42_A966:
	.byte $6F
dat_42_A967:
	.byte $06, $77, $06, $4B, $04
dat_42_A96C:
	.byte $F4
dat_42_A96D:
	.byte $7B, $F9, $7B, $FE, $7B
dat_42_A972:
	.byte $23, $23, $21, $21
sub_42_A976:
	LDA $CE
	BNE loc_42_A9DF
	LDA $076A,X
	ORA $0406,X
	BEQ loc_42_A9B2
	LDA $076A,X
	SEC
	SBC #$01
	STA $076A,X
	LDA $0406,X
	SBC #$00
	STA $0406,X
	INC $03D3
	LDA $076A,X
	AND #$07
	BNE loc_42_A9A2
	LDA #$01
	STA Sound_RequestSFX
loc_42_A9A2:
	LDA $076A,X
	ORA $0406,X
	BNE loc_42_A9AF
	LDA #$40
	STA $0508,X
loc_42_A9AF:
	JMP loc_42_A9DF
loc_42_A9B2:
	LDA $0508,X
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
	JSR sub_00_D5B2
	LDA $04E1
	BEQ loc_42_A9D7
	CMP #$40
	BNE loc_42_A9DF
loc_42_A9D7:
	LDA $04F1
	ORA #$40
	STA $04F1
loc_42_A9DF:
	LDA #$00
	JSR sub_42_AAB7
	LDA #$01
	JSR sub_42_AAB7
	LDA #$02
	JSR sub_42_AAB7
	JSR sub_42_AB1E
	RTS
dat_42_A9F2:
	.byte $01, $04, $10, $40
dat_42_A9F6:
	.byte $0A, $64, $FF, $2C
dat_42_A9FA:
	.byte $00, $00, $FF, $01
dat_42_A9FE:
	.byte $01
dat_42_A9FF:
	.byte $00, $02, $00, $03, $00, $04, $01, $08, $01, $0C, $01, $10, $02, $20, $02, $30
	.byte $02, $00, $03
loc_42_AA12:
	LDA $066F,X
	LDA #$00
	STA Temp_00
	LDA $066F,X
	JSR sub_42_AA8F
	LDA $0677,X
	JSR sub_42_AA8F
	LDA $044B,X
	JSR sub_42_AA8F
	LDA Temp_00
	AND #$3F
	STA Temp_01
	LDX #$00
loc_42_AA33:
	LDA dat_42_A9FE,X
	CMP Temp_01
	BEQ loc_42_AA4F
	INX
	INX
	CPX #$14
	BNE loc_42_AA33
	LDA #$80
	STA $04F6
	LDX $CD
	LDA #$40
	STA $0508,X
	JMP loc_42_A9DF
loc_42_AA4F:
	LDY dat_42_A9FF,X
	LDX $CD
	LDA dat_42_A9F6,Y
	STA Temp_02
	LDA dat_42_A9FA,Y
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
	STA $04F6
	LDA $ED
	BEQ loc_42_AA7A
	JSR sub_00_DBCB
loc_42_AA7A:
	JMP loc_42_AA87
loc_42_AA7D:
	LDA Temp_02
	STA $076A,X
	LDA Temp_03
	STA $0406,X
loc_42_AA87:
	LDA #$40
	STA $0508,X
	JMP loc_42_A9DF
sub_42_AA8F:
	AND #$C0
	ASL A
	ROL A
	ROL A
	TAY
	LDA dat_42_A9F2,Y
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
sub_42_AAB7:
	ASL A
	TAY
	LDA dat_42_A960,Y
	STA Temp_00
	LDA dat_42_A961,Y
	STA Temp_01
	LDA dat_42_A966,Y
	CLC
	ADC $CD
	STA Temp_02
	LDA dat_42_A967,Y
	ADC #$00
	STA Temp_03
	LDA dat_42_A96C,Y
	CLC
	ADC $CD
	STA Temp_04
	LDA dat_42_A96D,Y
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
sub_42_AB1E:
	LDA #$00
	STA $7F,X
	LDA $066F,X
	JSR sub_42_ABCD
	TXA
	JSR sub_00_D970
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
	LDA #<sub_41_BA42
	STA FarCall_Target
	LDA #>sub_41_BA42
	STA FarCall_Target+1
	LDA #.bank(sub_41_BA42)
	JSR FarCall_MapA000
	INC $7F,X
	LDA $0677,X
	JSR sub_42_ABCD
	PLA
	CLC
	ADC #$08
	STA Temp_0A
	LDA #$00
	JSR sub_00_D969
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
	LDA #<sub_41_BA42
	STA FarCall_Target
	LDA #>sub_41_BA42
	STA FarCall_Target+1
	LDA #.bank(sub_41_BA42)
	JSR FarCall_MapA000
	INC $7F,X
	LDA $044B,X
	JSR sub_42_ABCD
	LDA #$01
	JSR sub_00_D969
	TYA
	CLC
	ADC #$10
	STA Temp_0A
	LDA #$02
	JSR sub_00_D969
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
	LDA #<sub_41_BA42
	STA FarCall_Target
	LDA #>sub_41_BA42
	STA FarCall_Target+1
	LDA #.bank(sub_41_BA42)
	JSR FarCall_MapA000
	PLA
	STA Objects_XHi,X
	PLA
	STA Objects_X,X
	RTS
sub_42_ABCD:
	LSR A
	LSR A
	LSR A
	LSR A
	PHA
	AND #$03
	STA Temp_0C
	TAY
	LDA dat_42_A972,Y
	STA Temp_08
	PLA
	AND #$0C
	LSR A
	LSR A
	STA Temp_0D
	TAY
	LDA dat_42_A972,Y
	STA Temp_09
	RTS
sub_42_ABEA:
	LDA $7F,X
	ASL A
	TAY
	LDA dat_42_A96C,Y
	CLC
	ADC $CD
	STA Temp_00
	LDA dat_42_A96D,Y
	ADC #$00
	STA Temp_01
	LDY #$00
	LDA (Temp_00),Y
	BMI loc_42_AC10
	ORA #$80
	STA (Temp_00),Y
	LDA #$04
	STA $04F1
	LDA #$00
	STA Player_YVel
loc_42_AC10:
	RTS
sub_42_AC11:
	LDA #$8B
	STA CHRBank_Regs+5
	LDA $9A,X
	CMP #$06
	BCS loc_42_AC1F
	JSR sub_42_AE50
loc_42_AC1F:
	LDA $CE
	BNE loc_42_AC10
	LDA Objects_State,X
	CMP #$02
	BEQ loc_42_AC33
	LDA $9A,X
	CMP #$06
	BCS loc_42_AC33
	JMP loc_42_ADF1
loc_42_AC33:
	LDA $9A,X
	JSR JumpTable_Dispatch
dat_42_AC38:
	.word loc_42_AC4A
	.word loc_42_AC50
	.word loc_42_AC85
	.word loc_42_ACB0
	.word loc_42_AD00
	.word loc_42_AD40
	.word loc_42_AE23
	.word sub_42_B100
	.word sub_42_B10D
loc_42_AC4A:
	LDA #$F0
	STA Objects_XVel,X
	INC $9A,X
loc_42_AC50:
	LDA Frame_Counter
	ASL A
	ASL A
	AND #$80
	STA Temp_00
	LDA Objects_Frame,X
	AND #$7F
	ORA Temp_00
	STA Objects_Frame,X
	JSR sub_42_AD70
	LDA a:$00D9,X
	AND #$04
	BEQ loc_42_AC82
	AND #$FB
	STA a:$00D9,X
	LDA #$E0
	STA Objects_YVel,X
	LDA Objects_Frame,X
	EOR #$01
	STA Objects_Frame,X
	LDA #$02
	STA $04F1
loc_42_AC82:
	JMP loc_42_ADA0
loc_42_AC85:
	JSR sub_42_AD70
	LDY #$82
	LDA Objects_YVel,X
	BMI loc_42_AC90
	LDY #$00
loc_42_AC90:
	TYA
	STA Objects_Frame,X
	LDA a:$00D9,X
	AND #$04
	BEQ loc_42_ACA9
	AND #$FB
	STA a:$00D9,X
	LDA #$B0
	STA Objects_YVel,X
	LDA #$80
	STA $04F1
loc_42_ACA9:
	JMP loc_42_ADA0
dat_42_ACAC:
	.byte $00, $01, $02, $01
loc_42_ACB0:
	JSR sub_42_AD70
	LDA a:$00D9,X
	AND #$FB
	STA a:$00D9,X
	LDA Frame_Counter
	LSR A
	LSR A
	AND #$03
	TAY
	LDA dat_42_ACAC,Y
	STA Objects_Frame,X
	LDA $B5,X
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
	LDA $0508,X
	BNE loc_42_ACFD
	JSR sub_00_DF19
	LDA Temp_0F
	CLC
	ADC #$04
	CMP #$08
	BCS loc_42_ACFD
	LDA #$50
	STA Objects_YVel,X
	LDA #$00
	STA Objects_XVel,X
	INC $9A,X
loc_42_ACFD:
	JMP loc_42_ADA0
loc_42_AD00:
	JSR sub_42_AD70
	LDA Frame_Counter
	LSR A
	AND #$03
	TAY
	LDA dat_42_ACAC,Y
	ORA #$80
	STA Objects_Frame,X
	LDA $0508,X
	BEQ loc_42_AD24
	CMP #$01
	BNE loc_42_AD3D
	DEC $9A,X
	LDA #$80
	STA $0508,X
	JMP sub_42_AD5F
loc_42_AD24:
	LDA a:$00D9,X
	AND #$04
	BEQ loc_42_AD3D
	LDA #$0C
	STA $7C20
	LDA Sound_RequestSFX
	ORA #$08
	STA Sound_RequestSFX
	LDA #$40
	STA $0508,X
loc_42_AD3D:
	JMP loc_42_ADA0
loc_42_AD40:
	LDA #$00
	STA Objects_XVel,X
	JSR sub_42_AD70
	LDA $0508,X
	BNE loc_42_AD5C
	LDA $0677,X
	CLC
	ADC #$01
	STA $9A,X
	LDA #$10
	STA $0508,X
	JSR sub_42_AD5F
loc_42_AD5C:
	JMP loc_42_ADA0
sub_42_AD5F:
	JSR sub_00_DF19
	LDA dat_42_AFDF,Y
	STA $065F,X
	LDA dat_42_AD6E,Y
	STA Objects_XVel,X
	RTS
dat_42_AD6E:
	.byte $20, $E0
sub_42_AD70:
	JSR sub_42_A000
	LDA Objects_XHi,X
	BPL loc_42_AD80
	LDA #$00
	STA Objects_X,X
	STA Objects_XHi,X
	JMP sub_42_AD8E
loc_42_AD80:
	LDA Objects_X,X
	CMP #$E0
	BCC loc_42_AD8D
	LDA #$E0
	STA Objects_X,X
	JMP sub_42_AD8E
loc_42_AD8D:
	RTS
sub_42_AD8E:
	LDA Objects_XVel,X
	EOR #$FF
	CLC
	ADC #$01
	STA Objects_XVel,X
	LDA $065F,X
	EOR #$40
	STA $065F,X
	RTS
loc_42_ADA0:
	LDA a:$00D9,X
	AND #$04
	BEQ loc_42_ADAA
	JSR sub_00_C51B
loc_42_ADAA:
	LDA a:$00D9,X
	AND #$03
	BEQ loc_42_ADB4
	JSR sub_42_AD8E
loc_42_ADB4:
	LDA $9A,X
	CMP #$05
	BCS loc_42_AE22
	LDA $0762,X
	BNE loc_42_AE22
	LDA #<sub_00_D2DC
	STA FarCall_Target
	LDA #>sub_00_D2DC
	STA FarCall_Target+1
	LDA #$29
	JSR FarCall_MapA000
	LDA $0788,X
	BEQ loc_42_AE22
	LDA Player_YVel
	BMI loc_42_AE22
	LDA #$04
	STA $04F1
	INC $0677,X
	LDA $0677,X
	CLC
	ADC #$08
	JSR sub_00_C46D
	LDA #$D0
	STA Player_YVel
	LDA $0677,X
	CMP #$03
	BCC loc_42_AE14
loc_42_ADF1:
	LDA #$06
	STA $9A,X
	LDA #$01
	STA $05D3
	LDA #$40
	STA $0508,X
	LDA Sound_RequestSFX
	ORA #$08
	STA Sound_RequestSFX
	LDA #<sub_03_AEE2
	STA FarCall_Target
	LDA #>sub_03_AEE2
	STA FarCall_Target+1
	LDA #.bank(sub_03_AEE2)
	JMP FarCall_MapA000
loc_42_AE14:
	LDA #$60
	STA $0762,X
	LDA #$40
	STA $0508,X
	LDA #$05
	STA $9A,X
loc_42_AE22:
	RTS
loc_42_AE23:
	LDA $1E
	CMP #$03
	BNE loc_42_AE36
	LDA #<sub_30_CE05
	STA FarCall_Target
	LDA #>sub_30_CE05
	STA FarCall_Target+1
	LDA #.bank(sub_30_CE05)
	JMP FarCall_MapC000
loc_42_AE36:
	LDA $0508,X
	BNE loc_42_AE4C
	LDA World_Current
	CMP #$09
	BEQ loc_42_AE4A
	LDA Music_RequestB
	ORA #$04
	STA Music_RequestB
loc_42_AE4A:
	INC $9A,X
loc_42_AE4C:
	RTS
dat_42_AE4D:
	.byte $D1, $D7, $DD
sub_42_AE50:
	LDA $0762,X
	BEQ loc_42_AE58
	DEC $0762,X
loc_42_AE58:
	JSR sub_00_D722
	LDA Objects_Frame,X
	AND #$80
	LSR A
	LSR A
	LSR A
	LSR A
	STA Temp_03
	LDY $0585,X
	LDA #$00
	STA Temp_02
	LDA $AC,X
	STA Temp_0A
	LDA $B5,X
	STA Temp_0B
	JSR sub_42_AF00
	LDA #$00
	JSR sub_00_D969
	LDA #$80
	STA Temp_02
	LDA $AC,X
	STA Temp_0A
	LDA $B5,X
	CLC
	ADC #$10
	STA Temp_0B
	JSR sub_42_AF00
	LDA Objects_Frame,X
	AND #$7F
	TAY
	LDA dat_42_AE4D,Y
	STA Temp_00
	LDA #$01
	JSR sub_00_D969
	LDA $AC,X
	CLC
	ADC #$08
	STA Temp_0A
	LDA $B5,X
	CLC
	ADC #$1F
	STA Temp_0B
	LDA #$02
	STA Temp_01
	LDA $065F,X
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
	LDA $0460,X
	ORA $065F,X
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
	LDA $B5,X
	CLC
	ADC #$08
	STA $B5,X
	RTS
sub_42_AF00:
	LDA #$C1
	CLC
	ADC Temp_03
	STA Temp_00
	LDA #$02
	STA Temp_01
	LDA $065F,X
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
	ORA $065F,X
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
sub_42_AF52:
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
sub_42_AF70:
	LDA #$87
	STA CHRBank_Regs+5
	LDA Objects_State,X
	CMP #$06
	BEQ loc_42_AF8B
	LDA $9A,X
	JSR JumpTable_Dispatch
dat_42_AF81:
	.word loc_42_AFC7
	.word loc_42_AFE3
	.word sub_42_B100
	.word sub_42_B10D
	.word loc_42_B1A2
loc_42_AF8B:
	LDA #<sub_41_A2A7
	STA FarCall_Target
	LDA #>sub_41_A2A7
	STA FarCall_Target+1
	LDA #.bank(sub_41_A2A7)
	JSR FarCall_MapA000
	LDA #$01
	STA $05D3
	STA $9A,X
	LDA a:Objects_YHi,X
	BEQ loc_42_AFC6
	LDA a:Objects_Y,X
	AND #$F0
	CMP #$C0
	BNE loc_42_AFC6
	JSR sub_42_B154
	LDA World_Current
	CMP #$09
	BEQ loc_42_AFBF
	LDA Music_RequestB
	ORA #$04
	STA Music_RequestB
loc_42_AFBF:
	LDA #$02
	STA Objects_State,X
	INC $9A,X
loc_42_AFC6:
	RTS
loc_42_AFC7:
	JSR sub_00_D986
	JSR sub_00_D9CA
	JSR sub_00_DF41
	BNE loc_42_AFDC
	LDA #$50
	STA Music_Request
	INC $06D5
	INC $9A,X
loc_42_AFDC:
	RTS
dat_42_AFDD:
	.byte $40, $C0
dat_42_AFDF:
	.byte $40, $00
dat_42_AFE1:
	.byte $F0, $10
loc_42_AFE3:
	LDA #<sub_41_A2A7
	STA FarCall_Target
	LDA #>sub_41_A2A7
	STA FarCall_Target+1
	LDA #.bank(sub_41_A2A7)
	JSR FarCall_MapA000
	LDA $CE
	BNE loc_42_AFC6
	LDA $0762,X
	BNE loc_42_B06C
	LDA $044B,X
	BEQ loc_42_B016
	LDA #$03
	STA Objects_Frame,X
	DEC $044B,X
	BNE loc_42_B05F
	JSR sub_42_B0A2
	LDA $077C
	AND #$3F
	CLC
	ADC #$78
	STA $0677,X
loc_42_B016:
	LDA $0677,X
	BNE loc_42_B020
	LDA #$0A
	STA $044B,X
loc_42_B020:
	DEC $0677,X
	LDY $7F,X
	LDA dat_42_AFE1,Y
	STA a:Objects_XVel,X
	JSR sub_42_A000
	LDA $D9,X
	AND #$03
	BNE loc_42_B03A
	LDA $D9,X
	AND #$04
	BNE loc_42_B051
loc_42_B03A:
	LDA a:Objects_XVel,X
	EOR #$FF
	CLC
	ADC #$01
	STA a:Objects_XVel,X
	JSR sub_00_DEBD
	JSR sub_00_DEBD
	LDA $7F,X
	EOR #$01
	STA $7F,X
loc_42_B051:
	JSR sub_00_C51B
	LDA Objects_Frame,X
	AND #$01
	STA Objects_Frame,X
	JSR sub_00_D82E
loc_42_B05F:
	JSR sub_00_DF19
	LDA dat_42_AFDF,Y
	STA $065F,X
	JSR sub_42_B07C
	RTS
loc_42_B06C:
	LDA #$02
	STA Objects_Frame,X
	LDA Frame_Counter
	ASL A
	ASL A
	ASL A
	AND #$40
	STA $065F,X
	RTS
sub_42_B07C:
	LDA $076A,X
	BEQ loc_42_B09C
	DEC $076A,X
	BNE loc_42_B0A1
	LDA $AC,X
	AND #$80
	ASL A
	ROL A
	TAY
	LDA dat_42_AFDD,Y
	STA $076A,X
	LDA #$B0
	STA Objects_YVel,X
	LDA #$04
	STA $9A,X
	RTS
loc_42_B09C:
	LDA #$FA
	STA $076A,X
loc_42_B0A1:
	RTS
sub_42_B0A2:
	JSR sub_00_C448
	LDA #$50
	STA Objects_ID,X
	LDA #$80
	STA $0686,X
	INC $0406,X
	INC $066F,X
	LDY $CD
	LDA a:Objects_Y,Y
	CLC
	ADC #$10
	STA Objects_Y,X
	LDA a:Objects_YHi,Y
	ADC #$00
	STA Objects_YHi,X
	LDA #$D0
	STA Objects_YVel,X
	LDA $0460,X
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
	LDY $CD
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
	STA $0460,X
	RTS
sub_42_B100:
	JSR sub_00_C41D
	BNE loc_42_B10C
	LDA #$40
	STA $066F,X
	INC $9A,X
loc_42_B10C:
	RTS
sub_42_B10D:
	DEC $066F,X
	BNE loc_42_B10C
	LDA World_Current
	CMP #$09
	BNE sub_42_B13E
	LDY #$04
loc_42_B11B:
	LDA dat_42_B139,Y
	CMP Objects_ID,X
	BEQ loc_42_B126
	DEY
	BPL loc_42_B11B
loc_42_B126:
	INY
	STY Temp_00
	LDA #<sub_41_BE92
	STA FarCall_Target
	LDA #>sub_41_BE92
	STA FarCall_Target+1
	LDA #.bank(sub_41_BE92)
	JSR FarCall_MapA000
	JMP sub_00_D5FB
dat_42_B139:
	.byte $E0, $E4, $00, $EE, $F2
sub_42_B13E:
	LDA #<sub_30_C312
	STA FarCall_Target
	LDA #>sub_30_C312
	STA FarCall_Target+1
	LDA #.bank(sub_30_C312)
	JSR FarCall_MapC000
	LDA #$00
	STA $0713
	INC a:$0014
	RTS
sub_42_B154:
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
	JSR sub_00_D993
	LDY #$00
	JSR sub_00_D9D5
	JSR sub_00_DF41
	BNE loc_42_B197
	LDA #$1F
	STA $0508,X
	LDA #$00
	STA $0518,X
	LDA #$08
	BNE loc_42_B199
loc_42_B197:
	LDA #$00
loc_42_B199:
	STA Objects_State,X
loc_42_B19C:
	DEX
	BPL loc_42_B156
	LDX $CD
	RTS
loc_42_B1A2:
	LDA #<sub_41_A2A7
	STA FarCall_Target
	LDA #>sub_41_A2A7
	STA FarCall_Target+1
	LDA #.bank(sub_41_A2A7)
	JSR FarCall_MapA000
	LDA $CE
	BNE loc_42_B1F9
	LDA $076A,X
	STA Objects_XVel,X
	JSR sub_42_A000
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
	LDA a:$00D9,X
	AND #$03
	BEQ loc_42_B1E2
loc_42_B1DE:
	LDA #$00
	STA Objects_XVel,X
loc_42_B1E2:
	LDA a:$00D9,X
	AND #$04
	BEQ loc_42_B1F9
	LDA #$01
	STA $9A,X
	LDA #$00
	STA Objects_XVel,X
	STA Objects_YVel,X
	STA $076A,X
	JSR sub_00_C51B
loc_42_B1F9:
	RTS
sub_42_B1FA:
	LDX #$00
	LDA Objects_State,X
	BNE loc_42_B228
	JSR sub_00_D65E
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
	STA $0460,X
	LDA #$10
	STA $04F1
loc_42_B228:
	LDX $CD
	RTS
loc_42_B22B:
	LDA #$01
	STA $066F,X
	STA $0677,X
	LDA #<sub_41_A421
	STA FarCall_Target
	LDA #>sub_41_A421
	STA FarCall_Target+1
	LDA #.bank(sub_41_A421)
	JSR FarCall_MapA000
	DEC $076A,X
	BNE loc_42_B24C
	LDA #$10
	STA $04F1
	INC $9A,X
loc_42_B24C:
	RTS
sub_42_B24D:
	LDA $065F,X
	AND #$7F
	STA $065F,X
	LDA Objects_State,X
	CMP #$02
	BEQ loc_42_B25F
	JMP loc_42_B443
loc_42_B25F:
	LDA $9A,X
	CMP #$07
	BEQ loc_42_B2C7
	LDA $7BF4,X
	BEQ loc_42_B26D
	DEC $7BF4,X
loc_42_B26D:
	LDA $9A,X
	CMP #$05
	BCS loc_42_B283
	LDA $0510,X
	BEQ loc_42_B283
loc_42_B278:
	LDA #$05
	STA $9A,X
	LDA #$20
	STA $076A,X
	BNE loc_42_B22B
loc_42_B283:
	LDA #<sub_41_A421
	STA FarCall_Target
	LDA #>sub_41_A421
	STA FarCall_Target+1
	LDA #.bank(sub_41_A421)
	JSR FarCall_MapA000
	LDA $CE
	BNE loc_42_B2E2
	LDA $9A,X
	CMP #$05
	BCS loc_42_B2C7
	JSR sub_42_A00D
	LDA #$00
	STA $0677,X
	LDA $076A,X
	BNE loc_42_B2AC
	LDA #$F0
	STA $076A,X
loc_42_B2AC:
	DEC $076A,X
	BNE loc_42_B2B4
	JSR sub_42_B1FA
loc_42_B2B4:
	CMP #$30
	BCS loc_42_B2C7
	INC $0677,X
	AND #$07
	BNE loc_42_B2C7
	JSR sub_42_B35C
	LDA #$90
	STA Sound_RequestSFX
loc_42_B2C7:
	LDA $CE
	BNE loc_42_B2E2
	LDA $9A,X
	JSR JumpTable_Dispatch
dat_42_B2D0:
	.word loc_42_B2E5
	.word loc_42_B2EC
	.word loc_42_B30C
	.word loc_42_B2EC
	.word loc_42_B30C
	.word loc_42_B22B
	.word loc_42_B39F
	.word loc_42_B3CB
	.word loc_42_B427
loc_42_B2E2:
	RTS
dat_42_B2E3:
	.byte $F8, $08
loc_42_B2E5:
	INC $9A,X
sub_42_B2E7:
	LDA #$78
	STA $7BF4,X
loc_42_B2EC:
	LDA #$00
	STA $044B,X
	LDA #$01
	STA a:$007F,X
	LDA $7BF4,X
	BNE loc_42_B30B
	LDA $9A,X
	LSR A
	TAY
	LDA dat_42_B2E3,Y
	STA Objects_XVel,X
	LDA #$40
	STA $7BF4,X
	INC $9A,X
loc_42_B30B:
	RTS
loc_42_B30C:
	LDA Frame_Counter
	LSR A
	LSR A
	LSR A
	LSR A
	AND #$01
	STA $044B,X
	STA a:$007F,X
	JSR sub_00_DEBD
	LDA $7BF4,X
	BNE loc_42_B30B
	JSR sub_42_B2E7
	LDA $9A,X
	CLC
	ADC #$01
	CMP #$05
	BCC loc_42_B330
	LDA #$01
loc_42_B330:
	STA $9A,X
	RTS
dat_42_B333:
	.byte $F8, $F0, $E0, $D0, $C0
dat_42_B338:
	.byte $C0, $C8, $D0, $D8, $E0
sub_42_B33D:
	JSR sub_00_C430
	LDA Temp_00
	STA $05AD,Y
	LDA Temp_01
	STA $0450,Y
	LDA Temp_02
	STA $05B5,Y
	LDA #$00
	STA Temp_00
	JSR sub_42_B387
	LDA #$C0
	STA $05BD,Y
	RTS
sub_42_B35C:
	LDA $076A,X
	LSR A
	LSR A
	LSR A
	TAY
	LDA dat_42_B333,Y
	STA Temp_00
	LDA dat_42_B338,Y
	STA Temp_01
	JSR sub_00_C430
	LDA Objects_Y,X
	CLC
	ADC #$10
	STA $05AD,Y
	LDA Objects_YHi,X
	ADC #$00
	STA $0450,Y
	LDA Objects_X,X
	CLC
	ADC #$10
	STA $05B5,Y
sub_42_B387:
	LDA #$07
	STA $0443,Y
	LDA #$03
	STA $06A4,Y
	LDA Temp_01
	STA $05BD,Y
	LDA Temp_00
	STA $05C5,Y
	RTS
dat_42_B39C:
	.byte $20, $15, $0A
loc_42_B39F:
	LDA $0460,X
	ORA #$20
	STA $0460,X
	LDA #$10
	STA Objects_YVel,X
	JSR sub_00_DE96
	INC $076A,X
	LDA $076A,X
	CMP #$30
	BCC loc_42_B3CA
	LDA #$00
	LDA #$0C
	STA $066F,X
	LDY $7C23,X
	LDA dat_42_B39C,Y
	STA $0677,X
	INC $9A,X
loc_42_B3CA:
	RTS
loc_42_B3CB:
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
	LDA $066F,X
	STA Temp_02
	JSR sub_42_B33D
	LDA #$20
	STA $04F1
	LDA $066F,X
	CLC
	ADC #$18
	STA $066F,X
	DEC $0677,X
	BNE loc_42_B426
	INC $9A,X
	LDA #$00
	STA $066F,X
	STA $0677,X
	STA $044B,X
	STA $7F,X
	STA $7BF4,X
	LDA #$30
	STA $076A,X
	LDY #$04
	LDA a:Objects_X,Y
	SEC
	SBC #$20
	STA Objects_X,X
	LDA a:Objects_XHi,Y
	SBC #$00
	STA Objects_XHi,X
	LDA #$10
	STA $04F1
loc_42_B426:
	RTS
loc_42_B427:
	LDA #$F0
	STA Objects_YVel,X
	JSR sub_00_DE96
	DEC $076A,X
	LDA $076A,X
	BNE loc_42_B442
	LDA #$00
	STA $9A,X
	LDA $0460,X
	AND #$DF
	STA $0460,X
loc_42_B442:
	RTS
loc_42_B443:
	LDA $7C23,X
	BEQ loc_42_B456
	DEC $7C23,X
	LDA #$02
	STA Objects_State,X
	JSR sub_00_C51B
	JMP loc_42_B278
loc_42_B456:
	LDA #$01
	STA $066F,X
	STA $0677,X
	LDA #<sub_41_A421
	STA FarCall_Target
	LDA #>sub_41_A421
	STA FarCall_Target+1
	LDA #.bank(sub_41_A421)
	JSR FarCall_MapA000
	LDA $B5,X
	CMP #$C0
	BCC loc_42_B442
	JMP sub_00_D5FB
dat_42_B474:
	.byte $10, $F0
dat_42_B476:
	.byte $02, $FE
loc_42_B478:
	LDA $CE
	BEQ loc_42_B47F
	JMP sub_42_B5B6
loc_42_B47F:
	LDA $9A,X
	AND #$7F
	JSR JumpTable_Dispatch
dat_42_B486:
	.word loc_42_B49C
	.word loc_42_B4C6
	.word loc_42_B555
	.word loc_42_B57B
	.word loc_42_B505
	.word loc_42_B527
	.word loc_42_A1AE
	.word loc_42_B72C
	.word loc_42_B73C
	.word loc_42_B81B
	.word loc_42_B83E
loc_42_B49C:
	JSR sub_42_B5B6
	JSR sub_42_B5AC
	JSR sub_42_B580
	LDA #<sub_00_D2DC
	STA FarCall_Target
	LDA #>sub_00_D2DC
	STA FarCall_Target+1
	LDA #$29
	JSR FarCall_MapA000
	LDA $0788,X
	BEQ loc_42_B4C5
	INC $9A,X
	LDA #$D0
	STA Player_YVel
	INC $7C23,X
loc_42_B4C0:
	LDA #$7F
	STA $0762,X
loc_42_B4C5:
	RTS
loc_42_B4C6:
	JSR sub_42_B5B6
	LDA #$FF
	STA $AC,X
	STA $B5,X
	LDA #$01
	STA Objects_Frame,X
	LDA $0762,X
	BNE loc_42_B4FF
	INC $066F,X
	LDA $066F,X
	CMP #$03
	BEQ loc_42_B500
	LDA $06CD,X
	EOR #$01
	STA $06CD,X
	STA $06CC
	LDA #$01
	STA a:$00D8
	LDA #$08
	STA $04F3
	LDA #$01
	STA $03D5
	INC $9A,X
loc_42_B4FF:
	RTS
loc_42_B500:
	LDA #$04
	STA $9A,X
	RTS
loc_42_B505:
	JSR sub_42_B5B6
	LDA $D8
	BNE loc_42_B526
	LDA #$FF
	STA $7C21
	LDA #$00
	STA $0538
	LDA #$01
	STA $05D3
	JSR sub_42_A774
	LDA #$05
	STA $9A,X
	LDA #$90
	STA Objects_YVel,X
loc_42_B526:
	RTS
loc_42_B527:
	LDA #$FF
	STA $7C21
	LDA #$02
	STA Objects_Frame,X
	JSR sub_42_A1ED
	LDA #$01
	JSR sub_42_A3C6
	JSR sub_00_D9CA
	JSR sub_00_D1F1
	JSR sub_00_DF41
	BEQ loc_42_B54E
	INC $9A,X
	LDA Music_RequestB
	ORA #$04
	STA Music_RequestB
loc_42_B54E:
	RTS
dat_42_B54F:
	.byte $F0, $C0
dat_42_B551:
	.byte $00, $00
dat_42_B553:
	.byte $C0, $20
loc_42_B555:
	JSR sub_42_B5B6
	LDA $D8
	BNE loc_42_B57A
	LDY $06CD,X
	LDA dat_42_B54F,Y
	STA Objects_Y,X
	LDA dat_42_B551,Y
	STA Objects_YHi,X
	LDA dat_42_B553,Y
	STA Objects_X,X
	LDA #$02
	STA $03D5
	LDA #$00
	STA $9A,X
	STA Objects_Frame,X
loc_42_B57A:
	RTS
loc_42_B57B:
	LDA #$00
	STA $9A,X
	RTS
sub_42_B580:
	JSR sub_00_DE82
	LDA Temp_0F
	CLC
	ADC #$01
	EOR $06CD,X
	TAY
	LDA Objects_YVel,X
	CMP dat_42_B474,Y
	BEQ loc_42_B599
	CLC
	ADC dat_42_B476,Y
	STA Objects_YVel,X
loc_42_B599:
	JSR sub_00_DE96
	LDA Frame_Counter
	CMP #$5F
	BCS loc_42_B5AB
	LDA Frame_Counter
	AND #$1F
	BNE loc_42_B5AB
	JSR sub_42_B6E2
loc_42_B5AB:
	RTS
sub_42_B5AC:
	JSR sub_00_DF19
	LDA dat_42_AFDF,Y
	STA $065F,X
	RTS
sub_42_B5B6:
	LDA $06CD,X
	ROR A
	ROR A
	STA Temp_0C
	LDA $0667,X
	STA Temp_0D
	LDA Objects_Frame,X
	ASL A
	ASL A
	ASL A
	ASL A
	STA Temp_0E
	JSR sub_00_D904
	STY Temp_0F
	JSR sub_00_D9CA
	JSR sub_00_D757
	LDX $CD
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
	LDX $CD
	RTS
dat_42_B6DC:
	.byte $E0, $20
dat_42_B6DE:
	.byte $10, $00, $00, $04
sub_42_B6E2:
	LDY $06CD,X
	LDA dat_42_B6DE,Y
	STA Temp_00
	LDY $CD
	JSR sub_00_C448
	LDA #$02
	STA $04F3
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
	STA $0460,X
	JSR sub_00_DE6B
	LDA Temp_0F
	ROL A
	ROL A
	ROL A
	TAY
	LDA dat_42_B6DC,Y
	STA Objects_XVel,X
	LDA #$01
	STA $9A,X
	LDX $CD
	RTS
loc_42_B72C:
	LDA #$FF
	STA $7C21
	DEC $066F,X
	BNE loc_42_B73B
	LDA #$03
	STA $0560
loc_42_B73B:
	RTS
loc_42_B73C:
	LDA #$FF
	STA $0544
	LDA #$40
	STA a:$00EF
	LDA Frame_Counter
	LSR A
	LSR A
	AND #$02
	STA Objects_Frame,X
	JSR sub_42_A1ED
	LDA #$01
	JSR sub_42_A3C6
	LDA $0508,X
	CMP #$48
	BNE loc_42_B761
	JMP loc_42_B7AE
loc_42_B761:
	LDA $0508,X
	BNE loc_42_B783
	LDA #$80
	STA Sound_RequestSFX
	LDA #$18
	STA Temp_01
	LDA #$00
	JSR sub_42_B784
	LDA #$10
	JSR sub_42_B784
	JSR sub_42_B7D2
	LDA #$40
	STA $0508,X
	INC $9A,X
loc_42_B783:
	RTS
sub_42_B784:
	STA Temp_00
	JSR sub_00_C430
	LDA #$16
	STA $0443,Y
	LDA Objects_X,X
	SEC
	SBC #$08
	CLC
	ADC Temp_00
	STA $05B5,Y
	LDA Objects_Y,X
	CLC
	ADC Temp_01
	STA $05AD,Y
	LDA Objects_YHi,X
	ADC #$00
	STA $0450,Y
	LDA #$1F
	STA $06A4,Y
	RTS
loc_42_B7AE:
	JSR sub_00_C448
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
	STA $9A,X
	LDX $CD
	RTS
sub_42_B7D2:
	TXA
	TAY
	JSR sub_00_C448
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
	LDX $CD
	RTS
sub_42_B802:
	LDA Frame_Counter
	ASL A
	ASL A
	ASL A
	ASL A
	AND #$40
	STA $065F,X
	RTS
sub_42_B80E:
	LDA #$01
	STA Objects_Frame,X
	JSR sub_42_A1ED
	LDA #$01
	JMP sub_42_A3C6
loc_42_B81B:
	LDA #$FF
	STA $7C21
	JSR sub_42_B80E
	LDA $0508,X
	CMP #$30
	BCS loc_42_B83D
	CMP #$2F
	BNE loc_42_B83A
	LDA #$04
	STA Sound_RequestSFX
	LDA #$10
	STA $0508,X
	INC $9A,X
loc_42_B83A:
	JSR sub_42_B802
loc_42_B83D:
	RTS
loc_42_B83E:
	LDA #$FF
	STA $7C21
	JSR sub_42_B80E
	JSR sub_42_B802
	LDA #$C0
	STA Objects_YVel,X
	JSR sub_00_DE96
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
	JSR sub_42_B784
	LDA #$18
	JSR sub_42_B784
	JSR sub_00_D5FB
	JMP loc_42_B87B
loc_42_B878:
	DEX
	BPL loc_42_B856
loc_42_B87B:
	LDX $CD
	JSR sub_42_B884
	JMP sub_00_D5FB
loc_42_B883:
	RTS
sub_42_B884:
	JSR sub_00_C448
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
	LDX $CD
	RTS
loc_42_B8A4:
	LDA Objects_X,X
	CMP Scroll_X
	LDA Objects_XHi,X
	SBC Scroll_XHi
	BEQ loc_42_B8B1
	JMP sub_00_D5FB
loc_42_B8B1:
	LDA #$90
	STA CHRBank_Regs+4
	LDA #$F0
	STA Objects_XVel,X
	LDY $0677,X
	LDA Objects_YVel,X
	CMP dat_42_A657,Y
	BNE loc_42_B8CC
	LDA $0677,X
	EOR #$01
	STA $0677,X
loc_42_B8CC:
	CLC
	ADC dat_42_A659,Y
	STA Objects_YVel,X
	JSR sub_00_DEBD
	JSR sub_00_DE96
	JSR sub_42_A1ED
	JMP sub_42_A402
dat_42_B8DE:
	.byte $02, $15, $30, $0F, $01, $13, $03
sub_42_B8E5:
	LDA #$7F
	STA $7C23,X
	INC $0470,X
	LDY #$07
loc_42_B8EF:
	LDA dat_42_B8DE,Y
	STA $07C8,Y
	STA $7C58,Y
	DEY
	BPL loc_42_B8EF
	LDA #$0B
	STA Music_Request
	JSR sub_00_C448
	LDA #$F5
	STA Objects_ID,Y
	LDA #$FF
	STA $9A,X
	LDX $CD
	LDA #$04
	STA $9A,X
loc_42_B912:
	RTS
sub_42_B913:
	LDA #<sub_41_BEE4
	STA FarCall_Target
	LDA #>sub_41_BEE4
	STA FarCall_Target+1
	LDA #.bank(sub_41_BEE4)
	JSR FarCall_MapA000
	LDA $CE
	BNE loc_42_B912
	JSR sub_42_B93A
	LDA $9A,X
	JSR JumpTable_Dispatch
dat_42_B92C:
	.word loc_42_B9AB
	.word loc_42_BA6A
	.word loc_42_BA80
	.word loc_42_BA87
	.word loc_42_BC36
	.word loc_42_BC45
	.word loc_42_BC98
sub_42_B93A:
	LDA $AC,X
	CLC
	ADC #$08
	STA $AC,X
	JSR sub_00_DF41
	BNE loc_42_B9A8
	LDA $0762,X
	BNE loc_42_B9A8
	LDA #<sub_00_D2DC
	STA FarCall_Target
	LDA #>sub_00_D2DC
	STA FarCall_Target+1
	LDA #$29
	JSR FarCall_MapA000
	LDA $0788,X
	BEQ loc_42_B9A8
	LDA Player_YVel
	BMI loc_42_B9A8
	LDA #$04
	STA $04F1
	INC $0677,X
	LDA $0677,X
	CLC
	ADC #$08
	JSR sub_00_C46D
	LDA #$D0
	STA Player_YVel
	LDA $0677,X
	CMP #$03
	BCC loc_42_B99A
	LDA #$06
	STA $9A,X
	JSR sub_42_B154
	LDA #$01
	STA $05D3
	LDA #$FF
	STA $0762,X
	STA $7C21
	LDA #$7F
	STA $7C28
	STA $0508,X
	RTS
loc_42_B99A:
	LDA #$FF
	STA $0762,X
	LDA #$00
	STA $9A,X
	LDA #$40
	STA $0508,X
loc_42_B9A8:
	RTS
dat_42_B9A9:
	.byte $E9, $17
loc_42_B9AB:
	LDA #$00
	STA Objects_Frame,X
	JSR sub_00_DF19
	LDA dat_42_AFDF,Y
	STA $065F,X
	LDA $066F,X
	AND #$02
	BNE loc_42_B9D4
	LDA Objects_YHi,X
	BNE loc_42_B9E6
	LDA Objects_Y,X
	CMP #$B1
	BCS loc_42_B9E6
	LDA $066F,X
	ORA #$02
	STA $066F,X
	BNE loc_42_B9E6
loc_42_B9D4:
	LDA Objects_YHi,X
	BEQ loc_42_B9E6
	LDA Objects_Y,X
	CMP #$30
	BCC loc_42_B9E6
	LDA $066F,X
	AND #$FD
	STA $066F,X
loc_42_B9E6:
	LDA $066F,X
	AND #$01
	BNE loc_42_BA01
	LDA Objects_XHi,X
	BNE loc_42_BA13
	LDA Objects_X,X
	CMP #$31
	BCS loc_42_BA13
	LDA $066F,X
	ORA #$01
	STA $066F,X
	BNE loc_42_BA13
loc_42_BA01:
	LDA Objects_XHi,X
	BEQ loc_42_BA13
	LDA Objects_X,X
	CMP #$B0
	BCC loc_42_BA13
	LDA $066F,X
	AND #$FE
	STA $066F,X
loc_42_BA13:
	LDA $066F,X
	AND #$01
	TAY
	LDA dat_42_B9A9,Y
	STA Objects_XVel,X
	LDA $066F,X
	AND #$02
	LSR A
	TAY
	LDA dat_42_B9A9,Y
	STA Objects_YVel,X
	JSR sub_00_DEBD
	JSR sub_00_DE96
	LDA Objects_Y,X
	AND #$3F
	CMP #$30
	BNE loc_42_BA61
	LDA $066F,X
	AND #$04
	BEQ loc_42_BA69
	LDA $077C
	AND #$03
	STA Temp_00
	LDA $066F,X
	AND #$FC
	ORA Temp_00
	STA $066F,X
	INC $9A,X
	LDA #$40
	STA $0508,X
	LDA Objects_X,X
	CLC
	ADC #$08
	AND #$F0
	STA Objects_X,X
	RTS
loc_42_BA61:
	LDA $066F,X
	ORA #$04
	STA $066F,X
loc_42_BA69:
	RTS
loc_42_BA6A:
	LDA $0762,X
	BNE loc_42_BA7B
	LDA $077C
	AND #$01
	CLC
	ADC #$01
	ASL A
	STA $9A,X
	RTS
loc_42_BA7B:
	LDA #$00
	STA $9A,X
	RTS
loc_42_BA80:
	LDA #$FF
	STA $0508,X
	INC $9A,X
loc_42_BA87:
	LDA #$01
	STA Objects_Frame,X
	LDA $04E3
	CMP #$08
	BEQ loc_42_BA98
	LDA #$08
	STA $04E3
loc_42_BA98:
	LDA $0508,X
	BNE loc_42_BAA1
	LDA #$00
	STA $9A,X
loc_42_BAA1:
	STX Temp_0A
	JSR sub_42_BB1C
	LDA $055B
	AND #$07
	BEQ loc_42_BAD6
	JSR sub_00_DF19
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
	JSR sub_00_DF2A
	CPY #$01
	BEQ loc_42_BAD6
	LDA Player_YVel
	SEC
	SBC #$06
	STA Player_YVel
	JMP loc_42_BAD6
loc_42_BAD6:
	RTS
sub_42_BAD7:
	JSR sub_00_DEBD
	JSR sub_00_DE96
	JSR sub_00_D5B6
	LDA #<sub_00_D7B5
	STA FarCall_Target
	LDA #>sub_00_D7B5
	STA FarCall_Target+1
	LDA #$29
	JSR FarCall_MapA000
	LDA $9A,X
	BNE loc_42_BB0E
	LDA $0508,X
	BEQ loc_42_BB08
	CMP #$01
	BNE loc_42_BB07
	INC Objects_Frame,X
	LDA Objects_Frame,X
	CMP #$03
	BNE loc_42_BB07
	JMP sub_00_D5FB
loc_42_BB07:
	RTS
loc_42_BB08:
	LDA #$08
	STA $0508,X
	RTS
loc_42_BB0E:
	LDA #<sub_00_D2DC
	STA FarCall_Target
	LDA #>sub_00_D2DC
	STA FarCall_Target+1
	LDA #$29
	JSR FarCall_MapA000
	RTS
sub_42_BB1C:
	LDA $077C
	STA Temp_00
	LDA #<sub_03_B962
	STA FarCall_Target
	LDA #>sub_03_B962
	STA FarCall_Target+1
	LDA #.bank(sub_03_B962)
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
	JSR sub_00_C448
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
	JSR sub_42_BB93
	LDA Temp_00
	STA Objects_YVel,X
	LDA Temp_01
	STA Objects_XVel,X
	LDA #$02
	STA $0460,X
	LDX $CD
	RTS
sub_42_BB93:
	STA Temp_01
	TXA
	PHA
	TYA
	PHA
	LDY Temp_0A
	JSR sub_42_BC21
	STY Temp_02
	LDA Temp_0F
	BPL loc_42_BBA7
	JSR sub_00_DF3B
loc_42_BBA7:
	STA Temp_0C
	LDY Temp_0A
	JSR sub_42_BC0C
	STY Temp_03
	LDA Temp_0F
	BPL loc_42_BBB7
	JSR sub_00_DF3B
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
	JSR sub_00_DF3B
	STA Temp_00
loc_42_BBFC:
	LDA Temp_01
	LDY Temp_03
	BEQ loc_42_BC07
	JSR sub_00_DF3B
	STA Temp_01
loc_42_BC07:
	PLA
	TAY
	PLA
	TAX
	RTS
sub_42_BC0C:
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
sub_42_BC21:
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
loc_42_BC36:
	LDA #$40
	STA $0508,X
	JSR sub_42_BC4F
	INC $9A,X
	LDA #$01
	STA Objects_Frame,X
loc_42_BC45:
	LDA $0508,X
	BNE loc_42_BC4E
	LDA #$00
	STA $9A,X
loc_42_BC4E:
	RTS
sub_42_BC4F:
	LDA #<sub_03_B65E
	STA FarCall_Target
	LDA #>sub_03_B65E
	STA FarCall_Target+1
	LDA #.bank(sub_03_B65E)
	JSR FarCall_MapA000
	JSR sub_00_C448
	LDA #$02
	STA $04F3
	LDA #$F6
	STA Objects_ID,X
	LDA #$01
	STA $9A,X
	LDA Temp_00
	STA Objects_YVel,X
	LDA Temp_01
	STA Objects_XVel,X
	LDY $CD
	LDA a:Objects_X,Y
	STA Objects_X,X
	LDA a:Objects_XHi,Y
	STA Objects_XHi,X
	LDA a:Objects_Y,Y
	STA Objects_Y,X
	LDA a:Objects_YHi,Y
	STA Objects_YHi,X
	LDA #$02
	STA $0460,X
	LDA #$03
	STA Objects_Frame,X
	LDX $CD
	RTS
loc_42_BC98:
	LDA $04E2
	CMP #$08
	BEQ loc_42_BCA4
	LDA #$08
	STA Sound_RequestSFX
loc_42_BCA4:
	LDA $0508,X
	BNE loc_42_BCE0
	JSR sub_62_9EBF
	JSR sub_42_BCE1
	LDA $7C1B
	CMP #$01
	BNE loc_42_BCCE
	LDA $045F
	CMP $0460
	BNE loc_42_BCCE
	LDA #$80
	STA $0787
	LDA #$00
	STA $0713
	LDA #$01
	STA a:$0014
	RTS
loc_42_BCCE:
	LDA #$00
	STA $0786
	LDA #<sub_30_C31F
	STA FarCall_Target
	LDA #>sub_30_C31F
	STA FarCall_Target+1
	LDA #.bank(sub_30_C31F)
	JMP FarCall_MapC000
loc_42_BCE0:
	RTS
sub_42_BCE1:
	LDA $7C36
	ASL A
	ASL A
	STA a:Temp_00
	LDA $7C37
	ASL A
	ORA a:Temp_00
	STA a:Temp_00
	LDA $7C38
	ORA a:Temp_00
	STA a:Temp_00
	EOR $0786
	AND #$07
	TAY
	LDA $045F
	CLC
	ADC dat_42_BD15,Y
	STA $045F
	LDA $7C1B
	ADC #$00
	STA $7C1B
	RTS
dat_42_BD15:
	.byte $00, $01, $01, $02, $01, $02, $02, $03
sub_42_BD1D:
	LDA World_Current
	JSR JumpTable_Dispatch
dat_42_BD23:
	.word sub_42_BD4C
	.word loc_42_BD5E
	.word loc_42_BD6F
	.word loc_42_BD5F
	.word loc_42_BD5E
	.word loc_42_BD37
	.word loc_42_BD5E
	.word loc_42_BD5E
	.word $0000
	.word loc_42_BD5E
loc_42_BD37:
	LDY #$07
	LDA #$00
loc_42_BD3B:
	LDA #$38
	STA $06BC,Y
	DEY
	DEY
	BPL loc_42_BD3B
	JSR sub_42_BD4C
	LDA #$05
	STA $7F,X
	RTS
sub_42_BD4C:
	LDA #$FF
	STA $7B4C
	STA $7B4D
	STA $7B4E
	STA $7B4F
	LDA #$03
	STA $7F,X
loc_42_BD5E:
	RTS
loc_42_BD5F:
	JSR sub_42_BD4C
	LDA #$09
	STA $7F,X
	LDA #$7F
	STA $0677,X
	STA $0510,X
	RTS
loc_42_BD6F:
	LDA #$01
	STA Objects_XHi,X
	LDA #$D0
	STA Objects_X,X
	RTS
sub_42_BD78:
	LDA World_Current
	JSR JumpTable_Dispatch
dat_42_BD7E:
	.word loc_42_BEB1
	.word loc_42_BFA9
	.word loc_42_BF8B
	.word loc_42_BDB6
	.word loc_42_BFA9
	.word loc_42_BFC1
	.word loc_42_BFA9
	.word loc_42_BFA9
	.word $0000
	.word loc_42_BF90
dat_42_BD92:
	.byte $E7, $E9, $95, $71, $D7, $D9, $D5, $71, $DB, $DD, $D5, $71
dat_42_BD9E:
	.byte $00, $00, $00, $04, $00, $08, $00, $00
dat_42_BDA6:
	.byte $00, $00, $00, $40, $00, $40, $00, $00
dat_42_BDAE:
	.byte $01, $01, $01, $02, $01, $01, $01, $01
loc_42_BDB6:
	JSR sub_42_BEB6
	LDA #$FD
	STA CHRBank_Regs+5
	LDA $044B,X
	BEQ loc_42_BDF1
	LDA #$00
	STA $044B,X
	JSR sub_42_B154
	LDA #$02
	STA Objects_State,X
	LDA #$81
	STA Player_YVel
	STA $D8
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
	STA $9A,X
	LDA #$08
	STA $04F3
loc_42_BDF1:
	LDA $0510,X
	BNE loc_42_BDF9
	JSR sub_42_BE2E
loc_42_BDF9:
	LDA $9A,X
	BEQ loc_42_BE27
	DEC $9A,X
	LDA $9A,X
	ASL A
	ASL A
	ASL A
	ASL A
	STA $0521
	LDA #$00
	STA $0520
	LDY #$40
	LDA $9A,X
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
	STA $055A
loc_42_BE27:
	RTS
dat_42_BE28:
	.byte $08, $E8
dat_42_BE2A:
	.byte $40, $00
dat_42_BE2C:
	.byte $08, $F8
sub_42_BE2E:
	LDA $077C
	AND #$01
	STA $066F,X
	TAY
	JSR sub_00_C448
	LDA #$10
	STA $04F1
	LDA #$2B
	STA Objects_ID,X
	LDA dat_42_BE28,Y
	STA Objects_X,X
	LDA #$00
	STA Objects_XHi,X
	LDA $077D
	AND #$01
	TAY
	LDA dat_42_BE2A,Y
	STA $065F,X
	LDA #$22
	STA $0460,X
	LDA #$0C
	STA Objects_Y,X
	LDA #$00
	STA Objects_YHi,X
	LDA #$02
	STA Objects_State,X
	LDA dat_42_BE2C,Y
	STA Objects_XVel,X
	LDX $CD
	LDA $0677,X
	CMP #$40
	BCC loc_42_BE7F
	SEC
	SBC #$10
	STA $0677,X
loc_42_BE7F:
	STA $0510,X
	RTS
sub_42_BE83:
	LDY $056D
	BEQ loc_42_BE8F
	DEY
	TXA
	CMP $076A,Y
	BEQ loc_42_BEAD
loc_42_BE8F:
	LDA $0518,X
	CMP #$FF
	BEQ loc_42_BEAD
	LDA Objects_ID,X
	CMP #$8D
	BNE loc_42_BEA2
	LDA $076A,X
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
loc_42_BEB1:
	LDA #$FD
	STA CHRBank_Regs+4
sub_42_BEB6:
	LDA $7F,X
	BEQ loc_42_BF12
	LDY #$03
loc_42_BEBC:
	LDX $7B4C,Y
	BMI loc_42_BECF
	TYA
	PHA
	JSR sub_42_BE83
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
	JSR sub_42_BE83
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
	LDY $CD
	LDA a:$007F,Y
	SEC
	SBC #$01
	STA a:$007F,Y
	BNE loc_42_BF0D
	LDX $CD
	LDA #$01
	STA $044B,X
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
	JSR sub_42_BF6E
loc_42_BF15:
	LDY World_Current
	LDA dat_42_BDA6,Y
	STA Temp_02
	LDA dat_42_BDAE,Y
	STA Temp_03
	LDX $CD
	LDA $7F,X
	STA Temp_01
	LDY $0585,X
	LDX #$00
	LDX World_Current
	LDA dat_42_BD9E,X
	TAX
	LDA #$70
	STA Temp_00
loc_42_BF38:
	LDA #$08
	STA Sprite_RAM,Y
	LDA dat_42_BD92,X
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
	LDX $CD
	RTS
sub_42_BF6E:
	LDA $0508,X
	BEQ loc_42_BF85
	CMP #$01
	BNE loc_42_BF84
	JSR sub_00_D65E
	LDA #$52
	STA Objects_ID,X
	LDA #$01
	STA Objects_State,X
loc_42_BF84:
	RTS
loc_42_BF85:
	LDA #$80
	STA $0508,X
	RTS
loc_42_BF8B:
	LDA #$04
	STA $0540
loc_42_BF90:
	LDY #$04
loc_42_BF92:
	LDA Objects_ID,Y
	CMP #$F3
	BNE loc_42_BFA6
	LDA a:$009A,Y
	BNE loc_42_BFA6
	LDA $077C,Y
	AND #$3F
	STA $0508,Y
loc_42_BFA6:
	DEY
	BPL loc_42_BF92
loc_42_BFA9:
	LDY #$04
loc_42_BFAB:
	CPY $CD
	BEQ loc_42_BFB6
	LDA Objects_State,Y
	CMP #$02
	BEQ loc_42_BF84
loc_42_BFB6:
	DEY
	BPL loc_42_BFAB
	LDA #$00
	STA $0540
	JMP sub_42_BF6E
loc_42_BFC1:
	JSR sub_42_BEB6
	LDA #$FD
	STA CHRBank_Regs+5
	LDA $044B,X
	BEQ loc_42_BFE5
	LDA #$00
	STA $044B,X
	JSR sub_42_B154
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
