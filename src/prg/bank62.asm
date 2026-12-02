; Bank 62 ($3E), mapped at $8000-$9FFF
; ROM file offset $7C010

.segment "PRG62"

TileMem_ScreenPtrs:
	.byte $00
	.byte $60
LevelGen_F00_B40_Data2:
	.byte $B0
LevelGen_F00_B40_Data3:
	.byte $61, $60, $63, $10, $65, $C0, $66, $70, $68, $20, $6A, $D0, $6B, $80, $6D, $30
	.byte $6F, $E0, $70, $90, $72, $40, $74, $F0, $75, $A0, $77
; Tile memory screens of a vertical level ($F0 bytes each), low and high bytes.
TileMem_VScreenLo:
	.byte $00, $F0, $E0, $D0, $C0, $B0, $A0, $90, $80, $70, $60, $50, $40, $30, $20, $10
TileMem_VScreenHi:
	.byte $60, $60, $61, $62, $63, $64, $65, $66, $67, $68, $69, $6A, $6B, $6C, $6D, $6E
PPUStringPtrs:
	.word $0301
	.word PPUString_StatusFrame2700
	.word PPUString_StatusFrame2B00
	.word PPUString26_03
	.word PPUString26_04
	.word PPUString_StatusFrame2300
	.word $07B0
	.word PPUString22_07
	.word PPUString22_08
	.word PPUString22_09
	.word PPUString22_0A
	.word PPUString22_0B
	.word PPUString22_0C
	.word PPUString22_0D
	.word PPUString10_0E
	.word PPUString10_0F
	.word PPUString10_10
	.word PPUString10_11
	.word PPUString10_12
	.word PPUString10_13
	.word PPUString_Palette
	.word PPUString10_15
	.word PPUString10_16
	.word $0000
	.word $0000
	.word $0000
	.word $0000
	.word $0000
	.word $0000
	.word $0000
	.word $0000
	.word $0000
	.word $0000
	.word $0000
	.word $0000
	.word $0000
	.word $0000
	.word $0000
	.word $0000
	.word $0000
	.word $0000
	.word $0000
	.word $0000
	.word PPUString10_2B
	.word PPUString62_2C
	.word PPUString62_2D
	.word $0000
PPUString_StatusFrame2700:
	.byte $27, $00, $02, $FC, $A0, $27, $02, $52, $A1, $27, $14, $0C, $A2, $A0, $A1, $A1
	.byte $A3, $A1, $A1, $A3, $A1, $A1, $A2, $FC, $27, $20, $20, $FC, $A6, $70, $71, $72
	.byte $73, $FE, $FE, $EF, $EF, $EF, $EF, $EF, $EF, $3C, $3D, $FE, $EC, $F0, $F0, $A7
	.byte $A6, $FE, $FE, $AA, $FE, $FE, $AA, $FE, $FE, $A7, $FC, $27, $40, $20, $FC, $A6
	.byte $FE, $FE, $FB, $FE, $F3, $FE, $F0, $F0, $F0, $F0, $F0, $F0, $F0, $FE, $ED, $F0
	.byte $F0, $F0, $A7, $A6, $FE, $FE, $AA, $FE, $FE, $AA, $FE, $FE, $A7, $FC, $27, $60
	.byte $02, $FC, $A8, $27, $62, $52, $A4, $27, $74, $0C, $A5, $A8, $A4, $A4, $A9, $A4
	.byte $A4, $A9, $A4, $A4, $A5, $FC, $27, $80, $60, $FC, $27, $A0, $60, $FC, $00
PPUString_StatusFrame2B00:
	.byte $2B, $00, $02, $FC, $A0, $2B, $02, $52, $A1, $2B, $14, $0C, $A2, $A0, $A1, $A1
	.byte $A3, $A1, $A1, $A3, $A1, $A1, $A2, $FC, $2B, $20, $20, $FC, $A6, $70, $71, $72
	.byte $73, $FE, $FE, $EF, $EF, $EF, $EF, $EF, $EF, $3C, $3D, $FE, $EC, $F0, $F0, $A7
	.byte $A6, $FE, $FE, $AA, $FE, $FE, $AA, $FE, $FE, $A7, $FC, $2B, $40, $20, $FC, $A6
	.byte $FE, $FE, $FB, $FE, $F3, $FE, $F0, $F0, $F0, $F0, $F0, $F0, $F0, $FE, $ED, $F0
	.byte $F0, $F0, $A7, $A6, $FE, $FE, $AA, $FE, $FE, $AA, $FE, $FE, $A7, $FC, $2B, $60
	.byte $02, $FC, $A8, $2B, $62, $52, $A4, $2B, $74, $0C, $A5, $A8, $A4, $A4, $A9, $A4
	.byte $A4, $A9, $A4, $A4, $A5, $FC, $2B, $80, $60, $FC, $2B, $A0, $60, $FC, $00
PPUString_StatusFrame2300:
	.byte $23, $00, $02, $FC, $A0, $23, $02, $52, $A1, $23, $14, $0C, $A2, $A0, $A1, $A1
	.byte $A3, $A1, $A1, $A3, $A1, $A1, $A2, $FC, $23, $20, $20, $FC, $A6, $70, $71, $72
	.byte $73, $FE, $FE, $EF, $EF, $EF, $EF, $EF, $EF, $3C, $3D, $FE, $EC, $F0, $F0, $A7
	.byte $A6, $FE, $FE, $AA, $FE, $FE, $AA, $FE, $FE, $A7, $FC, $23, $40, $20, $FC, $A6
	.byte $FE, $FE, $FB, $FE, $F3, $FE, $F0, $F0, $F0, $F0, $F0, $F0, $F0, $FE, $ED, $F0
	.byte $F0, $F0, $A7, $A6, $FE, $FE, $AA, $FE, $FE, $AA, $FE, $FE, $A7, $FC, $23, $60
	.byte $02, $FC, $A8, $23, $62, $52, $A4, $23, $74, $0C, $A5, $A8, $A4, $A4, $A9, $A4
	.byte $A4, $A9, $A4, $A4, $A5, $FC, $23, $80, $60, $FC, $23, $A0, $60, $FC, $00
PPUStrings_Unreferenced:
	.byte $20, $8F, $42, $A9, $20, $AE, $C2, $A9, $20, $B1, $C2, $A9, $20, $ED, $01, $A9
	.byte $20, $F2, $01, $A9, $21, $08, $46, $A9, $21, $12, $46, $A9, $00, $21, $28, $01
	.byte $A9, $21, $37, $01, $A9, $21, $49, $01, $A9, $21, $4E, $C3, $A9, $21, $51, $C3
	.byte $A9, $21, $56, $01, $A9, $00, $21, $6A, $01, $A9, $21, $75, $01, $A9, $21, $8B
	.byte $C2, $A9, $21, $94, $C2, $A9, $21, $CA, $C2, $A9, $21, $D5, $C2, $A9, $00, $22
	.byte $09, $C2, $A9, $22, $0F, $42, $A9, $22, $16, $C2, $A9, $22, $2D, $42, $A9, $22
	.byte $31, $42, $A9, $00, $22, $48, $05, $A9, $FC, $FC, $A9, $A9, $22, $53, $05, $A9
	.byte $A9, $FC, $FC, $A9, $22, $68, $43, $A9, $22, $75, $43, $A9, $00, $23, $CA, $44
	.byte $FF, $23, $D2, $44, $FF, $23, $DA, $44, $FF, $23, $E2, $44, $FF, $00, $23, $D3
	.byte $02, $BF, $EF, $23, $DB, $02, $FB, $FE, $00, $23, $D3, $02, $6A, $9A, $23, $DB
	.byte $02, $A6, $A9, $00, $23, $CA, $04, $BF, $AF, $AF, $EF, $23, $D2, $04, $BB, $55
	.byte $55, $EE, $23, $DA, $04, $BB, $55, $55, $EE, $23, $E2, $04, $FB, $FA, $FA, $FE
	.byte $00, $23, $CA, $04, $7F, $5F, $5F, $DF, $23, $D2, $04, $77, $55, $55, $DD, $23
	.byte $DA, $04, $77, $55, $55, $DD, $23, $E2, $04, $F7, $F5, $F5, $FD, $00, $23, $CA
	.byte $44, $55, $23, $D2, $44, $55, $23, $DA, $44, $55, $23, $E2, $44, $55, $00
PPUString_Palette:
	.byte $3F, $0D, $43, $0F, $00, $3F, $05, $03, $0F, $30, $3C, $3F, $09, $03, $0F, $10
	.byte $2C, $3F, $0D, $43, $0F, $00
PPUString62_2D:
	.byte $29, $89, $0E, $85, $8E, $8A, $82, $83, $84, $FC, $85, $8B, $84, $80, $82, $FC
	.byte $9B, $00
PPUString62_2C:
	.byte $21, $C9, $0E, $85, $8E, $8A, $82, $83, $84, $FC, $85, $8B, $84, $80, $82, $FC
	.byte $9B, $00
Map_PositionTable:
	.byte $40, $60, $A0, $40, $60, $A0, $30, $50, $00, $40
; Tables by tileset (PropA, PropB) or by tileset - 1 (Level_TilesetMinus1: PropC-E).
Tileset_PropA:
	.byte $FF, $FC, $FF, $FC, $FC, $FC, $FC, $FF, $FC, $FC, $FC, $FC, $FC, $FC, $FC, $FF
	.byte $FF, $FF, $FC, $FF
Tileset_PropB:
	.byte $FF, $50, $48, $4B, $47, $51, $48, $48, $48, $47, $49, $47, $47, $47, $4B, $51
	.byte $FF, $FF, $FC, $FF
Tileset_PropC:
	.byte $FF, $E3, $FF, $FF, $FF, $0D, $FF, $0D, $7E, $FF, $FF, $FF, $FF, $FF, $AB
Player_Update_Data61:
	.byte $00, $35, $00, $35, $35, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00
Tileset_PropD:
	.byte $66, $66, $66, $66, $66, $F4, $66, $F4, $66, $66, $66, $F4, $66, $66, $66
Tileset_PropE:
	.byte $00, $00, $4A, $00, $00, $00, $00, $00, $4F, $00, $00, $00, $00, $4A, $00
; Bank mapped at $C000 for each tileset (Level_Tileset), 20 entries.
Tileset_BankC000:
	.byte $0A, $0E, $0E, $0E, $0E, $0E, $0E, $0E, $0E, $0E, $0E, $0E, $0E, $0E, $0E, $0E
	.byte $16, $16, $0E, $16
; Bank mapped at $A000 for each tileset, 20 entries.
Tileset_BankA000:
	.byte $0B, $0F, $15, $10, $11, $28, $12, $2C, $12, $14, $17, $13, $11, $13, $0D, $2D
	.byte $1A, $1A, $09, $1A
Level_UpdateCHRBanks_Data1:
	.byte $60, $62, $64, $66
BitMask_Low4:
	.byte $01, $02, $04, $08
BitMask_High4:
	.byte $10, $20, $40, $80
BitMask:
	.byte $01, $02, $04, $08, $10, $20, $40, $80
Map_WorldMusic:
	.byte $01, $02, $03, $04, $05, $06, $07, $08, $09, $20
; Continues RESET: waits for VBlank, clears PRG-RAM $6000-$7DFF ($7E00-$7FFF, the battery-backed save, is kept), sets up CHR banks, runs the title screen.
Reset_Main:
	LDA PPUSTATUS
	BPL Reset_Main
	LDA #$00
	STA PPUMASK
	STA PPUCTRL
	LDY #$00
	STY Temp_00
	LDA #$7D
	STA Temp_01
loc_62_840B:
	LDA #$00
	STA (Temp_00),Y
	DEY
	BNE loc_62_840B
	DEC Temp_01
	LDA Temp_01
	CMP #$5F
	BNE loc_62_840B
	LDY #$07
	JSR ClearRAMPages
	LDA #$5A
	STA $7957
	JSR Sprites_HideAll
	JSR PPU_ResetScroll
	JSR PPU_ClearNametables
	LDA #$78
	STA CHRBank_Regs
	LDA #$7A
	STA CHRBank_Regs+1
	LDA #$20
	STA CHRBank_Regs+2
	LDA #$21
	STA CHRBank_Regs+3
	LDA #$04
	STA CHRBank_Regs+4
	LDA #$7F
	STA CHRBank_Regs+5
	JSR MapTitleScreenBanks
	LDA #$20
	STA NMI_Mode
	STA IRQ_Mode
	LDA #$A8
	STA PPUCTRL
	STA PPUCTRL_Shadow
	JSR TitleScreen
loc_62_8460:
	LDA #.bank(Map_InitSprites)
	STA Page_C000
	LDA #.bank(Map_PlacePlayers)
	STA Page_A000
	JSR MapPage_Both
	JSR Map_PlacePlayers
	LDA #$00
	STA $072B
	STA $0479
	STA $7974
	STA $7975
	LDA #$F8
	STA $C7
	LDA #$00
	STA PPUMASK
	INC $7955
