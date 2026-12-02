; Bank 25 ($19), mapped at $C000-$DFFF
; ROM file offset $32010

.segment "PRG25"

PPUStrings:
	.word $0301
	.word PPUString_01
	.word PPUString_02
	.word PPUString_03
	.word PPUString_04
	.word PPUString_05
	.word PPUString_06
	.word PPUString_07
	.word PPUString_08
	.word PPUString_09
	.word PPUString_0A
	.word PPUString_0B
	.word PPUString_0C
	.word PPUString_0D
	.word PPUString_0E
	.word PPUString_0F
	.word PPUString_10
	.word PPUString_11
	.word PPUString_12
	.word PPUString_13
	.word PPUString_14
	.word PPUString_15
	.word PPUString_16
	.word PPUString_17
	.word PPUString_18
	.word PPUString_19
	.word PPUString_1A
	.word PPUString_1B
	.word PPUString_1C
	.word PPUString_1D
	.word PPUString_1E
	.word PPUString_1F
	.word PPUString_20
	.word PPUString_21
	.word PPUString_22
	.word PPUString_23
	.word PPUString_24
	.word PPUString_25
	.word PPUString_26
	.word PPUString_27
	.word PPUString_28
	.word PPUString_29
	.word PPUString_2A
	.word PPUString_2B
	.word PPUString_2C
	.word PPUString_2D
	.word PPUString_2E
	.word PPUString_2F
	.word PPUString_30
	.word PPUString_31
	.word PPUString_32
	.word PPUString_33
	.word PPUString_34
	.word PPUString_35
	.word PPUString_36
	.word PPUString_37
	.word PPUString_38
	.word PPUString_39
	.word PPUString_3A
	.word PPUString_3B
	.word PPUString_3C
	.word PPUString_3D
	.word PPUString_3E
	.word PPUString_3F
	.word PPUString_40
	.word PPUString_41
	.word PPUString_42
	.word PPUString_43
	.word PPUString_44
	.word PPUString_45
	.word PPUString_46
	.word PPUString_47
	.word PPUString_48
	.word PPUString_49
	.word PPUString_4A
	.word PPUString_4B
	.word PPUString_4C
	.word PPUString_4D
	.word PPUString_4E
	.word PPUString_4F
	.word PPUString_50
	.word PPUString_51
	.word PPUString_52
	.word PPUString_53
	.word PPUString_54
	.word PPUString_55
	.word PPUString_56
	.word $0301
	.word PPUString_58
	.word PPUString_59
	.word PPUString_5A
	.word PPUString_5B
	.word PPUString_5C
	.word PPUString_5D
	.word PPUString_5E
	.word PPUString_5F
	.word PPUString_60
	.word PPUString_61
	.word PPUString_62
PPUString_01:
	.byte $3F, $00, $20, $0F, $0F, $30, $16, $0F, $0F, $0F, $0F, $0F, $0F, $0F, $0F, $0F
	.byte $0F, $0F, $0F, $0F, $16, $36, $0F, $0F, $2A, $36, $0F, $0F, $27, $30, $0F, $0F
	.byte $2A, $30, $0F
PPUString_23:
	.byte $2B, $00, $20, $E6, $E6, $E7, $E7, $E6, $E6, $E7, $E7, $E6, $E6, $E7, $E7, $E6
	.byte $E6, $E7, $E7, $E6, $E6, $E7, $E7, $E6, $E6, $E7, $E7, $E6, $E6, $E7, $E7, $E6
	.byte $E6, $E7, $E7, $2B, $20, $60, $F6, $2B, $40, $60, $F6, $2B, $60, $60, $F6, $2B
	.byte $80, $60, $F6, $2B, $C0, $40, $AA, $00
PPUString_08:
	.byte $20, $00, $60, $FC, $00
PPUString_09:
	.byte $00
PPUString_0A:
	.byte $20, $20, $4B, $FC, $20, $2B, $15, $30, $31, $32, $33, $34, $35, $36, $37, $38
	.byte $39, $FC, $FC, $FC, $FC, $FC, $FC, $FC, $FC, $FC, $FC, $FC, $00
PPUString_0B:
	.byte $20, $40, $4B, $FC, $20, $4B, $15, $40, $41, $42, $43, $44, $45, $46, $47, $48
	.byte $49, $4A, $FC, $FC, $FC, $FC, $FC, $FC, $FC, $FC, $FC, $FC, $00
