; Bank 0 ($00), mapped at $C000-$DFFF
; ROM file offset $00010

.segment "PRG00"

dat_00_C000:
	.byte $08
dat_00_C001:
	.byte $C0, $31, $C0, $4E, $C0, $75, $C0, $03, $03, $08, $05, $06, $11, $12, $13, $14
	.byte $01, $07, $02, $0C, $0D, $0E, $0F, $07, $03, $03, $03, $03, $03, $03, $07, $04
	.byte $07, $04, $04, $03, $03, $03, $03, $03, $07, $04, $07, $04, $04, $04, $04, $04
	.res 29, $03
	.byte $01, $07, $02, $0C, $0D, $0E, $0F, $05, $06, $11, $12, $13, $14, $08, $07, $04
	.byte $07, $04, $04, $08
	.res 18, $03
	.byte $08, $01, $07, $02, $0C, $0D, $0E, $0F, $05, $06, $11, $12, $13, $14, $07, $03
	.byte $03, $03, $03, $08, $07, $04, $07, $04, $04, $08, $08, $04
	.res 16, $10
	.byte $0F, $0E, $0D, $0C, $0B, $0A, $09, $08, $07, $06, $05, $04, $03, $02, $01, $00
	.byte $00, $01, $02, $03, $04, $05, $06, $07, $08, $09, $0A, $0B, $0C, $0D, $0E, $0F
	.res 16, $F0
	.res 17, $00
	.byte $10, $20, $30, $40, $50, $60, $70, $80, $90, $A0, $B0, $C0, $D0, $E0, $F0, $F0
	.byte $E0, $D0, $C0, $B0, $A0, $90, $80, $70, $60, $50, $40, $30, $20, $10
	.res 17, $00
	.res 32, $F0
	.byte $02, $02, $02, $02, $03, $03, $03, $03, $04, $04, $04, $04, $03, $03, $03, $02
	.res 16, $F0
	.byte $0F, $0E, $0E, $0D, $0D, $0D, $0C, $0C, $0B, $0B, $0A, $0A, $09, $09, $08, $08
	.byte $07, $06, $06, $05, $05, $05, $04, $04, $03, $03, $02, $02, $01, $01, $00, $00
	.byte $00, $00, $01, $01, $02, $02, $03, $03, $04, $04, $05, $05, $05, $06, $06, $07
	.byte $08, $08, $09, $09, $0A, $0A, $0B, $0B, $0C, $0C, $0D, $0D, $0D, $0E, $0E, $0F
	.byte $0E, $0D, $0B, $0A, $09, $09, $08, $08, $08, $08, $08, $09, $09, $0A, $0B, $0D
	.byte $00, $00, $10, $10, $20, $20, $30, $30, $40, $40, $50, $50, $50, $60, $60, $70
	.byte $80, $80, $90, $90, $A0, $A0, $B0, $B0, $C0, $C0, $D0, $D0, $D0, $E0, $E0, $F0
	.byte $F0, $E0, $E0, $D0, $D0, $D0, $C0, $C0, $B0, $B0, $A0, $A0, $90, $90, $80, $80
	.byte $70, $60, $60, $50, $50, $50, $40, $40, $30, $30, $20, $20, $10, $10, $00, $00
dat_00_C1E0:
	.byte $00, $FD, $03, $00, $00, $FD, $03, $00, $00, $00, $00, $00, $FE, $FE, $02, $02
	.byte $00, $FE, $FE, $02, $02
dat_00_C1F5:
	.byte $00, $FE, $02, $00, $00, $FE, $02, $00, $00, $80, $00, $80, $FF, $FF, $01, $01
	.byte $00, $FF, $FF, $01, $01
dat_00_C20A:
	.byte $FF, $FF, $FF, $DA, $FF, $FF, $FF, $DA, $FF, $FF, $FF, $C1, $FF, $FF, $FF, $DA
	.byte $FF, $FF, $FF, $DB, $02, $3F, $8A, $C0, $FF, $FF, $FF, $DA, $FF, $FF, $8A, $DA
	.byte $FF, $FF, $FF, $DA, $FF, $FF, $FF, $DA, $FF, $FF, $FF, $DA, $FF, $FF, $FF, $DA
	.byte $FF, $FF, $FF, $DA, $FF, $FF, $FF, $C1, $FF, $FF, $FF, $DB
dat_00_C246:
	.byte $00
dat_00_C247:
	.byte $10
dat_00_C248:
	.byte $03, $10, $00, $03, $06, $0A, $01, $06, $0A, $07, $00, $10, $08, $10, $00, $08
	.byte $07, $09, $00, $07, $09, $0F, $0C, $20, $08, $20, $0C, $08, $0B, $15, $00, $0B
	.byte $15, $0F, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $10
	.byte $08, $10, $00, $08, $08, $08, $01, $08, $08, $0E, $00, $10, $0C, $10, $00, $0C
	.byte $06, $0A, $01, $06, $0A, $17, $00, $20, $0C, $20, $00, $0C, $0F, $11, $01, $0F
	.byte $11, $17, $00, $10, $08, $10, $00, $08, $08, $08, $08, $08, $08, $08, $10, $20
	.byte $08, $20, $10, $08, $08, $18, $01, $08, $18, $0E, $04, $04, $14, $04, $04, $1C
	.byte $0C, $0C, $14, $0C, $0C, $1C, $00, $10, $08, $10, $00, $08, $06, $0A, $00, $06
	.byte $0A, $1F, $00, $30, $08, $30, $00, $08, $20, $10, $01, $20, $10, $0E, $00, $30
	.byte $08, $30, $00, $08, $0D, $23, $01, $0D, $23, $0E, $0E, $02, $01, $0E, $02, $0E
	.byte $04, $04, $08
dat_00_C2EB:
	.byte $02
dat_00_C2EC:
	.byte $04
dat_00_C2ED:
	.byte $02
dat_00_C2EE:
	.byte $08, $01, $0D, $02, $08, $02, $0C, $02, $18, $0A, $1B, $FE, $12, $08, $38, $08
	.byte $38, $02, $1F, $FE, $12, $02, $1B, $FE, $22, $02, $14, $02, $0C, $02, $2B, $FE
	.byte $12, $02, $14, $02, $1C, $02, $0C, $02, $14, $00, $1F, $FF, $0E, $01, $0E, $FE
	.byte $0D, $04, $11, $0A, $13, $04, $08, $05, $28, $02, $2B, $02, $0C
dat_00_C32B:
	.byte $00, $E2, $E2, $E2, $E2, $0D, $C1, $51, $E0, $0D, $C1, $C1, $C1, $C1, $4B, $11
	.byte $11, $11, $11, $51, $11, $11, $41, $01, $0D, $C1, $C1, $C1, $02, $01, $C1, $C0
	.byte $C0, $EB, $C1, $CB, $A5, $E0, $A8, $A8, $A8, $01, $02, $02, $A8, $07, $AB, $41
	.byte $40, $12, $61, $01, $A2, $A2, $A8, $A8, $A8, $01, $A3, $01, $A8, $01, $A8, $51
	.byte $A3, $C1, $11, $01, $A8, $40, $02, $A6, $A1, $01, $C1, $0D, $0D, $00, $02, $41
	.byte $41, $A1, $C1, $41, $CC, $41, $07, $07, $01, $41, $4D, $4D, $4D, $4D, $4D, $4D
	.byte $C1, $01, $01, $0D, $01, $A0, $A0, $4D, $41, $01, $01, $4C, $11, $11, $11, $11
	.byte $51, $11, $11, $01, $01, $C1, $01, $01, $41, $41, $1D, $1D, $1D, $0D, $1D, $0D
	.byte $11, $02, $02, $01, $01, $11, $0D, $02, $01, $41, $11, $11, $11, $11, $E1, $41
	.byte $A1, $A1, $A1, $A1, $C1, $C1, $C1, $C1, $02, $02, $02, $02, $00, $AE, $41, $41
	.byte $02, $02, $0A, $0A, $02, $02, $0A, $0A, $AB, $AB, $A0, $A0, $AF, $0C, $AB, $41
	.byte $4D, $AF, $AE, $01, $C9, $69, $46, $64, $64, $64, $E1, $E1, $A5, $09, $09, $01
	.byte $11, $E0, $0D, $0D, $E2, $E2, $06, $02, $E0, $E6, $E1, $E0, $00, $00, $00, $00
	.byte $00, $00, $00, $00
dat_00_C3FF:
	.byte $40, $E8, $58, $D0, $70, $B8, $88, $A0, $40, $E8, $58, $D0, $70, $B8, $88
sub_00_C40E:
	LDY $0657,X
	CPY #$E0
	BCC loc_00_C41A
	TYA
	SEC
	SBC #$2C
	TAY
loc_00_C41A:
	RTS
	.byte $32, $05, $AD, $E4, $04, $D0, $0D, $A9, $E2, $85, $67, $A9, $C2, $85, $68, $A9
	.byte $1E, $4C, $95, $FE, $60, $A0, $05, $B9, $43, $04, $F0, $06, $88, $10, $F8, $68
	.byte $68, $60, $20, $41, $DF, $D0, $F8, $A9, $00, $99, $B5, $04, $60
sub_00_C448:
	LDX #$04
loc_00_C44A:
	LDA $0647,X
	BEQ loc_00_C457
	DEX
	BPL loc_00_C44A
	PLA
	PLA
	LDX $CD
	RTS
loc_00_C457:
	JSR sub_00_D65E
	LDA #$02
	STA $0647,X
	RTS
sub_00_C460:
	PHA
	TYA
	TAX
	PLA
sub_00_C464:
	CLC
	ADC #$05
	JSR sub_00_C46D
	LDX $CD
	RTS
sub_00_C46D:
	PHA
	STY $0E
	JSR sub_00_C494
	PLA
	STA $0790,Y
	LDA a:$00B5,X
	SEC
	SBC #$10
	CMP #$C0
	BCC loc_00_C483
	LDA #$05
loc_00_C483:
	STA $079A,Y
	LDA a:$00AC,X
	STA $079F,Y
	LDA #$30
	STA $0795,Y
	LDY $0E
	RTS
sub_00_C494:
	LDY #$04
loc_00_C496:
	LDA $0790,Y
	BEQ loc_00_C4A0
	DEY
	BPL loc_00_C496
	LDY #$04
loc_00_C4A0:
	RTS
	.byte $A0, $03, $B9, $2F, $04, $F0, $05, $88, $10, $F8, $A0, $03, $AD, $F2, $04, $09
	.byte $01, $8D, $F2, $04, $A9, $01, $99, $2F, $04, $A5, $00, $38, $ED, $36, $05, $E9
	.byte $18, $99, $33, $04, $A5, $01, $38, $E5, $FD, $99, $37, $04, $A9, $FB, $99, $3B
	.byte $04, $A9, $01, $99, $3F, $04, $60, $FF, $01, $FF, $00, $B5, $D9, $29, $03, $D0
	.byte $19, $AD, $A0, $04, $38, $E9, $34, $C9, $02, $B0, $0F, $A8, $B5, $91, $79, $D8
	.byte $C4, $95, $91, $B5, $76, $79, $DA, $C4, $95, $76, $60, $AD, $5D, $05, $D0, $FA
	.byte $AD, $A0, $04, $38, $E9, $34, $C9, $02, $B0, $F0, $A8, $B9, $D8, $C4, $A0, $FF
	.byte $55, $BE, $30, $02, $A0, $01, $8C, $A6, $07, $60
sub_00_C51B:
	LDA $D9,X
	BPL loc_00_C539
	LDA $A3,X
	SEC
	SBC $0536
	AND #$F0
	CLC
	ADC #$01
	CLC
	ADC $0536
	STA $A3,X
	LDA #$00
	ADC #$00
	STA $88,X
	JMP loc_00_C548
