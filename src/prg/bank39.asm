; Bank 39 ($27), mapped at $C000-$DFFF
; ROM file offset $4E010

.segment "PRG39"

; Starts and runs the effects requested in Sound_RequestSFX6.
SFX_Play6:
	LDA Sound_RequestSFX6
	BNE loc_39_C00B
	LDA $04E6
	BNE loc_39_C03F
	RTS
loc_39_C00B:
	CMP #$04
	BNE loc_39_C01C
	LDX #$00
	STX Music_Current
	STX SND_CHN
	LDX #$0F
	STX SND_CHN
loc_39_C01C:
	STA $04E6
	LDY #$00
	STY $07E3
loc_39_C024:
	INY
	LSR A
	BCC loc_39_C024
	LDA SFX_Play6_Data4,Y
	TAY
	LDA SFX_Play6_Data1,Y
	STA $73
	LDA SFX_Play6_Data2,Y
	STA $07E2
	LDA #$01
	STA $07E1
	STA $07DF
loc_39_C03F:
	DEC $07E1
	BNE loc_39_C095
	LDY $73
	INC $73
	LDA SFX_Play6_Data3,Y
	BEQ loc_39_C051
	BPL loc_39_C06E
	BNE loc_39_C061
loc_39_C051:
	LDA #$08
	STA SND_CHN
	LDA #$0F
	STA SND_CHN
	LDA #$00
	STA $04E6
	RTS
loc_39_C061:
	JSR SFX_Play6_Sub1
	STA $07E0
	LDY $73
	INC $73
	LDA SFX_Play6_Data3,Y
loc_39_C06E:
	STA SQ1_LO
	LDA $04E6
	BPL loc_39_C07F
	LDA #$0E
	STA SQ1_HI
	LDX #$9F
	BNE loc_39_C086
loc_39_C07F:
	LDA #$08
	STA SQ1_HI
	LDX #$97
loc_39_C086:
	LDY #$7F
	JSR Sound_SetSq1Regs
	LDA $07E0
	STA $07E1
	LDA #$00
	STA $6F
loc_39_C095:
	LDA $04E6
	CMP #$04
	BNE loc_39_C0A6
	INC $6F
	LDY $6F
	LDA loc_39_C0FA,Y
	STA SQ1_VOL
loc_39_C0A6:
	LDY $07E2
	BEQ loc_39_C0FA
	DEC $07DF
	BNE loc_39_C0EE
	LDY $07E2
	INC $07E2
	LDA SFX_Play6_Data3,Y
	BPL loc_39_C0CA
	JSR SFX_Play6_Sub1
	STA $07DE
	LDY $07E2
	INC $07E2
	LDA SFX_Play6_Data3,Y
loc_39_C0CA:
	CMP #$7E
	BNE loc_39_C0D5
	LDA #$10
	STA SQ2_VOL
	BNE loc_39_C0E4
loc_39_C0D5:
	STA SQ2_LO
	LDX #$08
	STX SQ2_HI
	LDX #$55
	LDY #$7F
	JSR Sound_SetSq2Regs
loc_39_C0E4:
	LDA $07DE
	STA $07DF
	LDA #$00
	STA $70
loc_39_C0EE:
	INC $70
	LDY $70
	LDA loc_39_C0FA,Y
	ORA #$50
	STA SQ2_VOL
loc_39_C0FA:
	RTS
	.byte $97, $96, $96, $95, $95, $95, $94, $94, $94, $93, $93, $92, $92, $91, $91, $91
SFX_Play6_Sub1:
	AND #$7F
SFX_Play6_Data4:
	RTS
SFX_Play6_Data1:
	.byte $08
SFX_Play6_Data2:
	.byte $0A, $0C, $0E, $10, $14, $14, $12, $00, $00, $37, $00, $11, $20, $31, $00, $3C
	.byte $00, $44, $00, $10, $00
SFX_Play6_Data3:
	.byte $83, $35, $32, $2F, $2C, $2A, $28, $25, $23, $21, $1F, $1D, $1C, $1A, $18, $16
	.byte $00, $84, $12, $15, $19, $1F, $23, $2A, $32, $3F, $47, $54, $64, $8A, $7F, $00
	.byte $82, $7E, $84, $12, $15, $19, $1F, $23, $2A, $32, $3F, $47, $54, $64, $8A, $7F
	.byte $00, $85, $6A, $5F, $87, $47, $00, $85, $2A, $8A, $23, $00, $85, $54, $47, $3F
	.byte $35, $8A, $2A, $00, $88, $14, $14, $8A, $14
SFX_Play1_Data1:
	.byte $00, $9F, $9B, $98, $96, $95, $94, $92, $90, $90, $9A, $97, $95, $93, $92
loc_39_C17C:
	STY $04E1
	LDA #$08
	STA $04E0
	BNE loc_39_C18E
loc_39_C186:
	LSR Sound_RequestSFX1
	BCS loc_39_C18E
	JMP loc_39_C2C3
loc_39_C18E:
	DEC $04E0
	LDA $04E0
	BEQ loc_39_C19E
	CMP #$04
	BNE loc_39_C1AC
	LDA #$6E
	BNE loc_39_C1A5
loc_39_C19E:
	LDA #$08
	STA $04E0
	LDA #$72
loc_39_C1A5:
	LDX #$B4
	LDY #$7F
	JSR SFX_Play1_Sub1
loc_39_C1AC:
	RTS
loc_39_C1AD:
	STY $04E1
	LDA #$42
	BNE loc_39_C1B9
loc_39_C1B4:
	STY $04E1
	LDA #$34
loc_39_C1B9:
	LDX #$82
	LDY #$A7
	JSR SFX_Play1_Sub1
	LDA #$28
	STA $04E0
loc_39_C1C5:
	LDA $04E0
	CMP #$25
	BNE loc_39_C1D2
	LDX #$5F
	LDY #$F6
	BNE loc_39_C1DA
loc_39_C1D2:
	CMP #$20
	BNE loc_39_C205
	LDX #$48
	LDY #$BC
loc_39_C1DA:
	JSR Sound_SetSq1Regs
	BNE loc_39_C205
loc_39_C1DF:
	STY $04E1
	LDA #$05
	LDY #$99
	BNE loc_39_C1EF
loc_39_C1E8:
	STY $04E1
	LDA #$0A
	LDY #$93
loc_39_C1EF:
	LDX #$9E
	STA $04E0
	LDA #$26
	JSR SFX_Play1_Sub1
loc_39_C1F9:
	LDA $04E0
	CMP #$06
	BNE loc_39_C205
	LDA #$BB
	STA SQ1_SWEEP
loc_39_C205:
	BNE loc_39_C284
loc_39_C207:
	JMP loc_39_C186
