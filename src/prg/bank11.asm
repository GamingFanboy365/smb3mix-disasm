; Bank 11 ($0B), mapped at $A000-$BFFF
; ROM file offset $16010

.segment "PRG11"

Blocks_B11:
	.byte $00, $01, $02, $03, $04, $05, $06, $07
dat_11_A008:
	.byte $02, $04, $03, $FF, $03, $04, $03, $05
dat_11_A010:
dat_11_A011 = * + 1
	.word dat_11_A074
	.word dat_11_A07D
	.word dat_11_A086
	.word dat_11_A08F
	.word dat_11_A098
	.word dat_11_A0A1
	.word dat_11_A0AA
	.word dat_11_A0B3
	.byte $00, $00, $BC, $A0
dat_11_A024:
dat_11_A025 = * + 1
	.word dat_11_A0C5
	.word dat_11_A0CE
	.word dat_11_A0D7
	.word dat_11_A0E0
	.word dat_11_A0E9
	.word dat_11_A0F2
	.word dat_11_A0FB
	.word dat_11_A104
	.byte $00, $00, $0D, $A1
dat_11_A038:
dat_11_A039 = * + 1
	.word dat_11_A116
	.word dat_11_A11F
	.word dat_11_A128
	.word dat_11_A131
	.word dat_11_A13A
	.word dat_11_A143
	.word dat_11_A14C
	.word dat_11_A155
	.byte $00, $00, $5E, $A1
dat_11_A04C:
dat_11_A04D = * + 1
	.word dat_11_A167
	.word dat_11_A170
	.word dat_11_A179
	.word dat_11_A182
	.word dat_11_A18B
	.word dat_11_A194
	.word dat_11_A19D
	.word dat_11_A1A6
	.byte $00, $00, $AF, $A1
dat_11_A060:
dat_11_A061 = * + 1
	.word dat_11_A1B8
	.word dat_11_A1C1
	.word dat_11_A1CA
	.word dat_11_A1D3
	.word dat_11_A1DC
	.word dat_11_A1E5
	.word dat_11_A1EE
	.word dat_11_A1F7
	.byte $00, $00, $00, $A2
dat_11_A074:
	.byte $60, $40, $80, $80, $80, $40, $60, $00, $F0
dat_11_A07D:
	.byte $60, $80, $80, $80, $60, $60, $00, $00, $00
dat_11_A086:
	.byte $A0, $80, $60, $50, $40, $60, $70, $80, $60
dat_11_A08F:
	.byte $40, $60, $80, $80, $60, $80, $40, $00, $00
dat_11_A098:
	.byte $60, $40, $40, $A0, $20, $40, $80, $00, $00
dat_11_A0A1:
	.byte $40, $60, $80, $20, $60, $60, $00, $00, $00
dat_11_A0AA:
	.byte $30, $50, $50, $50, $50, $70, $70, $90, $50
dat_11_A0B3:
	.byte $50, $70, $50, $70, $00, $00, $00, $00, $00, $80, $60, $00, $00, $00, $00, $00
	.byte $00, $F0
dat_11_A0C5:
	.byte $01, $00, $00, $01, $00, $00, $01, $00, $00
dat_11_A0CE:
	.byte $00, $00, $00, $01, $00, $01, $00, $00, $00
dat_11_A0D7:
	.byte $00, $00, $00, $00, $00, $01, $01, $00, $01
dat_11_A0E0:
	.byte $00, $00, $00, $00, $00, $01, $01, $00, $00
dat_11_A0E9:
	.byte $00, $00, $01, $01, $01, $00, $01, $00, $00
dat_11_A0F2:
	.byte $00, $00, $00, $01, $00, $00, $00, $00, $00
dat_11_A0FB:
	.byte $00, $00, $00, $00, $00, $00, $01, $01, $01
dat_11_A104:
	.byte $00, $00, $00, $00, $00, $00, $00, $00, $00, $01, $00, $00, $00, $00, $00, $00
	.byte $00, $00
dat_11_A116:
	.byte $00, $40, $60, $60, $E0, $A0, $40, $00, $00
dat_11_A11F:
	.byte $40, $80, $C0, $00, $A0, $40, $00, $00, $00
dat_11_A128:
	.byte $40, $60, $A0, $20, $80, $20, $10, $80, $70
dat_11_A131:
	.byte $40, $60, $E0, $C0, $80, $00, $60, $00, $00
dat_11_A13A:
	.byte $40, $C0, $00, $00, $20, $60, $00, $00, $00
dat_11_A143:
	.byte $40, $80, $C0, $00, $E0, $40, $00, $00, $00
dat_11_A14C:
	.byte $40, $C0, $E0, $A0, $20, $E0, $C0, $A0, $80
dat_11_A155:
	.byte $80, $C0, $40, $80, $00, $00, $00, $00, $00, $60, $C0, $00, $00, $00, $00, $00
	.byte $00, $00
dat_11_A167:
	.byte $03, $04, $04, $04, $03, $05, $05, $00, $00
dat_11_A170:
	.byte $04, $03, $03, $04, $06, $06, $00, $00, $00
dat_11_A179:
	.byte $03, $04, $01, $01, $03, $03, $01, $04, $01
dat_11_A182:
	.byte $04, $04, $03, $03, $07, $07, $07, $00, $00
dat_11_A18B:
	.byte $04, $03, $04, $03, $03, $08, $08, $00, $00
dat_11_A194:
	.byte $04, $03, $04, $03, $09, $09, $00, $00, $00
dat_11_A19D:
	.byte $02, $02, $02, $04, $04, $03, $03, $03, $02
dat_11_A1A6:
	.byte $03, $03, $03, $04, $00, $00, $00, $00, $00, $0B, $0B, $00, $00, $00, $00, $00
	.byte $00, $00
dat_11_A1B8:
	.byte $00, $00, $00, $00, $00, $02, $07, $00, $00
dat_11_A1C1:
	.byte $00, $00, $00, $00, $02, $07, $00, $00, $00
dat_11_A1CA:
	.byte $00, $00, $05, $09, $00, $00, $00, $00, $00
dat_11_A1D3:
	.byte $00, $00, $07, $09, $03, $03, $07, $00, $00
dat_11_A1DC:
	.byte $00, $00, $0B, $07, $09, $04, $05, $00, $00
dat_11_A1E5:
	.byte $00, $00, $00, $0D, $02, $04, $00, $00, $00
dat_11_A1EE:
	.byte $00, $00, $00, $00, $00, $00, $00, $00, $00
dat_11_A1F7:
	.byte $00, $00, $00, $00, $06, $00, $00, $00, $00, $06, $06, $00, $00, $00, $00, $00
	.byte $00, $00, $03, $04, $05, $01, $03, $05, $01, $01, $00, $00, $00, $00, $00, $00
	.byte $00, $00
sub_11_A219:
	LDA World_Current
	ASL A
	TAX
	LDA dat_11_A010,X
	STA Temp_0A
	LDA dat_11_A011,X
	STA Temp_0B
	LDA dat_11_A024,X
	STA Temp_0C
	LDA dat_11_A025,X
	STA Temp_0D
	LDA dat_11_A038,X
	STA Temp_0E
	LDA dat_11_A039,X
	STA Temp_0F
	LDA dat_11_A04C,X
	STA Temp_08
	LDA dat_11_A04D,X
	STA Temp_09
	LDA dat_11_A060,X
	STA Temp_06
	LDA dat_11_A061,X
	STA Temp_07
	LDY #$08
	LDX World_Current
loc_11_A255:
	LDA (Temp_0A),Y
	STA ExtraObj_XFrac+6,Y
	LDA (Temp_0C),Y
	STA ExtraObj_Y,Y
	LDA (Temp_0E),Y
	STA ExtraObj_YFrac+7,Y
	LDA (Temp_08),Y
	STA ExtraObj_X+1,Y
	LDA (Temp_06),Y
	STA ExtraObj_XVel+2,Y
	CPY #$08
	BCS loc_11_A281
	LDA ExtraObj_X+1,Y
	CMP #$02
	BEQ loc_11_A2A5
	LDA $7DCE,X
	AND dat_62_83E4,Y
	BNE loc_11_A2A0