loc_00_C539:
	LDA $06CD,X
	BNE loc_00_C54D
	LDA $A3,X
	AND #$F0
	CLC
	ADC $0690
	STA $A3,X
loc_00_C548:
	LDA #$00
	STA $D0,X
	RTS
loc_00_C54D:
	LDA $A3,X
	AND #$F0
	CLC
	ADC $0690
	STA $A3,X
	JMP loc_00_C548
sub_00_C55A:
	LDA #$FF
	BNE loc_00_C564
	LDA #$08
	BNE loc_00_C564
sub_00_C562:
	LDA #$04
loc_00_C564:
	PHA
	CPX #$05
	BNE loc_00_C571
	LDA $79EA,X
	BEQ loc_00_C571
	DEC $79EA,X
loc_00_C571:
	LDA $D9,X
	STA $7C1B
	LDA #$00
	STA $D9,X
	STA $0690
	STA $07A6
	LDA $06CD,X
	BEQ loc_00_C58A
	LDA #$0F
	STA $0690
loc_00_C58A:
	JSR sub_00_C72A
	PLA
	STA $00
	LDY $0636
	LDA $0634
	CMP $7CE7,Y
	BCC loc_00_C5A6
	LDA #$01
	LDY $BE,X
	BPL loc_00_C5A2
	ASL A
loc_00_C5A2:
	ORA $D9,X
	STA $D9,X
loc_00_C5A6:
	LDY $0635
	LDA $D0,X
	BPL loc_00_C5CB
	LDA $0559
	BEQ loc_00_C5BC
	LDA $0633
	CMP $7CE3,Y
	BCC loc_00_C5CA
	BCS loc_00_C5C4
loc_00_C5BC:
	LDA $0633
	CMP $7CE7,Y
	BCC loc_00_C5CA
loc_00_C5C4:
	LDA $D9,X
	ORA #$08
	STA $D9,X
loc_00_C5CA:
	RTS
loc_00_C5CB:
	LDA $0633
	CMP $7CE3,Y
	BCS loc_00_C5D6
	JMP loc_00_C6B4
loc_00_C5D6:
	LDY $0559
	BNE loc_00_C5DE
	JMP loc_00_C69B
loc_00_C5DE:
	CMP #$A8
	BEQ loc_00_C5F2
	CMP #$AA
	BEQ loc_00_C5F2
	CMP #$37
	BEQ loc_00_C5F2
	CMP #$AB
	BEQ loc_00_C5F2
	CMP #$F9
	BNE loc_00_C5F5
loc_00_C5F2:
	JMP loc_00_C6F5
loc_00_C5F5:
	LDA $A3,X
	LDY $D9,X
	BPL loc_00_C5FF
	SEC
	SBC $0536
loc_00_C5FF:
	AND #$0F
	STA $00
	LDA $0F
	AND #$0F
	STA $0F
	LDY $060A
	LDA dat_00_C1F5,Y
	CMP #$80
	BNE loc_00_C616
	JMP loc_00_C6B4
loc_00_C616:
	LDA #$90
	STA $84
	TYA
	LSR A
	LSR A
	LSR A
	LSR A
	CLC
	ADC #$C0
	STA $85
	TYA
	ASL A
	ASL A
	ASL A
	ASL A
	CLC
	ADC $0F
	TAY
	LDA $06CD,X
	BEQ loc_00_C648
	LDA ($84),Y
	LSR A
	LSR A
	LSR A
	LSR A
	STA $01
	LDA $00
	CMP #$04
	BCC loc_00_C658
	CMP $01
	BEQ loc_00_C658
	BCC loc_00_C658
	BCS loc_00_C6B4
loc_00_C648:
	LDA ($84),Y
	AND #$0F
	STA $01
	LDA $00
	CMP #$0C
	BCS loc_00_C658
	CMP $01
	BCC loc_00_C6B4
loc_00_C658:
	LDA $01
	STA $0690
	LDA $D9,X
	ORA #$04
	STA $D9,X
sub_00_C663:
	LDY $060A
	LDA $BE,X
	LSR A
	LSR A
	LSR A
	LSR A
	BNE loc_00_C670
	LDA #$01
loc_00_C670:
	CMP #$08
	BCC loc_00_C676
	ORA #$F0
loc_00_C676:
	LDX dat_00_C1F5,Y
	CPX #$00
	BNE loc_00_C680
	LDX #$00
	TXA
loc_00_C680:
	CPX #$00
	BPL loc_00_C687
	JSR sub_00_DF3B
loc_00_C687:
	STX $00
	LDX $CD
	STA $07A7,X
	LDA $00
	LDY $BE,X
	BPL loc_00_C697
	JSR sub_00_DF3B
loc_00_C697:
	STA $07A6
	RTS
loc_00_C69B:
	LDA $0581
	BNE loc_00_C6AD
	LDA $06CD,X
	BNE loc_00_C6E4
	LDA $A3,X
	AND #$0F
	CMP $00
	BCS loc_00_C6B3
loc_00_C6AD:
	LDA $D9,X
	ORA #$04
	STA $D9,X
loc_00_C6B3:
	RTS
loc_00_C6B4:
	LDA $0559
	BEQ loc_00_C6E3
	LDY #$00
	LDA $06CD,X
	BEQ loc_00_C6C9
	LDA $07A7,X
	JSR sub_00_DF3B
	JMP loc_00_C6CC
loc_00_C6C9:
	LDA $07A7,X
loc_00_C6CC:
	BEQ loc_00_C6E3
	BPL loc_00_C6D1
	DEY
loc_00_C6D1:
	CLC
	ADC $A3,X
	STA $A3,X
	TYA
	ADC $88,X
	STA $88,X
	LDA #$00
	STA $07A7,X
	JMP sub_00_C55A
loc_00_C6E3:
	RTS
loc_00_C6E4:
	LDA $A3,X
	AND #$0F
	STA $01
	LDA #$10
	SEC
	SBC $00
	CMP $01
	BCS loc_00_C6B3
	BCC loc_00_C6AD
loc_00_C6F5:
	LDA $0647,X
	CMP #$06
	BEQ loc_00_C717
	CMP #$04
	BEQ loc_00_C717
	LDY $06CD,X
	BNE loc_00_C718
	LDA $A3,X
	AND #$F0
	SEC
	SBC #$01
	STA $A3,X
	LDA $88,X
	SBC #$00
	STA $88,X
	JMP sub_00_C55A
loc_00_C717:
	RTS
loc_00_C718:
	LDA $A3,X
	AND #$F0
	CLC
	ADC #$10
	STA $A3,X
	LDA $88,X
	ADC #$00
	STA $88,X
	JMP sub_00_C55A
sub_00_C72A:
	LDY #$A2
	JSR sub_00_C848
	ASL A
	ROL A
	ROL A
	AND #$03
	STA $00
	TAY
	LDA $E5
	CMP $7CE3,Y
	BCS loc_00_C797
	LDX #$00
	CMP #$D7
	BEQ loc_00_C76A
	CMP #$E0
	BEQ loc_00_C76A
	CMP #$E1
	BEQ loc_00_C76A
	LDA $0556
	CMP #$04
	BNE loc_00_C759
	LDA $E5
	CMP #$E2
	BCS loc_00_C76A
loc_00_C759:
	LDA $0556
	ASL A
	ASL A
	CLC
	ADC $00
	TAY
	LDA dat_00_C20A,Y
	CMP $E5
	BCS loc_00_C76A
	INX
loc_00_C76A:
	TXA
	LDX $CD
	CMP $0694,X
	BEQ loc_00_C794
	PHA
	LDA $E5
	LDY $00
	CMP $7CE3,Y
	PLA
	BCS loc_00_C794
	PHA
	LDA $0458,X
	PHA
	ASL A
	ROL A
	ROL A
	AND #$03
	TAY
	PLA
	CMP $7CE3,Y
	PLA
	BCS loc_00_C794
	PHA
	JSR sub_00_C9C4
	PLA
loc_00_C794:
	STA $0694,X
loc_00_C797:
	LDA $E5
	STA $0458,X
	LDY $03CA
	LDA dat_04_A0FC,Y
	AND #$F0
	LSR A
	STA $00
	LSR A
	CLC
	ADC $00
	PHA
	TAY
	LDA $D0,X
	BPL loc_00_C7B4
	INY
	INY
	INY
loc_00_C7B4:
	JSR sub_00_C848
	STA $04A0
	STA $0633
	PHA
	LDY $0556
	LDA dat_62_83A1,Y
	BEQ loc_00_C7D5
	SEC
	SBC $E5
	CMP #$02
	BCS loc_00_C7D5
	INC $06C4,X
	LDA #$06
	STA $0647,X
loc_00_C7D5:
	PLA
	ASL A
	ROL A
	ROL A
	AND #$03
	STA $0635
	TAY
	LDA $04A5
	STA $0F
	LDA $0559
	BEQ loc_00_C80B
	LDA $E5
	CMP $7CE3,Y
	BCC loc_00_C80B
	PHA
	TYA
	ASL A
	TAX
	LDA dat_00_C000,X
	STA $02
	LDA dat_00_C001,X
	STA $03
	PLA
	SEC
	SBC $7CE3,Y
	TAY
	LDA ($02),Y
	STA $060A
	LDX $CD
loc_00_C80B:
	LDA #$00
	STA $04A1
	PLA
	CMP #$0C
	BNE loc_00_C82B
	LDY $0559
	BEQ loc_00_C82B
	PHA
	LDA $7C1B
	AND #$04
	TAY
	PLA
	CPY #$00
	BEQ loc_00_C82B
	LDY #$9C
	JMP loc_00_C82F
loc_00_C82B:
	CLC
	ADC #$06
	TAY
loc_00_C82F:
	LDA $BE,X
	BMI loc_00_C836
	INY
	INY
	INY
loc_00_C836:
	JSR sub_00_C848
	STA $04A1
	STA $0634
	ASL A
	ROL A
	ROL A
	AND #$03
	STA $0636
	RTS
sub_00_C848:
	LDA $03D6
	BEQ loc_00_C850
	JMP loc_00_C95A
loc_00_C850:
	LDA $0581
	BEQ loc_00_C890
	BPL loc_00_C86D
	LDA $A3,X
	CLC
	ADC dat_00_C247,Y
	SEC
	SBC $0536
	CMP #$20
	BCS loc_00_C86D
	LDA #$00
	STA $04A2
	JMP loc_00_C8B6
loc_00_C86D:
	LDA $A3,X
	CLC
	ADC dat_00_C247,Y
	SEC
	SBC $0536
	CMP #$A0
	BCC loc_00_C890
	SBC #$10
	AND #$F0
	STA $04A3
	LDA $D9,X
	ORA #$80
	STA $D9,X
	LDA #$01
	STA $04A2
	JMP loc_00_C8B6
loc_00_C890:
	LDA $06CD,X
	BEQ loc_00_C89E
	LDA $A3,X
	CLC
	ADC dat_00_C246,Y
	JMP loc_00_C8A4
loc_00_C89E:
	LDA $A3,X
	CLC
	ADC dat_00_C247,Y
loc_00_C8A4:
	AND #$F0
	STA $04A3
	LDA $88,X
	ADC #$00
	STA $04A2
	BEQ loc_00_C8BF
	CMP #$02
	BCS loc_00_C910
loc_00_C8B6:
	PHA
	LDA $04A3
	CMP #$B0
	PLA
	BCS loc_00_C910
loc_00_C8BF:
	AND #$01
	STA $02
	LDA $91,X
	ADC dat_00_C248,Y
	STA $04A5
	LDA $76,X
	ADC #$00
	STA $04A4
	CMP #$10
	BCS loc_00_C910
	PHA
	LDA $D9,X
	BPL loc_00_C8EE
	LDA $02
	PHA
	LDA #$85
	STA $67
	LDA #$C2
	STA $68
	LDA #$1E
	JSR sub_63_FE95
	PLA
	STA $02