loc_62_848A:
	JSR Sprites_HideAll
	JSR PPU_ResetScroll
	JSR PPU_ClearNametables
	LDA #$2B
	STA $070B
	LDA #$35
	STA $070C
	LDA #$00
	STA Level_Tileset
	STA $053C
	STA IRQ_Mode
	STA $7955
	STA $7C1F
	STA $7C1E
	LDA #$04
	STA $070E
	STA $0680
	LDA #$28
	STA $05D1
	LDA #$03
	STA $067F
	LDA #$C0
	STA NMI_Mode
	LDA #$14
	STA CHRBank_Regs
	LDA #$16
	STA CHRBank_Regs+1
	LDX #$F1
	STX CHRBank_Regs+2
	LDX Player_Current
	LDA Player_Character,X
	CLC
	ADC #$F2
	TAX
	STX CHRBank_Regs+3
	LDA #$94
	LDX $7DD8
	BNE loc_62_84EE
	LDX World_Current
loc_62_84EE:
	LDA #$94
	STA CHRBank_Regs+4
	LDA #$95
	LDX World_Current
	CPX #$08
	BNE loc_62_84FE
	LDA #$91
loc_62_84FE:
	STA CHRBank_Regs+5
	JSR MapTilesetBanks
	LDX Player_Current
	LDA #$0C
	CPX #$00
	BEQ loc_62_8510
	CLC
	ADC #$04
loc_62_8510:
	TAY
	LDX #$00
loc_62_8513:
	LDA $7C2D,Y
	STA $0715,X
	INY
	INX
	CPX #$03
	BNE loc_62_8513
	LDX $072C
	DEX
loc_62_8523:
	LDA $797B,X
	STA Player_XHi,X
	LDA $797D,X
	STA Objects_XHi+1,X
	LDA $797F,X
	STA Objects_XHi+3,X
	LDA #$20
	STA Objects_Var2,X
	DEX
	BPL loc_62_8523
	LDX Player_Current
	LDA $7981,X
	STA World_Current
	LDA #$00
	STA Level_Tileset
	STA Map_State
	STA $20
	STA $CC
	STA Objects_YHi+3
	STA $0711
loc_62_8553:
	JSR Sprites_HideAll
	JSR PPU_ResetScroll
	JSR PPU_ClearNametables
	LDA #$01
	STA MMC3_MIRRORING
	LDX Player_Current
	LDA Player_SavedPower,X
	STA $03DA
	LDY #$00
	LDA World_Current
	CMP #$07
	BNE loc_62_857A
	LDA Objects_XHi+1,X
	CMP #$02
	BNE loc_62_857A
	INY
loc_62_857A:
	STY ExtraObj_XFrac+3
	LDA #$00
	STA $070F
	JSR MapTilesetBanks
	JSR Map_InitSprites
	LDA #.bank(Map_PrepareTileMem)
	STA Page_A000
	JSR MapPage_A000
	LDA #<Reset_Main_Sub4
	STA FarCall_Target
	LDA #>Reset_Main_Sub4
	STA FarCall_Target+1
	LDA #.bank(Reset_Main_Sub4)
	JSR FarCall_MapA000
	JSR Reset_Main_Sub2
	JSR Map_PrepareTileMem
	JSR Tileset_LoadThresholds
	LDA $05D2
	BNE loc_62_85B3
	LDX Player_Current
	LDA $7998,X
	STA Objects_XHi+7,X
loc_62_85B3:
	LDA #$28
	STA PPUCTRL
	STA PPUCTRL_Shadow
	LDY Player_Current
	LDA $0722,Y
	STA $E9
	LDA $0724,Y
	JSR Scroll_CalcColumns
	LDA #$00
	STA $5B
	LDA $24
	STA $23
	LDA #$20
	STA $060E
	LDA #$02
	JSR DrawPPUString
	LDA #$47
	STA MMC3_BANK_SELECT
	LDA #$1A
	STA MMC3_BANK_DATA
	JSR StatusBar_DrawCards
	JSR StatusBar_DrawAll
	JSR StatusBar_DrawCharacter
	JSR StatusBar_DrawWorld
	LDA #$00
	JSR DrawPPUString
	JSR Level_DrawFirstScreen
	LDY #$0D
	LDA #$00
loc_62_85FC:
	STA $0500,Y
	DEY
	BPL loc_62_85FC
	LDA ExtraObj_XFrac+3
	BEQ loc_62_860A
	JSR Map_DrawBottomRows
loc_62_860A:
	LDA World_Current
	CMP #$FF
	BNE loc_62_8619
	LDA #$2B
	JSR DrawPPUString
	JSR MapPage_A000
loc_62_8619:
	LDY Player_Current
	LDA $0722,Y
	STA Scroll_X
	STA $E9
	LDA $0724,Y
	STA Scroll_XHi
	JSR Scroll_CalcColumns
loc_62_862B:
	JSR Map_DrawStep
	LDA #$00
	JSR DrawPPUString
	LDA Map_DrawStage
	BNE loc_62_862B
	LDA $072B
	BNE loc_62_86AE
	LDY World_Current
	CPY #$09
	BNE loc_62_864E
	LDA $7992
	ORA #$01
	STA $7992
	BNE loc_62_8664
loc_62_864E:
	LDA $7991
	AND BitMask,Y
	BEQ loc_62_865B
	INC $072B
	BNE loc_62_86AE
loc_62_865B:
	LDA $7991
	ORA BitMask,Y
	STA $7991
loc_62_8664:
	LDA $05D2
	BNE loc_62_86AE
	LDA #$0B
	STA Page_A000
	JSR MapPage_A000
	JSR Map_ScrollCalc
	LDX #$0E
	LDA Scroll_X
	BEQ loc_62_867C
	LDX #$11
loc_62_867C:
	LDY Player_Current
	LDA Player_Character,Y
	STA Temp_00
	TXA
	CLC
	ADC Temp_00
	JSR DrawPPUString
	JSR Reset_Main_Sub1
	LDA #$00
	JSR DrawPPUString
	LDX World_Current
	LDY Map_WorldMusic,X
	LDA #$00
	CPX #$09
	BNE loc_62_86A1
	LDA #$18
loc_62_86A1:
	STA $04EF
	LDA $049F
	BEQ loc_62_86AB
	LDY #$0C
loc_62_86AB:
	STY Music_Request
loc_62_86AE:
	LDA #$00
	STA $05D2
	LDA #$EF
	STA Scroll_Y
	LDA #$C0
	STA NMI_Mode
	LDA #.bank(Reset_Main_Sub3)
	STA Page_A000
	JSR MapPage_A000
	JSR Reset_Main_Sub3
	LDA #$00
	STA $7955
	LDA #.bank(LoadLevelPalettes)
	STA Page_A000
	JSR MapPage_A000
	JSR LoadLevelPalettes
	LDA #.bank(Palette_LoadAndReset)
	STA Page_A000
	JSR MapPage_A000
	JSR Palette_LoadAndReset
	LDA #$0B
	STA Page_A000
	JSR MapPage_A000
loc_62_86EA:
	JSR DrawPPUStringNow
	JSR Sprites_HideAll
	LDA #.bank(Reset_Main_Sub3)
	STA Page_A000
	JSR MapPage_A000
	JSR Reset_Main_Sub3
	LDA StatusBar_Step
	BNE loc_62_8705
	LDA $05D2
	BEQ loc_62_871E
loc_62_8705:
	LDA #.bank(StatusBar_Update)
	STA Page_A000
	JSR MapPage_A000
	JSR StatusBar_Update
	LDA #$0B
	STA Page_A000
	JSR MapPage_A000
	JSR Map_DrawNextCard
	JMP loc_62_86EA
loc_62_871E:
	LDA #$0B
	STA Page_A000
	JSR MapPage_A000
	JSR Map_StartMusic
	LDA $072B
	CMP #$02
	BCC loc_62_873B
	LDA #.bank(StatusBar_DrawAll)
	STA Page_A000
	JSR MapPage_A000
	JSR StatusBar_DrawAll
loc_62_873B:
	LDY $072B
	CPY #$0D
	BNE loc_62_874A
	LDA Objects_YHi+3
	AND #$7F
	CMP #$04
	BEQ loc_62_875A
loc_62_874A:
	CPY #$04
	BEQ loc_62_875A
	CPY #$0F
	BCC loc_62_86EA
	LDX Player_Current
	LDA $073C,X
	BEQ loc_62_87CC
loc_62_875A:
	LDA #.bank(Palette_ApplyWait)
	STA Page_A000
	JSR MapPage_A000
	JSR Palette_ApplyWait
	JSR DrawPPUStringNow
	LDA #$00
	STA $16
	STA PPUMASK
	INC $7955
	LDA Objects_YHi+3
	BNE loc_62_877D
	LDA $072B
	CMP #$04
	BNE loc_62_8780
loc_62_877D:
	JMP loc_62_8553
loc_62_8780:
	LDX Player_Current
	LDA Scroll_X
	STA $0722,X
	LDA Scroll_XHi
	STA $0724,X
	LDA Player_XHi,X
	STA $797B,X
	LDA Objects_XHi+1,X
	STA $797D,X
	LDA Objects_XHi+3,X
	STA $797F,X
	LDA World_Current
	STA $7981,X
	LDA #$00
	STA $073C,X
loc_62_87A7:
	INX
	STX Player_Current
	CPX $072C
	BNE loc_62_87B5
	LDA #$00
	STA Player_Current
loc_62_87B5:
	LDA Player_Current
	TAX
	LDA $0734,X
	BMI loc_62_87A7
	LDA #$00
	STA $072B
	STA $0785
	JSR Map_CheckCards
	JMP loc_62_848A
loc_62_87CC:
	JSR DrawPPUStringNow
	LDX Player_Current
	LDA Scroll_X
	STA $0722,X
	LDA Scroll_XHi
	STA $0724,X
	LDA Player_XHi,X
	STA $797B,X
	LDA Objects_XHi+1,X
	STA $797D,X
	LDA Objects_XHi+3,X
	STA $797F,X
	LDA World_Current
	STA $7981,X
	LDA #$00
	STA $20
	STA Objects_Var3+4
	STA NMI_Mode
	STA Map_State
	JSR ObjectRAM_ClearExtras
	LDA #$28
	STA ExtraObj_ID+4
	STA ExtraObj_ID+6
	STA ExtraObj_ID+7
	LDA #$2A
	STA ExtraObj_ID+5
	LDA #$00
	STA Objects_Var3
	STA Objects_Var3+3
	LDA #$1F
	STA Objects_Var3+2
	STA ExtraObj_ID+2
	LDA #$E0
	STA Objects_Var3+1
	LDA #$17
	STA ExtraObj_ID+3
	LDX #$03
loc_62_882D:
	LDA $24
	AND #$0F
	ASL A
	CLC
	ADC Objects_Var3,X
	STA Objects_Var3,X
	DEX
	BPL loc_62_882D
	LDA Objects_Var3+2
	AND #$1F
	STA Objects_Var3+2
	LDA #$30
	STA Objects_Var3+5
	LDA #$04
	STA Sound_RequestSFX6
loc_62_884E:
	LDA PPUSTATUS
	AND #$80
	BNE loc_62_884E
	LDA #$A8
	STA PPUCTRL
	STA PPUCTRL_Shadow
loc_62_885C:
	JSR DrawPPUStringNow
	LDA #$01
	STA $20
	LDX Objects_Var3+4
	TXA
	AND #$02
	BEQ loc_62_888F
	LDA Objects_Var3,X
	ASL A
	ASL A
	ASL A
	SEC
	SBC Scroll_X
	STA Temp_00
	LDX #$00
loc_62_8878:
	LDA Sprite_RAM+3,X
	AND #$F8
	CMP Temp_00
	BNE loc_62_8886
	LDA #$F8
	STA Sprite_RAM,X
loc_62_8886:
	DEX
	DEX
	DEX
	DEX
	BNE loc_62_8878
	JMP loc_62_88B5
loc_62_888F:
	LDA Objects_Var3,X
	AND #$C0
	STA Temp_00
	LDA ExtraObj_ID+4,X
	LSR A
	ROR Temp_00
	LSR A
	ROR Temp_00
	LDX #$00
loc_62_88A1:
	LDA Sprite_RAM,X
	AND #$F0
	CMP Temp_00
	BNE loc_62_88AF
	LDA #$F8
	STA Sprite_RAM,X
loc_62_88AF:
	DEX
	DEX
	DEX
	DEX
	BNE loc_62_88A1
loc_62_88B5:
	DEC Objects_Var3+5
	BMI loc_62_88BD
	JMP loc_62_885C
loc_62_88BD:
	LDA #$18
	STA $16
	JSR DrawPPUStringNow
	INC $7955
	LDA #$28
	STA PPUCTRL_Shadow
	STA PPUCTRL
	LDA #$00
	STA PPUMASK
	LDA #$04
	STA $05CE
