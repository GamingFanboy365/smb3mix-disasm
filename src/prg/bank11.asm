; Bank 11 ($0B), mapped at $A000-$BFFF
; ROM file offset $16010

.segment "PRG11"

Blocks_B11:
	.byte $00, $01, $02, $03, $04, $05, $06, $07
dat_11_A008:
	.byte $02, $04, $03, $FF, $03, $04, $03, $05
dat_11_A010:
	.byte $74
dat_11_A011:
	.byte $A0, $7D, $A0, $86, $A0, $8F, $A0, $98, $A0, $A1, $A0, $AA, $A0, $B3, $A0, $00
	.byte $00, $BC, $A0
dat_11_A024:
	.byte $C5
dat_11_A025:
	.byte $A0, $CE, $A0, $D7, $A0, $E0, $A0, $E9, $A0, $F2, $A0, $FB, $A0, $04, $A1, $00
	.byte $00, $0D, $A1
dat_11_A038:
	.byte $16
dat_11_A039:
	.byte $A1, $1F, $A1, $28, $A1, $31, $A1, $3A, $A1, $43, $A1, $4C, $A1, $55, $A1, $00
	.byte $00, $5E, $A1
dat_11_A04C:
	.byte $67
dat_11_A04D:
	.byte $A1, $70, $A1, $79, $A1, $82, $A1, $8B, $A1, $94, $A1, $9D, $A1, $A6, $A1, $00
	.byte $00, $AF, $A1
dat_11_A060:
	.byte $B8
dat_11_A061:
	.byte $A1, $C1, $A1, $CA, $A1, $D3, $A1, $DC, $A1, $E5, $A1, $EE, $A1, $F7, $A1, $00
	.byte $00, $00, $A2, $60, $40, $80, $80, $80, $40, $60, $00, $F0, $60, $80, $80, $80
	.byte $60, $60, $00, $00, $00, $A0, $80, $60, $50, $40, $60, $70, $80, $60, $40, $60
	.byte $80, $80, $60, $80, $40, $00, $00, $60, $40, $40, $A0, $20, $40, $80, $00, $00
	.byte $40, $60, $80, $20, $60, $60, $00, $00, $00, $30, $50, $50, $50, $50, $70, $70
	.byte $90, $50, $50, $70, $50, $70, $00, $00, $00, $00, $00, $80, $60, $00, $00, $00
	.byte $00, $00, $00, $F0, $01, $00, $00, $01, $00, $00, $01, $00, $00, $00, $00, $00
	.byte $01, $00, $01, $00, $00, $00, $00, $00, $00, $00, $00, $01, $01, $00, $01, $00
	.byte $00, $00, $00, $00, $01, $01, $00, $00, $00, $00, $01, $01, $01, $00, $01, $00
	.byte $00, $00, $00, $00, $01, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00
	.byte $01, $01, $01, $00, $00, $00, $00, $00, $00, $00, $00, $00, $01, $00, $00, $00
	.byte $00, $00, $00, $00, $00, $00, $40, $60, $60, $E0, $A0, $40, $00, $00, $40, $80
	.byte $C0, $00, $A0, $40, $00, $00, $00, $40, $60, $A0, $20, $80, $20, $10, $80, $70
	.byte $40, $60, $E0, $C0, $80, $00, $60, $00, $00, $40, $C0, $00, $00, $20, $60, $00
	.byte $00, $00, $40, $80, $C0, $00, $E0, $40, $00, $00, $00, $40, $C0, $E0, $A0, $20
	.byte $E0, $C0, $A0, $80, $80, $C0, $40, $80, $00, $00, $00, $00, $00, $60, $C0, $00
	.byte $00, $00, $00, $00, $00, $00, $03, $04, $04, $04, $03, $05, $05, $00, $00, $04
	.byte $03, $03, $04, $06, $06, $00, $00, $00, $03, $04, $01, $01, $03, $03, $01, $04
	.byte $01, $04, $04, $03, $03, $07, $07, $07, $00, $00, $04, $03, $04, $03, $03, $08
	.byte $08, $00, $00, $04, $03, $04, $03, $09, $09, $00, $00, $00, $02, $02, $02, $04
	.byte $04, $03, $03, $03, $02, $03, $03, $03, $04, $00, $00, $00, $00, $00, $0B, $0B
	.byte $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $02, $07, $00, $00
	.byte $00, $00, $00, $00, $02, $07, $00, $00, $00, $00, $00, $05, $09, $00, $00, $00
	.byte $00, $00, $00, $00, $07, $09, $03, $03, $07, $00, $00, $00, $00, $0B, $07, $09
	.byte $04, $05, $00, $00, $00, $00, $00, $0D, $02, $04
	.res 16, $00
	.byte $06, $00, $00, $00, $00, $06, $06, $00, $00, $00, $00, $00, $00, $00, $03, $04
	.byte $05, $01, $03, $05, $01, $01, $00, $00, $00, $00, $00, $00, $00, $00
sub_11_A219:
	LDA World_Current
	ASL A
	TAX
	LDA dat_11_A010,X
	STA $0A
	LDA dat_11_A011,X
	STA $0B
	LDA dat_11_A024,X
	STA $0C
	LDA dat_11_A025,X
	STA $0D
	LDA dat_11_A038,X
	STA $0E
	LDA dat_11_A039,X
	STA $0F
	LDA dat_11_A04C,X
	STA $08
	LDA dat_11_A04D,X
	STA $09
	LDA dat_11_A060,X
	STA $06
	LDA dat_11_A061,X
	STA $07
	LDY #$08
	LDX World_Current
loc_11_A255:
	LDA ($0A),Y
	STA $059B,Y
	LDA ($0C),Y
	STA $05AD,Y
	LDA ($0E),Y
	STA $05A4,Y
	LDA ($08),Y
	STA $05B6,Y
	LDA ($06),Y
	STA $05BF,Y
	CPY #$08
	BCS loc_11_A281
	LDA $05B6,Y
	CMP #$02
	BEQ loc_11_A2A5
	LDA $7DCE,X
	AND dat_62_83E4,Y
	BNE loc_11_A2A0
loc_11_A281:
	LDA $7957
	BEQ loc_11_A2A5
	LDA $05B6,Y
	CMP #$0B
	BEQ loc_11_A2A5
	SEC
	SBC #$03
	CMP #$02
	BCS loc_11_A29B
	LDA $7DD8
	BEQ loc_11_A2A0
	BNE loc_11_A2A5
loc_11_A29B:
	LDA $7DD8
	BEQ loc_11_A2A5
loc_11_A2A0:
	LDA #$00
	STA $05B6,Y
loc_11_A2A5:
	DEY
	BPL loc_11_A255
	RTS
sub_11_A2A9:
	JSR sub_11_A329
	LDX World_Current
	LDA dat_11_A008,X
	STA $7CF1
	LDA $7974
	BNE loc_11_A2C7
	LDY World_Current
	LDX Player_Current
	JSR sub_11_A2E0
	LDX #$FF
	BNE loc_11_A2D4
loc_11_A2C7:
	LDY World_Current
	LDX $072C
	DEX
loc_11_A2CE:
	JSR sub_11_A2E0
	DEX
	BPL loc_11_A2CE
loc_11_A2D4:
	STX $0478
	LDA #$00
	STA $7976
	STA $7977
	RTS
sub_11_A2E0:
	LDA dat_62_8342,Y
	STA $797B,X
	STA $7983,X
	LDA #$20
	STA $797F,X
	STA $7987,X
	LDA #$01
	STA $7998,X
	LDA #$00
	STA $797D,X
	STA $7985,X
	STA $7989,X
	STA $798B,X
	STA $798D,X
	STA $798F,X
	STA $0722,X
	STA $0724,X
	RTS
dat_11_A311:
	.byte $00, $03, $06, $09, $0C, $0F, $12, $15
dat_11_A319:
	.byte $00, $01, $02, $00, $01, $02, $00, $01, $02, $00, $01, $02, $00, $01, $02, $00
sub_11_A329:
	LDY World_Current
	LDA $077C
	AND #$0F
	TAX
	LDA dat_11_A319,X
	CLC
	ADC dat_11_A311,Y
	STA $073F
	RTS
	.byte $00, $F0, $02, $FE, $F0, $00, $50, $70, $70, $70, $70, $70, $90, $90, $90, $00
	.byte $00, $00, $00, $00, $00, $00, $00, $00, $40, $40, $40, $40, $40, $40, $80, $80
	.byte $80