loc_00_C8EE:
	PLA
loc_00_C8EF:
	ASL A
	TAY
	LDA dat_62_8000,Y
	STA $00
	LDA dat_62_8001,Y
	ADC $02
	STA $01
	LDA $04A5
	LSR A
	LSR A
	LSR A
	LSR A
	ORA $04A3
	TAY
loc_00_C908:
	LDA ($00),Y
	JSR sub_00_C9AB
	JMP loc_00_C912
loc_00_C910:
	LDA #$00
loc_00_C912:
	STA $E5
	RTS
sub_00_C915:
	LDA $03D6
	BNE loc_00_C93F
	LDA $04A2
	CMP #$02
	BCS loc_00_C910
	AND #$01
	STA $02
	BEQ loc_00_C92E
	LDA $04A3
	CMP #$B0
	BCS loc_00_C910
loc_00_C92E:
	LDA $04A3
	AND #$F0
	STA $04A3
	LDA $04A4
	CMP #$10
	BCS loc_00_C910
	BCC loc_00_C8EF
loc_00_C93F:
	LDA $04A3
	AND #$F0
	STA $04A3
	STA $02
	LDA $04A2
	CMP #$10
	BCS loc_00_C910
	ADC #$60
	STA $01
	LDA $04A5
	JMP loc_00_C992
loc_00_C95A:
	LDA $06CD,X
	BEQ loc_00_C968
	LDA $A3,X
	CLC
	ADC dat_00_C246,Y
	JMP loc_00_C96E
loc_00_C968:
	LDA $A3,X
	CLC
	ADC dat_00_C247,Y
loc_00_C96E:
	AND #$F0
	STA $04A3
	STA $02
	LDA $88,X
	ADC #$00
	STA $04A2
	CMP #$10
	BCS loc_00_C910
	ADC #$60
	STA $01
	LDA $76,X
	STA $04A4
	LDA $91,X
	CLC
	ADC dat_00_C248,Y
	STA $04A5
loc_00_C992:
	LSR A
	LSR A
	LSR A
	LSR A
	ORA $02
	STA $00
	LDY #$00
	JMP loc_00_C908
dat_00_C99F:
	.byte $40, $67, $66, $05
dat_00_C9A3:
	.byte $67, $40, $40, $40
dat_00_C9A7:
	.byte $03, $00, $00, $00
sub_00_C9AB:
	LDY $055D
	BEQ loc_00_C9C3
	LDY #$03
loc_00_C9B2:
	CMP dat_00_C99F,Y
	BNE loc_00_C9C0
	LDA dat_00_C9A7,Y
	STA $E6
	LDA dat_00_C9A3,Y
	RTS
loc_00_C9C0:
	DEY
	BPL loc_00_C9B2
loc_00_C9C3:
	RTS
sub_00_C9C4:
	LDA #$02
	STA $00
	LDA $79EA,X
	BNE loc_00_CA17
	LDA $0657,X
	CMP #$1F
	BEQ loc_00_CA17
	LDA $D0,X
	BMI loc_00_C9EB
	LDA $0657,X
	CMP #$62
	BEQ loc_00_CA17
	CMP #$6A
	BEQ loc_00_CA17
	CMP #$61
	BEQ loc_00_CA17
	LDA #$00
	STA $D0,X
loc_00_C9EB:
	JSR sub_00_DF41
	BNE loc_00_CA17
	LDY #$02
	INC $7A0B
	LDA $7A0B
	AND #$01
	TAY
	INY
	LDA #$01
	STA $040E,Y
	LSR A
	STA $0417,Y
	LDA $A3,X
	SEC
	SBC #$04
	AND #$F0
	CLC
	ADC $00
	STA $0411,Y
	LDA $91,X
	STA $0414,Y
loc_00_CA17:
	RTS
sub_00_CA18:
	JMP loc_00_CA1E
	.byte $35, $F0, $0C
loc_00_CA1E:
	LDA $79E0
	BEQ loc_00_CA26
	DEC $79E0
loc_00_CA26:
	LDA $ED
	CMP #$06
	BNE loc_00_CA31
	LDA #$4F
	STA $071E
loc_00_CA31:
	LDA $F1
	CMP #$03
	BNE loc_00_CA3F
	LDA $071B
	CMP #$52
	BNE loc_00_CA3F
	RTS
loc_00_CA3F:
	LDA $0684
	STA $0685
	LDA #$00
	STA $0684
	STA $07AE
	LDA #$FF
	STA $07A4
	LDA #$05
	STA $0720
	JSR sub_63_FFCA
	JSR sub_05_BA0A
	JSR sub_05_B6B2
	DEC $0554
	BPL loc_00_CA6A
	LDA #$07
	STA $0554
loc_00_CA6A:
	LDX #$07
loc_00_CA6C:
	STX $CD
	LDA $CE
	ORA $0518,X
	BNE loc_00_CAB0
	LDA $0508,X
	BEQ loc_00_CA7D
	DEC $0508,X
loc_00_CA7D:
	LDA $0510,X
	BEQ loc_00_CA85
	DEC $0510,X
loc_00_CA85:
	CPX #$05
	BCS loc_00_CAB0
	LDA $068B,X
	BEQ loc_00_CA91
	DEC $068B,X
loc_00_CA91:
	LDA $0686,X
	BEQ loc_00_CAB0
	CMP #$60
	BCC loc_00_CAAD
	LDA #$01
	LDY $0647,X
	CPY #$02
	BEQ loc_00_CAAD
	CPY #$04
	BNE loc_00_CAA9
	LDA #$03
loc_00_CAA9:
	AND $15
	BNE loc_00_CAB0
loc_00_CAAD:
	DEC $0686,X
loc_00_CAB0:
	TXA
	CLC
	ADC $0554
	TAY
	LDA dat_00_C3FF,Y
	STA $0585,X
	JSR sub_00_CB40
	JSR sub_00_DCB3
	LDA $0647,X
	BNE loc_00_CACC
	LDA #$FF
	STA $063F,X
loc_00_CACC:
	DEX
	BPL loc_00_CA6C
	LDA $05DD
	BEQ loc_00_CADF
	LDA #$18
	STA $0720
	JSR sub_63_FFCA
	JSR sub_24_A000
loc_00_CADF:
	LDA $053D
	BEQ loc_00_CAF5
	LDA $056B
	ORA $0580
	BNE loc_00_CAF0
	LDA $D8
	BNE loc_00_CAF5
loc_00_CAF0:
	LDA #$00
	STA $053D
loc_00_CAF5:
	LDA $055A
	BNE loc_00_CB2D
	LDY #$00
	LDA $0526,Y
	BNE loc_00_CB0D
	INY
	LDA $0526,Y
	BNE loc_00_CB0D
	INY
	LDA $0526,Y
	BEQ loc_00_CB2D
loc_00_CB0D:
	STA $055A
	LDA $0529,Y
	STA $0520
	LDA $052C,Y
	STA $0521
	LDA $052F,Y
	STA $0522
	LDA $0532,Y
	STA $0523
	LDA #$00
	STA $0526,Y
loc_00_CB2D:
	LDA $03C7
	BEQ loc_00_CB3A
	STA $0555
	LDA #$00
	STA $07AF
loc_00_CB3A:
	RTS
dat_00_CB3B:
	.byte $00, $24, $48, $6C, $90
sub_00_CB40:
	LDA $0647,X
	BEQ loc_00_CB3A
	CMP #$08
	BEQ loc_00_CB89
	LDA $0657,X
	CMP #$E0
	BCC loc_00_CB57
	SEC
	SBC #$E0
	LDY #$29
	BNE loc_00_CB69
loc_00_CB57:
	LDY #$04
loc_00_CB59:
	LDA $0657,X
	CMP dat_00_CB3B,Y
	BCS loc_00_CB64
	DEY
	BNE loc_00_CB59
loc_00_CB64:
	INY
	SEC
	SBC loc_00_CB3A,Y
loc_00_CB69:
	STA $03CA
	STY $0720
	TAY
	JSR sub_63_FFCA
	LDA $79E4,X
	BNE loc_00_CB89
	LDX #$00
	LDA dat_04_A144,Y
	BEQ loc_00_CB87
	BPL loc_00_CB82
	INX
loc_00_CB82:
	AND #$7F
	STA $071D,X
loc_00_CB87:
	LDX $CD
loc_00_CB89:
	JSR sub_00_DFC5
	JSR sub_00_D9CA
	JSR sub_00_D986
	LDA $0647,X
	CMP #$01
	BEQ loc_00_CBA1
	LDA $0518,X
	BEQ loc_00_CBA1
	JMP loc_00_DFED
loc_00_CBA1:
	LDA $0647,X
	JSR sub_63_FE5F
	.word loc_00_D56D
	.word loc_00_D577
	.word loc_00_D6D5
	.word loc_00_CC10
	.word loc_00_CF4A
	.word loc_00_CD85
	.byte $0D, $D1, $C7, $D1, $BD, $CB, $47, $45, $41, $43, $BD, $08, $05, $D0, $03, $4C
	.byte $C4, $D1, $20, $41, $DF, $D0, $3D, $20, $22, $D7, $BC, $85, $05, $B5, $B5, $99
	.byte $00, $02, $99, $04, $02, $B5, $AC, $99, $03, $02, $18, $69, $08, $99, $07, $02
	.byte $BD, $08, $05, $4A, $4A, $4A, $AA, $BD, $B9, $CB, $99, $01, $02, $99, $05, $02
	.byte $AD, $5B, $05, $4A, $4A, $6A, $29, $80, $09, $01, $99, $02, $02, $49, $C0, $99
	.byte $06, $02, $A6, $CD, $60
dat_00_CC08:
	.byte $02, $02, $04, $08, $10, $10
dat_00_CC0E:
	.byte $0A, $F6
loc_00_CC10:
	LDY $03CA
	LDA dat_04_A120,Y
	AND #$10
	BEQ loc_00_CC27
	LDA #$10
	STA $0686,X
	LDA #$07
	STA $0647,X
	JMP sub_00_D7B5
loc_00_CC27:
	LDA $CE
	BNE loc_00_CC72
	JSR sub_00_D24A
	JSR sub_00_D1F1
	LDA $D9,X
	AND #$04
	BEQ loc_00_CC5C
	LDA $D0,X
	BMI loc_00_CC5C
	PHA
	JSR sub_00_C51B
	LDA $BE,X
	PHP
	BPL loc_00_CC47
	JSR sub_00_DF3B
loc_00_CC47:
	LSR A
	PLP
	BPL loc_00_CC4E
	JSR sub_00_DF3B
loc_00_CC4E:
	STA $BE,X
	PLA
	LSR A
	LSR A
	JSR sub_00_DF3B
	CMP #$FE
	BCS loc_00_CC5C
	STA $D0,X
loc_00_CC5C:
	LDA $D9,X
	AND #$08
	BEQ loc_00_CC66
	LDA #$10
	STA $D0,X
loc_00_CC66:
	LDA $D9,X
	AND #$03
	BEQ loc_00_CC6F
	JSR sub_00_D2CC
loc_00_CC6F:
	JSR sub_00_D2DC
loc_00_CC72:
	JSR sub_00_CD3B
loc_00_CC75:
	JSR sub_00_D5B6
sub_00_CC78:
	LDA #$02
	STA $064F,X
	LDA $0470,X
	BEQ loc_00_CC92
	JSR sub_04_A1B0
sub_00_CC85:
	LDA $0686,X
	CMP #$60
	BCS loc_00_CC91
	AND #$07
	STA $068B,X
loc_00_CC91:
	RTS
