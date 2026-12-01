; Bank 24 ($18), mapped at $A000-$BFFF
; ROM file offset $30010

.segment "PRG24"

sub_24_A000:
	LDA $05DD
	LSR A
	BNE loc_24_A03A
	LDX #$00
	JSR sub_00_D65E
	LDA #$81
	STA $05D3
	LDA #$20
	STA $0508
	LDA #$28
	STA $070B
	LDA #$86
	STA $070C
	LDA #$00
	STA $070D
	LDA #$A8
	STA $91
	LDA #$60
	LDY $0729
	CPY #$01
	BNE loc_24_A033
	LDA #$20
loc_24_A033:
	STA $0774
	INC $05DD
	RTS
loc_24_A03A:
	LDA #$02
	STA $0544
	LDA a:$00CE
	BNE loc_24_A04A
	JSR sub_24_A493
	JSR sub_24_A04D
loc_24_A04A:
	JMP loc_24_A38E
sub_24_A04D:
	LDA #$5E
	STA $071A
	LDA $7F
	JSR sub_63_FE5F
	.word loc_24_A0A7
	.word loc_24_A20A
	.word loc_24_A261
dat_24_A05D:
	.byte $94
	.res 20, $90
	.byte $96, $92
	.res 20, $FE
	.byte $93, $95
	.res 20, $91
	.byte $97
dat_24_A09F:
	.byte $00, $16, $16, $16, $16, $16, $16, $2C
loc_24_A0A7:
	LDA $0508
	BNE loc_24_A119
	LDA $0774
	CMP #$5A
	BCC loc_24_A119
	LDX $0300
	LDA $070B
	STA $0301,X
	LDA $070C
	STA $0302,X
	CLC
	ADC #$20
	STA $070C
	BCC loc_24_A0CD
	INC $070B
loc_24_A0CD:
	LDA #$16
	STA $0303,X
	STA $00
	LDY $070D
	LDA dat_24_A09F,Y
	TAY
loc_24_A0DB:
	LDA dat_24_A05D,Y
	STA $0304,X
	INY
	INX
	DEC $00
	BNE loc_24_A0DB
	LDA #$00
	STA $0304,X
	INX
	INX
	INX
	STX $0300
	INC $070D
	LDA $070D
	CMP #$08
	BCC loc_24_A119
	LDA #$00
	LDY $05B6
	BNE loc_24_A105
	LDA #$78
loc_24_A105:
	STA $070D
	LDA #$28
	STA $070B
	LDA #$A7
	STA $070C
	LDA #$10
	STA $0508
	INC $7F
loc_24_A119:
	RTS
dat_24_A11A:
	.byte $BE, $D7, $9A, $D8, $CD, $AB, $CC, $FE, $CD, $D4, $CB, $CB, $D8, $D1, $DB, $D4
	.byte $EA, $FE, $FE, $FE, $C3, $D7, $D4, $FE, $BA, $D8, $DD, $D6, $FE, $D7, $D0, $CC
	.byte $FE, $D1, $D4, $D4, $DD, $FE, $FE, $FE, $CD, $CB, $D0, $DD, $CC, $D5, $DE, $CB
	.byte $DC, $D4, $D3, $EA, $FE, $FE, $FE, $FE, $FE, $FE, $FE, $FE, $BF, $DB, $D4, $D0
	.byte $CC, $D4, $FE, $D5, $D8, $DD, $D3, $FE, $CD, $D7, $D4, $FE, $FE, $FE, $FE, $FE
	.byte $BC, $D0, $D6, $D8, $D2, $FE, $C6, $D0, $DD, $D3, $FE, $CC, $DE, $FE, $81, $D4
	.byte $FE, $D2, $D0, $DD, $D2, $D7, $D0, $DD, $D6, $D4, $FE, $D7, $D8, $DC, $FE, $D1
	.byte $D0, $D2, $DA, $E9, $FE, $FE, $FE, $FE, $B7, $CE, $CB, $CB, $8C, $EA, $FE, $B7
	.byte $CE, $CB, $CB, $8C, $EA, $FE, $FE, $FE, $FE, $FE, $FE, $FE, $B6, $D4, $CD, $FE
	.byte $CD, $D7, $D4, $FE, $BC, $D0, $D6, $D8, $D2, $FE, $C6, $D0, $DD, $D3, $FE, $FE
	.byte $D1, $D0, $D2, $DA, $FE, $D5, $CB, $DE, $DC, $FE, $BB, $D8, $CD, $CD, $DB, $D4
	.byte $FE, $FE, $FE, $FE, $BA, $DE, $DE, $DF, $D0, $E9
	.res 54, $FE
loc_24_A20A:
	LDA $0508
	BNE loc_24_A260
	LDY $070D
	LDA dat_24_A11A,Y
	LDY $0300
	STA $0304,Y
	LDA $070B
	STA $0301,Y
	LDA #$01
	STA $0303,Y
	LSR A
	STA $0305,Y
	TYA
	CLC
	ADC #$04
	STA $0300
	LDA $070C
	STA $0302,Y
	INC $070D
	INC $070C
	AND #$1F
	CMP #$1A
	BNE loc_24_A25B
	LDA $070C
	ADC #$0B
	STA $070C
	BCC loc_24_A250
	INC $070B
loc_24_A250:
	CMP #$67
	BNE loc_24_A25B
	INC $7F
	LDA #$00
	STA $070D
loc_24_A25B:
	LDA #$04
	STA $0508
loc_24_A260:
	RTS
loc_24_A261:
	LDA $18
	BPL loc_24_A273
	LDA $05B6
	BEQ loc_24_A26B
	RTS
loc_24_A26B:
	LDA #$00
	STA $0713
	INC a:$0014
loc_24_A273:
	RTS
dat_24_A274:
	.byte $27, $27, $27, $26, $26, $26, $27
dat_24_A27B:
	.byte $02, $02, $03, $02, $02, $02, $02
dat_24_A282:
	.byte $06, $02, $05, $06, $06, $02, $04
dat_24_A289:
	.byte $00, $00, $22, $22, $2B, $25, $1B, $1B, $14, $14, $11, $11, $0C, $07
dat_24_A297:
	.byte $09, $10, $10, $10, $20, $20, $20, $02, $10, $10, $20, $20, $03, $10, $10, $20
	.byte $20, $00, $16, $16, $EA, $F0, $F0, $F0, $00, $00, $00, $0B, $10, $10, $10, $20
	.byte $20, $20, $00, $00, $00, $0D, $10, $10, $20, $20, $20, $0E, $10, $10, $20, $20
	.byte $20
dat_24_A2C8:
	.byte $D7, $CC, $D4, $DC, $CC, $D4, $DC, $CC, $C8, $D0, $C8, $D0, $CC, $C8, $D0, $C8
	.byte $D0, $C8, $C8, $D0, $D4, $D0, $D8, $E0, $D0, $D8, $E0, $D2, $D0, $D8, $E0, $D0
	.byte $D8, $E0, $CC, $C8, $D0, $D3, $D0, $D8, $D0, $D8, $E0, $D1, $D0, $D8, $D0, $D8
	.byte $E0
dat_24_A2F9:
	.byte $06, $00, $30, $32, $39, $34, $2A, $24, $18, $1E, $14, $16, $10, $0C
dat_24_A307:
	.byte $E1, $E3, $E5, $E7, $E9, $EB, $E1, $ED, $E5, $E7, $EF, $EB, $F1, $F3, $F5, $F7
	.byte $F9, $D5, $FD, $FF, $C1, $C3, $C5, $C7, $DB, $DD, $DF, $E1, $E3, $E5, $DB, $E7
	.byte $E9, $E1, $EB, $ED, $D5, $CB, $CD, $D7, $D9, $D3, $C9, $CB, $CD, $CF, $D1, $D3
	.byte $D9, $DB, $DD, $DF, $CB, $CD, $CF, $D1, $D3, $C1, $C3, $C5, $C7, $C9
dat_24_A345:
	.byte $06, $04, $0A, $09, $09, $02, $04, $06
dat_24_A34D:
	.byte $FB, $FD, $FD, $FB, $FD, $FD, $FB, $FB
dat_24_A355:
	.byte $03, $03, $83, $83, $C3, $43, $03, $03
dat_24_A35D:
	.byte $30, $40, $50, $60
