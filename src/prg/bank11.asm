; Bank 11 ($0B), mapped at $A000-$BFFF
; ROM file offset $16010

.segment "PRG11"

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
	LDA $0729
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
	LDX $0729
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
	LDX $0729
	LDA dat_11_A008,X
	STA $7CF1
	LDA $7974
	BNE loc_11_A2C7
	LDY $0729
	LDX $0726
	JSR sub_11_A2E0
	LDX #$FF
	BNE loc_11_A2D4
loc_11_A2C7:
	LDY $0729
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
	LDY $0729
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
loc_11_A35E:
	LDA #$00
	STA $0597
	LDA $8B
	AND #$7F
	JSR sub_63_FE5F
	.byte $00, $00, $80, $A3, $A3, $A3, $B6, $A3, $EC, $A3, $12, $A4, $75, $AC, $75, $AC
	.byte $75, $AC, $75, $AC, $AC, $AC, $A9, $37, $85, $67, $A9, $CC, $85, $68, $A9, $1E
	.byte $20, $95, $FE, $60, $A5, $89, $D0, $04, $A9, $20, $85, $89, $A0, $18, $C6, $89
	.byte $29, $04, $F0, $02, $A0, $19, $84, $16, $60, $AE, $26, $07, $B5, $75, $38, $E9
	.byte $04, $95, $75, $C9, $F0, $90, $02, $E6, $8B, $4C, $86, $CE, $AD, $29, $07, $8D
	.byte $DB, $03, $A0, $08, $A9, $00, $99, $B6, $05, $88, $10, $FA, $A9, $08, $8D, $29
	.byte $07, $A9, $00, $9D, $22, $07, $9D, $24, $07, $E6, $8B, $4C, $86, $CE, $60, $40
	.byte $20, $40, $60, $80, $A0, $80, $00, $60, $40, $60, $80, $A0, $C0, $A0, $80, $60
	.byte $00, $80, $AC, $DB, $03, $AE, $26, $07, $B9, $E2, $A3, $95, $79, $A9, $00, $95
	.byte $77, $A9, $09, $8D, $F5, $04, $A2, $91, $8E, $1D, $07, $A2, $08, $A9, $00, $9D
	.byte $B6, $05, $CA, $10, $FA, $E6, $8B, $60, $A9, $00, $8D, $13, $07, $AC, $DB, $03
	.byte $AE, $26, $07, $B5, $75, $18, $69, $04, $95, $75, $D9, $D8, $A3, $D0, $12, $A9
	.byte $00, $85, $8C, $A5, $8B, $10, $04, $E6, $8B, $D0, $06, $A9, $00, $85, $89, $85
	.byte $8B, $4C, $86, $CE, $AD, $2E, $07, $20, $5F, $FE, $4A, $A4, $65, $A4, $77, $A4
	.byte $AE, $26, $07, $B5, $75, $8D, $7A, $79, $18, $69, $10, $85, $86, $B5, $77, $85
	.byte $87, $B5, $79, $85, $88, $EE, $2E, $07, $4C, $86, $CE, $20, $8E, $A3, $A5, $89
	.byte $D0, $08, $EE, $2E, $07, $A9, $02, $8D, $F2, $04, $4C, $86, $CE, $A9, $01, $85
	.byte $00, $20, $B5, $A4, $A5, $89, $C9, $20, $D0, $14, $A9, $10, $8D, $2B, $07, $AE
	.byte $26, $07, $A9, $00, $9D, $3C, $07, $8D, $2A, $07, $8D, $2E, $07, $60, $20, $86
	.byte $CE, $AE, $26, $07, $B5, $75, $18, $69, $10, $85, $00, $B5, $79, $38, $E5, $FD
	.byte $85, $01, $A9, $00, $85, $02, $4C, $E3, $A4, $FF, $01, $A5, $15, $29, $01, $D0
	.byte $21, $A5, $89, $29, $10, $4A, $4A, $4A, $4A, $A8, $AE, $26, $07, $A5, $86, $18
	.byte $79, $B3, $A4, $85, $86, $E6, $89, $A5, $89, $29, $10, $F0, $05, $A5, $86, $8D
	.byte $7A, $79, $60, $01, $03, $15, $FF, $19, $FF, $A2, $07, $8A, $0A, $0A, $A8, $A5
	.byte $00, $99, $00, $02, $A9, $27, $99, $01, $02, $A9, $23, $99, $02, $02, $A9, $00
	.byte $99, $03, $02, $CA, $10, $E5, $A6, $02, $A5, $86, $8D, $60, $02, $8D, $64, $02
	.byte $A5, $02, $F0, $16, $AD, $7A, $79, $C9, $F8, $D0, $36, $8D, $84, $02, $8D, $88
	.byte $02, $8D, $8C, $02, $8D, $90, $02, $4C, $4B, $A5, $A5, $89, $29, $10, $F0, $21
	.byte $AD, $7A, $79, $8D, $8C, $02, $8D, $90, $02, $38, $E9, $10, $8D, $84, $02, $8D
	.byte $88, $02, $AD, $85, $02, $C9, $27, $D0, $08, $A9, $F8, $8D, $84, $02, $8D, $88
	.byte $02, $BD, $DD, $A4, $8D, $62, $02, $8D, $66, $02, $A5, $01, $8D, $63, $02, $18
	.byte $69, $08, $8D, $67, $02, $BC, $DF, $A4, $A5, $89, $29, $10, $F0, $03, $BC, $E1
	.byte $A4, $8C, $61, $02, $C8, $C8, $8C, $65, $02, $A5, $8A, $F0, $13, $8C, $61, $02
	.byte $88, $88, $8C, $65, $02, $AD, $62, $02, $09, $40, $8D, $62, $02, $8D, $66, $02
	.byte $A5, $86, $8D, $00, $02, $8D, $04, $02, $A9, $01, $8D, $01, $02, $A9, $0B, $8D
	.byte $05, $02, $A9, $01, $8D, $02, $02, $8D, $06, $02, $8D, $07, $02, $A9, $08, $8D
	.byte $03, $02, $A5, $01, $29, $80, $F0, $0A, $A9, $F0, $8D, $03, $02, $A9, $F8, $8D
	.byte $07, $02, $60, $AE, $26, $07, $A5, $C5, $D0, $59, $AC, $29, $07, $B5, $75, $38
	.byte $F9, $42, $83, $85, $8E, $B5, $79, $38, $E9, $20, $85, $92, $A9, $00, $85, $98
	.byte $85, $93, $85, $8F, $B5, $79, $C9, $20, $B0, $0C, $A9, $01, $85, $98, $A9, $FF
	.byte $45, $92, $A8, $C8, $84, $92, $AC, $29, $07, $B5, $75, $D9, $42, $83, $B0, $0E
	.byte $A9, $FF, $45, $8E, $A8, $C8, $84, $8E, $A5, $98, $09, $02, $85, $98, $A0, $04
	.byte $18, $46, $8E, $66, $8F, $18, $46, $92, $66, $93, $88, $10, $F3, $A9, $20, $85
	.byte $97, $E6, $C5, $A9, $80, $8D, $F3, $04, $A5, $98, $29, $01, $F0, $16, $A5, $94
	.byte $18, $65, $93, $85, $94, $B5, $79, $65, $92, $95, $79, $B5, $77, $69, $00, $95
	.byte $77, $4C, $51, $A6, $A5, $94, $38, $E5, $93, $85, $94, $B5, $79, $E5, $92, $95
	.byte $79, $B5, $77, $E9, $00, $95, $77, $A5, $98, $29, $02, $F0, $10, $A5, $90, $18
	.byte $65, $8F, $85, $90, $B5, $75, $65, $8E, $95, $75, $4C, $74, $A6, $A5, $90, $38
	.byte $E5, $8F, $85, $90, $B5, $75, $E5, $8E, $95, $75, $C6, $97, $D0, $24, $A9, $08
	.byte $8D, $2A, $07, $AE, $26, $07, $A9, $00, $85, $C5, $9D, $8C, $00, $9D, $8B, $79
	.byte $9D, $8D, $79, $B5, $75, $9D, $83, $79, $B5, $77, $9D, $85, $79, $B5, $79, $9D
	.byte $87, $79, $4C, $86, $CE, $AE, $26, $07, $B5, $79, $38, $E9, $02, $95, $79, $B5
	.byte $77, $E9, $00, $95, $77, $B5, $79, $38, $E5, $FD, $D0, $0E, $A9, $00, $9D, $22
	.byte $07, $9D, $24, $07, $9D, $7D, $79, $EE, $2A, $07, $A9, $80, $8D, $F3, $04, $20
	.byte $CF, $A6, $4C, $86, $CE, $AE, $26, $07, $B5, $75, $8D, $00, $02, $8D, $04, $02
	.byte $A9, $01, $8D, $01, $02, $A9, $0B, $8D, $05, $02, $A9, $00, $8D, $02, $02, $8D
	.byte $06, $02, $8D, $07, $02, $A9, $08, $8D, $03, $02, $B5, $79, $38, $E5, $FD, $29
	.byte $80, $F0, $0A, $A9, $F0, $8D, $03, $02, $A9, $F8, $8D, $07, $02, $60, $AE, $26
	.byte $07, $A9, $F0, $95, $79, $AC, $29, $07, $B9, $42, $83, $95, $75, $EE, $2A, $07
	.byte $4C, $C4, $A6, $AE, $26, $07, $B5, $79, $38, $E9, $02, $95, $79, $C9, $20, $D0
	.byte $03, $4C, $78, $A6, $A9, $80, $8D, $F3, $04, $4C, $C4, $A6, $AE, $26, $07, $A5
	.byte $C5, $F0, $03, $4C, $FC, $A7, $A0, $08, $B9, $B6, $05, $D0, $06, $88, $10, $F8
	.byte $4C, $65, $A7, $B5, $75, $D9, $9B, $05, $D0, $F3, $B5, $77, $D9, $AD, $05, $D0
	.byte $EC, $B5, $79, $D9, $A4, $05, $D0, $E5, $4C, $47, $A7, $BD, $83, $79, $38, $F5
	.byte $75, $85, $8E, $BD, $85, $79, $D5, $77, $F0, $04, $B0, $09, $90, $1B, $BD, $87
	.byte $79, $D5, $79, $90, $14, $BD, $87, $79, $38, $F5, $79, $85, $93, $BD, $85, $79
	.byte $F5, $77, $85, $92, $A0, $00, $4C, $A4, $A7, $B5, $79, $38, $FD, $87, $79, $85
	.byte $93, $B5, $77, $FD, $85, $79, $85, $92, $A0, $01, $84, $98, $A9, $00, $85, $94
	.byte $85, $8F, $BD, $83, $79, $D5, $75, $B0, $0E, $A9, $FF, $45, $8E, $A8, $C8, $84
	.byte $8E, $A5, $98, $09, $02, $85, $98, $A5, $92, $D0, $1A, $B5, $79, $38, $E5, $FD
	.byte $A8, $A5, $98, $29, $01, $D0, $08, $98, $18, $65, $93, $90, $0E, $B0, $06, $98
	.byte $38, $E5, $93, $B0, $06, $EE, $2B, $07, $4C, $91, $A8, $A0, $04, $18, $46, $8E
	.byte $66, $8F, $18, $46, $92, $66, $93, $66, $94, $88, $10, $F1, $A9, $20, $85, $97
	.byte $E6, $C5, $A5, $97, $F0, $59, $A9, $80, $8D, $F3, $04, $A5, $98, $29, $01, $D0
	.byte $16, $A5, $95, $18, $65, $94, $85, $95, $B5, $79, $65, $93, $95, $79, $B5, $77
	.byte $65, $92, $95, $77, $4C, $34, $A8, $A5, $95, $38, $E5, $94, $85, $95, $B5, $79
	.byte $E5, $93, $95, $79, $B5, $77, $E5, $92, $95, $77, $A5, $98, $29, $02, $D0, $10
	.byte $A5, $90, $18, $65, $8F, $85, $90, $B5, $75, $65, $8E, $95, $75, $4C, $57, $A8
	.byte $A5, $90, $38, $E5, $8F, $85, $90, $B5, $75, $E5, $8E, $95, $75, $C6, $97, $20
	.byte $86, $CE, $A5, $97, $0D, $3D, $05, $0D, $10, $07, $D0, $2A, $A9, $0B, $8D, $2B
	.byte $07, $AE, $26, $07, $B5, $75, $9D, $7B, $79, $B5, $77, $9D, $7D, $79, $B5, $79
	.byte $9D, $7F, $79, $BD, $8B, $79, $9D, $22, $07, $BD, $8D, $79, $9D, $24, $07, $A9
	.byte $00, $85, $C5, $9D, $3C, $07, $60, $AE, $26, $07, $A5, $98, $29, $01, $F0, $17
	.byte $B5, $79, $38, $E9, $02, $95, $79, $B5, $77, $E9, $00, $95, $77, $B5, $79, $38
	.byte $E5, $FD, $F0, $19, $4C, $D6, $A8, $B5, $79, $18, $69, $02, $95, $79, $B5, $77
	.byte $69, $00, $95, $77, $B5, $79, $38, $E5, $FD, $C9, $F0, $D0, $0F, $BD, $8B, $79
	.byte $9D, $22, $07, $BD, $8D, $79, $9D, $24, $07, $EE, $2B, $07, $A9, $80, $8D, $F3
	.byte $04, $20, $CF, $A6, $4C, $86, $CE, $AE, $26, $07, $BD, $83, $79, $95, $75, $BD
	.byte $85, $79, $95, $77, $A5, $98, $29, $01, $F0, $1A, $A0, $F0, $A5, $FD, $F0, $0F
	.byte $BD, $87, $79, $18, $65, $FD, $BD, $85, $79, $69, $00, $95, $77, $A0, $70, $94
	.byte $79, $4C, $23, $A9, $A5, $FD, $F0, $0D, $BD, $87, $79, $38, $E5, $FD, $BD, $85
	.byte $79, $E9, $00, $95, $77, $A5, $FD, $95, $79, $A9, $80, $8D, $F3, $04, $EE, $2B
	.byte $07, $4C, $D6, $A8, $AE, $26, $07, $A5, $98, $29, $01, $F0, $17, $B5, $79, $38
	.byte $E9, $02, $95, $79, $B5, $77, $E9, $00, $95, $77, $B5, $79, $DD, $87, $79, $F0
	.byte $17, $4C, $7D, $A9, $B5, $79, $18, $69, $02, $95, $79, $B5, $77, $69, $00, $95
	.byte $77, $B5, $79, $DD, $87, $79, $D0, $1B, $A9, $0B, $8D, $2B, $07, $B5, $75, $9D
	.byte $7B, $79, $B5, $77, $9D, $7D, $79, $B5, $79, $9D, $7F, $79, $A9, $00, $85, $C5
	.byte $9D, $3C, $07, $4C, $D6, $A8, $2B, $3D, $2B, $39, $2B, $35, $2B, $31, $2D, $2F
	.byte $2D, $2F, $25, $25, $27, $27, $25, $25, $50, $E6, $BD, $E0, $50, $E0, $BC, $5F
	.byte $67, $EB, $6A, $65, $50, $5F, $5E, $E6, $69, $EC, $60, $EE, $5A, $63, $41, $41
	.byte $5D, $E8, $59, $ED, $AD, $78, $79, $F0, $05, $EE, $73, $79, $D0, $3B, $20, $74
	.byte $D1, $A2, $03, $DD, $96, $A9, $F0, $06, $CA, $10, $F8, $4C, $CB, $A9, $EE, $73
	.byte $79, $20, $74, $D1, $29, $C0, $18, $2A, $2A, $2A, $A8, $A2, $03, $A5, $E5, $DD
	.byte $92, $A9, $F0, $08, $CA, $10, $F8, $D9, $E7, $7C, $90, $0D, $A5, $20, $F0, $0C
	.byte $A5, $15, $29, $03, $F0, $12, $4C, $83, $AA, $4C, $C9, $AA, $A9, $07, $85, $20
	.byte $A9, $08, $8D, $F6, $04, $4C, $F0, $A9, $E6, $20, $A5, $20, $C9, $07, $F0, $08
	.byte $C9, $0A, $D0, $E2, $A9, $00, $85, $20, $AE, $26, $07, $B5, $77, $0A, $A8, $B9
	.byte $00, $80, $18, $69, $F0, $85, $63, $B9, $01, $80, $69, $00, $85, $64, $B5, $79
	.byte $4A, $4A, $4A, $4A, $15, $75, $A8, $B1, $63, $48, $29, $C0, $4A, $4A, $4A, $4A
	.byte $4A, $AA, $AD, $26, $07, $F0, $01, $E8, $68, $48, $29, $F0, $C9, $20, $B0, $05
	.byte $68, $09, $10, $D0, $10, $68, $A2, $09, $DD, $9A, $A9, $D0, $05, $BD, $A4, $A9
	.byte $D0, $03, $CA, $10, $F3, $91, $63, $85, $E5, $98, $48, $20, $D8, $B4, $AD, $86
	.byte $07, $29, $30, $8D, $1B, $7C, $AC, $26, $07, $B6, $79, $B9, $75, $00, $20, $48
	.byte $AB, $68, $A8, $20, $B7, $D5, $4C, $C9, $AA, $AE, $26, $07, $B5, $75, $85, $00
	.byte $B5, $79, $85, $01, $A4, $20, $C0, $07, $90, $2F, $A5, $00, $8D, $60, $02, $8D
	.byte $64, $02, $88, $98, $0A, $A8, $B9, $80, $A9, $8D, $61, $02, $8D, $65, $02, $A9
	.byte $03, $8D, $62, $02, $A9, $43, $8D, $66, $02, $A5, $01, $38, $E5, $FD, $8D, $63
	.byte $02, $09, $08, $8D, $67, $02, $4C, $37, $AB, $20, $92, $AB, $4C, $45, $AB, $AD
	.byte $78, $79, $D0, $F2, $A0, $08, $AE, $26, $07, $B9, $B6, $05, $F0, $19, $B9, $9B
	.byte $05, $85, $00, $D5, $75, $D0, $10, $B9, $AD, $05, $D5, $77, $D0, $09, $B9, $A4
	.byte $05, $85, $01, $D5, $79, $F0, $06, $88, $10, $DF, $4C, $37, $AB, $84, $D7, $A5
	.byte $20, $D0, $05, $A9, $80, $8D, $F2, $04, $A5, $15, $29, $03, $D0, $BB, $E6, $20
	.byte $A5, $20, $C9, $08, $D0, $B3, $C0, $08, $B0, $1A, $AE, $29, $07, $BD, $CE, $7D
	.byte $19, $E4, $83, $9D, $CE, $7D, $B9, $B6, $05, $C9, $03, $F0, $04, $C9, $04, $D0
	.byte $03, $EE, $5F, $04, $A9, $00, $99, $B6, $05, $85, $20, $85, $D7, $A5, $20, $D0
	.byte $0A, $A9, $00, $8D, $78, $79, $A9, $08, $8D, $2B, $07, $4C, $BE, $AF, $20, $9D
	.byte $94, $AE, $00, $03, $A5, $0E, $9D, $01, $03, $9D, $06, $03, $A5, $0F, $9D, $02
	.byte $03, $18, $69, $20, $9D, $07, $03, $A9, $02, $9D, $03, $03, $9D, $08, $03, $20
	.byte $78, $D5, $AE, $00, $03, $A5, $00, $9D, $04, $03, $A5, $01, $9D, $09, $03, $A5
	.byte $02, $9D, $05, $03, $A5, $03, $9D, $0A, $03, $A9, $00, $9D, $0B, $03, $AD, $00
	.byte $03, $18, $69, $0A, $8D, $00, $03, $60, $A5, $00, $38, $E9, $08, $8D, $60, $02
	.byte $8D, $64, $02, $8D, $68, $02, $8D, $6C, $02, $18, $69, $10, $8D, $70, $02, $8D
	.byte $74, $02, $8D, $78, $02, $8D, $7C, $02, $A0, $00, $A5, $01, $38, $E5, $FD, $38
	.byte $E9, $08, $99, $63, $02, $99, $73, $02, $18, $69, $08, $C8, $C8, $C8, $C8, $C0
	.byte $10, $D0, $EF, $A9, $03, $8D, $62, $02, $8D, $66, $02, $A9, $43, $8D, $6A, $02
	.byte $8D, $6E, $02, $A9, $83, $8D, $72, $02, $8D, $76, $02, $A9, $C3, $8D, $7A, $02
	.byte $8D, $7E, $02, $A6, $20, $CA, $8A, $0A, $AA, $10, $04, $A2, $00, $F0, $06, $E0
	.byte $0C, $90, $02, $A2, $0A, $BD, $80, $A9, $8D, $61, $02, $8D, $6D, $02, $8D, $71
	.byte $02, $8D, $7D, $02, $BD, $81, $A9, $8D, $65, $02, $8D, $69, $02, $8D, $75, $02
	.byte $8D, $79, $02, $60, $AD, $8B, $00, $D0, $4C, $AC, $D0, $D4, $B9, $4E, $7D, $29
	.byte $20, $D0, $3C, $AD, $5F, $04, $48, $AD, $60, $04, $48, $AD, $D8, $7D, $F0, $27
	.byte $A9, $2E, $85, $67, $A9, $D7, $85, $68, $A9, $0C, $20, $74, $FE, $AD, $1B, $7C
	.byte $F0, $15, $AD, $5F, $04, $CD, $60, $04, $D0, $0D, $A9, $82, $8D, $8B, $00, $A9
	.byte $04, $8D, $F2, $04, $EE, $73, $79, $68, $8D, $60, $04, $68, $8D, $5F, $04, $EE
	.byte $2B, $07, $4C, $86, $CE, $20, $5E, $A3, $4C, $86, $CE, $AD, $2B, $07, $C9, $0D
	.byte $F0, $06, $C9, $09, $F0, $02, $D0, $27, $A9, $00, $85, $20, $A9, $01, $A4, $8B
	.byte $C0, $86, $D0, $07, $A9, $08, $8D, $F3, $04, $A9, $00, $8D, $11, $07, $A5, $8B
	.byte $29, $7F, $38, $E9, $05, $8D, $41, $07, $A9, $08, $8D, $2B, $07, $E6, $8B, $4C
	.byte $86, $CE, $A9, $0C, $8D, $2B, $07, $AC, $D0, $D4, $B9, $4E, $7D, $09, $20, $99
	.byte $4E, $7D, $C8, $CC, $D1, $D4, $D0, $F2, $4C, $35, $A4, $A0, $02, $B9, $B6, $05
	.byte $F0, $04, $C8, $4C, $C7, $AC, $60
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
	JSR sub_63_FE5F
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
	LDA $75,X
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
	BPL loc_11_AF0D
	LDA #$00
	STA $053C,Y
	PLA
	PLA
	RTS
