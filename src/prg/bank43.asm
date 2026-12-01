; Bank 43 ($2B), mapped at $A000-$BFFF
; ROM file offset $56010

.segment "PRG43"

	.byte $01, $00, $07, $00, $00, $01, $01, $00, $00, $00, $00, $00, $00, $01, $00, $07
	.byte $00, $00, $01, $00, $00, $00, $07, $03, $00
sub_43_A019:
	LDA #$00
	STA $0693
	LDX #$07
loc_43_A020:
	STX $CD
	JSR sub_43_A029
	DEX
	BPL loc_43_A020
loc_43_A028:
	RTS
sub_43_A029:
	LDA $0443,X
	BEQ loc_43_A028
	LDA $05DE
	BEQ loc_43_A050
	LDA $CE
	BNE loc_43_A050
	LDA $05B5,X
	CLC
	ADC $7952
	STA $05B5,X
	LDA $05AD,X
	CLC
	ADC $7953
	STA $05AD,X
	BCC loc_43_A050
	INC $0450,X
loc_43_A050:
	LDY $CE
	BNE loc_43_A05C
	LDY $06AC,X
	BEQ loc_43_A05C
	DEC $06AC,X
loc_43_A05C:
	LDA #$00
	STA $04B5,X
	LDY $0443,X
	LDA dat_62_9FFF,Y
	AND #$04
	BNE loc_43_A0B5
	LDA dat_62_9FFF,Y
	AND #$02
	BNE loc_43_A07E
	LDA $05B5,X
	SEC
	SBC $FD
	CMP #$F8
	BCS loc_43_A0B2
	BCC loc_43_A081
loc_43_A07E:
	JSR sub_43_AE5F
loc_43_A081:
	LDA $05AD,X
	CLC
	ADC #$10
	PHA
	LDA $0450,X
	ADC #$00
	STA $00
	PLA
	CMP $0536
	LDA $00
	SBC $0535
	STA $0D
	BEQ loc_43_A0D8
	LDY $0443,X
	LDA dat_62_9FFF,Y
	AND #$01
	BEQ loc_43_A0B2
	LDA $04B5,X
	ORA #$01
	STA $04B5,X
	LDA $0D
	BMI loc_43_A0D8
loc_43_A0B2:
	JMP loc_43_A9F9
loc_43_A0B5:
	LDA $03D6
	BNE loc_43_A0D8
	TXA
	CLC
	ADC $15
	LSR A
	BCS loc_43_A0D8
	AND #$01
	STA $01
	JSR sub_43_AFBF
	BPL loc_43_A0D8
	LDY $069C,X
	LDA $7A3C,Y
	AND #$7F
	STA $7A3C,Y
	JMP loc_43_A9F9
loc_43_A0D8:
	LDA $0443,X
	JSR sub_63_FE5F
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
	.byte $3A, $A2, $22, $A3, $E2, $AB, $22, $A3, $AF, $A1, $1A, $A1, $93, $AC, $E8, $AF
	.byte $9D, $B0, $55, $B2, $49, $4F, $49, $4F, $03, $43, $03, $03, $A9, $12, $8D, $1D
	.byte $07, $20, $83, $A1, $A5, $CE, $D0, $39, $BD, $AD, $05, $18, $69, $08, $9D, $AD
	.byte $05, $BD, $B5, $05, $38, $E9, $08, $9D, $B5, $05, $20, $6B, $AD, $90, $22, $BD
	.byte $AD, $05, $29, $F0, $18, $69, $05, $9D, $AD, $05, $BD, $B5, $05, $29, $F0, $69
	.byte $0B, $9D, $B5, $05, $20, $F9, $A9, $A0, $01, $B9, $1A, $04, $F0, $04, $88, $10
	.byte $F8, $60, $A9, $01, $99, $1A, $04, $BD, $B5, $05, $38, $E9, $08, $38, $E5, $FD
	.byte $99, $20, $04, $BD, $AD, $05, $18, $69, $04, $ED, $36, $05, $99, $1D, $04, $A9
	.byte $17, $99, $2C, $04, $60, $20, $DD, $AC, $20, $53, $A6, $A9, $B7, $99, $01, $02
	.byte $A5, $15, $4A, $4A, $29, $03, $99, $02, $02, $4C, $96, $A9, $60, $01, $FF, $10
	.byte $F0, $00, $01, $02, $03, $04, $05, $06, $07, $08, $07, $06, $05, $04, $03, $02
	.byte $01, $A5, $CE, $D0, $49, $A5, $15, $29, $07, $D0, $30, $BD, $A4, $06, $29, $01
	.byte $A8, $BD, $BD, $05, $18, $79, $9B, $A1, $9D, $BD, $05, $D9, $9D, $A1, $D0, $03
	.byte $FE, $A4, $06, $BD, $9C, $06, $29, $01, $A8, $BD, $C5, $05, $18, $79, $9B, $A1
	.byte $9D, $C5, $05, $D9, $9D, $A1, $D0, $03, $FE, $9C, $06, $20, $19, $AD, $BD, $BD
	.byte $05, $10, $08, $20, $6B, $AD, $BD, $03, $7A, $F0, $03, $20, $3D, $AD, $BD, $AC
	.byte $06, $F0, $36, $C9, $30, $B0, $04, $29, $02, $D0, $2D, $20, $DD, $AC, $20, $53
	.byte $A6, $AD, $5B, $05, $4A, $29, $0F, $AA, $B9, $00, $02, $18, $7D, $9F, $A1, $99
	.byte $00, $02, $8A, $A6, $CD, $C9, $08, $A9, $B5, $90, $02, $A9, $B7, $99, $01, $02
	.byte $A9, $01, $99, $02, $02, $4C, $96, $A9, $60, $4C, $F9, $A9, $BD, $A4, $06, $20
	.byte $5F, $FE, $44, $A2, $8F, $A2, $AD, $61, $05, $F0, $41, $24, $18, $50, $3D, $20
	.byte $2C, $AE, $A5, $0E, $C9, $F8, $90, $34, $20, $45, $AE, $A5, $0E, $18, $69, $04
	.byte $C9, $08, $B0, $28, $FE, $A4, $06, $A9, $21, $9D, $AC, $06, $A9, $A0, $8D, $F2
	.byte $04, $A9, $30, $8D, $44, $05, $BD, $B5, $05, $38, $E5, $90, $18, $69, $10, $85
	.byte $BD, $AD, $D6, $03, $D0, $06, $2A, $2A, $29, $01, $85, $5B, $60, $30, $31, $32
	.byte $31, $BD, $AC, $06, $D0, $06, $A9, $00, $9D, $A4, $06, $60, $29, $07, $D0, $47
	.byte $BD, $AC, $06, $38, $E9, $02, $4A, $4A, $4A, $A8, $BD, $B5, $05, $8D, $21, $05
	.byte $BD, $A5, $05, $8D, $20, $05, $BD, $AD, $05, $8D, $23, $05, $BD, $50, $04, $8D
	.byte $22, $05, $B9, $8B, $A2, $8D, $5A, $05, $C0, $02, $D0, $1B, $AD, $7E, $05, $49
	.byte $01, $8D, $7E, $05, $A9, $D1, $85, $67, $A9, $AC, $85, $68, $A9, $08, $20, $74
	.byte $FE, $A5, $EF, $49, $40, $85, $EF, $A5, $90, $85, $00, $A9, $AE, $85, $67, $A9
	.byte $BE, $85, $68, $A9, $08, $20, $74, $FE, $AD, $D6, $03, $D0, $26, $A9, $00, $85
	.byte $01, $A5, $90, $38, $E5, $00, $F0, $1B, $85, $00, $10, $02, $C6, $01, $A5, $FD
	.byte $18, $65, $00, $85, $FD, $A5, $12, $65, $01, $85, $12, $10, $06, $A9, $00, $85
	.byte $FD, $85, $12, $60, $A5, $CE, $D0, $21, $FE, $9C, $06, $20, $09, $A5, $BD, $43
	.byte $04, $C9, $13, $D0, $14, $BD, $BD, $05, $30, $04, $C9, $70, $B0, $0B, $BD, $A4
	.byte $06, $D0, $03, $FE, $BD, $05, $FE, $BD, $05, $20, $DD, $AC, $BD, $43, $04, $C9
	.byte $13, $D0, $40, $BD, $A4, $06, $F0, $25, $20, $53, $A6, $A9, $4B, $99, $01, $02
	.byte $A9, $03, $85, $00, $BD, $AC, $06, $F0, $05, $4A, $29, $03, $85, $00, $AD, $5B
	.byte $05, $0A, $0A, $0A, $0A, $29, $C0, $05, $00, $99, $02, $02, $60, $20, $C5, $A6
	.byte $A9, $75, $99, $01, $02, $99, $05, $02, $A9, $03, $99, $02, $02, $A9, $43, $99
	.byte $06, $02, $60, $BD, $BD, $05, $C9, $20, $30, $0E, $20, $F9, $A9, $EE, $D3, $03
	.byte $20, $94, $C4, $A9, $89, $4C, $C6, $A5, $20, $53, $A6, $B9, $03, $02, $18, $69
	.byte $04, $99, $03, $02, $BD, $9C, $06, $4A, $4A, $29, $03, $AA, $BD, $12, $A1, $99
	.byte $01, $02, $BD, $16, $A1, $99, $02, $02, $A6, $CD, $60