dat_24_A361:
	.byte $80, $00, $01, $B8, $80, $00, $01, $B0, $80, $00, $01, $A8, $70, $00, $01, $B8
	.byte $70, $00, $01, $B0, $70, $00, $01, $A8
dat_24_A379:
	.byte $A1, $A3, $A5, $A7, $A9, $AB, $B9, $BB, $71, $BD, $BF, $71, $AD, $AF, $B1, $B3
	.byte $B5, $B7
dat_24_A38B:
	.byte $00, $06, $0C
loc_24_A38E:
	LDA #$2A
	STA $071D
	LDY #$17
loc_24_A395:
	LDA dat_24_A361,Y
	STA $0240,Y
	DEY
	BPL loc_24_A395
	LDY $064F
	LDX dat_24_A38B,Y
	LDY #$14
loc_24_A3A6:
	LDA dat_24_A379,X
	STA $0241,Y
	INX
	DEY
	DEY
	DEY
	DEY
	BPL loc_24_A3A6
	LDY $0729
	LDA dat_24_A274,Y
	STA $071E
	LDA $0774
	STA $00
	LDA dat_24_A27B,Y
	STA $01
	LDA dat_24_A282,Y
	STA $03
	STA $04
	TYA
	ASL A
	ORA $0406
	PHA
	TAY
	LDX dat_24_A289,Y
	LDY #$60
loc_24_A3D9:
	LDA $00
	CLC
	ADC dat_24_A297,X
	STA $0200,Y
	LDA $01
	STA $0202,Y
	LDA dat_24_A2C8,X
	STA $0203,Y
	INX
	INY
	INY
	INY
	INY
	DEC $03
	BPL loc_24_A3D9
	PLA
	TAY
	LDX dat_24_A2F9,Y
	LDY #$64
loc_24_A3FD:
	LDA dat_24_A307,X
	STA $0201,Y
	INX
	INY
	INY
	INY
	INY
	DEC $04
	BNE loc_24_A3FD
	LDY $0729
	CPY #$05
	BEQ loc_24_A47B
	LDA #$FB
	STA $0261
	LDA #$02
	STA $0262
	CPY #$06
	BNE loc_24_A42A
	LDA #$03
	STA $026E
	STA $0272
	RTS
loc_24_A42A:
	CPY #$01
	BNE loc_24_A492
	LDA #$80
	STA $0260
	LDA $7F
	STA $03
	LDA #$10
	STA $02
	LDY #$80
loc_24_A43D:
	LDA $03
	BEQ loc_24_A457
	LDX #$03
	CMP #$00
	BNE loc_24_A44C
	LDA $070D
	LSR A
	TAX
loc_24_A44C:
	LDA $02
	CMP #$20
	BCC loc_24_A457
	CMP dat_24_A35D,X
	BCC loc_24_A46F
loc_24_A457:
	LDA $02
	STA $0200,Y
	LDA #$D7
	STA $0201,Y
	LDA $01
	STA $0202,Y
	LDA #$D0
	STA $0203,Y
	INY
	INY
	INY
	INY
loc_24_A46F:
	LDA $02
	CLC
	ADC #$10
	STA $02
	CMP $00
	BCC loc_24_A43D
	RTS
loc_24_A47B:
	LDY $D9
	LDA $00
	CLC
	ADC dat_24_A345,Y
	STA $0260
	LDA dat_24_A34D,Y
	STA $0261
	LDA dat_24_A355,Y
	STA $0262
loc_24_A492:
	RTS
sub_24_A493:
	LDA $15
	AND #$07
	BNE loc_24_A4A3
	DEC $064F
	BPL loc_24_A4A3
	LDA #$02
	STA $064F
loc_24_A4A3:
	LDA $0729
	JSR sub_63_FE5F
	.word sub_24_A512
	.word loc_24_A4E0
	.word sub_24_A512
	.word sub_24_A512
	.word loc_24_A522
	.word loc_24_A4C7
	.word sub_24_A512
dat_24_A4B7:
	.byte $01, $01, $01, $00, $00, $00, $00, $01
dat_24_A4BF:
	.byte $00, $01, $02, $03, $04, $05, $00, $01
loc_24_A4C7:
	LDA $15
	LSR A
	LSR A
	LSR A
	AND #$07
	TAY
	LDA dat_24_A4B7,Y
	STA $0406
	LDA dat_24_A4BF,Y
	STA $D9
	RTS
dat_24_A4DB:
	.byte $01
dat_24_A4DC:
	.byte $FF, $01
dat_24_A4DE:
	.byte $70, $68
loc_24_A4E0:
	JSR sub_24_A512
	LDA $0774
	CMP #$68
	BCS loc_24_A4EE
	INC $0774
	RTS
loc_24_A4EE:
	LDA $15
	AND #$03
	BNE loc_24_A50A
	LDY $9A
	LDA $0774
	CLC
	ADC dat_24_A4DB,Y
	STA $0774
	CMP dat_24_A4DE,Y
	BNE loc_24_A50A
	TYA
	EOR #$01
	STA $9A
loc_24_A50A:
	RTS
dat_24_A50B:
	.byte $24, $08, $28, $28, $10, $00, $10
sub_24_A512:
	LDY $0729
	LDA $15
	AND dat_24_A50B,Y
	BEQ loc_24_A51E
	LDA #$01
loc_24_A51E:
	STA $0406
	RTS
loc_24_A522:
	JSR sub_24_A512
	TAY
	LDA $15
	AND #$03
	BNE loc_24_A536
	LDA $0774
	CLC
	ADC dat_24_A4DC,Y
	STA $0774
loc_24_A536:
	RTS
sub_24_A537:
	LDA $5E
	ASL A
	TAY
	LDA dat_25_C000,Y
	STA $69
	LDA dat_25_C001,Y
	STA $6A
	LDA #$01
	STA $1C
	LDA #$00
	STA $10
loc_24_A54D:
	LDA $10
	BPL loc_24_A54D
	LDA #$00
	STA $1C
	CLI
	RTS
	.byte $8D, $01, $E0, $A2, $04, $EA, $CA, $D0, $FC, $AD, $02, $20, $A0, $0B, $A9, $00
	.byte $8C, $06, $20, $8D, $06, $20, $AD, $07, $20, $A5, $FF, $05, $13, $8D, $00, $20
	.byte $AD, $02, $20, $A5, $A3, $8D, $05, $20, $A9, $EF, $8D, $05, $20, $8D, $00, $E0
	.byte $4C, $A9, $F8
sub_24_A58A:
	LDY #$00
	LDA ($69),Y
	BNE loc_24_A591
	RTS
loc_24_A591:
	LDX PPUSTATUS
	STA PPUADDR
	INY
	LDA ($69),Y
	STA PPUADDR
	INY
	LDA ($69),Y
	ASL A
	PHA
	LDA $FF
	ORA #$04
	BCS loc_24_A5AA
	AND #$FB
loc_24_A5AA:
	STA PPUCTRL
	STA $FF
	PLA
	ASL A
	BCC loc_24_A5B6
	ORA #$02
	INY
loc_24_A5B6:
	LSR A
	LSR A
	TAX
loc_24_A5B9:
	BCS loc_24_A5BC
	INY
loc_24_A5BC:
	LDA ($69),Y
	STA PPUDATA
	DEX
	BNE loc_24_A5B9
	INY
	TYA
	CLC
	ADC $69
	STA $69
	LDA $6A
	ADC #$00
	STA $6A
	JMP sub_24_A58A
sub_24_A5D4:
	JSR sub_63_FD4A
	JSR sub_63_FD6F
	LDA #$00
	STA PPUCTRL
	STA PPUMASK
	LDX #$F5
loc_24_A5E4:
	LDA #$00
	STA $00,X
	DEX
	BNE loc_24_A5E4
	LDX #$15
loc_24_A5ED:
	LDA #$00
	STA $0510,X
	DEX
	BPL loc_24_A5ED
	LDA #$04
	STA $0734
	STA $0735
	LDA #$88
	STA $077B
	LDA #$28
	STA PPUCTRL
	STA $FF
	LDA #$01
	ASL A
	TAY
	LDA dat_25_C000,Y
	STA $69
	LDA dat_25_C001,Y
	STA $6A
	JSR sub_24_A58A
	LDA #$00
	STA PPUADDR
	STA PPUADDR
	LDA #$10
	STA PPUADDR
	STA PPUADDR
	LDA #$00
	STA PPUADDR
	STA PPUADDR
	LDA #$10
	STA PPUADDR
	STA PPUADDR