loc_00_CC92:
	LDA $0657,X
	CMP #$50
	BEQ loc_00_CC9D
	CMP #$55
	BNE loc_00_CCA5
loc_00_CC9D:
	LDA $EF
	STA $065F,X
	JMP sub_00_D7B5
loc_00_CCA5:
	JSR sub_00_D7BE
	JSR sub_00_C40E
	CPY #$60
	BEQ loc_00_CCCA
	JSR sub_00_CC85
	CPY #$70
	BNE loc_00_CCCB
	LDY $065F,X
	BMI loc_00_CCCA
	LDY $0585,X
	LDA $0200,Y
	CLC
	ADC #$01
	STA $0200,Y
	STA $0204,Y
loc_00_CCCA:
	RTS
loc_00_CCCB:
	CPY #$71
	BEQ loc_00_CCCA
	LDA $0686,X
	CMP #$50
	BCS loc_00_CD3A
	LSR A
	LSR A
	LSR A
	LSR A
	TAY
	LDA $0686,X
	AND dat_00_CC08,Y
	BEQ loc_00_CD3A
	LDA #$01
	LDY $065F,X
	BMI loc_00_CCEB
	LSR A
loc_00_CCEB:
	LDY $0585,X
	TAX
	LDA $0200,Y
	CMP #$F8
	BEQ loc_00_CD01
	CLC
	ADC dat_00_CC0E,X
	CMP #$C5
	BCS loc_00_CD0F
	STA $0208,Y
loc_00_CD01:
	LDA $0204,Y
	CMP #$F8
	BEQ loc_00_CD0F
	CLC
	ADC dat_00_CC0E,X
	STA $020C,Y
loc_00_CD0F:
	LDA $0203,Y
	SEC
	SBC #$03
	STA $020B,Y
	LDA $0207,Y
	CLC
	ADC #$03
	STA $020F,Y
	LDA $0202,Y
	AND #$80
	ORA #$03
	STA $020A,Y
	ORA #$40
	STA $020E,Y
	LDA #$F9
	STA $0209,Y
	STA $020D,Y
	LDX $CD
loc_00_CD3A:
	RTS
sub_00_CD3B:
	TXA
	CLC
	ADC $15
	LSR A
	BCS loc_00_CD82
	JSR sub_00_DF41
	BNE loc_00_CD82
	JSR sub_00_DB54
	TXA
	BEQ loc_00_CD82
	DEX
loc_00_CD4E:
	JSR sub_00_C40E
	LDA dat_00_C32B,Y
	AND #$10
	BEQ loc_00_CD7D
	LDA $0647,X
	CMP #$02
	BNE loc_00_CD7D
	JSR sub_00_DF41
	BNE loc_00_CD7D
	JSR sub_00_DB2E
	JSR sub_00_DB7A
	BCC loc_00_CD7D
	LDY $CD
	LDA $AC,X
	CMP a:$00AC,Y
	LDY #$00
	BCC loc_00_CD79
	LDY #$40
loc_00_CD79:
	TYA
	STA $065F,X
loc_00_CD7D:
	DEX
	BPL loc_00_CD4E
	LDX $CD
loc_00_CD82:
	RTS
dat_00_CD83:
	.byte $18, $E8
loc_00_CD85:
	LDA $CE
	BEQ loc_00_CD8C
	JMP loc_00_CE67
loc_00_CD8C:
	JSR sub_00_D1F1
	JSR sub_00_D986
	LDA $D9,X
	AND #$04
	BEQ loc_00_CDAB
	LDA $BE,X
	BNE loc_00_CDA4
	JSR sub_00_DF19
	LDA dat_00_CD83,Y
	STA $BE,X
loc_00_CDA4:
	JSR sub_00_C51B
	LDA #$0C
	STA $D0,X
loc_00_CDAB:
	LDA $D9,X
	AND #$03
	BNE loc_00_CDB4
	JMP loc_00_CE13
loc_00_CDB4:
	LDA a:$00AC,X
	LDY $BE,X
	BPL loc_00_CDC1
	CMP #$06
	BCC loc_00_CDF9
	BCS loc_00_CDC5
loc_00_CDC1:
	CMP #$E4
	BCS loc_00_CDF9
loc_00_CDC5:
	JSR sub_00_DF41
	BNE loc_00_CDF9
	LDA $0720
	PHA
	LDA #$08
	STA $0720
	JSR sub_63_FFCA
	LDA $04A2
	STA $0C
	LDA $04A3
	STA $0D
	LDA $04A4
	STA $0E
	LDA $04A5
	STA $0F
	LDA $04A1
	JSR sub_08_B826
	LDX $CD
	PLA
	STA $0720
	JSR sub_63_FFCA
loc_00_CDF9:
	LDA $04F1
	ORA #$02
	STA $04F1
	LDA $0518,X
	BNE loc_00_CE0D
	LDA $0657,X
	CMP #$60
	BNE loc_00_CE10
loc_00_CE0D:
	JMP loc_00_D450
loc_00_CE10:
	JSR sub_00_D2CC
loc_00_CE13:
	JSR sub_00_D2DC
	TXA
	CLC
	ADC $15
	LSR A
	BCC loc_00_CE67
	LDA $0762,Y
	BNE loc_00_CE67
	JSR sub_00_DDB9
	BCC loc_00_CE67
	LDA $04F1
	ORA #$08
	STA $04F1
	LDA $BE,X
	ASL A
	LDA #$10
	BCC loc_00_CE38
	LDA #$F0
loc_00_CE38:
	STA a:$00BE,Y
	LDA $0647,Y
	CMP #$05
	BNE loc_00_CE57
	LDA $05D5,Y
	JSR sub_00_C464
	JSR sub_00_CEAF
	LDA a:$00BE,Y
	ASL A
	LDA #$10
	BCS loc_00_CE55
	LDA #$F0
loc_00_CE55:
	STA $BE,X
loc_00_CE57:
	TYA
	TAX
	JSR sub_00_CEAF
	LDX $CD
	LDA $05D5,X
	INC $05D5,X
	JSR sub_00_C460
loc_00_CE67:
	JSR sub_00_D5B6
	LDA $0518,X
	BNE loc_00_CEC7
	LDA $0657,X
	CMP #$60
	BEQ loc_00_CEA3
	JSR sub_00_D0F6
	BEQ loc_00_CEA0
	LDA $0470,X
	BNE loc_00_CEAC
	LDA $055B
	LSR A
	AND #$03
	TAY
	LDA $065F,X
	AND #$BF
	ORA dat_00_CEC8,Y
	STA $065F,X
	LDA dat_00_CECC,Y
	STA $064F,X
	TYA
	AND #$01
	BNE loc_00_CEA0
	JMP sub_00_D7BE
loc_00_CEA0:
	JMP sub_00_D7B5
loc_00_CEA3:
	LDA $15
	LSR A
	STA $0762,X
	JMP sub_00_D7BE
loc_00_CEAC:
	JMP sub_04_A1B0
sub_00_CEAF:
	LDA #$06
	STA $0647,X
	LDA #$D0
	STA $D0,X
	LDA $A3,X
	STA $79E2
	LDA $91,X
	STA $79E3
	LDA #$0A
	STA $79E1
loc_00_CEC7:
	RTS
dat_00_CEC8:
	.byte $00, $00, $00, $40
dat_00_CECC:
	.byte $04, $06, $05, $06
sub_00_CED0:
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
	RTS
	.byte $85, $07, $AD, $20, $07, $48, $A9, $08, $8D, $20, $07, $20, $CA, $FF, $AD, $A2
	.byte $04, $85, $0C, $AD, $A3, $04, $85, $0D, $AD, $A4, $04, $85, $0E, $AD, $A5, $04
	.byte $85, $0F, $A5, $07, $20, $26, $B8, $A6, $CD, $68, $8D, $20, $07, $20, $CA, $FF
	.byte $60
dat_00_CF2C:
	.byte $D0, $30
dat_00_CF2E:
	.byte $00, $40
dat_00_CF30:
	.byte $D8, $28
dat_00_CF32:
	.byte $0B, $F5, $04, $FC, $04, $0B, $ED, $04, $F8, $04, $00
dat_00_CF3D:
	.byte $00, $FF, $00, $FF, $00, $00, $FF, $00, $FF, $00, $00
dat_00_CF48:
	.byte $F8, $08
loc_00_CF4A:
	LDA $F1
	BEQ loc_00_CF51
	JMP loc_00_D0DD
loc_00_CF51:
	JSR sub_00_D24A
	BIT $17
	BVC sub_00_CF5B
loc_00_CF58:
	JMP loc_00_D018
sub_00_CF5B:
	LDA $0567
	BNE loc_00_CF58
	LDA $04F1
	ORA #$08
	STA $04F1
	LDA #$0C
	STA $0545
	LDA #$10
	STA $0510,X
	LDA $0657,X
	CMP #$50
	BEQ loc_00_CF7D
	CMP #$55
	BNE loc_00_CFA2
loc_00_CF7D:
	LDA #$02
	STA $0647,X
	LDA #$E0
	STA $D0,X
	JSR sub_00_DF19
	LDA dat_00_CF30,Y
	STA $BE,X
	EOR $BD
	BMI loc_00_CF9F
	LDA $BD
	STA $00
	ASL $00
	ROR A
	CLC
	ADC dat_00_CF2C,Y
	STA $BE,X
loc_00_CF9F:
	JMP sub_00_D7B5
loc_00_CFA2:
	LDA #$00
	STA $05D5,X
	LDA $0647,X
	CMP #$04
	BNE loc_00_CFE7
	LDA $0657,X
	CMP #$60
	BEQ loc_00_CFDD
	LDY #$01
	LDA $EF
	BNE loc_00_CFBD
	LDY #$FF
loc_00_CFBD:
	STY $BE,X
	JSR sub_00_C55A
	LDA $D9,X
	AND #$03
	BEQ loc_00_CFDD
	LDA #$05
	JSR sub_00_C46D
	LDA #$06
	STA $0647,X
	LDA #$C0
	STA $D0,X
	LDA #$00
	STA $BE,X
	JMP loc_00_D0DD
loc_00_CFDD:
	LDY #$00
	LDA $EF
	BEQ loc_00_CFE4
	INY
loc_00_CFE4:
	JMP loc_00_CFEF
loc_00_CFE7:
	JSR sub_00_DF19
	LDA dat_00_CF2E,Y
	STA $EF
loc_00_CFEF:
	LDA dat_00_CF2C,Y
	STA $BE,X
	EOR $BD
	BMI loc_00_D005
	LDA $BD
	STA $00
	ASL $00
	ROR A
	CLC
	ADC dat_00_CF2C,Y
	STA $BE,X
loc_00_D005:
	LDA $0647,X
	CMP #$06
	BEQ loc_00_D011
	LDA #$05
	STA $0647,X
loc_00_D011:
	LDA #$00
	STA $D0,X
	JMP loc_00_D0DD
loc_00_D018:
	LDA #$01
	STA $0684
	LDA $0567
	BEQ loc_00_D026
	LDY #$0A
	BNE loc_00_D043
loc_00_D026:
	LDY #$00
	LDA $EF
	BNE loc_00_D02D
	INY
loc_00_D02D:
	LDA $0470,X
	BEQ loc_00_D037
	INY
	INY
	INY
	INY
	INY
loc_00_D037:
	LDA $0546
	BEQ loc_00_D048
	INY
	INY
	CMP #$05
	BCC loc_00_D043
	INY
loc_00_D043:
	LDA #$10
	STA $0585,X
loc_00_D048:
	LDA $90
	CLC
	ADC dat_00_CF32,Y
	STA $91,X
	LDA $75
	ADC dat_00_CF3D,Y
	STA $76,X
	LDY #$00
	LDA $0470,X
	BNE loc_00_D064
	INY
	LDA $ED
	BNE loc_00_D064
	INY