PPUString_0C:
	.byte $20, $60, $16, $FC, $FC, $FC, $FC, $FC, $FC, $FC, $FC, $FC, $FC, $FC, $50, $51
	.byte $52, $53, $54, $55, $56, $57, $58, $59, $5A, $20, $76, $4A, $FC, $00
PPUString_0D:
	.byte $20, $80, $16, $FC, $FC, $FC, $FC, $FC, $FC, $FC, $FC, $FC, $FC, $FC, $60, $61
	.byte $62, $63, $64, $65, $66, $67, $68, $69, $6A, $20, $96, $4A, $FC, $00
PPUString_0E:
	.byte $20, $A0, $20, $FC, $FC, $FC, $FC, $FC, $70, $71, $72, $73, $74, $75, $76, $77
	.byte $78, $FC, $FC, $FC, $FC, $7D, $7E, $7F, $C0, $C1, $FC, $C3, $C4, $FC, $FC, $FC
	.byte $FC, $FC, $FC, $00
PPUString_0F:
	.byte $20, $C0, $20, $FC, $FC, $FC, $FC, $FC, $80, $81, $82, $83, $84, $85, $86, $87
	.byte $88, $89, $8A, $8B, $FC, $8D, $8E, $8F, $D0, $D1, $D2, $D3, $D4, $D5, $FC, $FC
	.byte $FC, $FC, $FC, $00
PPUString_10:
	.byte $20, $E0, $20, $FC, $FC, $FC, $FC, $FC, $90, $91, $92, $93, $94, $95, $96, $97
	.byte $98, $99, $9A, $9B, $9C, $9D, $9E, $9F, $E0, $E1, $E2, $E3, $E4, $E5, $FC, $FC
	.byte $FC, $FC, $FC, $00
PPUString_11:
	.byte $21, $00, $20, $FC, $FC, $FC, $FC, $FC, $A0, $A1, $A2, $A3, $A4, $A5, $A6, $A7
	.byte $A8, $A9, $AA, $AB, $AC, $AD, $AE, $AF, $F0, $F1, $F2, $F3, $F4, $F5, $FC, $FC
	.byte $FC, $FC, $FC, $00
PPUString_12:
	.byte $21, $20, $20, $FC, $FC, $FC, $FC, $FC, $FC, $B1, $B2, $B3, $B4, $B5, $B6, $B7
	.byte $B8, $B9, $BA, $BB, $BC, $BD, $BE, $BF, $C6, $C7, $C8, $D6, $D7, $D8, $E8, $FC
	.byte $FC, $FC, $FC, $00
PPUString_13:
	.byte $21, $40, $4E, $FC, $21, $4E, $12, $C9, $CA, $CB, $CC, $FC, $70, $71, $72, $2B
	.byte $2C, $2D, $2E, $FC, $FC, $FC, $FC, $FC, $FC, $00
PPUString_14:
	.byte $21, $60, $4E, $FC, $21, $6E, $12, $D9, $DA, $DB, $DC, $DD, $80, $81, $82, $3B
	.byte $3C, $3D, $3E, $3F, $FC, $FC, $FC, $FC, $FC, $00
PPUString_15:
	.byte $21, $80, $4E, $FC, $21, $8E, $12, $E9, $EA, $EB, $EC, $ED, $90, $91, $2A, $4B
	.byte $4C, $4D, $4E, $4F, $FC, $FC, $FC, $FC, $FC, $00
PPUString_16:
	.byte $21, $A0, $20, $FC, $FC, $FC, $FC, $FC, $FC, $FC, $FC, $FC, $FC, $FC, $FC, $FC
	.byte $FC, $F9, $FA, $FB, $B0, $C2, $A0, $A1, $3A, $5B, $5C, $5D, $5E, $5F, $FC, $FC
	.byte $FC, $FC, $FC, $00
PPUString_17:
	.byte $21, $C0, $20, $FC, $FC, $FC, $FC, $FC, $FC, $FC, $FC, $FC, $FC, $FC, $FC, $FC
	.byte $FC, $79, $7A, $7B, $7C, $DE, $DF, $B1, $B2, $6B, $6C, $6D, $6E, $6F, $FC, $FC
	.byte $FC, $FC, $FC, $00