; Starts and runs the effects requested in Sound_RequestSFX1.
SFX_Play1:
	LDY Sound_RequestSFX1
	BEQ loc_39_C22F
	BMI loc_39_C1AD
	LSR Sound_RequestSFX1
	BCS loc_39_C1B4
	LSR Sound_RequestSFX1
	BCS loc_39_C1E8
	LSR Sound_RequestSFX1
	BCS loc_39_C261
	LSR Sound_RequestSFX1
	BCS loc_39_C286
	LSR Sound_RequestSFX1
	BCS loc_39_C255
	LSR Sound_RequestSFX1
	BCS loc_39_C1DF
loc_39_C22F:
	LDA $04E1
	BEQ loc_39_C248
	BMI loc_39_C1C5
	LSR A
	BCS loc_39_C25E
	LSR A
	BCS loc_39_C1F9
	LSR A
	BCS loc_39_C272
	LSR A
	BCS loc_39_C299
	LSR A
	BCS loc_39_C258
	LSR A
	BCS loc_39_C1F9
loc_39_C248:
	LDA $04E1
	CMP #$40
	BEQ loc_39_C207
	LSR Sound_RequestSFX1
	BCS loc_39_C25B
	RTS
loc_39_C255:
	JMP loc_39_C2D3
loc_39_C258:
	JMP loc_39_C2DB
loc_39_C25B:
	JMP loc_39_C17C
loc_39_C25E:
	JMP loc_39_C1C5
loc_39_C261:
	STY $04E1
	LDA #$0E
	STA $04E0
	LDY #$9C
	LDX #$9E
	LDA #$42
	JSR SFX_Play1_Sub1
loc_39_C272:
	LDY $04E0
	LDA SFX_Play1_Data1,Y
	STA SQ1_VOL
	CPY #$06
	BNE loc_39_C284
	LDA #$9E
	STA SQ1_LO
loc_39_C284:
	BNE loc_39_C2BE
loc_39_C286:
	STY $04E1
	LDA #$0E
	LDY #$CB
	LDX #$9F
	STA $04E0
	LDA #$44
	JSR SFX_Play1_Sub1
	BNE loc_39_C2BE
loc_39_C299:
	LDY $04E0
	CPY #$08
	BNE loc_39_C2B9
	LDA $05D4
	BEQ loc_39_C2AB
	SEC
	SBC #$01
	ASL A
	ASL A
	ASL A
loc_39_C2AB:
	STA Temp_00
	LDA #$A0
	SEC
	SBC Temp_00
	STA SQ1_LO
	LDA #$9F
	BNE loc_39_C2BB
loc_39_C2B9:
	LDA #$90
loc_39_C2BB:
	STA SQ1_VOL
loc_39_C2BE:
	DEC $04E0
	BNE loc_39_C2D2
loc_39_C2C3:
	LDX #$00
	STX $04E1
	LDX #$1E
	STX SND_CHN
	LDX #$0F
	STX SND_CHN
loc_39_C2D2:
	RTS
loc_39_C2D3:
	STY $04E1
	LDA #$2F
	STA $04E0
loc_39_C2DB:
	LDA $04E0
	LSR A
	BCS loc_39_C2F1
	LSR A
	BCS loc_39_C2F1
	AND #$02
	BEQ loc_39_C2F1
	LDY #$91
	LDX #$9A
	LDA #$68
	JSR SFX_Play1_Sub1
loc_39_C2F1:
Map_SharedSub1_Data1 = * + 2
	JMP loc_39_C2BE
	.byte $23, $2F, $35, $2A, $47
SFX_Play1_Data2:
	.byte $54, $6A, $74, $6A, $64, $5C, $52, $5C, $52, $4C, $44, $66, $70, $66, $60, $58
	.byte $4E, $58, $4E, $48, $40, $56, $60, $56, $50, $48, $3E, $48, $3E, $38, $30
Map_SharedSub1_Data2:
	.byte $30, $7E, $3E, $40, $32, $7E, $40, $42, $34, $7E, $42, $44, $36, $7E, $44, $46
	.byte $38, $7E, $46, $48, $3A, $7E, $48, $4A, $3C, $7E, $4A, $4C, $3E, $7E, $4C, $4E
loc_39_C338:
	STY $04E2
	LDA #$35
	LDX #$8D
	BNE loc_39_C348
loc_39_C341:
	STY $04E2
	LDA #$06
	LDX #$98
loc_39_C348:
	STA $04E8
	LDY #$7F
	LDA #$5E
	JSR Sound_SetSq2RegsB
loc_39_C352:
	LDA $04E8
	CMP #$30
	BNE loc_39_C35E
	LDA #$54
	STA SQ2_LO
loc_39_C35E:
	BNE loc_39_C397
loc_39_C360:
	STY $04E2
	LDA #$20
	STA $04E8
	LDY #$94
	LDA #$1C
	BNE loc_39_C37B
loc_39_C36E:
	LDA $04E8
	CMP #$18
	BNE loc_39_C397
	LDY #$93
	LDA #$34
	LDX #$9F
loc_39_C37B:
	JMP loc_39_C394
loc_39_C37E:
	STY $04E2
	LDA #$36
	STA $04E8
loc_39_C386:
	LDA $04E8
	LSR A
	BCS loc_39_C397
	TAY
	LDA SFX_Play1_Data2,Y
	LDX #$5D
	LDY #$7F
loc_39_C394:
	JSR Sound_SetSq2RegsB
loc_39_C397:
	DEC $04E8
	BNE loc_39_C3AB
loc_39_C39C:
	LDX #$00
	STX $04E2
	LDX #$0D
	STX SND_CHN
	LDX #$0F
	STX SND_CHN
loc_39_C3AB:
	RTS
loc_39_C3AC:
	JMP loc_39_C43E
loc_39_C3AF:
	JMP loc_39_C338
loc_39_C3B2:
	JMP loc_39_C445
loc_39_C3B5:
	JMP loc_39_C476
; Starts and runs the effects requested in Sound_RequestSFX.
SFX_Play2:
	LDA $04E2
	AND #$40
	BNE loc_39_C41D
	LDY Sound_RequestSFX
	BEQ loc_39_C3E9
	BMI loc_39_C3B5
	LSR Sound_RequestSFX
	BCS loc_39_C3AF
	LSR Sound_RequestSFX
	BCS loc_39_C3AC
	LSR Sound_RequestSFX
	BCS loc_39_C3B2
	LSR Sound_RequestSFX
	BCS loc_39_C360
	LSR Sound_RequestSFX
	BCS loc_39_C409
	LSR Sound_RequestSFX
	BCS loc_39_C37E
Map_SharedSub1:
	LSR Sound_RequestSFX
	BCS loc_39_C415