loc_24_A63A:
	LDA PPUSTATUS
	AND #$80
	BNE loc_24_A63A
	LDA #$A8
	STA PPUCTRL
	STA $FF
	LDA #$1E
	STA $16
loc_24_A64C:
	JSR sub_24_A537
	JSR sub_24_A66D
	LDA $A4
	CMP #$0B
	BNE loc_24_A64C
	LDX #$80
	LDA #$00
loc_24_A65C:
	STA $75,X
	DEX
	BPL loc_24_A65C
	INC $7974
	LDA #$FF
	STA $795C
	STA $7966
	RTS
sub_24_A66D:
	LDA #$00
	STA $AA
	STA $AB
	LDA $A4
	JSR sub_63_FE5F
	.word loc_24_A697
	.word loc_24_A6D0
	.word loc_24_A892
	.byte $D4, $A8, $ED, $A9, $FB, $A6, $0E, $A7, $D0, $A6, $42, $AB, $4D, $AB, $C8, $AA
	.byte $96, $A6, $FB, $A6, $29, $B4, $E5, $B4, $60
loc_24_A697:
	LDA #$00
	STA $FC
	LDA #$00
	STA PPUCTRL
	STA PPUMASK
	STA $16
	LDA #$22
	STA $AD
loc_24_A6A9:
	LDA $AD
	ASL A
	TAY
	LDA dat_25_C000,Y
	STA $69
	LDA dat_25_C001,Y
	STA $6A
	JSR sub_24_A58A
	DEC $AD
	LDA $AD
	CMP #$08
	BCS loc_24_A6A9
	LDA #$18
	STA $16
	JSR sub_24_B41E
	LDA #$03
	STA $AD
	INC $A4
	RTS
loc_24_A6D0:
	LDA $15
	AND #$03
	BNE loc_24_A6F4
	LDA $AD
	STA $5E
	INC $AD
	CMP #$4A
	BCS loc_24_A6F5
	CMP #$06
	BCC loc_24_A6F4
loc_24_A6E4:
	INC $A4
	LDA #$00
	STA $B1
	STA $B2
	STA $B3
	STA $B4
	STA $B5
	STA $A6
loc_24_A6F4:
	RTS
loc_24_A6F5:
	CMP #$4D
	BCC loc_24_A6F4
	BCS loc_24_A6E4
	LDA $15
	AND #$03
	BNE loc_24_A70D
	LDA $AD
	STA $5E
	DEC $AD
	CMP #$03
	BCS loc_24_A70D
	INC $A4
loc_24_A70D:
	RTS
	.byte $A9, $00, $85, $FC, $A9, $00, $8D, $00, $20, $8D, $01, $20, $85, $16, $20, $4A
	.byte $FD, $A9, $C0, $8D, $00, $01, $A9, $80, $8D, $01, $01, $A9, $4A, $85, $AD, $A5
	.byte $AD, $0A, $A8, $B9, $00, $C0, $85, $69, $B9, $01, $C0, $85, $6A, $20, $8A, $A5
	.byte $C6, $AD, $A5, $AD, $C9, $2A, $B0, $E7, $A9, $1E, $85, $16, $20, $1E, $B4, $A9
	.byte $00, $8D, $19, $07, $A9, $02, $8D, $1A, $07, $A9, $4A, $85, $AD, $A9, $00, $8D
	.byte $27, $07, $8D, $2C, $07, $85, $AC, $A9, $01, $8D, $28, $07, $A9, $10, $85, $7B
	.byte $A9, $08, $85, $7C, $A9, $00, $85, $7D, $A9, $80, $95, $7E, $95, $7F, $95, $80
	.byte $E6, $A4, $A9, $0E, $8D, $F5, $04, $60, $A9, $08, $85, $AD, $E6, $A4, $60
loc_24_A78D:
	DEC $A7
	BPL loc_24_A7B9
	LDA #$04
	STA $A7
	LDY $AF
	LDA dat_24_A871,Y
	STA $0304
	LDA #$3F
	STA $0301
	LDA #$0E
	STA $0302
	LDA #$01
	STA $0303
	LDA #$00
	STA $0305
	INC $AF
	LDA $AF
	AND #$07
	STA $AF
loc_24_A7B9:
	RTS
sub_24_A7BA:
	LDX #$00
loc_24_A7BC:
	LDA dat_24_A87C,X
	STA $9C,X
	LDA dat_24_A879,X
	STA $7B,X
	LDA #$A2
	STA $7E,X
	LDA #$01
	STA a:$0099,X
	TXA
	STA $A2
	LDA #$60
	STA $90,X
	TXA
	ASL A
	CLC
	ADC $15
	AND #$03
	BNE loc_24_A7E8
	LDA $96,X
	CLC
	ADC #$01
	AND #$03
	STA $96,X
loc_24_A7E8:
	JSR sub_24_AD6B
	INX
	CPX #$03
	BCC loc_24_A7BC
	RTS
	.byte $50, $78, $A0, $A9, $04, $85, $07, $A9, $00, $85, $01, $A2, $02, $BD, $7C, $A8
	.byte $95, $9C, $A9, $01, $9D, $99, $00, $8A, $85, $A2, $A9, $60, $95, $90, $B5, $84
	.byte $F0, $22, $20, $41, $AD, $B5, $84, $18, $69, $07, $95, $84, $B5, $7E, $C9, $80
	.byte $08, $A9, $05, $E6, $01, $28, $90, $3B, $A9, $00, $95, $84, $AD, $AC, $00, $05
	.byte $07, $8D, $AC, $00, $AD, $AC, $00, $25, $07, $F0, $04, $A9, $F0, $D0, $03, $BD
	.byte $F1, $A7, $D5, $7B, $F0, $1B, $B5, $7B, $18, $69, $02, $95, $7B, $E6, $01, $A5
	.byte $15, $29, $01, $D0, $10, $B5, $96, $18, $69, $01, $29, $03, $95, $96, $4C, $64
	.byte $A8, $A9, $04, $95, $96, $46, $07, $20, $6B, $AD, $CA, $10, $90, $A5, $01, $60
dat_24_A871:
	.byte $27, $17, $07, $17, $27, $37, $37, $27
dat_24_A879:
	.byte $C0, $80, $40
dat_24_A87C:
	.byte $00, $18, $30
dat_24_A87F:
	.byte $08, $08, $04, $04, $02, $01, $02, $01, $40, $80, $FF
sub_24_A88A:
	JSR sub_24_A7BA
	INC $A3
	JMP loc_24_A78D
loc_24_A892:
	JSR sub_24_A88A
	LDA $18
	AND #$10
	BEQ loc_24_A89D
	INC $A4
loc_24_A89D:
	LDA $18
	BEQ loc_24_A8D3
	LDY a:$00B0
	LDA dat_24_A87F,Y
	CMP #$FF
	BEQ loc_24_A8D3
	CMP $18
	BEQ loc_24_A8B6
	LDA #$00
	STA a:$00B0
	BEQ loc_24_A8D3
loc_24_A8B6:
	INC a:$00B0
	INY
	LDA dat_24_A87F,Y
	CMP #$FF
	BNE loc_24_A8D3
	LDA #$40
	STA $04F2
	LDA #$32
	STA $0734
	STA $0735
	LDA #$80
	STA $0160