loc_00_D064:
	LDA $06CC
	BEQ loc_00_D06C
	INY
	INY
	INY
loc_00_D06C:
	LDA dat_00_D107,Y
	PHA
	CLC
	ADC $A2
	STA $A3,X
	LDY #$00
	PLA
	BPL loc_00_D07B
	DEY
loc_00_D07B:
	TYA
	ADC $87
	STA $88,X
	LDA $BD
	STA $BE,X
	LDA $CF
	STA $D0,X
	LDA $06CC
	CMP $06CD,X
	BEQ loc_00_D09B
	STA $06CD,X
	LDA $065F,X
	EOR #$80
	STA $065F,X
loc_00_D09B:
	JSR sub_00_C55A
	JSR sub_00_D722
	JSR sub_00_DDB9
	BCC loc_00_D0DD
	LDA $0510,X
	ORA $0567
	BNE loc_00_D0DD
	LDA $04F1
	ORA #$08
	STA $04F1
	LDA #$06
	STA $0647,X
	LDA #$D0
	STA $D0,X
	LDA #$06
	STA $0647,Y
	LDA #$D0
	STA a:$00D0,Y
	LDA #$00
	JSR sub_00_C464
	LDA #$10
	STA $0510,X
	TYA
	TAX
	JSR sub_00_DF19
	LDA dat_00_CF48,Y
	STA $BE,X
loc_00_D0DD:
	LDX $CD
	LDA $F1
	BNE loc_00_D0EA
	LDA $0228
	CMP #$F8
	BEQ loc_00_D0F5
loc_00_D0EA:
	LDA $0657,X
	JSR sub_00_D0F6
	BEQ loc_00_D0F5
	JSR sub_00_CC78
loc_00_D0F5:
	RTS
sub_00_D0F6:
	CMP #$8A
	BEQ loc_00_D106
	CMP #$8B
	BEQ loc_00_D106
	CMP #$8C
	BEQ loc_00_D106
	CMP #$32
	BEQ loc_00_D106
loc_00_D106:
	RTS
dat_00_D107:
	.byte $FE, $0D, $0F, $02, $02, $02, $20, $B1, $D1, $AC, $CA, $03, $B9, $68, $A1, $29
	.byte $0F, $F0, $0B, $E0, $05, $B0, $07, $48, $A9, $02, $9D, $4F, $06, $68, $20, $5F
	.byte $FE, $3C, $D1, $74, $D1, $6E, $D1, $68, $D1, $62, $D1, $42, $D1, $4B, $D1, $51
	.byte $D1, $5C, $D1, $48, $D1, $20, $EE, $D6, $4C, $77, $D1, $20, $DC, $D6, $4C, $77
	.byte $D1, $4C, $DC, $D6, $20, $B0, $A1, $4C, $77, $D1
loc_00_D151:
	LDA #$08
	STA $0647,X
	LDA #$1F
	STA $0508,X
	RTS
	.byte $20, $B5, $D7, $4C, $A9, $D1, $20, $CF, $D7, $4C, $77, $D1, $20, $E6, $D7, $4C
	.byte $77, $D1, $20, $BE, $D7, $4C, $77, $D1, $20, $B5, $D7, $A5, $CE, $D0, $35, $BD
	.byte $C4, $06, $F0, $21, $FE, $C4, $06, $C9, $90, $D0, $03, $4C, $FB, $D5, $A9, $04
	.byte $95, $D0, $20, $A2, $DE, $BD, $5F, $06, $09, $20, $9D, $5F, $06, $E0, $05, $90
	.byte $03, $4C, $2A, $DA, $60, $BD, $5F, $06, $09, $80, $9D, $5F, $06, $A5, $CE, $D0
	.byte $03, $20, $F1, $D1, $60, $AD, $D6, $03, $F0, $06, $B5, $B5, $C9, $C8, $90, $F4
	.byte $B5, $88, $C9, $02, $30, $EE, $68, $68, $4C, $23, $D6, $BD, $86, $06, $F0, $1E
	.byte $20, $F1, $D1, $B5, $D9, $29, $04, $F0, $05, $20, $1B, $C5, $95, $BE, $A9, $03
	.byte $9D, $4F, $06, $BD, $70, $04, $D0, $03, $4C, $BE, $D7, $4C, $B0, $A1, $4C, $23
	.byte $D6
dat_00_D1ED:
	.byte $40, $10
dat_00_D1EF:
	.byte $03, $01
sub_00_D1F1:
	LDA $BE,X
	PHA
	LDY $0694,X
	BEQ loc_00_D203
	LDY $0647,X
	CPY #$02
	BEQ loc_00_D203
	ASL A
	ROR $BE,X
loc_00_D203:
	JSR sub_00_DEBD
	PLA
	STA $BE,X
	JSR sub_00_DEA2
	LDA $0647,X
	CMP #$05
	BNE loc_00_D21B
	LDA $0657,X
	JSR sub_00_D0F6
	BEQ loc_00_D21E
loc_00_D21B:
	JSR sub_00_C562
loc_00_D21E:
	LDY $0694,X
	LDA $D0,X
	BPL loc_00_D233
	CPY #$00
	BEQ loc_00_D233
	CMP #$E8
	BCS loc_00_D233
	LDA #$E8
	STA $D0,X
	BNE loc_00_D233
loc_00_D233:
	LDA $D0,X
	CLC
	ADC dat_00_D1EF,Y
	STA $D0,X
	BMI loc_00_D247
	CMP dat_00_D1ED,Y
	BCC loc_00_D247
	LDA dat_00_D1ED,Y
	STA $D0,X
loc_00_D247:
	RTS
dat_00_D248:
	.byte $40, $00
sub_00_D24A:
	LDA $0657,X
	JSR sub_00_D0F6
	BEQ loc_00_D26F
	CMP #$50
	BEQ loc_00_D25A
	CMP #$55
	BNE loc_00_D272
loc_00_D25A:
	LDA $0508,X
	BNE loc_00_D267
	LDA #$02
	STA $0647,X
	JMP loc_04_A7C3
loc_00_D267:
	CMP #$40
	BCS loc_00_D26E
	STA $0762,X
loc_00_D26E:
	RTS
loc_00_D26F:
	JMP loc_00_D6D5
loc_00_D272:
	CMP #$60
	BNE loc_00_D291
	LDA $0686,X
	BNE loc_00_D27E
	JMP loc_00_D151
loc_00_D27E:
	CMP #$60
	BCS loc_00_D28D
	CMP #$30
	BCS loc_00_D28C
	CMP #$10
	BCS loc_00_D28B
	LSR A
loc_00_D28B:
	LSR A
loc_00_D28C:
	LSR A
loc_00_D28D:
	STA $0762,X
	RTS
loc_00_D291:
	LDA $0686,X
	BNE loc_00_D2CB
	LDA $0647,X
	CMP #$04
	BNE loc_00_D2B8
	JSR sub_00_C55A
	LDA $D9,X
	BEQ loc_00_D2B8
	LDA #$05
	JSR sub_00_C46D
	LDA #$06
	STA $0647,X
	LDA #$C0
	STA $D0,X
	LDA #$00
	STA $BE,X
	BEQ loc_00_D2C6
loc_00_D2B8:
	LDA #$02
	STA $0647,X
	JSR sub_00_DF19
	LDA dat_00_D248,Y
	STA $065F,X
loc_00_D2C6:
	PLA
	PLA
	JMP loc_00_CC75
loc_00_D2CB:
	RTS
sub_00_D2CC:
	LDA $BE,X
	JSR sub_00_DF3B
	STA $BE,X
	LDA $065F,X
	EOR #$40
	STA $065F,X
	RTS
sub_00_D2DC:
	JSR sub_00_DF41
	BNE loc_00_D333
	LDA $04A0
	CMP #$F3
	BNE loc_00_D329
	LDA #$D0
	STA $D0,X
	JSR sub_00_DF19
	LDA dat_00_DA24,Y
	STA $BE,X
	LDA #$80
	STA $065F,X
	LDY $03CA
	LDA dat_04_A120,Y
	AND #$40
	BNE loc_00_D30D
	LDA #$06
	STA $0647,X
	LDA #$00
	JMP sub_00_C464
loc_00_D30D:
	LDA $03CA
	ASL A
	TAY
	LDA dat_04_A091,Y
	AND #$F8
	CMP #$08
	BNE loc_00_D326
	LDA dat_04_A090,Y
	STA $0657,X
	LDA #$00
	JSR sub_00_C464
loc_00_D326:
	JMP loc_00_D4E6
loc_00_D329:
	JSR sub_00_DA26
	LDA #$00
	STA $0788,X
	BCS loc_00_D334
loc_00_D333:
	RTS
loc_00_D334:
	LDA $0510,X
	BNE loc_00_D333
	LDA $0538
	BNE loc_00_D34A
	LDY $03CA
	LDA dat_04_A0FC,Y
	AND #$02
	BEQ sub_00_D387
	BNE loc_00_D374
loc_00_D34A:
	JSR sub_00_D387
	LDA $0647,X
	CMP #$02
	BEQ loc_00_D373
	STA $03
	JSR sub_00_DD51
	LDA $077C,X
	AND #$1F
	ADC #$B4
	STA $D0,X
	LDA #$06
	STA $0647,X
	LDA $BD
	STA $00
	ASL $00
	ROR A
	CLC
	ADC $BE,X
	STA $BE,X
loc_00_D373:
	RTS
loc_00_D374:
	LDA $D8
	BNE sub_00_D387
	LDA $D0,X
	CMP #$0A
	BMI loc_00_D381
loc_00_D37E:
	JMP loc_00_D4FE
loc_00_D381:
	LDA $D9,X
	AND #$04
	BNE loc_00_D37E
sub_00_D387:
	LDA $06CD,X
	EOR $06CC
	BNE loc_00_D37E
	LDY #$11
	LDA $0657,X
	CMP #$6B
	BEQ loc_00_D3A5
	CMP #$64
	BEQ loc_00_D3A5
	LDY #$13
	LDA $0470,X
	BEQ loc_00_D3A5
	LDY #$08
loc_00_D3A5:
	STY $01
	LDA $06CD,X
	BNE loc_00_D3EE
	LDA $A3,X
	SEC
	SBC $01
	ROL $00
	CMP $A2
	PHP
	LSR $00
	LDA $88,X
	SBC #$00
	PLP
	SBC $87
	BMI loc_00_D37E
loc_00_D3C1:
	LDA $CF
	BPL loc_00_D3CF
	LDA $0564
	BNE loc_00_D3CF
	LDA $05D4
	BEQ loc_00_D37E
loc_00_D3CF:
	LDA #$01
	STA $0788,X
	LDA $056B
	BNE loc_00_D3E3
	LDY $03CA
	LDA dat_04_A120,Y
	AND #$20
	BEQ loc_00_D41E
loc_00_D3E3:
	LDA $056D
	ORA $0570
	BNE loc_00_D41E
	JMP loc_00_D522
loc_00_D3EE:
	LDA $A3,X
	CLC
	ADC #$10
	CLC
	ADC $01
	STA $01
	LDA $88,X
	ADC #$00
	STA $00
	LDA $A2
	SEC
	SBC #$16
	STA $03
	LDA $87
	SBC #$00
	STA $02
	LDA $00
	CMP $02
	BEQ loc_00_D415
	BCS loc_00_D3C1
	BCC loc_00_D41B
loc_00_D415:
	LDA $01
	CMP $03
	BCS loc_00_D3C1
loc_00_D41B:
	JMP loc_00_D37E