loc_39_C3E9:
	LDA $04E2
	BEQ loc_39_C405
	BMI loc_39_C406
	LSR A
	BCS loc_39_C40C
	LSR A
	BCS loc_39_C457
	LSR A
	BCS loc_39_C457
	LSR A
	BCS loc_39_C40F
	LSR A
	BCS loc_39_C40C
	LSR A
	BCS loc_39_C386
	LSR A
	BCS loc_39_C41D
loc_39_C405:
	RTS
loc_39_C406:
	JMP loc_39_C4A1
loc_39_C409:
	JMP loc_39_C341
loc_39_C40C:
	JMP loc_39_C352
loc_39_C40F:
	JMP loc_39_C36E
loc_39_C412:
	JMP loc_39_C397
loc_39_C415:
	STY $04E2
	LDA #$30
	STA $04E8
loc_39_C41D:
	LDA $04E8
	LDX #$03
loc_39_C422:
	LSR A
	BCS loc_39_C412
	DEX
	BNE loc_39_C422
	TAY
	LDA Map_SharedSub1_Data1,Y
	STA SQ2_LO
	LDX #$82
	LDY #$7F
	JSR Sound_SetSq2Regs
	LDA #$08
	STA SQ2_HI
	JMP loc_39_C397
loc_39_C43E:
	STY $04E2
	LDA #$10
	BNE loc_39_C44A
loc_39_C445:
	STY $04E2
	LDA #$20
loc_39_C44A:
	STA $04E8
	LDA #$7F
	STA SQ2_SWEEP
	LDA #$00
	STA $04E9
loc_39_C457:
	INC $04E9
	LDA $04E9
	LSR A
	TAY
	CPY $04E8
	BEQ loc_39_C470
	LDA #$9D
	STA SQ2_VOL
	LDA Map_SharedSub1_Data2,Y
	JSR Sound_SetNoteSq2
	RTS
loc_39_C470:
	JMP loc_39_C39C
loc_39_C473:
	JMP loc_39_C3E9
loc_39_C476:
	LDY Sound_RequestSFX
	CPY #$80
	BNE loc_39_C481
	LDA #$1F
	BNE loc_39_C498
loc_39_C481:
	CPY #$90
	BNE loc_39_C489
	LDA #$00
	BEQ loc_39_C498
loc_39_C489:
	CPY #$A0
	BNE loc_39_C491
	LDA #$57
	BNE loc_39_C498
loc_39_C491:
	LDA $04E2
	BNE loc_39_C473
	LDA #$6C
loc_39_C498:
	STA $04E8
	TYA
	AND #$B0
	STY $04E2
loc_39_C4A1:
	INC $04E8
	LDY $04E8
	LDA Map_SharedSub1_Data3,Y
	BEQ loc_39_C4C2
	BPL loc_39_C4B3
	STA $04E9
	BNE loc_39_C4A1
loc_39_C4B3:
	LDX #$7F
	STX SQ2_SWEEP
	LDX $04E9
	STX SQ2_VOL
	JSR Sound_SetNoteSq2
	RTS
loc_39_C4C2:
	LDA #$00
	STA $04E8
	JMP loc_39_C39C
Map_SharedSub1_Data3:
	.byte $9F, $30, $34, $36, $38, $9F, $3A, $3C, $3E, $40, $9A, $3A, $3C, $3E, $40, $9C
	.byte $3A, $3C, $3E, $40, $96, $3A, $3C, $3E, $40, $98, $3A, $3C, $3E, $40, $00, $9F
	.byte $2E, $2A, $26, $22, $9D, $2E, $2A, $7E, $7E, $9F, $30, $2E, $2A, $28, $9D, $30
	.byte $2E, $7E, $7E, $9F, $38, $34, $32, $30, $9D, $38, $34, $32, $30, $9A, $38, $34
	.byte $32, $30, $9C, $38, $34, $32, $30, $97, $38, $34, $32, $30, $98, $38, $34, $32
	.byte $30, $94, $38, $34, $32, $30, $00, $9F, $42, $40, $7E, $7E, $9F, $46, $48, $7E
	.byte $7E, $9A, $4A, $4E, $50, $52, $96, $4E, $52, $54, $56, $00, $90, $7E, $7E, $97
	.byte $4C, $4E, $90, $7E, $7E, $95, $52, $54, $56, $58, $94, $52, $54, $56, $58, $93
	.byte $52, $54, $56, $58, $00
SFX_Play3_Data1:
	.byte $55, $81, $AA, $02, $74, $B7, $A5, $04, $92, $A9, $08, $69, $58, $4A
SFX_Play3_Data2:
	.byte $11, $61, $21, $51, $81, $21, $61, $A2, $23, $64, $A5, $76
SFX_Play3_Data3:
	.byte $01, $0E, $0E, $0D, $0B, $06, $0C, $0F, $0A, $09, $03, $0D, $08, $0D, $06
SFX_Play3_Data4:
	.byte $0C, $47, $49, $42, $4A, $43, $4B
loc_39_C57F:
	STY $04E3
	LDA #$06
	STA $04EA
loc_39_C587:
	LDA $04EA
	TAY
	LDA SFX_Play3_Data4,Y
	STA TRI_LO
	LDA #$18
	STA TRI_LINEAR
	STA TRI_HI
	BNE loc_39_C5BB
loc_39_C59B:
	STY $04E3
	LDA #$20
	STA $04EA
loc_39_C5A3:
	LDA $04EA
	LSR A
	BCC loc_39_C5BB
	TAY
	LDX SFX_Play3_Data3,Y
	LDA SFX_Play3_Data6,Y
loc_39_C5B0:
	STA NOISE_VOL
	STX NOISE_LO
	LDA #$18
	STA NOISE_HI
loc_39_C5BB:
	DEC $04EA
	BNE loc_39_C5CF
	LDA #$F0
	STA NOISE_VOL
	LDA #$00
	STA TRI_LINEAR
	LDA #$00
	STA $04E3
loc_39_C5CF:
	RTS
; Starts and runs the effects requested in Sound_RequestSFX3.
SFX_Play3:
	LDA $04E3
	CMP #$08
	BNE loc_39_C5DA
	JMP loc_39_C676
loc_39_C5DA:
	LDA $04E3
	BMI loc_39_C587
	LDY Sound_RequestSFX3
	BEQ loc_39_C604
	BMI loc_39_C57F
	LSR Sound_RequestSFX3
	BCS loc_39_C59B
	LSR Sound_RequestSFX3
	BCS loc_39_C61C
	LSR Sound_RequestSFX3
	BCS loc_39_C64F
	LSR Sound_RequestSFX3
	BCS loc_39_C66E
	LSR Sound_RequestSFX3
	BCS loc_39_C630
	LSR Sound_RequestSFX3
	BCS loc_39_C680