loc_11_A281:
	LDA $7957
	BEQ loc_11_A2A5
	LDA ExtraObj_X+1,Y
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
	STA ExtraObj_X+1,Y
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
	LDA Random_Bytes+1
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
	STA ExtraObj_XFrac+2
	LDA Objects_YHi+3
	AND #$7F
	JSR JumpTable_Dispatch
dat_11_A36A:
	.word $0000
	.word loc_11_A380
	.word loc_11_A3A3
	.word loc_11_A3B6
	.word loc_11_A3EC
	.word loc_11_A412
	.word loc_11_AC75
	.word loc_11_AC75
	.word loc_11_AC75
	.word loc_11_AC75
	.word loc_11_ACAC
loc_11_A380:
	LDA #<sub_30_CC37
	STA FarCall_Target
	LDA #>sub_30_CC37
	STA FarCall_Target+1
	LDA #.bank(sub_30_CC37)
	JSR FarCall_MapC000
	RTS
sub_11_A38E:
	LDA Objects_YHi+1
	BNE loc_11_A396
	LDA #$20
	STA Objects_YHi+1
loc_11_A396:
	LDY #$18
	DEC Objects_YHi+1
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
	INC Objects_YHi+3
loc_11_A3B3:
	JMP sub_10_CE86
loc_11_A3B6:
	LDA World_Current
	STA $03DB
	LDY #$08
	LDA #$00
loc_11_A3C0:
	STA ExtraObj_X+1,Y
	DEY
	BPL loc_11_A3C0
	LDA #$08
	STA World_Current
	LDA #$00
	STA $0722,X
	STA $0724,X
	INC Objects_YHi+3
	JMP sub_10_CE86
dat_11_A3D8:
	.byte $60, $40, $20, $40, $60, $80, $A0, $80, $00, $60
dat_11_A3E2:
	.byte $40, $60, $80, $A0, $C0, $A0, $80, $60, $00, $80
loc_11_A3EC:
	LDY $03DB
	LDX Player_Current
	LDA dat_11_A3E2,Y
	STA Objects_XHi+3,X
	LDA #$00
	STA Objects_XHi+1,X
	LDA #$09
	STA Music_Request
	LDX #$91
	STX CHRBank_Regs+4
	LDX #$08
	LDA #$00
loc_11_A409:
	STA ExtraObj_X+1,X
	DEX
	BPL loc_11_A409
	INC Objects_YHi+3
	RTS
loc_11_A412:
	LDA #$00
	STA $0713
	LDY $03DB
	LDX Player_Current
	LDA Player_XHi,X
	CLC
	ADC #$04
	STA Player_XHi,X
	CMP dat_11_A3D8,Y
	BNE loc_11_A43B
	LDA #$00
	STA Objects_YHi+4
	LDA Objects_YHi+3
	BPL loc_11_A435
	INC Objects_YHi+3
	BNE loc_11_A43B
loc_11_A435:
	LDA #$00
	STA Objects_YHi+1
	STA Objects_YHi+3
loc_11_A43B:
	JMP sub_10_CE86
loc_11_A43E:
	LDA $072E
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
	STA Objects_Var2+7
	LDA Objects_XHi+1,X
	STA Player_YHi
	LDA Objects_XHi+3,X
	STA Objects_YHi
	INC $072E
	JMP sub_10_CE86
loc_11_A465:
	JSR sub_11_A38E
	LDA Objects_YHi+1
	BNE loc_11_A474
	INC $072E
	LDA #$02
	STA Sound_RequestSFX
loc_11_A474:
	JMP sub_10_CE86
loc_11_A477:
	LDA #$01
	STA Temp_00
	JSR sub_11_A4B5
	LDA Objects_YHi+1
	CMP #$20
	BNE loc_11_A498
	LDA #$10
	STA $072B
	LDX Player_Current
	LDA #$00
	STA $073C,X
	STA Map_State
	STA $072E
	RTS
loc_11_A498:
	JSR sub_10_CE86
	LDX Player_Current
	LDA Player_XHi,X
	CLC
	ADC #$10
	STA Temp_00
	LDA Objects_XHi+3,X
	SEC
	SBC Scroll_X
	STA Temp_01
	LDA #$00
	STA Temp_02
	JMP loc_11_A4E3
dat_11_A4B3:
	.byte $FF, $01
sub_11_A4B5:
	LDA Frame_Counter
	AND #$01
	BNE loc_11_A4DC
	LDA Objects_YHi+1
	AND #$10
	LSR A
	LSR A
	LSR A
	LSR A
	TAY
	LDX Player_Current
	LDA Objects_Var2+7
	CLC
	ADC dat_11_A4B3,Y
	STA Objects_Var2+7
	INC Objects_YHi+1
	LDA Objects_YHi+1
	AND #$10
	BEQ loc_11_A4DC
	LDA Objects_Var2+7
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
	LDA Temp_00
	STA Sprite_RAM,Y
	LDA #$27
	STA Sprite_RAM+1,Y
	LDA #$23
	STA Sprite_RAM+2,Y
	LDA #$00
	STA Sprite_RAM+3,Y
	DEX
	BPL loc_11_A4E5
	LDX Temp_02
	LDA Objects_Var2+7
	STA Sprite_RAM+96
	STA Sprite_RAM+100
	LDA Temp_02
	BEQ loc_11_A524
	LDA $797A
	CMP #$F8
	BNE loc_11_A54B
	STA Sprite_RAM+132
	STA Sprite_RAM+136
	STA Sprite_RAM+140
	STA Sprite_RAM+144
	JMP loc_11_A54B
loc_11_A524:
	LDA Objects_YHi+1
	AND #$10
	BEQ loc_11_A54B
	LDA $797A
	STA Sprite_RAM+140
	STA Sprite_RAM+144
	SEC
	SBC #$10
	STA Sprite_RAM+132
	STA Sprite_RAM+136
	LDA Sprite_RAM+133
	CMP #$27
	BNE loc_11_A54B
	LDA #$F8
	STA Sprite_RAM+132
	STA Sprite_RAM+136
loc_11_A54B:
	LDA dat_11_A4DD,X
	STA Sprite_RAM+98
	STA Sprite_RAM+102
	LDA Temp_01
	STA Sprite_RAM+99
	CLC
	ADC #$08
	STA Sprite_RAM+103
	LDY dat_11_A4DF,X
	LDA Objects_YHi+1
	AND #$10
	BEQ loc_11_A56B
	LDY dat_11_A4E1,X
loc_11_A56B:
	STY Sprite_RAM+97
	INY
	INY
	STY Sprite_RAM+101
	LDA Objects_YHi+2
	BEQ loc_11_A58A
	STY Sprite_RAM+97
	DEY
	DEY
	STY Sprite_RAM+101
	LDA Sprite_RAM+98
	ORA #$40
	STA Sprite_RAM+98
	STA Sprite_RAM+102
loc_11_A58A:
	LDA Objects_Var2+7
	STA Sprite_RAM
	STA Sprite_RAM+4
	LDA #$01
	STA Sprite_RAM+1
	LDA #$0B
	STA Sprite_RAM+5
	LDA #$01
	STA Sprite_RAM+2
	STA Sprite_RAM+6
	STA Sprite_RAM+7
	LDA #$08
	STA Sprite_RAM+3
	LDA Temp_01
	AND #$80
	BEQ loc_11_A5BC
	LDA #$F0
	STA Sprite_RAM+3
	LDA #$F8
	STA Sprite_RAM+7
loc_11_A5BC:
	RTS
loc_11_A5BD:
	LDX Player_Current
	LDA Objects_XVel+7
	BNE loc_11_A61D
	LDY World_Current
	LDA Player_XHi,X
	SEC
	SBC dat_62_8342,Y
	STA Objects_YHi+6
	LDA Objects_XHi+3,X
	SEC
	SBC #$20
	STA Objects_X+1
	LDA #$00
	STA Objects_X+7
	STA Objects_X+2
	STA Objects_YHi+7
	LDA Objects_XHi+3,X
	CMP #$20
	BCS loc_11_A5F0
	LDA #$01
	STA Objects_X+7
	LDA #$FF
	EOR Objects_X+1
	TAY
	INY
	STY Objects_X+1
