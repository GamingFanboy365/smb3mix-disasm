; Bank 4 ($04), mapped at $A000-$BFFF
; ROM file offset $08010

.segment "PRG04"

	.byte $4B, $AF, $4B, $AF, $4B, $AF, $4B, $AF, $4B, $AF, $4B, $AF, $4B, $AF, $4B, $AF
	.byte $4B, $AF, $A3, $A2, $54, $AF, $55, $AF, $54, $AF, $54, $AF, $48, $AF, $48, $AF
	.byte $48, $AF, $EB, $B4, $48, $AF, $EF, $B4, $54, $AF, $7B, $A3, $93, $A3, $9D, $A9
	.byte $54, $AF, $F3, $BD, $49, $A7, $C7, $A5, $D2, $A5, $64, $B7, $FC, $BB, $FC, $BB
	.byte $6E, $BC, $4B, $AF, $54, $AF, $55, $AF, $88, $B0, $74, $AF, $88, $B0, $2E, $B0
	.byte $88, $B0, $88, $B0, $88, $B0, $39, $AB, $3D, $AC, $BF, $A2, $6D, $AD, $A3, $AD
	.byte $81, $AE, $81, $AE, $88, $B0, $74, $AF, $88, $B0, $12, $B5, $88, $B0, $12, $B5
	.byte $CD, $AF, $2F, $A4, $A2, $A3, $B5, $A9, $2D, $A9, $F9, $BD, $4F, $A7, $D5, $A5
	.byte $7D, $A5, $F6, $B7, $02, $BC, $02, $BC, $74, $BC, $B6, $BD, $0F, $BD, $B4, $AD
	.byte $00
dat_04_A091:
	.byte $00, $00, $00, $6C, $08, $6D, $08, $00, $00, $00, $00, $00, $00, $72, $08, $72
	.byte $08, $72, $08
	.res 16, $00
	.byte $7A, $08, $00, $00, $6C, $08, $00, $04, $00, $04, $00, $04, $00, $00, $00, $00
	.byte $00, $04, $00, $04
	.res 16, $00
	.byte $16, $15, $16, $15, $17, $15, $17, $15, $17, $15, $15, $16, $17, $17, $2A, $29
	.byte $2B, $2A, $2A, $29, $16, $1B, $1A, $15, $15, $16, $2A, $19, $17, $11, $16, $15
	.byte $15, $15, $12, $26
dat_04_A0FC:
	.byte $12, $12, $10, $10, $12, $12, $12, $10, $10, $14, $11, $11, $11, $11, $22, $22
	.byte $22, $21, $22, $21, $12, $21, $21, $11, $12, $12, $21, $21, $11, $11, $15, $15
	.byte $11, $12, $11, $11
dat_04_A120:
	.byte $45, $45, $45, $45, $45, $65, $1A, $15, $15, $85, $05, $25, $05, $05, $45, $45
	.byte $15, $35, $45, $25, $45, $05, $05, $05, $25, $11, $05, $05, $25, $A5, $15, $15
	.byte $01, $25, $A5, $A5, $CF, $CF, $CF, $CF, $0B, $0B, $CF, $CF, $CF, $00, $CF, $00
	.byte $00, $00, $3D, $3D, $3D, $3D, $3D, $3D, $CF, $4E, $4E, $0B, $0B, $00, $4E, $4E
	.byte $CF, $0A, $00, $00, $00, $21, $00, $93, $02, $02, $02, $02, $02, $02, $00, $02
	.byte $02, $11, $01, $05, $05, $08, $06, $06, $06, $27, $06, $27, $02, $03, $03, $09
	.byte $01, $00, $05, $03, $01, $01, $01, $01, $01, $09, $49, $05
dat_04_A18C:
	.byte $57, $57, $57, $57, $65, $73, $81, $81, $81, $03, $93, $93, $89, $89, $3B, $3B
	.byte $47, $33, $3B, $33, $57, $D5, $D5, $AD, $9F, $A5, $B9, $C9, $93, $0F, $15, $15
	.byte $1B, $21, $ED, $2D
loc_04_A1B0:
dat_04_A1B1 = * + 1
	JMP loc_04_B349
	.byte $BB, $BD, $BB, $BF, $F3, $F5, $B9, $BB, $B9, $BB, $B9, $BB, $91, $93, $9D, $9F
	.byte $9D, $9F, $81, $83, $85, $87, $81, $83, $8D, $8F, $89, $8B, $89, $8B, $9D, $9F
	.byte $9F, $9D, $AD, $AF, $AF, $AD, $AD, $AF, $AF, $AD, $E5, $E7, $EB, $E7, $E5, $E7
	.byte $A1, $A3, $A5, $A7, $A9, $AB, $AD, $AF, $8D, $8F, $93, $95, $99, $8F, $9B, $9D
	.byte $B1, $B3, $B5, $B7, $81, $83, $87, $89, $81, $83, $87, $89, $81, $83, $87, $89
	.byte $71, $71, $BD, $BF, $CB, $C5, $C3, $C5, $FD, $FD, $FD, $FD, $FD, $FD, $D1, $D1
	.byte $D3, $D5, $95, $97, $91, $93, $9B, $9B, $9B, $9B, $A1, $A1, $9B, $9B, $A3, $A5
	.byte $81, $83, $85, $87, $89, $89, $89, $89, $89, $89, $8F, $8F, $8B, $8D, $D9, $DB
	.byte $DB, $D9, $D9, $DB, $EB, $EB, $DD, $DF, $DD, $DF, $DD, $DF, $DD, $DD, $7F, $7F
	.byte $E7, $E9, $E7, $EF, $E7, $EF, $AD, $AF, $B9, $BB, $B9, $BB, $99, $99, $BB, $BB
	.byte $81, $83, $81, $83, $85, $87, $81, $83, $89, $8B, $9F, $9F, $9F, $9F, $9F, $9F
	.byte $01, $01, $9D, $9D, $9F, $9F, $91, $9D, $A9, $AB, $91, $9D, $97, $99, $91, $93
	.byte $A9, $AB, $91, $93, $97, $99, $81, $83, $A5, $A7, $81, $83, $B5, $B7, $85, $87
	.byte $BB, $A7, $B1, $B3, $B5, $B7, $B1, $B3, $A5, $A7, $BD, $BF, $B5, $B7, $BD, $BF
	.byte $A5, $A7, $A1, $A3, $AF, $B9, $89, $8B, $8D, $8F, $A9, $AB, $AD, $AF, $10, $F0
	.byte $20, $19, $DF, $B9, $A1, $A2, $95, $BE, $A9, $02, $95, $9A, $95, $7F, $A9, $02
	.byte $8D, $F3, $04, $60, $80, $88, $90, $98, $20, $3B, $03, $00, $B5, $9A, $A8, $B9
	.byte $BA, $A2, $99, $1C, $07, $BD, $08, $05, $C9, $01, $D0, $03, $20, $54, $A3, $8A
	.byte $29, $03, $A8, $B9, $B7, $A2, $9D, $85, $05, $20, $B6, $D5, $A5, $CE, $D0, $6D
	.byte $20, $C7, $BB, $20, $DC, $D2, $BD, $88, $07, $F0, $03, $20, $CB, $DB, $B4, $9A
	.byte $A5, $15, $4A, $29, $01, $18, $79, $BC, $A2, $9D, $4F, $06, $20, $BD, $DE, $20
	.byte $A2, $DE, $B5, $7F, $D0, $32, $B5, $A3, $48, $18, $7D, $74, $07, $95, $A3, $20
	.byte $5A, $C5, $68, $95, $A3, $B5, $D9, $29, $04, $F0, $32, $BD, $74, $07, $29, $0F
	.byte $8D, $90, $06, $20, $1B, $C5, $F6, $7F, $A0, $F0, $BD, $5F, $06, $29, $40, $F0
	.byte $02, $A0, $10, $EA, $EA, $4C, $50, $A3, $B4, $9A, $B9, $BC, $A2, $18, $69, $02
	.byte $9D, $4F, $06, $1E, $5F, $06, $A5, $15, $4A, $4A, $7E, $5F, $06, $4C, $B5, $D7
	.byte $60, $20, $30, $C4, $B5, $A3, $99, $AD, $05, $B5, $88, $99, $50, $04, $B5, $91
	.byte $99, $B5, $05, $A9, $16, $99, $43, $04, $A9, $17, $99, $A4, $06, $60, $00, $00
	.byte $00, $81, $82, $86, $87, $00, $00, $00, $AD, $5C, $05, $C9, $07, $D0, $16, $AC
	.byte $1E, $00, $B9, $71, $A3, $C9, $81, $F0, $0D, $9D, $57, $06, $DE, $47, $06, $60
	.byte $BD, $7C, $07, $95, $9A, $60, $BD, $7C, $07, $9D, $6A, $07, $60, $40, $00, $20
	.byte $B6, $D5, $20, $BB, $A4, $A5, $CE, $D0, $EC, $20, $F1, $D1, $20, $DC, $D2, $B5
	.byte $D9, $29, $04, $F0, $03, $20, $1B, $C5, $A5, $15, $29, $0F, $D0, $09, $20, $19
	.byte $DF, $B9, $A0, $A3, $9D, $5F, $06, $B5, $9A, $29, $03
	JSR JumpTable_Dispatch
dat_04_A3D1:
	.word loc_04_A3D9
	.word loc_04_A3EE
	.word loc_04_A3D9
	.word loc_04_A3EA
loc_04_A3D9:
	LDA $0686,X
	BNE loc_04_A3E5
	INC $9A,X
	LDA #$40
	STA $0686,X
loc_04_A3E5:
	LDA #$00
	STA $BE,X
	RTS
loc_04_A3EA:
	LDA #$F8
	BNE loc_04_A3F0
loc_04_A3EE:
	LDA #$08
loc_04_A3F0:
	STA $BE,X
	INC $7F,X
	INC $7F,X
	LDA $15
	BNE loc_04_A403
	LDA $077C,X
	BPL loc_04_A403
	LDA #$D0
	STA $D0,X
loc_04_A403:
	LDA $0686,X
	BNE loc_04_A40F
	INC $9A,X
	LDA #$10
	STA $0686,X
loc_04_A40F:
	LDA $076A,X
	INC $076A,X
	AND #$BF
	CMP #$1F
	BNE loc_04_A423
	LDA #$0F
	STA $0508,X
	JSR sub_04_A52E