sub_11_A35E:
	LDA #$00
	STA $0597
	LDA $8B
	AND #$7F
	JSR JumpTable_Dispatch
dat_11_A36A:
	.byte $00, $00, $80, $A3, $A3, $A3, $B6, $A3, $EC, $A3, $12, $A4, $75, $AC, $75, $AC
	.byte $75, $AC, $75, $AC, $AC, $AC
loc_11_A380:
	LDA #$37
	STA FarCall_Target
	LDA #$CC
	STA FarCall_Target+1
	LDA #$1E
	JSR FarCall_MapC000
	RTS
sub_11_A38E:
	LDA $89
	BNE loc_11_A396
	LDA #$20
	STA $89
loc_11_A396:
	LDY #$18
	DEC $89
	AND #$04
	BEQ loc_11_A3A0
	.byte $A0, $19
loc_11_A3A0:
	STY $16
	RTS
loc_11_A3A3:
	LDX Player_Current
	LDA Player_XHi,X
	SEC
	SBC #$04
	STA Player_XHi,X
	CMP #$F0
	BCC loc_11_A3B3
	INC $8B
loc_11_A3B3:
	JMP sub_10_CE86
	.byte $AD, $29, $07, $8D, $DB, $03, $A0, $08, $A9, $00, $99, $B6, $05, $88, $10, $FA
	.byte $A9, $08, $8D, $29, $07, $A9, $00, $9D, $22, $07, $9D, $24, $07, $E6, $8B
	JMP sub_10_CE86
	.byte $60, $40, $20, $40, $60, $80, $A0, $80, $00, $60, $40, $60, $80, $A0, $C0, $A0
	.byte $80, $60, $00, $80, $AC, $DB, $03, $AE, $26, $07, $B9, $E2, $A3, $95, $79, $A9
	.byte $00, $95, $77, $A9, $09, $8D, $F5, $04, $A2, $91, $8E, $1D, $07, $A2, $08, $A9
	.byte $00, $9D, $B6, $05, $CA, $10, $FA, $E6, $8B, $60, $A9, $00, $8D, $13, $07, $AC
	.byte $DB, $03, $AE, $26, $07, $B5, $75, $18, $69, $04, $95, $75, $D9, $D8, $A3, $D0
	.byte $12, $A9, $00, $85, $8C, $A5, $8B, $10, $04, $E6, $8B, $D0, $06, $A9, $00, $85
	.byte $89, $85, $8B
	JMP sub_10_CE86
	.byte $AD, $2E, $07
	JSR JumpTable_Dispatch
dat_11_A444:
	.word loc_11_A44A
	.word loc_11_A465
	.word loc_11_A477
loc_11_A44A:
	LDX Player_Current
	LDA Player_XHi,X
	STA $797A
	CLC
	ADC #$10
	STA $86
	LDA $77,X
	STA Player_YHi
	LDA $79,X
	STA $88
	INC $072E
	JMP sub_10_CE86
loc_11_A465:
	JSR sub_11_A38E
	LDA $89
	BNE loc_11_A474
	INC $072E
	LDA #$02
	STA $04F2
loc_11_A474:
	JMP sub_10_CE86
loc_11_A477:
	LDA #$01
	STA $00
	JSR sub_11_A4B5
	LDA $89
	CMP #$20
	BNE loc_11_A498
	LDA #$10
	STA $072B
	LDX Player_Current
	LDA #$00
	STA $073C,X
	STA $072A
	STA $072E
	RTS
loc_11_A498:
	JSR sub_10_CE86
	LDX Player_Current
	LDA Player_XHi,X
	CLC
	ADC #$10
	STA $00
	LDA $79,X
	SEC
	SBC Scroll_X
	STA $01
	LDA #$00
	STA $02
	JMP loc_11_A4E3
dat_11_A4B3:
	.byte $FF, $01
sub_11_A4B5:
	LDA $15
	AND #$01
	BNE loc_11_A4DC
	LDA $89
	AND #$10
	LSR A
	LSR A
	LSR A
	LSR A
	TAY
	LDX Player_Current
	LDA $86
	CLC
	ADC dat_11_A4B3,Y
	STA $86
	INC $89
	LDA $89
	AND #$10
	BEQ loc_11_A4DC
	LDA $86
	STA $797A
loc_11_A4DC:
	RTS
dat_11_A4DD:
	.byte $01, $03
dat_11_A4DF:
	.byte $15, $FF
dat_11_A4E1:
	.byte $19, $FF
loc_11_A4E3:
	LDX #$07
loc_11_A4E5:
	TXA
	ASL A
	ASL A
	TAY
	LDA $00
	STA $0200,Y
	LDA #$27
	STA $0201,Y
	LDA #$23
	STA $0202,Y
	LDA #$00
	STA $0203,Y
	DEX
	BPL loc_11_A4E5
	LDX $02
	LDA $86
	STA $0260
	STA $0264
	LDA $02
	BEQ loc_11_A524
	LDA $797A
	CMP #$F8
	BNE loc_11_A54B
	STA $0284
	STA $0288
	STA $028C
	STA $0290
	JMP loc_11_A54B
loc_11_A524:
	LDA $89
	AND #$10
	BEQ loc_11_A54B
	LDA $797A
	STA $028C
	STA $0290
	SEC
	SBC #$10
	STA $0284
	STA $0288
	LDA $0285
	CMP #$27
	BNE loc_11_A54B
	LDA #$F8
	STA $0284
	STA $0288
loc_11_A54B:
	LDA dat_11_A4DD,X
	STA $0262
	STA $0266
	LDA $01
	STA $0263
	CLC
	ADC #$08
	STA $0267
	LDY dat_11_A4DF,X
	LDA $89
	AND #$10
	BEQ loc_11_A56B
	LDY dat_11_A4E1,X
loc_11_A56B:
	STY $0261
	INY
	INY
	STY $0265
	LDA $8A
	BEQ loc_11_A58A
	STY $0261
	DEY
	DEY
	STY $0265
	LDA $0262
	ORA #$40
	STA $0262
	STA $0266
loc_11_A58A:
	LDA $86
	STA $0200
	STA $0204
	LDA #$01
	STA $0201
	LDA #$0B
	STA $0205
	LDA #$01
	STA $0202
	STA $0206
	STA $0207
	LDA #$08
	STA $0203
	LDA $01
	AND #$80
	BEQ loc_11_A5BC
	LDA #$F0
	STA $0203
	LDA #$F8
	STA $0207