loc_62_88D8:
	LDA #$00
	STA Scroll_XHi
	STA Scroll_X
	STA $13
	STA Scroll_Y
	STA $23
	STA $24
	STA $5B
	STA $795A
	STA $7959
	STA $7958
	STA Temp_00
	LDX #$05
	STX Temp_01
	LDY #$9D
loc_62_88F9:
	STA (Temp_00),Y
	DEY
	BNE loc_62_88F9
	STA (Temp_00),Y
	LDA $1D
	BEQ loc_62_891E
loc_62_8904:
	LDA #$12
	STA Level_Tileset
	JSR MapTilesetBanks
	LDA $0478
	ASL A
	TAX
	LDA Layout_B14_Ptrs,X
	STA Level_LayoutPtr
	LDA Reset_Main_Data1,X
	STA Level_LayoutPtr+1
	JMP loc_62_8933
loc_62_891E:
	LDA $0787
	BNE loc_62_8933
	LDA #$16
	STA Page_C000
	LDA #.bank(Map_InitWorld)
	STA Page_A000
	JSR MapPage_Both
	JSR Map_InitWorld
loc_62_8933:
	LDA World_Current
	CMP #$08
	BNE loc_62_894E
	LDA #$80
	STA Music_RequestB
	LDX Player_Current
	LDA $03DB
	STA World_Current
	STA $7981,X
	JMP loc_62_8460
loc_62_894E:
	LDY Level_Tileset
	LDA Tileset_PropA,Y
	STA $0737
	LDY #$7F
	LDA #$00
loc_62_895B:
	STA $7C63,Y
	DEY
	BPL loc_62_895B
	LDY #$80
	LDA #$00
	STA $06D5
loc_62_8968:
	STA a:Player_XHi,Y
	DEY
	BNE loc_62_8968
loc_62_896E:
	LDA #$00
	STA $7C1F
	LDA Level_Tileset
	CMP #$10
	BEQ loc_62_89F9
	CMP #$11
	BEQ loc_62_89F9
	LDY Level_Tileset
	LDA Tileset_BankC000,Y
	STA Page_C000
	LDA Tileset_BankA000,Y
	STA Page_A000
	JSR MapPage_Both
	LDA $1E
	CMP #$04
	BNE loc_62_89CC
	LDY #$08
	LDA (Level_LayoutPtr),Y
	AND #$20
	BEQ loc_62_89CC
	LDY #$00
	LDA (Level_LayoutPtr),Y
	PHA
	INY
	LDA (Level_LayoutPtr),Y
	PHA
	INY
	LDA (Level_LayoutPtr),Y
	PHA
	INY
	LDA (Level_LayoutPtr),Y
	PHA
	INY
	LDY #$06
	LDA (Level_LayoutPtr),Y
	AND #$0F
	STA Level_Tileset
	JSR MapTilesetBanks
	PLA
	STA a:Level_ObjectsPtr+1
	PLA
	STA a:Level_ObjectsPtr
	PLA
	STA a:Level_LayoutPtr+1
	PLA
	STA a:Level_LayoutPtr
loc_62_89CC:
	JSR Level_InitByTileset
	JSR Sprites_HideAll
	JSR Tileset_LoadThresholds
	LDX Player_Current
	LDA Player_Offset10,X
	TAX
	LDA $03C7
	BNE loc_62_89F4
	LDA $795C,X
	CMP $795B
	BNE loc_62_89EF
	JSR Player_RestorePosition
	JMP loc_62_89F4
loc_62_89EF:
	LDA #$FF
	STA $795C,X
loc_62_89F4:
	LDA #$20
	STA $060E
loc_62_89F9:
	JSR PPU_OffClearNametables
	JSR Sprites_HideAll
	LDY $06D8
	LDA LevelHeader_PtrLo,Y
	STA CHRBank_Regs
	LDA LevelHeader_PtrHi,Y
	LDX $055D
	BEQ loc_62_8A12
	LDA #$3E
loc_62_8A12:
	STA CHRBank_Regs+1
	LDA Level_Tileset
	CMP #$10
	BEQ loc_62_8A21
	JMP loc_62_8A9E
Player_Offset10:
	.byte $00, $0A
loc_62_8A21:
	LDY #$20
	STY CHRBank_Regs+2
	INY
	STY CHRBank_Regs+3
	INY
	STY CHRBank_Regs+4
	INY
	STY CHRBank_Regs+5
	LDA #$00
	STA MMC3_MIRRORING
	JSR Reset_Main_Sub6
	JSR Bonus_InitSprites
	LDA #$07
	JSR DrawPPUString
	LDA #$05
	JSR DrawPPUString
	LDA #$47
	STA MMC3_BANK_SELECT
	LDA #$1A
	STA MMC3_BANK_DATA
	JSR StatusBar_DrawCards
	JSR StatusBar_DrawAll
	JSR StatusBar_DrawCharacter
	JSR StatusBar_DrawWorld
	LDA #$00
	JSR DrawPPUString
	LDA #$C0
	STA NMI_Mode
	LDA #$00
	STA Scroll_Y
	STA $7955
	LDA #.bank(LoadLevelPalettes)
	STA Page_A000
	JSR MapPage_A000
	JSR LoadLevelPalettes
	LDA #.bank(Palette_LoadAndReset)
	STA Page_A000
	JSR MapPage_A000
	JSR Palette_LoadAndReset
	LDA #$02
	STA $03D8
	JSR DrawPPUStringNow
	LDA #$C0
	STA NMI_Mode
	LDA #$01
	STA MMC3_MIRRORING
	LDA #$80
	STA Music_RequestB
	JMP loc_62_8EBF
loc_62_8A9E:
	CMP #$11
	BEQ loc_62_8AA5
	JMP loc_62_8B30
loc_62_8AA5:
	LDY #$28
	STY CHRBank_Regs+2
	INY
	STY CHRBank_Regs+3
	INY
	INY
	STY CHRBank_Regs+5
	LDA #$5A
	STA CHRBank_Regs+4
	LDA #$0E
	STA $0428
	LDA #$20
	STA Temp_00
	JSR PPU_FillNametable
	LDA #$0D
	JSR DrawPPUString
loc_62_8AC9:
	JSR Reset_Main_Sub7
	LDA $5E
	JSR DrawPPUString
	LDA $0441
	CMP #$03
	BNE loc_62_8AC9
	LDA #$05
	JSR DrawPPUString
	JSR StatusBar_DrawCards
	JSR StatusBar_DrawAll
	JSR StatusBar_DrawCharacter
	JSR StatusBar_DrawWorld
	LDA #$00
	JSR DrawPPUString
	LDA #$C0
	STA NMI_Mode
	LDA #$00
	STA Scroll_Y
	STA $7955
	LDA #.bank(LoadLevelPalettes)
	STA Page_A000
	JSR MapPage_A000
	JSR LoadLevelPalettes
	LDA #.bank(Palette_LoadAndReset)
	STA Page_A000
	JSR MapPage_A000
	JSR Palette_LoadAndReset
loc_62_8B10:
	JSR DrawPPUStringNow
	JSR Return_D894
	JSR StatusBar_DrawAll
	LDA Level_ExitRequest
	BEQ loc_62_8B10
	LDA #$80
	STA Music_RequestB
	LDA #.bank(Palette_ApplyWait)
	STA Page_A000
	JSR MapPage_A000
	JSR Palette_ApplyWait
	JMP loc_62_8EBF
loc_62_8B30:
	CMP #$12
	BNE loc_62_8B37
	JMP loc_62_9281
loc_62_8B37:
	LDA #$00
	STA $03D8
	LDA #$01
	STA MMC3_MIRRORING
	LDA #$02
	LDX #$C0
	LDY Level_IsVertical
	BEQ loc_62_8B53
	LDA #$00
	STA MMC3_MIRRORING
	LDA #$01
	LDX #$80
loc_62_8B53:
	STX NMI_Mode
	LDX $0787
	BNE loc_62_8B77
	LDX $073A
	BNE loc_62_8B77
	JSR DrawPPUString
	LDA #.bank(StatusBar_DrawAll)
	STA Page_A000
	JSR MapPage_A000
	JSR StatusBar_DrawCards
	JSR StatusBar_DrawAll
	JSR StatusBar_DrawCharacter
	JSR StatusBar_DrawWorld
loc_62_8B77:
	LDA #$00
	JSR DrawPPUString
	JSR Level_DrawFirstScreen
	LDA Level_Tileset
	CMP #$13
	BEQ loc_62_8BD1
	LDA #$06
	STA Page_C000
	LDA $0787
	BPL loc_62_8B95
	LDA #$19
	STA Page_C000
loc_62_8B95:
	LDA #.bank(Reset_Main_Sub8)
	STA Page_A000
	JSR MapPage_Both
	JSR Reset_Main_Sub8
	LDX Player_Current
	LDA $073A
	BNE loc_62_8BD1
	LDA $05D2
	BNE loc_62_8BB5
	LDA $03C7
	BNE loc_62_8BB5
	JMP loc_62_8BD1
loc_62_8BB5:
	LDA $7994
	STA Scroll_X
	LDA $7993
	STA Scroll_XHi
	LDA $7996
	STA Scroll_Y
	LDA $7995
	STA $13
	LDA #$00
	STA $05D2
	STA $03C7
loc_62_8BD1:
	LDX Player_Current
	LDA $073A
	BEQ loc_62_8BDC
	JMP loc_62_8F2A
loc_62_8BDC:
	LDA #$00
	STA IRQ_Mode
	STA $7955
	LDA #.bank(LoadLevelPalettes)
	STA Page_A000
	JSR MapPage_A000
	JSR LoadLevelPalettes
	LDA Level_Tileset
	CMP #$13
	BNE loc_62_8BFE
	LDA #.bank(Reset_Main_Sub5)
	STA Page_C000
	JSR MapPage_Both
loc_62_8BFE:
	LDA #.bank(Palette_LoadAndReset)
	STA Page_A000
	JSR MapPage_A000
	JSR Palette_LoadAndReset
	LDY Level_Tileset
	LDA Tileset_BankA000,Y
	STA Page_A000
	JSR MapPage_A000
	LDY Level_Tileset
	LDA Tileset_BankA000,Y
	STA Page_A000
	JSR MapPage_A000
	LDA #$00
	STA $20
	LDX #$C0
	LDA Level_IsVertical
	BEQ loc_62_8C2E
	LDX #$80
loc_62_8C2E:
	STX NMI_Mode
	LDA Level_Tileset
	CMP #$13
	BEQ loc_62_8C52
	LDA $0787
	BEQ loc_62_8C4B
	JSR MapTitleScreenBanks
	LDA $0787
	BPL loc_62_8C48
	JMP loc_24_B892
loc_62_8C48:
	JMP loc_24_B2A8
loc_62_8C4B:
	JMP loc_62_8D83
Table_8C4E:
	.byte $04, $05, $0B, $07
loc_62_8C52:
	LDA #$04
	STA $070E
	STA $070F
	LDA #$28
	STA $05E7
	LDA #$C5
	STA $05E8
	LDA #$2B
	STA $070B
	STA CHRBank_Regs+4
	LDA #$35
	STA $070C
	LDA #$A0
	STA $C9
	LDA #$78
	STA $C7
	STA $C8
	LDA #$0E
	STA $04EB
loc_62_8C80:
	JSR DrawPPUStringNow
	LDA $04E6
	AND #$04
	BNE loc_62_8C97
	LDA $04EB
	BEQ loc_62_8C97
	STA Music_Request
	LDA #$00
	STA $04EB
loc_62_8C97:
	JSR Spawn_CheckRow
	JSR Score_Add
	LDA Level_ExitRequest
	BEQ loc_62_8C80
	LDA #$28
	STA PPUCTRL
	STA PPUCTRL_Shadow
	LDA $0442
	CMP #$07
	BNE loc_62_8CB2
	JSR Reset_Main_Sub5
loc_62_8CB2:
	SEC
	SBC #$03
	CMP #$04
	BCS loc_62_8CE3
	TAY
	LDA Table_8C4E,Y
	STA $0478
	LDA $0680
	BNE loc_62_8CE3
	LDA #.bank(Palette_ApplyWait)
	STA Page_A000
	JSR MapPage_A000
	JSR Palette_ApplyWait
	LDA #$00
	STA PPUMASK
	INC $7955
	JSR ZeroPage_Clear
	LDA #$00
	STA a:Level_ExitRequest
	JMP loc_62_8904
loc_62_8CE3:
	LDA #$00
	STA $070D
	STA $070F
	LDA #.bank(Palette_ApplyWait)
	STA Page_A000
	JSR MapPage_A000
	JSR Palette_ApplyWait
	LDA #$18
	STA $16
	JSR DrawPPUStringNow
	LDA #$00
	STA PPUMASK
	LDA $0680
	BEQ loc_62_8D4B
	LDY #$00
	LDA $0442
	CMP #$01
	BNE loc_62_8D1E
	LDA #$01
	STA Level_PaletteIndex
	LDA #$09
	STA $0739
	LDY #$10
	BNE loc_62_8D2E