loc_24_A8D3:
	RTS
	.byte $20, $8A, $A8, $AD, $A6, $00, $20, $5F, $FE, $09, $A9, $13, $A9, $13, $A9, $13
	.byte $A9, $49, $A9, $20, $FC, $FC, $FC, $FC, $FC, $FC, $FC, $FC, $FC, $12, $00, $15
	.byte $04, $FC, $FF, $FC, $04, $0C, $0F, $13, $18, $FC, $FC, $FC, $FC, $FC, $FC, $FC
	.byte $FC, $FC, $FC, $FC, $00, $A9, $07, $85, $5E, $20, $37, $A5, $E6, $A6, $60, $A9
	.byte $22, $8D, $01, $03, $A5, $A6, $38, $E9, $01, $4A, $6A, $6A, $6A, $8D, $02, $03
	.byte $A0, $21, $B9, $E7, $A8, $99, $03, $03, $88, $10, $F7, $A5, $A6, $18, $69, $1A
	.byte $8D, $12, $03, $20, $4C, $A9, $A9, $22, $8D, $00, $03, $A9, $57, $85, $5E, $20
	.byte $37, $A5, $E6, $A6, $60, $E6, $A4, $60, $A5, $A6, $38, $E9, $01, $20, $EA, $9E
	.byte $A0, $A8, $B1, $00, $85, $04, $C8, $B1, $00, $85, $05, $C8, $A5, $02, $C5, $04
	.byte $D0, $37, $A5, $03, $C5, $05, $D0, $31, $A9, $16, $8D, $14, $03, $A0, $00, $B1
	.byte $00, $C8, $C9, $09, $D0, $02, $A9, $FF, $18, $69, $1B, $8D, $15, $03, $A9, $FC
	.byte $8D, $16, $03, $A9, $8C, $8D, $17, $03, $B1, $00, $C8, $48, $B1, $00, $C8, $48
	.byte $68, $85, $01, $68, $85, $00, $4C, $B0, $A9, $A9, $00, $A0, $A8, $91, $00, $C8
	.byte $91, $00, $60, $00, $00, $00, $01, $0A, $64, $0F, $42, $3F, $A0, $00, $A2, $02
	.byte $A5, $00, $38, $FD, $AA, $A9, $85, $00, $A5, $01, $FD, $A7, $A9, $85, $01, $90
	.byte $06, $EE, $83, $06, $4C, $B4, $A9, $A5, $00, $18, $7D, $AA, $A9, $85, $00, $A5
	.byte $01, $7D, $A7, $A9, $85, $01, $AD, $83, $06, $18, $69, $1A, $99, $18, $03, $A9
	.byte $00, $8D, $83, $06, $C8, $CA, $10, $C8, $60, $AD, $D9, $7D, $0A, $0A, $0A, $18
	.byte $69, $7F, $8D, $FC, $02, $A9, $F9, $8D, $FD, $02, $A9, $00, $8D, $FE, $02, $A9
	.byte $3E, $8D, $FF, $02, $20, $8A, $A8, $A5, $18, $29, $0C, $F0, $1D, $4A, $4A, $4A
	.byte $A8, $AD, $D9, $7D, $18, $79, $A1, $AC, $10, $02, $A9, $02, $C9, $03, $90, $02
	.byte $A9, $00, $8D, $D9, $7D, $A9, $02, $8D, $F6, $04, $A5, $A5, $D0, $19, $A5, $18
	.byte $29, $10, $F0, $31, $A5, $17, $29, $C0, $C9, $C0, $F0, $4F, $A9, $01, $8D, $F2
	.byte $04, $A9, $40, $85, $A5, $D0, $1E, $C6, $A5, $D0, $1A, $A9, $06, $85, $AD, $AD
	.byte $60, $01, $C9, $80, $D0, $0D, $A5, $17, $29, $80, $F0, $07, $A9, $0C, $8D, $A4
	.byte $00, $D0, $02, $E6, $A4, $60, $07, $04, $0C, $0F, $13, $18, $FC, $FC, $00, $AD
	.byte $D9, $7D, $0A, $A8, $A9, $00, $18, $79, $9C, $9E, $85, $00, $A9, $7E, $79, $9D
	.byte $9E, $85, $01, $A0, $A8, $B1, $00, $C8, $11, $00, $60, $20, $73, $AA, $D0, $01
	.byte $60, $A0, $A9, $A9, $00, $91, $00, $88, $C0, $FF, $D0, $F9, $A9, $10, $8D, $F1
	.byte $04, $A9, $22, $8D, $01, $03, $AD, $D9, $7D, $4A, $6A, $6A, $6A, $09, $10, $8D
	.byte $02, $03, $A0, $08, $B9, $6A, $AA, $99, $03, $03, $88, $10, $F7, $A9, $57, $85
	.byte $5E, $4C, $37, $A5, $AD, $29, $7C, $D0, $5C, $20, $73, $AA, $F0, $57, $A0, $00
	.byte $B1, $00, $C8, $8D, $29, $07, $8D, $81, $79, $8D, $82, $79, $C8, $C8, $A2, $00
	.byte $B1, $00, $C8, $9D, $4E, $7D, $E8, $E0, $80, $90, $F5, $A2, $00, $B1, $00, $C8
	.byte $9D, $CE, $7D, $E8, $E0, $0A, $90, $F5, $B1, $00, $C8, $8D, $D8, $7D, $A2, $00
	.byte $B1, $00, $C8, $9D, $2D, $7C, $E8, $E0, $09, $90, $F5, $A2, $00, $B1, $00, $C8
	.byte $9D, $39, $7C, $E8, $E0, $03, $90, $F5, $A2, $00, $B1, $00, $C8, $9D, $3D, $7C
	.byte $E8, $E0, $03, $90, $F5, $A9, $00, $8D, $42, $07, $8D, $43, $07, $8D, $29, $7C
	.byte $EE, $2C, $07, $E6, $A4, $A9, $FF, $8D, $4C, $7D, $8D, $4D, $7D, $60, $20, $F4
	.byte $A7, $D0, $FA, $A9, $58, $85, $5E, $E6, $A4, $20, $F4, $A7, $AE, $2C, $07, $AD
	.byte $AC, $00, $3D, $A5, $AC, $DD, $A5, $AC, $D0, $3B, $A5, $01, $D0, $37, $A9, $80
	.byte $8D, $F4, $04, $A9, $00, $8D, $29, $07, $E6, $A4, $AE, $2C, $07, $AC, $34, $07
	.byte $98, $9D, $34, $07, $A9, $00, $9D, $42, $07, $CA, $10, $F4, $AD, $C1, $03, $8D
	.byte $29, $07, $A9, $00, $AE, $60, $01, $E0, $80, $D0, $02, $A9, $32, $A2, $08, $9D
	.byte $2D, $7C, $CA, $10, $FA, $A5, $F6, $29, $10, $F0, $33, $AD, $2C, $07, $F0, $13
	.byte $A9, $58, $85, $5E, $A0, $88, $A9, $F8, $99, $00, $02, $99, $04, $02, $CE, $2C
	.byte $07, $F0, $1B, $A9, $01, $8D, $F2, $04, $A9, $59, $85, $5E, $EE, $2C, $07, $A9
	.byte $01, $8D, $28, $07, $AD, $27, $07, $C9, $01, $D0, $03, $CE, $28, $07, $A9, $00
	.byte $85, $00, $A0, $80, $A6, $00, $8A, $18, $69, $01, $6A, $6A, $6A, $85, $07, $25
	.byte $AC, $F0, $0B, $A9, $F8, $99, $00, $02, $99, $04, $02, $4C, $7B, $AC, $B5, $F5
	.byte $10, $15, $BD, $27, $07, $AA, $A9, $A1, $95, $84, $A9, $01, $8D, $F1, $04, $A5
	.byte $AC, $05, $07, $85, $AC, $D0, $3F, $29, $03, $F0, $3B, $AA, $BD, $A0, $AC, $85
	.byte $02, $A6, $00, $BD, $27, $07, $18, $65, $02, $85, $01, $20, $90, $AC, $AD, $2C
	.byte $07, $F0, $19, $8A, $49, $01, $AA, $BD, $27, $07, $48, $8A, $49, $01, $AA, $68
	.byte $C5, $01, $D0, $08, $18, $65, $02, $85, $01, $20, $90, $AC, $A5, $01, $9D, $27
	.byte $07, $A9, $10, $8D, $F2, $04, $A9, $70, $99, $00, $02, $99, $04, $02, $A5, $00
	.byte $AA, $0A, $18, $69, $FB, $99, $01, $02, $A9, $FF, $99, $05, $02, $A5, $00, $99
	.byte $02, $02, $99, $06, $02, $A6, $00, $BD, $27, $07, $AA, $BD, $F1, $A7, $99, $03
	.byte $02, $18, $69, $08, $99, $07, $02, $98, $18, $69, $08, $A8, $E6, $00, $A5, $00
	.byte $38, $E9, $01, $CD, $2C, $07, $10, $03, $4C, $D8, $AB, $60, $A5, $01, $10, $04
	.byte $A9, $02, $D0, $06, $C9, $03, $90, $02, $A9, $00, $85, $01, $60, $01, $FF, $40
	.byte $80, $40, $C0
dat_24_ACA7:
	.byte $00, $06, $0C, $12, $18, $1E, $24, $2A, $30