PPUString_18:
	.byte $21, $E0, $20
	.res 16, $FC
	.byte $EE, $EF, $FC, $FC, $FC, $FC, $FC, $FC, $FC, $FC, $FC, $FC, $FC, $FC, $FC, $FC
	.byte $00
PPUString_19:
	.byte $22, $00, $20, $FC, $12, $14, $0F, $04, $11, $FC, $0C, $00, $11, $08, $0E, $FC
	.byte $01, $11, $0E, $12, $FC, $1D, $FC, $CD, $1B, $23, $22, $22, $FC, $24, $25, $26
	.byte $27, $28, $29, $00
PPUString_1A:
	.byte $22, $20, $20, $FC, $12, $0C, $1D, $0C, $08, $17, $FC, $01, $18, $FC, $12, $0E
	.byte $14, $13, $07, $01, $08, $11, $03, $FC, $1C, $1A, $1B, $1E, $FC, $11, $04, $15
	.byte $FC, $1C, $01, $00
PPUString_1B:
	.byte $22, $40, $60, $FC, $00
PPUString_1C:
	.byte $22, $60, $20, $FC, $FC, $FC, $FC, $FC, $FC, $FC, $FC, $FC, $FC, $0F, $11, $04
	.byte $12, $12, $FC, $12, $13, $00, $11, $13, $FC, $FC, $FC, $FC, $FC, $FC, $FC, $FC
	.byte $FC, $FC, $FC, $00, $00
PPUString_1D:
	.byte $22, $80, $60, $FC, $22, $A0, $60, $FC, $00
PPUString_1E:
	.byte $22, $C0, $60, $FC, $00
PPUString_1F:
	.byte $22, $E0, $60, $FC, $00
PPUString_20:
	.byte $23, $C0, $20
	.res 16, $55
	.byte $AA, $55, $55, $F5, $75, $55, $55, $A9, $A8, $A6, $A5, $ED, $77, $55, $55, $55
	.byte $00
PPUString_21:
	.byte $23, $E0, $20
	.res 24, $00
	.byte $0A, $0A, $0A, $0A, $0A, $0A, $0A, $0A, $00
PPUString_22:
	.byte $3F, $00, $50, $0F, $00
PPUString_02:
	.byte $3F, $00, $10, $0F, $0F, $30, $16, $0F, $0F, $0F, $0F, $0F, $0F, $0F, $0F, $0F
	.byte $0F, $0F, $0F, $00
PPUString_03:
	.byte $3F, $00, $20, $07, $0F, $00, $06, $07, $0F, $01, $02, $07, $0F, $0A, $0A, $07
	.byte $0F, $07, $02, $07, $0F, $06, $0F, $07, $0F, $06, $0F, $07, $0F, $06, $0F, $0F
	.byte $0F, $0F, $0F, $00
PPUString_04:
	.byte $3F, $00, $20, $17, $0F, $10, $16, $17, $0F, $11, $02, $17, $0F, $1A, $1A, $17
	.byte $0F, $17, $02, $17, $0F, $16, $0F, $17, $0A, $16, $0F, $17, $0F, $16, $0F, $0F
	.byte $0F, $0F, $0F, $00
PPUString_05:
	.byte $3F, $00, $20, $27, $0F, $20, $16, $27, $0F, $21, $02, $27, $0F, $2A, $1A, $27
	.byte $0F, $27, $02, $27, $06, $26, $0F, $27, $1A, $26, $0F, $27, $06, $26, $0F, $0F
	.byte $0F, $0F, $0F, $00
PPUString_06:
	.byte $3F, $00, $20, $37, $0F, $30, $16, $37, $0F, $21, $02, $37, $0F, $2A, $1A, $37
	.byte $0F, $27, $02, $37, $16, $36, $0F, $37, $2A, $36, $0F, $37, $16, $36, $0F, $0F
	.byte $0F, $0F, $0F, $00
PPUString_07:
	.byte $22, $60, $20, $FC, $FC, $FC, $FC, $FC, $FC, $FC, $00, $2F, $01, $2F, $12, $13
	.byte $00, $11, $13, $FC, $13, $0E, $FC, $02, $0B, $04, $00, $11, $FC, $FC, $FC, $FC
	.byte $FC, $FC, $FC, $00