loc_62_8D1E:
	CMP #$02
	BNE loc_62_8D2E
	LDA #$02
	STA Level_PaletteIndex
	LDA #$0A
	STA $0739
	LDY #$11
loc_62_8D2E:
	STY Level_Tileset
	STY $06D8
	CPY #$00
	BEQ loc_62_8D4B
	INC $7955
	JSR ZeroPage_Clear
	LDY #$CF
loc_62_8D40:
	STA $0400,Y
	DEY
	CPY #$FF
	BNE loc_62_8D40
	JMP loc_62_896E
loc_62_8D4B:
	LDA #$00
	STA $0680
	JMP loc_62_8EC6
; Clears zero page $00-$FD, except $69-$74.
ZeroPage_Clear:
	LDY #$FD
	LDA #$00
loc_62_8D57:
	STA a:Temp_00,Y
loc_62_8D5A:
	DEY
	CPY #$75
	BCS loc_62_8D63
	CPY #$69
	BCS loc_62_8D5A
loc_62_8D63:
	CPY #$FF
	BNE loc_62_8D57
	RTS
Scroll_SetDrawPos:
	LDY $5B
	LDA Level_IsVertical
	BEQ loc_62_8D7A
	LDA Scroll_Y
	AND #$F0
	ORA $13
	STA $E9
	JMP loc_62_8D80
loc_62_8D7A:
	LDA Scroll_X
	STA $E9
	LDA Scroll_XHi
loc_62_8D80:
	JMP Scroll_CalcColumns
loc_62_8D83:
	JSR DrawPPUStringNow
	LDA $04E6
	AND #$04
	BNE loc_62_8D9F
	LDA $04EB
	BEQ loc_62_8D9F
	CMP Music_Current
	BEQ loc_62_8D9A
	STA Music_Request
loc_62_8D9A:
	LDA #$00
	STA $04EB
loc_62_8D9F:
	JSR Level_UpdateCHRBanks
	LDA $0376
	BNE loc_62_8DCC
	LDA $F1
	BNE loc_62_8DE3
	LDX Player_Current
	LDA Pad_Pressed,X
	AND #$10
	BEQ loc_62_8DE3
	LDX #$01
	STX Sound_Pause
	LDA #$01
	STA $0376
	LDA #$00
	STA $03FD
	LDX Player_Current
	LDA Pad_Pressed,X
	AND #$EF
	STA Pad_Pressed,X
loc_62_8DCC:
	JSR Level_CallPause
	LDA #$06
	STA $5E
	JMP loc_62_8D83
Level_CallPause:
	LDA #<Level_Pause
	STA FarCall_Target
	LDA #>Level_Pause
	STA FarCall_Target+1
	LDA #.bank(Level_Pause)
	JMP FarCall_MapC000
loc_62_8DE3:
	LDA $F1
	BNE loc_62_8DEA
	JSR Scroll_SetDrawPos
loc_62_8DEA:
	LDA $03C7
	BEQ loc_62_8E05
loc_62_8DEF:
	LDA #.bank(LoadLevelPalettes)
	STA Page_A000
	JSR MapPage_A000
	JSR LoadLevelPalettes
	LDA #.bank(loc_26_A83A)
	STA Page_A000
	JSR MapPage_A000
	JMP loc_26_A83A
loc_62_8E05:
	JSR Level_ScrollDraw
	LDA #$00
	STA Page_C000
	LDA #$00
	STA $077A
	STA $0779
	LDA #.bank(Player_Update)
	STA Page_A000
	JSR MapPage_Both
	JSR Player_Update
	LDA $F1
	CMP #$03
	BEQ loc_62_8E4F
	LDA #.bank(Objects_Update)
	STA Page_C000
	JSR MapPage_Both
	JSR Objects_Update
	LDY #.bank(ScorePopup_Update)
	STY Page_A000
	JSR MapPage_A000
	JSR ScorePopup_Update
	JSR Level_UpdateExtras
	LDA $0576
	BEQ loc_62_8E4F
	LDA #.bank(Event576_Update)
	STA Page_A000
	JSR MapPage_A000
	JSR Event576_Update
loc_62_8E4F:
	LDA Level_ExitRequest
	BEQ loc_62_8E60
	LDX Player_Current
	LDA Player_Power
	STA Player_SavedPower,X
	LDA #$00
	STA $07AF
loc_62_8E60:
	LDA #.bank(Block_AdjustPos)
	STA Page_C000
	JSR MapPage_C000
	JSR Block_AdjustPos
	LDA #$00
	STA Page_C000
	JSR MapPage_C000
	LDA $0379
	BNE loc_62_8E9E
	LDA $03B1
	BNE loc_62_8E9E
	LDA $0377
	BNE loc_62_8E9E
	LDA $5E
	BNE loc_62_8E9E
	LDA #.bank(StatusBar_DrawAll)
	STA Page_A000
	JSR MapPage_A000
	LDA StatusBar_Step
	BNE loc_62_8E9B
	JSR StatusBar_DrawAll
	LDA $05D2
	BEQ loc_62_8EA3
loc_62_8E9B:
	JSR StatusBar_Update
loc_62_8E9E:
	LDA #$00
	STA $7954
loc_62_8EA3:
	LDA #$00
	STA $0377
	LDA Level_ExitRequest
	BEQ loc_62_8F27
	LDX Player_Current
	LDA #$01
	STA $0744,X
	LDA #.bank(Palette_ApplyWait)
	STA Page_A000
	JSR MapPage_A000
	JSR Palette_ApplyWait
loc_62_8EBF:
	LDA #$18
	STA $16
	JSR DrawPPUStringNow
loc_62_8EC6:
	LDA #$00
	STA Map_State
	STA $16
	STA PPUMASK
loc_62_8ED0:
	LDA #$01
	STA MMC3_MIRRORING
	LDX Player_Current
	LDA $073A
	BEQ loc_62_8EE8
	LDA $0713
	BNE loc_62_8EE8
	INC $7955
	JMP loc_62_88D8
loc_62_8EE8:
	LDY #$06
	JSR ClearRAMPages
	LDA #$00
	STA $7C1F
	LDA #$80
	STA Music_RequestB
	LDA $0713
	BNE loc_62_8F1D
	LDA $0787
	BEQ loc_62_8F1D
	JSR MapTitleScreenBanks
	LDA #$A8
	STA PPUCTRL_Shadow
	LDA #$20
	STA NMI_Mode
	JMP loc_24_B24E
MapTitleScreenBanks:
	LDA #$19
	STA Page_C000
	LDA #$18
	STA Page_A000
	JMP MapPage_Both
loc_62_8F1D:
	LDA #$28
	STA PPUCTRL_Shadow
	STA PPUCTRL
	JMP loc_62_8FD9
loc_62_8F27:
	JMP loc_62_8D83
loc_62_8F2A:
	LDA #$C0
	STA NMI_Mode
	LDA #$00
	STA IRQ_Mode
	LDA #$00
	STA Map_State
	STA Level_ExitRequest
	LDA #$0A
	STA Page_C000
	JSR MapPage_C000
	LDA #.bank(Map_CardBonusCheck)
	STA Page_A000
	JSR MapPage_A000
	JSR Map_RestorePlayers
	JSR Map_CardBonusCheck
	LDA #.bank(MapTitleScreenBanks_Sub2)
	STA Page_A000
	JSR MapPage_A000
	JSR MapTitleScreenBanks_Sub2
	LDA #$EF
	STA Scroll_Y
	LDA #$00
	STA $7955
	LDA #.bank(LoadLevelPalettes)
	STA Page_A000
	JSR MapPage_A000
	JSR LoadLevelPalettes
	LDA #.bank(Palette_LoadAndReset)
	STA Page_A000
	JSR MapPage_A000
	JSR Palette_LoadAndReset
	LDA #$5E
	STA CHRBank_Regs+1
	LDA #.bank(MapTitleScreenBanks_Sub1)
	STA Page_A000
	JSR MapPage_A000
loc_62_8F88:
	JSR DrawPPUStringNow
	JSR MapTitleScreenBanks_Sub1
	LDA Level_ExitRequest
	BEQ loc_62_8F88
	LDY #$06
	JSR ClearRAMPages
	LDX $072C
	DEX
	LDA #$00
loc_62_8F9D:
	STA $073A
	STA $0713
	DEX
	BPL loc_62_8F9D
	LDX Player_Current
	LDA #$0C
	CPX #$00
	BEQ loc_62_8FB2
	CLC
	ADC #$04
loc_62_8FB2:
	TAY
	LDX #$00
loc_62_8FB5:
	LDA $0715,X
	STA $7C2D,Y
	INY
	INX
	CPX #$03
	BNE loc_62_8FB5
	LDA #$80
	STA Music_RequestB
	LDA World_Current
	CMP #$09
	BEQ loc_62_8FD9
	LDX Player_Current
	INC World_Current
	INC $7981,X
	JMP loc_62_8460
loc_62_8FD9:
	LDA #$C0
	STA NMI_Mode
	LDA #$00
	STA IRQ_Mode
	LDX Player_Current
	LDA #$0C
	CPX #$00
	BEQ loc_62_8FEF
	CLC
	ADC #$04
loc_62_8FEF:
	TAY
	LDX #$00
loc_62_8FF2:
	LDA $0715,X
	STA $7C2D,Y
	INY
	INX
	CPX #$03
	BNE loc_62_8FF2
	LDA $049F
	BEQ loc_62_9006
	DEC $049F
loc_62_9006:
	LDY #$06
	LDA $0713
	BNE loc_62_904A
	LDA Level_Tileset
	CMP #$10
	BCS loc_62_9057
	LDX Player_Current
	LDA $7983,X
	STA $7970
	LDA $7985,X
	STA $7971
	LDA $7987,X
	STA $7972
	LDA $797B,X
	STA $7983,X
	LDA $797D,X
	STA $7985,X
	LDA $797F,X
	STA $7987,X
	LDA $0722,X
	STA $798B,X
	LDA $0724,X
	STA $798D,X
	JMP loc_62_9057
loc_62_904A:
	LDY #$0B
	LDX Player_Current
	LDA $0785
	BNE loc_62_9057
	DEC $0734,X
loc_62_9057:
	LDA #$00
	STA $0785
	LDA #$80
	STA Music_RequestB
	STY $072B
	JMP loc_62_848A
; Puts each player's saved map position (and the world) back.
Map_RestorePlayers:
	LDX $072C
	DEX
loc_62_906B:
	LDA $797B,X
	STA Player_XHi,X
	LDA $797D,X
	STA Objects_XHi+1,X
	LDA $797F,X
	STA Objects_XHi+3,X
	LDA $7998,X
	STA Objects_XHi+7,X
	DEX
	BPL loc_62_906B
	LDX Player_Current
	LDA $7981,X
	STA World_Current
	RTS
; No caller found.
Map_Setup:
	LDA #$01
	STA a:Objects_YHi+4,X
	LDA #$00
	STA Level_Tileset
	STA $20
	STA Objects_YHi+3
	STA $0711
	LDA #$60
	STA $7C41
loc_62_90A2:
	JSR Sprites_HideAll
	JSR PPU_ResetScroll
	JSR PPU_ClearNametables
	LDA #$28
	STA PPUCTRL
	STA PPUCTRL_Shadow
	LDA #$14
	STA CHRBank_Regs
	LDA #$16
	STA CHRBank_Regs+1
	LDX #$20
	STX CHRBank_Regs+2
	INX
	STX CHRBank_Regs+3
	INX
	STX CHRBank_Regs+4
	INX
	STX CHRBank_Regs+5
	JSR MapTilesetBanks
	JSR Map_RestorePlayers
	JSR Map_InitSprites
	LDA #.bank(Map_PrepareTileMem)
	STA Page_A000
	JSR MapPage_A000
	JSR Map_PrepareTileMem
	LDX Player_Current
	LDA $7998,X
	STA Objects_XHi+7,X
	LDA #$28
	STA PPUCTRL
	STA PPUCTRL_Shadow
	LDY #$00
	LDA World_Current
	CMP #$07
	BNE loc_62_9103
	LDX Player_Current
	LDA Objects_XHi+1,X
	CMP #$02
	BNE loc_62_9103
	INY
loc_62_9103:
	STY ExtraObj_XFrac+3
	LDY Player_Current
	LDA $0722,Y
	STA $E9
	LDA $0724,Y
	JSR Scroll_CalcColumns
	LDA $24
	STA $23
	LDA #$20
	STA $060E
	LDA #$02
	JSR DrawPPUString
	LDA #.bank(StatusBar_DrawAll)
	STA Page_A000
	JSR MapPage_A000
	JSR StatusBar_DrawCards
	JSR StatusBar_DrawAll
	JSR StatusBar_DrawCharacter
	JSR StatusBar_DrawWorld
	LDA #$00
	JSR DrawPPUString
	JSR Level_DrawFirstScreen
	LDA ExtraObj_XFrac+3
	BEQ loc_62_9146
	JSR Map_DrawBottomRows