loc_04_A423:
	RTS
	.byte $D0, $00, $A0, $28, $00, $20, $01, $00, $FF, $40, $00, $20, $B6, $D5, $20, $19
	.byte $DF, $B9, $2D, $A4, $9D, $5F, $06, $A5, $CE, $F0, $03, $4C, $BB, $A4, $F6, $9A
	.byte $A0, $06, $B5, $9A, $29, $40, $D0, $02, $A0, $FA, $94, $BE, $B5, $D9, $29, $04
	.byte $D0, $04, $95, $7F, $F0, $36, $BD, $10, $05, $D0, $31, $F6, $7F, $20, $1B, $C5
	.byte $BD, $86, $06, $D0, $27, $BD, $7C, $07, $29, $3E, $69, $C0, $9D, $86, $06, $A0
	.byte $02, $B5, $A3, $30, $0C, $A0, $00, $C9, $30, $90, $06, $BD, $7C, $07, $29, $02
	.byte $A8, $B9, $24, $A4, $95, $D0, $B9, $27, $A4, $9D, $10, $05, $20, $F1, $D1, $A5
	.byte $15, $29, $07, $F0, $03, $FE, $6A, $07, $A0, $3F, $B5, $D9, $29, $04, $F0, $02
	.byte $A0, $1F, $98, $3D, $6A, $07, $C9, $1F, $D0, $0D, $BD, $08, $05, $D0, $08, $A9
	.byte $0F, $9D, $08, $05, $20, $EF, $A4, $A0, $00, $B5, $7F, $29, $10, $F0, $01, $C8
	.byte $BD, $08, $05, $F0, $02, $C8, $C8, $98, $9D, $4F, $06, $B5, $A3, $48, $18, $69
	.byte $08, $95, $A3, $B5, $88, $48, $69, $00, $95, $88, $20, $E6, $D7, $68, $95, $88
	.byte $68, $95, $A3, $20, $22, $D7, $4C, $C3, $AB, $12, $EE, $BD, $37, $06, $D0, $35
	.byte $A0, $05, $B9, $43, $04, $F0, $04, $88, $10, $F8, $60, $B5, $91, $99, $B5, $05
	.byte $B5, $A3, $99, $AD, $05, $B5, $88, $99, $50, $04, $A9, $D0, $99, $BD, $05, $84
	.byte $00, $20, $19, $DF, $B9, $ED, $A4, $A4, $00, $99, $C5, $05, $A9, $00, $99, $A5
	.byte $05, $A9, $01, $D0, $3D, $60
dat_04_A52A:
	.byte $20, $E0
dat_04_A52C:
	.byte $01, $00
sub_04_A52E:
	JSR $C430
	LDA $91,X
	STA $05B5,Y
	LDA $A3,X
	STA $05AD,Y
	LDA $88,X
	STA $0450,Y
	STY $00
	JSR $DF19
	LDA dat_04_A52A,Y
	PHA
	LDA dat_04_A52C,Y
	LDY $00
	STA $058D,Y
	PLA
	STA $05C5,Y
	LDA #$EA
	STA $05BD,Y
	LDA #$00
	STA $05A5,Y
	LDA #$40
	STA $06AC,Y
	LDA #$02
	STA $0443,Y
	TXA
	ASL A
	ASL A
	ASL A
	ASL A
	ORA #$0F
	STA $06A4,Y
	LDA #$00
	STA $069C,Y
	RTS
	.byte $01, $FF, $10, $F0, $A5, $CE, $D0, $36, $A9, $10, $BC, $5F, $06, $D0, $02, $A9
	.byte $F0, $95, $BE, $20, $92, $D5, $20, $B6, $D5, $F6, $9A, $20, $BD, $DE, $20, $A2
	.byte $DE, $B5, $9A, $29, $01, $D0, $14, $B5, $7F, $29, $01, $A8, $B5, $D0, $18, $79
	.byte $79, $A5, $95, $D0, $D9, $7B, $A5, $D0, $02, $F6, $7F, $20, $29, $D3, $B5, $9A
	.byte $4A, $4A, $4A, $29, $01, $9D, $4F, $06, $20, $C7, $BB, $4C, $CB, $B6, $BD, $7C
	.byte $07, $9D, $6A, $07, $A9, $90, $9D, $06, $04, $60, $40, $00, $20, $B6, $D5, $20
	.byte $19, $DF, $B9, $D3, $A5, $9D, $5F, $06, $FE, $06, $04, $BD, $06, $04, $C9, $A0
	.byte $D0, $15, $A9, $00, $9D, $06, $04, $A9, $50, $BC, $7C, $07, $10, $02, $A9, $30
	.byte $9D, $08, $05, $A9, $00, $95, $BE, $A0, $00, $BD, $4B, $04, $29, $08, $F0, $01
	.byte $C8, $BD, $08, $05, $F0, $15, $C9, $20, $D0, $0F, $BD, $7C, $07, $30, $0A, $B5
	.byte $D9, $29, $04, $F0, $04, $A9, $C8, $95, $D0, $A0, $02, $98, $9D, $4F, $06, $B5
	.byte $A3, $48, $18, $69, $08, $95, $A3, $B5, $88, $48, $69, $00, $95, $88, $20, $E6
	.byte $D7, $68, $95, $88, $68, $95, $A3, $20, $22, $D7, $A5, $CE, $D0, $2C, $20, $DC
	.byte $D2, $BD, $08, $05, $C9, $40, $B0, $09, $29, $1F, $C9, $0F, $D0, $03, $20, $0A
	.byte $A7, $BD, $08, $05, $D0, $04, $B5, $9A, $F0, $11, $20, $F1, $D1, $B5, $D9, $29
	.byte $04, $F0, $07, $A9, $00, $95, $9A, $20, $1B, $C5, $60, $BD, $6F, $06, $F0, $03
	.byte $DE, $6F, $06, $FE, $6A, $07, $BD, $6A, $07, $29, $1F, $D0, $18, $BD, $7C, $07
	.byte $29, $01, $D0, $11, $B5, $D9, $29, $04, $F0, $0B, $F6, $9A, $A9, $D8, $95, $D0
	.byte $A9, $00, $95, $BE, $60, $B5, $7F, $29, $03
	JSR JumpTable_Dispatch
dat_04_A6A5:
	.word loc_04_A6AD
	.word loc_04_A6C0
	.word loc_04_A6CF
	.word loc_04_A6C0
loc_04_A6AD:
	LDA $066F,X
	BNE loc_04_A6B9
	INC $7F,X
	LDA #$10
	STA $066F,X
loc_04_A6B9:
	LDA #$F8
	STA $BE,X
	JMP loc_04_A6DF
loc_04_A6C0:
	LDA $066F,X
	BNE loc_04_A6CC
	INC $7F,X
	LDA #$20
	STA $066F,X
loc_04_A6CC:
	JMP loc_04_A6F8
loc_04_A6CF:
	LDA $066F,X
	BNE loc_04_A6DB
	INC $7F,X
	LDA #$10
	STA $066F,X
loc_04_A6DB:
	LDA #$08
	STA $BE,X
loc_04_A6DF:
	LDA $066F,X
	AND #$3F
	BNE loc_04_A6F8
	LDA $066F,X
	AND #$40
	NOP
	NOP
	NOP
	ASL A
	ASL A
	LDA #$E0
	BCC loc_04_A6F6
	LDA #$D8
loc_04_A6F6:
	STA $D0,X
loc_04_A6F8:
	JSR $D1F1
	LDA $D9,X
	AND #$04
	BEQ loc_04_A707
	INC $044B,X
	JSR $C51B
loc_04_A707:
	RTS
	.byte $20, $E0, $20, $30, $C4, $AD, $F1, $04, $09, $20, $8D, $F1, $04, $B5, $91, $18
	.byte $69, $04, $99, $B5, $05, $B5, $A3, $18, $69, $03, $99, $AD, $05, $B5, $88, $69
	.byte $00, $99, $50, $04, $A9, $20, $99, $BD, $05, $84, $00, $20, $19, $DF, $B9, $08
	.byte $A7, $A4, $00, $99, $C5, $05, $A9, $0C, $99, $43, $04, $A9, $00, $99, $A4, $06
	.byte $60, $FE, $70, $04, $60, $40, $00, $BD, $47, $06, $C9, $02, $F0, $03, $4C, $87
	.byte $A8, $BD, $10, $05, $F0, $18, $A5, $D8, $D0, $14, $E6, $D8, $A9, $20, $8D, $21
	.byte $7C, $A9, $F0, $85, $CF, $C6, $A2, $A4, $A2, $C8, $D0, $02, $C6, $87, $20, $B6
	.byte $D5, $20, $19, $DF, $B9, $4D, $A7, $9D, $5F, $06, $8A, $0A, $0A, $0A, $6D, $5B
	.byte $05, $29, $3F, $1D, $08, $05, $D0, $08, $A9, $10, $9D, $08, $05, $20, $EF, $A4
	.byte $A0, $00, $BD, $4B, $04, $29, $10, $F0, $01, $C8, $BD, $08, $05, $F0, $02, $C8
	.byte $C8, $98, $9D, $4F, $06, $20, $87, $A8, $A5, $CE, $D0, $51, $B5, $9A, $F0, $4E
	.byte $20, $BD, $DE, $20, $A2, $DE, $20, $5A, $C5, $20, $DC, $D2, $B5, $D0, $30, $06
	.byte $C9, $70, $B0, $16, $90, $05, $49, $FF, $18, $69, $01, $4A, $4A, $B4, $D0, $10
	.byte $02, $4A, $4A, $18, $69, $01, $75, $D0, $95, $D0, $B5, $D9, $29, $04, $F0, $1D
	.byte $A9, $00, $95, $9A, $A9, $0C, $8D, $20, $7C, $AD, $F2, $04, $09, $08, $8D, $F2
	.byte $04, $20, $1B, $C5, $A5, $D8, $D0, $05, $A9, $40, $9D, $10, $05, $60, $BD, $6F
	.byte $06, $F0, $03, $DE, $6F, $06, $8A, $0A, $0A, $0A, $0A, $6D, $5B, $05, $29, $7F
	.byte $D0, $12, $BD, $7C, $07, $29, $03, $F0, $0B, $F6, $9A, $A9, $A8, $95, $D0, $A9
	.byte $00, $95, $BE, $60, $B5, $7F, $29, $03
	JSR JumpTable_Dispatch