loc_00_D41E:
	LDY $03CA
	LDA dat_04_A0FC,Y
	AND #$04
	BNE loc_00_D46E
	LDA $06E2,X
	BNE loc_00_D46E
	LDA $0570
	ORA $056D
	BEQ loc_00_D456
	LDA dat_04_A168,Y
	AND #$40
	BEQ loc_00_D43F
	JMP loc_00_D522
loc_00_D43F:
	JSR sub_00_D474
	LDY $03CA
	LDA dat_04_A120,Y
	AND #$10
	BEQ loc_00_D450
	LDA #$03
	BNE loc_00_D452
loc_00_D450:
	LDA #$06
loc_00_D452:
	STA $0647,X
	RTS
loc_00_D456:
	LDA $0647,X
	CMP #$03
	BNE sub_00_D474
loc_00_D45D:
	LDA $05D4
	INC $05D4
	JSR sub_00_C464
	JSR sub_00_CF5B
	LDA #$00
	STA $0545
loc_00_D46E:
	LDA #$00
	STA $06E2,X
	RTS
sub_00_D474:
	LDA #$08
	STA $0510,X
	LDA #$C0
	STA $CF
	LDA $04F1
	ORA #$04
	STA $04F1
	DEC $7C23,X
	BPL loc_00_D46E
	LDA $03CA
	ASL A
	PHA
	TAY
	LDA dat_04_A091,Y
	AND #$F4
	CMP #$04
	BNE loc_00_D4A1
	LDA $05D4
	CLC
	ADC #$04
	BNE loc_00_D4A4
loc_00_D4A1:
	LDA $05D4
loc_00_D4A4:
	INC $05D4
	JSR sub_00_C464
	PLA
	TAY
	LDA dat_04_A091,Y
	AND #$F8
	CMP #$08
	BNE loc_00_D4C1
	LDA dat_04_A090,Y
	STA $0657,X
	INC $7C23,X
	JMP loc_00_D4DE
loc_00_D4C1:
	LDY $03CA
	LDA dat_04_A0FC,Y
	AND #$01
	BEQ loc_00_D4E3
	LDA $04F1
	AND #$FB
	ORA #$08
	STA $04F1
	LDA #$06
	STA $0647,X
	LDA #$00
	STA $BE,X
loc_00_D4DE:
	LDA #$00
	STA $D0,X
	RTS
loc_00_D4E3:
	INC $7C23,X
loc_00_D4E6:
	LDA #$03
	STA $0647,X
	LDA #$FF
	STA $0686,X
	LDA $06CD,X
	BEQ loc_00_D4FD
	LDA $065F,X
	ORA #$80
	STA $065F,X
loc_00_D4FD:
	RTS
loc_00_D4FE:
	LDA $0647,X
	CMP #$03
	BNE loc_00_D522
	LDA $056D
	ORA $0570
	BEQ loc_00_D510
	JMP loc_00_D45D
loc_00_D510:
	LDA $0685
	BNE loc_00_D56C
	BIT $17
	BVS loc_00_D51C
	JMP sub_00_CF5B
loc_00_D51C:
	LDA #$04
	STA $0647,X
	RTS
loc_00_D522:
	LDA $0540
	ORA $0570
	ORA $0510,X
	ORA $0541
	BNE loc_00_D56C
	LDA $0647,X
	CMP #$05
	BNE loc_00_D54F
	LDY #$00
	LDA $BD
	BEQ loc_00_D54F
	BPL loc_00_D540
	INY
loc_00_D540:
	STY $00
	EOR $BE,X
	BMI loc_00_D54F
	JSR sub_00_DF19
	CPY $00
	BNE loc_00_D56C
	BEQ loc_00_D569
loc_00_D54F:
	JSR sub_00_C40E
	LDA dat_00_C32B,Y
	AND #$10
	BEQ loc_00_D569
	JSR sub_00_DF19
	LDA $065F,X
	AND #$BF
	DEY
	BEQ loc_00_D566
	ORA #$40
loc_00_D566:
	STA $065F,X
loc_00_D569:
	JMP sub_00_DBCB
loc_00_D56C:
	RTS
loc_00_D56D:
	RTS
	.byte $8D, $20, $07, $20, $CA, $FF, $4C, $7D, $D5
loc_00_D577:
	JSR sub_00_D65E
	INC $0647,X
	JSR sub_00_D592
	LDA $03CA
	ASL A
	TAY
	LDA dat_04_A000,Y
	STA $00
	LDA dat_04_A001,Y
	STA $01
	JMP ($0000)
sub_00_D592:
	LDY $03CA
	LDA dat_04_A0D8,Y
	AND #$03
	STA $0460,X
	RTS
dat_00_D59E:
	.byte $40, $B0
dat_00_D5A0:
	.byte $01, $FF
dat_00_D5A2:
	.byte $20, $D0, $80, $80, $40, $B0
dat_00_D5A8:
	.byte $01, $FF, $01, $FF, $01, $FF, $A9, $04, $D0, $06, $A9, $02, $D0, $02
sub_00_D5B6:
	LDA #$00
	STA $00
	JSR sub_00_DF41
	BEQ loc_00_D628
	LDA $03D6
	BNE loc_00_D629
	LDA $88,X
	CMP #$02
	BPL loc_00_D5FB
	TXA
	CLC
	ADC $15
	LSR A
	BCS loc_00_D628
	AND #$01
	STA $01
	ADC $00
	TAY
	LDA $FD
	CLC
	ADC dat_00_D5A2,Y
	ROL $00
	CMP $91,X
	PHP
	LDA $12
	LSR $00
	ADC dat_00_D5A8,Y
	PLP
	SBC $76,X
	STA $00
	LDY $01
	BEQ loc_00_D5F7
	EOR #$80
	STA $00
loc_00_D5F7:
	LDA $00
	BPL loc_00_D628
loc_00_D5FB:
	LDA $0657,X
	CMP #$58
	BEQ loc_00_D60E
	CMP #$6A
	BEQ loc_00_D60E
	CMP #$61
	BEQ loc_00_D60E
	CMP #$59
	BNE loc_00_D616
loc_00_D60E:
	LDY $076A,X
	LDA #$00
	STA $0691,Y
loc_00_D616:
	LDY $063F,X
	BMI sub_00_D623
	LDA $7A3C,Y
	AND #$7F
	STA $7A3C,Y
sub_00_D623:
	LDA #$00
	STA $0647,X
loc_00_D628:
	RTS
loc_00_D629:
	LDA $15
	LSR A
	BCS loc_00_D628
	AND #$01
	STA $01
	TAY
	LDA $0536
	CLC
	ADC dat_00_D59E,Y
	ROL $00
	CMP $A3,X
loc_00_D63E:
	PHP
	LDA $0535
	LSR $00
	ADC dat_00_D5A0,Y
	PLP
	SBC $88,X
	STA $00
	LDY $01
	BEQ loc_00_D654
	EOR #$80
	STA $00
loc_00_D654:
	LDA $00
	BPL loc_00_D628
	BMI loc_00_D5FB
	BPL loc_00_D65C
loc_00_D65C:
	BEQ loc_00_D63E
sub_00_D65E:
	LDA #$00
	STA $066F,X
	STA $0677,X
	STA $AC,X
	STA $0508,X
	STA $0510,X
	STA $BE,X
	STA $D0,X
	STA $065F,X
	STA $064F,X
	STA $0762,X
	STA $06CD,X
	STA $0518,X
	STA $0468,X
	STA $06E2,X
	STA $D9,X
	STA $0788,X
	STA $0406,X
	STA $9A,X
	CPX #$06
	BCS loc_00_D6A1
	STA $79E4,X
	STA $79EA,X
	STA $06C4,X
	STA $0694,X
loc_00_D6A1:
	CPX #$05
	BCS loc_00_D6D4
	STA $7F,X
	STA $068B,X
	STA $0686,X
	STA $07A7,X
	STA $044B,X
	STA $076A,X
	STA $076F,X
	STA $0774,X
	STA $0470,X
	STA $7C23,X
	STA $79E4,X
	STA $7BF4,X
	STA $7BF9,X
	STA $7BFE,X
	STA $7C03,X
	STA $7C08,X
loc_00_D6D4:
	RTS
loc_00_D6D5:
	LDA $CE
	BEQ loc_00_D6DC
	JMP loc_00_D6EE
loc_00_D6DC:
	LDA $03CA
	ASL A
	TAY
	LDA dat_04_A048,Y
	STA $00
	LDA dat_04_A049,Y
	STA $01
	JMP ($0000)
loc_00_D6EE:
	LDY $03CA
	LDA dat_04_A120,Y
	AND #$0F
	JSR sub_63_FE5F
	.byte $7B, $A6, $B5, $D7, $E6, $D7, $D0, $AD, $6D, $D5, $17, $D7, $1A, $D8, $6D, $D5
	.byte $00, $00, $6D, $D5, $BE, $D7, $6D, $BD, $6D, $D5, $00, $00, $65, $AF, $BD, $47
	.byte $06, $C9, $02, $D0, $03, $4C, $DC, $D6, $60
sub_00_D722:
	LDA $A3,X
	SEC
	SBC $0536
	STA $B5,X
	LDA $91,X
	SEC
	SBC $FD
	STA $AC,X
	RTS
	.byte $B5, $D9, $29, $04, $D0, $1E, $AD, $DC, $05, $F0, $19, $AD, $D5, $03, $C9, $01
	.byte $F0, $12, $A0, $00, $AD, $79, $07, $10, $01, $88, $18, $75, $A3, $95, $A3, $98
	.byte $75, $88, $95, $88, $60
sub_00_D757:
	LDA $A3,X
	SEC
	SBC $0536
	STA $B5,X
	STA $00
	SEC
	LDA $068B,X
	BEQ loc_00_D76E
	CMP #$40
	BCC loc_00_D76D
	LSR A
	LSR A
loc_00_D76D:
	LSR A
loc_00_D76E:
	LDA $91,X
	SBC $FD
	STA $AC,X
	STA $01
	LDA $065F,X
	STA $02
	LDY $03CA
	LDA $0762,X
	BEQ loc_00_D78A
	DEC $0762,X
	AND #$03
	BPL loc_00_D78D
loc_00_D78A:
	LDA $0460,X
loc_00_D78D:
	STA $03
	LDA $0667,X
	STA $04
	LDA $0637,X
	STA $07
	LDA $064F,X
	ASL A
	STA $05
	LDA dat_04_A18C,Y
	CLC
	ADC $05
	STA $05
	TAX
	LDY $CD
	LDA $0585,Y
	STA $06
	TAY
	RTS
	.byte $08, $04, $02, $01
sub_00_D7B5:
	JSR sub_00_D757
	JSR sub_00_D84E
	LDX $CD
	RTS
sub_00_D7BE:
	JSR sub_00_D7B5
	LDA $0202,Y
	AND #$BF
	STA $0202,Y
	ORA #$40
	STA $0206,Y
	RTS
	.byte $20, $E6, $D7, $B9, $FA, $01, $29, $BF, $99, $FA, $01, $99, $02, $02, $09, $40
	.byte $99, $FE, $01, $99, $06, $02, $60
sub_00_D7E6:
	JSR sub_00_D757
	LDX $CD
	LDA $064F,X
	ASL A
	CLC
	ADC $05
	STA $05
	TAX
	LDA $02
	BPL loc_00_D7FB
	INX
	INX
loc_00_D7FB:
	JSR sub_00_D84E
	LSR $04
	TYA
	CLC
	ADC #$08
	TAY
	LDX $05
	LDA $02
	BMI loc_00_D80D
	INX
	INX