loc_11_A5BC:
	RTS
	.byte $AE, $26, $07, $A5, $C5, $D0, $59, $AC, $29, $07, $B5, $75, $38, $F9, $42, $83
	.byte $85, $8E, $B5, $79, $38, $E9, $20, $85, $92, $A9, $00, $85, $98, $85, $93, $85
	.byte $8F, $B5, $79, $C9, $20, $B0, $0C, $A9, $01, $85, $98, $A9, $FF, $45, $92, $A8
	.byte $C8, $84, $92, $AC, $29, $07, $B5, $75, $D9, $42, $83, $B0, $0E, $A9, $FF, $45
	.byte $8E, $A8, $C8, $84, $8E, $A5, $98, $09, $02, $85, $98, $A0, $04, $18, $46, $8E
	.byte $66, $8F, $18, $46, $92, $66, $93, $88, $10, $F3, $A9, $20, $85, $97, $E6, $C5
	.byte $A9, $80, $8D, $F3, $04, $A5, $98, $29, $01, $F0, $16, $A5, $94, $18, $65, $93
	.byte $85, $94, $B5, $79, $65, $92, $95, $79, $B5, $77, $69, $00, $95, $77, $4C, $51
	.byte $A6, $A5, $94, $38, $E5, $93, $85, $94, $B5, $79, $E5, $92, $95, $79, $B5, $77
	.byte $E9, $00, $95, $77, $A5, $98, $29, $02, $F0, $10, $A5, $90, $18, $65, $8F, $85
	.byte $90, $B5, $75, $65, $8E, $95, $75, $4C, $74, $A6, $A5, $90, $38, $E5, $8F, $85
	.byte $90, $B5, $75, $E5, $8E, $95, $75, $C6, $97, $D0, $24, $A9, $08, $8D, $2A, $07
	.byte $AE, $26, $07, $A9, $00, $85, $C5, $9D, $8C, $00, $9D, $8B, $79, $9D, $8D, $79
	.byte $B5, $75, $9D, $83, $79, $B5, $77, $9D, $85, $79, $B5, $79, $9D, $87, $79
	JMP sub_10_CE86
	.byte $AE, $26, $07, $B5, $79, $38, $E9, $02, $95, $79, $B5, $77, $E9, $00, $95, $77
	.byte $B5, $79, $38, $E5, $FD, $D0, $0E, $A9, $00, $9D, $22, $07, $9D, $24, $07, $9D
	.byte $7D, $79, $EE, $2A, $07, $A9, $80, $8D, $F3, $04, $20, $CF, $A6
	JMP sub_10_CE86
	.byte $AE, $26, $07, $B5, $75, $8D, $00, $02, $8D, $04, $02, $A9, $01, $8D, $01, $02
	.byte $A9, $0B, $8D, $05, $02, $A9, $00, $8D, $02, $02, $8D, $06, $02, $8D, $07, $02
	.byte $A9, $08, $8D, $03, $02, $B5, $79, $38, $E5, $FD, $29, $80, $F0, $0A, $A9, $F0
	.byte $8D, $03, $02, $A9, $F8, $8D, $07, $02, $60, $AE, $26, $07, $A9, $F0, $95, $79
	.byte $AC, $29, $07, $B9, $42, $83, $95, $75, $EE, $2A, $07, $4C, $C4, $A6, $AE, $26
	.byte $07, $B5, $79, $38, $E9, $02, $95, $79, $C9, $20, $D0, $03, $4C, $78, $A6, $A9
	.byte $80, $8D, $F3, $04, $4C, $C4, $A6, $AE, $26, $07, $A5, $C5, $F0, $03, $4C, $FC
	.byte $A7, $A0, $08, $B9, $B6, $05, $D0, $06, $88, $10, $F8, $4C, $65, $A7, $B5, $75
	.byte $D9, $9B, $05, $D0, $F3, $B5, $77, $D9, $AD, $05, $D0, $EC, $B5, $79, $D9, $A4
	.byte $05, $D0, $E5, $4C, $47, $A7, $BD, $83, $79, $38, $F5, $75, $85, $8E, $BD, $85
	.byte $79, $D5, $77, $F0, $04, $B0, $09, $90, $1B, $BD, $87, $79, $D5, $79, $90, $14
	.byte $BD, $87, $79, $38, $F5, $79, $85, $93, $BD, $85, $79, $F5, $77, $85, $92, $A0
	.byte $00, $4C, $A4, $A7, $B5, $79, $38, $FD, $87, $79, $85, $93, $B5, $77, $FD, $85
	.byte $79, $85, $92, $A0, $01, $84, $98, $A9, $00, $85, $94, $85, $8F, $BD, $83, $79
	.byte $D5, $75, $B0, $0E, $A9, $FF, $45, $8E, $A8, $C8, $84, $8E, $A5, $98, $09, $02
	.byte $85, $98, $A5, $92, $D0, $1A, $B5, $79, $38, $E5, $FD, $A8, $A5, $98, $29, $01
	.byte $D0, $08, $98, $18, $65, $93, $90, $0E, $B0, $06, $98, $38, $E5, $93, $B0, $06
	.byte $EE, $2B, $07, $4C, $91, $A8, $A0, $04, $18, $46, $8E, $66, $8F, $18, $46, $92
	.byte $66, $93, $66, $94, $88, $10, $F1, $A9, $20, $85, $97, $E6, $C5, $A5, $97, $F0
	.byte $59, $A9, $80, $8D, $F3, $04, $A5, $98, $29, $01, $D0, $16, $A5, $95, $18, $65
	.byte $94, $85, $95, $B5, $79, $65, $93, $95, $79, $B5, $77, $65, $92, $95, $77, $4C
	.byte $34, $A8, $A5, $95, $38, $E5, $94, $85, $95, $B5, $79, $E5, $93, $95, $79, $B5
	.byte $77, $E5, $92, $95, $77, $A5, $98, $29, $02, $D0, $10, $A5, $90, $18, $65, $8F
	.byte $85, $90, $B5, $75, $65, $8E, $95, $75, $4C, $57, $A8, $A5, $90, $38, $E5, $8F
	.byte $85, $90, $B5, $75, $E5, $8E, $95, $75, $C6, $97
	JSR sub_10_CE86
	LDA $97
	ORA $053D
	ORA $0710
	BNE loc_11_A890
	LDA #$0B
	STA $072B
	LDX Player_Current
	LDA Player_XHi,X
	STA $797B,X
	LDA $77,X
	STA $797D,X
	LDA $79,X
	STA $797F,X
	LDA $798B,X
	STA $0722,X
	LDA $798D,X
	STA $0724,X
	LDA #$00
	STA $C5
	STA $073C,X
loc_11_A890:
	RTS
	.byte $AE, $26, $07, $A5, $98, $29, $01, $F0, $17, $B5, $79, $38, $E9, $02, $95, $79
	.byte $B5, $77, $E9, $00, $95, $77, $B5, $79, $38, $E5, $FD, $F0, $19, $4C, $D6, $A8
	.byte $B5, $79, $18, $69, $02, $95, $79, $B5, $77, $69, $00, $95, $77, $B5, $79, $38
	.byte $E5, $FD, $C9, $F0, $D0, $0F, $BD, $8B, $79, $9D, $22, $07, $BD, $8D, $79, $9D
	.byte $24, $07, $EE, $2B, $07, $A9, $80, $8D, $F3, $04, $20, $CF, $A6
	JMP sub_10_CE86
	.byte $AE, $26, $07, $BD, $83, $79, $95, $75, $BD, $85, $79, $95, $77, $A5, $98, $29
	.byte $01, $F0, $1A, $A0, $F0, $A5, $FD, $F0, $0F, $BD, $87, $79, $18, $65, $FD, $BD
	.byte $85, $79, $69, $00, $95, $77, $A0, $70, $94, $79, $4C, $23, $A9, $A5, $FD, $F0
	.byte $0D, $BD, $87, $79, $38, $E5, $FD, $BD, $85, $79, $E9, $00, $95, $77, $A5, $FD
	.byte $95, $79, $A9, $80, $8D, $F3, $04, $EE, $2B, $07, $4C, $D6, $A8, $AE, $26, $07
	.byte $A5, $98, $29, $01, $F0, $17, $B5, $79, $38, $E9, $02, $95, $79, $B5, $77, $E9
	.byte $00, $95, $77, $B5, $79, $DD, $87, $79, $F0, $17, $4C, $7D, $A9, $B5, $79, $18
	.byte $69, $02, $95, $79, $B5, $77, $69, $00, $95, $77, $B5, $79, $DD, $87, $79, $D0
	.byte $1B, $A9, $0B, $8D, $2B, $07, $B5, $75, $9D, $7B, $79, $B5, $77, $9D, $7D, $79
	.byte $B5, $79, $9D, $7F, $79, $A9, $00, $85, $C5, $9D, $3C, $07, $4C, $D6, $A8
dat_11_A980:
	.byte $2B
dat_11_A981:
	.byte $3D, $2B, $39, $2B, $35, $2B, $31, $2D, $2F, $2D, $2F, $25, $25, $27, $27, $25
	.byte $25
dat_11_A992:
	.byte $50, $E6, $BD, $E0
dat_11_A996:
	.byte $50, $E0, $BC, $5F
dat_11_A99A:
	.byte $67, $EB, $6A, $65, $50, $5F, $5E, $E6, $69, $EC
dat_11_A9A4:
	.byte $60, $EE, $5A, $63, $41, $41, $5D, $E8, $59, $ED
loc_11_A9AE:
	LDA $7978
	BEQ loc_11_A9B8
	INC $7973
	BNE loc_11_A9F3
loc_11_A9B8:
	JSR sub_10_D174
	LDX #$03
loc_11_A9BD:
	CMP dat_11_A996,X
	BEQ loc_11_A9C8
	DEX
	BPL loc_11_A9BD
	JMP loc_11_A9CB
loc_11_A9C8:
	INC $7973
loc_11_A9CB:
	JSR sub_10_D174
	AND #$C0
	CLC
	ROL A
	ROL A
	ROL A
	TAY
	LDX #$03
	LDA $E5
loc_11_A9D9:
	CMP dat_11_A992,X
	BEQ loc_11_A9E6
	DEX
	BPL loc_11_A9D9
	CMP $7CE7,Y
	BCC loc_11_A9F3