dat_04_A833:
	.word loc_04_A83B
	.word loc_04_A84E
	.word loc_04_A860
	.word loc_04_A84E
loc_04_A83B:
	LDA $066F,X
	BNE loc_04_A847
	INC $7F,X
	LDA #$20
	STA $066F,X
loc_04_A847:
	LDA #$FC
	STA $BE,X
	JMP loc_04_A870
loc_04_A84E:
	LDA $066F,X
	BNE loc_04_A85A
	INC $7F,X
	LDA #$40
	STA $066F,X
loc_04_A85A:
	JSR $C55A
	JMP $D2DC
loc_04_A860:
	LDA $066F,X
	BNE loc_04_A86C
	INC $7F,X
	LDA #$20
	STA $066F,X
loc_04_A86C:
	LDA #$04
	STA $BE,X
loc_04_A870:
	JSR $D1F1
	JSR $D2DC
	LDA $D9,X
	AND #$04
	BEQ loc_04_A882
	INC $044B,X
	JSR $C51B
loc_04_A882:
	RTS
dat_04_A883:
	.byte $20, $80
dat_04_A885:
	.byte $10, $00, $B5, $91, $48, $B5, $76, $48, $BD, $37, $06, $8D, $1B, $7C, $BD, $5F
	.byte $06, $29, $40, $F0, $10, $1E, $37, $06, $B5, $91, $18, $69, $08, $95, $91, $B5
	.byte $76, $69, $00, $95, $76, $20, $E6, $D7, $68, $95, $76, $68, $95, $91, $20, $22
	.byte $D7, $A0, $00, $BD, $5F, $06, $29, $40, $F0, $01, $C8, $AD, $1B, $7C, $39, $83
	.byte $A8, $D0, $62, $B5, $AC, $18, $79, $85, $A8, $85, $01, $BC, $85, $05, $A5, $01
	.byte $99, $13, $02, $99, $17, $02, $BD, $67, $06, $85, $00, $B5, $B5, $46, $00, $B0
	.byte $03, $99, $10, $02, $46, $00, $B0, $06, $18, $69, $10, $99, $14, $02, $B9, $02
	.byte $02, $99, $12, $02, $99, $16, $02, $A9, $00, $DD, $08, $05, $A9, $9F, $B0, $02
	.byte $A9, $95, $99, $11, $02, $BD, $4F, $06, $4A, $A9, $9B, $B0, $02, $A9, $AD, $99
	.byte $15, $02, $BD, $5F, $06, $10, $0E, $B9, $10, $02, $48, $B9, $14, $02, $99, $10
	.byte $02, $68, $99, $14, $02, $60, $40, $00, $A5, $CE, $D0, $57, $20, $B6, $D5, $A5
	.byte $15, $4A, $4A, $4A, $29, $01, $9D, $4F, $06, $BD, $94, $06, $F0, $0F, $B5, $BE
	.byte $48, $0A, $76, $BE, $20, $F1, $D1, $68, $95, $BE, $4C, $65, $A9, $B5, $D0, $C9
	.byte $30, $10, $04, $F6, $D0, $F6, $D0, $20, $A2, $DE, $20, $BD, $DE, $20, $62, $C5
	.byte $20, $DC, $D2, $B5, $D9, $29, $04, $F0, $1A, $A9, $71, $9D, $57, $06, $20, $19
	.byte $DF, $B9, $2B, $A9, $9D, $5F, $06, $20, $1B, $C5, $BD, $94, $06, $D0, $04, $A9
	.byte $F2, $95, $D0, $B5, $D9, $29, $03, $F0, $03, $20, $CC, $D2, $20, $C5, $B6, $B9
	.byte $06, $02, $09, $80, $99, $06, $02, $60, $A9, $01, $8D, $1C, $7C, $B5, $A3, $9D
	.byte $74, $07, $B5, $88, $9D, $6F, $07, $60, $01, $FF, $20, $E0, $F1, $F2, $F1, $F0
	.byte $BD, $47, $06, $C9, $02, $F0, $56, $BD, $5F, $06, $09, $80, $9D, $5F, $06, $20
	.byte $CF, $D7, $BC, $85, $05, $A9, $83, $99, $0A, $02, $A9, $C3, $99, $0E, $02, $A5
	.byte $CE, $D0, $39, $20, $F1, $D1, $BD, $94, $06, $D0, $02, $D6, $D0, $B5, $88, $C9
	.byte $02, $30, $29, $A5, $FD, $38, $E9, $00, $95, $91, $A5, $12, $E9, $02, $95, $76
	.byte $A9, $02, $9D, $47, $06, $BD, $74, $07, $48, $95, $A3, $BD, $6F, $07, $48, $95
	.byte $88, $20, $5E, $D6, $68, $9D, $6F, $07, $68, $9D, $74, $07, $60, $A5, $CE, $D0
	.byte $5E, $AD, $1C, $7C, $D0, $03, $20, $B6, $D5, $20, $29, $D3, $20, $19, $DF, $AD
	.byte $1C, $7C, $D0, $04, $98, $49, $01, $A8, $94, $9A, $FE, $4B, $04, $BD, $4B, $04
	.byte $29, $01, $D0, $0D, $B5, $BE, $D9, $AF, $A9, $F0, $06, $18, $79, $AD, $A9, $95
	.byte $BE, $A9, $7F, $3D, $4B, $04, $D0, $0A, $AD, $1C, $7C, $F0, $05, $A9, $1F, $9D
	.byte $08, $05, $BC, $08, $05, $88, $D0, $03, $20, $DC, $AA, $B5, $BE, $48, $AD, $7A
	.byte $07, $0A, $0A, $0A, $0A, $75, $BE, $95, $BE, $20, $BD, $DE, $68, $95, $BE, $20
	.byte $C5, $B6, $A9, $F6, $85, $00, $BD, $08, $05, $F0, $13, $C9, $10, $90, $1F, $E9
	.byte $10, $4A, $49, $07, $18, $69, $01, $E9, $10, $85, $00, $4C, $A3, $AA, $BD, $4B
	.byte $04, $4A, $4A, $4A, $29, $03, $AA, $BD, $B1, $A9, $A6, $CD, $85, $00, $B9, $00
	.byte $02, $C9, $F8, $F0, $06, $18, $65, $00, $99, $08, $02, $B9, $04, $02, $C9, $F8
	.byte $F0, $06, $18, $65, $00, $99, $0C, $02, $B9, $03, $02, $99, $0B, $02, $B9, $07
	.byte $02, $99, $0F, $02, $A9, $9D, $99, $09, $02, $99, $0D, $02, $A9, $03, $99, $0A
	.byte $02, $A9, $43, $99, $0E, $02, $60, $A0, $04, $B9, $47, $06, $F0, $04, $88, $10
	.byte $F8, $60, $84, $00, $A6, $00, $20, $5E, $D6, $A6, $CD, $A9, $02, $99, $47, $06
	.byte $A9, $01, $99, $60, $04, $A9, $00, $CD, $59, $05, $A9, $84, $99, $57, $06, $B5
	.byte $A3, $E9, $0C, $99, $A3, $00, $B5, $88, $E9, $00, $99, $88, $00, $B5, $91, $99
	.byte $91, $00, $B5, $76, $99, $76, $00, $A9, $D0, $99, $D0, $00, $AD, $7A, $07, $0A
	.byte $0A, $0A, $85, $00, $B5, $9A, $4A, $A9, $10, $90, $02, $A9, $F0, $18, $65, $00
	.byte $99, $BE, $00, $60, $20, $B6, $D5, $A5, $CE, $F0, $03, $4C, $E8, $AB, $A0, $08
	.byte $BD, $5F, $06, $D0, $02, $A0, $F8, $94, $BE, $20, $F1, $D1, $D6, $D0, $A5, $15
	.byte $4A, $4A, $4A, $29, $01, $9D, $4F, $06, $20, $E8, $AB, $F6, $9A, $B5, $7F, $D0
	.byte $0A, $B5, $D0, $10, $06, $FE, $4B, $04, $FE, $4B, $04, $FE, $4B, $04, $B5, $D9
	.byte $29, $08, $F0, $04, $A9, $01, $95, $D0, $B5, $D9, $29, $04, $F0, $37, $B5, $9A
	.byte $29, $3F, $D0, $09, $20, $19, $DF, $B9, $3E, $AF, $9D, $5F, $06, $20, $1B, $C5
	.byte $B5, $7F, $D0, $05, $A9, $00, $9D, $4B, $04, $BD, $08, $05, $D0, $17, $F6, $7F
	.byte $A0, $F0, $B5, $7F, $C9, $04, $D0, $0B, $A9, $00, $95, $7F, $A9, $50, $9D, $08
	.byte $05, $A0, $D0, $94, $D0, $B5, $D9, $29, $03, $F0, $03, $20, $D3, $D2
loc_04_ABC3:
	LDA $0657,X
	CMP #$8A
	BEQ loc_04_ABCE
	CMP #$8B
	BNE loc_04_ABD3
loc_04_ABCE:
	JSR sub_04_BC2D
	BCS loc_04_ABD6
loc_04_ABD3:
	JMP sub_00_D2DC
loc_04_ABD6:
	INC $053C
	BIT $18
	BVC loc_04_ABE7
	LDA #$01
	STA $0684
	LDA #$04
	STA $0647,X
loc_04_ABE7:
	RTS
	.byte $20, $C5, $B6, $BC, $85, $05, $B9, $00, $02, $C9, $F8, $F0, $06, $38, $E9, $0A
	.byte $99, $08, $02, $B9, $04, $02, $C9, $F8, $F0, $06, $38, $E9, $0A, $99, $0C, $02
	.byte $B9, $03, $02, $38, $E9, $02, $99, $0B, $02, $B9, $07, $02, $18, $69, $02, $99
	.byte $0F, $02, $A9, $42, $99, $0A, $02, $A9, $02, $99, $0E, $02, $BD, $4B, $04, $A2
	.byte $CD, $29, $08, $D0, $02, $A2, $CF, $8A, $99, $09, $02, $99, $0D, $02, $A6, $CD
	.byte $60
dat_04_AC39:
	.byte $01, $FF
dat_04_AC3B:
	.byte $14, $EC, $20, $B6, $D5, $A5, $CE, $F0, $03, $4C, $E8, $AB, $AC, $A6, $07, $C8
	.byte $C8, $B9, $72, $B0, $A0, $00, $35, $9A, $F0, $01, $C8, $98, $9D, $4F, $06, $20
	.byte $E8, $AB, $20, $C3, $AB, $B5, $7F
	JSR JumpTable_Dispatch