loc_11_A5F0:
	LDY World_Current
	LDA Player_XHi,X
	CMP dat_62_8342,Y
	BCS loc_11_A608
	LDA #$FF
	EOR Objects_YHi+6
	TAY
	INY
	STY Objects_YHi+6
	LDA Objects_X+7
	ORA #$02
	STA Objects_X+7
loc_11_A608:
	LDY #$04
loc_11_A60A:
	CLC
	LSR Objects_YHi+6
	ROR Objects_YHi+7
	CLC
	LSR Objects_X+1
	ROR Objects_X+2
	DEY
	BPL loc_11_A60A
	LDA #$20
	STA Objects_X+6
	INC Objects_XVel+7
loc_11_A61D:
	LDA #$80
	STA Sound_RequestSFX3
	LDA Objects_X+7
	AND #$01
	BEQ loc_11_A63E
	LDA Objects_X+3
	CLC
	ADC Objects_X+2
	STA Objects_X+3
	LDA Objects_XHi+3,X
	ADC Objects_X+1
	STA Objects_XHi+3,X
	LDA Objects_XHi+1,X
	ADC #$00
	STA Objects_XHi+1,X
	JMP loc_11_A651
loc_11_A63E:
	LDA Objects_X+3
	SEC
	SBC Objects_X+2
	STA Objects_X+3
	LDA Objects_XHi+3,X
	SBC Objects_X+1
	STA Objects_XHi+3,X
	LDA Objects_XHi+1,X
	SBC #$00
	STA Objects_XHi+1,X
loc_11_A651:
	LDA Objects_X+7
	AND #$02
	BEQ loc_11_A667
	LDA Player_X
	CLC
	ADC Objects_YHi+7
	STA Player_X
	LDA Player_XHi,X
	ADC Objects_YHi+6
	STA Player_XHi,X
	JMP loc_11_A674
loc_11_A667:
	LDA Player_X
	SEC
	SBC Objects_YHi+7
	STA Player_X
	LDA Player_XHi,X
	SBC Objects_YHi+6
	STA Player_XHi,X
loc_11_A674:
	DEC Objects_X+6
	BNE loc_11_A69C
loc_11_A678:
	LDA #$08
	STA Map_State
	LDX Player_Current
	LDA #$00
	STA Objects_XVel+7
	STA a:Objects_YHi+4,X
	STA $798B,X
	STA $798D,X
	LDA Player_XHi,X
	STA $7983,X
	LDA Objects_XHi+1,X
	STA $7985,X
	LDA Objects_XHi+3,X
	STA $7987,X
loc_11_A69C:
	JMP sub_10_CE86
loc_11_A69F:
	LDX Player_Current
	LDA Objects_XHi+3,X
	SEC
	SBC #$02
	STA Objects_XHi+3,X
	LDA Objects_XHi+1,X
	SBC #$00
	STA Objects_XHi+1,X
	LDA Objects_XHi+3,X
	SEC
	SBC Scroll_X
	BNE loc_11_A6C4
	LDA #$00
	STA $0722,X
	STA $0724,X
	STA $797D,X
	INC Map_State
loc_11_A6C4:
	LDA #$80
	STA Sound_RequestSFX3
	JSR sub_11_A6CF
	JMP sub_10_CE86
sub_11_A6CF:
	LDX Player_Current
	LDA Player_XHi,X
	STA Sprite_RAM
	STA Sprite_RAM+4
	LDA #$01
	STA Sprite_RAM+1
	LDA #$0B
	STA Sprite_RAM+5
	LDA #$00
	STA Sprite_RAM+2
	STA Sprite_RAM+6
	STA Sprite_RAM+7
	LDA #$08
	STA Sprite_RAM+3
	LDA Objects_XHi+3,X
	SEC
	SBC Scroll_X
	AND #$80
	BEQ loc_11_A707
	LDA #$F0
	STA Sprite_RAM+3
	LDA #$F8
	STA Sprite_RAM+7
loc_11_A707:
	RTS
loc_11_A708:
	LDX Player_Current
	LDA #$F0
	STA Objects_XHi+3,X
	LDY World_Current
	LDA dat_62_8342,Y
	STA Player_XHi,X
	INC Map_State
	JMP loc_11_A6C4
loc_11_A71D:
	LDX Player_Current
	LDA Objects_XHi+3,X
	SEC
	SBC #$02
	STA Objects_XHi+3,X
	CMP #$20
	BNE loc_11_A72E
	JMP loc_11_A678
loc_11_A72E:
	LDA #$80
	STA Sound_RequestSFX3
	JMP loc_11_A6C4
loc_11_A736:
	LDX Player_Current
	LDA Objects_XVel+7
	BEQ loc_11_A740
	JMP loc_11_A7FC
loc_11_A740:
	LDY #$08
loc_11_A742:
	LDA ExtraObj_X+1,Y
	BNE loc_11_A74D
loc_11_A747:
	DEY
	BPL loc_11_A742
	JMP loc_11_A765
loc_11_A74D:
	LDA Player_XHi,X
	CMP ExtraObj_XFrac+6,Y
	BNE loc_11_A747
	LDA Objects_XHi+1,X
	CMP ExtraObj_Y,Y
	BNE loc_11_A747
	LDA Objects_XHi+3,X
	CMP ExtraObj_YFrac+7,Y
	BNE loc_11_A747
	JMP loc_11_A747
loc_11_A765:
	LDA $7983,X
	SEC
	SBC Player_XHi,X
	STA Objects_YHi+6
	LDA $7985,X
	CMP Objects_XHi+1,X
	BEQ loc_11_A778
	BCS loc_11_A77F
	BCC loc_11_A793
loc_11_A778:
	LDA $7987,X
	CMP Objects_XHi+3,X
	BCC loc_11_A793
loc_11_A77F:
	LDA $7987,X
	SEC
	SBC Objects_XHi+3,X
	STA Objects_X+2
	LDA $7985,X
	SBC Objects_XHi+1,X
	STA Objects_X+1
	LDY #$00
	JMP loc_11_A7A4
loc_11_A793:
	LDA Objects_XHi+3,X
	SEC
	SBC $7987,X
	STA Objects_X+2
	LDA Objects_XHi+1,X
	SBC $7985,X
	STA Objects_X+1
	LDY #$01
loc_11_A7A4:
	STY Objects_X+7
	LDA #$00
	STA Objects_X+3
	STA Objects_YHi+7
	LDA $7983,X
	CMP Player_XHi,X
	BCS loc_11_A7C1
	LDA #$FF
	EOR Objects_YHi+6
	TAY
	INY
	STY Objects_YHi+6
	LDA Objects_X+7
	ORA #$02
	STA Objects_X+7
loc_11_A7C1:
	LDA Objects_X+1
	BNE loc_11_A7DF
	LDA Objects_XHi+3,X
	SEC
	SBC Scroll_X
	TAY
	LDA Objects_X+7
	AND #$01
	BNE loc_11_A7D9
	TYA
	CLC
	ADC Objects_X+2
	BCC loc_11_A7E5
	BCS loc_11_A7DF
loc_11_A7D9:
	TYA
	SEC
	SBC Objects_X+2
	BCS loc_11_A7E5
loc_11_A7DF:
	INC $072B
	JMP loc_11_A891
loc_11_A7E5:
	LDY #$04
loc_11_A7E7:
	CLC
	LSR Objects_YHi+6
	ROR Objects_YHi+7
	CLC
	LSR Objects_X+1
	ROR Objects_X+2
	ROR Objects_X+3
	DEY
	BPL loc_11_A7E7
	LDA #$20
	STA Objects_X+6
	INC Objects_XVel+7
loc_11_A7FC:
	LDA Objects_X+6
	BEQ loc_11_A859
	LDA #$80
	STA Sound_RequestSFX3
	LDA Objects_X+7
	AND #$01
	BNE loc_11_A821
	LDA Objects_X+4
	CLC
	ADC Objects_X+3
	STA Objects_X+4
	LDA Objects_XHi+3,X
	ADC Objects_X+2
	STA Objects_XHi+3,X
	LDA Objects_XHi+1,X
	ADC Objects_X+1
	STA Objects_XHi+1,X
	JMP loc_11_A834