dat_43_A3C9:
	.byte $07, $03, $01, $00
loc_43_A3CD:
	LDA $06A4,X
	BNE loc_43_A405
	LDA $06AC,X
	BEQ loc_43_A406
	LSR A
	LSR A
	LSR A
	LSR A
	AND #$03
	TAY
	LDA $15
	AND dat_43_A3C9,Y
	BNE loc_43_A3EB
	JSR sub_43_AD19
	JSR sub_43_AD3D
loc_43_A3EB:
	JSR sub_43_ACDD
	JSR sub_43_A653
	LDA #$73
	STA $0201,Y
	LDA $055B
	LSR A
	LSR A
	NOP
	CLC
	ADC $CD
	AND #$03
	STA $0202,Y
	RTS
loc_43_A405:
	RTS
loc_43_A406:
	JMP loc_43_A9F9
loc_43_A409:
	LDA #$1B
	STA $071E
	LDA $CE
	BNE loc_43_A465
	LDA $058D,X
	BEQ loc_43_A41F
	LDA $15
	LSR A
	BCC loc_43_A41F
	DEC $058D,X
loc_43_A41F:
	LDA $06A4,X
	BEQ loc_43_A459
	LDY $069C,X
	LDA $0647,Y
	CMP #$02
	BNE loc_43_A44F
	LDA $0657,Y
	CMP #$67
	BNE loc_43_A44F
	LDA a:$009A,Y
	CMP #$4F
	BCC loc_43_A44F
	LDA $055B
	INC $05B5,X
	AND #$02
	BNE loc_43_A44C
	DEC $05B5,X
	DEC $05B5,X
loc_43_A44C:
	JMP loc_43_A465
loc_43_A44F:
	LDA #$00
	STA $06A4,X
	LDA #$C0
	STA $058D,X
loc_43_A459:
	LDA $15
	AND #$03
	BNE loc_43_A465
	JSR sub_43_AD19
	JSR sub_43_AD3D
loc_43_A465:
	LDA $058D,X
	BNE loc_43_A46D
	JMP loc_43_A9F9
loc_43_A46D:
	CMP #$30
	BCS loc_43_A47A
	TXA
	ASL A
	ADC $058D,X
	AND #$02
	BNE loc_43_A497
loc_43_A47A:
	JSR sub_43_ACDD
	JSR sub_43_A653
	LDA $055B
	LSR A
	LSR A
	LSR A
	LDA #$D9
	BCC loc_43_A48C
	LDA #$DB
loc_43_A48C:
	STA $0201,Y
	LDA #$01
	STA $0202,Y
	JMP sub_43_A996
loc_43_A497:
	RTS
dat_43_A498:
	.byte $00, $01, $00, $FF
loc_43_A49C:
	LDA $CE
	BNE loc_43_A4DF
	LDA $06AC,X
	BNE loc_43_A4A8
	JMP loc_43_A9F9
loc_43_A4A8:
	LDA $06A4,X
	BNE loc_43_A4CD
	JSR sub_43_AD3D
	LDA $05BD,X
	BMI loc_43_A4BF
	SEC
	SBC #$07
	STA $05BD,X
	BPL loc_43_A4CA
	BMI loc_43_A4C7
loc_43_A4BF:
	CLC
	ADC #$07
	STA $05BD,X
	BMI loc_43_A4CA
loc_43_A4C7:
	INC $06A4,X
loc_43_A4CA:
	JMP loc_43_A4DF
loc_43_A4CD:
	INC $069C,X
	LDA $069C,X
	AND #$30
	BEQ loc_43_A4DF
	DEC $05AD,X
	BNE loc_43_A4DF
	DEC $0450,X