dat_04_AC65:
	.word loc_04_AC6B
	.word loc_04_ACB9
	.word loc_04_ACE5
loc_04_AC6B:
	INC $9A,X
	LDY #$08
	LDA $065F,X
	BNE loc_04_AC76
	LDY #$F8
loc_04_AC76:
	STY $BE,X
	JSR $D1F1
	DEC $D0,X
	DEC $D0,X
	LDY #$08
	LDA $D9,X
	AND #$04
	BEQ loc_04_ACA6
	LDA $9A,X
	AND #$3F
	BNE loc_04_AC96
	JSR $DF19
	LDA dat_04_AF3E,Y
	STA $065F,X
loc_04_AC96:
	JSR $C51B
	LDY #$00
	LDA $0508,X
	BEQ loc_04_ACAD
	CMP #$20
	BCS loc_04_ACA6
	LDY #$08
loc_04_ACA6:
	TYA
	STA $044B,X
	JMP loc_04_ACAF
loc_04_ACAD:
	INC $7F,X
loc_04_ACAF:
	LDA $D9,X
	AND #$03
	BEQ loc_04_ACB8
	JSR $D2D3
loc_04_ACB8:
	RTS
loc_04_ACB9:
	INC $044B,X
	INC $044B,X
	INC $044B,X
	JSR $DF2A
	CPY #$00
	BNE loc_04_ACDB
	LDA $0F
	CMP #$38
	BCC loc_04_ACDB
	INC $D0,X
	BNE loc_04_ACDF
	INC $7F,X
	LDA #$80
	STA $0508,X
	RTS
loc_04_ACDB:
	LDA #$F0
	STA $D0,X
loc_04_ACDF:
	JSR $DEA2
	JMP loc_04_AD10
loc_04_ACE5:
	LDY $0508,X
	BNE loc_04_ACF3
	LDA #$00
	STA $7F,X
	LDA #$80
	STA $0508,X
loc_04_ACF3:
	INC $044B,X
	INC $044B,X
	INC $9A,X
	LDA $9A,X
	AND #$1F
	BNE loc_04_AD04
	JSR sub_04_AD3E
loc_04_AD04:
	LDY #$08
	LDA $9A,X
	AND #$10
	BEQ loc_04_AD0E
	LDY #$F8
loc_04_AD0E:
	STY $D0,X
loc_04_AD10:
	LDY #$00
	LDA $065F,X
	BNE loc_04_AD18
	INY
loc_04_AD18:
	LDA $BE,X
	CMP dat_04_AC3B,Y
	BEQ loc_04_AD25
	CLC
	ADC dat_04_AC39,Y
	STA $BE,X
loc_04_AD25:
	INC $0677,X
	LDA $0677,X
	AND #$3F
	BNE loc_04_AD38
	JSR $DF19
	LDA dat_04_AF3E,Y
	STA $065F,X
loc_04_AD38:
	JSR $DEBD
	JMP $DEA2
sub_04_AD3E:
	LDY #$05
	JSR $C432
	LDA #$06
	STA $0443,Y
	LDA #$00
	STA $06A4,Y
	LDA $A3,X
	CLC
	ADC #$04
	STA $05AD,Y
	LDA $88,X
	ADC #$00
	STA $0450,Y
	LDA $91,X
	CLC
	ADC #$04
	STA $05B5,Y
	LDA #$00
	STA $05BD,Y
	STA $05C5,Y
	RTS
	.byte $20, $92, $D5, $A5, $CE, $D0, $10, $F6, $9A, $20, $BD, $DE, $20, $A2, $DE, $20
	.byte $5A, $C5, $F6, $D0, $20, $29, $D3, $20, $B6, $D5, $B5, $9A, $4A, $4A, $4A, $29
	.byte $01, $BC, $6F, $06, $F0, $03, $18, $69, $03, $9D, $4F, $06, $20, $C7, $BB, $4C
	.byte $CB, $B6, $01, $FF, $04, $FC, $BD, $6F, $06, $F0, $07, $A9, $1A, $8D, $1D, $07
	.byte $D0, $05, $A9, $4F, $8D, $1E, $07, $BD, $47, $06, $C9, $02, $F0, $14, $BD, $6F
	.byte $06, $F0, $05, $A9, $05, $9D, $4F, $06, $BD, $57, $06, $C9, $8F, $F0, $5F, $4C
	.byte $CB, $B6, $20, $92, $D5, $A5, $CE, $D0, $48, $F6, $9A, $A5, $15, $29, $07, $D0
	.byte $14, $B5, $7F, $29, $01, $A8, $B5, $D0, $18, $79, $9F, $AD, $95, $D0, $D9, $A1
	.byte $AD, $D0, $02, $F6, $7F, $20, $BD, $DE, $20, $A2, $DE, $BD, $6F, $06, $D0, $1E
	.byte $B5, $91, $DD, $F4, $7B, $F0, $0E, $DD, $F9, $7B, $F0, $09, $20, $62, $C5, $B5
	.byte $D9, $29, $03, $F0, $09, $20, $CC, $D2, $20, $BD, $DE, $20, $BD, $DE, $20, $29
	.byte $D3, $20, $AE, $D5, $BD, $57, $06, $C9, $8F, $F0, $03, $4C, $87, $AD, $20, $C7
	.byte $BB, $A5, $CE, $D0, $0A, $A5, $15, $4A, $4A, $4A, $29, $01, $9D, $4F, $06, $20
	.byte $B5, $D7, $A5, $07, $29, $20, $D0, $20, $B9, $00, $02, $99, $08, $02, $BD, $4F
	.byte $06, $0A, $0A, $18, $69, $E9, $99, $09, $02, $B9, $02, $02, $99, $0A, $02, $B9
	.byte $03, $02, $18, $69, $10, $99, $0B, $02, $24, $02, $50, $11, $B9, $09, $02, $99
	.byte $01, $02, $B9, $05, $02, $99, $09, $02, $A9, $E7, $99, $05, $02, $60, $01, $FF
	.byte $18, $E8, $40, $00, $BD, $6A, $07, $F0, $07, $A9, $4F, $8D, $1D, $07, $D0, $05
	.byte $A9, $4F, $8D, $1E, $07, $A5, $CE, $D0, $65, $20, $B6, $D5, $20, $29, $D3, $20
	.byte $BD, $DE, $BD, $57, $06, $C9, $79, $D0, $55, $A5, $15, $09, $F8, $9D, $62, $07
	.byte $29, $03, $9D, $60, $04, $BD, $4B, $04, $F0, $15, $20, $19, $DF, $84, $00, $A0
	.byte $00, $B5, $BE, $10, $01, $C8, $C4, $00, $F0, $34, $DE, $4B, $04, $D0, $2F, $A5
	.byte $15, $29, $01, $D0, $29, $B5, $7F, $30, $25, $29, $01, $A8, $B9, $7F, $AE, $9D
	.byte $5F, $06, $B5, $BE, $18, $79, $7B, $AE, $95, $BE, $C9, $00, $EA, $D0, $06, $48
	.byte $A9, $00, $95, $9A, $68, $D9, $7D, $AE, $D0, $04, $A9, $FF, $95, $7F, $B5, $9A
	.byte $F0, $0D, $D6, $9A, $A9, $03, $9D, $4F, $06, $20, $C5, $B6, $4C, $3B, $AF, $A9
	.byte $00, $9D, $4F, $06, $BD, $85, $05, $48, $18, $69, $08, $9D, $85, $05, $20, $CB
	.byte $B6, $BD, $6A, $07, $F0, $13, $BC, $85, $05, $B9, $01, $02, $29, $BF, $99, $01
	.byte $02, $B9, $05, $02, $29, $BF, $99, $05, $02, $68, $9D, $85, $05, $60, $4C, $32
	.byte $D7
dat_04_AF3E:
	.byte $40, $00, $08, $F8, $A9, $10, $95, $D0, $D0, $03, $FE, $70, $04
loc_04_AF4B:
	JSR sub_00_DF19
	LDA dat_04_AF3E,Y
	STA $065F,X
	RTS
	.byte $FE, $94, $06, $20, $19, $DF, $B9, $40, $AF, $95, $BE, $A9, $00, $9D, $6F, $06
	.byte $B5, $91, $38, $E9, $30, $9D, $F4, $7B, $18, $69, $60, $9D, $F9, $7B, $60
loc_04_AF74:
	JSR sub_04_BCEE
	JSR $D5B6
	LDA $9A,X
	LSR A
	LSR A
	LSR A
	AND #$01
	STA $064F,X
	JSR sub_04_B1EE
	LDA $CE
	BNE loc_04_AFC6
	INC $9A,X
	JSR sub_04_B158
	LDA #$08
	LDY $065F,X
	BNE loc_04_AF99
	LDA #$F8
loc_04_AF99:
	STA $BE,X
	JSR $D1F1
	LDA $D9,X
	AND #$03
	BEQ loc_04_AFA7
	JSR $D2D3
loc_04_AFA7:
	LDA $D9,X
	AND #$04
	BNE loc_04_AFBF
	LDA $7F,X
	BNE loc_04_AFC6
	INC $7F,X
	JSR $D2CC
	JSR $DEBD
	JSR $DEBD
	JMP loc_04_AFC3
loc_04_AFBF:
	LDA #$00
	STA $7F,X
loc_04_AFC3:
	JSR $C51B
loc_04_AFC6:
	JMP loc_04_ABC3
	.byte $01, $FF, $10, $F0, $20, $B2, $D5, $20, $3C, $B2, $A5, $CE, $D0, $48, $A0, $40
	.byte $B5, $BE, $F0, $08, $10, $02, $A0, $00, $98, $9D, $5F, $06, $F6, $9A, $B5, $9A
	.byte $4A, $4A, $4A, $29, $01, $9D, $4F, $06, $20, $BD, $DE, $20, $A2, $DE, $BD, $08
	.byte $05, $D0, $23, $F6, $7F, $B5, $7F, $29, $03, $D0, $1B, $BD, $4B, $04, $29, $01
	.byte $A8, $B5, $BE, $18, $79, $C9, $AF, $95, $BE, $D9, $CB, $AF, $D0, $08, $FE, $4B
	.byte $04, $A9, $30, $9D, $08, $05, $A0, $02, $B5, $9A, $29, $20, $F0, $02, $A0, $FE
	.byte $94, $D0, $4C, $29, $D3, $20, $B6, $D5, $20, $3C, $B2, $A5, $CE, $D0, $37, $F6
	.byte $9A, $B5, $9A, $4A, $4A, $4A, $29, $01, $9D, $4F, $06, $20, $A2, $DE, $BD, $08
	.byte $05, $D0, $23, $F6, $7F, $B5, $7F, $29, $03, $D0, $1B, $BD, $4B, $04, $29, $01
	.byte $A8, $B5, $D0, $18, $79, $C9, $AF, $95, $D0, $D9, $CB, $AF, $D0, $08, $FE, $4B
	.byte $04, $A9, $30, $9D, $08, $05, $4C, $29, $D3, $04, $08, $08, $08, $10