loc_00_D80D:
	LDA #$10
	CLC
	ADC $00
	STA $00
	JSR sub_00_D84E
	LDX $CD
	RTS
	.byte $20, $57, $D7, $A6, $CD, $BD, $4F, $06, $18, $65, $05, $85, $05, $AA, $20, $95
	.byte $D8, $A6, $CD, $60, $B5, $BE, $D0, $01, $60, $10, $03, $20, $3B, $DF, $29, $F0
	.byte $4A, $4A, $4A, $4A, $A8, $B9, $B1, $D7, $A0, $00, $25, $15, $F0, $01, $C8, $98
	.byte $9D, $4F, $06, $60
sub_00_D84E:
	LDA $04
	LSR A
	BCS loc_00_D894
	LDA $00
	BIT $07
	BMI loc_00_D85C
	STA $0200,Y
loc_00_D85C:
	BVS loc_00_D861
	STA $0204,Y
loc_00_D861:
	LDA $01
	STA $0203,Y
	CLC
	ADC #$08
	STA $0207,Y
	LDA sub_04_A1B0,X
	STA $0201,Y
	LDA dat_04_A1B1,X
	STA $0205,Y
	LDA $02
	ORA $03
	STA $0202,Y
	STA $0206,Y
	BIT $02
	BVC loc_00_D894
	LDA $0201,Y
	PHA
	LDA $0205,Y
	STA $0201,Y
	PLA
	STA $0205,Y
loc_00_D894:
	RTS
	.byte $A5, $04, $4A, $B0, $5A, $A5, $07, $0A, $85, $09, $A5, $00, $B0, $03, $99, $00
	.byte $02, $24, $09, $30, $03, $99, $04, $02, $70, $03, $99, $08, $02, $A5, $01, $99
	.byte $03, $02, $18, $69, $08, $99, $07, $02, $18, $69, $08, $99, $0B, $02, $BD, $B0
	.byte $A1, $99, $01, $02, $BD, $B1, $A1, $99, $05, $02, $BD, $B2, $A1, $99, $09, $02
	.byte $A5, $02, $05, $03, $99, $02, $02, $99, $06, $02, $99, $0A, $02, $24, $02, $50
	.byte $AE, $B9, $01, $02, $48, $B9, $09, $02, $99, $01, $02, $68, $99, $09, $02, $60
dat_00_D8F5:
	.byte $00, $01, $02, $03, $04, $05, $03, $07, $00, $01, $02, $03, $04, $05, $02
sub_00_D904:
	TXA
	PHA
	LDY #$07
loc_00_D908:
	STY $06
	LDX $CD
	LDA $077C,X
	AND #$07
	CLC
	ADC $06
	TAY
	LDA dat_00_D8F5,Y
	TAY
	STY $08
	LDA $0647,Y
	BEQ loc_00_D931
loc_00_D920:
	LDY $06
	DEY
	BPL loc_00_D908
	LDX #$20
	LDA $077C
	BPL loc_00_D92E
	LDX #$24
loc_00_D92E:
	JMP loc_00_D957
loc_00_D931:
	TYA
	CLC
	ADC $0554
	TAY
	LDX dat_00_C3FF,Y
	LDY #$05
	LDA $08
	CMP #$05
	BCC loc_00_D944
	LDY #$01
loc_00_D944:
	STY $07
	LDA $0200,X
	CMP #$F8
	BEQ loc_00_D957
	INX
	INX
	INX
	INX
	DEY
	BPL loc_00_D944
	JMP loc_00_D920
loc_00_D957:
	STX $06
	TXA
	TAY
	PLA
	TAX
	LDA $07
	RTS
	.byte $01, $02, $03, $04, $00, $01, $02, $03, $04, $18, $65, $CD, $A8, $B9, $60, $D9
	.byte $18, $6D, $54, $05, $A8, $B9, $FF, $C3, $A8, $60
dat_00_D97A:
	.byte $00, $08, $10, $18, $20, $28
dat_00_D980:
	.byte $80, $40, $20, $10, $08, $04
sub_00_D986:
	LDY $03CA
	LDA dat_04_A0D8,Y
	AND #$70
	LSR A
	LSR A
	LSR A
	LSR A
	TAY
	LDA $0647,X
	CMP #$02
	BPL loc_00_D9A0
	LDA #$FC
	STA $0637,X
	RTS
loc_00_D9A0:
	LDA #$00
	STA $0637,X
loc_00_D9A5:
	LDA $91,X
	CLC
	ADC dat_00_D97A,Y
	STA $0E
	LDA $76,X
	ADC #$00
	STA $0F
	LDA $0E
	CMP $FD
	LDA $0F
	SBC $12
	BEQ loc_00_D9C6
	LDA $0637,X
	ORA dat_00_D980,Y
	STA $0637,X
loc_00_D9C6:
	DEY
	BPL loc_00_D9A5
	RTS
sub_00_D9CA:
	LDY $03CA
	LDA dat_04_A0D8,Y
	AND #$0C
	LSR A
	LSR A
	TAY
	LDA #$01
	STA $02
	LDA #$00
	STA $0667,X
	LDA $88,X
	STA $00
	LDA $A3,X
	STA $01
loc_00_D9E6:
	LDA $01
	CLC
	ADC #$10
	STA $01
	BCC loc_00_D9F1
	INC $00
loc_00_D9F1:
	LDA $01
	SEC
	SBC $0536
	STA $03
	LDA $00
	SBC $0535
	BNE loc_00_DA06
	LDA $03
	CMP #$F0
	BCC loc_00_DA0E
loc_00_DA06:
	LDA $02
	ORA $0667,X
	STA $0667,X
loc_00_DA0E:
	ASL $02
	DEY
	BPL loc_00_D9E6
loc_00_DA13:
	RTS
dat_00_DA14:
	.byte $04
dat_00_DA15:
	.byte $08
dat_00_DA16:
	.byte $11
dat_00_DA17:
	.byte $0D, $03, $0A, $05, $19, $04, $08, $00, $0D, $03, $0A, $00, $19
dat_00_DA24:
	.byte $F8, $08
sub_00_DA26:
	LDA #$01
	BNE loc_00_DA2C
	LDA #$00
loc_00_DA2C:
	STA $0F
	LDA $0788,X
	AND #$FC
	STA $0788,X
	CLC
	LDA $F1
	ORA $0579
	BNE loc_00_DA13
	LDA $0468,X
	EOR $057D
	BNE loc_00_DA13
	JSR sub_00_DB2E
	LDA $ED
	BEQ loc_00_DA56
	LDA #$00
	LDY $0565
	BNE loc_00_DA56
	LDA #$01
loc_00_DA56:
	LDY $06CC
	BEQ loc_00_DA5E
	CLC
	ADC #$02
loc_00_DA5E:
	ASL A
	ASL A
	TAY
	LDA $AB
	CLC
	ADC dat_00_DA14,Y
	STA $02
	LDA $B4
	CLC
	ADC dat_00_DA16,Y
	STA $06
	LDA dat_00_DA15,Y
	STA $03
	LDA dat_00_DA17,Y
	STA $07
	JSR sub_00_DB7A
	BCC loc_00_DA13
	STA $00
	LDA $03D6
	BNE loc_00_DAAD
	LDA $90
	SEC
	SBC $91,X
	STA $0E
	LDA $75
	SBC $76,X
	STA $0D
	BPL loc_00_DAA5
	LDA $0E
	JSR sub_00_DF3B
	STA $0E
	LDA $0D
	EOR #$FF
	ADC #$00
	STA $0D
loc_00_DAA5:
	LDA $0D
	BNE loc_00_DB23
	LDA $0E
	BMI loc_00_DB23
loc_00_DAAD:
	LDA $A2
	SEC
	SBC $A3,X
	STA $0E
	LDA $87
	SBC $88,X
	STA $0D
	BPL loc_00_DACB
	LDA $0E
	JSR sub_00_DF3B
	STA $0E
	LDA $0D
	EOR #$FF
	ADC #$00
	STA $0D
loc_00_DACB:
	LDA $0D
	BNE loc_00_DB23
	LDA $0E
	BMI loc_00_DB23
	LDA $0B
	LSR A
	BCC loc_00_DAE7
	LDA $00
	SEC
	SBC $0A
	CMP #$08
	BMI loc_00_DAE7
	LDA $0B
	EOR #$01
	STA $0B
loc_00_DAE7:
	LDA $0B
	ORA $0788,X
	STA $0788,X
	LDA $0541
	BEQ loc_00_DB25
	JSR sub_00_C40E
	LDA dat_00_C32B,Y
	AND #$80
	BNE loc_00_DB25
	LDA #$06
	STA $0647,X
	LDA #$C8
	STA $D0,X
	LDA $04F1
	ORA #$08
	STA $04F1
	LDA $05D4
	INC $05D4
	CLC
	ADC #$05
	JSR sub_00_C46D
	JSR sub_00_DF19
	LDA dat_00_DA24,Y
	STA $BE,X
loc_00_DB23:
	CLC
	RTS
loc_00_DB25:
	LDA $0F
	BNE loc_00_DB2C
	JSR sub_00_DBB7
loc_00_DB2C:
	SEC
	RTS
sub_00_DB2E:
	JSR sub_00_C40E
	LDA dat_00_C32B,Y
	AND #$0F
	ASL A
	ASL A
	TAY
	LDA $AC,X
	CLC
	ADC dat_00_C2EB,Y
	STA $00
	LDA $B5,X
	CLC
	ADC dat_00_C2ED,Y
	STA $04
	LDA dat_00_C2EC,Y
	STA $01
	LDA dat_00_C2EE,Y
	STA $05
	RTS
sub_00_DB54:
	JSR sub_00_C40E
	LDA dat_00_C32B,Y
	AND #$0F
	ASL A
	ASL A
	TAY
	LDA $AC,X
	CLC
	ADC dat_00_C2EB,Y
	STA $02
	LDA $B5,X
	CLC
	ADC dat_00_C2ED,Y
	STA $06
	LDA dat_00_C2EC,Y
	STA $03
	LDA dat_00_C2EE,Y
	STA $07
	RTS
sub_00_DB7A:
	LDY #$00
	STY $0B
	LDA $02
	SEC
	SBC $00
	STA $0A
	ASL A
	LDA $01
	BCC loc_00_DB96
	LDA $0A
	EOR #$FF
	STA $0A
	INC $0A
	INC $0B
	LDA $03
loc_00_DB96:
	CMP $0A
	BCC loc_00_DBB6
	ASL $0B
	LDA $06
	SEC
	SBC $04
	STA $0A
	ASL A
	LDA $05
	BCC loc_00_DBB4
	LDA $0A
	EOR #$FF
	STA $0A
	INC $0A
	INC $0B
	LDA $07
loc_00_DBB4:
	CMP $0A
loc_00_DBB6:
	RTS
sub_00_DBB7:
	LDX $CD
	LDA $03CA
	ASL A
	TAY
	LDA dat_04_A090,Y
	STA $00
	LDA dat_04_A091,Y
	STA $01
	JMP ($0000)
sub_00_DBCB:
	LDA $0540
	ORA $0570
	ORA $0541
	ORA $0542
	ORA $CE
	ORA $0544
	ORA $04BF
	ORA $0547
	BNE loc_00_DBB6
	LDA $056D
	BNE loc_00_DC05
	LDA $ED
	CMP #$02
	BMI loc_00_DC30
	LDA $ED
	STA $F3
	LDA #$30
	STA $053F
	LDA $04F2
	ORA #$10
	STA $04F1
	LDA #$02
	JMP loc_00_DC26
loc_00_DC05:
	TAY
	DEY
	LDA $076A,Y
	BMI loc_00_DC11
	CMP $CD
	BNE loc_00_DC11
	RTS
loc_00_DC11:
	LDA $04F2
	ORA #$A0
	STA $04F2
	LDX $056D
	DEX
	LDA #$03
	STA $7F,X
	LDX $CD
	JMP loc_00_DC29
loc_00_DC26:
	STA $056E