loc_11_AF0D:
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
	SBC $FD
	STA $029B,Y
	CLC
	ADC #$08
	STA $029F,Y
	LDX $0C
	LDA $05B6,X
	STA $07
	JSR sub_63_FE5F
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
	LDA $18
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
	LDX $0726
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
	LDX $0726
	LDA $059B,Y
	CMP $75,X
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
	.byte $AD, $8B, $00, $20, $5F, $FE, $61, $B2, $A3, $A3, $EF, $B2, $14, $10, $0C, $08
	.byte $04, $00, $1C, $18, $00, $18, $30, $47, $5A, $6A, $76, $7D, $80, $7D, $76, $6A
	.byte $5A, $47, $30, $18, $11, $13, $A9, $01, $8D, $F6, $04, $A2, $07, $BD, $47, $B2
	.byte $95, $BC, $CA, $10, $F8, $A6, $C4, $D0, $08, $A9, $80, $85, $B1, $85, $B2, $D0
	.byte $53, $E0, $01, $D0, $1B, $AE, $26, $07, $B5, $79, $18, $65, $FD, $85, $B1, $B5
	.byte $75, $85, $B2, $A9, $86, $8D, $C4, $03, $A9, $D0, $8D, $C5, $03, $4C, $B5, $B2
	.byte $A9, $88, $85, $B1, $A9, $5C, $85, $B2, $AE, $26, $07, $B5, $79, $18, $65, $FD
	.byte $8D, $C4, $03, $B5, $75, $8D, $C5, $03, $E6, $8B, $A6, $B1, $AD, $C4, $03, $20
	.byte $A6, $B4, $85, $AF, $8E, $C2, $03, $A6, $B2, $AD, $C5, $03, $20, $A6, $B4, $85
	.byte $BA, $8E, $C3, $03, $A9, $00, $85, $B7, $85, $B9, $85, $AB, $A9, $11, $85, $B8
	.byte $A9, $09, $85, $B4, $EE, $8B, $00, $A6, $C4, $E0, $02, $F0, $03, $4C, $86, $CE
	.byte $60, $4C, $63, $B3, $A5, $B9, $D0, $10, $A5, $AB, $18, $69, $04, $C9, $5F, $B0
	.byte $03, $4C, $61, $B3, $A9, $01, $85, $B9, $A5, $C4, $F0, $3C, $A5, $B1, $CD, $C4
	.byte $03, $B0, $0C, $6D, $C2, $03, $AA, $C6, $AF, $30, $0D, $E8, $4C, $23, $B3, $ED
	.byte $C2, $03, $AA, $C6, $AF, $30, $01, $CA, $86, $B1, $A5, $B2, $CD, $C5, $03, $B0
	.byte $0C, $6D, $C3, $03, $AA, $C6, $BA, $30, $0D, $E8, $4C, $41, $B3, $ED, $C3, $03
	.byte $AA, $C6, $BA, $30, $01, $CA, $86, $B2, $A5, $AB, $38, $E9, $04, $D0, $17, $A9
	.byte $00, $8D, $8B, $00, $85, $B9, $A5, $C4, $C9, $02, $F0, $00, $A6, $C4, $E0, $02
	.byte $F0, $03, $4C, $86, $CE, $60, $85, $AB, $A5, $B6, $18, $69, $20, $85, $B6, $90
	.byte $0C, $A5, $B7, $49, $01, $85, $B7, $AA, $BD, $5F, $B2, $85, $B8, $A0, $00, $A2
	.byte $07, $A5, $B0, $18, $69, $70, $85, $B0, $90, $02, $A0, $01, $84, $B3, $B5, $BC
	.byte $18, $65, $B3, $29, $1F, $95, $BC, $20, $A5, $B3, $20, $5C, $B4, $CA, $10, $EE
	.byte $A6, $C4, $E0, $02, $F0, $03, $4C, $86, $CE, $60, $B5, $BC, $29, $0F, $A8, $B9
	.byte $4F, $B2, $85, $00, $A5, $AB, $A4, $B4, $20, $3D, $B4, $B5, $BC, $29, $18, $C9
	.byte $10, $90, $0B, $A9, $FF, $85, $00, $A5, $B1, $E5, $02, $4C, $D1, $B3, $A9, $01
	.byte $85, $00, $A5, $B1, $65, $02, $95, $9B, $85, $06, $A5, $B1, $85, $07, $20, $86
	.byte $B4, $A5, $05, $30, $52, $B5, $9B, $18, $69, $08, $85, $09, $85, $06, $20, $86
	.byte $B4, $A5, $05, $30, $42, $B5, $BC, $18, $69, $08, $29, $0F, $A8, $B9, $4F, $B2
	.byte $85, $00, $A5, $AB, $A4, $B4, $20, $3D, $B4, $B5, $BC, $38, $E9, $08, $29, $18
	.byte $C9, $10, $90, $0B, $A9, $FF, $85, $00, $A5, $B2, $E5, $02, $4C, $22, $B4, $A9
	.byte $01, $85, $00, $A5, $B2, $65, $02, $95, $A3, $85, $06, $A5, $B2, $85, $07, $20
	.byte $86, $B4, $A5, $05, $30, $01, $60, $A9, $F8, $95, $A3, $A9, $00, $95, $9B, $85
	.byte $09, $60, $85, $01, $A9, $00, $85, $02, $85, $03, $06, $03, $26, $02, $06, $00
	.byte $90, $0B, $A5, $03, $18, $65, $01, $85, $03, $90, $02, $E6, $02, $88, $D0, $EA
	.byte $60, $8A, $0A, $0A, $0A, $A8, $B5, $A3, $99, $98, $02, $99, $9C, $02, $A5, $B8
	.byte $99, $99, $02, $99, $9D, $02, $A9, $03, $99, $9A, $02, $A9, $C3, $99, $9E, $02
	.byte $B5, $9B, $99, $9B, $02, $A5, $09, $99, $9F, $02, $60, $A5, $06, $45, $07, $29
	.byte $80, $F0, $0E, $A5, $00, $10, $06, $A5, $06, $30, $0B, $10, $04, $A5, $06, $10
	.byte $05, $A9, $01, $85, $05, $60, $A9, $FF, $85, $05, $60, $86, $03, $85, $04, $38
	.byte $E5, $03, $85, $00, $A5, $04, $C5, $03, $B0, $08, $A5, $00, $49, $FF, $69, $01
	.byte $85, $00, $A9, $00, $85, $02, $A0, $07, $06, $02, $26, $00, $2A, $B0, $04, $C9
	.byte $17, $90, $04, $E9, $17, $E6, $02, $88, $10, $EE, $A6, $02, $60
sub_11_B4D8:
	LDX $0726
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
	LDX $0726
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
	LDY $75,X
	LDX #$01
	JSR sub_10_D32D
	INC $0598
	LDA $0598
	LSR A
	BCC sub_11_B612
loc_11_B63F:
	LDX $0726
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
	LDY $75,X
	LDA $7D,X
	TAX
	PLA
	JSR sub_10_D32D
loc_11_B660:
	LDY #$54
	LDX $0726
	LDA $75,X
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
	LDX $0729
	CPX #$08
	BNE loc_11_B6DD
	LDY #$00
	BPL loc_11_B70C
loc_11_B6DD:
	CPX #$07
	BNE loc_11_B6EF
	LDY $0726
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
	STA $0719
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
	LDX $0726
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
	LDA $0726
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
	JMP loc_11_B7B6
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
loc_11_B7B6:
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