loc_11_A821:
	LDA Objects_X+4
	SEC
	SBC Objects_X+3
	STA Objects_X+4
	LDA Objects_XHi+3,X
	SBC Objects_X+2
	STA Objects_XHi+3,X
	LDA Objects_XHi+1,X
	SBC Objects_X+1
	STA Objects_XHi+1,X
loc_11_A834:
	LDA Objects_X+7
	AND #$02
	BNE loc_11_A84A
	LDA Player_X
	CLC
	ADC Objects_YHi+7
	STA Player_X
	LDA Player_XHi,X
	ADC Objects_YHi+6
	STA Player_XHi,X
	JMP loc_11_A857
loc_11_A84A:
	LDA Player_X
	SEC
	SBC Objects_YHi+7
	STA Player_X
	LDA Player_XHi,X
	SBC Objects_YHi+6
	STA Player_XHi,X
loc_11_A857:
	DEC Objects_X+6
loc_11_A859:
	JSR sub_10_CE86
	LDA Objects_X+6
	ORA $053D
	ORA $0710
	BNE loc_11_A890
	LDA #$0B
	STA $072B
	LDX Player_Current
	LDA Player_XHi,X
	STA $797B,X
	LDA Objects_XHi+1,X
	STA $797D,X
	LDA Objects_XHi+3,X
	STA $797F,X
	LDA $798B,X
	STA $0722,X
	LDA $798D,X
	STA $0724,X
	LDA #$00
	STA Objects_XVel+7
	STA $073C,X
loc_11_A890:
	RTS
loc_11_A891:
	LDX Player_Current
	LDA Objects_X+7
	AND #$01
	BEQ loc_11_A8B1
	LDA Objects_XHi+3,X
	SEC
	SBC #$02
	STA Objects_XHi+3,X
	LDA Objects_XHi+1,X
	SBC #$00
	STA Objects_XHi+1,X
	LDA Objects_XHi+3,X
	SEC
	SBC Scroll_X
	BEQ loc_11_A8C7
	JMP loc_11_A8D6
loc_11_A8B1:
	LDA Objects_XHi+3,X
	CLC
	ADC #$02
	STA Objects_XHi+3,X
	LDA Objects_XHi+1,X
	ADC #$00
	STA Objects_XHi+1,X
	LDA Objects_XHi+3,X
	SEC
	SBC Scroll_X
	CMP #$F0
	BNE loc_11_A8D6
loc_11_A8C7:
	LDA $798B,X
	STA $0722,X
	LDA $798D,X
	STA $0724,X
	INC $072B
loc_11_A8D6:
	LDA #$80
	STA Sound_RequestSFX3
	JSR sub_11_A6CF
	JMP sub_10_CE86
loc_11_A8E1:
	LDX Player_Current
	LDA $7983,X
	STA Player_XHi,X
	LDA $7985,X
	STA Objects_XHi+1,X
	LDA Objects_X+7
	AND #$01
	BEQ loc_11_A90E
	LDY #$F0
	LDA Scroll_X
	BEQ loc_11_A909
	LDA $7987,X
	CLC
	ADC Scroll_X
	LDA $7985,X
	ADC #$00
	STA Objects_XHi+1,X
	LDY #$70
loc_11_A909:
	STY Objects_XHi+3,X
	JMP loc_11_A923
loc_11_A90E:
	LDA Scroll_X
	BEQ loc_11_A91F
	LDA $7987,X
	SEC
	SBC Scroll_X
	LDA $7985,X
	SBC #$00
	STA Objects_XHi+1,X
loc_11_A91F:
	LDA Scroll_X
	STA Objects_XHi+3,X
loc_11_A923:
	LDA #$80
	STA Sound_RequestSFX3
	INC $072B
	JMP loc_11_A8D6
loc_11_A92E:
	LDX Player_Current
	LDA Objects_X+7
	AND #$01
	BEQ loc_11_A94E
	LDA Objects_XHi+3,X
	SEC
	SBC #$02
	STA Objects_XHi+3,X
	LDA Objects_XHi+1,X
	SBC #$00
	STA Objects_XHi+1,X
	LDA Objects_XHi+3,X
	CMP $7987,X
	BEQ loc_11_A962
	JMP loc_11_A97D
loc_11_A94E:
	LDA Objects_XHi+3,X
	CLC
	ADC #$02
	STA Objects_XHi+3,X
	LDA Objects_XHi+1,X
	ADC #$00
	STA Objects_XHi+1,X
	LDA Objects_XHi+3,X
	CMP $7987,X
	BNE loc_11_A97D
loc_11_A962:
	LDA #$0B
	STA $072B
	LDA Player_XHi,X
	STA $797B,X
	LDA Objects_XHi+1,X
	STA $797D,X
	LDA Objects_XHi+3,X
	STA $797F,X
	LDA #$00
	STA Objects_XVel+7
	STA $073C,X
loc_11_A97D:
	JMP loc_11_A8D6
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
	LDA Frame_Counter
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
	STA Sound_RequestSFX6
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
	LDA Objects_XHi+1,X
	ASL A
	TAY
	LDA dat_62_8000,Y
	CLC
	ADC #$F0
	STA TileMem_Ptr
	LDA dat_62_8001,Y
	ADC #$00
	STA TileMem_Ptr+1
	LDA Objects_XHi+3,X
	LSR A
	LSR A
	LSR A
	LSR A
	ORA Player_XHi,X
	TAY
	LDA (TileMem_Ptr),Y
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
	STA (TileMem_Ptr),Y
	STA $E5
	TYA
	PHA
	JSR sub_11_B4D8
	LDA $0786
	AND #$30
	STA $7C1B
	LDY Player_Current
	LDX Objects_XHi+3,Y
	LDA a:Player_XHi,Y
	JSR sub_11_AB48
	PLA
	TAY
	JSR sub_10_D5B7
	JMP loc_11_AAC9
loc_11_AA83:
	LDX Player_Current
	LDA Player_XHi,X
	STA Temp_00
	LDA Objects_XHi+3,X
	STA Temp_01
	LDY $20
	CPY #$07
	BCC loc_11_AAC3
	LDA Temp_00
	STA Sprite_RAM+96
	STA Sprite_RAM+100
	DEY
	TYA
	ASL A
	TAY
	LDA dat_11_A980,Y
	STA Sprite_RAM+97
	STA Sprite_RAM+101
	LDA #$03
	STA Sprite_RAM+98
	LDA #$43
	STA Sprite_RAM+102
	LDA Temp_01
	SEC
	SBC Scroll_X
	STA Sprite_RAM+99
	ORA #$08
	STA Sprite_RAM+103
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
	LDA ExtraObj_X+1,Y
	BEQ loc_11_AAF1
	LDA ExtraObj_XFrac+6,Y
	STA Temp_00
	CMP Player_XHi,X
	BNE loc_11_AAF1
	LDA ExtraObj_Y,Y
	CMP Objects_XHi+1,X
	BNE loc_11_AAF1
	LDA ExtraObj_YFrac+7,Y
	STA Temp_01
	CMP Objects_XHi+3,X
	BEQ loc_11_AAF7
loc_11_AAF1:
	DEY
	BPL loc_11_AAD3
	JMP loc_11_AB37
loc_11_AAF7:
	STY Objects_YVel+7
	LDA $20
	BNE loc_11_AB02
	LDA #$80
	STA Sound_RequestSFX
loc_11_AB02:
	LDA Frame_Counter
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
	LDA ExtraObj_X+1,Y
	CMP #$03
	BEQ loc_11_AB2B
	CMP #$04
	BNE loc_11_AB2E
loc_11_AB2B:
	INC $045F
loc_11_AB2E:
	LDA #$00
	STA ExtraObj_X+1,Y
	STA $20
	STA Objects_YVel+7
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
	LDX PPU_BufferLen
	LDA Temp_0E
	STA PPU_Buffer,X
	STA PPU_Buffer+5,X
	LDA Temp_0F
	STA PPU_Buffer+1,X
	CLC
	ADC #$20
	STA PPU_Buffer+6,X
	LDA #$02
	STA PPU_Buffer+2,X
	STA PPU_Buffer+7,X
	JSR sub_10_D578
	LDX PPU_BufferLen
	LDA Temp_00
	STA PPU_Buffer+3,X
	LDA Temp_01
	STA PPU_Buffer+8,X
	LDA Temp_02
	STA PPU_Buffer+4,X
	LDA Temp_03
	STA PPU_Buffer+9,X
	LDA #$00
	STA PPU_Buffer+10,X
	LDA PPU_BufferLen
	CLC
	ADC #$0A
	STA PPU_BufferLen
	RTS