loc_11_A9E6:
	LDA $20
	BEQ loc_11_A9F6
	LDA $15
	AND #$03
	BEQ loc_11_AA02
loc_11_A9F0:
	JMP loc_11_AA83
loc_11_A9F3:
	JMP loc_11_AAC9
loc_11_A9F6:
	LDA #$07
	STA $20
	LDA #$08
	STA $04F6
	JMP loc_11_A9F0
loc_11_AA02:
	INC $20
	LDA $20
	CMP #$07
	BEQ loc_11_AA12
	CMP #$0A
	BNE loc_11_A9F0
	LDA #$00
	STA $20
loc_11_AA12:
	LDX Player_Current
	LDA $77,X
	ASL A
	TAY
	LDA dat_62_8000,Y
	CLC
	ADC #$F0
	STA $63
	LDA dat_62_8001,Y
	ADC #$00
	STA $64
	LDA $79,X
	LSR A
	LSR A
	LSR A
	LSR A
	ORA Player_XHi,X
	TAY
	LDA ($63),Y
	PHA
	AND #$C0
	LSR A
	LSR A
	LSR A
	LSR A
	LSR A
	TAX
	LDA Player_Current
	BEQ loc_11_AA42
	INX
loc_11_AA42:
	PLA
	PHA
	AND #$F0
	CMP #$20
	BCS loc_11_AA4F
	PLA
	ORA #$10
	BNE loc_11_AA5F
loc_11_AA4F:
	PLA
	LDX #$09
loc_11_AA52:
	CMP dat_11_A99A,X
	BNE loc_11_AA5C
	LDA dat_11_A9A4,X
	BNE loc_11_AA5F
loc_11_AA5C:
	DEX
	BPL loc_11_AA52
loc_11_AA5F:
	STA ($63),Y
	STA $E5
	TYA
	PHA
	JSR sub_11_B4D8
	LDA $0786
	AND #$30
	STA $7C1B
	LDY Player_Current
	LDX $79,Y
	LDA a:Player_XHi,Y
	JSR sub_11_AB48
	PLA
	TAY
	JSR sub_10_D5B7
	JMP loc_11_AAC9
loc_11_AA83:
	LDX Player_Current
	LDA Player_XHi,X
	STA $00
	LDA $79,X
	STA $01
	LDY $20
	CPY #$07
	BCC loc_11_AAC3
	LDA $00
	STA $0260
	STA $0264
	DEY
	TYA
	ASL A
	TAY
	LDA dat_11_A980,Y
	STA $0261
	STA $0265
	LDA #$03
	STA $0262
	LDA #$43
	STA $0266
	LDA $01
	SEC
	SBC Scroll_X
	STA $0263
	ORA #$08
	STA $0267
loc_11_AAC0:
	JMP loc_11_AB37
loc_11_AAC3:
	JSR sub_11_AB92
	JMP loc_11_AB45
loc_11_AAC9:
	LDA $7978
	BNE loc_11_AAC0
	LDY #$08
	LDX Player_Current
loc_11_AAD3:
	LDA $05B6,Y
	BEQ loc_11_AAF1
	LDA $059B,Y
	STA $00
	CMP Player_XHi,X
	BNE loc_11_AAF1
	LDA $05AD,Y
	CMP $77,X
	BNE loc_11_AAF1
	LDA $05A4,Y
	STA $01
	CMP $79,X
	BEQ loc_11_AAF7
loc_11_AAF1:
	DEY
	BPL loc_11_AAD3
	JMP loc_11_AB37
loc_11_AAF7:
	STY $D7
	LDA $20
	BNE loc_11_AB02
	LDA #$80
	STA $04F2
loc_11_AB02:
	LDA $15
	AND #$03
	BNE loc_11_AAC3
	INC $20
	LDA $20
	CMP #$08
	BNE loc_11_AAC3
	CPY #$08
	BCS loc_11_AB2E
	LDX World_Current
	LDA $7DCE,X
	ORA dat_62_83E4,Y
	STA $7DCE,X
	LDA $05B6,Y
	CMP #$03
	BEQ loc_11_AB2B
	CMP #$04
	BNE loc_11_AB2E
loc_11_AB2B:
	INC $045F
loc_11_AB2E:
	LDA #$00
	STA $05B6,Y
	STA $20
	STA $D7
loc_11_AB37:
	LDA $20
	BNE loc_11_AB45
	LDA #$00
	STA $7978
	LDA #$08
	STA $072B
loc_11_AB45:
	JMP sub_11_AFBE
sub_11_AB48:
	JSR sub_62_949D
	LDX $0300
	LDA $0E
	STA $0301,X
	STA $0306,X
	LDA $0F
	STA $0302,X
	CLC
	ADC #$20
	STA $0307,X
	LDA #$02
	STA $0303,X
	STA $0308,X
	JSR sub_10_D578
	LDX $0300
	LDA $00
	STA $0304,X
	LDA $01
	STA $0309,X
	LDA $02
	STA $0305,X
	LDA $03
	STA $030A,X
	LDA #$00
	STA $030B,X
	LDA $0300
	CLC
	ADC #$0A
	STA $0300
	RTS
sub_11_AB92:
	LDA $00
	SEC
	SBC #$08
	STA $0260
	STA $0264
	STA $0268
	STA $026C
	CLC
	ADC #$10
	STA $0270
	STA $0274
	STA $0278
	STA $027C
	LDY #$00
	LDA $01
	SEC
	SBC Scroll_X
	SEC
	SBC #$08
loc_11_ABBC:
	STA $0263,Y
	STA $0273,Y
	CLC
	ADC #$08
	INY
	INY
	INY
	INY
	CPY #$10
	BNE loc_11_ABBC
	LDA #$03
	STA $0262
	STA $0266
	LDA #$43
	STA $026A
	STA $026E
	LDA #$83
	STA $0272
	STA $0276
	LDA #$C3
	STA $027A
	STA $027E
	LDX $20
	DEX
	TXA
	ASL A
	TAX
	BPL loc_11_ABF9
	LDX #$00
	BEQ loc_11_ABFF
loc_11_ABF9:
	CPX #$0C
	BCC loc_11_ABFF
	LDX #$0A
loc_11_ABFF:
	LDA dat_11_A980,X
	STA $0261
	STA $026D
	STA $0271
	STA $027D
	LDA dat_11_A981,X
	STA $0265
	STA $0269
	STA $0275
	STA $0279
	RTS
loc_11_AC1E:
	LDA a:$008B
	BNE loc_11_AC6F
	LDY dat_10_D4D0
	LDA $7D4E,Y
	AND #$20
	BNE loc_11_AC69
	LDA $045F
	PHA
	LDA $0460
	PHA
	LDA $7DD8
	BEQ loc_11_AC61
	LDA #$2E
	STA FarCall_Target
	LDA #$D7
	STA FarCall_Target+1
	LDA #$0C
	JSR FarCall_MapA000
	LDA $7C1B
	BEQ loc_11_AC61
	LDA $045F
	CMP $0460
	BNE loc_11_AC61
	LDA #$82
	STA a:$008B
	LDA #$04
	STA $04F2
	INC $7973
loc_11_AC61:
	PLA
	STA $0460
	PLA
	STA $045F
loc_11_AC69:
	INC $072B
	JMP sub_10_CE86
loc_11_AC6F:
	JSR sub_11_A35E
	JMP sub_10_CE86
	.byte $AD, $2B, $07, $C9, $0D, $F0, $06, $C9, $09, $F0, $02, $D0, $27, $A9, $00, $85
	.byte $20, $A9, $01, $A4, $8B, $C0, $86, $D0, $07, $A9, $08, $8D, $F3, $04, $A9, $00
	.byte $8D, $11, $07, $A5, $8B, $29, $7F, $38, $E9, $05, $8D, $41, $07, $A9, $08, $8D
	.byte $2B, $07, $E6, $8B
	JMP sub_10_CE86
	.byte $A9, $0C, $8D, $2B, $07, $AC, $D0, $D4, $B9, $4E, $7D, $09, $20, $99, $4E, $7D
	.byte $C8, $CC, $D1, $D4, $D0, $F2, $4C, $35, $A4, $A0, $02, $B9, $B6, $05, $F0, $04
	.byte $C8, $4C, $C7, $AC, $60
dat_11_ACD1:
	.byte $00, $00, $00, $00, $00, $20, $20, $20, $20, $20, $00, $20