dat_04_B077:
	.byte $FF, $C0, $80, $60, $40
dat_04_B07C:
	.byte $F8, $08, $FA, $06, $FB, $05, $F0, $10, $F4, $0C, $F7, $09
loc_04_B088:
	JSR sub_04_BCEE
	JSR sub_00_D5B6
	LDA $CE
	BEQ loc_04_B095
	JMP sub_04_B1EE
loc_04_B095:
	LDA $065F,X
	ASL A
	ASL A
	ROL A
	AND #$01
	TAY
	LDA $076A,X
	BEQ loc_04_B0BD
	LDA $0657,X
	CMP #$8D
	BEQ loc_04_B0AA
loc_04_B0AA:
	LDA dat_04_B07C,Y
	ASL A
	STA $BE,X
	LDA $9A,X
	LSR A
	AND #$01
	ORA #$04
	STA $064F,X
	JMP loc_04_B0D8
loc_04_B0BD:
	LDA $076F,X
	BPL loc_04_B0CA
	INY
	INY
	CMP #$FE
	BNE loc_04_B0CA
	INY
	INY
loc_04_B0CA:
	LDA dat_04_B07C,Y
	STA $BE,X
	LDA $9A,X
	LSR A
	LSR A
	AND #$01
	STA $064F,X
loc_04_B0D8:
	LDA $066F,X
	BEQ loc_04_B0EB
	DEC $066F,X
	JSR $DEBD
	INC $9A,X
	JSR sub_04_B1EE
	JMP $D329
loc_04_B0EB:
	JSR sub_04_B1EE
	JSR sub_00_D1F1
	LDA $07A6
	STA $076F,X
	JSR sub_04_B158
	LDY $07A6
	INY
	INY
	LDA $0406,X
	CLC
	ADC dat_04_B077,Y
	STA $0406,X
	BCC loc_04_B10D
	INC $9A,X
loc_04_B10D:
	LDA $D9,X
	AND #$04
	BNE loc_04_B132
	LDA $D9,X
	AND #$08
	BEQ loc_04_B11D
	LDA #$01
	STA $D0,X
loc_04_B11D:
	LDY $0657,X
	CPY #$6E
	BEQ loc_04_B12D
	CPY #$7E
	BEQ loc_04_B12D
	STA $9A,X
	JMP loc_04_B14B
loc_04_B12D:
	DEC $D0,X
	JMP loc_04_B14B
loc_04_B132:
	JSR sub_00_C51B
	LDA $0657,X
	CMP #$7E
	BEQ loc_04_B140
	CMP #$6E
	BNE loc_04_B14B
loc_04_B140:
	LDA #$D0
	LDY $0694,X
	BEQ loc_04_B149
	LDA #$E8
loc_04_B149:
	STA $D0,X
loc_04_B14B:
	LDA $D9,X
	AND #$03
	BEQ loc_04_B154
	JSR sub_00_D2D3
loc_04_B154:
	JMP loc_04_ABC3
	.byte $60
sub_04_B158:
	TXA
	CLC
	ADC $15
	LSR A
	BCS loc_04_B160
loc_04_B15F:
	RTS
loc_04_B160:
	LDA $0667,X
	BNE loc_04_B15F
	LDA $0637,X
	AND #$C0
	CMP #$C0
	BEQ loc_04_B1E5
	JSR sub_00_DB54
	TXA
	BEQ loc_04_B1E5
	DEX
loc_04_B175:
	LDA $0647,X
	CMP #$02
	BEQ loc_04_B180
	CMP #$03
	BNE loc_04_B1E0
loc_04_B180:
	JSR sub_00_C40E
	LDA dat_00_C32B,Y
	AND #$10
	BEQ loc_04_B1E0
	LDA $066F,X
	BNE loc_04_B1E0
	LDA $0667,X
	BNE loc_04_B1E0
	LDA $0637,X
	AND #$C0
	CMP #$C0
	BEQ loc_04_B1E0
	JSR sub_00_D722
	JSR sub_00_DB2E
	JSR sub_00_DB7A
	BCC loc_04_B1E0
	LDY $CD
	LDA $91,X
	SBC a:$0091,Y
	PHA
	LDA $76,X
	SBC a:$0076,Y
	STA $00
	ROL $01
	PLA
	ADC #$80
	LDA $00
	ADC #$00
	BNE loc_04_B1E0
	LSR $01
	LDY #$00
	BCS loc_04_B1CA
	LDY #$40
loc_04_B1CA:
	TYA
	STA $00
	LDY $CD
	STA $065F,Y
	LDA $0647,X
	CMP #$02
	BNE loc_04_B1E0
	LDA $00
	EOR #$40
	STA $065F,X
loc_04_B1E0:
	DEX
	BPL loc_04_B175
	LDX $CD
loc_04_B1E5:
	RTS
dat_04_B1E6:
	.byte $06, $05
dat_04_B1E8:
	.byte $C7
dat_04_B1E9:
	.byte $C9, $C7, $F9, $FB, $F9
sub_04_B1EE:
	LDA $066F,X
	BEQ sub_04_B204
	LDA $065F,X
	PHA
	ORA #$20
	STA $065F,X
	JSR sub_04_B204
	PLA
	STA $065F,X
	RTS
sub_04_B204:
	LDA $0657,X
	CMP #$2B
	BEQ loc_04_B1E5
	CMP #$85
	BEQ loc_04_B226
	CMP #$70
	BCC loc_04_B23C
	CMP #$8A
	BEQ loc_04_B226
	CMP #$8B
	BEQ loc_04_B226
	CMP #$8D
	BEQ loc_04_B229
	CMP #$7A
	BCC loc_04_B22C
	JMP loc_04_A1B0
loc_04_B226:
	JMP $D7B5
loc_04_B229:
	JMP loc_04_B6C5
loc_04_B22C:
	LDY $03CA
	LDA dat_04_A120,Y
	AND #$10
	BNE loc_04_B239
	JMP loc_04_B6CB
loc_04_B239:
	JMP loc_04_B6C5
loc_04_B23C:
	LDA $0585,X
	CLC
	ADC #$08
	STA $0585,X
	LDY $064F,X
	LDA dat_04_B1E6,Y
	TAY
	JSR sub_04_B6CD
	NOP
	LDA $065F,X
	STA $01
	BIT $01
	BVC loc_04_B25D
	INY
	INY
	INY
	INY
loc_04_B25D:
	LDA $06CD,X
	BEQ loc_04_B26F
	LDA $0200,Y
	CMP #$F8
	BEQ loc_04_B294
	CLC
	ADC #$10
	JMP loc_04_B279
loc_04_B26F:
	LDA $0200,Y
	CMP #$F8
	BEQ loc_04_B294
	SEC
	SBC #$10
loc_04_B279:
	STA $01F8,Y
	LDA #$C1
	STA $01F9,Y
	LDA $0203,Y
	STA $01FB,Y
	LDA $0202,Y
	AND #$FC
	ORA #$03
	STA $01FA,Y
	STA $0202,Y
loc_04_B294:
	TYA
	EOR #$04
	TAY
	LDA $0657,X
	CMP #$6E
	BCC loc_04_B2E3
	LDA $06CD,X
	BEQ loc_04_B2B1
	LDA $0200,Y
	CMP #$F8
	BEQ loc_04_B2E3
	CLC
	ADC #$08
	JMP loc_04_B2BB
loc_04_B2B1:
	LDA $0200,Y
	CMP #$F8
	BEQ loc_04_B2E3
	SEC
	SBC #$08
loc_04_B2BB:
	STA $01F8,Y
	LDA #$CD
	STA $00
	LDA $9A,X
	ADC #$02
	AND #$04
	BEQ loc_04_B2CE
	LDA #$CF
	STA $00
loc_04_B2CE:
	LDA $00
	STA $01F9,Y
	LDA $0203,Y
	STA $01FB,Y
	LDA $0202,Y
	AND #$FC
	ORA #$01
	STA $01FA,Y
loc_04_B2E3:
	LDA $06CD,X
	BEQ loc_04_B2EE
	LDA #$F0
	STA $00
	BNE loc_04_B2F2
loc_04_B2EE:
	LDA #$10
	STA $00
loc_04_B2F2:
	LDY $0585,X
	LDA $0200,Y
	CMP #$F8
	BEQ loc_04_B302
	CLC
	ADC $00
	STA $0208,Y
loc_04_B302:
	LDA $0204,Y
	CMP #$F8
	BEQ loc_04_B30F
	CLC
	ADC $00
	STA $020C,Y
loc_04_B30F:
	LDA $0203,Y
	STA $020B,Y
	LDA $0207,Y
	STA $020F,Y
	LDA $0202,Y
	AND #$FC
	ORA #$03
	STA $020A,Y
	STA $020E,Y
	LDA $064F,X
	LDX #$00
	LSR A
	BCC loc_04_B333
	INX
	INX
	INX
loc_04_B333:
	LDA $01
	AND #$40
	BEQ loc_04_B33A
	INX
loc_04_B33A:
	LDA dat_04_B1E8,X
	STA $0209,Y
	LDA dat_04_B1E9,X
	STA $020D,Y
	LDX $CD
	RTS
loc_04_B349:
	LDA $0657,X
	CMP #$7C
	BNE sub_04_B36D
	LDA $065F,X
	PHA
	AND #$BF
	STA $00
	LDA $9A,X
	AND #$04
	ASL A
	ASL A
	ASL A
	ASL A
	ORA $00
	STA $065F,X
	JSR sub_04_B36D
	PLA
	STA $065F,X
	RTS