loc_39_C604:
	LDA $04E3
	BEQ loc_39_C61B
	LSR A
	BCS loc_39_C5A3
	LSR A
	BCS loc_39_C624
	LSR A
	BCS loc_39_C657
	LSR A
	BCS loc_39_C676
	LSR A
	BCS loc_39_C638
	LSR A
	BCS loc_39_C688
loc_39_C61B:
	RTS
loc_39_C61C:
	STY $04E3
	LDA #$40
	STA $04EA
loc_39_C624:
	LDA $04EA
	LSR A
	TAY
	LDX #$0F
	LDA SFX_Play3_Data5,Y
loc_39_C62E:
	BNE loc_39_C5B0
loc_39_C630:
	STY $04E3
	LDA #$0E
	STA $04EA
loc_39_C638:
	LDA $04EA
	TAY
	LDA SFX_Play3_Data1,Y
	AND #$0F
	ORA #$10
	TAX
	LDA SFX_Play3_Data1,Y
	LSR A
	LSR A
	LSR A
	LSR A
	ORA #$10
loc_39_C64D:
	BNE loc_39_C62E
loc_39_C64F:
	STY $04E3
	LDA #$0C
	STA $04EA
loc_39_C657:
	LDA $04EA
	TAY
	LDA SFX_Play3_Data2,Y
	AND #$0F
	ORA #$10
	TAX
	LDA SFX_Play3_Data2,Y
	LSR A
	LSR A
	LSR A
	LSR A
	ORA #$10
loc_39_C66C:
	BNE loc_39_C64D
loc_39_C66E:
	STY $04E3
	LDA #$40
	STA $04EA
loc_39_C676:
	LDA $04EA
	LSR A
	LSR A
	TAX
	ORA #$10
	BNE loc_39_C66C
loc_39_C680:
	STY $04E3
	LDA #$0E
	STA $04EA
loc_39_C688:
	LDX #$15
	LDA #$15
SFX_Play3_Data5 = * + 1
	BNE loc_39_C62E
	.byte $15, $16, $16, $17, $17, $18, $19, $19, $1A, $1A, $1C, $1D, $1D, $1E, $1E, $1F
	.byte $1F, $1F, $1F, $1E, $1D, $1C, $1E, $1F, $1F, $1E, $1D, $1C, $1A, $18, $16, $14
SFX_Play3_Data6:
	.byte $15, $16, $16, $17, $17, $18, $19, $19, $1A, $1A, $1C, $1D, $1D, $1E, $1E, $1F
	.byte $A5, $8B, $C9, $03, $F0, $10, $C0
MusicSegB_054_Data:
	.byte $82, $30, $82, $7E, $8E, $7E, $8D, $36, $8D, $7E, $8E, $7E, $8D, $36, $80, $7E
	.byte $82, $34, $82, $7E, $8E, $7E, $82, $3A, $82, $7E, $8E, $7E, $82, $36, $82, $7E
	.byte $8E, $7E, $82, $30, $82, $7E, $8E, $7E, $82, $32, $82, $7E, $8E, $7E, $82, $2E
	.byte $82, $7E, $8E, $7E, $00, $CC, $30, $8C, $7E, $8C, $30, $8C, $7E, $FF, $02, $8C
	.byte $7E, $8C, $7E, $8C, $7E, $85, $7E, $85, $02, $85, $7E, $8D, $02, $84, $7E, $8E
	.byte $7E, $8E, $7E, $8D, $02, $8D, $7E, $8E, $7E, $8D, $02, $80, $7E, $FF, $02, $8C
	.byte $7E, $8C, $7E, $8C, $7E, $85, $7E, $8D, $02, $8D, $7E, $8E, $7E, $8D, $02, $84
	.byte $7E, $8E, $7E, $8E, $7E, $8D, $02, $80, $7E, $8D, $02, $84, $7E, $8E, $7E, $8E
	.byte $7E, $8D, $02, $8D, $7E, $8E, $7E, $8D, $02, $8C, $7E
MusicSegB_055_Data:
	.byte $8D, $30, $8D, $7E, $8E, $7E, $8D, $34, $80, $7E, $82, $36, $82, $7E, $8E, $7E
	.byte $82, $36, $82, $7E, $8E, $7E, $8D, $34, $8D, $7E, $8E, $7E, $8D, $3A, $80, $7E
	.byte $82, $36, $82, $7E, $8E, $7E, $82, $30, $82, $7E, $8E, $7E, $8D, $34, $8D, $7E
	.byte $8E, $7E, $8D, $30, $80, $7E, $8D, $2C, $8D, $7E, $8E, $7E, $8D, $2A, $80, $7E
	.byte $00, $CC, $30, $8C, $7E, $8B, $36, $8B, $34, $FF, $02, $8C, $7E, $8C, $7E, $8C
	.byte $7E, $85, $7E, $8D, $02, $84, $7E, $8E, $7E, $8E, $7E, $8D, $02, $8D, $7E, $8E
	.byte $7E, $8D, $02, $80, $7E, $8D, $02, $8F, $7E, $8D, $02, $80, $7E, $FF, $02, $8C
	.byte $7E, $8C, $7E, $8C, $7E, $85, $7E, $8D, $02, $84, $7E, $8E, $7E, $8E, $7E, $8D
	.byte $02, $8D, $7E, $8E, $7E, $8D, $02, $80, $7E, $8D, $02, $8D, $7E, $8E, $7E, $8D
	.byte $02, $80, $7E, $FF, $02, $8C, $7E, $8C, $7E, $8C, $7E, $85, $7E, $8D, $02, $8D
	.byte $7E, $8E, $7E, $8D, $02, $8C, $7E
MusicSegB_056_Data:
	.byte $82, $28, $82, $7E, $8E, $7E, $82, $36, $82, $36, $8E, $7E, $85, $34, $82, $3A
	.byte $82, $7E, $8E, $7E, $82, $36, $82, $7E, $8E, $7E, $82, $30, $82, $7E, $8E, $7E
	.byte $82, $34, $82, $7E, $8E, $7E, $82, $2C, $82, $7E, $8E, $7E, $00, $C5, $30, $C2
	.byte $36, $C2, $36, $CE, $7E, $C5, $34, $C5, $3A, $C5, $36, $C5, $3E, $CA, $3A, $8B
	.byte $3A, $8B, $3E, $8D, $02, $84, $7E, $8E, $7E, $8E, $7E, $FF, $02, $8C, $7E, $8C
	.byte $7E, $8C, $7E, $85, $7E, $8D, $02, $84, $7E, $8E, $7E, $8E, $7E, $8D, $02, $84
	.byte $7E, $8E, $7E, $8E, $7E, $8D, $02, $8D, $7E, $8E, $7E, $8D, $02, $80, $7E, $8D
	.byte $02, $8D, $7E, $8E, $7E, $8D, $02, $84, $7E, $8E, $7E, $8E, $7E, $FF, $02, $8C
	.byte $7E, $8C, $7E, $8C, $7E, $85, $7E, $8D, $02, $80, $7E, $8D, $02, $84, $7E, $8E
	.byte $7E, $8E, $7E, $8D, $02, $8D, $7E, $8E, $7E, $8D, $02, $8C, $7E