sub_11_AB92:
	LDA Temp_00
	SEC
	SBC #$08
	STA Sprite_RAM+96
	STA Sprite_RAM+100
	STA Sprite_RAM+104
	STA Sprite_RAM+108
	CLC
	ADC #$10
	STA Sprite_RAM+112
	STA Sprite_RAM+116
	STA Sprite_RAM+120
	STA Sprite_RAM+124
	LDY #$00
	LDA Temp_01
	SEC
	SBC Scroll_X
	SEC
	SBC #$08
loc_11_ABBC:
	STA Sprite_RAM+99,Y
	STA Sprite_RAM+115,Y
	CLC
	ADC #$08
	INY
	INY
	INY
	INY
	CPY #$10
	BNE loc_11_ABBC
	LDA #$03
	STA Sprite_RAM+98
	STA Sprite_RAM+102
	LDA #$43
	STA Sprite_RAM+106
	STA Sprite_RAM+110
	LDA #$83
	STA Sprite_RAM+114
	STA Sprite_RAM+118
	LDA #$C3
	STA Sprite_RAM+122
	STA Sprite_RAM+126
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
	STA Sprite_RAM+97
	STA Sprite_RAM+109
	STA Sprite_RAM+113
	STA Sprite_RAM+125
	LDA dat_11_A981,X
	STA Sprite_RAM+101
	STA Sprite_RAM+105
	STA Sprite_RAM+117
	STA Sprite_RAM+121
	RTS
loc_11_AC1E:
	LDA a:Objects_YHi+3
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
	LDA #<sub_10_D72E
	STA FarCall_Target
	LDA #>sub_10_D72E
	STA FarCall_Target+1
	LDA #$0C
	JSR FarCall_MapA000
	LDA $7C1B
	BEQ loc_11_AC61
	LDA $045F
	CMP $0460
	BNE loc_11_AC61
	LDA #$82
	STA a:Objects_YHi+3
	LDA #$04
	STA Sound_RequestSFX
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
loc_11_AC75:
	LDA $072B
	CMP #$0D
	BEQ loc_11_AC82
	CMP #$09
	BEQ loc_11_AC82
	BNE loc_11_ACA9
loc_11_AC82:
	LDA #$00
	STA $20
	LDA #$01
	LDY Objects_YHi+3
	CPY #$86
	BNE loc_11_AC95
	LDA #$08
	STA Sound_RequestSFX3
	LDA #$00
loc_11_AC95:
	STA $0711
	LDA Objects_YHi+3
	AND #$7F
	SEC
	SBC #$05
	STA $0741
	LDA #$08
	STA $072B
	INC Objects_YHi+3
loc_11_ACA9:
	JMP sub_10_CE86
loc_11_ACAC:
	LDA #$0C
	STA $072B
	LDY dat_10_D4D0
loc_11_ACB4:
	LDA $7D4E,Y
	ORA #$20
	STA $7D4E,Y
	INY
	CPY dat_10_D4D1
	BNE loc_11_ACB4
	JMP loc_11_A435
; No caller found.
sub_11_ACC5:
	LDY #$02
loc_11_ACC7:
	LDA ExtraObj_X+1,Y
	BEQ loc_11_ACD0
	INY
	JMP loc_11_ACC7
loc_11_ACD0:
	RTS
dat_11_ACD1:
	.byte $00, $00, $00, $00, $00, $20, $20, $20, $20, $20, $00, $20
sub_11_ACDD:
	LDA $7973
	BNE loc_11_AD12
	LDY #$08
	STY Temp_0C
	LDA $072B
	CMP #$0B
	BNE loc_11_AD04
	LDA ExtraObj_XFrac+1
	BNE loc_11_AD04
loc_11_ACF2:
	LDA ExtraObj_X+1,Y
	BEQ loc_11_ACFE
	TAX
	LDA dat_11_ACD1,X
	STA $053C,Y
loc_11_ACFE:
	DEY
	BPL loc_11_ACF2
	INC ExtraObj_XFrac+1
loc_11_AD04:
	LDX Temp_0C
	LDA ExtraObj_X+1,X
	BEQ loc_11_AD0E
	JSR sub_11_AD13
loc_11_AD0E:
	DEC Temp_0C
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
	LDA ExtraObj_X+1,X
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
	LDA ExtraObj_X+1,X
	TXA
	AND #$01
	STA Temp_0F
	LDA $053C
	AND #$10
	LSR A
	LSR A
	LSR A
	LSR A
	STA $052D,X
	LDA Temp_0F
	BEQ loc_11_ADB1
	EOR $052D,X
	STA $052D,X
loc_11_ADB1:
	LDA Temp_0F
	ASL A
	ASL A
	ASL A
	ASL A
	STA Temp_0F
	LDA $053C
	AND #$1F
	EOR Temp_0F
	TAY
	LDA ExtraObj_YFrac+7,X
	CLC
	ADC dat_11_AD4C,Y
	STA Objects_Timer+7,X
	LDA Objects_TimerHold+6,X
	ADC dat_11_AD6C,Y
	STA Objects_TimerHold+6,X
loc_11_ADD4:
	RTS
loc_11_ADD5:
	CMP #$0B
	BNE loc_11_ADD4
	LDA $049F
	BNE loc_11_AE4D
	LDY Temp_0C
	LDX #$01
loc_11_ADE2:
	LDA Player_XHi,X
	CMP $0500,Y
	BNE loc_11_AE09
	LDA Objects_XHi+1,X
	CMP Objects_TimerHold+6,Y
	BNE loc_11_AE09
	LDA Objects_XHi+3,X
	CMP Objects_Timer+7,Y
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
	LDA Random_Bytes+1,Y
	AND #$03
	JSR sub_11_AEE0
loc_11_AE1B:
	LDY Temp_0C
	LDA ExtraObj_X+1,Y
	BEQ loc_11_AE4D
	LDA Frame_Counter
	AND #$0F
	BNE loc_11_AE2D
	LDA #$10
	STA Sound_RequestSFX3
loc_11_AE2D:
	LDX $052D,Y
	LDA $0500,Y
	CLC
	ADC dat_11_AD40,X
	STA $0500,Y
	LDA Objects_Timer+7,Y
	CLC
	ADC dat_11_AD44,X
	STA Objects_Timer+7,Y
	LDA Objects_TimerHold+6,Y
	ADC dat_11_AD48,X
	STA Objects_TimerHold+6,Y
loc_11_AE4D:
	LDX Temp_0C
	JSR sub_11_AEA1
	DEC $053C,X
	BNE loc_11_AE87
	LDA $049F
	BNE loc_11_AE87
	LDY #$0D
loc_11_AE5E:
	CPY Temp_0C
	BEQ loc_11_AE84
	LDA ExtraObj_X+1,Y
	BEQ loc_11_AE84
	LDA $053C,Y
	BNE loc_11_AE84
	LDA $0500,Y
	CMP $0500,X
	BNE loc_11_AE84
	LDA Objects_TimerHold+6,Y
	CMP Objects_TimerHold+6,X
	BNE loc_11_AE84
	LDA Objects_Timer+7,Y
	CMP Objects_Timer+7,X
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
; No caller found.
sub_11_AE97:
	LDA $072B
	CMP #$0B
	BNE loc_11_AE96
	JMP loc_11_AE4D
sub_11_AEA1:
	LDA Objects_Timer+7,X
	STA ExtraObj_YFrac+7,X
	LDA Objects_TimerHold+6,X
	STA ExtraObj_Y,X
	RTS
LevelGen_B11_Variable_Data1:
	.byte $00, $00, $10, $F0, $00, $00, $20, $E0
LevelGen_B11_Variable_Data2:
	.byte $10, $F0, $00, $00, $20, $E0, $00, $00
LevelGen_B11_Variable_Data3:
	.byte $00, $FF, $00, $00, $00, $FF, $00