PPUString_24:
	.byte $22, $E0, $20, $08, $09, $08, $09, $08, $09, $08, $09, $08, $09, $08, $09, $08
	.byte $09, $08, $09, $08, $09, $08, $09, $08, $09, $08, $09, $08, $09, $08, $09, $08
	.byte $09, $08, $09, $23, $00, $20, $08, $09, $08, $09, $08, $09, $08, $09, $08, $09
	.byte $08, $09, $08, $09, $08, $09, $08, $09, $08, $09, $08, $09, $08, $09, $08, $09
	.byte $08, $09, $08, $09, $08, $09, $23, $20, $20, $08, $09, $08, $09, $08, $09, $08
	.byte $09, $08, $09, $08, $09, $08, $09, $08, $09, $08, $09, $08, $09, $08, $09, $08
	.byte $09, $08, $09, $08, $09, $08, $09, $08, $09, $23, $40, $20, $08, $09, $08, $09
	.byte $08, $09, $08, $09, $08, $09, $08, $09, $08, $09, $08, $09, $08, $09, $08, $09
	.byte $08, $09, $08, $09, $08, $09, $08, $09, $08, $09, $08, $09, $23, $60, $20, $08
	.byte $09, $08, $09, $08, $09, $08, $09, $08, $09, $08, $09, $08, $09, $08, $09, $08
	.byte $09, $08, $09, $08, $09, $08, $09, $08, $09, $08, $09, $08, $09, $08, $09, $23
	.byte $80, $20, $08, $09, $08, $09, $08, $09, $08, $09, $08, $09, $08, $09, $08, $09
	.byte $08, $09, $08, $09, $08, $09, $08, $09, $08, $09, $08, $09, $08, $09, $08, $09
	.byte $08, $09, $23, $A0, $20, $08, $09, $08, $09, $08, $09, $08, $09, $08, $09, $08
	.byte $09, $08, $09, $08, $09, $08, $09, $08, $09, $08, $09, $08, $09, $08, $09, $08
	.byte $09, $08, $09, $08, $09, $28, $00, $20, $08, $09, $08, $09, $08, $09, $08, $09
	.byte $08, $09, $08, $09, $08, $09, $08, $09, $08, $09, $08, $09, $08, $09, $08, $09
	.byte $08, $09, $08, $09, $08, $09, $08, $09, $28, $20, $20, $18, $19, $18, $19, $18
	.byte $19, $18, $19, $18, $19, $18, $19, $18, $19, $18, $19, $18, $19, $18, $19, $18
	.byte $19, $18, $19, $18, $19, $18, $19, $18, $19, $18, $19, $28, $40, $20, $28, $29
	.byte $28, $29, $28, $29, $28, $29, $28, $29, $28, $29, $28, $29, $28, $29, $28, $29
	.byte $28, $29, $28, $29, $28, $29, $28, $29, $28, $29, $28, $29, $28, $29, $23, $C0
	.byte $60, $00, $23, $E0, $50, $00, $23, $F0, $50, $00, $2B, $C0, $48, $A0, $2B, $C8
	.byte $48, $AA, $2B, $D0, $50, $AA, $2B, $E0, $50, $AA, $3F, $00, $20
	.res 32, $0F
	.byte $00
PPUString_25:
	.byte $3F, $00, $20, $0F, $0F, $30, $16
	.res 28, $0F
	.byte $00
PPUString_26:
	.byte $3F, $00, $20, $0F, $0F, $30, $16, $0F, $0F, $0F, $00, $0F, $0F, $00, $0F, $0F
	.byte $0F, $00, $00, $0F, $0F, $0F, $00, $0F, $00, $0F, $0F, $0F, $00, $0F, $0F, $0F
	.byte $00, $0F, $0F, $00
PPUString_27:
	.byte $3F, $00, $20, $0F, $0F, $30, $16, $0F, $0F, $00, $10, $0F, $00, $10, $00, $0F
	.byte $00, $10, $10, $0F, $00, $00, $10, $0F, $10, $00, $00, $0F, $10, $00, $00, $0F
	.byte $10, $00, $00, $00