sub_04_B36D:
	LDA $91,X
	PHA
	LDA $76,X
	PHA
	LDA $A3,X
	PHA
	CLC
	LDY $065F,X
	BMI loc_04_B37E
	ADC #$08
loc_04_B37E:
	STA $A3,X
	LDA $88,X
	PHA
	ADC #$00
	STA $88,X
	LDA $0637,X
	STA $7C1B
	LDA $065F,X
	AND #$40
	BEQ loc_04_B3A4
	ASL $0637,X
	LDA $91,X
	CLC
	ADC #$08
	STA $91,X
	LDA $76,X
	ADC #$00
	STA $76,X
loc_04_B3A4:
	JSR $D7E6
	PLA
	STA $88,X
	PLA
	STA $A3,X
	PLA
	STA $76,X
	PLA
	STA $91,X
	JSR $D722
	LDY #$00
	LDA $065F,X
	AND #$40
	BEQ loc_04_B3C0
	INY
loc_04_B3C0:
	LDA $7C1B
	AND dat_04_A883,Y
	BNE loc_04_B421
	SEC
	LDA $068B,X
	BEQ loc_04_B3CF
	LSR A
loc_04_B3CF:
	LDA $AC,X
	SBC #$00
	CLC
	ADC dat_04_A885,Y
	STA $01
	LDY $0585,X
	LDA $01
	STA $0213,Y
	STA $0217,Y
	LDA $0667,X
	STA $00
	LDA $B5,X
	CLC
	ADC #$08
	LSR $00
	BCS loc_04_B3F5
	STA $0210,Y
loc_04_B3F5:
	LSR $00
	BCS loc_04_B3FF
	CLC
	ADC #$10
	STA $0214,Y
loc_04_B3FF:
	LDA $0202,Y
	STA $0212,Y
	STA $0216,Y
	LDA $065F,X
	BPL loc_04_B421
	LDA $0210,Y
	PHA
	LDA $0214,Y
	SEC
	SBC #$08
	STA $0210,Y
	PLA
	SEC
	SBC #$08
	STA $0214,Y
loc_04_B421:
	LDA $0657,X
	CMP #$7C
	BNE loc_04_B42B
	JMP loc_04_B4B0
loc_04_B42B:
	LDA $0647,X
	CMP #$02
	BEQ loc_04_B435
	JMP loc_04_B4D5
loc_04_B435:
	LDY #$00
	LDA $065F,X
	AND #$40
	BEQ loc_04_B440
	LDY #$04
loc_04_B440:
	STY $03
	TYA
	CLC
	ADC $0585,X
	TAY
	LDA $0200,Y
	CMP #$F8
	BEQ loc_04_B455
	SEC
	SBC #$08
	STA $0200,Y
loc_04_B455:
	LDA $0208,Y
	CMP #$F8
	BEQ loc_04_B462
	SEC
	SBC #$08
	STA $0208,Y
loc_04_B462:
	LDA $0202,Y
	ORA #$03
	STA $0202,Y
	STA $020A,Y
	LDA $03
	EOR #$04
	CLC
	ADC $0585,X
	TAY
	LDA $020A,Y
	ORA #$03
	STA $020A,Y
	LDY $0585,X
	LDA #$91
	STA $0211,Y
	LDA $064F,X
	LSR A
	LDA #$9F
	BCS loc_04_B490
	LDA #$97
loc_04_B490:
	STA $0215,Y
	LDA $0657,X
	CMP #$7E
	BCC loc_04_B4A7
	LDA $064F,X
	LSR A
	LDA #$B9
	BCC loc_04_B4A4
	LDA #$BB
loc_04_B4A4:
	STA $0211,Y
loc_04_B4A7:
	LDA $0216,Y
	ORA #$03
	STA $0216,Y
	RTS
loc_04_B4B0:
	LDA $0647,X
	CMP #$07
	BEQ loc_04_B4C2
	LDA #$85
	STA $0211,Y
	LDA #$8B
	STA $0215,Y
	RTS
loc_04_B4C2:
	LDA #$71
	STA $0211,Y
	LDA #$BD
	STA $0215,Y
	LDA $0216,Y
	EOR #$40
	STA $0216,Y
	RTS
loc_04_B4D5:
	LDA #$B1
	STA $0211,Y
	LDA #$B5
	STA $0215,Y
	LDA $0212,Y
	EOR #$40
	STA $0212,Y
	STA $0216,Y
	RTS
	.byte $A9, $04, $D0, $02, $A9, $0C, $18, $75, $91, $95, $91, $A0, $21, $B5, $A3, $95
	.byte $9A, $98, $9D, $74, $07, $B5, $88, $9D, $06, $04, $A9, $20, $9D, $5F, $06, $FE
	.byte $70, $04, $60
dat_04_B50E:
	.byte $30, $30, $30, $30, $20, $B6, $D5, $B5, $7F, $29, $03, $D0, $08, $A9, $FF, $9D
	.byte $37, $06, $4C, $34, $B5, $AD, $5B, $05, $4A, $4A, $4A, $29, $01, $9D, $4F, $06
	.byte $20, $A7, $B5, $20, $29, $D3, $A5, $CE, $D0, $5C, $FE, $4B, $04, $B5, $7F, $29
	.byte $03
	JSR JumpTable_Dispatch
dat_04_B542:
	.word loc_04_B595
	.word loc_04_B54A
	.word loc_04_B582
	.word loc_04_B565
loc_04_B54A:
	LDA $9A,X
	SEC
	SBC $0774,X
	PHA
	LDA $0406,X
	SBC #$00
	STA $00
	PLA
	CMP $A3,X
	LDA $00
	SBC $88,X
	BCS loc_04_B587
	LDA #$F0
	BNE loc_04_B57D
loc_04_B565:
	LDA $A3,X
	CLC
	ADC #$01
	PHA
	LDA $88,X
	ADC #$00
	STA $00
	PLA
	CMP $9A,X
	LDA $00
	SBC $0406,X
	BCS loc_04_B587
	LDA #$10
loc_04_B57D:
	STA $D0,X
	JMP $DEA2
loc_04_B582:
	LDA $0508,X
	BNE loc_04_B5A6
loc_04_B587:
	INC $7F,X
	LDA $7F,X
	AND #$03
	TAY
	LDA dat_04_B50E,Y
	STA $0508,X
	RTS
loc_04_B595:
	LDA $0508,X
	BNE loc_04_B5A6
	JSR $DF19
	LDA $0F
	CLC
	ADC #$18
	CMP #$31
	BCS loc_04_B587
loc_04_B5A6:
	RTS
	.byte $B5, $91, $48, $B5, $76, $48, $BD, $37, $06, $8D, $1B, $7C, $BD, $5F, $06, $29
	.byte $40, $F0, $10, $1E, $37, $06, $B5, $91, $18, $69, $08, $95, $91, $B5, $76, $69
	.byte $00, $95, $76, $20, $E6, $D7, $68, $95, $76, $68, $95, $91, $20, $22, $D7, $A0
	.byte $00, $BD, $5F, $06, $29, $40, $F0, $01, $C8, $AD, $1B, $7C, $39, $83, $A8, $D0
	.byte $5F, $B5, $AC, $18, $79, $85, $A8, $85, $01, $BC, $85, $05, $A5, $01, $99, $13
	.byte $02, $99, $17, $02, $BD, $67, $06, $85, $00, $B5, $B5, $46, $00, $B0, $03, $99
	.byte $10, $02, $46, $00, $B0, $06, $18, $69, $10, $99, $14, $02, $B9, $02, $02, $49
	.byte $40, $99, $12, $02, $99, $16, $02, $BD, $4F, $06, $4A, $A9, $A1, $90, $02, $A9
	.byte $A9, $99, $11, $02, $A9, $A5, $90, $02, $A9, $AD, $99, $15, $02, $BD, $5F, $06
	.byte $10, $0E, $B9, $10, $02, $48, $B9, $14, $02, $99, $10, $02, $68, $99, $14, $02
	.byte $60, $85, $01, $8A, $48, $98, $48, $20, $2A, $DF, $84, $02, $A5, $0F, $10, $05
	.byte $49, $FF, $18, $69, $01, $85, $0C, $20, $19, $DF, $84, $03, $A5, $0F, $10, $05
	.byte $49, $FF, $18, $69, $01, $85, $0D, $A0, $00, $A5, $0D, $C5, $0C, $B0, $09, $C8
	.byte $48, $A5, $0C, $85, $0D, $68, $85, $0C, $A9, $00, $85, $0B, $85, $00, $A6, $01
	.byte $A5, $0B, $18, $65, $0C, $C5, $0D, $90, $04, $E5, $0D, $E6, $00, $85, $0B, $CA
	.byte $D0, $EE, $98, $F0, $0A, $A5, $00, $48, $A5, $01, $85, $00, $68, $85, $01, $A5
	.byte $00, $A4, $02, $F0, $07, $49, $FF, $18, $69, $01, $85, $00, $A5, $01, $A4, $03
	.byte $F0, $07, $49, $FF, $18, $69, $01, $85, $01, $68, $A8, $68, $AA, $60
loc_04_B6C5:
	LDY #$00
	LDA #$80
	BNE loc_04_B6CF
loc_04_B6CB:
	LDY #$00
sub_04_B6CD:
	LDA #$00
loc_04_B6CF:
	STA $08
	LDA $06CD,X
	BEQ loc_04_B6DB
	TYA
	JSR $DF3B
	TAY
loc_04_B6DB:
	STY $00
	JSR sub_00_D722
	LDY $0585,X
	LDA $0667,X
	LSR A
	BCS loc_04_B763
	LDA $0637,X
	STA $02
	LDA $B5,X
	SEC
	SBC $00
	ASL $02
	BCS loc_04_B6FA
	STA $0200,Y
loc_04_B6FA:
	ASL $02
	BCS loc_04_B701
	STA $0204,Y
loc_04_B701:
	LDA $AC,X
	STA $0203,Y
	CLC
	ADC #$08
	STA $0207,Y
	LDA $065F,X
	STA $00
	ORA $0460,X
	ASL $08
	BCC loc_04_B71A
	AND #$BF
loc_04_B71A:
	STA $0202,Y
	BCC loc_04_B721
	ORA #$40
loc_04_B721:
	STA $0206,Y
	LDA $064F,X
	LDX $03CA
	ASL A
	CLC
	ADC dat_04_A18C,X
	TAX
	LDA loc_04_A1B0,X
	BIT $00
	BVS loc_04_B743
	STA $0201,Y
	LDA dat_04_A1B1,X
	STA $0205,Y
	JMP loc_04_B74C