LevelGen_B11_Variable_Data4:
	.byte $00, $40, $41, $00, $01, $BB, $B4, $BC, $E8, $5F, $DF, $60, $80, $81, $C0, $C1
	.byte $EE, $E5, $6A, $65, $63, $5E
LevelGen_B11_Variable_Data5:
	.byte $5D, $50, $E0, $C9, $66
sub_11_AEE0:
	STA Temp_00
	LDA #$04
	STA Temp_01
loc_11_AEE6:
	LDY Temp_0C
	DEC Temp_00
	LDA Random_Bytes+1,Y
	ASL A
	BCC loc_11_AEF4
	INC Temp_00
	INC Temp_00
loc_11_AEF4:
	LDA Temp_00
	AND #$03
	STA Temp_00
	EOR $052D,Y
	CMP #$01
	BEQ loc_11_AEE6
	DEC Temp_01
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
	STA Temp_00
loc_11_AF16:
	LDX Temp_00
	JSR LevelGen_B11_Variable_Sub1
	LDA Temp_00
	ASL A
	TAX
	LDA dat_10_D1B6,X
	STA Temp_0E
	LDA dat_10_D1B7,X
	STA Temp_0F
	LDY Temp_02
	LDA (TileMem_Ptr),Y
	LDY #$0C
loc_11_AF2F:
	CMP (Temp_0E),Y
	BEQ loc_11_AF38
	DEY
	BPL loc_11_AF2F
	BMI loc_11_AEE6
loc_11_AF38:
	LDY Temp_0C
	LDA Temp_00
	CLC
	ADC #$04
	TAX
	JSR LevelGen_B11_Variable_Sub1
	LDY Temp_02
	LDA (TileMem_Ptr),Y
	LDY #$16
loc_11_AF49:
	CMP LevelGen_B11_Variable_Data4,Y
	BNE loc_11_AF51
	JMP loc_11_AEE6
loc_11_AF51:
	DEY
	BNE loc_11_AF49
	LDX Temp_0C
	LDY #$04
loc_11_AF58:
	CMP LevelGen_B11_Variable_Data5,Y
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
	LDA Temp_00
	STA $052D,X
	RTS
LevelGen_B11_Variable_Sub1:
	LDA $0500,Y
	CLC
	ADC LevelGen_B11_Variable_Data1,X
	STA Temp_02
	LDA Objects_Timer+7,Y
	CLC
	ADC LevelGen_B11_Variable_Data2,X
	STA Temp_03
	LDA Objects_TimerHold+6,Y
	ADC LevelGen_B11_Variable_Data3,X
	ASL A
	TAX
	LDA dat_62_8000,X
	CLC
	ADC #$F0
	STA TileMem_Ptr
	LDA dat_62_8001,X
	ADC #$00
	STA TileMem_Ptr+1
	LDA Temp_03
	LSR A
	LSR A
	LSR A
	LSR A
	ORA Temp_02
	STA Temp_02
	RTS
dat_11_AFB2:
	.byte $08, $60, $10, $58, $18, $50, $20, $48, $28, $40, $30, $38
sub_11_AFBE:
	JSR sub_11_ACDD
	JSR sub_11_B612
	LDA #$0D
	STA Temp_0C
	INC $04A1
	LDA $04A1
	CMP #$0B
	BCC loc_11_AFD7
	LDA #$00
	STA $04A1
loc_11_AFD7:
	LDA #$00
	STA Temp_05
	LDY Temp_0C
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
	STA Temp_05
loc_11_AFF1:
	LDX Temp_0C
	LDA Objects_SpriteOffset+2,X
	BEQ loc_11_AFFB
	JSR sub_11_B010
loc_11_AFFB:
	DEC Temp_0C
	BPL loc_11_AFD7
loc_11_AFFF:
	LDA $072B
	CMP #$0D
	BNE loc_11_B00F
	LDA Frame_Counter
	AND #$03
	BNE loc_11_B00F
	INC $053C
loc_11_B00F:
	RTS
sub_11_B010:
	LDA ExtraObj_X+1,X
	BEQ loc_11_B00F
	CPX Objects_YVel+7
	BNE loc_11_B01E
	CPX #$00
	BEQ loc_11_B01E
	RTS
loc_11_B01E:
	LDY Temp_05
	LDA $0500,X
	STA Sprite_RAM+152,Y
	STA Sprite_RAM+156,Y
	LDA Objects_Timer+7,X
	SEC
	SBC Scroll_X
	STA Sprite_RAM+155,Y
	CLC
	ADC #$08
	STA Sprite_RAM+159,Y
	LDX Temp_0C
	LDA ExtraObj_X+1,X
	STA Temp_07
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
	LDX Temp_0C
	LDA Frame_Counter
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
	LDY ExtraObj_X+1,X
	CPY #$03
	BEQ loc_11_B084
	CPY #$04
	BNE loc_11_B087
loc_11_B084:
	CLC
	ADC #$10
loc_11_B087:
	LDY Temp_05
	STA Sprite_RAM+153,Y
	CLC
	ADC #$02
	STA Sprite_RAM+157,Y
	LDA #$02
	LDY ExtraObj_X+1,X
	CPY #$03
	BNE loc_11_B09D
	LDA #$01
loc_11_B09D:
	LDY Temp_05
	STA Sprite_RAM+154,Y
	STA Sprite_RAM+158,Y
	LDA Pad_PressedNow
	BPL loc_11_B0BB
	JSR sub_11_B1FF
	BCC loc_11_B0BB
	LDA StatusBar_Step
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
	LDX Temp_0C
	LDA Music_Segment
	CMP #$0E
	BNE loc_11_B108
	LDA Frame_Counter
	AND #$0F
	BNE loc_11_B0EC
	INC $052D,X
loc_11_B0EC:
	LDY $052D,X
	LDA dat_11_B0BC,Y
	PHA
	LDY Temp_05
	AND #$3F
	ORA #$81
	STA Sprite_RAM+153,Y
	CLC
	ADC #$02
	STA Sprite_RAM+157,Y
	PLA
	AND #$C0
	JMP loc_11_B126
loc_11_B108:
	LDA #$00
	STA $052D,X
	LDY Temp_05
	LDA Frame_Counter
	AND #$20
	LSR A
	LSR A
	LSR A
	CLC
	ADC #$81
	STA Sprite_RAM+153,Y
	CLC
	ADC #$02
	STA Sprite_RAM+157,Y
	LDA Frame_Counter
	AND #$40
loc_11_B126:
	ORA #$01
	STA Sprite_RAM+154,Y
	STA Sprite_RAM+158,Y
	AND #$40
	BEQ loc_11_B140
	LDA Sprite_RAM+153,Y
	PHA
	LDA Sprite_RAM+157,Y
	STA Sprite_RAM+153,Y
	PLA
	STA Sprite_RAM+157,Y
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
	LDX Temp_0C
	LDA ExtraObj_X+1,X
	SEC
	SBC #$05
	ASL A
	ASL A
	STA Temp_00
	LDA $053C,X
	LSR A
	LDY $072B
	CPY #$0D
	BNE loc_11_B180
	LDA $053C
loc_11_B180:
	AND #$02
	CLC
	ADC Temp_00
	TAX
	LDY Temp_05
	LDA dat_11_B143,X
	STA Sprite_RAM+153,Y
	LDA dat_11_B144,X
	STA Sprite_RAM+157,Y
	LDX Temp_0C
	LDA ExtraObj_X+1,X
	SEC
	SBC #$05
	TAX
	LDA dat_11_B15F,X
	STA Sprite_RAM+154,Y
	LDA dat_11_B15F,X
	STA Sprite_RAM+158,Y
	LDX Temp_0C
	LDA $052D,X
	BNE loc_11_B1D2
	LDA Sprite_RAM+157,Y
	CMP Sprite_RAM+153,Y
	BEQ loc_11_B1D2
	LDX Sprite_RAM+153,Y
	STA Sprite_RAM+153,Y
	TXA
	STA Sprite_RAM+157,Y
	LDA Sprite_RAM+154,Y
	EOR #$40
	STA Sprite_RAM+154,Y
	LDA Sprite_RAM+158,Y
	EOR #$40
	STA Sprite_RAM+158,Y