loc_43_A4DF:
	LDA $055B
	AND #$0C
	LSR A
	LSR A
	TAY
	LDA dat_43_A498,Y
	STA $00
	JSR sub_43_ACDD
	JSR sub_43_A653
	LDA $05B5,X
	CLC
	ADC $00
	SEC
	SBC $FD
	STA $0203,Y
	LDA #$17
	STA $0201,Y
	LDA #$01
	STA $0202,Y
	RTS
sub_43_A509:
	JSR sub_43_AD19
	JSR sub_43_AD3D
	LDA $05BD,X
	BMI loc_43_A518
	CMP #$6E
	BCS loc_43_A51E
loc_43_A518:
	INC $05BD,X
	INC $05BD,X
loc_43_A51E:
	RTS
dat_43_A51F:
	.byte $10, $00
dat_43_A521:
	.byte $10, $20
loc_43_A523:
	LDA #$36
	STA $071D
	LDA $CE
	BNE loc_43_A53D
	JSR sub_43_A509
	JSR sub_43_A5F1
	LDA $06A4,X
	BNE loc_43_A53D
	DEC $05BD,X
	DEC $05BD,X
loc_43_A53D:
	JSR sub_43_ACDD
	BNE loc_43_A51E
	JSR sub_43_A6C5
	LDA #$03
	STA $0202,Y
	STA $0206,Y
	LDA #$AF
	STA $0205,Y
	LDA #$AD
	STA $0201,Y
	LDA $06A4,X
	ORA a:$00F1
	ORA $0579
	BNE loc_43_A5C0
	LDY #$00
	LDA $ED
	BEQ loc_43_A56E
	LDA $0565
	BNE loc_43_A56E
	INY
loc_43_A56E:
	LDA $05AD,X
	SEC
	SBC $A2
	SEC
	SBC dat_43_A51F,Y
	CMP dat_43_A521,Y
	BCS loc_43_A5C0
	LDA $05B5,X
	CLC
	ADC #$08
	SEC
	SBC $90
	CMP #$14
	BCS loc_43_A5C0
	LDA $0541
	BNE loc_43_A5A1
	LDA $CF
	BMI loc_43_A5BD
	LDA $05AD,X
	SEC
	SBC $0536
	SEC
	SBC #$13
	CMP $B4
	BCC loc_43_A5BD
loc_43_A5A1:
	LDA #$01
	STA $06A4,X
	LDA #$00
	STA $05C5,X
	STA $05BD,X
	LDA #$D0
	STA $CF
	LDA $04F1
	ORA #$08
	STA $04F1
	JMP loc_43_A5C1
loc_43_A5BD:
	JMP loc_43_A9CD
loc_43_A5C0:
	RTS
loc_43_A5C1:
	JSR $C494
	LDA #$85
	CLC
	ADC $05D4
	STA $0790,Y
	INC $05D4
	LDA #$30
	STA $0795,Y
	LDA $05AD,X
	SEC
	SBC $0536
	SBC #$06
	CMP #$C0
	BCC loc_43_A5E4
	LDA #$05
loc_43_A5E4:
	STA $079A,Y
	LDA $05B5,X
	SEC
	SBC $FD
	STA $079F,Y
	RTS
sub_43_A5F1:
	LDA $05DC
	BEQ loc_43_A60C
	LDY #$00
	LDA $0779
	BPL loc_43_A5FE
	DEY
loc_43_A5FE:
	CLC
	ADC $05AD,X
	STA $05AD,X
	TYA
	ADC $0450,X
	STA $0450,X
loc_43_A60C:
	RTS
dat_43_A60D:
	.byte $A1, $95, $9F, $95
dat_43_A611:
	.byte $02, $82, $02, $02
loc_43_A615:
	LDA $CE
	BNE loc_43_A62A
	JSR sub_43_A5F1
	JSR sub_43_AD19
	LDA $05BD,X
	BEQ loc_43_A627
	INC $05BD,X
loc_43_A627:
	JSR sub_43_AD3D
loc_43_A62A:
	JSR sub_43_A996
	JSR sub_43_ACDD
	BNE loc_43_A666
	LDA $05C5,X
	AND #$80
	STA $00
	LDA $055B
	LSR A
	CLC
	ADC $CD
	AND #$03
	TAX
	LDA dat_43_A60D,X
	STA $0201,Y
	LDA dat_43_A611,X
	EOR $00
	STA $0202,Y
	LDX $CD
sub_43_A653:
	LDA $05AD,X
	SEC
	SBC $0536
	STA $0200,Y
	LDA $05B5,X
	SEC
	SBC $FD
	STA $0203,Y
loc_43_A666:
	RTS
loc_43_A667:
	LDA $CE
	BNE loc_43_A671
	JSR sub_43_AD19
	JSR sub_43_AD3D
loc_43_A671:
	JSR sub_43_ACDD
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
	STA $0201,Y
	LDX $CD
	JSR sub_43_A653
	TXA
	LSR A
	ROR A
	AND #$80
	STA $00
	LDA $15
	LSR A
	LSR A
	LSR A
	ROR A
	AND #$80
	ORA #$01
	EOR $00
	STA $0202,Y
	JMP sub_43_A996
	.byte $60
loc_43_A6A8:
	JSR sub_43_A509
	JSR sub_43_ACDD
	LDA #$02
	STA $0202,Y
	STA $0206,Y
	TXA
	ASL A
	TAX
	LDA #$A9
	STA $0201,Y
	LDA #$AB
	STA $0205,Y
	LDX $CD
sub_43_A6C5:
	JSR sub_43_A653
	LDA $0200,Y
	STA $0204,Y
	LDA $0203,Y
	CLC
	ADC #$08
	STA $0207,Y
	RTS
	.byte $20, $C5, $A6, $BD, $B5, $04, $8D, $1B, $7C, $0E, $1B, $7C, $90, $05, $A9, $F8
	.byte $99, $00, $02, $0E, $1B, $7C, $90, $05, $A9, $F8, $99, $04, $02, $60
loc_43_A6F6:
	LDA $CE
	BNE loc_43_A70A
	LDA $06A4,X
	AND #$01
	BEQ loc_43_A707
	JSR sub_43_A509
	JMP loc_43_A70A
loc_43_A707:
	JSR sub_43_AD19
loc_43_A70A:
	JSR sub_43_ACDD
	LDA $06A4,X
	AND #$02
	BNE loc_43_A741
	JSR sub_43_A722
	LDA $06A4,X
	AND #$01
	BNE loc_43_A721
loc_43_A71E:
	JMP sub_43_A996
loc_43_A721:
	RTS
sub_43_A722:
	LDA #$95
	STA $0201,Y
	STA $0205,Y
	JSR sub_43_A6C5
	LDA $055B
	LSR A
	LSR A
	LSR A
	ROR A
	AND #$80
	ORA #$02
	STA $0202,Y
	EOR #$C0
	STA $0206,Y
	RTS