loc_04_B743:
	STA $0205,Y
	LDA dat_04_A1B1,X
	STA $0201,Y
loc_04_B74C:
	LDX $CD
	LDA $06CD,X
	BEQ loc_04_B763
	LDA $0202,Y
	ORA #$80
	STA $0202,Y
	LDA $0206,Y
	ORA #$80
	STA $0206,Y
loc_04_B763:
	RTS
	.byte $B5, $91, $9D, $03, $7C, $9D, $CC, $7B, $9D, $D1, $7B, $9D, $D6, $7B, $9D, $DB
	.byte $7B, $38, $E9, $2C, $9D, $F4, $7B, $18, $69, $58, $9D, $F9, $7B, $B5, $A3, $9D
	.byte $08, $7C, $9D, $E0, $7B, $9D, $E5, $7B, $9D, $EA, $7B, $9D, $EF, $7B, $38, $E9
	.byte $38, $9D, $FE, $7B, $B5, $88, $E9, $00, $9D, $06, $04, $60, $A0, $01, $B9, $91
	.byte $06, $F0, $04, $88, $10, $F8, $60, $A9, $00, $9D, $57, $06, $A9, $04, $9D, $06
	.byte $04, $A9, $01, $99, $91, $06, $20, $22, $D7, $B5, $B5, $85, $00, $B5, $AC, $85
	.byte $01, $98, $9D, $6A, $07, $4A, $6A, $4A, $4A, $AA, $A0, $1F, $A5, $00, $9D, $8C
	.byte $7B, $A5, $01, $9D, $4C, $7B, $E8, $88, $10, $F2, $A6, $CD, $A9, $00, $9D, $08
	.byte $05, $60
dat_04_B7E6:
	.byte $E0, $C0, $D0, $B0
dat_04_B7EA:
	.byte $50, $30, $40, $20
dat_04_B7EE:
	.byte $03, $0D, $08, $0D
dat_04_B7F2:
	.byte $0C, $0A, $0A, $08, $20, $FF, $B9, $A5, $CE, $D0, $71, $20, $29, $D3, $20, $AE
	.byte $D5, $20, $C7, $BB, $FE, $4B, $04, $F6, $7F, $B5, $7F, $4A, $4A, $4A, $29, $01
	.byte $9D, $4F, $06, $B5, $9A
	JSR JumpTable_Dispatch
dat_04_B81A:
	.word loc_04_B820
	.word loc_04_B86F
	.word loc_04_B93B
loc_04_B820:
	LDA $0508,X
	BNE loc_04_B86E
	LDA $077C,X
	AND #$03
	JSR $DF19
	LDA $0F
	PHP
	BPL loc_04_B834
	EOR #$FF
loc_04_B834:
	CMP #$40
	BCC loc_04_B840
	LDA $077C,X
	AND #$03
	JMP loc_04_B847
loc_04_B840:
	LSR A
	LSR A
	LSR A
	LSR A
	NOP
	NOP
	NOP
loc_04_B847:
	STA $076F,X
	TAY
	LDA dat_04_B7E6,Y
	STA $D0,X
	LDA dat_04_B7EA,Y
	PLP
	BPL loc_04_B85B
	EOR #$FF
	CLC
	ADC #$01
loc_04_B85B:
	STA $BE,X
	LDA #$28
	STA $0508,X
	INC $9A,X
	INC $066F,X
	LDA $066F,X
	CMP #$32
	BNE loc_04_B86E
loc_04_B86E:
	RTS
loc_04_B86F:
	LDA $0508,X
	BNE loc_04_B892
	LDA $077C,X
	AND #$3F
	ORA #$20
	STA $0508,X
	INC $9A,X
	LDA #$00
	STA $D0,X
	LDY #$08
	LDA $91,X
	CMP $7C03,X
	BCC loc_04_B88F
	LDY #$F8
loc_04_B88F:
	STY $BE,X
	RTS
loc_04_B892:
	LDA $91,X
	CMP $7BF4,X
	BCC loc_04_B8AD
	CMP $7BF9,X
	BCS loc_04_B8AD
	LDA $A3,X
	CMP $7BFE,X
	LDA $88,X
	SBC $0406,X
	BCC loc_04_B8AD
	JMP sub_04_BA61
loc_04_B8AD:
	INC a:$007F,X
	INC a:$007F,X
	LDA #$04
	STA $03
	LDA $7C03,X
	SEC
	SBC $91,X
	JSR sub_04_B91C
	CLC
	ADC $91,X
	STA $7BCC,X
	ADC $00
	STA $7BD1,X
	ADC $00
	STA $7BD6,X
	ADC $00
	STA $7BDB,X
	LDA #$05
	STA $03
	LDA $7C08,X
	SEC
	SBC $A3,X
	JSR sub_04_B91C
	CLC
	ADC $A3,X
	STA $7BE0,X
	ADC $00
	STA $7BE5,X
	ADC $00
	STA $7BEA,X
	ADC $00
	STA $7BEF,X
	LDA $0585,X
	CLC
	ADC #$08
	LDY $D0,X
	TAX
	CPY #$D0
	BCS loc_04_B907
	INX
	INX
	INX
loc_04_B907:
	LDY #$03
	LDA $15
	LSR A
	LSR A
loc_04_B90D:
	BCC loc_04_B912
	INC $0200,X
loc_04_B912:
	INX
	INX
	INX
	INX
	DEY
	BPL loc_04_B90D
	LDX $CD
	RTS
sub_04_B91C:
	PHP
	BPL loc_04_B924
	EOR #$FF
	CLC
	ADC #$01
loc_04_B924:
	LDY #$FF
loc_04_B926:
	SBC $03
	INY
	BCS loc_04_B926
	TYA
	PLP
	BPL loc_04_B934
	EOR #$FF
	CLC
	ADC #$01
loc_04_B934:
	STA $00
	RTS
dat_04_B937:
	.byte $1F, $0F
dat_04_B939:
	.byte $10, $20
loc_04_B93B:
	JSR $DF19
	LDA $0F
	ADC #$60
	CMP #$C0
	LDY #$00
	BCS loc_04_B95B
	INC $7F,X
	LDA $0508,X
	BNE loc_04_B95A
	LDA #$00
	STA $0508,X
	STA $9A,X
	STA $0774,X
	RTS
loc_04_B95A:
	INY
loc_04_B95B:
	STY $0F
	JSR sub_04_BA61
	INC $D0,X
	INC $D0,X
	INC $D0,X
	LDA $0774,X
	BEQ loc_04_B988
	LDA $7C08,X
	STA $00
	LDY #$03
loc_04_B972:
	LDA $7BE0,X
	CMP $00
	BCS loc_04_B97E
	ADC #$02
	STA $7BE0,X
loc_04_B97E:
	INX
	INX
	INX
	INX
	INX
	DEY
	BPL loc_04_B972
	LDX $CD
loc_04_B988:
	LDA $A3,X
	CMP $7C08,X
	BCC loc_04_B9FE
	LDA #$01
	STA $0774,X
	LDA $D0,X
	PHA
	JSR $C51B
	PLA
	CMP #$28
	BCC loc_04_B9A8
	LDA #$E8
	STA $D0,X
	LDA #$00
	STA $044B,X
loc_04_B9A8:
	LDA #$03
	LDY $0F
	BEQ loc_04_B9B0
	LDA #$00
loc_04_B9B0:
	STA $076F,X
	LDA $044B,X
	AND dat_04_B937,Y
	BNE loc_04_B9CF
	LDA dat_04_B939,Y
	PHA
	LDA $7C03,X
	CMP $91,X
	BCS loc_04_B9CC
	PLA
	EOR #$FF
	ADC #$01
	PHA
loc_04_B9CC:
	PLA
	STA $BE,X
loc_04_B9CF:
	LDA $077C,X
	AND #$D5
	BNE loc_04_B9DA
	LDA #$00
	STA $BE,X
loc_04_B9DA:
	LDA $91,X
	LDY $065F,X
	BNE loc_04_B9E8
	CMP $7BF4,X
	BCC loc_04_B9ED
	BCS loc_04_B9FE
loc_04_B9E8:
	CMP $7BF9,X
	BCC loc_04_B9FE
loc_04_B9ED:
	LDY $0F
	LDA dat_04_B939,Y
	BCC loc_04_B9F9
	EOR #$FF
	CLC
	ADC #$01
loc_04_B9F9:
	STA $BE,X
	JSR sub_04_BA61
loc_04_B9FE:
	RTS
	.byte $20, $CB, $B6, $18, $98, $69, $14, $85, $0D, $A9, $03, $85, $0F, $A5, $0F, $0A
	.byte $0A, $65, $0F, $65, $CD, $A8, $B9, $E0, $7B, $38, $ED, $36, $05, $18, $69, $04
	.byte $85, $00, $B9, $CC, $7B, $38, $E5, $FD, $18, $69, $04, $85, $01, $20, $D8, $BB
	.byte $B0, $29, $A5, $0D, $A8, $38, $E9, $04, $85, $0D, $A5, $00, $99, $00, $02, $A5
	.byte $01, $99, $03, $02, $A9, $9B, $99, $01, $02, $BD, $6F, $06, $C9, $2F, $A9, $03
	.byte $90, $06, $AD, $5B, $05, $4A, $29, $03, $99, $02, $02, $C6, $0F, $10, $AE, $A6
	.byte $CD, $60
sub_04_BA61:
	JSR $DEA2
	STA $00
	JSR $DEBD
	STA $01
	LDY $076F,X
	LDA $BE,X
	BMI loc_04_BAC8
	LDA $7BCC,X
	CLC
	ADC dat_04_B7F2,Y
	CMP $91,X
	BCS loc_04_BAC5
	LDA $7BCC,X
	CLC
	ADC $01
	STA $7BCC,X
	LDA $7BD1,X
	CLC
	ADC dat_04_B7F2,Y
	CMP $7BCC,X
	BCS loc_04_BAC5
	LDA $7BD1,X
	CLC
	ADC $01
	STA $7BD1,X
	LDA $7BD6,X
	CLC
	ADC dat_04_B7F2,Y
	CMP $7BD1,X
	BCS loc_04_BAC5
	LDA $7BD6,X
	CLC
	ADC $01
	STA $7BD6,X
	LDA $7BDB,X
	CLC
	ADC dat_04_B7F2,Y
	CMP $7BD6,X
	BCS loc_04_BAC5
	LDA $7BDB,X
	CLC
	ADC $01
	STA $7BDB,X