loc_62_9146:
	LDY Player_Current
	LDA $0722,Y
	STA Scroll_X
	STA $E9
	LDA $0724,Y
	STA Scroll_XHi
	JSR Scroll_CalcColumns
loc_62_9158:
	JSR Map_DrawStep
	LDA #$00
	JSR DrawPPUString
	LDA Map_DrawStage
	BNE loc_62_9158
	LDA Map_State
	BNE loc_62_9189
	LDA #$0B
	STA Page_A000
	JSR MapPage_A000
	JSR Map_ScrollCalc
	LDX #$12
	LDA Scroll_X
	BEQ loc_62_917D
	LDX #$13
loc_62_917D:
	TXA
	JSR DrawPPUString
	JSR Map_SharedSub4
	LDA #$00
	JSR DrawPPUString
loc_62_9189:
	LDA #$EF
	STA Scroll_Y
	LDA #$C0
	STA NMI_Mode
	LDA #.bank(LoadLevelPalettes)
	STA Page_A000
	JSR MapPage_A000
	JSR LoadLevelPalettes
	LDA #.bank(Palette_LoadAndReset)
	STA Page_A000
	JSR MapPage_A000
	JSR Palette_LoadAndReset
	LDA #$0B
	STA Page_A000
	JSR MapPage_A000
loc_62_91B0:
	JSR DrawPPUStringNow
	JSR Sprites_HideAll
	JSR WorldMap_Update
	LDA Map_State
	CMP #$06
	BEQ loc_62_91CB
	CMP #$09
	BNE loc_62_91B0
	LDA $072C
	CMP #$01
	BEQ loc_62_91E5
loc_62_91CB:
	LDA #$80
	STA Music_RequestB
	LDA #.bank(Palette_ApplyWait)
	STA Page_A000
	JSR MapPage_A000
	JSR Palette_ApplyWait
	LDA Map_State
	CMP #$09
	BEQ loc_62_91E5
	JMP loc_62_90A2
loc_62_91E5:
	LDA #$00
	STA Map_State
	LDX Player_Current
	LDA $7C41
	AND #$08
	BNE loc_62_9223
	LDA #$04
	STA $0734,X
	LDA Scroll_X
	STA $0722,X
	LDA Scroll_XHi
	STA $0724,X
	LDA Player_XHi,X
	STA $797B,X
	LDA Objects_XHi+1,X
	STA $797D,X
	LDA Objects_XHi+3,X
	STA $797F,X
	LDA World_Current
	STA $7981,X
	LDA #$00
	STA $073C,X
	STA Map_State
	STA $7C41
loc_62_9223:
	LDA #$80
	STA Music_RequestB
	JMP Reset_Main
; No caller found.
Game_NextLivingPlayer:
	JSR Players_FindLiving
	LDY #$00
	STY $072B
	LDX Player_Current
	JMP loc_62_87A7
Title_ScrollDraw:
	JSR Level_ScrollDraw
	JMP MapTitleScreenBanks
Level_UpdateCHRBanks:
	LDA $05D3
	BMI loc_62_9251
	LDY Level_Tileset
	LDA $055D
	BEQ loc_62_9254
	LDA #$3E
	STA CHRBank_Regs+1
loc_62_9251:
	JMP loc_62_9280
loc_62_9254:
	CPY #$0A
	BNE loc_62_9272
	LDY CHRBank_Regs+1
	CPY #$6A
	BEQ loc_62_9280
	LDA Frame_Counter
	AND #$03
	BNE loc_62_9280
	INY
	INY
	CPY #$56
	BNE loc_62_926D
	LDY #$50
loc_62_926D:
	STY CHRBank_Regs+1
	BNE loc_62_9280
loc_62_9272:
	LDA Frame_Counter
	AND #$18
	LSR A
	LSR A
	LSR A
	TAX
	LDA Level_UpdateCHRBanks_Data1,X
	STA CHRBank_Regs+1
loc_62_9280:
	RTS
loc_62_9281:
	LDA #$0E
	STA Page_C000
	JSR MapPage_Both
	JSR Level_DrawFirstScreen
	LDA #$C0
	STA NMI_Mode
	LDA #$80
	STA IRQ_Mode
	LDY #$04
	STY CHRBank_Regs+2
	INY
	STY CHRBank_Regs+3
	INY
	STY CHRBank_Regs+4
	INY
	STY CHRBank_Regs+5
	LDA #$70
	STA $04EB
	LDA #.bank(LoadLevelPalettes)
	STA Page_A000
	JSR MapPage_A000
	JSR LoadLevelPalettes
	LDA #$00
	STA $7955
	LDA #.bank(Palette_LoadAndReset)
	STA Page_A000
	JSR MapPage_A000
	JSR Palette_LoadAndReset
	LDA #.bank(Level_UpdateCHRBanks_Sub1)
	STA Page_A000
	JSR MapPage_A000
loc_62_92CF:
	JSR DrawPPUStringNow
	LDA $04E6
	AND #$04
	BNE loc_62_92E6
	LDA $04EB
	BEQ loc_62_92E6
	STA Music_Request
	LDA #$00
	STA $04EB
loc_62_92E6:
	JSR Sprites_HideAll
	JSR Level_UpdateCHRBanks_Sub1
	LDA a:Level_ExitRequest
	BEQ loc_62_92CF
	LDA #.bank(Palette_ApplyWait)
	STA Page_A000
	JSR MapPage_A000
	JSR Palette_ApplyWait
	LDA #$80
	STA Music_RequestB
	LDA #$18
	STA $16
	JSR DrawPPUStringNow
	LDA #$00
	STA PPUCTRL
	STA PPUMASK
	LDA #$00
	STA $0713
	LDA $0785
	BNE loc_62_9343
	LDA #$07
	JSR Counter_Inc99
	LDA #$A8
	STA PPUCTRL
	STA PPUCTRL_Shadow
	JSR Map_RestorePlayers
	LDA #$00
	STA a:Level_ExitRequest
	LDA #$0A
	STA $0440
	LDA #$00
	STA $0428
	STA $0711
	LDA #$5F
	STA a:$00E5
	JMP loc_62_88BD
loc_62_9343:
	INC $0713
	JMP loc_62_8ED0
; Y = a player who still has lives ($0734,Y positive), counting down.
Players_FindLiving:
	LDY $072C
	CPY #$01
	BEQ loc_62_935C
	DEY
loc_62_9351:
	LDA $0734,Y
	BPL loc_62_935B
	DEY
	BPL loc_62_9351
	BMI loc_62_935C
loc_62_935B:
	RTS
loc_62_935C:
	LDA #$00
	STA $7975
	RTS
; Maps Tileset_BankC000/A000 of Level_Tileset at $C000 and $A000.
MapTilesetBanks:
	LDY Level_Tileset
	LDA Tileset_BankC000,Y
	STA Page_C000
	LDA Tileset_BankA000,Y
	STA Page_A000
	JMP MapPage_Both
DrawPPUString:
	PHA
	ASL A
	TAY
	LDA PPUStringPtrs,Y
	STA $69
	LDA PPUStringPtrs+1,Y
	STA $6A
	LDA #.bank(PPU_DrawStrings)
	STA Page_A000
	JSR MapPage_A000
	JSR PPU_DrawStrings
	PLA
	BNE loc_62_9395
	STA PPU_BufferLen
	STA PPU_Buffer
loc_62_9395:
	JMP MapTilesetBanks
Tileset_ThresholdPtrs:
Tileset_LoadThresholds_Data1 = * + 1
	.word Tileset_Thresholds
	.word Tileset_Thresholds
	.word Tileset_Thresholds
	.word Tileset_Thresholds
	.word Tileset_Thresholds
	.word Tileset_Thresholds
	.word Tileset_Thresholds
	.word Tileset_Thresholds
	.word Tileset_Thresholds
	.word Tileset_Thresholds
	.word Tileset_Thresholds
	.word Tileset_Thresholds
	.word Tileset_Thresholds
	.word Tileset_Thresholds
	.word Tileset_Thresholds
	.word Tileset_Thresholds
	.word Tileset_NoThresholds
	.word Tileset_NoThresholds
	.word Tileset_LoadThresholds_Data1_11
	.word Tileset_NoThresholds
Tileset_NoThresholds:
	.byte $FF, $FF, $FF, $FF
Tileset_LoadThresholds:
	LDA Level_Tileset
	ASL A
	TAY
	LDA Tileset_ThresholdPtrs,Y
	STA Temp_00
	LDA Tileset_LoadThresholds_Data1,Y
	STA Temp_01
	LDY #$07
loc_62_93D5:
	LDA (Temp_00),Y
	STA $7CE3,Y
	DEY
	BPL loc_62_93D5
	RTS
	.byte $00, $30, $70, $B0, $EF, $21, $22, $23, $28, $29, $6E, $2E, $2E, $6E, $6E, $8E
	.byte $4E, $4E, $8E, $8E, $73, $33, $33, $73, $73, $6D, $2D, $2D, $6D, $6D
ObjectRAM_ClearExtras:
	LDY #$1C
loc_62_93FE:
	LDA #$00
	STA ExtraObj_ID+1,Y
	DEY
	BPL loc_62_93FE
	RTS
; Unused: no caller found.
Unused_9407:
	LDA $0453
	CLC
	ADC $0456
	STA $0453
	LDA Objects_Var3+6
	ADC #$00
	STA Objects_Var3+6
	LDA $0460
	CMP #$04
	BEQ loc_62_9456
	LDA $045F
	CMP #$FF
	BNE loc_62_9456
	LDY Objects_Var3+4
	LDA ExtraObj_ID+4,Y
	CMP #$28
	BCS loc_62_9456
	LDA Objects_Var3+6
	CMP #$23
	BCC loc_62_9456
	LDA $0453
	CMP #$C0
	BCC loc_62_9456
	LDA #$28
	STA Objects_Var3+6
	LDA $0453
	AND #$1F
	STA $0453
	LDA Objects_Var3+4
	AND #$02
	BEQ loc_62_9456
	STX $045F
loc_62_9456:
	RTS
; No caller found.
Unused_9457:
	LDA $0453
	AND #$C0
	STA $0454
	LDA Objects_Var3+6
	AND #$0F
	STA Objects_Var3+7
	CLC
	ROR Objects_Var3+7
	ROR $0454
	CLC
	ROR Objects_Var3+7
	ROR $0454
	LDA $0453
	AND #$1F
	LSR A
	CLC
	ADC $0454
	STA $0454
	RTS
; No caller found.
Unused_9483:
	LDA $0453
	AND #$01
	STA $0455
	LDA $0453
	AND #$20
	BNE loc_62_9498
	ASL $0455
	JMP loc_62_949C
loc_62_9498:
	SEC
	ROL $0455
loc_62_949C:
	RTS
PPU_AddrFromTilePos:
	ASL A
	ADC #$00
	ASL A
	ADC #$00
	STA Temp_0C
	TXA
	LSR A
	LSR A
	LSR A
	STA Temp_0D
	LDA Temp_0C
	AND #$03
	ORA #$28
	STA Temp_0E
	LDA Temp_0C
	AND #$C0
	ORA Temp_0D
	STA Temp_0F
	RTS
Player_ScaledIndex:
	TYA
	PHA
	TXA
	PHA
	LDA #$00
	STA Temp_0F
	LDY Player_Current
	CPY #$00
	BEQ loc_62_94D5
loc_62_94CB:
	LDA Temp_0F
	CLC
	ADC #$00
	STA Temp_0F
	DEY
	BNE loc_62_94CB
loc_62_94D5:
	TXA
	CLC
	ADC Temp_0F
	TAX
	INC Player_Cards,X
	PLA
	TAX
	PLA
	TAY
	RTS
; A:$E9 = scroll position: the next columns to draw ($23/$24), or rows in a vertical level.
Scroll_CalcColumns:
	LDY Level_IsVertical
	BNE loc_62_94F9
	LDX #$03
loc_62_94E9:
	LSR A
	ROR $E9
	DEX
	BPL loc_62_94E9
	LDA $E9
	STA $24
	CLC
	ADC #$10
	STA $23
	RTS
loc_62_94F9:
	LDA $E9
	BEQ loc_62_950B
	SEC
	SBC #$10
	STA $E9
	CMP #$F0
	BCC loc_62_950B
	SEC
	SBC #$11
	STA $E9
loc_62_950B:
	LDA $E9
	STA $23
	CLC
	ADC #$E0
	BCC loc_62_9516
	ADC #$10
loc_62_9516:
	CMP #$F0
	BCC loc_62_951F
	AND #$0F
	CLC
	ADC #$01
loc_62_951F:
	STA $24
	RTS
; Clears RAM pages Y down to 0, except page 1 (the stack).
ClearRAMPages:
	STY Temp_01
	LDY #$00
	STY Temp_00
	TYA