MusicSegB_057_Data:
	.byte $82, $36, $82, $7E, $8E, $7E, $82, $30, $82, $7E, $8E, $7E, $82, $34, $82, $7E
	.byte $8E, $7E, $82, $2C, $82, $7E, $8E, $7E, $82, $30, $82, $7E, $8E, $7E, $82, $28
	.byte $82, $7E, $8E, $7E, $82, $36, $82, $7E, $8E, $7E, $82, $3A, $82, $7E, $8E, $7E
	.byte $00, $C5, $7E, $C2, $36, $C2, $3A, $CE, $7E, $C5, $3E, $C2, $3A, $C2, $36, $CE
	.byte $7E, $C5, $3A, $C5, $34, $C2, $3A, $C2, $36, $CE, $7E, $C2, $3A, $C2, $44, $8C
	.byte $7E, $8B, $40, $8B, $3A, $8D, $02, $84, $7E, $8E, $7E, $8E, $7E, $8D, $02, $8D
	.byte $7E, $8E, $7E, $8D, $02, $80, $7E, $8D, $02, $8F, $7E, $8D, $02, $80, $7E, $FF
	.byte $02, $8C, $7E, $8C, $7E, $8C, $7E, $85, $7E, $8D, $02, $84, $7E, $8E, $7E, $8E
	.byte $7E, $8D, $02, $8D, $7E, $8E, $7E, $8D, $02, $80, $7E, $FF, $02, $8C, $7E, $8C
	.byte $7E, $8C, $7E, $85, $7E, $8D, $02, $8D, $7E, $8E, $7E, $8D, $02, $80, $7E, $8D
	.byte $02, $8D, $7E, $8E, $7E, $8D, $02, $8C, $7E
MusicSegB_058_Data:
	.byte $85, $30, $82, $40, $82, $3E, $8E, $7E, $82, $3A, $82, $36, $8E, $7E, $82, $3A
	.byte $82, $34, $8E, $7E, $82, $36, $82, $34, $8E, $7E, $82, $30, $82, $28, $8E, $7E
	.byte $85, $26, $85, $2E, $00, $C9, $3E, $CA, $48, $C0, $7E, $C2, $46, $C2, $48, $CE
	.byte $7E, $C2, $4C, $C2, $48, $CE, $7E, $C2, $4C, $C2, $48, $8C, $7E, $8B, $3E, $8B
	.byte $34, $FF, $02, $8C, $7E, $8C, $7E, $8C, $7E, $85, $7E, $85, $02, $85, $7E, $8D
	.byte $02, $84, $7E, $8E, $7E, $8E, $7E, $8D, $02, $8D, $7E, $8E, $7E, $8D, $02, $80
	.byte $7E, $FF, $02, $8C, $7E, $8C, $7E, $8C, $7E, $85, $7E, $8D, $02, $8D, $7E, $8E
	.byte $7E, $8D, $02, $84, $7E, $8E, $7E, $8E, $7E, $8D, $02, $80, $7E, $8D, $02, $84
	.byte $7E, $8E, $7E, $8E, $7E, $8D, $02, $8D, $7E, $8E, $7E, $8D, $02, $8C, $7E
MusicSegB_059_Data:
	.byte $85, $36, $82, $3E, $82, $3E, $8E, $7E, $85, $3A, $85, $40, $82, $3E, $82, $7E
	.byte $8E, $7E, $82, $40, $8D, $3E, $8E, $7E, $8D, $3A, $8E, $7E, $85, $36, $85, $2E
	.byte $00, $C2, $46, $C2, $40, $CE, $7E, $C2, $3E, $C2, $3A, $CE, $7E, $CB, $36, $C9
	.byte $2E, $8B, $36, $8B, $2E, $FF, $02, $8C, $7E, $8C, $7E, $8C, $7E, $85, $7E, $8D
	.byte $02, $84, $7E, $8E, $7E, $8E, $7E, $8D, $02, $8D, $7E, $8E, $7E, $8D, $02, $80
	.byte $7E, $8D, $02, $8F, $7E, $8D, $02, $80, $7E, $FF, $02, $8C, $7E, $8C, $7E, $8C
	.byte $7E, $85, $7E, $8D, $02, $84, $7E, $8E, $7E, $8E, $7E, $8D, $02, $8D, $7E, $8E
	.byte $7E, $8D, $02, $80, $7E, $8D, $02, $8D, $7E, $8E, $7E, $8D, $02, $80, $7E, $FF
	.byte $02, $8C, $7E, $8C, $7E, $8C, $7E, $85, $7E, $8D, $02, $8D, $7E, $8E, $7E, $8D
	.byte $02, $8C, $7E
MusicSegB_060_Data:
	.byte $82, $30, $82, $7E, $8E, $7E, $8D, $36, $8D, $7E, $8E, $7E, $8D, $36, $80, $7E
	.byte $82, $34, $82, $7E, $8E, $7E, $82, $3A, $82, $7E, $8E, $7E, $82, $36, $82, $7E
	.byte $8E, $7E, $82, $30, $82, $7E, $8E, $7E, $85, $34, $82, $2E, $82, $7E, $8E, $7E
	.byte $00, $C5, $30, $C2, $3E, $C2, $3E, $CE, $7E, $C5, $3A, $C5, $40, $C5, $3E, $C5
	.byte $36, $CA, $3A, $8B, $30, $8B, $3A, $8D, $02, $84, $7E, $8E, $7E, $8E, $7E, $FF
	.byte $02, $8C, $7E, $8C, $7E, $8C, $7E, $85, $7E, $8D, $02, $84, $7E, $8E, $7E, $8E
	.byte $7E, $8D, $02, $84, $7E, $8E, $7E, $8E, $7E, $8D, $02, $8D, $7E, $8E, $7E, $8D
	.byte $02, $80, $7E, $8D, $02, $8D, $7E, $8E, $7E, $8D, $02, $84, $7E, $8E, $7E, $8E
	.byte $7E, $FF, $02, $8C, $7E, $8C, $7E, $8C, $7E, $85, $7E, $8D, $02, $80, $7E, $8D
	.byte $02, $84, $7E, $8E, $7E, $8E, $7E, $8D, $02, $8D, $7E, $8E, $7E, $8D, $02, $8C
	.byte $7E