dat_24_ACB0:
	.byte $01, $03, $F1
dat_24_ACB3:
	.byte $05, $07, $F1, $0B, $0D, $F1, $0F, $29, $F1, $2D, $2F, $F1, $19, $1B, $F1, $0B
	.byte $0D, $F1, $0F, $29, $F1, $25, $25, $F1, $27, $27, $F1, $19, $1B, $F1, $1D, $21
	.byte $F1, $29, $2B, $F1, $01, $03, $3F, $29, $2B, $F1, $01, $03, $05, $29, $2B, $F1
	.byte $01, $03, $07
dat_24_ACE6:
	.byte $00, $00, $00, $00, $00, $03, $03, $03, $03, $A0, $1C, $A9, $F8, $99, $00, $02
	.byte $99, $20, $02, $99, $40, $02, $99, $60, $02, $99, $80, $02, $99, $A0, $02, $99
	.byte $C0, $02, $99, $E0, $02, $88, $88, $88, $88, $10, $E2, $60, $B5, $81, $48, $0A
	.byte $0A, $0A, $0A, $85, $0B, $A0, $00, $68, $4A, $4A, $4A, $4A, $C9, $08, $90, $03
	.byte $88, $09, $F0, $85, $0A, $84, $0C, $B5, $87, $18, $65, $0B, $95, $87, $B5, $7B
	.byte $65, $0A, $95, $7B, $B5, $75, $65, $0C, $95, $75, $60, $B5, $84, $30, $08, $C9
	.byte $40, $30, $04, $A9, $40, $95, $84, $8A, $48, $18, $69, $03, $AA, $20, $12, $AD
	.byte $68, $AA, $60, $07, $06, $05, $04, $03, $02, $01, $01, $01
dat_24_AD62:
	.byte $10, $08, $00
dat_24_AD65:
	.byte $97, $9C, $A1
dat_24_AD68:
	.byte $00, $1E, $3C
sub_24_AD6B:
	LDY $96,X
	LDA dat_24_ACE6,Y
	CMP #$04
	BCS loc_24_AD82
	STA $00
	LDY $99,X
	LDA dat_24_AD65,Y
	CLC
	ADC dat_24_AD68,X
	CLC
	ADC $00
loc_24_AD82:
	STA $071B,X
	LDA #$00
	STA $0B
	LDA $99,X
	BNE loc_24_AD96
	LDA $A8,X
	AND #$10
	BEQ loc_24_AD96
	ASL A
	STA $0B
loc_24_AD96:
	LDA $7E,X
	STA $0E
	LDA $7B,X
	STA $0F
	LDA $90,X
	STA $0D
	LDA $9F,X
	STA $0C
	LDY $96,X
	LDA dat_24_ACA7,Y
	STA $00
	LDA $9C,X
	PHA
	TAX
	LDY #$02
loc_24_ADB3:
	TYA
	PHA
	LDY $00
	LDA dat_24_ACB0,Y
	STA $020D,X
	LDA dat_24_ACB3,Y
	STA $0201,X
	PLA
	TAY
	LDA $0D
	ORA $A2
	ORA $0B
	STA $0202,X
	STA $020E,X
	ASL $0C
	BCS loc_24_ADE0
	LDA $0E
	STA $020C,X
	CLC
	ADC #$10
	STA $0200,X
loc_24_ADE0:
	LDA $0F
	CLC
	ADC dat_24_AD62,Y
	STA $0203,X
	STA $020F,X
	INX
	INX
	INX
	INX
	INC $00
	DEY
	BPL loc_24_ADB3
	PLA
	TAX
	LDA $0D
	AND #$40
	BEQ loc_24_AE25
	LDA $0201,X
	PHA
	LDA $0205,X
	STA $0201,X
	PLA
	STA $0205,X
	LDA $020B,X
	CLC
	ADC #$E8
	STA $020B,X
	STA $0217,X
	LDA $020D,X
	PHA
	LDA $0211,X
	STA $020D,X
	PLA
	STA $0211,X
loc_24_AE25:
	LDA $0201,X
	CMP $0205,X
	BNE loc_24_AE40
	LDA $020E,X
	AND #$BF
	STA $0202,X
	STA $020E,X
	ORA #$40
	STA $0206,X
	STA $0212,X
loc_24_AE40:
	LDY $A2
	LDA a:$0096,Y
	CMP #$FF
	BNE loc_24_AE69
	LDA $0200,X
	STA $0214,X
	LDA #$F8
	LDY $0D
	BEQ loc_24_AE57
	LDA #$10
loc_24_AE57:
	CLC
	ADC $020F,X
	STA $0217,X
	LDA #$1B
	STA $0215,X
	LDA $020E,X
	STA $0216,X
loc_24_AE69:
	LDY #$05
loc_24_AE6B:
	LDA $0201,X
	CMP #$F1
	BNE loc_24_AE79
	LDA #$F8
	STA $0200,X
	BNE loc_24_AE88
loc_24_AE79:
	LDA $A2
	ASL A
	ASL A
	ASL A
	ASL A
	ASL A
	ASL A
	CLC
	ADC $0201,X
	STA $0201,X