PPUString_28:
	.byte $3F, $00, $20, $0F, $0F, $30, $16, $0F, $00, $10, $30, $0F, $10, $30, $10, $0F
	.byte $10, $30, $30, $0F, $10, $10, $30, $0F, $30, $10, $10, $0F, $30, $10, $10, $0F
	.byte $30, $10, $10, $00
PPUString_29:
	.byte $3F, $00, $20, $0F, $0F, $30, $16, $0F, $27, $2A, $36, $0F, $3C, $30, $37, $0F
	.byte $21, $2A, $36, $0F, $10, $36, $0F, $0F, $25, $36, $0F, $0F, $29, $36, $0F, $0F
	.byte $29, $36, $0F, $00
PPUString_2A:
	.byte $20, $00, $20, $B7, $B8, $B7, $B8, $B7, $B8, $B7, $B8, $B7, $B8, $B7, $B8, $B7
	.byte $B8, $B7, $B8, $B7, $B8, $B7, $B8, $B7, $B8, $B7, $B8, $B7, $B8, $B7, $B8, $B7
	.byte $B8, $B7, $B8, $00
PPUString_2B:
	.byte $20, $20, $20, $B9, $BA, $B9, $BA, $B9, $BA, $B9, $BA, $B9, $BA, $B9, $BA, $B9
	.byte $BA, $B9, $BA, $B9, $BA, $B9, $BA, $B9, $BA, $B9, $BA, $B9, $BA, $B9, $BA, $B9
	.byte $BA, $B9, $BA, $00
PPUString_2C:
	.byte $20, $40, $20, $B7, $B8, $FD, $FD, $FD, $FD, $FD, $00, $01, $02, $03, $04, $FD
	.byte $FD, $FD, $FD, $FD, $FD, $FD, $FD, $05, $06, $07, $08, $09, $FD, $FD, $FD, $FD
	.byte $FD, $B7, $B8, $00
PPUString_2D:
	.byte $20, $60, $20, $B9, $BA, $FD, $0A, $0B, $0C, $0D, $0E, $0F, $10, $11, $12, $13
	.byte $FD, $FD, $FD, $FD, $FD, $FD, $14, $15, $16, $17, $18, $19, $1A, $1B, $1C, $1D
	.byte $FD, $B9, $BA, $00
PPUString_2E:
	.byte $20, $80, $20, $B7, $B8, $1E, $1F, $20, $21, $22, $23, $24, $25, $26, $27, $28
	.byte $29, $FD, $FD, $FD, $FD, $2A, $2B, $2C, $2D, $2E, $2F, $30, $31, $32, $33, $34
	.byte $35, $B7, $B8, $00
PPUString_2F:
	.byte $20, $A0, $20, $B9, $BA, $36, $37, $38, $39, $3A, $3B, $FB, $FB, $FB, $3C, $3D
	.byte $3E, $3F, $40, $43, $44, $45, $46, $47, $FB, $FB, $FB, $48, $49, $4A, $4B, $4C
	.byte $4D, $B9, $BA, $00
PPUString_30:
	.byte $20, $C0, $20, $B7, $B8, $4E, $4F, $50, $51, $52
	.res 18, $FB
	.byte $53, $54, $55, $56, $57, $B7, $B8, $00
PPUString_31:
	.byte $20, $E0, $20, $B9, $BA, $58, $59, $5A, $5B, $5C
	.res 18, $FB
	.byte $5C, $5D, $5E, $5F, $60, $B9, $BA, $00
PPUString_32:
	.byte $21, $00, $20, $B7, $B8, $61, $62, $63, $FB, $5C
	.res 18, $FB
	.byte $5C, $FB, $8C, $8D, $8E, $B7, $B8, $00
PPUString_33:
	.byte $21, $20, $20, $B9, $BA, $64, $65, $66, $FB, $5C
	.res 18, $FB
	.byte $5C, $FB, $8F, $90, $91, $B9, $BA, $00
PPUString_34:
	.byte $21, $40, $20, $B7, $B8, $67, $68, $69, $FB, $5C, $FB, $FB, $E9, $E5, $DE, $DA
	.byte $EC, $DE, $FB, $EC, $DE, $E5, $DE, $DC, $ED, $FB, $FB, $FB, $5C, $FB, $92, $93
	.byte $94, $B7, $B8, $00