MusicSegB_061_Data:
	.byte $82, $36, $82, $7E, $8E, $7E, $82, $30, $82, $7E, $8E, $7E, $82, $34, $82, $7E
	.byte $8E, $7E, $82, $2C, $82, $7E, $8E, $7E, $82, $36, $82, $34, $8E, $7E, $82, $30
	.byte $82, $2C, $8E, $7E, $85, $28, $85, $26, $00, $C5, $7E, $C9, $34, $C9, $30, $CA
	.byte $2C, $8C, $7E, $8C, $3E, $8C, $7E, $8D, $02, $84, $7E, $8E, $7E, $8E, $7E, $8D
	.byte $02, $8D, $7E, $8E, $7E, $8D, $02, $80, $7E, $8D, $02, $8F, $7E, $8D, $02, $80
	.byte $7E, $FF, $02, $8C, $7E, $8C, $7E, $8C, $7E, $85, $7E, $8D, $02, $84, $7E, $8E
	.byte $7E, $8E, $7E, $8D, $02, $8D, $7E, $8E, $7E, $8D, $02, $80, $7E, $FF, $02, $8C
	.byte $7E, $8C, $7E, $8C, $7E, $85, $7E, $8D, $02, $8D, $7E, $8E, $7E, $8D, $02, $80
	.byte $7E, $8D, $02, $8D, $7E, $8E, $7E, $8D, $02, $8C, $7E
MusicSegB_062_Data:
	.byte $82, $30, $82, $7E, $8E, $7E, $8D, $3E, $8D, $7E, $8E, $7E, $8D, $3E, $80, $7E
	.byte $82, $3A, $82, $7E, $8E, $7E, $82, $40, $82, $7E, $8E, $7E, $82, $3E, $82, $7E
	.byte $8E, $7E, $82, $36, $82, $7E, $8E, $7E, $82, $3A, $82, $7E, $8E, $7E, $82, $2C
	.byte $82, $7E, $8E, $7E, $00, $CC, $26, $8C, $7E, $8C, $30, $8C, $7E, $FF, $02, $8C
	.byte $7E, $8C, $7E, $8C, $7E, $85, $7E, $85, $02, $85, $7E, $8D, $02, $84, $7E, $8E
	.byte $7E, $8E, $7E, $8D, $02, $8D, $7E, $8E, $7E, $8D, $02, $80, $7E, $FF, $02, $8C
	.byte $7E, $8C, $7E, $8C, $7E, $85, $7E, $8D, $02, $8D, $7E, $8E, $7E, $8D, $02, $84
	.byte $7E, $8E, $7E, $8E, $7E, $8D, $02, $80, $7E, $8D, $02, $84, $7E, $8E, $7E, $8E
	.byte $7E, $8D, $02, $8D, $7E, $8E, $7E, $8D, $02, $8C, $7E
MusicSegB_063_Data:
	.byte $82, $36, $82, $7E, $8E, $7E, $82, $30, $82, $7E, $8E, $7E, $82, $34, $82, $7E
	.byte $8E, $7E, $82, $2C, $82, $7E, $8E, $7E, $82, $30, $82, $7E, $8E, $7E, $82, $28
	.byte $82, $7E, $8E, $7E, $82, $2C, $82, $7E, $8E, $7E, $82, $26, $82, $7E, $8E, $7E
	.byte $00, $C5, $30, $C2, $36, $C2, $36, $CE, $7E, $C5, $34, $C5, $3A, $C5, $36, $C5
	.byte $30, $C5, $34, $C5, $2C, $8B, $3A, $8C, $3E, $FF, $02, $8C, $7E, $8C, $7E, $8C
	.byte $7E, $85, $7E, $85, $02, $85, $7E, $8D, $02, $84, $7E, $8E, $7E, $8E, $7E, $8D
	.byte $02, $8D, $7E, $8E, $7E, $8D, $02, $80, $7E, $FF, $02, $8C, $7E, $8C, $7E, $8C
	.byte $7E, $85, $7E, $8D, $02, $8D, $7E, $8E, $7E, $8D, $02, $84, $7E, $8E, $7E, $8E
	.byte $7E, $8D, $02, $80, $7E, $8D, $02, $84, $7E, $8E, $7E, $8E, $7E, $8D, $02, $8D
	.byte $7E, $8E, $7E, $8D, $02, $8C, $7E
MusicSegB_064_Data:
	.byte $82, $30, $82, $7E, $8E, $7E, $8D, $3E, $8D, $7E, $8E, $7E, $8D, $3E, $80, $7E
	.byte $82, $3A, $82, $7E, $8E, $7E, $82, $40, $82, $7E, $8E, $7E, $82, $3E, $82, $7E
	.byte $8E, $7E, $82, $36, $82, $7E, $8E, $7E, $82, $3A, $82, $7E, $8E, $7E, $82, $2C
	.byte $82, $7E, $8E, $7E, $00, $C2, $30, $C2, $34, $CE, $7E, $C5, $36, $C5, $36, $C2
	.byte $34, $C2, $3A, $CE, $7E, $C5, $36, $C5, $30, $C2, $34, $C2, $30, $CE, $7E, $C2
	.byte $2C, $C2, $2A, $8C, $7E, $FF, $02, $8C, $7E, $8C, $7E, $8C, $7E, $85, $7E, $8D
	.byte $02, $84, $7E, $8E, $7E, $8E, $7E, $8D, $02, $8D, $7E, $8E, $7E, $8D, $02, $80
	.byte $7E, $8D, $02, $8F, $7E, $8D, $02, $80, $7E, $FF, $02, $8C, $7E, $8C, $7E, $8C
	.byte $7E, $85, $7E, $8D, $02, $84, $7E, $8E, $7E, $8E, $7E, $8D, $02, $8D, $7E, $8E
	.byte $7E, $8D, $02, $80, $7E, $8D, $02, $8D, $7E, $8E, $7E, $8D, $02, $80, $7E, $FF
	.byte $02, $8C, $7E, $8C, $7E, $8C, $7E, $85, $7E, $8D, $02, $8D, $7E, $8E, $7E, $8D
	.byte $02, $8C, $7E