loc_43_A741:
	LDA #$91
	STA $0201,Y
	STA $0205,Y
	JSR sub_43_A6C5
loc_43_A74C:
	LDA #$03
	STA $0202,Y
	EOR #$40
	STA $0206,Y
	BNE loc_43_A71E
dat_43_A758:
	ORA ($FF,X)
dat_43_A75A:
	BPL loc_43_A74C
dat_43_A75C:
	.byte $00, $04, $08, $0C, $10, $14, $18, $1C, $20, $24
loc_43_A766:
	LDA #$4F
	STA $071E
	LDA $CE
	BEQ loc_43_A772
	JMP loc_43_A834
loc_43_A772:
	LDA $06A4,X
	BNE loc_43_A77A
	JMP loc_43_A806
loc_43_A77A:
	BPL loc_43_A782
	JSR sub_43_A509
	JMP loc_43_A834
loc_43_A782:
	LDY $0541
	BNE loc_43_A7A7
	LDY $056B
	BNE loc_43_A7A7
	INC $0693
	CMP #$05
	BCS loc_43_A79C
	LDA $15
	AND #$0F
	BNE loc_43_A79C
	INC $06A4,X
loc_43_A79C:
	LDA $18
	AND #$FF
	BEQ loc_43_A7BD
	DEC $06A4,X
	BNE loc_43_A7BD
loc_43_A7A7:
	LDA #$FF
	STA $06A4,X
	LDA #$E0
	STA $05BD,X
	LDA #$08
	LDY $077C,X
	BPL loc_43_A7BA
	LDA #$F8
loc_43_A7BA:
	STA $05C5,X
loc_43_A7BD:
	INC $069C,X
	LDA $069C,X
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
	LDY $ED
	BNE loc_43_A7DF
loc_43_A7DB:
	LSR A
	CLC
	ADC #$08
loc_43_A7DF:
	ADC $A2
	STA $05AD,X
	LDA $87
	ADC #$00
	STA $0450,X
	LDA $069C,X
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
	ADC $90
	STA $05B5,X
	JMP loc_43_A834
loc_43_A806:
	JSR sub_43_AD19
	JSR sub_43_AD3D
	LDA $05BD,X
	CMP #$10
	BPL loc_43_A816
	INC $05BD,X
loc_43_A816:
	LDA $15
	AND #$00
	BNE loc_43_A834
	LDA $069C,X
	AND #$01
	TAY
	LDA $05C5,X
	CLC
	ADC dat_43_A758,Y
	STA $05C5,X
	CMP dat_43_A75A,Y
	BNE loc_43_A834
	INC $069C,X
loc_43_A834:
	JSR sub_43_ACDD
	BNE loc_43_A874
	LDA $06A4,X
	BEQ loc_43_A84F
	BMI loc_43_A84F
	TXA
	ASL A
	ASL A
	ASL A
	ASL A
	EOR $069C,X
	AND #$10
	BEQ loc_43_A84F
	LDY dat_43_A75C,X
loc_43_A84F:
	JSR sub_43_A653
	LDA #$FF
	STA $0201,Y
	LDX #$03
	LDA $055B
	AND #$08
	BEQ loc_43_A862
	LDX #$43
loc_43_A862:
	TXA
	STA $0202,Y
	LDX $CD
	LDA $06A4,X
	BEQ loc_43_A875
	BPL loc_43_A874
	LDA #$83
	STA $0202,Y
loc_43_A874:
	RTS
loc_43_A875:
	JMP sub_43_A996
dat_43_A878:
	.byte $08, $F8, $08, $F8, $10, $F8, $FC, $1C
dat_43_A880:
	.byte $03, $03, $03, $03, $FA, $FA, $14, $14
dat_43_A888:
	.byte $12, $0A, $00, $00
dat_43_A88C:
	.byte $10, $16, $10, $16, $00, $10
loc_43_A892:
	LDA $CE
	BEQ loc_43_A899
	JMP sub_43_A932
loc_43_A899:
	LDA $06A4,X
	AND #$0F
	BNE loc_43_A8A3
	JMP loc_43_A92C
loc_43_A8A3:
	DEC $06A4,X
	LDA $06A4,X
	LSR A
	LSR A
	LSR A
	LSR A
	TAY
	STY $01
	LDA $0647,Y
	CMP #$02
	BNE loc_43_A8BE
	LDA $0637,Y
	AND #$C0
	BEQ loc_43_A8C1
loc_43_A8BE:
	JMP loc_43_A9F9
loc_43_A8C1:
	LDA $065F,Y
	AND #$40
	STA $02
	ASL A
	ASL A
	ROL A
	AND #$01
	STA $00
	LDA $0443,X
	CMP #$01
	BEQ loc_43_A8DA
	INC $00
	INC $00
loc_43_A8DA:
	LDA $0657,Y
	CMP #$86
	BNE loc_43_A8E8
	LDA $00
	CLC
	ADC #$04
	STA $00
loc_43_A8E8:
	LDA $0657,Y
	CMP #$05
	BNE loc_43_A8F6
	LDA $00
	CLC
	ADC #$06
	STA $00
loc_43_A8F6:
	LDA a:$0091,Y
	LDY $00
	CLC
	ADC dat_43_A878,Y
	STA $05B5,X
	LDY $01
	LDA a:$00A3,Y
	CLC
	LDY $00
	ADC dat_43_A880,Y
	STA $05AD,X
	LDA #$00
	LDY $05C5,X
	BMI loc_43_A919
	LDA #$40
loc_43_A919:
	CMP $02
	BEQ loc_43_A929
	LDA $05C5,X
	JSR $DF3B
	STA $05C5,X
	INC $058D,X
loc_43_A929:
	JMP sub_43_A932
loc_43_A92C:
	INC $069C,X
	JSR sub_43_A509
sub_43_A932:
	JSR sub_43_ACDD
	BEQ loc_43_A938
	RTS
loc_43_A938:
	STY $01
	LDA $05C5,X
	LDY $0443,X
	CPY #$01
	BEQ loc_43_A946
	EOR #$80
loc_43_A946:
	LSR A
	AND #$40
	STA $00
	CPY #$01
	BNE loc_43_A957
	LDY $01
	JSR sub_43_AA90
	JMP loc_43_A984
loc_43_A957:
	LDY $01
	LDA $069C,X
	AND #$0C
	LSR A
	LSR A
	TAX
	LDA $00
	EOR dat_43_AB01,X
	ORA #$01
	STA $0202,Y
	STA $0206,Y
	LDA $00
	BEQ loc_43_A974
	INX
	INX