sub_11_ACDD:
	LDA $7973
	BNE loc_11_AD12
	LDY #$08
	STY $0C
	LDA $072B
	CMP #$0B
	BNE loc_11_AD04
	LDA $0596
	BNE loc_11_AD04
loc_11_ACF2:
	LDA $05B6,Y
	BEQ loc_11_ACFE
	TAX
	LDA dat_11_ACD1,X
	STA $053C,Y
loc_11_ACFE:
	DEY
	BPL loc_11_ACF2
	INC $0596
loc_11_AD04:
	LDX $0C
	LDA $05B6,X
	BEQ loc_11_AD0E
	JSR sub_11_AD13
loc_11_AD0E:
	DEC $0C
	BPL loc_11_AD04
loc_11_AD12:
	RTS
sub_11_AD13:
	JSR sub_11_B52F
	LDY $072B
	CPY #$0B
	BNE loc_11_AD22
	LDY $053C,X
	BEQ loc_11_AD12
loc_11_AD22:
	LDA $05B6,X
	JSR JumpTable_Dispatch
dat_11_AD28:
	.word loc_11_AD12
	.word loc_11_AD12
	.word loc_11_AD12
	.word loc_11_AD12
	.word loc_11_AD12
	.word loc_11_AD8C
	.word loc_11_AD8C
	.word loc_11_AD8C
	.word loc_11_AD8C
	.word loc_11_AD8C
	.word loc_11_AD8C
	.word loc_11_AD8C
dat_11_AD40:
	.byte $00, $00, $01, $FF
dat_11_AD44:
	.byte $01, $FF, $00, $00
dat_11_AD48:
	.byte $00, $FF, $00, $00
dat_11_AD4C:
	.byte $F8, $F9, $FA, $FB, $FC, $FD, $FE, $FF, $00, $01, $02, $03, $04, $05, $06, $07
	.byte $08, $07, $06, $05, $04, $03, $02, $01, $00, $FF, $FE, $FD, $FC, $FB, $FA, $F9
dat_11_AD6C:
	.byte $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF
	.res 17, $00
	.byte $FF, $FF, $FF, $FF, $FF, $FF, $FF
loc_11_AD8C:
	LDA $072B
	CMP #$0D
	BNE loc_11_ADD5
	LDA $05B6,X
	TXA
	AND #$01
	STA $0F
	LDA $053C
	AND #$10
	LSR A
	LSR A
	LSR A
	LSR A
	STA $052D,X
	LDA $0F
	BEQ loc_11_ADB1
	EOR $052D,X
	STA $052D,X
loc_11_ADB1:
	LDA $0F
	ASL A
	ASL A
	ASL A
	ASL A
	STA $0F
	LDA $053C
	AND #$1F
	EOR $0F
	TAY
	LDA $05A4,X
	CLC
	ADC dat_11_AD4C,Y
	STA $050F,X
	LDA $051E,X
	ADC dat_11_AD6C,Y
	STA $051E,X
loc_11_ADD4:
	RTS
loc_11_ADD5:
	CMP #$0B
	BNE loc_11_ADD4
	LDA $049F
	BNE loc_11_AE4D
	LDY $0C
	LDX #$01
loc_11_ADE2:
	LDA Player_XHi,X
	CMP $0500,Y
	BNE loc_11_AE09
	LDA $77,X
	CMP $051E,Y
	BNE loc_11_AE09
	LDA $79,X
	CMP $050F,Y
	BNE loc_11_AE09
	LDA $0713
	BEQ loc_11_AE03
	LDA #$00
	STA $0713
	BEQ loc_11_AE09
loc_11_AE03:
	LDA #$00
	STA $053C,Y
	RTS
loc_11_AE09:
	DEX
	BPL loc_11_ADE2
	LDA $053C,Y
	AND #$1F
	BNE loc_11_AE1B
	LDA $077C,Y
	AND #$03
	JSR sub_11_AEE0
loc_11_AE1B:
	LDY $0C
	LDA $05B6,Y
	BEQ loc_11_AE4D
	LDA $15
	AND #$0F
	BNE loc_11_AE2D
	LDA #$10
	STA $04F3
loc_11_AE2D:
	LDX $052D,Y
	LDA $0500,Y
	CLC
	ADC dat_11_AD40,X
	STA $0500,Y
	LDA $050F,Y
	CLC
	ADC dat_11_AD44,X
	STA $050F,Y
	LDA $051E,Y
	ADC dat_11_AD48,X
	STA $051E,Y
loc_11_AE4D:
	LDX $0C
	JSR sub_11_AEA1
	DEC $053C,X
	BNE loc_11_AE87
	LDA $049F
	BNE loc_11_AE87
	LDY #$0D
loc_11_AE5E:
	CPY $0C
	BEQ loc_11_AE84
	LDA $05B6,Y
	BEQ loc_11_AE84
	LDA $053C,Y
	BNE loc_11_AE84
	LDA $0500,Y
	CMP $0500,X
	BNE loc_11_AE84
	LDA $051E,Y
	CMP $051E,X
	BNE loc_11_AE84
	LDA $050F,Y
	CMP $050F,X
	BEQ loc_11_AE88
loc_11_AE84:
	DEY
	BNE loc_11_AE5E
loc_11_AE87:
	RTS
loc_11_AE88:
	LDA #$20
	STA $053C,X
	CPY #$01
	BEQ loc_11_AE96
	LDA #$20
	STA $053C,Y
loc_11_AE96:
	RTS
	.byte $AD, $2B, $07, $C9, $0B, $D0, $F8, $4C, $4D, $AE
sub_11_AEA1:
	LDA $050F,X
	STA $05A4,X
	LDA $051E,X
	STA $05AD,X
	RTS
dat_11_AEAE:
	.byte $00, $00, $10, $F0, $00, $00, $20, $E0
dat_11_AEB6:
	.byte $10, $F0, $00, $00, $20, $E0, $00, $00
dat_11_AEBE:
	.byte $00, $FF, $00, $00, $00, $FF, $00
dat_11_AEC5:
	.byte $00, $40, $41, $00, $01, $BB, $B4, $BC, $E8, $5F, $DF, $60, $80, $81, $C0, $C1
	.byte $EE, $E5, $6A, $65, $63, $5E
dat_11_AEDB:
	.byte $5D, $50, $E0, $C9, $66
sub_11_AEE0:
	STA $00
	LDA #$04
	STA $01
loc_11_AEE6:
	LDY $0C
	DEC $00
	LDA $077C,Y
	ASL A
	BCC loc_11_AEF4
	INC $00
	INC $00
loc_11_AEF4:
	LDA $00
	AND #$03
	STA $00
	EOR $052D,Y
	CMP #$01
	BEQ loc_11_AEE6
	DEC $01
	BPL LevelGen_B11_Variable
	LDA #$00
	STA $053C,Y
	PLA
	PLA
	RTS
LevelGen_B11_Variable:
	BNE loc_11_AF16
	LDA $052D,Y
	EOR #$01
	STA $00
loc_11_AF16:
	LDX $00
	JSR sub_11_AF7E
	LDA $00
	ASL A
	TAX
	LDA dat_10_D1B6,X
	STA $0E
	LDA dat_10_D1B7,X
	STA $0F
	LDY $02
	LDA ($63),Y
	LDY #$0C
loc_11_AF2F:
	CMP ($0E),Y
	BEQ loc_11_AF38
	DEY
	BPL loc_11_AF2F
	BMI loc_11_AEE6
loc_11_AF38:
	LDY $0C
	LDA $00
	CLC
	ADC #$04
	TAX
	JSR sub_11_AF7E
	LDY $02
	LDA ($63),Y
	LDY #$16
loc_11_AF49:
	CMP dat_11_AEC5,Y
	BNE loc_11_AF51
	JMP loc_11_AEE6
loc_11_AF51:
	DEY
	BNE loc_11_AF49
	LDX $0C
	LDY #$04
loc_11_AF58:
	CMP dat_11_AEDB,Y
	BEQ loc_11_AF6D
	DEY
	BNE loc_11_AF58
	PHA
	ASL A
	ROL A
	ROL A
	AND #$03
	TAY
	PLA
	CMP $7CE7,Y
	BCC loc_11_AF78
loc_11_AF6D:
	LDA #$20
	CMP $053C,X
	BNE loc_11_AF78
	ASL A
	STA $053C,X
loc_11_AF78:
	LDA $00
	STA $052D,X
	RTS