PPUString_35:
	.byte $21, $60, $20, $B9, $BA, $FD, $6A, $6B, $FB, $5C
	.res 18, $FB
	.byte $5C, $FB, $95, $96, $FD, $B9, $BA, $00
PPUString_36:
	.byte $21, $80, $20, $B7, $B8, $FD, $6C, $6D, $6E, $5C, $FB, $FB, $FB, $FB, $FB, $E9
	.byte $E5, $DA, $F2, $DE, $EB, $FB, $FB, $FB, $FB, $FB, $FB, $FB, $5C, $97, $98, $99
	.byte $FD, $B7, $B8, $00
PPUString_37:
	.byte $21, $A0, $20, $B9, $BA, $FD, $6F, $70, $71, $5C
	.res 18, $FB
	.byte $5C, $9A, $9B, $9C, $FD, $B9, $BA, $00
PPUString_38:
	.byte $21, $C0, $20, $B7, $B8, $FD, $72, $73, $74, $5C
	.res 18, $FB
	.byte $5C, $9D, $9E, $9F, $FD, $B7, $B8, $00
PPUString_39:
	.byte $21, $E0, $20, $B9, $BA, $FD, $75, $76, $77, $5C
	.res 18, $FB
	.byte $5C, $BB, $BC, $BD, $FD, $B9, $BA, $00
PPUString_3A:
	.byte $22, $00, $20, $B7, $B8, $FD, $78, $79, $7A, $5C
	.res 18, $FB
	.byte $5C, $A0, $A1, $A2, $FD, $B7, $B8, $00
PPUString_3B:
	.byte $22, $20, $20, $B9, $BA, $FD, $7B, $7C, $7D, $5C
	.res 18, $FB
	.byte $5C, $A3, $A4, $A5, $FD, $B9, $BA, $00
PPUString_3C:
	.byte $22, $40, $20, $B7, $B8, $FD, $7E, $7F, $80, $5C
	.res 18, $FB
	.byte $5C, $A6, $A7, $A8, $FD, $B7, $B8, $00
PPUString_3D:
	.byte $22, $60, $20, $B9, $BA, $FD, $FD, $81, $6E, $5C
	.res 18, $FB
	.byte $5C, $A9, $AA, $FD, $FD, $B9, $BA, $00
PPUString_3E:
	.byte $22, $80, $20, $B7, $B8, $FD, $FD, $82, $6E, $8A
	.res 18, $FB
	.byte $8A, $AB, $AC, $FD, $FD, $B7, $B8, $00
PPUString_3F:
	.byte $22, $A0, $20, $B9, $BA, $FD, $FD, $83, $FB, $8B
	.res 18, $FB
	.byte $8B, $FB, $AD, $FD, $FD, $B9, $BA, $00
PPUString_40:
	.byte $22, $C0, $20, $B7, $B8, $FD, $FD, $84
	.res 22, $FB
	.byte $AE, $FD, $FD, $B7, $B8, $00
PPUString_41:
	.byte $22, $E0, $20, $B9, $BA, $FD, $FD, $85
	.res 22, $FB
	.byte $B0, $FD, $FD, $B9, $BA, $00
PPUString_42:
	.byte $23, $00, $20, $B7, $B8, $FD, $FD, $86
	.res 22, $FB
	.byte $B1, $FD, $FD, $B7, $B8, $00
PPUString_43:
	.byte $23, $20, $20, $B9, $BA, $FD, $FD, $87
	.res 22, $FB
	.byte $B2, $FD, $FD, $B9, $BA, $00
PPUString_44:
	.byte $23, $40, $20, $B7, $B8, $FD, $FD, $88
	.res 22, $FB
	.byte $B3, $FD, $FD, $B7, $B8, $00
PPUString_45:
	.byte $23, $60, $20, $B9, $BA, $FD, $FD, $89
	.res 22, $FB
	.byte $B4, $FD, $FD, $B9, $BA, $00
PPUString_46:
	.byte $23, $80, $20, $B7, $B8, $B7, $B8, $B7, $B8, $B7, $B8, $B7, $B8, $B7, $B8, $B7
	.byte $B8, $B7, $B8, $B7, $B8, $B7, $B8, $B7, $B8, $B7, $B8, $B7, $B8, $B7, $B8, $B7
	.byte $B8, $B7, $B8, $00