loc_24_AE88:
	INX
	INX
	INX
	INX
	DEY
	BPL loc_24_AE6B
	LDX $A2
	RTS
	.byte $00, $00, $00, $00, $00, $FF, $00, $08, $10, $00, $08, $F8, $80, $40, $20, $80
	.byte $40, $20, $A9, $00, $95, $9F, $A0, $02, $B5, $90, $29, $40, $F0, $02, $A0, $05
	.byte $B5, $7B, $18, $79, $98, $AE, $B5, $75, $79, $92, $AE, $F0, $07, $B5, $9F, $19
	.byte $9E, $AE, $95, $9F, $88, $30, $04, $C0, $02, $D0, $E5, $60, $E8, $E8, $20, $12
	.byte $AD, $CA, $CA, $60, $B5, $86, $30, $08, $C9, $60, $30, $04, $A9, $60, $95, $86
	.byte $E8, $E8, $20, $4D, $AD, $CA, $CA, $60, $11, $AB, $0F, $A6, $36, $B9, $8E, $DA
	.byte $26, $B0, $87, $40, $BF, $AF, $89, $84, $71, $BB, $81, $84, $84, $B2, $01, $62
	.byte $22, $AB, $84, $84, $82, $A5, $81, $40, $DB, $B3, $82, $00, $B0, $DD, $D3, $FE
	.byte $CC, $DE, $FE, $CD, $D7, $D4, $FE, $DF, $CB, $D8, $DD, $D2, $D4, $CC, $CC, $FE
	.byte $81, $D0, $CC, $FE, $CC, $D0, $CF, $D4, $D3, $00, $D0, $DD, $D3, $FE, $DF, $D4
	.byte $D0, $D2, $D4, $FE, $CB, $D4, $CC, $CD, $DE, $CB, $D4, $D3, $FE, $CD, $DE, $FE
	.byte $CD, $D7, $D4, $00, $BC, $CE, $CC, $D7, $CB, $DE, $DE, $DC, $FE, $BA, $D8, $DD
	.byte $D6, $D3, $DE, $DC, $FE, $D0, $DD, $D3, $FE, $D6, $D0, $DB, $D0, $88, $8C, $EA
	.byte $FF, $C2, $DF, $D4, $D2, $D8, $D0, $DB, $FE, $CD, $D7, $D0, $DD, $DA, $CC, $FE
	.byte $CD, $DE, $FE, $BC, $B5, $B6, $B6, $FE, $D5, $DE, $CB, $00, $CD, $D7, $D4, $FE
	.byte $CE, $CC, $D4, $D5, $CE, $DB, $FE, $CC, $DF, $CB, $D8, $CD, $D4, $FE, $D0, $CB
	.byte $D2, $D7, $D8, $CF, $D4, $CC, $E9, $00, $D7, $CD, $CD, $DF, $FB, $FA, $FA, $DC
	.byte $D5, $D6, $D6, $E9, $DD, $D4, $CD, $FF, $C2, $DF, $D4, $D2, $D8, $D0, $DB, $FE
	.byte $CD, $D7, $D0, $DD, $DA, $CC, $FE, $CD, $DE, $FE, $C5, $B6, $BC, $CE, $CC, $D8
	.byte $D2, $FE, $D5, $DE, $CB, $00, $CD, $D7, $D4, $FE, $BC, $B8, $B3, $B8, $CC, $FE
	.byte $DC, $CE, $CC, $D8, $D2, $FE, $81, $D0, $CC, $FE, $D1, $D0, $CC, $D4, $D3, $FE
	.byte $DE, $DD, $E9, $00, $D7, $CD, $CD, $DF, $FB, $FA, $FA, $CF, $D6, $DC, $CE, $CC
	.byte $D8, $D2, $E9, $D2, $DE, $DC, $FF, $C3, $D7, $D0, $DD, $DA, $CC, $FE, $CD, $DE
	.byte $FE, $DC, $8C, $FE, $D1, $CB, $DE, $CD, $D7, $D4, $CB, $FE, $AB, $C9, $8C, $D3
	.byte $D4, $DB, $CC, $DA, $D8, $AB, $00, $D5, $DE, $CB, $FE, $CD, $D7, $D4, $FE, $81
	.byte $DE, $CB, $DA, $FE, $D7, $D4, $FE, $D3, $D8, $D3, $FE, $DE, $DD, $FE, $DD, $D4
	.byte $81, $00, $CC, $DF, $CB, $D8, $CD, $D4, $CC, $EA, $FF, $C3, $D7, $D0, $DD, $DA
	.byte $CC, $FE, $CD, $DE, $FE, $DC, $8C, $FE, $CC, $D8, $CC, $CD, $D4, $CB, $FE, $AB
	.byte $BB, $D0, $D3, $8C, $00, $BF, $D4, $DE, $DD, $8C, $AB, $FE, $D5, $DE, $CB, $FE
	.byte $CD, $D7, $D4, $FE, $DF, $DB, $D0, $8C, $CD, $D7, $CB, $DE, $CE, $D6, $D7, $00
	.byte $D0, $DD, $D3, $FE, $D1, $CE, $D6, $FE, $D5, $D8, $DD, $D3, $D8, $DD, $D6, $FE
	.byte $DC, $D8, $CC, $CC, $D8, $DE, $DD, $EA, $FF, $C3, $D7, $D0, $DD, $DA, $CC, $FE
	.byte $CD, $DE, $FE, $DC, $8C, $FE, $C8, $DE, $CE, $C3, $CE, $D1, $D4, $FE, $CF, $D8
	.byte $D4, $81, $D4, $CB, $CC, $00, $D0, $DD, $D3, $FE, $CC, $CE, $D1, $CC, $D2, $CB
	.byte $D8, $D1, $D4, $CB, $CC, $FE, $81, $D7, $DE, $FE, $D7, $D0, $CF, $D4, $00, $D2
	.byte $D7, $D4, $D4, $CB, $D4, $D3, $FE, $DC, $D4, $FE, $DE, $DD, $FE, $D0, $DB, $DB
	.byte $FE, $CD, $D7, $D8, $CC, $FE, $CD, $D8, $DC, $D4, $EA, $FF, $B0, $DD, $D3, $FE
	.byte $DE, $D5, $FE, $D2, $DE, $CE, $CB, $CC, $D4, $9A, $FE, $D0, $FE, $CF, $D4, $CB
	.byte $8C, $FE, $CC, $DF, $D4, $D2, $D8, $D0, $DB, $00, $CD, $D7, $D0, $DD, $DA, $CC
	.byte $FE, $CD, $DE, $FE, $8C, $DE, $CE, $9A, $FE, $CD, $D7, $D4, $FE, $DF, $DB, $D0
	.byte $8C, $D4, $CB, $EA, $FF, $C2, $CE, $DF, $D4, $CB, $FE, $BC, $D0, $CB, $D8, $DE
	.byte $FE, $B1, $CB, $DE, $CC, $E9, $FE, $F3, $BC, $D8, $88, $00, $D1, $8C, $FE, $C2
	.byte $DE, $CE, $CD, $D7, $D1, $D8, $CB, $D3, $FE, $F2, $F0, $F1, $F4, $FF, $00, $00
	.byte $55, $00, $9C, $00, $EB, $00, $2F, $01, $7D, $01, $D0, $01, $09, $02, $C6, $BE
	.byte $C1, $BB, $B3, $FE, $F1, $00, $BC, $CE, $CC, $D7, $CB, $DE, $DE, $DC, $FE, $BA
	.byte $D8, $DD, $D6, $D3, $DE, $DC, $FF, $C6, $BE, $C1, $BB, $B3, $FE, $F2, $00, $FE
	.byte $FE, $FE, $FE, $FE, $C2, $CE, $D1, $D2, $DE, $DD, $FE, $FE, $FE, $FE, $FE, $FF
	.byte $C6, $BE, $C1, $BB, $B3, $FE, $F3, $00, $FE, $FE, $B1, $DE, $DE, $AB, $CC, $FE
	.byte $C6, $DE, $DE, $D3, $CC, $FE, $FE, $FE, $FF, $C6, $BE, $C1, $BB, $B3, $FE, $F4
	.byte $00, $FE, $B3, $D8, $DD, $DE, $CC, $D0, $CE, $CB, $FE, $BB, $D0, $DD, $D3, $FE
	.byte $FE, $FF, $C6, $BE, $C1, $BB, $B3, $FE, $F5, $00, $B1, $D8, $CB, $D0, $D1, $CE
	.byte $CD, $DE, $FE, $BA, $D8, $DD, $D6, $D3, $DE, $DC, $FF, $C6, $BE, $C1, $BB, $B3
	.byte $FE, $F6, $00, $FE, $FE, $B8, $CC, $DB, $D4, $FE, $B3, $D4, $DB, $D5, $D8, $DD
	.byte $DE, $FE, $FE, $FF, $C6, $BE, $C1, $BB, $B3, $FE, $F7, $00, $FE, $B6, $CB, $D4
	.byte $D0, $CD, $D4, $CB, $FE, $B6, $D0, $DB, $D0, $88, $8C, $FE, $FF, $C6, $BE, $C1
	.byte $BB, $B3, $FE, $F8, $00, $FE, $B1, $DE, $81, $CC, $D4, $CB, $AB, $CC, $FE, $B6
	.byte $D0, $DB, $D0, $88, $8C, $FF, $00, $19, $32, $4B, $64, $7D, $96, $AF, $21, $2B
	.byte $41, $2B, $61, $2B, $81, $2B, $2C, $2B, $48, $2B, $61, $2B, $81, $2B, $80, $00
	.byte $E0, $01, $40, $03, $50, $05, $E0, $06, $70, $08, $F0, $0A, $FF, $FF, $00, $80
	.byte $00, $01, $AD, $87, $07, $38, $E9, $01, $0A, $0A, $A8, $60, $AD, $87, $07, $10
	.byte $03, $4C, $4B, $B8, $20, $44, $B2, $B9, $EA, $AE, $85, $61, $B9, $EB, $AE, $85
	.byte $62, $A9, $08, $85, $65, $A9, $C0, $85, $66, $B9, $EC, $AE, $29, $7F, $8D, $0A
	.byte $07, $AE, $26, $07, $BD, $1F, $8A, $AA, $A9, $80, $9D, $62, $79, $B9, $ED, $AE
	.byte $4A, $4A, $4A, $4A, $9D, $63, $79, $B9, $EC, $AE, $29, $80, $0A, $2A, $A8, $B9
	.byte $40, $B2, $9D, $64, $79, $B9, $42, $B2, $9D, $65, $79, $A9, $00, $9D, $5C, $79
	.byte $8D, $5B, $79, $4C, $BD, $88, $A9, $00, $8D, $F0, $05, $AD, $20, $B2, $8D, $F1
	.byte $05, $AD, $21, $B2, $8D, $F2, $05, $A9, $00, $8D, $F3, $05, $20, $B4, $B3, $AD
	.byte $E5, $04, $C9, $0F, $F0, $05, $A9, $0F, $8D, $F5, $04, $20, $39, $95, $20, $3F
	.byte $92, $20, $68, $8D, $20, $20, $B3, $20, $44, $B2, $A5, $FD, $38, $E9, $01, $85
	.byte $FD, $A5, $12, $E9, $00, $85, $12, $48, $B9, $ED, $AE, $29, $0F, $85, $00, $68
	.byte $C5, $00, $F0, $0A, $A9, $01, $85, $5B, $20, $39, $92, $4C, $BE, $B2, $EE, $87
	.byte $07, $A9, $F2, $85, $67, $A9, $AB, $85, $68, $A9, $1A, $20, $74, $FE, $20, $39
	.byte $95, $AD, $87, $07, $C9, $09, $90, $03, $EE, $3A, $07, $4C, $4E, $B2, $AD, $87
	.byte $07, $10, $0A, $A9, $50, $85, $00, $A9, $B1, $85, $01, $D0, $17, $AD, $87, $07
	.byte $38, $E9, $01, $0A, $A8, $A9, $0E, $18, $79, $40, $B1, $85, $00, $A9, $AF, $79
	.byte $41, $B1, $85, $01, $AC, $F0, $05, $B1, $00, $D0, $1F, $EE, $F3, $05, $AD, $F3
	.byte $05, $0A, $AE, $87, $07, $10, $03, $18, $69, $08, $AA, $BD, $20, $B2, $8D, $F1
	.byte $05, $E8, $BD, $20, $B2, $8D, $F2, $05, $D0, $3A, $C9, $FF, $F0, $39, $48, $AC
	.byte $00, $03, $AD, $F2, $05, $99, $01, $03, $AD, $F1, $05, $99, $02, $03, $A9, $01
	.byte $99, $03, $03, $68, $99, $04, $03, $A9, $00, $99, $05, $03, $98, $18, $69, $05
	.byte $8D, $00, $03, $AD, $F1, $05, $18, $69, $01, $8D, $F1, $05, $AD, $F2, $05, $69
	.byte $00, $8D, $F2, $05, $EE, $F0, $05, $60, $22, $42, $32, $40, $80, $C0, $01, $FF
	.byte $10, $F0, $A2, $00, $B5, $96, $C9, $06, $B0, $12, $A9, $06, $95, $96, $BD, $AA
	.byte $B3, $95, $7E, $A9, $01, $95, $93, $8A, $0A, $0A, $95, $84, $BD, $7C, $A8, $95
	.byte $9C, $BD, $AD, $B3, $95, $7B, $BC, $93, $00, $B5, $84, $18, $79, $B0, $B3, $95
	.byte $84, $D9, $B2, $B3, $D0, $08, $BD, $93, $00, $49, $01, $9D, $93, $00, $20, $4D
	.byte $AD, $A9, $02, $9D, $99, $00, $8A, $85, $A2, $A9, $00, $95, $90, $8A, $0A, $18
	.byte $65, $15, $29, $03, $D0, $0D, $B5, $96, $18, $69, $01, $C9, $09, $90, $02, $A9
	.byte $06, $95, $96, $20, $6B, $AD, $E8, $E0, $03, $90, $99, $60