loc_11_B1D2:
	JSR sub_11_B1F8
	BCC loc_11_B1F7
	LDX Player_Current
	LDA #$00
	STA $073C,X
	STA Map_State
	LDA ExtraObj_X+1,Y
	STA $1E
	LDA ExtraObj_XVel+2,Y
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
	LDA Objects_YHi+3
	BNE loc_11_B229
	LDY Temp_0C
	LDA Map_DrawStage
	BNE loc_11_B229
	LDA $0710
	BNE loc_11_B229
	LDX Player_Current
	LDA ExtraObj_XFrac+6,Y
	CMP Player_XHi,X
	BNE loc_11_B229
	LDA ExtraObj_Y,Y
	CMP Objects_XHi+1,X
	BNE loc_11_B229
	LDA ExtraObj_YFrac+7,Y
	CMP Objects_XHi+3,X
	BNE loc_11_B229
	SEC
	RTS
loc_11_B229:
	CLC
	RTS
; No caller found.
sub_11_B22B:
	LDX Player_Current
	LDA Objects_XHi+7,X
	EOR #$03
	CMP #$03
	BNE loc_11_B238
	EOR #$0F
loc_11_B238:
	STA Objects_XHi+7,X
	RTS
sub_11_B23B:
	LDA a:Objects_YHi+3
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
	STA Sound_RequestSFX6
	LDX #$07
loc_11_B268:
	LDA dat_11_B247,X
	STA Objects_ScreenY+7,X
	DEX
	BPL loc_11_B268
	LDX Objects_XVel+6
	BNE loc_11_B27C
	LDA #$80
	STA $B1
	STA Objects_ScreenX+6
	BNE loc_11_B2CF
loc_11_B27C:
	CPX #$01
	BNE loc_11_B29B
	LDX Player_Current
	LDA Objects_XHi+3,X
	CLC
	ADC Scroll_X
	STA $B1
	LDA Player_XHi,X
	STA Objects_ScreenX+6
	LDA #$86
	STA $03C4
	LDA #$D0
	STA $03C5
	JMP loc_11_B2B5
loc_11_B29B:
	LDA #$88
	STA $B1
	LDA #$5C
	STA Objects_ScreenX+6
	LDX Player_Current
	LDA Objects_XHi+3,X
	CLC
	ADC Scroll_X
	STA $03C4
	LDA Player_XHi,X
	STA $03C5
	INC Objects_YHi+3
loc_11_B2B5:
	LDX $B1
	LDA $03C4
	JSR sub_11_B4A6
	STA Objects_ScreenX+3
	STX $03C2
	LDX Objects_ScreenX+6
	LDA $03C5
	JSR sub_11_B4A6
	STA Objects_ScreenY+5
	STX $03C3
loc_11_B2CF:
	LDA #$00
	STA Objects_ScreenY+2
	STA Objects_ScreenY+4
	STA Player_ScreenX
	LDA #$11
	STA Objects_ScreenY+3
	LDA #$09
	STA Player_ScreenY
	INC a:Objects_YHi+3
	LDX Objects_XVel+6
	CPX #$02
	BEQ loc_11_B2EB
	JMP sub_10_CE86
loc_11_B2EB:
	RTS
; No caller found.
sub_11_B2EC:
	JMP loc_11_B363
loc_11_B2EF:
	LDA Objects_ScreenY+4
	BNE loc_11_B303
	LDA Player_ScreenX
	CLC
	ADC #$04
	CMP #$5F
	BCS loc_11_B2FF
	JMP loc_11_B361
loc_11_B2FF:
	LDA #$01
	STA Objects_ScreenY+4
loc_11_B303:
	LDA Objects_XVel+6
	BEQ loc_11_B343
	LDA $B1
	CMP $03C4
	BCS loc_11_B31A
	ADC $03C2
	TAX
	DEC Objects_ScreenX+3
	BMI loc_11_B323
	INX
	JMP loc_11_B323
loc_11_B31A:
	SBC $03C2
	TAX
	DEC Objects_ScreenX+3
	BMI loc_11_B323
	DEX
loc_11_B323:
	STX $B1
	LDA Objects_ScreenX+6
	CMP $03C5
	BCS loc_11_B338
	ADC $03C3
	TAX
	DEC Objects_ScreenY+5
	BMI loc_11_B341
	INX
	JMP loc_11_B341
loc_11_B338:
	SBC $03C3
	TAX
	DEC Objects_ScreenY+5
	BMI loc_11_B341
	DEX
loc_11_B341:
	STX Objects_ScreenX+6
loc_11_B343:
	LDA Player_ScreenX
	SEC
	SBC #$04
	BNE loc_11_B361
	LDA #$00
	STA a:Objects_YHi+3
	STA Objects_ScreenY+4
	LDA Objects_XVel+6
	CMP #$02
	BEQ loc_11_B357
loc_11_B357:
	LDX Objects_XVel+6
	CPX #$02
	BEQ loc_11_B360
	JMP sub_10_CE86
loc_11_B360:
	RTS
loc_11_B361:
	STA Player_ScreenX
loc_11_B363:
	LDA Objects_ScreenY+1
	CLC
	ADC #$20
	STA Objects_ScreenY+1
	BCC loc_11_B378
	LDA Objects_ScreenY+2
	EOR #$01
	STA Objects_ScreenY+2
	TAX
	LDA dat_11_B25F,X
	STA Objects_ScreenY+3
loc_11_B378:
	LDY #$00
	LDX #$07
	LDA Objects_ScreenX+4
	CLC
	ADC #$70
	STA Objects_ScreenX+4
	BCC loc_11_B387
	LDY #$01
loc_11_B387:
	STY Objects_ScreenX+7
loc_11_B389:
	LDA Objects_ScreenY+7,X
	CLC
	ADC Objects_ScreenX+7
	AND #$1F
	STA Objects_ScreenY+7,X
	JSR sub_11_B3A5
	JSR sub_11_B45C
	DEX
	BPL loc_11_B389
	LDX Objects_XVel+6
	CPX #$02
	BEQ loc_11_B3A4
	JMP sub_10_CE86
loc_11_B3A4:
	RTS
sub_11_B3A5:
	LDA Objects_ScreenY+7,X
	AND #$0F
	TAY
	LDA dat_11_B24F,Y
	STA Temp_00
	LDA Player_ScreenX
	LDY Player_ScreenY
	JSR sub_11_B43D
	LDA Objects_ScreenY+7,X
	AND #$18
	CMP #$10
	BCC loc_11_B3C9
	LDA #$FF
	STA Temp_00
	LDA $B1
	SBC Temp_02
	JMP loc_11_B3D1
loc_11_B3C9:
	LDA #$01
	STA Temp_00
	LDA $B1
	ADC Temp_02
loc_11_B3D1:
	STA Objects_Var1+1,X
	STA Temp_06
	LDA $B1
	STA Temp_07
	JSR sub_11_B486
	LDA Temp_05
	BMI loc_11_B432
	LDA Objects_Var1+1,X
	CLC
	ADC #$08
	STA Temp_09
	STA Temp_06
	JSR sub_11_B486
	LDA Temp_05
	BMI loc_11_B432
	LDA Objects_ScreenY+7,X
	CLC
	ADC #$08
	AND #$0F
	TAY
	LDA dat_11_B24F,Y
	STA Temp_00
	LDA Player_ScreenX
	LDY Player_ScreenY
	JSR sub_11_B43D
	LDA Objects_ScreenY+7,X
	SEC
	SBC #$08
	AND #$18
	CMP #$10
	BCC loc_11_B41A
	LDA #$FF
	STA Temp_00
	LDA Objects_ScreenX+6
	SBC Temp_02
	JMP loc_11_B422
loc_11_B41A:
	LDA #$01
	STA Temp_00
	LDA Objects_ScreenX+6
	ADC Temp_02
loc_11_B422:
	STA Objects_Y,X
	STA Temp_06
	LDA Objects_ScreenX+6
	STA Temp_07
	JSR sub_11_B486
	LDA Temp_05
	BMI loc_11_B432
	RTS
loc_11_B432:
	LDA #$F8
	STA Objects_Y,X
	LDA #$00
	STA Objects_Var1+1,X
	STA Temp_09
	RTS