sub_11_AF7E:
	LDA $0500,Y
	CLC
	ADC dat_11_AEAE,X
	STA $02
	LDA $050F,Y
	CLC
	ADC dat_11_AEB6,X
	STA $03
	LDA $051E,Y
	ADC dat_11_AEBE,X
	ASL A
	TAX
	LDA dat_62_8000,X
	CLC
	ADC #$F0
	STA $63
	LDA dat_62_8001,X
	ADC #$00
	STA $64
	LDA $03
	LSR A
	LSR A
	LSR A
	LSR A
	ORA $02
	STA $02
	RTS
dat_11_AFB2:
	.byte $08, $60, $10, $58, $18, $50, $20, $48, $28, $40, $30, $38
sub_11_AFBE:
	JSR sub_11_ACDD
	JSR sub_11_B612
	LDA #$0D
	STA $0C
	INC $04A1
	LDA $04A1
	CMP #$0B
	BCC loc_11_AFD7
	LDA #$00
	STA $04A1
loc_11_AFD7:
	LDA #$00
	STA $05
	LDY $0C
	BEQ loc_11_AFF1
	DEY
	TYA
	CLC
	ADC $04A1
	CMP #$0B
	BCC loc_11_AFEB
	SBC #$0B
loc_11_AFEB:
	TAX
	LDA dat_11_AFB2,X
	STA $05
loc_11_AFF1:
	LDX $0C
	LDA $0587,X
	BEQ loc_11_AFFB
	JSR sub_11_B010
loc_11_AFFB:
	DEC $0C
	BPL loc_11_AFD7
loc_11_AFFF:
	LDA $072B
	CMP #$0D
	BNE loc_11_B00F
	LDA $15
	AND #$03
	BNE loc_11_B00F
	INC $053C
loc_11_B00F:
	RTS
sub_11_B010:
	LDA $05B6,X
	BEQ loc_11_B00F
	CPX $D7
	BNE loc_11_B01E
	CPX #$00
	BEQ loc_11_B01E
	RTS
loc_11_B01E:
	LDY $05
	LDA $0500,X
	STA $0298,Y
	STA $029C,Y
	LDA $050F,X
	SEC
	SBC Scroll_X
	STA $029B,Y
	CLC
	ADC #$08
	STA $029F,Y
	LDX $0C
	LDA $05B6,X
	STA $07
	JSR JumpTable_Dispatch
dat_11_B042:
	.word loc_11_AD12
	.word loc_11_B0DA
	.word loc_11_B05A
	.word loc_11_B05A
	.word loc_11_B05A
	.word loc_11_B166
	.word loc_11_B166
	.word loc_11_B166
	.word loc_11_B166
	.word loc_11_B166
	.word loc_11_B166
	.word loc_11_B166
loc_11_B05A:
	LDX $0C
	LDA $15
	AND #$03
	BNE loc_11_B071
	INC $052D,X
	LDA $052D,X
	CMP #$03
	BCC loc_11_B071
	LDA #$00
	STA $052D,X
loc_11_B071:
	LDA $052D,X
	ASL A
	ASL A
	CLC
	ADC #$A1
	LDY $05B6,X
	CPY #$03
	BEQ loc_11_B084
	CPY #$04
	BNE loc_11_B087
loc_11_B084:
	CLC
	ADC #$10
loc_11_B087:
	LDY $05
	STA $0299,Y
	CLC
	ADC #$02
	STA $029D,Y
	LDA #$02
	LDY $05B6,X
	CPY #$03
	BNE loc_11_B09D
	LDA #$01
loc_11_B09D:
	LDY $05
	STA $029A,Y
	STA $029E,Y
	LDA Pad_PressedNow
	BPL loc_11_B0BB
	JSR sub_11_B1FF
	BCC loc_11_B0BB
	LDA $03CD
	BNE loc_11_B0BB
	LDA #$0D
	STA $072B
	JMP loc_11_B1D2
loc_11_B0BB:
	RTS
dat_11_B0BC:
	.byte $08, $0C, $11, $4C, $08, $08, $00, $00, $08, $4C, $11, $0C, $08, $08, $00, $00
	.byte $05, $08, $08, $08, $08, $08, $08, $14, $88, $54, $08, $08, $08, $08
loc_11_B0DA:
	LDX $0C
	LDA $04DF
	CMP #$0E
	BNE loc_11_B108
	LDA $15
	AND #$0F
	BNE loc_11_B0EC
	INC $052D,X
loc_11_B0EC:
	LDY $052D,X
	LDA dat_11_B0BC,Y
	PHA
	LDY $05
	AND #$3F
	ORA #$81
	STA $0299,Y
	CLC
	ADC #$02
	STA $029D,Y
	PLA
	AND #$C0
	JMP loc_11_B126
loc_11_B108:
	LDA #$00
	STA $052D,X
	LDY $05
	LDA $15
	AND #$20
	LSR A
	LSR A
	LSR A
	CLC
	ADC #$81
	STA $0299,Y
	CLC
	ADC #$02
	STA $029D,Y
	LDA $15
	AND #$40
loc_11_B126:
	ORA #$01
	STA $029A,Y
	STA $029E,Y
	AND #$40
	BEQ loc_11_B140
	LDA $0299,Y
	PHA
	LDA $029D,Y
	STA $0299,Y
	PLA
	STA $029D,Y
loc_11_B140:
	JMP loc_11_B1D2
dat_11_B143:
	.byte $99
dat_11_B144:
	.byte $9B, $99, $9D, $AD, $AF, $BD, $BF, $C1, $C3, $C5, $C7, $C9, $CB, $CD, $CF, $D1
	.byte $D3, $D5, $D7, $D9, $DB, $DD, $DF, $E1, $E3, $E5, $E7
dat_11_B15F:
	.byte $01, $01, $01, $01, $01, $01, $01
loc_11_B166:
	LDX $0C
	LDA $05B6,X
	SEC
	SBC #$05
	ASL A
	ASL A
	STA $00
	LDA $053C,X
	LSR A
	LDY $072B
	CPY #$0D
	BNE loc_11_B180
	LDA $053C
loc_11_B180:
	AND #$02
	CLC
	ADC $00
	TAX
	LDY $05
	LDA dat_11_B143,X
	STA $0299,Y
	LDA dat_11_B144,X
	STA $029D,Y
	LDX $0C
	LDA $05B6,X
	SEC
	SBC #$05
	TAX
	LDA dat_11_B15F,X
	STA $029A,Y
	LDA dat_11_B15F,X
	STA $029E,Y
	LDX $0C
	LDA $052D,X
	BNE loc_11_B1D2
	LDA $029D,Y
	CMP $0299,Y
	BEQ loc_11_B1D2
	LDX $0299,Y
	STA $0299,Y
	TXA
	STA $029D,Y
	LDA $029A,Y
	EOR #$40
	STA $029A,Y
	LDA $029E,Y
	EOR #$40
	STA $029E,Y
loc_11_B1D2:
	JSR sub_11_B1F8
	BCC loc_11_B1F7
	LDX Player_Current
	LDA #$00
	STA $073C,X
	STA $072A
	LDA $05B6,Y
	STA $1E
	LDA $05BF,Y
	STA $7956
	LDA #$0F
	STA $072B
	PLA
	PLA
	JMP loc_11_AFFF
loc_11_B1F7:
	RTS
sub_11_B1F8:
	LDA $072B
	CMP #$0D
	BNE loc_11_B229
sub_11_B1FF:
	LDA $8B
	BNE loc_11_B229
	LDY $0C
	LDA $03C9
	BNE loc_11_B229
	LDA $0710
	BNE loc_11_B229
	LDX Player_Current
	LDA $059B,Y
	CMP Player_XHi,X
	BNE loc_11_B229
	LDA $05AD,Y
	CMP $77,X
	BNE loc_11_B229
	LDA $05A4,Y
	CMP $79,X
	BNE loc_11_B229
	SEC
	RTS
loc_11_B229:
	CLC
	RTS
	.byte $AE, $26, $07, $B5, $7D, $49, $03, $C9, $03, $D0, $02, $49, $0F, $95, $7D, $60
loc_11_B23B:
	LDA a:$008B
	JSR JumpTable_Dispatch
dat_11_B241:
	.word loc_11_B261
	.word loc_11_A3A3
	.word loc_11_B2EF
dat_11_B247:
	.byte $14, $10, $0C, $08, $04, $00, $1C, $18