loc_04_BAC5:
	JMP loc_04_BB1B
loc_04_BAC8:
	LDA $7BCC,X
	SEC
	SBC dat_04_B7F2,Y
	CMP $91,X
	BCC loc_04_BB1B
	LDA $7BCC,X
	CLC
	ADC $01
	STA $7BCC,X
	LDA $7BD1,X
	SEC
	SBC dat_04_B7F2,Y
	CMP $7BCC,X
	BCC loc_04_BB1B
	LDA $7BD1,X
	CLC
	ADC $01
	STA $7BD1,X
	LDA $7BD6,X
	SEC
	SBC dat_04_B7F2,Y
	CMP $7BD1,X
	BCC loc_04_BB1B
	LDA $7BD6,X
	CLC
	ADC $01
	STA $7BD6,X
	LDA $7BDB,X
	SEC
	SBC dat_04_B7F2,Y
	CMP $7BD6,X
	BCC loc_04_BB1B
	LDA $7BDB,X
	CLC
	ADC $01
	STA $7BDB,X
loc_04_BB1B:
	LDA $D0,X
	BMI loc_04_BB73
	LDA $7BE0,X
	CLC
	ADC dat_04_B7EE,Y
	CMP $A3,X
	BCS loc_04_BB72
	LDA $7BE0,X
	CLC
	ADC $00
	STA $7BE0,X
	LDA $7BE5,X
	CLC
	ADC dat_04_B7EE,Y
	CMP $7BE0,X
	BCS loc_04_BB72
	LDA $7BE5,X
	CLC
	ADC $00
	STA $7BE5,X
	LDA $7BEA,X
	CLC
	ADC dat_04_B7EE,Y
	CMP $7BE5,X
	BCS loc_04_BB72
	LDA $7BEA,X
	CLC
	ADC $00
	STA $7BEA,X
	LDA $7BEF,X
	CLC
	ADC dat_04_B7EE,Y
	CMP $7BEA,X
	BCS loc_04_BB72
	LDA $7BEF,X
	CLC
	ADC $00
	STA $7BEF,X
loc_04_BB72:
	RTS
loc_04_BB73:
	LDA $7BE0,X
	SEC
	SBC dat_04_B7EE,Y
	CMP $A3,X
	BCC loc_04_BBC6
	LDA $7BE0,X
	CLC
	ADC $00
	STA $7BE0,X
	LDA $7BE5,X
	SEC
	SBC dat_04_B7EE,Y
	CMP $7BE0,X
	BCC loc_04_BBC6
	LDA $7BE5,X
	CLC
	ADC $00
	STA $7BE5,X
	LDA $7BEA,X
	SEC
	SBC dat_04_B7EE,Y
	CMP $7BE5,X
	BCC loc_04_BBC6
	LDA $7BEA,X
	CLC
	ADC $00
	STA $7BEA,X
	LDA $7BEF,X
	SEC
	SBC dat_04_B7EE,Y
	CMP $7BEA,X
	BCC loc_04_BBC6
	LDA $7BEF,X
	CLC
	ADC $00
	STA $7BEF,X
loc_04_BBC6:
	RTS
	.byte $BD, $5F, $06, $29, $BF, $B4, $BE, $F0, $07, $30, $02, $09, $40, $9D, $5F, $06
	.byte $60, $BD, $67, $06, $D0, $1B, $B5, $B5, $C9, $C8, $B0, $15, $A0, $40, $B5, $AC
	.byte $30, $02, $A0, $C0, $C4, $01, $5D, $37, $06, $30, $04, $90, $04, $B0, $04, $90
	.byte $02, $38, $60, $18, $60, $20, $6E, $BC, $4C, $4B, $AF, $BD, $47, $06, $C9, $02
	.byte $D0, $0D, $BD, $57, $06, $38, $E9, $8A
	JSR JumpTable_Dispatch
dat_04_BC12:
	.word loc_04_B088
	.word loc_04_AF74
	.byte $AD, $EF, $00, $9D, $5F, $06, $A5, $15, $29, $01, $D0, $08, $BD, $4F, $06, $49
	.byte $01, $9D, $4F, $06, $4C, $CB, $B6
sub_04_BC2D:
	JSR $DA26
	BCC loc_04_BC44
	LDA $B4
	CLC
	ADC #$18
	CMP $B5,X
	BCS loc_04_BC44
	LDA $CF
	BMI loc_04_BC42
	JSR sub_04_BC46
loc_04_BC42:
	SEC
	RTS
loc_04_BC44:
	CLC
	RTS
sub_04_BC46:
	LDA $A3,X
	SEC
	SBC #$1C
	STA $A2
	LDA $88,X
	SBC #$00
	STA $87
	LDY #$00
	STY $D8
	LDA $AB
	CMP #$10
	BCC loc_04_BC6D
	LDA $0746
	BPL loc_04_BC63
	DEY
loc_04_BC63:
	CLC
	ADC $90
	STA $90
	TYA
	ADC $75
	STA $75
loc_04_BC6D:
	RTS
	.byte $A9, $86, $8D, $1D, $07, $60, $20, $B6, $D5, $20, $F1, $D1, $20, $19, $DF, $B9
	.byte $A0, $A3, $9D, $5F, $06, $B5, $D9, $29, $04, $F0, $03, $20, $1B, $C5, $B5, $D9
	.byte $29, $08, $F0, $04, $A9, $00, $95, $D0, $20, $9F, $BC, $20, $B5, $D7, $4C, $DC
	.byte $D2, $B5, $7F
	JSR JumpTable_Dispatch
dat_04_BCA4:
	.word loc_04_BCAA
	.word loc_04_BCC5
	.word loc_04_BCC5
loc_04_BCAA:
	INC $9A,X
	LDA $9A,X
	AND #$08
	LSR A
	LSR A
	LSR A
	STA $064F,X
	LDA $9A,X
	CMP #$30
	BCC loc_04_BCC2
	INC $7F,X
	LDA #$00
	STA $9A,X
loc_04_BCC2:
	RTS
	.byte $E0, $C0
loc_04_BCC5:
	LDA $D9,X
	AND #$04
	BEQ loc_04_BCED
	LDA #$00
	STA $064F,X
	INC $9A,X
	LDA $9A,X
	CMP #$20
	BCC loc_04_BCED
	LDA $7F,X
	TAY
	LDA loc_04_BCC2,Y
	STA $D0,X
	INC $064F,X
	LDA #$00
	STA $9A,X
	CPY #$01
	BNE loc_04_BCED
	INC $7F,X
loc_04_BCED:
	RTS
sub_04_BCEE:
	LDA a:$00D9,X
	BPL loc_04_BD0E
	LDA $799C
	CMP #$04
	BNE loc_04_BD0E
	LDY #$00
	LDA $0779
	CMP #$FF
	BNE loc_04_BD04
	DEY
loc_04_BD04:
	CLC
	ADC $A3,X
	STA $A3,X
	TYA
	ADC $88,X
	STA $88,X
loc_04_BD0E:
	RTS
	.byte $20, $90, $BD, $A5, $CE, $D0, $F8, $A5, $15, $29, $08, $4A, $4A, $4A, $9D, $4F
	.byte $06, $B5, $7F
	JSR JumpTable_Dispatch
dat_04_BD25:
	.word loc_04_BD2D
	.word loc_04_BD45
	.word loc_04_BD60
	.byte $FB, $D5
loc_04_BD2D:
	JSR sub_04_BD7C
	JSR $D1F1
	LDA a:$00D9,X
	AND #$04
	BEQ loc_04_BD44
	JSR $C51B
	INC $7F,X
	LDA #$02
	STA $04F3
loc_04_BD44:
	RTS
loc_04_BD45:
	JSR sub_04_BD7C
	LDA $0508,X
	BNE loc_04_BD5F
	INC $066F,X
	LDA #$0A
	STA $0508,X
	LDA $066F,X
	CMP #$02
	BNE loc_04_BD5F
	INC a:$007F,X
loc_04_BD5F:
	RTS
loc_04_BD60:
	JSR sub_04_BD7C
	LDA $0508,X
	BNE loc_04_BD5F
	DEC $066F,X
	LDA #$0A
	STA $0508,X
	LDA $066F,X
	BPL loc_04_BD5F
	INC $066F,X
	INC a:$007F,X
	RTS
sub_04_BD7C:
	LDA $066F,X
	STA $09
loc_04_BD81:
	JSR $D329
	LDA $B5,X
	SEC
	SBC #$10
	STA $B5,X
	DEC $09
	BPL loc_04_BD81
	RTS
	.byte $20, $B5, $D7, $BD, $6F, $06, $F0, $1B, $85, $09, $B5, $B5, $38, $E9, $10, $95
	.byte $B5, $85, $00, $98, $18, $69, $08, $A8, $A6, $05, $20, $4E, $D8, $A6, $CD, $C6
	.byte $09, $D0, $E7, $A6, $CD, $60, $BD, $47, $06, $C9, $02, $F0, $25, $BD, $6A, $07
	.byte $D0, $23, $BD, $5F, $06, $29, $7F, $9D, $5F, $06, $20, $F1, $D1, $BD, $D9, $00
	.byte $29, $04, $F0, $1C, $20, $1B, $C5, $20, $4B, $AF, $FE, $6A, $07, $A9, $02, $9D
	.byte $47, $06, $4C, $88, $B0, $BD, $5F, $06, $09, $80, $9D, $5F, $06, $20, $F1, $D1
	.byte $4C, $C5, $B6, $A9, $F8, $8D, $1D, $07, $60, $BD, $86, $06, $D0, $08, $20, $0B
	.byte $BE, $A9, $80, $9D, $86, $06, $4C, $74, $AF, $E0, $20, $BD, $5F, $06, $0A, $2A
	.byte $2A, $29, $01, $A8, $B9, $09, $BE, $85, $00, $20, $30, $C4, $B5, $A3, $99, $AD
	.byte $05, $B5, $88, $99, $50, $04, $B5, $91, $18, $69, $04, $99, $B5, $05, $A9, $05
	.byte $99, $43, $04, $A5, $00, $99, $C5, $05, $A9, $00, $99, $BD, $05, $60
	.res 450, $FF