loc_43_A974:
	TXA
	AND #$03
	TAX
	LDA dat_43_AB05,X
	STA $0201,Y
	LDA dat_43_AB07,X
	STA $0205,Y
loc_43_A984:
	LDX $CD
	JSR sub_43_A6C5
	LDA $06A4,X
	AND #$0F
	BNE loc_43_A9EE
	LDA $04B5,X
	BEQ sub_43_A996
	RTS
sub_43_A996:
	TXA
	CLC
	ADC $15
	LSR A
	BCC loc_43_A9EE
	LDA $06CC
	ASL A
	TAY
	LDA $ED
	BEQ loc_43_A9AC
	LDA $0565
	BNE loc_43_A9AC
	INY
loc_43_A9AC:
	LDA $05AD,X
	CLC
	ADC #$08
	SEC
	SBC $A2
	SEC
	SBC dat_43_A888,Y
	CMP dat_43_A88C,Y
	BCS loc_43_AA23
	LDA $05B5,X
	CLC
	ADC #$06
	SEC
	SBC $90
	SBC #$00
	CMP #$10
	BCS loc_43_AA23
loc_43_A9CD:
	LDA $0540
	ORA $0570
	ORA $CE
	ORA a:$00F1
	ORA $0579
	ORA $057D
	ORA $0D
	BNE loc_43_AA23
	LDA $0443,X
	CMP #$06
	BNE loc_43_A9EF
	LDA #$05
	STA $06A4,X
loc_43_A9EE:
	RTS
loc_43_A9EF:
	LDA $0541
	BNE loc_43_AA14
	JSR $DBCB
	SEC
	RTS
loc_43_A9F9:
	LDY $0443,X
	LDA dat_62_9FFF,Y
	AND #$04
	BEQ loc_43_AA0E
	LDY $069C,X
	LDA $7A3C,Y
	AND #$7F
	STA $7A3C,Y
loc_43_AA0E:
	LDA #$00
	STA $0443,X
	RTS
loc_43_AA14:
	LDA #$08
	STA $04F1
loc_43_AA19:
	LDA #$16
	STA $0443,X
	LDA #$1F
	STA $06A4,X
loc_43_AA23:
	CLC
	RTS
	.byte $BD, $AD, $05, $18, $69, $08, $38, $E5, $00, $C9, $10, $B0, $11, $BD, $B5, $05
	.byte $18, $69, $06, $38, $E5, $01, $E9, $00, $C5, $02, $B0, $02, $38, $60, $18, $60
	.byte $48, $84, $0E, $20, $94, $C4, $68, $99, $90, $07, $BD, $AD, $05, $38, $ED, $36
	.byte $05, $38, $E9, $10, $C9, $C0, $90, $02, $A9, $05, $99, $9A, $07, $BD, $B5, $05
	.byte $38, $E5, $FD, $99, $9F, $07, $A9, $30, $99, $95, $07, $A4, $0E, $60
dat_43_AA73:
	.byte $00, $40, $40, $C0, $C0, $80, $80, $00
dat_43_AA7B:
	.byte $A1, $A3, $B9, $B9
dat_43_AA7F:
	.byte $A3, $A1, $AF, $AF, $A1, $A3, $B9, $B9
dat_43_AA87:
	.byte $40, $C0, $80, $00
dat_43_AA8B:
	.byte $00
dat_43_AA8C:
	.byte $06, $06, $00, $00
sub_43_AA90:
	LDA $05A5,X
	BEQ loc_43_AACB
	LDA $069C,X
	LSR A
	LSR A
	AND #$03
	TAX
	LDA dat_43_AA8C,X
	BIT $02
	BVC loc_43_AAA6
	EOR #$06
loc_43_AAA6:
	CLC
	ADC $01
	STA $0203,Y
	LDA dat_43_AA8B,X
	CLC
	ADC $0200,Y
	STA $0200,Y
	LDA #$D7
	STA $0201,Y
	LDA $02
	EOR dat_43_AA87,X
	ORA #$02
	STA $0202,Y
	LDA #$71
	STA $0205,Y
	RTS
loc_43_AACB:
	LDA $069C,X
	AND #$1C
	LSR A
	LSR A
	TAX
	LDA $00
	EOR dat_43_AA73,X
	ORA #$01
	STA $0202,Y
	STA $0206,Y
	LDA $00
	BEQ loc_43_AAE8
	INX
	INX
	INX
	INX
loc_43_AAE8:
	TXA
	AND #$07
	TAX
	LDA dat_43_AA7B,X
	STA $0201,Y
	LDA dat_43_AA7F,X
	STA $0205,Y
	RTS
dat_43_AAF9:
	.byte $01, $FF
dat_43_AAFB:
	.byte $20, $E0
dat_43_AAFD:
	.byte $01, $FF
dat_43_AAFF:
	.byte $12, $EE
dat_43_AB01:
	.byte $C0, $C0, $00, $00
dat_43_AB05:
	.byte $8B, $8F
dat_43_AB07:
	.byte $89, $8D, $8B, $8F
loc_43_AB0B:
	LDA #$4E
	STA $071D
	LDA $CE
	BEQ loc_43_AB17
	JMP sub_43_A932
loc_43_AB17:
	LDA $06A4,X
	AND #$0F
	BEQ loc_43_AB21
	JMP loc_43_A8A3
loc_43_AB21:
	INC $069C,X
	LDA $04E3
	AND #$04
	BNE loc_43_AB33
	LDA $04F3
	ORA #$04
	STA $04F3
loc_43_AB33:
	LDA $058D,X
	BMI loc_43_AB64
	LDA $06AC,X
	BNE loc_43_AB64
	LDA $058D,X
	AND #$01
	TAY
	LDA $05C5,X
	CLC
	ADC dat_43_AAF9,Y
	STA $05C5,X
	CMP dat_43_AAFB,Y
	BNE loc_43_AB64
	LDA #$30
	STA $06AC,X
	INC $058D,X
	LDA $05A5,X
	BEQ loc_43_AB64
	LDA #$FF
	STA $058D,X
loc_43_AB64:
	LDA $15
	LSR A
	BCS loc_43_AB8A
	LDA $05A5,X
	CMP #$01
	BCC loc_43_AB75
	LDY $05BD,X
	BEQ loc_43_AB8A
loc_43_AB75:
	AND #$01
	TAY
	LDA $05BD,X
	CLC
	ADC dat_43_AAFD,Y
	STA $05BD,X
	CMP dat_43_AAFF,Y
	BNE loc_43_AB8A
	INC $05A5,X