sub_11_B43D:
	STA Temp_01
	LDA #$00
	STA Temp_02
	STA Temp_03
loc_11_B445:
	ASL Temp_03
	ROL Temp_02
	ASL Temp_00
	BCC loc_11_B458
	LDA Temp_03
	CLC
	ADC Temp_01
	STA Temp_03
	BCC loc_11_B458
	INC Temp_02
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
	LDA Objects_Y,X
	STA Sprite_RAM+152,Y
	STA Sprite_RAM+156,Y
	LDA Objects_ScreenY+3
	STA Sprite_RAM+153,Y
	STA Sprite_RAM+157,Y
	LDA #$03
	STA Sprite_RAM+154,Y
	LDA #$C3
	STA Sprite_RAM+158,Y
	LDA Objects_Var1+1,X
	STA Sprite_RAM+155,Y
	LDA Temp_09
	STA Sprite_RAM+159,Y
	RTS
sub_11_B486:
	LDA Temp_06
	EOR Temp_07
	AND #$80
	BEQ loc_11_B49C
	LDA Temp_00
	BPL loc_11_B498
	LDA Temp_06
	BMI loc_11_B4A1
	BPL loc_11_B49C
loc_11_B498:
	LDA Temp_06
	BPL loc_11_B4A1
loc_11_B49C:
	LDA #$01
	STA Temp_05
	RTS
loc_11_B4A1:
	LDA #$FF
	STA Temp_05
	RTS
sub_11_B4A6:
	STX Temp_03
	STA Temp_04
	SEC
	SBC Temp_03
	STA Temp_00
	LDA Temp_04
	CMP Temp_03
	BCS loc_11_B4BD
	LDA Temp_00
	EOR #$FF
	ADC #$01
	STA Temp_00
loc_11_B4BD:
	LDA #$00
	STA Temp_02
	LDY #$07
loc_11_B4C3:
	ASL Temp_02
	ROL Temp_00
	ROL A
	BCS loc_11_B4CE
	CMP #$17
	BCC loc_11_B4D2
loc_11_B4CE:
	SBC #$17
	INC Temp_02
loc_11_B4D2:
	DEY
	BPL loc_11_B4C3
	LDX Temp_02
	RTS
sub_11_B4D8:
	LDX Player_Current
	LDA $073C,X
	BNE loc_11_B52C
	JSR sub_10_D504
	LDA Player_Cards
	ASL A
	ASL A
	STA a:Temp_00
	LDA Player_Cards+1
	ASL A
	ORA a:Temp_00
	STA a:Temp_00
	LDA Player_Cards+2
	ORA a:Temp_00
	STA a:Temp_00
	LDX $0740
	LDA #$00
	STA $0740
	LDA $7D4E,Y
	PHA
	ORA dat_11_B52D,X
	ORA Temp_00
	STA $7D4E,Y
	STA $0786
	PLA
	EOR #$07
	STA Temp_00
	LDA $7D4E,Y
	AND Temp_00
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
	LDA ExtraObj_Y,X
	ASL A
	ASL A
	ASL A
	ASL A
	STA Temp_01
	LDA ExtraObj_YFrac+7,X
	LSR A
	LSR A
	LSR A
	LSR A
	ORA Temp_01
	STA Temp_01
	LDA $23
	SEC
	SBC #$02
	CMP Temp_01
	BCC loc_11_B556
	LDA $24
	CMP Temp_01
	BCS loc_11_B556
	LDY #$01
loc_11_B556:
	TYA
	STA Objects_SpriteOffset+2,X
	RTS
; No caller found.
sub_11_B55B:
	LDY Player_Current
	LDA ExtraObj_XFrac+2
	BEQ loc_11_B57E
	LDA a:Player_XHi,Y
	STA ExtraObj_XFrac+6,X
	STA $0500,X
	LDA a:Objects_XHi+3,Y
	STA ExtraObj_YFrac+7,X
	STA Objects_Timer+7,X
	LDA a:Objects_XHi+1,Y
	STA ExtraObj_Y,X
	STA Objects_TimerHold+6,X
loc_11_B57E:
	LDA a:Objects_XHi+5,Y
	ORA $073C,Y
	BNE loc_11_B5A3
	LDA a:Player_XHi,Y
	CMP $0500,X
	BNE loc_11_B5A3
	LDA a:Objects_XHi+1,Y
	CMP Objects_TimerHold+6,X
	BNE loc_11_B5A3
	LDA a:Objects_XHi+3,Y
	CMP Objects_Timer+7,X
	BNE loc_11_B5A3
	LDA #$01
	STA ExtraObj_XFrac+2
loc_11_B5A3:
	RTS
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
	LDY ExtraObj_XFrac+3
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
	LDA Objects_XHi+3,X
	CLC
	ADC dat_11_B60B,Y
	LDY Player_XHi,X
	LDX #$01
	JSR sub_10_D32D
	INC ExtraObj_XFrac+3
	LDA ExtraObj_XFrac+3
	LSR A
	BCC sub_11_B612
loc_11_B63F:
	LDX Player_Current
	LDY #$00
	LDA Objects_XHi+5,X
	AND #$07
	CMP #$06
	BEQ loc_11_B651
	CMP #$02
	BNE loc_11_B660
	INY
loc_11_B651:
	STY $045E
	LDA Objects_XHi+3,X
	PHA
	LDY Player_XHi,X
	LDA Objects_XHi+7,X
	TAX
	PLA
	JSR sub_10_D32D
loc_11_B660:
	LDY #$54
	LDX Player_Current
	LDA Player_XHi,X
	STA Temp_00
	LDA Objects_XHi+3,X
	STA Temp_01
	LDX #$54
	AND #$0F
	BNE loc_11_B675
	LDX #$64
loc_11_B675:
	LDA Temp_00
	CLC
	ADC dat_11_B5A4,X
	STA Sprite_RAM+8,Y
	LDA dat_11_B5A5,X
	STA Sprite_RAM+9,Y
	LDA dat_11_B5A6,X
	STA Sprite_RAM+10,Y
	LDA Temp_01
	CLC
	ADC dat_11_B5A7,X
	STA Sprite_RAM+11,Y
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
	LDA a:Objects_XHi+1,Y
	CMP #$03
	BNE loc_11_B6EF
	LDY #$00
	BEQ loc_11_B70C
loc_11_B6EF:
	LDY ExtraObj_XFrac+4
	DEC ExtraObj_XFrac+5
	BPL loc_11_B70C
	INY
	TYA
	AND #$03
	STA ExtraObj_XFrac+4
	TAY
	TXA
	ASL A
	ASL A
	ORA ExtraObj_XFrac+4
	TAX
	LDA dat_11_B6A6,X
	STA ExtraObj_XFrac+5
loc_11_B70C:
	LDA dat_11_B6CE,Y
	STA CHRBank_Regs
	RTS
sub_11_B713:
	LDA $7DCE,X
	STA Temp_02
	TXA
	PHA
	ASL A
	TAX
	LDA dat_11_A04C,X
	STA Temp_00
	LDA dat_11_A04D,X
	STA Temp_01
	LDY #$07
loc_11_B728:
	LDA (Temp_00),Y
	CMP #$03
	BEQ loc_11_B732
	CMP #$04
	BNE loc_11_B73F
loc_11_B732:
	INC $0460
	LDA Temp_02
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
	STA Temp_00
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
	LDA Temp_00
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
	STA ExtraObj_XFrac+6,Y
	LDA $7D04,X
	STA ExtraObj_YFrac+7,Y
	LDA $7D16,X
	STA ExtraObj_Y,Y
	LDA $7D28,X
	STA ExtraObj_X+1,Y
	LDA $7D3A,X
	STA ExtraObj_XVel+2,Y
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
	LDA ExtraObj_XFrac+6,Y
	STA $7CF2,X
	LDA ExtraObj_YFrac+7,Y
	STA $7D04,X
	LDA ExtraObj_Y,Y
	STA $7D16,X
	LDA ExtraObj_X+1,Y
	STA $7D28,X
	LDA ExtraObj_XVel+2,Y
	STA $7D3A,X
	INX
	INY
	CPY #$09
	BCC loc_11_B7BF
	RTS
	.res 2076, $FF