MusicSegB_065_Data:
	.byte $82, $30, $82, $7E, $8E, $7E, $8D, $3E, $8D, $7E, $8E, $7E, $8D, $3E, $80, $7E
	.byte $82, $3A, $82, $7E, $8E, $7E, $82, $40, $82, $7E, $8E, $7E, $82, $3E, $82, $7E
	.byte $8E, $7E, $82, $36, $82, $7E, $8E, $7E, $82, $3A, $82, $7E, $8E, $7E, $82, $2C
	.byte $82, $7E, $8E, $7E, $00, $C5, $30, $C2, $36, $C2, $36, $CE, $7E, $C5, $34, $C5
	.byte $3A, $C5, $36, $C5, $3E, $C5, $3A, $C5, $44, $8C, $40, $8C, $7E, $8D, $02, $84
	.byte $7E, $8E, $7E, $8E, $7E, $FF, $02, $8C, $7E, $8C, $7E, $8C, $7E, $85, $7E, $8D
	.byte $02, $84, $7E, $8E, $7E, $8E, $7E, $8D, $02, $84, $7E, $8E, $7E, $8E, $7E, $8D
	.byte $02, $8D, $7E, $8E, $7E, $8D, $02, $80, $7E, $8D, $02, $8D, $7E, $8E, $7E, $8D
	.byte $02, $84, $7E, $8E, $7E, $8E, $7E, $FF, $02, $8C, $7E, $8C, $7E, $8C, $7E, $85
	.byte $7E, $8D, $02, $80, $7E, $8D, $02, $84, $7E, $8E, $7E, $8E, $7E, $8D, $02, $8D
	.byte $7E, $8E, $7E, $8D, $02, $8C, $7E
MusicSegB_066_Data:
	.byte $8D, $18, $8D, $1E, $8E, $7E, $8D, $26, $8E, $7E, $8D, $2C, $8E, $7E, $8D, $30
	.byte $8D, $36, $8E, $7E, $8D, $3E, $8E, $7E, $8D, $44, $8E, $7E, $8D, $48, $8D, $44
	.byte $8E, $7E, $8D, $3E, $8E, $7E, $8D, $36, $8E, $7E, $8D, $30, $8D, $2C, $8E, $7E
	.byte $8D, $26, $8E, $7E, $8D, $1E, $8E, $7E, $8B, $18, $00, $CC, $48, $8C, $7E, $8D
	.byte $02, $84, $7E, $8E, $7E, $8E, $7E, $8D, $02, $8D, $7E, $8E, $7E, $8D, $02, $80
	.byte $7E, $8D, $02, $8F, $7E, $8D, $02, $80, $7E, $FF, $02, $8C, $7E, $8C, $7E, $8C
	.byte $7E, $85, $7E, $8D, $02, $84, $7E, $8E, $7E, $8E, $7E, $8D, $02, $8D, $7E, $8E
	.byte $7E, $8D, $02, $80, $7E, $FF, $02, $8C, $7E, $8C, $7E, $8C, $7E, $85, $7E, $8D
	.byte $02, $8D, $7E, $8E, $7E, $8D, $02, $80, $7E, $8D, $02, $8D, $7E, $8E, $7E, $8D
	.byte $02, $8C, $7E
MusicSegB_067_Data:
	.byte $8C, $7E, $8A, $7E, $00, $A9, $46, $A9, $4E, $A9, $46, $A9, $36, $8B, $40, $8B
	.byte $36, $85, $02, $8C, $7E, $84, $7E, $82, $02, $8C, $7E
MusicSegB_068_Data:
	.byte $8C, $7E, $8A, $7E, $00, $A9, $40, $A9, $46, $A9, $4A, $A9, $4E, $8B, $28, $89
	.byte $2E, $89, $36, $85, $02, $8C, $7E, $84, $7E, $82, $02, $8C, $7E
MusicSegB_069_Data:
	.byte $C5, $32, $C2, $38, $C2, $38, $CE, $7E, $C5, $36, $C5, $3C, $C5, $38, $C5, $32
	.byte $C5, $36, $C5, $30, $00, $A9, $4A, $AA, $50, $A0, $7E, $A2, $5E, $A2, $5E, $AE
	.byte $7E, $A9, $58, $8B, $38, $8B, $32, $85, $02, $8C, $7E, $84, $7E, $82, $02, $8C
	.byte $7E
MusicSegB_070_Data:
	.byte $C2, $32, $C2, $38, $CE, $7E, $C2, $3C, $C2, $40, $CE, $7E, $C2, $32, $C2, $38
	.byte $CE, $7E, $C2, $3C, $C2, $40, $CE, $7E, $C5, $44, $C5, $40, $C9, $3E, $00, $8C
	.byte $7E, $8C, $7E, $8B, $28, $89, $24, $89, $2C, $85, $02, $8C, $7E, $84, $7E, $82
	.byte $02, $8C, $7E
MusicSegB_071_Data:
	.byte $99, $10, $99, $06, $99, $08, $99, $06, $00, $95, $30, $92, $36, $92, $36, $9E
	.byte $7E, $95, $38, $95, $32, $95, $36, $92, $40, $92, $40, $9E, $7E, $95, $3C, $95
	.byte $44, $8C, $28, $8C, $7E, $85, $02, $8C, $7E, $84, $7E, $82, $02, $8C, $7E
MusicSegB_072_Data:
	.byte $9B, $0C, $9B, $12, $00, $95, $46, $95, $50, $90, $4E, $90, $50, $90, $4E, $92
	.byte $4A, $92, $46, $9E, $7E, $95, $4E, $95, $46, $95, $42, $95, $46, $8B, $3C, $8B
	.byte $2E, $85, $02, $8C, $7E, $84, $7E, $82, $02, $8C, $7E
MusicSegB_073_Data:
	.byte $95, $40, $95, $58, $95, $36, $95, $50, $95, $40, $95, $50, $95, $36, $95, $50
	.byte $00, $95, $54, $92, $50, $92, $50, $9E, $7E, $95, $4E, $95, $50, $95, $4E, $92
	.byte $46, $92, $46, $9E, $7E, $95, $44, $95, $46, $8B, $38, $8B, $32, $85, $02, $8C
	.byte $7E, $84, $7E, $82, $02, $8C, $7E
MusicSegB_074_Data:
	.byte $95, $40, $95, $58, $95, $36, $95, $50, $95, $40, $95, $50, $95, $36, $95, $3A
	.byte $00, $95, $4A, $95, $44, $95, $46, $95, $40, $95, $44, $95, $3E, $95, $40, $95
	.byte $3A, $8C, $36, $8C, $7E, $85, $02, $8C, $7E, $84, $7E, $82, $02, $8C, $7E