loc_43_AB8A:
	JSR sub_43_AD19
	JSR sub_43_AD3D
	JSR sub_43_A932
	LDA $058D,X
	BPL loc_43_ABD9
	TXA
	CLC
	ADC $15
	LSR A
	BCS loc_43_ABD9
	LDA $06A4,X
	LSR A
	LSR A
	LSR A
	LSR A
	TAY
	LDA $0647,Y
	CMP #$02
	BNE loc_43_ABD9
	LDA $0657,Y
	CMP #$82
	BNE loc_43_ABD9
	LDA $05AD,X
	CLC
	ADC #$08
	SEC
	SBC a:$00A3,Y
	SEC
	SBC #$08
	CMP #$10
	BCS loc_43_ABD9
	LDA $05B5,X
	CLC
	ADC #$08
	SEC
	SBC a:$0091,Y
	SBC #$00
	CMP #$10
	BCS loc_43_ABD9
	JMP loc_43_A9F9
loc_43_ABD9:
	RTS
dat_43_ABDA:
	.byte $65, $67, $65, $67
dat_43_ABDE:
	.byte $01, $01, $C1, $C1
loc_43_ABE2:
	LDA $CE
	BNE loc_43_AC1D
	INC $069C,X
	LDA $0443,X
	CMP #$05
	BEQ loc_43_AC17
	CMP #$12
	BEQ loc_43_AC17
	JSR sub_43_A509
	LDA $05BD,X
	CMP #$30
	BPL loc_43_AC04
	INC $05BD,X
	INC $05BD,X
loc_43_AC04:
	LDA $0443,X
	CMP #$0C
	BNE loc_43_AC0E
	JSR sub_43_AD6B
loc_43_AC0E:
	JMP loc_43_AC1D
	.byte $20, $09, $A5, $4C, $1D, $AC
loc_43_AC17:
	JSR sub_43_AD19
	JSR sub_43_AD3D
loc_43_AC1D:
	JSR sub_43_ACDD
	BNE loc_43_AC8E
	JSR sub_43_A653
	LDA $0443,X
	CMP #$12
	BNE loc_43_AC51
	LDA $055B
	LSR A
	LSR A
	PHP
	LDA $071D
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
	STA $0201,Y
	LDA #$01
	JMP loc_43_AC6A
loc_43_AC51:
	LDA $05C5,X
	LSR A
	AND #$40
	PHA
	LDA $069C,X
	LSR A
	LSR A
	AND #$03
	TAX
	LDA dat_43_ABDA,X
	STA $0201,Y
	PLA
	EOR dat_43_ABDE,X
loc_43_AC6A:
	STA $0202,Y
	LDX $CD
	LDA $ED
	CMP #$06
	BNE loc_43_AC8B
	LDA $0565
	BEQ loc_43_AC8B
	LDA $0541
	PHA
	LDA #$10
	STA $0541
	JSR sub_43_A996
	PLA
	STA $0541
	RTS
loc_43_AC8B:
	JMP sub_43_A996
loc_43_AC8E:
	RTS
	.byte $47, $45, $43, $41, $BD, $A4, $06, $D0, $03, $4C, $F9, $A9, $A5, $CE, $D0, $03
	.byte $DE, $A4, $06, $20, $DD, $AC, $D0, $2C, $20, $C5, $A6, $AD, $5B, $05, $4A, $4A
	.byte $4A, $6A, $29, $80, $85, $00, $A9, $01, $05, $00, $99, $02, $02, $49, $C0, $99
	.byte $06, $02, $BD, $A4, $06, $4A, $4A, $4A, $AA, $BD, $8F, $AC, $99, $01, $02, $99
	.byte $05, $02, $A6, $CD
dat_43_ACD3:
	.byte $60, $08, $10, $00, $08, $10, $04, $0C, $14, $0C
sub_43_ACDD:
	LDY #$07
	CPX #$09
	BEQ loc_43_ACE9
	CPX #$03
	BCC loc_43_ACE9
	LDY #$08
loc_43_ACE9:
	LDA dat_43_ACD3,X
	CLC
	ADC $0584,Y
	TAY
	CPX #$00
	BNE loc_43_AD16
	JSR $D904
	BNE loc_43_AD16
	LDA $0443,X
	CMP #$04
	BEQ loc_43_AD16
	CMP #$05
	BEQ loc_43_AD16
	CMP #$06
	BEQ loc_43_AD16
	CMP #$00
	BEQ loc_43_AD16
	LDA $077C,X
	AND #$03
	ASL A
	ASL A
	ASL A
	TAY
loc_43_AD16:
	LDA $0D
	RTS
sub_43_AD19:
	LDA $05C5,X
	ASL A
	ASL A
	ASL A
	ASL A
	CLC
	ADC $059D,X
	STA $059D,X
	PHP
	LDA $05C5,X
	LSR A
	LSR A
	LSR A
	LSR A
	CMP #$08
	BCC loc_43_AD35
	ORA #$F0
loc_43_AD35:
	PLP
	ADC $05B5,X
	STA $05B5,X
	RTS
sub_43_AD3D:
	LDA $05BD,X
	ASL A
	ASL A
	ASL A
	ASL A
	CLC
	ADC $0595,X
	STA $0595,X
	PHP
	LDA $05BD,X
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
	ADC $05AD,X
	STA $05AD,X
	TYA
	ADC $0450,X
	STA $0450,X
	RTS
sub_43_AD6B:
	LDA #$01
	STA $7A03,X
	LDA $05AD,X
	CLC
	ADC #$0C
	STA $05
	AND #$F0
	STA $02
	LDA $0450,X
	ADC #$00
	PHA
	LDA $05B5,X
	CLC
	ADC #$04
	SEC
	SBC $FD
	CLC
	ADC $FD
	STA $04
	LDA $12
	ADC #$00
	ASL A
	TAY
	LDA dat_62_8000,Y
	STA $00
	PLA
	AND #$01
	CLC
	ADC dat_62_8001,Y
	STA $01
	LDA $04
	LSR A
	LSR A
	LSR A
	LSR A
	ORA $02
	TAY
	LDA ($00),Y
	PHA
	ASL A
	ROL A
	ROL A
	AND #$03
	TAY
	STY $01
	PLA
	STA $00
	CMP $7CE3,Y
	BCC loc_43_ADFF
	CMP $7CE7,Y
	BCC loc_43_ADEA
	LDA $0443,X
	CMP #$0C
	BEQ loc_43_ADCE
	SEC
	RTS
loc_43_ADCE:
	INC $06A4,X
	LDA $06A4,X
	CMP #$02
	BNE loc_43_ADDB
	JMP loc_43_AE21