loc_62_9529:
	LDX Temp_01
	CPX #$01
	BEQ loc_62_9531
	STA (Temp_00),Y
loc_62_9531:
	DEY
	BNE loc_62_9529
	DEC Temp_01
	BPL loc_62_9529
	RTS
; Points $69 at PPUStringPtrs entry $5E and waits for the NMI to draw it.
DrawPPUStringNow:
	LDA $5E
	ASL A
	TAY
	LDA PPUStringPtrs,Y
	STA $69
	LDA PPUStringPtrs+1,Y
	STA $6A
	LDA #$01
	STA $1C
	LDA #$00
	STA Frame_SyncFlag
loc_62_954F:
	LDA Frame_SyncFlag
	BPL loc_62_954F
	LDA #$00
	STA $1C
	CLI
	RTS
; Stores A at offset Y of every one of the 15 screens of tile memory ($1B0 bytes each), then INY.
TileMem_SetAllScreens:
	STA $6000,Y
	STA $61B0,Y
	STA $6360,Y
	STA $6510,Y
	STA $66C0,Y
	STA $6870,Y
	STA $6A20,Y
	STA $6BD0,Y
	STA $6D80,Y
	STA $6F30,Y
	STA $70E0,Y
	STA $7290,Y
	STA $7440,Y
	STA $75F0,Y
	STA $77A0,Y
	INY
	RTS
; As TileMem_SetAllScreens, from row 12 of each screen.
TileMem_SetAllScreensLow:
	STA $60C0,Y
	STA $6270,Y
	STA $6420,Y
	STA $65D0,Y
	STA $6780,Y
	STA $6930,Y
	STA $6AE0,Y
	STA $6C90,Y
	STA $6E40,Y
	STA $6FF0,Y
	STA $71A0,Y
	STA $7350,Y
	STA $7500,Y
	STA $76B0,Y
	STA $7860,Y
	RTS
; By $06D8 (low 5 bits of a layout header byte).
LevelHeader_PtrLo:
	.byte $00, $08, $10, $1C, $0C, $82, $58, $68, $58, $30, $34, $6E, $18, $38, $22, $24
	.byte $2C, $5C, $58, $6C, $F6, $34, $28, $80, $84, $48, $4A, $76
LevelHeader_PtrHi:
	.byte $00, $60, $60, $60, $60, $60, $60, $60, $60, $60, $6A, $60, $60, $60, $60, $5E
	.byte $2E, $5E, $60, $60, $60, $50, $60, $60, $60, $60, $60, $60
Level_InitByTileset_Data9:
	.byte $01, $00, $00, $01, $00, $00, $00, $01
Level_InitByTileset_Data10:
	.byte $70, $40, $00, $40, $70, $B0, $F0, $80
Level_InitByTileset_Data11:
	.byte $EF, $00, $00, $EF, $30, $70, $B0, $EF
Level_InitByTileset_Data12:
	.byte $04, $05, $03, $00
Level_InitByTileset_Data13:
	.byte $10, $20, $30, $40, $50, $60, $70, $80, $90, $0D, $09, $1C, $14, $2C, $34, $3C
	.byte $44, $4C, $54, $5C, $64, $6C, $74, $84, $C0, $8C, $00
Level_InitByTileset_Data14:
	.byte $00, $18
Level_SwitchArea_Sub2:
	LDY Level_Tileset
	LDA Tileset_BankA000,Y
	STA Page_A000
	JSR MapPage_A000
	LDY #$04
	LDA (Level_LayoutPtr),Y
	AND #$0F
	TAY
	LDA #$1A
	STA Page_A000
	JSR MapPage_A000
	TYA
	RTS
loc_62_9644:
	LDA #$00
	STA TileMem_Offset
	STA $05E0
	STA $04BD
	STA $04BE
	LDY #$04
	LDA $03C7
	CMP #$80
	BEQ loc_62_9697
	LDY #$00
	LDA (Level_LayoutPtr),Y
	STA Level_NextLayout
	INY
	LDA (Level_LayoutPtr),Y
	STA Level_NextLayout+1
	INY
	LDA (Level_LayoutPtr),Y
	STA Level_NextObjects
	INY
	LDA (Level_LayoutPtr),Y
	STA Level_NextObjects+1
	INY
	LDA $03C7
	BNE loc_62_9697
	LDA (Level_LayoutPtr),Y
	AND #$E0
	LSR A
	LSR A
	LSR A
	LSR A
	LSR A
	TAX
	LDA Level_InitByTileset_Data9,X
	STA Player_YHi
	LDA Level_InitByTileset_Data10,X
	STA Player_Y
	LDA #$00
	STA Player_XHi
	LDA Level_InitByTileset_Data11,X
	STA Scroll_Y
loc_62_9697:
	LDA (Level_LayoutPtr),Y
	PHA
	AND #$0F
	STA $22
	STA $0372
	PLA
	AND #$10
	STA $03D1
	INY
	LDA (Level_LayoutPtr),Y
	AND #$07
	STA Level_PaletteIndex
	LDA (Level_LayoutPtr),Y
	AND #$18
	LSR A
	LSR A
	LSR A
	ORA #$08
	STA $0739
	LDA (Level_LayoutPtr),Y
	AND #$60
	LSR A
	LSR A
	LSR A
	LSR A
	LSR A
	STA $03D7
	LDA (Level_LayoutPtr),Y
	AND #$80
	ASL A
	ROL A
	AND #$01
	TAX
	LDA Level_InitByTileset_Data14,X
	STA $04EF
	INY
	LDA (Level_LayoutPtr),Y
	AND #$80
	STA $0375
	LDA (Level_LayoutPtr),Y
	AND #$60
	LSR A
	LSR A
	LSR A
	LSR A
	LSR A
	STA $03D5
	CMP #$02
	BNE loc_62_96FD
	LDX #$00
	LDA Scroll_Y
	CMP #$B0
	BCC loc_62_96F8
	LDX #$EF
loc_62_96F8:
	STX Scroll_Y
	STX $7996
loc_62_96FD:
	LDA (Level_LayoutPtr),Y
	AND #$10
	STA Level_IsVertical
	BEQ loc_62_972C
	LDX $03C7
	BNE loc_62_9715
	LDA $0372
	STA $13
	STA Player_YHi
	JMP loc_62_972C
loc_62_9715:
	LDA #$00
	STA $0372
	LDA Player_YHi
	BEQ loc_62_9727
	LDA $22
	STA $13
	STA Player_YHi
	STA $0372
loc_62_9727:
	LDA $13
	STA $7995
loc_62_972C:
	LDA (Level_LayoutPtr),Y
	AND #$0F
	STA Level_NextTileset
	INY
	LDA (Level_LayoutPtr),Y
	AND #$E0
	LSR A
	LSR A
	LSR A
	LSR A
	LSR A
	STA $0538
	LDA (Level_LayoutPtr),Y
	AND #$1F
	STA $06D8
	INY
	LDA $03C7
	BNE loc_62_9761
	LDA (Level_LayoutPtr),Y
	AND #$C0
	CLC
	ROL A
	ROL A
	ROL A
	TAX
	LDA Level_InitByTileset_Data12,X
	STA $05CE
	BNE loc_62_9761
	INC $05D3
loc_62_9761:
	LDA $1E
	CMP #$03
	BNE loc_62_976B
	LDA #$8C
	BNE loc_62_9786
loc_62_976B:
	CMP #$04
	BNE loc_62_9773
	LDA #$C0
	BNE loc_62_9786
loc_62_9773:
	LDA (Level_LayoutPtr),Y
	AND #$1F
	TAX
	LDA Level_InitByTileset_Data13,X
	LDX Music_Current
	CPX #$A0
	BEQ loc_62_9789
	CPX #$0A
	BEQ loc_62_9789
loc_62_9786:
	STA $04EB
loc_62_9789:
	STA $04EC
	LDA Level_LayoutPtr
	CLC
	ADC #$09
	STA Level_LayoutPtr
	LDA Level_LayoutPtr+1
	ADC #$00
	STA Level_LayoutPtr+1
loc_62_9799:
	LDY #$00
	LDA (Level_LayoutPtr),Y
	CMP #$FF
	BEQ loc_62_97DF
	STA Temp_0E
	INY
	LDA (Level_LayoutPtr),Y
	STA Temp_0F
	INY
	LDA (Level_LayoutPtr),Y
	STA LevelGen_Param
	INY
	TYA
	CLC
	ADC Level_LayoutPtr
	STA Level_LayoutPtr
	LDA Level_LayoutPtr+1
loc_62_97B7:
	ADC #$00
	STA Level_LayoutPtr+1
	LDA Temp_0E
	AND #$E0
	CMP #$E0
	BNE loc_62_97C9
	JSR Level_InitByTileset_Sub1
	JMP loc_62_9799
loc_62_97C9:
	JSR TileMem_SetPos
	LDA LevelGen_Param
	AND #$F0
	BEQ loc_62_97D9
	JSR Level_VariableGenerator
	JMP loc_62_97DC
loc_62_97D9:
	JSR Level_FixedGenerator
loc_62_97DC:
	JMP loc_62_9799
loc_62_97DF:
	RTS
; Temp_0E/0F = block position: TileMem_Offset and the screen's pointer.
TileMem_SetPos:
	LDA Temp_0E
	ASL A
	ASL A
	ASL A
	ASL A
	STA Temp_06
	LDA Temp_0F
	AND #$0F
	ORA Temp_06
	STA TileMem_Offset
	LDA Temp_0F
	AND #$F0
	LSR A
	LSR A
	LSR A
	TAX
	LDA Level_IsVertical
	BEQ loc_62_980E
	TXA
	LSR A
	TAX
	LDA TileMem_VScreenLo,X
	STA TileMem_Ptr
	LDA TileMem_VScreenHi,X
	STA TileMem_Ptr+1
	JMP loc_62_982A
loc_62_980E:
	CPX #$1E
	BNE loc_62_9814
	DEX
	DEX
loc_62_9814:
	LDA TileMem_ScreenPtrs,X
	STA TileMem_Ptr
	LDA TileMem_ScreenPtrs+1,X
	STA TileMem_Ptr+1
	STA Temp_04
	INC Temp_04
	LDA Temp_0E
	AND #$10
	BEQ loc_62_982A
	INC TileMem_Ptr+1
loc_62_982A:
	LDA TileMem_Ptr+1
	STA Temp_05
	RTS
; Shifts the random bytes at Random_Bytes along, feeding in bit 1 of the first two XORed.
Random_Next:
	LDX #$00
	LDY #$09
	LDA Random_Bytes
	AND #$02
	STA Temp_00
	LDA Random_Bytes+1
	AND #$02
	EOR Temp_00
	CLC
	BEQ loc_62_9845
	SEC
loc_62_9845:
	ROR Random_Bytes,X
	INX
	DEY
	BNE loc_62_9845
	RTS
TileMem_ReadAt_Data1:
	.byte $80, $40, $20, $10, $08, $04, $02, $01
TileMem_ReadAt:
	TYA
	PHA
	TXA
	PHA
	LDA Temp_0F
	PHA
	LDA Temp_0C
	PHA
	LDA Temp_0F
	LSR A
	LSR A
	LSR A
	LSR A
	STA Temp_0F
	LDA Temp_0E
	ASL A
	ASL A
	ASL A
	ASL A
	ORA Temp_0F
	STA Temp_0F
	LDA Temp_0F
	AND #$F8
	LSR A
	LSR A
	ORA Temp_0C
	STA Temp_0C
	LDA $03C8
	BEQ loc_62_9887
	LDA Temp_0C
	CLC
	ADC #$40
	STA Temp_0C
loc_62_9887:
	LDA Temp_0F
	AND #$07
	TAX
	LDY Temp_0C
	LDA $7C63,Y
	ORA TileMem_ReadAt_Data1,X
	STA $7C63,Y
	PLA
	STA Temp_0C
	PLA
	STA Temp_0F
	PLA
	TAX
	PLA
	TAY
	RTS
Tileset_BlockTables:
	.word Blocks_B11
	.word Blocks_B15
	.word Blocks_B21
	.word Blocks_B16
	.word Blocks_B17
	.word Blocks_B40
	.word Blocks_B18
	.word Blocks_B44
	.word Blocks_B18
	.word Blocks_B20
	.word Blocks_B23
	.word Blocks_B19
	.word Blocks_B17
	.word Blocks_B19
	.word Blocks_B13
	.word Blocks_B45
	.word Blocks_B22
	.word Blocks_B22
	.word Blocks_B14
	.word Blocks_B22
Level_InitByTileset:
	LDA Level_Tileset
	JSR JumpTable_Dispatch