MusicSegB_075_Data:
	.byte $82, $2E, $82, $7E, $8E, $7E, $8D, $34, $8D, $7E, $8E, $7E, $8D, $34, $80, $7E
	.byte $82, $32, $82, $7E, $8E, $7E, $82, $38, $82, $7E, $8E, $7E, $82, $34, $82, $7E
	.byte $8E, $7E, $82, $2E, $82, $7E, $8E, $7E, $82, $30, $82, $7E, $8E, $7E, $82, $2C
	.byte $82, $7E, $8E, $7E, $00, $FF, $24, $CC, $7E, $CC, $7E, $CC, $7E, $C5, $7E, $FF
	.byte $2E, $CC, $7E, $CC, $7E, $CC, $7E, $C5, $7E, $FF, $34, $CC, $7E, $CC, $7E, $CC
	.byte $7E, $C5, $7E, $CC, $46, $8C, $7E, $8C, $2E, $8C, $7E, $FF, $02, $8C, $7E, $8C
	.byte $7E, $8C, $7E, $85, $7E, $85, $02, $85, $7E, $8D, $02, $84, $7E, $8E, $7E, $8E
	.byte $7E, $8D, $02, $8D, $7E, $8E, $7E, $8D, $02, $80, $7E, $FF, $02, $8C, $7E, $8C
	.byte $7E, $8C, $7E, $85, $7E, $8D, $02, $8D, $7E, $8E, $7E, $8D, $02, $84, $7E, $8E
	.byte $7E, $8E, $7E, $8D, $02, $80, $7E, $8D, $02, $84, $7E, $8E, $7E, $8E, $7E, $8D
	.byte $02, $8D, $7E, $8E, $7E, $8D, $02, $8C, $7E
MusicSegB_076_Data:
	.byte $8D, $2E, $8D, $7E, $8E, $7E, $8D, $32, $80, $7E, $82, $34, $82, $7E, $8E, $7E
	.byte $82, $34, $82, $7E, $8E, $7E, $8D, $32, $8D, $7E, $8E, $7E, $8D, $38, $80, $7E
	.byte $82, $34, $82, $7E, $8E, $7E, $82, $2E, $82, $7E, $8E, $7E, $8D, $32, $8D, $7E
	.byte $8E, $7E, $8D, $30, $80, $7E, $82, $2E, $82, $2C, $8E, $7E, $00, $8C, $7E, $8C
	.byte $7E, $8C, $2E, $8C, $7E, $FF, $02, $8C, $7E, $8C, $7E, $8C, $7E, $85, $7E, $85
	.byte $02, $85, $7E, $8D, $02, $84, $7E, $8E, $7E, $8E, $7E, $8D, $02, $8D, $7E, $8E
	.byte $7E, $8D, $02, $80, $7E, $FF, $02, $8C, $7E, $8C, $7E, $8C, $7E, $85, $7E, $8D
	.byte $02, $8D, $7E, $8E, $7E, $8D, $02, $84, $7E, $8E, $7E, $8E, $7E, $8D, $02, $80
	.byte $7E, $8D, $02, $84, $7E, $8E, $7E, $8E, $7E, $8D, $02, $8D, $7E, $8E, $7E, $8D
	.byte $02, $8C, $7E
MusicSegB_077_Data:
	.byte $82, $2E, $82, $7E, $8E, $7E, $8D, $34, $8D, $7E, $8E, $7E, $8D, $34, $80, $7E
	.byte $82, $32, $82, $7E, $8E, $7E, $82, $38, $82, $7E, $8E, $7E, $82, $34, $82, $7E
	.byte $8E, $7E, $82, $2E, $82, $7E, $8E, $7E, $82, $30, $82, $7E, $8E, $7E, $82, $2C
	.byte $82, $7E, $8E, $7E, $00, $C2, $2E, $C2, $7E, $CE, $7E, $CD, $34, $CD, $7E, $CE
	.byte $7E, $CD, $34, $C0, $7E, $C2, $32, $C2, $7E, $CE, $7E, $C2, $38, $C2, $7E, $CE
	.byte $7E, $C2, $34, $C2, $7E, $CE, $7E, $C2, $2E, $C2, $7E, $CE, $7E, $C2, $30, $C2
	.byte $7E, $CE, $7E, $C2, $2C, $8C, $7E, $8C, $2E, $8C, $7E, $FF, $02, $8C, $7E, $8C
	.byte $7E, $8C, $7E, $85, $7E, $8D, $02, $84, $7E, $8E, $7E, $8E, $7E, $8D, $02, $8D
	.byte $7E, $8E, $7E, $8D, $02, $80, $7E, $8D, $02, $8F, $7E, $8D, $02, $80, $7E, $FF
	.byte $02, $8C, $7E, $8C, $7E, $8C, $7E, $85, $7E, $8D, $02, $84, $7E, $8E, $7E, $8E
	.byte $7E, $8D, $02, $8D, $7E, $8E, $7E, $8D, $02, $80, $7E, $8D, $02, $8D, $7E, $8E
	.byte $7E, $8D, $02, $80, $7E, $FF, $02, $8C, $7E, $8C, $7E, $8C, $7E, $85, $7E, $8D
	.byte $02, $8D, $7E, $8E, $7E, $8D, $02, $8C, $7E
MusicSegB_078_Data:
	.byte $8D, $2E, $8D, $7E, $8E, $7E, $8D, $32, $80, $7E, $82, $34, $82, $7E, $8E, $7E
	.byte $82, $34, $82, $7E, $8E, $7E, $8D, $32, $8D, $7E, $8E, $7E, $8D, $38, $80, $7E
	.byte $82, $34, $82, $7E, $8E, $7E, $82, $2E, $82, $7E, $8E, $7E, $8D, $32, $8D, $7E
	.byte $8E, $7E, $8D, $30, $80, $7E, $82, $2E, $82, $2C, $8E, $7E, $00, $CD, $2E, $CD
	.byte $7E, $CE, $7E, $CD, $32, $C0, $7E, $C2, $34, $C2, $7E, $CE, $7E, $C2, $34, $C2
	.byte $7E, $CE, $7E, $CD, $32, $CD, $7E, $CE, $7E, $CD, $38, $C0, $7E, $C2, $34, $C2
	.byte $7E, $CE, $7E, $C2, $2E, $C2, $7E, $CE, $7E, $C2, $28, $C2, $2A, $CE, $7E, $C2
	.byte $2C, $C2, $2E, $8C, $7E, $8C, $2E, $8C, $7E, $8D, $02, $84, $7E, $8E, $7E, $8E
	.byte $7E, $FF, $02, $8C, $7E, $8C, $7E, $8C, $7E, $85, $7E, $8D, $02, $84, $7E, $8E
	.byte $7E, $8E, $7E, $8D, $02, $84, $7E, $8E, $7E, $8E, $7E, $8D, $02, $8D, $7E, $8E
	.byte $7E, $8D, $02, $80, $7E, $8D, $02, $8D, $7E, $8E, $7E, $8D, $02, $84, $7E, $8E
	.byte $7E, $8E, $7E, $FF, $02, $8C, $7E, $8C, $7E, $8C, $7E, $85, $7E, $8D, $02, $80
	.byte $7E, $8D, $02, $84, $7E, $8E, $7E, $8E, $7E, $8D, $02, $8D, $7E, $8E, $7E, $8D
	.byte $02, $8C, $7E
	.res 3378, $FF