sub_24_B41E:
	LDA $04E5
	BNE loc_24_B428
	LDA #$E0
	STA $04F5
loc_24_B428:
	RTS
	.byte $A9, $80, $8D, $F4, $04, $A9, $00, $8D, $00, $20, $8D, $01, $20, $85, $16, $AD
	.byte $02, $20, $20, $4A, $FD, $A9, $C0, $8D, $00, $01, $A9, $80, $8D, $01, $01, $20
	.byte $6F, $FD, $A9, $A8, $8D, $00, $20, $85, $FF, $A9, $1E, $85, $16, $A9, $56, $85
	.byte $AD, $A5, $AD, $0A, $A8, $B9, $00, $C0, $85, $69, $B9, $01, $C0, $85, $6A, $20
	.byte $8A, $A5, $C6, $AD, $A5, $AD, $C9, $4E, $B0, $E7, $E6, $A4, $60, $10, $38, $48
	.byte $50, $78, $88, $98, $01, $FF, $1A, $1B, $1C, $1D, $1E, $1F, $20, $21, $22, $23
	.byte $00, $01, $02, $03, $04, $05, $01, $FF, $01, $02, $04, $08, $10, $20, $01, $02
	.byte $03, $04, $05, $06, $07, $08, $09, $0A, $0B, $0C, $0D, $0E, $0F, $10, $20, $30
	.byte $40, $50, $60, $70, $80, $90, $A0, $B0, $C0, $D0, $E0, $F0, $14, $1C, $24, $2C
	.byte $34, $3C, $44, $4C, $54, $5C, $64, $6C, $74, $7C, $84, $8C, $01, $02, $04, $08
	.byte $10, $20, $40, $80, $01, $02, $04, $08, $10, $20, $40, $80, $90, $A0, $B0, $01
	.byte $02, $04, $08, $10, $20, $80, $01, $02, $04, $08, $10, $80, $A4, $B1, $B9, $76
	.byte $B4, $8D, $00, $02, $A9, $F9, $8D, $01, $02, $A9, $00, $8D, $02, $02, $A9, $08
	.byte $8D, $03, $02, $A5, $18, $29, $0C, $F0, $16, $4A, $4A, $4A, $A8, $A5, $B1, $18
	.byte $79, $7D, $B4, $10, $02, $A9, $00, $C9, $07, $90, $02, $A9, $06, $85, $B1, $20
	.byte $93, $B5, $A5, $B1, $20, $5F, $FE, $EB, $B5, $86, $B7, $E1, $B7, $02, $B8, $F0
	.byte $B6, $57, $B7, $26, $B8, $48, $48, $AC, $00, $03, $A5, $00, $99, $01, $03, $A5
	.byte $01, $99, $02, $03, $A9, $02, $99, $03, $03, $68, $29, $F0, $4A, $4A, $4A, $4A
	.byte $AA, $BD, $7F, $B4, $99, $04, $03, $68, $29, $0F, $AA, $BD, $7F, $B4, $99, $05
	.byte $03, $A9, $00, $99, $06, $03, $98, $18, $69, $05, $8D, $00, $03, $60, $48, $AC
	.byte $00, $03, $A5, $00, $99, $01, $03, $A5, $01, $99, $02, $03, $A9, $01, $99, $03
	.byte $03, $68, $99, $04, $03, $A9, $00, $99, $05, $03, $98, $18, $69, $04, $8D, $00
	.byte $03, $60, $82, $86, $8B, $90, $94, $98, $9C, $00, $A5, $15, $29, $07, $A8, $A9
	.byte $20, $85, $09, $B9, $8B, $B5, $85, $0A, $98, $20, $5F, $FE, $C0, $B5, $C6, $B5
	.byte $CC, $B5, $D2, $B5, $D8, $B5, $DE, $B5, $E4, $B5, $EA, $B5, $A4, $09, $84, $00
	.byte $A4, $0A, $84, $01, $4C, $2E, $B5, $AD, $EE, $04, $4C, $B5, $B5, $AD, $DF, $04
	.byte $4C, $B5, $B5, $AD, $FE, $04, $4C, $B5, $B5, $AD, $FF, $04, $4C, $B5, $B5, $AD
	.byte $D0, $04, $4C, $B5, $B5, $AD, $D1, $04, $4C, $B5, $B5, $AD, $D2, $04, $4C, $B5
	.byte $B5, $60, $A5, $18, $29, $03, $F0, $03, $4C, $73, $B6, $A5, $18, $29, $80, $F0
	.byte $03, $4C, $93, $B6, $A5, $18, $29, $10, $F0, $1C, $AD, $E4, $04, $C9, $40, $F0
	.byte $12, $A9, $00, $8D, $23, $7A, $A9, $20, $85, $00, $A9, $5A, $85, $01, $A9, $FC
	.byte $20, $67, $B5, $4C, $A1, $B6, $A5, $18, $29, $40, $F0, $26, $AD, $E5, $04, $C9
	.byte $0A, $F0, $08, $C9, $09, $F0, $04, $C9, $10, $90, $17, $AD, $E4, $04, $D0, $12
	.byte $A9, $40, $8D, $F4, $04, $A9, $20, $85, $00, $A9, $5A, $85, $01, $A9, $07, $20
	.byte $67, $B5, $A5, $18, $29, $20, $F0, $1F, $AD, $EF, $04, $49, $18, $8D, $EF, $04
	.byte $A9, $20, $85, $00, $A9, $5C, $85, $01, $AD, $EF, $04, $29, $08, $4A, $4A, $4A
	.byte $A8, $B9, $71, $B6, $20, $67, $B5, $60, $FC, $08, $4A, $A8, $A5, $B2, $18, $79
	.byte $8F, $B4, $10, $02, $A9, $53, $C9, $54, $90, $02, $A9, $00, $85, $B2, $A0, $20
	.byte $84, $00, $A0, $50, $84, $01, $20, $2E, $B5, $60, $A5, $B2, $18, $69, $10, $C9
	.byte $54, $90, $E9, $29, $0F, $4C, $85, $B6, $A4, $B2, $B9, $91, $B4, $C0, $4E, $90
	.byte $04, $8D, $F6, $04, $60, $C0, $47, $90, $04, $8D, $F3, $04, $60, $C0, $3C, $90
	.byte $04, $8D, $F2, $04, $60, $C0, $34, $90, $04, $8D, $F1, $04, $60, $C0, $06, $90
	.byte $04, $8D, $F5, $04, $60, $8D, $F4, $04, $60, $0D, $0E, $0D, $04, $FC, $FC, $01
	.byte $00, $12, $04, $FC, $FC, $1B, $12, $07, $0E, $11, $13, $00, $0B, $0B, $FC, $FC
	.byte $FC, $00, $06, $0C, $12, $18, $1E, $A5, $18, $29, $03, $F0, $60, $4A, $A8, $A5
	.byte $B3, $18, $79, $8F, $B4, $10, $02, $A9, $03, $C9, $04, $90, $02, $A9, $00, $85
	.byte $B3, $0A, $48, $0A, $85, $00, $68, $18, $65, $00, $AA, $AC, $00, $03, $A9, $21
	.byte $99, $01, $03, $A9, $F0, $99, $02, $03, $A9, $06, $99, $03, $03, $BD, $D2, $B6
	.byte $99, $04, $03, $BD, $D3, $B6, $99, $05, $03, $BD, $D4, $B6, $99, $06, $03, $BD
	.byte $D5, $B6, $99, $07, $03, $BD, $D6, $B6, $99, $08, $03, $BD, $D7, $B6, $99, $09
	.byte $03, $A9, $00, $99, $0A, $03, $98, $18, $69, $09, $8D, $00, $03, $60, $A5, $18
	.byte $29, $03, $F0, $28, $4A, $A8, $A5, $B4, $18, $79, $8F, $B4, $10, $02, $A9, $00
	.byte $C9, $09, $90, $02, $A9, $08, $85, $B4, $C9, $08, $D0, $02, $A9, $FF, $A0, $22
	.byte $84, $00, $A0, $30, $84, $01, $18, $69, $1B, $20, $67, $B5, $60, $A5, $18, $29
	.byte $03, $F0, $28, $4A, $A8, $A5, $B5, $18, $79, $8F, $B4, $10, $02, $A9, $00, $C9
	.byte $09, $90, $02, $A9, $08, $85, $B5, $C9, $08, $D0, $02, $A9, $FF, $A0, $20, $84
	.byte $00, $A0, $F0, $84, $01, $18, $69, $1B, $20, $67, $B5, $A5, $18, $29, $10, $F0
	.byte $26, $A2, $00, $8E, $26, $07, $A9, $01, $8D, $3A, $07, $8D, $2C, $07, $A5, $B5
	.byte $C9, $07, $D0, $00, $C9, $08, $90, $03, $18, $69, $01, $9D, $81, $79, $8D, $29
	.byte $07, $20, $7B, $9E, $4C, $BD, $88, $60, $A5, $18, $29, $10, $F0, $1A, $20, $7B
	.byte $9E, $A2, $00, $8E, $26, $07, $A9, $01, $8D, $2C, $07, $A9, $07, $9D, $81, $79
	.byte $A9, $01, $8D, $87, $07, $4C, $E8, $8E, $60, $A5, $18, $29, $10, $F0, $1D, $20
	.byte $7B, $9E, $A2, $00, $8E, $26, $07, $A9, $01, $8D, $2C, $07, $A9, $09, $9D, $81
	.byte $79, $8D, $29, $07, $A9, $80, $8D, $87, $07, $4C, $E8, $8E, $60, $A5, $18, $29
	.byte $10, $F0, $1E, $A9, $01, $8D, $29, $7C, $A5, $B4, $C9, $08, $90, $03, $18, $69
	.byte $01, $8D, $81, $79, $8D, $82, $79, $8D, $29, $07, $20, $7B, $9E, $A9, $06, $85
	.byte $A4, $60, $A9, $8A, $85, $61, $A9, $B5, $85, $62, $A9, $E1, $85, $65, $A9, $CD
	.byte $85, $66, $A9, $0A, $8D, $0A, $07, $AE, $26, $07, $BD, $1F, $8A, $AA, $A9, $80
	.byte $9D, $62, $79, $A9, $00, $9D, $63, $79, $A9, $80, $9D, $64, $79, $A9, $01, $9D
	.byte $65, $79, $A9, $00, $9D, $5C, $79, $8D, $5B, $79, $8D, $F4, $05, $8D, $F5, $05
	.byte $8D, $F6, $05, $4C, $BD, $88, $4C, $B9, $B9, $A9, $FF, $85, $90, $85, $75, $A9
	.byte $20, $85, $A2, $A9, $04, $8D, $1C, $07, $AD, $28, $B2, $8D, $F1, $05, $AD, $29
	.byte $B2, $8D, $F2, $05, $A9, $00, $8D, $F3, $05, $A9, $01, $8D, $BF, $04, $A5, $FC
	.byte $8D, $36, $05, $AD, $E5, $04, $C9, $C0, $F0, $05, $A9, $C0, $8D, $F5, $04, $20
	.byte $39, $95, $20, $3F, $92, $20, $68, $8D, $20, $4A, $FD, $20, $D5, $9F, $20, $20
	.byte $B3, $A5, $12, $C9, $0B, $B0, $AF, $C9, $0A, $D0, $23, $A5, $FD, $C9, $40, $90
	.byte $1D, $D0, $03, $20, $5B, $B9, $A5, $15, $29, $03, $D0, $12, $AD, $F5, $05, $C9
	.byte $04, $B0, $0B, $18, $69, $5A, $85, $5E, $20, $37, $A5, $EE, $F5, $05, $A5, $15
	.byte $29, $01, $D0, $44, $A5, $FD, $18, $69, $01, $85, $FD, $A5, $12, $69, $00, $85
	.byte $12, $C9, $0B, $D0, $03, $20, $76, $B9, $AD, $F4, $05, $0A, $A8, $B9, $30, $B2
	.byte $C5, $FD, $D0, $24, $B9, $31, $B2, $C5, $12, $D0, $1D, $EE, $F4, $05, $AD, $28
	.byte $B2, $8D, $F1, $05, $AD, $29, $B2, $8D, $F2, $05, $A9, $00, $8D, $F3, $05, $98
	.byte $4A, $A8, $B9, $19, $B2, $8D, $F0, $05, $A9, $00, $85, $5B, $20, $39, $92, $4C
	.byte $B2, $B8, $A9, $E1, $20, $A1, $B9, $A5, $FD, $18, $69, $FF, $95, $91, $A5, $12
	.byte $69, $00, $95, $76, $A9, $40, $95, $A3, $A9, $01, $95, $88, $60, $A9, $09, $20
	.byte $A1, $B9, $A5, $FD, $18, $69, $70, $95, $91, $A5, $12, $69, $00, $95, $76, $A9
	.byte $90, $95, $A3, $A9, $00, $95, $88, $A9, $0E, $95, $9A, $A9, $5E, $85, $5E, $20
	.byte $37, $A5, $A9, $80, $8D, $F7, $05, $60, $A2, $00, $9D, $57, $06, $A9, $5E, $85
	.byte $67, $A9, $D6, $85, $68, $A9, $00, $20, $95, $FE, $A9, $02, $9D, $47, $06, $60
	.byte $A5, $9A, $C9, $0F, $D0, $40, $A9, $80, $8D, $D3, $05, $A9, $92, $8D, $1A, $07
	.byte $AD, $F7, $05, $D0, $17, $AD, $F5, $00, $0D, $F6, $00, $29, $90, $F0, $27, $A9
	.byte $01, $8D, $3A, $07, $A9, $09, $8D, $87, $07, $4C, $4E, $B2, $CE, $F7, $05, $29
	.byte $1F, $D0, $13, $AD, $F7, $05, $4A, $4A, $4A, $4A, $4A, $18, $69, $5F, $85, $5E
	.byte $8D, $10, $01, $20, $37, $A5, $4C, $B2, $B8
	.res 1534, $FF