Level_InitByTileset_Table:
	.word $0000
	.word Level_InitByTileset_Table_01
	.word Level_InitByTileset_Table_02
	.word Level_InitByTileset_Table_03
	.word loc_17_A408
	.word Level_InitByTileset_Table_05
	.word Level_InitByTileset_Table_06
	.word Level_InitByTileset_Table_07
	.word Level_InitByTileset_Table_08
	.word Level_InitByTileset_Table_09
	.word Level_InitByTileset_Table_0A
	.word Level_InitByTileset_Table_0B
	.word loc_17_A408
	.word Level_InitByTileset_Table_0D
	.word Level_InitByTileset_Table_0E
	.word Level_InitByTileset_Table_0F
	.word loc_22_C400
	.word loc_22_C400
	.word Level_InitByTileset_Table_12
	.word loc_22_C400
Level_VariableGenerator:
	LDA Level_Tileset
	JSR JumpTable_Dispatch
Level_VariableGenByTileset:
	.word LevelGen_B11_Variable
	.word LevelGen_B15_Variable
	.word LevelGen_B21_Variable
	.word LevelGen_B16_Variable
	.word LevelGen_B17_Variable
	.word LevelGen_B40_Variable
	.word LevelGen_B18_Variable
	.word LevelGen_B44_Variable
	.word LevelGen_B18_Variable
	.word LevelGen_B20_Variable
	.word LevelGen_B23_Variable
	.word LevelGen_B19_Variable
	.word LevelGen_B17_Variable
	.word LevelGen_B19_Variable
	.word LevelGen_B13_Variable
	.word LevelGen_B45_Variable
	.word LevelGen_B22_Variable
	.word LevelGen_B22_Variable
	.word LevelGen_B14_Variable
	.word LevelGen_B22_Variable
Level_FixedGenerator:
	LDA Level_Tileset
	JSR JumpTable_Dispatch
Level_FixedGenByTileset:
	.word LevelGen_B11_Variable
	.word LevelGen_B15_Fixed
	.word LevelGen_B21_Fixed
	.word LevelGen_B16_Fixed
	.word LevelGen_B17_Fixed
	.word LevelGen_B40_Fixed
	.word LevelGen_B18_Fixed
	.word LevelGen_B44_Fixed
	.word LevelGen_B18_Fixed
	.word LevelGen_B20_Fixed
	.word LevelGen_B23_Fixed
	.word LevelGen_B19_Fixed
	.word LevelGen_B17_Fixed
	.word LevelGen_B19_Fixed
	.word LevelGen_B13_Fixed
	.word LevelGen_B45_Fixed
	.word LevelGen_B22_Fixed
	.word LevelGen_B22_Fixed
	.word LevelGen_B14_Fixed
	.word LevelGen_B22_Fixed
Level_DrawFirstScreen_Data1:
	.byte $01, $FF
Level_DrawFirstScreen_Data2:
	.byte $08, $F8
Level_DrawFirstScreen_Data3:
	.byte $00, $08
Level_SharedData1:
	.byte $0C, $0F, $15, $10, $11, $28, $12, $2C, $12, $14, $17, $13, $11, $13, $0D, $2D
	.byte $16, $16, $0E, $16
Level_DrawFirstScreen:
	LDA Level_IsVertical
	BNE loc_62_99C4
	LDX $5B
	LDA Scroll_X
	STA $5C,X
loc_62_9979:
	LDY Level_Tileset
	LDA Level_SharedData1,Y
	STA Page_A000
	JSR MapPage_A000
	JSR Level_DrawColumn
	LDA #.bank(PPU_DrawQueuedColumn)
	STA Page_A000
	JSR MapPage_A000
	JSR PPU_DrawQueuedColumn
	LDX $5B
	LDA $5C,X
	CLC
	ADC Level_DrawFirstScreen_Data2,X
	STA $5C,X
	JSR Level_QueueColumnTiles
	JSR PPU_DrawQueuedColumn
	LDX $5B
	LDA $5C,X
	AND #$08
	CMP Level_DrawFirstScreen_Data3,X
	BNE loc_62_99B6
	LDA $23,X
	CLC
	ADC Level_DrawFirstScreen_Data1,X
	STA $23,X
loc_62_99B6:
	DEC $060E
	BNE loc_62_9979
	LDA #$FF
	STA $5C
	STA $5D
	JMP MapTilesetBanks
loc_62_99C4:
	LDA #$00
	STA $5B
	LDA #$E0
	STA Scroll_Y
	CLC
	ADC #$08
	STA $5C
	LDY $0372
	DEY
	TYA
	ORA #$E0
	STA $23
loc_62_99DA:
	LDY Level_Tileset
	LDA Level_SharedData1,Y
	STA Page_A000
	JSR MapPage_A000
	JSR Level_DrawRow
	LDA #.bank(PPU_DrawQueuedRow)
	STA Page_A000
	JSR MapPage_A000
	JSR PPU_DrawQueuedRow
	JSR PPU_DrawQueuedRow
	LDA Scroll_Y
	CLC
	ADC #$08
	STA Scroll_Y
	CMP #$F0
	BNE loc_62_9A0D
	INC $23
	LDA $23
	AND #$0F
	STA $23
	JMP loc_62_9A1A
loc_62_9A0D:
	LDA Scroll_Y
	AND #$08
	BNE loc_62_9A1A
	LDA $23
	CLC
	ADC #$10
	STA $23
loc_62_9A1A:
	LDA Scroll_Y
	CMP #$D0
	BNE loc_62_99DA
	LDA #$00
	STA Scroll_Y
	STA $5C
	RTS
; When the scroll has moved on 8 pixels: queues the next column (or row, in a vertical level) of tiles.
Level_ScrollDraw:
	LDA Level_IsVertical
	BNE loc_62_9A66
	LDX $5B
	LDA Scroll_X
	AND #$F8
	CMP $5C,X
	BEQ loc_62_9A5D
	TAY
	LDA $060E
	BNE loc_62_9A4F
	LDA Scroll_X
	AND #$07
	CPX #$00
	BNE loc_62_9A4B
	CMP #$02
	BCS loc_62_9A4F
	JMP loc_62_9A5D
loc_62_9A4B:
	CMP #$05
	BCS loc_62_9A5D
loc_62_9A4F:
	STY $5C,X
	LDA $5B
	EOR #$01
	TAX
	LDA #$FF
	STA $5C,X
	JSR Level_DrawColumn
loc_62_9A5D:
	LDA $0707
	BEQ loc_62_9A65
	JSR Level_QueueColumnTiles
loc_62_9A65:
	RTS
loc_62_9A66:
	LDA Scroll_Y
	AND #$F8
	CMP $5C
	BEQ loc_62_9A86
	LDA Scroll_Y
	AND #$F8
	STA $5C
Level_DrawRow:
	LDY Level_Tileset
	LDA Level_SharedData1,Y
	STA Page_A000
	JSR MapPage_A000
	JSR Level_RowPPUAddr
	JSR Level_QueueRowTiles
loc_62_9A86:
	RTS
	.byte $00, $01
Level_DrawColumn:
	LDY Level_Tileset
	LDA Level_SharedData1,Y
	STA Page_A000
	JSR MapPage_A000
	LDX $5B
	LDA $5C,X
	AND #$08
	LSR A
	LSR A
	LSR A
	STA $F4
	LDX $5B
	LDA Scroll_X
	AND #$0F
	CPX #$00
	BNE loc_62_9AB1
	CMP #$04
	BCS loc_62_9AB5
	JMP loc_62_9ABA
loc_62_9AB1:
	CMP #$0C
	BCS loc_62_9ABA
loc_62_9AB5:
	LDA #$01
	STA $0707
loc_62_9ABA:
	LDA Level_Tileset
	ASL A
	TAY
	LDA Tileset_BlockTables,Y
	STA Temp_0A
	STA Temp_0C
	LDX Tileset_BlockTables+1,Y
	LDA $F4
	BEQ loc_62_9ACF
	INX
	INX
loc_62_9ACF:
	STX Temp_0B
	INX
	STX Temp_0D
	LDX $5B
	LDA $23,X
	AND #$F0
	LSR A
	LSR A
	LSR A
	TAY
	LDA TileMem_ScreenPtrs,Y
	STA Temp_0E
	LDA TileMem_ScreenPtrs+1,Y
	STA Temp_0F
	LDA #$1A
	STA Temp_00
	LDA $23,X
	AND #$0F
	STA Temp_01
	LDX #$00
loc_62_9AF4:
	LDY Temp_01
loc_62_9AF6:
	LDA (Temp_0E),Y
	TAY
	LDA (Temp_0A),Y
	STA $037B,X
	LDA (Temp_0C),Y
	STA $037C,X
	LDA Temp_01
	CLC
	ADC #$10
	STA Temp_01
	BCC loc_62_9B0E
	INC Temp_0F
loc_62_9B0E:
	INX
	INX
	DEC Temp_00
	BPL loc_62_9AF4
	LDX $5B
	LDA $23,X
	AND #$0F
	ASL A
	ORA $F4
	STA $037A
	LDA #$20
	STA $0379
	JMP MapTilesetBanks
Level_QueueColumnTiles_Data1:
	.byte $F1, $01
Level_QueueColumnTiles_Data2:
	.byte $FF, $0F
Level_QueueColumnTiles:
	LDX $5B
	LDY $23,X
	TYA
	AND #$01
	BEQ loc_62_9B3B
	TYA
	CLC
	ADC Level_QueueColumnTiles_Data2,X
	TAY
loc_62_9B3B:
	STY Temp_00
	LDA #$00
	STA Temp_01
loc_62_9B41:
	LDA Temp_00
	AND #$F0
	LSR A
	LSR A
	LSR A
	TAY
	LDA TileMem_ScreenPtrs,Y
	STA Temp_0E
	LDA TileMem_ScreenPtrs+1,Y
	STA Temp_0F
	LDX Temp_01
	LDA Temp_00
	AND #$0F
	TAY
loc_62_9B5A:
	LDA (Temp_0E),Y
	AND #$C0
	STA $25,X
	TYA
	CLC
	ADC #$10
	TAY
	BCC loc_62_9B69
	INC Temp_0F
loc_62_9B69:
	INX
	STX Temp_01
	CPX #$1B
	BNE loc_62_9B84
	LDX $5B
	LDY $23,X
	TYA
	AND #$01
	BNE loc_62_9B7F
	TYA
	CLC
	ADC Level_QueueColumnTiles_Data1,X
	TAY
loc_62_9B7F:
	STY Temp_00
	JMP loc_62_9B41
loc_62_9B84:
	CPX #$36
	BNE loc_62_9B5A
	LDY #$00
	LDX #$00
loc_62_9B8C:
	LDA $25,X
	LSR A
	LSR A
	ORA $40,X
	LSR A
	LSR A
	ORA $26,X
	LSR A
	LSR A
	ORA $41,X
	STA $03B3,Y
	INX
	INX
	CPY #$07
	BNE loc_62_9BAC
	LDA $03B3,Y
	AND #$0F
	STA $03B3,Y
	DEX
loc_62_9BAC:
	INY
	CPY #$0E
	BNE loc_62_9B8C
	LDA #$23
	STA $03B1
	LDX $5B
	LDA $23,X
	AND #$0F
	LSR A
	ORA #$C0
	STA $03B2
	LDA #$00
	STA $0707
	RTS
Level_RowPPUAddr:
	LDX $5B
	LDA $23,X
	AND #$C0
	LSR A
	LSR A
	LSR A
	LSR A
	LSR A
	LSR A
	CLC
	ADC #$20
	STA $0379
	LDA $23,X
	AND #$30
	ASL A
	ASL A
	STA $037A
	LDA Scroll_Y
	AND #$08
	BEQ loc_62_9BF2
	LDA $037A
	CLC
	ADC #$20
	STA $037A
loc_62_9BF2:
	RTS
Level_QueueRowTiles:
	LDX $5B
	LDA $23,X
	AND #$0F
	TAY
	LDA TileMem_VScreenLo,Y
	STA TileMem_Ptr
	LDA TileMem_VScreenHi,Y
	STA TileMem_Ptr+1
	LDA $23,X
	AND #$F0
	STA Temp_08
	LDA #$00
	STA Temp_09
loc_62_9C0E:
	LDY Temp_08
	LDA (TileMem_Ptr),Y
	STA Temp_0A
	INC Temp_08
	JSR Tileset_GetBlockTable
	LDX Temp_09
	LDA Scroll_Y
	AND #$08
	BEQ loc_62_9C23
	INC Temp_0D
loc_62_9C23:
	LDA (Temp_0C),Y
	STA $037B,X
	INX
	INC Temp_0D
	INC Temp_0D
	LDA (Temp_0C),Y
	STA $037B,X
	INX
	STX Temp_09
	CPX #$20
	BCC loc_62_9C0E
	LDA $037A
	CMP #$20
	BEQ loc_62_9C46
	CMP #$A0
	BEQ loc_62_9C46
	BNE loc_62_9C4C
loc_62_9C46:
	JSR Level_AttrPPUAddr
	JSR Level_QueueAttributes
loc_62_9C4C:
	RTS