loc_43_ADDB:
	DEC $05AD,X
	DEC $05AD,X
	DEC $05AD,X
loc_43_ADE4:
	LDA #$D4
	STA $05BD,X
loc_43_ADE9:
	RTS
loc_43_ADEA:
	LDA $0443,X
	CMP #$19
	BEQ loc_43_ADE9
	CMP #$0C
	CLC
	BNE loc_43_ADE9
	LDA $05
	AND #$0F
	CMP #$05
	BCC loc_43_ADE4
	RTS
loc_43_ADFF:
	LDA $0443,X
	CMP #$14
	CLC
	BNE loc_43_AE1B
	LDA $0556
	ASL A
	ASL A
	CLC
	ADC $01
	TAY
	LDA $C20A,Y
	CMP $00
	BCC loc_43_AE1A
	DEC $7A03,X
loc_43_AE1A:
	RTS
loc_43_AE1B:
	LDA #$00
	STA $06A4,X
	RTS
loc_43_AE21:
	LDA $04F1
	ORA #$02
	STA $04F1
	JMP loc_43_AA19
	.byte $BD, $B5, $05, $38, $E5, $90, $85, $0E, $BD, $A5, $05, $E5, $75, $4A, $66, $0E
	.byte $4A, $66, $0E, $0A, $29, $40, $85, $0F, $60, $BD, $AD, $05, $38, $E5, $A2, $85
	.byte $0E, $BD, $50, $04, $E5, $87, $85, $0F, $4A, $66, $0E, $4A, $66, $0E, $60
dat_43_AE5B:
	.byte $00, $08
dat_43_AE5D:
	.byte $80, $40
sub_43_AE5F:
	LDY #$01
loc_43_AE61:
	LDA $05B5,X
	CLC
	ADC dat_43_AE5B,Y
	STA $0E
	LDA $05A5,X
	ADC #$00
	STA $0F
	LDA $0E
	CMP $FD
	LDA $0F
	SBC $12
	BEQ loc_43_AE84
	LDA $04B5,X
	ORA dat_43_AE5D,Y
	STA $04B5,X
loc_43_AE84:
	DEY
	BPL loc_43_AE61
	RTS
dat_43_AE88:
	.byte $04
dat_43_AE89:
	.byte $C2
dat_43_AE8A:
	.byte $AC
dat_43_AE8B:
	.byte $B8
dat_43_AE8C:
	.byte $C5, $04, $22, $AB, $6C, $C5, $0D, $21, $AA, $42, $C1, $0E, $58, $AD, $47, $C1
	.byte $05, $BF, $A8, $42, $C0, $06, $4A, $AB, $57, $C2, $08, $C3, $BC, $93, $DB, $02
	.byte $6E, $AE, $9F, $C7, $02, $0F, $B5, $B9, $C7, $04, $81, $B5, $B5, $C9, $02, $38
	.byte $B2, $62, $C8, $02, $1D, $B0, $19, $C8, $02, $E1, $B2, $99, $C8, $04, $FB, $B5
	.byte $B6, $C8, $0A, $5F, $B6, $26, $CB, $05, $57, $AD, $BC, $CB, $05, $57, $AD, $81
	.byte $CD, $05, $57, $AD, $89, $CD, $07, $10, $B0, $F2, $D4, $03, $E7, $B3, $26, $D6
	.byte $05, $95, $B1, $65, $D6, $05, $0F, $B3, $AB, $D6, $08, $20, $B6, $CD, $DA
sub_43_AEFB:
	LDA $05B5,X
	SEC
	SBC $90
	STA $0E
	LDA $05A5,X
	SBC $75
	LSR A
	ROR $0E
	LSR A
	ROR $0E
	RTS
loc_43_AF0F:
	LDA $03C7
	BNE loc_43_AF74
	JSR sub_43_AEFB
	LDA $0E
	CMP #$04
	BPL loc_43_AF94
	CMP #$F9
	BMI loc_43_AF94
	LDA $058D,X
	BNE loc_43_AF74
	INC $058D,X
	LDA $06D7
	STA $06E1
	LDA $06D9
	STA $06DD
	LDA $06DA
	STA $06DE
	LDA $06DB
	STA $06DF
	LDA $06DC
	STA $06E0
	LDA $05AD,X
	BEQ loc_43_AF75
	ASL A
	ASL A
	CLC
	ADC $05AD,X
	SEC
	SBC #$05
	TAY
	LDA dat_43_AE88,Y
	STA $06D7
	LDA dat_43_AE89,Y
	STA $06D9
	LDA dat_43_AE8A,Y
	STA $06DA
	LDA dat_43_AE8B,Y
	STA $06DB
	LDA dat_43_AE8C,Y
	STA $06DC
loc_43_AF74:
	RTS
loc_43_AF75:
	LDA $070A
	STA $06D7
	LDA $7CED
	STA $06D9
	LDA $7CEE
	STA $06DA
	LDA $7CEF
	STA $06DB
	LDA $7CF0
	STA $06DC
	RTS
loc_43_AF94:
	LDA $058D,X
	BEQ loc_43_AF74
	DEC $058D,X
	LDA $06E1
	STA $06D7
	LDA $06DD
	STA $06D9
	LDA $06DE
	STA $06DA
	LDA $06DF
	STA $06DB
	LDA $06E0
	STA $06DC
	RTS
dat_43_AFBB:
	.byte $20, $D0
dat_43_AFBD:
	.byte $01, $FF
sub_43_AFBF:
	LDA $01
	STA $00
	TAY
	LDA $FD
	CLC
	ADC dat_43_AFBB,Y
	ROL $00
	CMP $05B5,X
	PHP
	LDA $12
	LSR $00
	ADC dat_43_AFBD,Y
	PLP
	SBC $05A5,X
	STA $00
	LDY $01
	BEQ loc_43_AFE5
	EOR #$80
	STA $00