loc_00_DC29:
	LDA #$00
	STA $056D
	BEQ loc_00_DC49
loc_00_DC30:
	LDA $ED
	BEQ loc_00_DC56
	LDA #$02
	STA $056E
	LDA $04F1
	ORA #$10
	STA $04F1
	LDA #$2F
	STA $053F
	DEC $056E
loc_00_DC49:
	LDA #$71
	STA $0540
	LDA #$00
	STA $053D
	BEQ loc_00_DCA8
	RTS
loc_00_DC56:
	LDX $CD
sub_00_DC58:
	LDA $04F4
	ORA #$01
	STA $04F4
	LDA #$00
	STA $BD
	STA $053D
	STA $0540
	STA $056D
	STA $0541
	STA $0570
	STA $055D
	LDA #$01
	STA $056E
	LDA #$C0
	STA $CF
	LDA #$30
	STA $0500
	TXA
	PHA
	LDX $0726
	LDA $0734,X
	BNE loc_00_DCA2
	LDA #$04
	STA $F1
	LDA #$FF
	STA $84
	STA $85
	LDA #$02
	STA $04F4
	PLA
	TAX
	JMP loc_00_DCA8
loc_00_DCA2:
	PLA
	TAX
	LDA #$01
	STA $F1
loc_00_DCA8:
	LDA $EF
	AND #$7F
	STA $EF
	RTS
dat_00_DCAF:
	.byte $F8, $08
dat_00_DCB1:
	.byte $11, $F6
sub_00_DCB3:
	LDA $0788,X
	AND #$F7
	STA $0788,X
	JSR sub_00_DCDA
	LDA $07A4
	CMP #$FF
	BEQ loc_00_DCD7
	STA $06
	LDA #$0F
	STA $07
	LDA $07A5
	STA $02
	LDA #$0F
	STA $03
	JSR sub_00_DD07
loc_00_DCD7:
	RTS
dat_00_DCD8:
	.byte $10, $F0
sub_00_DCDA:
	LDA $0507
	BEQ loc_00_DCD7
	CMP #$0C
	BEQ loc_00_DCE7
	CMP #$09
	BNE loc_00_DCD7
loc_00_DCE7:
	LDA $EF
	AND #$40
	TAY
	BEQ loc_00_DCF0
	LDY #$01
loc_00_DCF0:
	LDA dat_00_DCB1,Y
	CLC
	ADC $AB
	STA $02
	LDA #$0A
	STA $03
	LDA $B4
	CLC
	ADC #$10
	STA $06
	LDA #$0F
	STA $07
sub_00_DD07:
	LDY $0647,X
	LDA dat_00_DDB0,Y
	BNE loc_00_DCD7
	JSR sub_00_DF41
	BNE loc_00_DCD7
	JSR sub_00_DB2E
	JSR sub_00_DB7A
	BCC loc_00_DCD7
	LDA $0788,X
	ORA #$08
	STA $0788,X
	LDY $03CA
	LDA dat_05_A120,Y
	AND #$80
	BNE loc_00_DCD7
	LDA $03
	CMP #$0F
	BEQ sub_00_DD51
	LDY #$00
	LDA $EF
	BEQ loc_00_DD3B
	INY
loc_00_DD3B:
	LDA dat_00_DCD8,Y
	CLC
	ADC $90
	STA $79E3
	LDA $A2
	CLC
	ADC #$10
	STA $79E2
	LDA #$0A
	STA $79E1
sub_00_DD51:
	LDA #$0C
	STA $0510,X
	LDA $04F1
	ORA #$08
	STA $04F1
	LDY $03CA
	LDA dat_05_A120,Y
	AND #$40
	BNE loc_00_DD77
	LDA $0538
	BNE loc_00_DD73
	LDA $05D4
	JSR sub_00_C464
loc_00_DD73:
	LDA #$06
	BNE loc_00_DD90
loc_00_DD77:
	TYA
	ASL A
	TAY
	LDA dat_05_A091,Y
	AND #$F8
	CMP #$08
	BNE loc_00_DD89
	LDA dat_05_A090,Y
	STA $0657,X
loc_00_DD89:
	LDA #$FF
	STA $0686,X
	LDA #$03
loc_00_DD90:
	STA $0647,X
	LDA #$D0
	LDY $03
	CPY #$0F
	BEQ loc_00_DD9D
	LDA #$B0
loc_00_DD9D:
	STA $D0,X
	JSR sub_00_DF19
	LDA dat_00_DCAF,Y
	STA $BE,X
	LDA $065F,X
	ORA #$80
	STA $065F,X
	RTS
dat_00_DDB0:
	.byte $01, $01, $00, $00, $00, $00, $01, $01, $01
sub_00_DDB9:
	LDA $0667,X
	BNE loc_00_DE1D
	LDA $0637,X
	AND #$C0
	CMP #$C0
	BEQ loc_00_DE1D
	JSR sub_00_DB54
	LDX #$04
loc_00_DDCC:
	CPX $CD
	BEQ loc_00_DE1A
	LDY $0647,X
	LDA dat_00_DDB0,Y
	BNE loc_00_DE1A
	LDA $0667,X
	BNE loc_00_DE1A
	LDA $0637,X
	AND #$C0
	CMP #$C0
	BEQ loc_00_DE1A
	JSR sub_00_DB2E
	JSR sub_00_DB7A
	BCC loc_00_DE1A
	LDY $CD
	LDA $91,X
	SEC
	SBC a:$0091,Y
	PHA
	LDA $76,X
	SBC a:$0076,Y
	STA $00
	PLA
	ADC #$80
	LDA $00
	ADC #$00
	BNE loc_00_DE1A
	JSR sub_00_C40E
	SEC
	LDA dat_00_C32B,Y
	AND #$80
	BEQ loc_00_DE20
	LDA $0504
	BEQ loc_00_DE1A
	SEC
	BCS loc_00_DE20
loc_00_DE1A:
	DEX
	BPL loc_00_DDCC
loc_00_DE1D:
	CLC
	BCC loc_00_DE25
loc_00_DE20:
	TXA
	TAY
	LDA $0657,Y
loc_00_DE25:
	LDX $CD
	RTS
sub_00_DE28:
	PHA
	LDA $03D6
	BEQ loc_00_DE44
	LDY $0C
	LDA $0D
	JSR sub_62_9D30
	PHA
	LDA dat_62_801E,Y
	STA $00
	LDA dat_62_802E,Y
	STA $01
	PLA
	JMP loc_00_DE5A
loc_00_DE44:
	LDA $0E
	ASL A
	TAY
	LDA dat_62_8000,Y
	STA $00
	LDA dat_62_8001,Y
	STA $01
	LDA $0C
	BEQ loc_00_DE58
	INC $01
loc_00_DE58:
	LDA $0D
loc_00_DE5A:
	AND #$F0
	STA $02
	LDA $0F
	LSR A
	LSR A
	LSR A
	LSR A
	ORA $02
	TAY
	PLA
	STA ($00),Y
	RTS
	.byte $B5, $91, $38, $E5, $90, $85, $0E, $B5, $76, $E5, $75, $4A, $66, $0E, $4A, $66
	.byte $0E, $0A, $29, $40, $85, $0F, $60, $B5, $A3, $38, $E5, $A2, $85, $0E, $B5, $88
	.byte $E5, $87, $85, $0F, $4A, $66, $0E, $4A, $66, $0E, $60, $B5, $D0, $30, $08, $C9
	.byte $40, $30, $04, $A9, $40, $95, $D0
sub_00_DEA2:
	TXA
	CLC
	ADC #$12
	TAX
	LDY #$12
	LDA $06BB,X
	BEQ loc_00_DEB4
	JSR sub_00_DED9
	JMP loc_00_DEBA
loc_00_DEB4:
	JSR sub_00_DEEB
	STA $0758
loc_00_DEBA:
	LDX $CD
	RTS
sub_00_DEBD:
	LDY #$00
	JSR sub_00_DEEB
	STA $0746
	LDY $03D6
	BEQ loc_00_DED8
	PHA
	LDY $03CA
	LDA dat_04_A0FC,Y
	AND #$08
	BNE loc_00_DED7
	STA $76,X
loc_00_DED7:
	PLA
loc_00_DED8:
	RTS
sub_00_DED9:
	LDA $BE,X
	PHA
	JSR sub_00_DF3B
	STA $BE,X
	JSR sub_00_DEEB
	STA $0758
	PLA
	STA $BE,X
	RTS
sub_00_DEEB:
	LDA $BE,X
	ASL A
	ASL A
	ASL A
	ASL A
	CLC
	ADC $0748,X
	STA $0748,X
	PHP
	PHP
	LDY #$00
	LDA $BE,X
	LSR A
	LSR A
	LSR A
	LSR A
	CMP #$08
	BCC loc_00_DF09
	ORA #$F0
	DEY
loc_00_DF09:
	PLP
	PHA
	ADC $91,X
	STA $91,X
	TYA
	ADC $76,X
	STA $76,X
	PLA
	PLP
	ADC #$00
	RTS
sub_00_DF19:
	LDA $90
	SEC
	SBC $91,X
	STA $0F
	LDY #$00
	LDA $75
	SBC $76,X
	BPL loc_00_DF29
	INY
loc_00_DF29:
	RTS
	.byte $A5, $A2, $38, $F5, $A3, $85, $0F, $A0, $00, $A5, $87, $F5, $88, $10, $01, $C8
	.byte $60
sub_00_DF3B:
	EOR #$FF
	CLC
	ADC #$01
	RTS
sub_00_DF41:
	LDA $0637,X
	ORA $0667,X
	RTS
sub_00_DF48:
	LDY #$00
	LDA $0526,Y
	BEQ loc_00_DF55
	INY
	LDA $0526,Y
	BNE loc_00_DF6E
loc_00_DF55:
	LDA $0B
	STA $0526,Y
	LDA $0E
	STA $0529,Y
	LDA $0F
	STA $052C,Y
	LDA $0C
	STA $052F,Y
	LDA $0D
	STA $0532,Y
loc_00_DF6E:
	RTS
sub_00_DF6F:
	LDA $05DF
	STA $05DE
	JSR sub_00_DFE1
	LDY #$00
	LDA $79AE
	LSR A
	BCC loc_00_DF84
	INY
	DEC $077A
loc_00_DF84:
	LDA $077A
	STA $7952
	STY $077A
	CLC
	ADC $90
	STA $90
	BCC loc_00_DF96
	INC $75
loc_00_DF96:
	LDY #$00
	LDA $79AE
	LSR A
	BCC loc_00_DFA2
	DEY
	INC $0779
loc_00_DFA2:
	LDA $0779
	STA $7953
	STY $0779
	LDY $D8
	BEQ loc_00_DFBA
	LDY #$00
	CLC
	ADC $0779
	CMP #$FF
	BNE loc_00_DFBA
	DEY
loc_00_DFBA:
	CLC
	ADC $A2
	STA $A2
	TYA
	ADC $87
	STA $87
	RTS
sub_00_DFC5:
	JSR sub_00_DFE1
	LDA $91,X
	CLC
	ADC $7952
	STA $91,X
	BCC loc_00_DFD4
	INC $76,X
loc_00_DFD4:
	LDA $A3,X
	CLC
	ADC $7953
	STA $A3,X
	BCC loc_00_DFE0
	INC $88,X
loc_00_DFE0:
	RTS
sub_00_DFE1:
	LDA $05DE
	BEQ loc_00_DFEA
	LDA $CE
	BEQ loc_00_DFEC
loc_00_DFEA:
	PLA
	PLA
loc_00_DFEC:
	RTS
loc_00_DFED:
	LDA #$00
	STA $67
	LDA #$C0
	STA $68
	LDA #$1E
	JMP sub_63_FE95
	.byte $00, $00, $00, $00, $00, $00