PPUString_47:
	.byte $23, $A0, $20, $B9, $BA, $B9, $BA, $B9, $BA, $B9, $BA, $B9, $BA, $B9, $BA, $B9
	.byte $BA, $B9, $BA, $B9, $BA, $B9, $BA, $B9, $BA, $B9, $BA, $B9, $BA, $B9, $BA, $B9
	.byte $BA, $B9, $BA, $00
PPUString_48:
	.byte $23, $C0, $20, $3E, $0E, $0E, $0E, $0E, $0E, $0E, $8E, $32, $00, $00, $00, $00
	.byte $00, $00, $8C, $32, $00, $A0, $A0, $A0, $20, $00, $8C, $32, $00, $00, $0A, $02
	.byte $00, $00, $8C, $00
PPUString_49:
	.byte $23, $E0, $20, $32, $00, $00, $0E, $00, $00, $00, $8C, $32, $00, $00, $00, $00
	.byte $00, $00, $8C, $32, $00, $A0, $A0, $A0, $A0, $00, $8C, $0E, $0E, $0E, $0E, $0E
	.byte $0E, $0E, $0E, $00
PPUString_4A:
	.byte $3F, $00, $20, $0F, $0F, $0F, $0F, $0F, $00, $0F, $0F, $0F, $00, $0F, $0F, $0F
	.byte $00, $0F, $0F, $0F, $0F, $06, $0F, $0F, $0A, $06, $0F, $0F, $0F, $06, $0F, $0F
	.byte $0F, $0F, $0F, $00
PPUString_4B:
	.byte $3F, $00, $20, $0F, $08, $0F, $0F, $0F, $10, $0F, $0F, $0F, $10, $0F, $0F, $0F
	.byte $10, $0F, $0F, $0F, $0F, $16, $0F, $0F, $0A, $16, $0F, $0F, $0F, $16, $0F, $0F
	.byte $0F, $0F, $0F, $00
PPUString_4C:
	.byte $3F, $00, $20, $0F, $18, $06, $0F, $0F, $20, $02, $06, $0F, $20, $06, $02, $0F
	.byte $20, $02, $06, $0F, $06, $26, $0F, $0F, $1A, $26, $0F, $0F, $06, $26, $0F, $0F
	.byte $0F, $0F, $0F, $00
PPUString_4D:
	.byte $3F, $00, $20, $0F, $28, $16, $06, $0F, $30, $12, $16, $0F, $30, $16, $12, $0F
	.byte $30, $12, $16, $0F, $16, $36, $0F, $0F, $2A, $36, $0F, $0F, $16, $36, $0F, $0F
	.byte $0F, $0F, $0F, $00
PPUString_58:
	.byte $23, $2B, $08, $E9, $E5, $DA, $F2, $DE, $EB, $FB, $D2, $23, $4A, $0A, $E9, $EE
	.byte $EC, $E1, $FB, $EC, $ED, $DA, $EB, $ED, $00
PPUString_59:
	.byte $23, $2B, $48, $FB, $23, $4A, $4A, $FB, $00
PPUString_4E:
	.byte $20, $0A, $0A, $12, $04, $0A, $11, $04, $13, $FC, $0B, $00, $01, $20, $42, $0A
	.byte $12, $0E, $14, $0D, $03, $FC, $13, $04, $12, $13, $20, $50, $02, $1A, $1A, $00
PPUString_4F:
	.byte $20, $81, $1D, $01, $1A, $1A, $FC, $08, $1A, $1A, $FC, $1C, $12, $1A, $1A, $FC
	.byte $1B, $12, $1A, $1A, $FC, $13, $1A, $1A, $FC, $0D, $1A, $1A, $FC, $03, $1A, $1A
	.byte $00
PPUString_50:
	.byte $20, $E2, $09, $16, $0E, $11, $0B, $03, $FC, $04, $0D, $03, $20, $F0, $01, $1B
	.byte $21, $22, $06, $04, $0D, $03, $08, $0D, $06, $21, $42, $08, $04, $0D, $03, $08
	.byte $0D, $06, $FC, $1C, $00
PPUString_51:
	.byte $21, $E2, $08, $06, $04, $13, $FC, $12, $13, $00, $11, $21, $F0, $04, $0D, $0E
	.byte $0D, $04, $22, $22, $0B, $02, $0E, $0C, $0F, $0B, $FC, $16, $0E, $11, $0B, $03
	.byte $22, $30, $01, $1B, $00