Level_AttrPPUAddr:
	LDA #$23
	STA $03B1
	LDX $5B
	LDA $23,X
	AND #$C0
	LSR A
	LSR A
	CLC
	ADC #$C0
	STA $03B2
	LDA $23,X
	AND #$20
	BEQ loc_62_9C6F
	LDA $03B2
	CLC
	ADC #$08
	STA $03B2
loc_62_9C6F:
	RTS
Level_QueueAttributes:
	LDX $5B
	LDA $23,X
	AND #$0F
	TAY
	LDA TileMem_VScreenLo,Y
	STA TileMem_Ptr
	LDA TileMem_VScreenHi,Y
	STA TileMem_Ptr+1
	LDA $23,X
	AND #$F0
	STA Temp_08
	AND #$10
	BNE loc_62_9C92
	LDA Temp_08
	CLC
	ADC #$10
	STA Temp_08
loc_62_9C92:
	INC Temp_08
	LDA #$00
	STA Temp_07
loc_62_9C98:
	LDY Temp_08
	JSR Level_PackAttrBits
	TYA
	SEC
	SBC #$0F
	TAY
	JSR Level_PackAttrBits
	INC Temp_08
	INC Temp_08
	INC Temp_07
	LDA Temp_07
	CMP #$08
	BCC loc_62_9C98
	LDA $03B2
	CMP #$F8
	BNE loc_62_9CC5
	LDY #$07
loc_62_9CBA:
	LDA $03B3,Y
	AND #$0F
	STA $03B3,Y
	DEY
	BPL loc_62_9CBA
loc_62_9CC5:
	RTS
; Temp_0C/0D = the current tileset's 16x16 block table.
Tileset_GetBlockTable:
	LDA Level_Tileset
	ASL A
	TAX
	LDA Tileset_BlockTables,X
	STA Temp_0C
	LDA Tileset_BlockTables+1,X
	STA Temp_0D
	LDY Temp_0A
	RTS
Level_PackAttrBits:
	LDX Temp_07
	LDA (TileMem_Ptr),Y
	ASL A
	ROL $03B3,X
	ASL A
	ROL $03B3,X
	DEY
	LDA (TileMem_Ptr),Y
	ASL A
	ROL $03B3,X
	ASL A
	ROL $03B3,X
	RTS
Player_DetectTiles_Sub2:
	LDA Temp_0C
	PHA
	TAY
	LDA Temp_0D
	PHA
	JSR Coord_AddYWrap
	STA Temp_0D
	LDA TileMem_VScreenLo,Y
	STA TileMem_Ptr
	LDA TileMem_VScreenHi,Y
	STA TileMem_Ptr+1
	LDA Temp_0D
	AND #$F0
	STA Temp_0E
	LDA Temp_0F
	LSR A
	LSR A
	LSR A
	LSR A
	ORA Temp_0E
	TAY
	PLA
	STA Temp_0D
	PLA
	STA Temp_0C
	LDA (TileMem_Ptr),Y
	STA $E5
	RTS
Coord_RowOffsets:
	.byte $00, $10, $20, $30, $40, $50, $60, $70, $80, $90, $A0, $B0, $C0, $D0, $E0, $F0
; Adds to a Y position, skipping rows $F0-$FF (Y = high byte, incremented on wrap).
Coord_AddYWrap:
	CPY #$00
	BMI loc_62_9D42
	CLC
	ADC Coord_RowOffsets,Y
	BCS loc_62_9D3E
	CMP #$F0
	BCC loc_62_9D42
loc_62_9D3E:
	CLC
	ADC #$10
	INY
loc_62_9D42:
	RTS
Player_Update_Sub46:
	CPY #$00
	BMI loc_62_9D4E
	SEC
	SBC Coord_RowOffsets,Y
	BCS loc_62_9D4E
	DEY
loc_62_9D4E:
	RTS
TileMem_PointAt:
	LDA #$00
	STA $E6
	STA $E7
	STA $E8
	LDA Temp_0F
	LSR A
	LSR A
	LSR A
	LSR A
	STA $E4
	LDA Temp_0E
	AND #$0F
	ASL A
	TAX
	LDA TileMem_ScreenPtrs,X
	STA TileMem_Ptr
	LDA TileMem_ScreenPtrs+1,X
	STA TileMem_Ptr+1
	LDA Temp_0C
	BEQ loc_62_9D75
	INC TileMem_Ptr+1
loc_62_9D75:
	LDA Temp_0D
	AND #$F0
	ORA $E4
	STA Temp_0B
	TAY
	LDA (TileMem_Ptr),Y
	STA $E5
	LDY Level_Tileset
	CPY #$03
	BEQ loc_62_9D8D
	CPY #$0E
	BNE loc_62_9DC1
loc_62_9D8D:
	LDA #$00
	STA Temp_00
	LDY Temp_0B
	LDA (TileMem_Ptr),Y
	STA Temp_01
Player_SharedSub4:
	LDA Temp_01
LevelGen_V00_B18_Data1_00:
	AND #$C0
	CLC
	ROL A
	ROL A
	ROL A
	TAY
	LDA Temp_01
	CMP $7CE3,Y
	BCC loc_62_9DC1
	TYA
	ASL A
	TAX
	LDA Slope_ListPtrs,X
	STA Temp_02
	LDA Slope_ListPtrs+1,X
	STA Temp_03
	LDX Temp_00
	LDA Temp_01
	SEC
	SBC $7CE3,Y
	TAY
	LDA (Temp_02),Y
	STA $E6,X
loc_62_9DC1:
	LDA $E5
	RTS
loc_62_9DC4:
	LDA #$00
	STA $0378
	LDA $03D8
	JMP loc_63_F49B
IRQ_DelayReload:
	LDX #$17
loc_62_9DD1:
	NOP
	DEX
	BPL loc_62_9DD1
	STA MMC3_IRQ_RELOAD
	STA MMC3_IRQ_DISABLE
	STA MMC3_IRQ_ENABLE
	RTS
; Loads the player's position from the copy at $7962,X and puts the camera on it (horizontal scroll = X - $80; vertical clamped).
Player_RestorePosition:
	LDA #$80
	STA $03D7
	LDA $7962,X
	STA Player_X
	LDA $7963,X
	STA Player_XHi
	LDA $7964,X
	STA Player_Y
	LDA $7965,X
	STA Player_YHi
	LDA a:$0022
	BEQ loc_62_9E0A
	LDA Player_X
	SEC
	SBC #$80
	STA Scroll_X
	LDA Player_XHi
	SBC #$00
	STA Scroll_XHi
loc_62_9E0A:
	LDA Player_Y
	SEC
	SBC #$22
	STA Scroll_Y
	LDA Player_YHi
	SBC #$00
	BEQ loc_62_9E23
	BPL loc_62_9E1F
	LDA #$00
	STA Scroll_Y
	BEQ loc_62_9E23
loc_62_9E1F:
	LDA #$EF
	STA Scroll_Y
loc_62_9E23:
	LDA $03D5
	CMP #$02
	BNE loc_62_9E38
	LDA Scroll_Y
	CMP #$B0
	BCC loc_62_9E34
	LDA #$EF
	BNE loc_62_9E36
loc_62_9E34:
	LDA #$00
loc_62_9E36:
	STA Scroll_Y
loc_62_9E38:
	JSR Scroll_SetDrawPos
	LDA $24
	STA $23
	RTS
loc_62_9E40:
	NOP
	DEX
	BPL loc_62_9E40
	NOP
	NOP
	NOP
	STA MMC3_IRQ_RELOAD
	STA MMC3_IRQ_ENABLE
	JMP loc_63_FA4B
loc_62_9E50:
	LDA $03D8
	AND #$80
	BNE loc_62_9E5A
	JMP loc_63_F9FA
loc_62_9E5A:
	NOP
	NOP
	NOP
	LDX #$03
loc_62_9E5F:
	NOP
	DEX
	BPL loc_62_9E5F
	JMP loc_63_FA22
; Swaps Up and Down in A (pad bits), for inverted gravity.
Pad_SwapUpDown:
	PHA
	PHA
	AND #$08
	LSR A
	STA Temp_00
	PLA
	AND #$04
	ASL A
	ORA Temp_00
	STA Temp_00
	PLA
	AND #$F3
	ORA Temp_00
	RTS
TitleScreen_Sub16:
	LDA #.bank(TitleScreen_Sub1)
	STA Page_C000
	LDA #$0C
	STA Page_A000
	JSR MapPage_Both
	JSR TitleScreen_Sub1
	JSR TitleScreen_Sub2
	LDA #$19
	STA Page_C000
	LDA #$18
	STA Page_A000
	JSR MapPage_Both
	RTS
MapState_Offsets:
	.byte $00
	.byte $00, $AA, $00, $54, $01, $FE, $01
; Copies Temp_04 bytes from (Temp_02) to (Temp_00)+X.
MemCopy:
	LDY #$00
loc_62_9EA6:
	LDA (Temp_02),Y
	JSR MemCopy_Byte
	INY
	CPY Temp_04
	BCC loc_62_9EA6
	RTS
MemCopy_Byte:
	STA Temp_09
	TYA
	PHA
	TXA
	TAY
	LDA Temp_09
	STA (Temp_00),Y
	PLA
	TAY
	INX
	RTS
Map_CallTileUpdate:
	TXA
	PHA
	LDA Page_A000
	PHA
	LDA Page_C000
	PHA
	LDA #.bank(Map_RefreshTiles)
	STA Page_C000
	LDA #$0C
	STA Page_A000
	JSR MapPage_Both
	JSR Map_RefreshTiles
	JSR Map_CallTileUpdate_Sub1
	PLA
	STA Page_C000
	PLA
	STA Page_A000
	JSR MapPage_Both
	PLA
	TAX
	RTS
; A = slot: Temp_00/01 points at its saved map state in RAM ($7E00 + table).
MapState_Point:
	ASL A
	TAY
	LDA #$00
	CLC
	ADC MapState_Offsets,Y
	STA Temp_00
	LDA #$7E
	ADC MapState_Offsets+1,Y
	STA Temp_01
	LDA #$00
	STA Temp_02
	STA Temp_03
	STA Temp_04
	STA Temp_05
	LDY #$00
loc_62_9F07:
	LDA Temp_02
	CLC
	ADC (Temp_00),Y
	INY
	STA Temp_02
	LDA Temp_03
	ADC (Temp_00),Y
	INY
	STA Temp_03
	LDA Temp_04
	ADC #$00
	STA Temp_04
	LDA Temp_05
	ADC #$00
	STA Temp_05
	CPY #$A8
	BCC loc_62_9F07
	LDA Temp_02
	CLC
	ADC Temp_04
	EOR #$FF
	STA Temp_02
	LDA Temp_03
	ADC Temp_05
	EOR #$FF
	STA Temp_03
	RTS
MapState_Copy:
	LDA $045F
	PHA
	LDA $0460
	PHA
	JSR Map_CallTileUpdate
	LDA $7DD9
	ASL A
	TAY
	LDA #$00
	CLC
	ADC MapState_Offsets,Y
	STA Temp_00
	LDA #$7E
	ADC MapState_Offsets+1,Y
	STA Temp_01
	LDX #$00
	LDA Temp_09
	JSR MemCopy_Byte
	LDA $045F
	JSR MemCopy_Byte
	LDA $7C1B
	JSR MemCopy_Byte
	PLA
	STA $0460
	PLA
	STA $045F
	LDA #$4E
	STA Temp_02
	LDA #$7D
	STA Temp_03
	LDA #$80
	STA Temp_04
	JSR MemCopy
	LDA #$CE
	STA Temp_02
	LDA #$7D
	STA Temp_03
	LDA #$0A
	STA Temp_04
	JSR MemCopy
	LDA $7DD8
	JSR MemCopy_Byte
	LDA #$2D
	STA Temp_02
	LDA #$7C
	STA Temp_03
	LDA #$09
	STA Temp_04
	JSR MemCopy
	LDA #$39
	STA Temp_02
	LDA #$7C
	STA Temp_03
	LDA #$03
	STA Temp_04
	JSR MemCopy
	LDA #$3D
	STA Temp_02
	LDA #$7C
	STA Temp_03
	LDA #$03
	STA Temp_04
	JSR MemCopy
	LDA $7DD9
	JSR MapState_Point
	LDY #$A8
	LDA Temp_02
	STA (Temp_00),Y
	INY
	LDA Temp_03
	STA (Temp_00),Y
	RTS
Title_UpdateObjects:
	LDA Page_C000
	PHA
	LDA Page_A000
	PHA
	LDA #.bank(Objects_Update)
	STA Page_C000
	JSR MapPage_Both
	JSR Objects_Update
	LDA #.bank(ExtraObj_UpdateAll)
	STA Page_A000
	JSR MapPage_A000
	JSR ExtraObj_UpdateAll
	PLA
	STA Page_A000
	PLA
	STA Page_C000
	JMP MapPage_Both
	.byte $FF
ExtraObj_SharedData1:
	.byte $FF