dat_11_B24F:
	.byte $00, $18, $30, $47, $5A, $6A, $76, $7D, $80, $7D, $76, $6A, $5A, $47, $30, $18
dat_11_B25F:
	.byte $11, $13
loc_11_B261:
	LDA #$01
	STA $04F6
	LDX #$07
loc_11_B268:
	LDA dat_11_B247,X
	STA $BC,X
	DEX
	BPL loc_11_B268
	LDX $C4
	BNE loc_11_B27C
	LDA #$80
	STA DebugMenu_Cursor
	STA $B2
	BNE loc_11_B2CF
loc_11_B27C:
	CPX #$01
	BNE loc_11_B29B
	LDX Player_Current
	LDA $79,X
	CLC
	ADC Scroll_X
	STA DebugMenu_Cursor
	LDA Player_XHi,X
	STA $B2
	LDA #$86
	STA $03C4
	LDA #$D0
	STA $03C5
	JMP loc_11_B2B5
loc_11_B29B:
	LDA #$88
	STA DebugMenu_Cursor
	LDA #$5C
	STA $B2
	LDX Player_Current
	LDA $79,X
	CLC
	ADC Scroll_X
	STA $03C4
	LDA Player_XHi,X
	STA $03C5
	INC $8B
loc_11_B2B5:
	LDX DebugMenu_Cursor
	LDA $03C4
	JSR sub_11_B4A6
	STA $AF
	STX $03C2
	LDX $B2
	LDA $03C5
	JSR sub_11_B4A6
	STA $BA
	STX $03C3
loc_11_B2CF:
	LDA #$00
	STA $B7
	STA $B9
	STA $AB
	LDA #$11
	STA $B8
	LDA #$09
	STA DebugMenu_World
	INC a:$008B
	LDX $C4
	CPX #$02
	BEQ loc_11_B2EB
	JMP sub_10_CE86
loc_11_B2EB:
	RTS
	.byte $4C, $63, $B3
loc_11_B2EF:
	LDA $B9
	BNE loc_11_B303
	LDA $AB
	CLC
	ADC #$04
	CMP #$5F
	BCS loc_11_B2FF
	JMP loc_11_B361
loc_11_B2FF:
	LDA #$01
	STA $B9
loc_11_B303:
	LDA $C4
	BEQ loc_11_B343
	LDA DebugMenu_Cursor
	CMP $03C4
	BCS loc_11_B31A
	ADC $03C2
	TAX
	DEC $AF
	BMI loc_11_B323
	INX
	JMP loc_11_B323
loc_11_B31A:
	SBC $03C2
	TAX
	DEC $AF
	BMI loc_11_B323
	DEX
loc_11_B323:
	STX DebugMenu_Cursor
	LDA $B2
	CMP $03C5
	BCS loc_11_B338
	ADC $03C3
	TAX
	DEC $BA
	BMI loc_11_B341
	INX
	JMP loc_11_B341
loc_11_B338:
	SBC $03C3
	TAX
	DEC $BA
	BMI loc_11_B341
	DEX
loc_11_B341:
	STX $B2
loc_11_B343:
	LDA $AB
	SEC
	SBC #$04
	BNE loc_11_B361
	LDA #$00
	STA a:$008B
	STA $B9
	LDA $C4
	CMP #$02
	BEQ loc_11_B357
loc_11_B357:
	LDX $C4
	CPX #$02
	BEQ loc_11_B360
	JMP sub_10_CE86
loc_11_B360:
	RTS
loc_11_B361:
	STA $AB
	LDA $B6
	CLC
	ADC #$20
	STA $B6
	BCC loc_11_B378
	LDA $B7
	EOR #$01
	STA $B7
	TAX
	LDA dat_11_B25F,X
	STA $B8
loc_11_B378:
	LDY #$00
	LDX #$07
	LDA $B0
	CLC
	ADC #$70
	STA $B0
	BCC loc_11_B387
	LDY #$01
loc_11_B387:
	STY $B3
loc_11_B389:
	LDA $BC,X
	CLC
	ADC $B3
	AND #$1F
	STA $BC,X
	JSR sub_11_B3A5
	JSR sub_11_B45C
	DEX
	BPL loc_11_B389
	LDX $C4
	CPX #$02
	BEQ loc_11_B3A4
	JMP sub_10_CE86
loc_11_B3A4:
	RTS
sub_11_B3A5:
	LDA $BC,X
	AND #$0F
	TAY
	LDA dat_11_B24F,Y
	STA $00
	LDA $AB
	LDY DebugMenu_World
	JSR sub_11_B43D
	LDA $BC,X
	AND #$18
	CMP #$10
	BCC loc_11_B3C9
	LDA #$FF
	STA $00
	LDA DebugMenu_Cursor
	SBC $02
	JMP loc_11_B3D1
loc_11_B3C9:
	LDA #$01
	STA $00
	LDA DebugMenu_Cursor
	ADC $02
loc_11_B3D1:
	STA $9B,X
	STA $06
	LDA DebugMenu_Cursor
	STA $07
	JSR sub_11_B486
	LDA $05
	BMI loc_11_B432
	LDA $9B,X
	CLC
	ADC #$08
	STA $09
	STA $06
	JSR sub_11_B486
	LDA $05
	BMI loc_11_B432
	LDA $BC,X
	CLC
	ADC #$08
	AND #$0F
	TAY
	LDA dat_11_B24F,Y
	STA $00
	LDA $AB
	LDY DebugMenu_World
	JSR sub_11_B43D
	LDA $BC,X
	SEC
	SBC #$08
	AND #$18
	CMP #$10
	BCC loc_11_B41A
	LDA #$FF
	STA $00
	LDA $B2
	SBC $02
	JMP loc_11_B422
loc_11_B41A:
	LDA #$01
	STA $00
	LDA $B2
	ADC $02
loc_11_B422:
	STA $A3,X
	STA $06
	LDA $B2
	STA $07
	JSR sub_11_B486
	LDA $05
	BMI loc_11_B432
	RTS
loc_11_B432:
	LDA #$F8
	STA $A3,X
	LDA #$00
	STA $9B,X
	STA $09
	RTS
sub_11_B43D:
	STA $01
	LDA #$00
	STA $02
	STA $03
loc_11_B445:
	ASL $03
	ROL $02
	ASL $00
	BCC loc_11_B458
	LDA $03
	CLC
	ADC $01
	STA $03
	BCC loc_11_B458
	INC $02
loc_11_B458:
	DEY
	BNE loc_11_B445
	RTS
sub_11_B45C:
	TXA
	ASL A
	ASL A
	ASL A
	TAY
	LDA $A3,X
	STA $0298,Y
	STA $029C,Y
	LDA $B8
	STA $0299,Y
	STA $029D,Y
	LDA #$03
	STA $029A,Y
	LDA #$C3
	STA $029E,Y
	LDA $9B,X
	STA $029B,Y
	LDA $09
	STA $029F,Y
	RTS
sub_11_B486:
	LDA $06
	EOR $07
	AND #$80
	BEQ loc_11_B49C
	LDA $00
	BPL loc_11_B498
	LDA $06
	BMI loc_11_B4A1
	BPL loc_11_B49C
loc_11_B498:
	LDA $06
	BPL loc_11_B4A1
loc_11_B49C:
	LDA #$01
	STA $05
	RTS
loc_11_B4A1:
	LDA #$FF
	STA $05
	RTS
sub_11_B4A6:
	STX $03
	STA $04
	SEC
	SBC $03
	STA $00
	LDA $04
	CMP $03
	BCS loc_11_B4BD
	LDA $00
	EOR #$FF
	ADC #$01
	STA $00
loc_11_B4BD:
	LDA #$00
	STA $02
	LDY #$07
loc_11_B4C3:
	ASL $02
	ROL $00
	ROL A
	BCS loc_11_B4CE
	CMP #$17
	BCC loc_11_B4D2
loc_11_B4CE:
	SBC #$17
	INC $02
loc_11_B4D2:
	DEY
	BPL loc_11_B4C3
	LDX $02
	RTS
sub_11_B4D8:
	LDX Player_Current
	LDA $073C,X
	BNE loc_11_B52C
	JSR sub_10_D504
	LDA $7C36
	ASL A
	ASL A
	STA a:$0000
	LDA $7C37
	ASL A
	ORA a:$0000
	STA a:$0000
	LDA $7C38
	ORA a:$0000
	STA a:$0000
	LDX $0740
	LDA #$00
	STA $0740
	LDA $7D4E,Y
	PHA
	ORA dat_11_B52D,X
	ORA $00
	STA $7D4E,Y
	STA $0786
	PLA
	EOR #$07
	STA $00
	LDA $7D4E,Y
	AND $00
	AND #$07
	TAX
	LDA $045F
	CLC
	ADC dat_10_D726,X
	STA $045F