PPUString_52:
	.byte $22, $62, $05, $12, $13, $00, $11, $13, $00
PPUString_53:
	.byte $22, $C0, $18, $16, $00, $11, $0D, $08, $0D, $06, $FC, $12, $00, $15, $04, $FC
	.byte $03, $00, $13, $00, $FC, $0C, $00, $18, $FC, $01, $04, $00
PPUString_54:
	.byte $22, $E0, $19, $0E, $15, $04, $11, $16, $11, $08, $13, $13, $04, $0D, $FC, $FC
	.byte $0F, $11, $0E, $02, $04, $04, $03, $FC, $16, $08, $13, $07, $00
PPUString_55:
	.byte $23, $00, $07, $02, $00, $14, $13, $08, $0E, $0D, $00
PPUString_56:
	.byte $3F, $00, $20, $0F, $0F, $30, $16, $0F, $0F, $0F, $0F, $0F, $0F, $0F, $0F, $0F
	.byte $0F, $0F, $0F, $0F, $16, $36, $0F, $0F, $2A, $36, $0F, $0F, $27, $30, $0F, $0F
	.byte $2A, $30, $0F, $00
PPUString_5A:
	.byte $3F, $00, $10, $21, $0F, $30, $3C, $21, $0F, $36, $27, $21, $0F, $30, $10, $21
	.byte $0F, $21, $12, $00
PPUString_5B:
	.byte $3F, $00, $10, $11, $0F, $30, $3C, $11, $0F, $36, $27, $11, $0F, $30, $10, $11
	.byte $0F, $21, $12, $00
PPUString_5C:
	.byte $3F, $00, $10, $01, $0F, $30, $3C, $01, $0F, $36, $27, $01, $0F, $30, $10, $01
	.byte $0F, $21, $12, $00
PPUString_5D:
	.byte $3F, $00, $20, $0F, $0F, $30, $3C, $0F, $0F, $36, $27, $0F, $0F, $30, $10, $0F
	.byte $0F, $21, $12, $FF, $16, $36, $0F, $FF, $06, $19, $28, $FF, $06, $10, $28, $FF
	.byte $0F, $30, $2A, $00
PPUString_5E:
	.byte $3F, $1C, $04, $0F, $1A, $30, $27, $00
PPUString_62:
	.byte $28, $E8, $11, $C3, $D7, $D0, $DD, $DA, $FE, $8C, $DE, $CE, $FE, $BF, $DB, $D0
	.byte $8C, $D4, $CB, $EA, $00
PPUString_61:
	.byte $29, $27, $13, $C8, $DE, $CE, $CB, $FE, $CA, $CE, $D4, $CC, $CD, $FE, $D8, $CC
	.byte $FE, $DE, $CF, $D4, $CB, $E9, $00
PPUString_60:
	.byte $29, $69, $0F, $C4, $CC, $D4, $FE, $BA, $DE, $DD, $D0, $DC, $D8, $FE, $B2, $DE
	.byte $D3, $D4, $00
PPUString_5F:
	.byte $29, $A8, $11, $CD, $DE, $FE, $D7, $D0, $CF, $D4, $FE, $CC, $DE, $DC, $D4, $FE
	.byte $D5, $CE, $DD, $E9, $00, $01, $72, $04, $18, $71, $06, $18, $70, $08, $18, $6C
	.byte $0A, $18, $6D, $0C, $18, $8A, $18, $18, $8B, $1A, $18, $95, $22, $14, $07, $2D
	.byte $12, $2F, $2E, $13, $3F, $30, $14, $31, $32, $13, $0A, $33, $11, $07, $37, $12
	.byte $2B, $48, $15, $E6, $4C, $13, $2B, $50, $15, $6F, $5F, $14, $EC, $67, $18, $EB
	.byte $68, $15, $EB, $6C, $14, $24, $76, $12, $F1, $7F, $13, $8D, $84, $16, $77, $85
	.byte $14, $8D, $87, $16, $10, $96, $10, $0F, $9B, $10, $85, $9E, $16, $11, $A1, $10
	.byte $85, $A1, $16
	.res 4545, $FF