loc_43_AFE5:
	LDA $00
	RTS
	.byte $AD, $D2, $03, $F0, $04, $CE, $D2, $03, $60, $A5, $CE, $D0, $F2, $A5, $1E, $C9
	.byte $04, $F0, $EC, $BD, $8D, $05, $D0, $66, $BD, $AD, $05, $20, $5F, $FE, $38, $B0
	.byte $38, $B0, $45, $B0, $45, $B0, $12, $B0, $26, $B0, $A5, $75, $C5, $22, $D0, $4E
	.byte $A5, $90, $C9, $E8, $90, $48, $A9, $00, $85, $BD, $85, $CF, $F0, $33, $A5, $75
	.byte $D0, $3C, $A5, $90, $C9, $11, $B0, $36, $A9, $00, $85, $BD, $85, $CF, $F0, $21
	.byte $20, $FB, $AE, $A5, $0E, $C9, $04, $10, $25, $C9, $FD, $30, $21, $BD, $AD, $05
	.byte $29, $01, $F0, $1B, $AD, $37, $05, $D0, $15, $A5, $B4, $29, $F0, $C9, $B0, $D0
	.byte $0D, $A9, $03, $8D, $60, $05, $FE, $8D, $05, $A9, $08, $8D, $D2, $03, $60, $A5
	.byte $87, $10, $FB, $D0, $EC, $20, $DD, $AC, $20, $D8, $A6, $A9, $85, $99, $01, $02
	.byte $A9, $87, $99, $05, $02, $A9, $02, $85, $00, $BD, $A4, $06, $C9, $EE, $D0, $04
	.byte $A9, $82, $85, $00, $A5, $00, $99, $02, $02, $99, $06, $02, $60, $00, $01, $00
	.byte $FF, $00, $00, $00, $FF, $AD, $CE, $00, $D0, $CB, $BD, $A4, $06, $C9, $EE, $F0
	.byte $31, $BC, $9C, $06, $B9, $47, $06, $C9, $00, $D0, $0F, $4C, $F9, $A9, $20, $6D
	.byte $B0, $A9, $00, $99, $02, $02, $99, $06, $02, $60, $C9, $06, $D0, $1A, $B9, $BE
	.byte $00, $9D, $C5, $05, $B9, $D0, $00, $C9, $80, $6A, $9D, $BD, $05, $A9, $EE, $9D
	.byte $A4, $06, $20, $09, $A5, $4C, $6D, $B0, $B9, $18, $05, $D0, $D1, $20, $6D, $B0
	.byte $A5, $15, $29, $08, $F0, $19, $B9, $02, $02, $09, $40, $99, $02, $02, $99, $06
	.byte $02, $B9, $01, $02, $48, $B9, $05, $02, $99, $01, $02, $68, $99, $05, $02, $20
	.byte $90, $A9, $BC, $9C, $06, $B9, $A3, $00, $38, $FD, $8D, $05, $9D, $AD, $05, $B9
	.byte $88, $00, $E9, $00, $9D, $50, $04, $B9, $91, $00, $85, $00, $B9, $76, $00, $85
	.byte $01, $A5, $15, $4A, $4A, $18, $65, $CD, $29, $03, $A8, $A5, $00, $18, $79, $95
	.byte $B0, $9D, $B5, $05, $A5, $01, $79, $99, $B0, $9D, $A5, $05, $A9, $08, $85, $02
	.byte $A0, $01, $B9, $0D, $7C, $38, $E9, $01, $C9, $02, $B0, $3B, $B9, $0F, $7C, $85
	.byte $00, $B9, $11, $7C, $85, $01, $20, $25, $AA, $90, $2C, $B9, $0D, $7C, $C9, $02
	.byte $F0, $05, $A9, $03, $99, $0D, $7C, $A5, $ED, $C9, $04, $D0, $09, $BC, $9C, $06
	.byte $A9, $FE, $99, $18, $05, $60, $20, $E5, $B1, $B9, $15, $7C, $0A, $A9, $0C, $90
	.byte $02, $A9, $F4, $9D, $C5, $05, $60, $88, $10, $B8, $A9, $10, $85, $02, $A0, $04
	.byte $B9, $47, $06, $C9, $04, $F0, $09, $C9, $05, $D0, $3E, $B9, $10, $05, $D0, $39
	.byte $B9, $A3, $00, $85, $00, $B9, $91, $00, $85, $01, $20, $25, $AA, $90, $2A, $20
	.byte $E5, $B1, $A9, $10, $99, $10, $05, $B9, $D5, $05, $18, $69, $05, $20, $45, $AA
	.byte $B9, $47, $06, $C9, $04, $D0, $08, $98, $AA, $20, $AF, $CE, $A6, $CD, $60, $B9
	.byte $D5, $05, $18, $69, $01, $99, $D5, $05, $60, $88, $10, $B4, $60, $98, $48, $A9
	.byte $CC, $9D, $BD, $05, $AD, $F1, $04, $09, $08, $8D, $F1, $04, $BC, $9C, $06, $B9
	.byte $6F, $06, $38, $E9, $10, $99, $6F, $06, $BD, $A4, $06, $30, $15, $48, $29, $0F
	.byte $85, $07, $68, $4A, $4A, $4A, $4A, $A8, $B9, $A4, $06, $29, $F0, $05, $07, $99
	.byte $A4, $06, $BD, $A4, $06, $29, $0F, $C9, $0F, $F0, $28, $A8, $BD, $A4, $06, $29
	.byte $F0, $85, $07, $B9, $A4, $06, $29, $0F, $05, $07, $99, $A4, $06, $BD, $A4, $06
	.byte $29, $0F, $C9, $0F, $F0, $0D, $AA, $BD, $8D, $05, $38, $E9, $10, $9D, $8D, $05
	.byte $4C, $35, $B2, $A6, $CD, $A9, $EE, $9D, $A4, $06, $68, $A8, $60, $20, $D8, $B2
	.byte $A5, $CE, $D0, $42, $BD, $9C, $06, $20, $5F, $FE, $68, $B2, $9F, $B2, $CC, $B2
	.byte $20, $96, $A9, $90, $06, $FE, $9C, $06, $4C, $B8, $B2, $20, $45, $AE, $10, $26
	.byte $20, $2C, $AE, $A5, $0E, $18, $69, $02, $C9, $04, $B0, $1A, $A9, $08, $8D, $F1
	.byte $04, $A9, $50, $9D, $AC, $06, $FE, $9C, $06, $A9, $00, $9D, $BD, $05, $BC, $A4
	.byte $06, $A9, $FF, $99, $06, $04, $60, $20, $96, $A9, $AD, $6E, $05, $D0, $11, $BD
	.byte $AC, $06, $F0, $0C, $FE, $BD, $05, $20, $3D, $AD, $20, $6B, $AD, $B0, $01, $60
	.byte $A9, $10, $9D, $AC, $06, $8D, $28, $7C, $AD, $F2, $04, $09, $08, $8D, $F2, $04
	.byte $FE, $9C, $06, $60, $20, $96, $A9, $BD, $AC, $06, $D0, $03, $4C, $F9, $A9, $60
	.byte $20, $DD, $AC, $20, $C5, $A6, $BD, $9C, $06, $29, $02, $0A, $18, $69, $B9, $99
	.byte $01, $02, $18, $69, $02, $99, $05, $02, $A9, $01, $99, $02, $02, $99, $06, $02
	.byte $60
	.res 3335, $FF