loc_11_B52C:
	RTS
dat_11_B52D:
	.byte $10, $20
sub_11_B52F:
	LDY #$00
	LDA $05AD,X
	ASL A
	ASL A
	ASL A
	ASL A
	STA $01
	LDA $05A4,X
	LSR A
	LSR A
	LSR A
	LSR A
	ORA $01
	STA $01
	LDA $23
	SEC
	SBC #$02
	CMP $01
	BCC loc_11_B556
	LDA $24
	CMP $01
	BCS loc_11_B556
	LDY #$01
loc_11_B556:
	TYA
	STA $0587,X
	RTS
	.byte $AC, $26, $07, $AD, $97, $05, $F0, $1B, $B9, $75, $00, $9D, $9B, $05, $9D, $00
	.byte $05, $B9, $79, $00, $9D, $A4, $05, $9D, $0F, $05, $B9, $77, $00, $9D, $AD, $05
	.byte $9D, $1E, $05, $B9, $7B, $00, $19, $3C, $07, $D0, $1D, $B9, $75, $00, $DD, $00
	.byte $05, $D0, $15, $B9, $77, $00, $DD, $1E, $05, $D0, $0D, $B9, $79, $00, $DD, $0F
	.byte $05, $D0, $05, $A9, $01, $8D, $97, $05, $60
dat_11_B5A4:
	.byte $F8
dat_11_B5A5:
	.byte $81
dat_11_B5A6:
	.byte $01
dat_11_B5A7:
	.byte $F0, $F0, $83, $01, $F8, $E8, $85, $01, $00, $E8, $85, $41, $08, $F0, $83, $41
	.byte $10, $F8, $81, $41, $18, $08, $81, $81, $F0, $10, $83, $81, $F8, $18, $85, $81
	.byte $00, $18, $85, $C1, $08, $10, $83, $C1, $10, $08, $81, $C1, $18, $E8, $0B, $01
	.byte $F0, $E8, $0B, $01, $18, $18, $0B, $01, $F0, $18, $0B, $01, $18, $F0, $0B, $01
	.byte $E8, $00, $0B, $01, $E8, $10, $0B, $01, $E8, $F0, $0B, $01, $20, $00, $0B, $01
	.byte $20, $10, $0B, $01, $20, $E0, $87, $01, $F8, $E0, $87, $01, $10, $20, $87, $81
	.byte $F8, $20, $87, $81
dat_11_B60B:
	.byte $10, $E0, $E8, $D8, $F0, $D0, $F8
sub_11_B612:
	LDY $0598
	BEQ loc_11_B61F
	LDX Player_Current
	LDA $073C,X
	BEQ loc_11_B620
loc_11_B61F:
	RTS
loc_11_B620:
	CPY #$07
	BCS loc_11_B63F
	LDA #$00
	STA $045E
	LDA $79,X
	CLC
	ADC dat_11_B60B,Y
	LDY Player_XHi,X
	LDX #$01
	JSR sub_10_D32D
	INC $0598
	LDA $0598
	LSR A
	BCC sub_11_B612
loc_11_B63F:
	LDX Player_Current
	LDY #$00
	LDA $7B,X
	AND #$07
	CMP #$06
	BEQ loc_11_B651
	CMP #$02
	BNE loc_11_B660
	INY
loc_11_B651:
	STY $045E
	LDA $79,X
	PHA
	LDY Player_XHi,X
	LDA $7D,X
	TAX
	PLA
	JSR sub_10_D32D
loc_11_B660:
	LDY #$54
	LDX Player_Current
	LDA Player_XHi,X
	STA $00
	LDA $79,X
	STA $01
	LDX #$54
	AND #$0F
	BNE loc_11_B675
	LDX #$64
loc_11_B675:
	LDA $00
	CLC
	ADC dat_11_B5A4,X
	STA $0208,Y
	LDA dat_11_B5A5,X
	STA $0209,Y
	LDA dat_11_B5A6,X
	STA $020A,Y
	LDA $01
	CLC
	ADC dat_11_B5A7,X
	STA $020B,Y
	DEY
	DEY
	DEY
	DEY
	DEX
	DEX
	DEX
	DEX
	BMI loc_11_B6A5
	CPX #$54
	BNE loc_11_B675
	LDX #$3C
	BNE loc_11_B675
loc_11_B6A5:
	RTS
dat_11_B6A6:
	.byte $11, $11, $11, $11, $08, $08, $08, $08, $17, $17, $17, $17, $17, $17, $17, $17
	.byte $12, $12, $12, $12, $0B, $0B, $0B, $0B, $1D, $1D, $1D, $1D, $0F, $0F, $0F, $0F
	.byte $14, $14, $14, $14, $0F, $0F, $0F, $0F
dat_11_B6CE:
	.byte $14, $70, $72, $74
sub_11_B6D2:
	LDX World_Current
	CPX #$08
	BNE loc_11_B6DD
	LDY #$00
	BPL loc_11_B70C
loc_11_B6DD:
	CPX #$07
	BNE loc_11_B6EF
	LDY Player_Current
	LDA a:$0077,Y
	CMP #$03
	BNE loc_11_B6EF
	LDY #$00
	BEQ loc_11_B70C
loc_11_B6EF:
	LDY $0599
	DEC $059A
	BPL loc_11_B70C
	INY
	TYA
	AND #$03
	STA $0599
	TAY
	TXA
	ASL A
	ASL A
	ORA $0599
	TAX
	LDA dat_11_B6A6,X
	STA $059A
loc_11_B70C:
	LDA dat_11_B6CE,Y
	STA CHRBank_Regs
	RTS
sub_11_B713:
	LDA $7DCE,X
	STA $02
	TXA
	PHA
	ASL A
	TAX
	LDA dat_11_A04C,X
	STA $00
	LDA dat_11_A04D,X
	STA $01
	LDY #$07
loc_11_B728:
	LDA ($00),Y
	CMP #$03
	BEQ loc_11_B732
	CMP #$04
	BNE loc_11_B73F
loc_11_B732:
	INC $0460
	LDA $02
	AND dat_62_83E4,Y
	BEQ loc_11_B73F
	INC $045F
loc_11_B73F:
	DEY
	BPL loc_11_B728
	PLA
	TAX
	RTS
dat_11_B745:
	.byte $00, $09
sub_11_B747:
	LDX Player_Current
	LDA $7981,X
	STA $00
	LDX $072C
	CPX #$01
	BEQ loc_11_B775
	LDX #$00
	CMP $7D4C,X
	BEQ loc_11_B774
	INX
	CMP $7D4C,X
	BEQ loc_11_B774
	LDA Player_Current
	EOR #$01
	TAX
	LDA $7981,X
	LDX #$00
	CMP $7D4C,X
	BNE loc_11_B774
	INX
loc_11_B774:
	RTS
loc_11_B775:
	LDX #$00
	RTS
sub_11_B778:
	JSR sub_11_B747
	LDA $00
	CMP $7D4C,X
	BEQ loc_11_B78B
	STA $7D4C,X
	JSR sub_11_A219
	JMP sub_11_B7B6
loc_11_B78B:
	LDA dat_11_B745,X
	TAX
	LDY #$00
loc_11_B791:
	LDA $7CF2,X
	STA $059B,Y
	LDA $7D04,X
	STA $05A4,Y
	LDA $7D16,X
	STA $05AD,Y
	LDA $7D28,X
	STA $05B6,Y
	LDA $7D3A,X
	STA $05BF,Y
	INX
	INY
	CPY #$09
	BCC loc_11_B791
	RTS
sub_11_B7B6:
	JSR sub_11_B747
	LDA dat_11_B745,X
	TAX
	LDY #$00
loc_11_B7BF:
	LDA $059B,Y
	STA $7CF2,X
	LDA $05A4,Y
	STA $7D04,X
	LDA $05AD,Y
	STA $7D16,X
	LDA $05B6,Y
	STA $7D28,X
	LDA $05BF,Y
	STA $7D3A,X
	INX
	INY
	CPY #$09
	BCC loc_11_B7BF
	RTS
	.res 2076, $FF
