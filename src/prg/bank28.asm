; Bank 28 ($1C), mapped at $A000-$BFFF
; ROM file offset $38010

.segment "PRG28"

; Once a frame: the sound effect players (bank 39), then the music.
Sound_Update:
	LDA #$FF
	STA JOY2
	LDA Sound_Pause
	BNE loc_28_A012
	LDA $04ED
	BNE loc_28_A04D
	JMP loc_28_A037
loc_28_A012:
	STA $04E7
	STA $04ED
	CMP #$02
	BNE loc_28_A02B
	LDA #$00
	STA $04ED
	STA $04E7
	LDA #$0F
	STA SND_CHN
	BNE loc_28_A037
loc_28_A02B:
	LDA #$00
	STA SND_CHN
	LDA #$0F
	STA SND_CHN
	BNE loc_28_A04D
loc_28_A037:
	LDA #$46
	STA MMC3_BANK_SELECT
	LDA #$27
	STA MMC3_BANK_DATA
	JSR SFX_Play3
	JSR SFX_Play1
	JSR SFX_Play2
	JSR SFX_Play6
loc_28_A04D:
	LDA Music_CurrentB
	BNE loc_28_A067
	LDA Music_Current
	CMP #$A0
	BEQ loc_28_A067
	CMP #$0A
	BEQ loc_28_A067
	CMP #$C0
	BEQ loc_28_A067
	LDA $04EF
	STA $04F0
loc_28_A067:
	LDA #$46
	STA MMC3_BANK_SELECT
	LDA $04EE
	STA MMC3_BANK_DATA
	JSR Sound_Update_Sub1
	LDA $7A23
	BEQ loc_28_A083
	LDA Frame_Counter
	AND #$04
	BNE loc_28_A083
	JSR Sound_Update_Sub1
loc_28_A083:
	LDA #$00
	STA Music_Request
	STA Music_RequestB
	STA $04F0
	LDA #$00
	STA Sound_RequestSFX1
	STA Sound_RequestSFX
	STA Sound_RequestSFX3
	STA Sound_RequestSFX6
MusicB_SegmentPtrs = * + 2
	STA Sound_Pause
Sound_Update_Sub1_Data1:
	RTS
	.word MusicSegB_001
	.word MusicSegB_002
	.word MusicSegB_003
	.word MusicSegB_004
	.word MusicSegB_005
	.word MusicSegB_006
	.word MusicSegB_007
	.word MusicSegB_008
	.word MusicSegB_009
	.word MusicSegB_010
	.word MusicSegB_011
	.word MusicSegB_012
	.word MusicSegB_013
	.word MusicSegB_014
	.byte $00, $00
	.word MusicSegB_016
	.word MusicSegB_017
	.word MusicSegB_018
	.word MusicSegB_019
	.word MusicSegB_020
	.word MusicSegB_021
	.word MusicSegB_022
	.word MusicSegB_023
	.word MusicSegB_024
	.word MusicSegB_025
	.word MusicSegB_023
	.word MusicSegB_027
	.word MusicSegB_028
	.word MusicSegB_027
	.word MusicSegB_030
	.word MusicSegB_031
	.word MusicSegB_032
	.word MusicSegB_033
	.word MusicSegB_034
	.word MusicSegB_035
	.word MusicSegB_036
	.word MusicSegB_037
	.word MusicSegB_038
	.word MusicSegB_039
	.word MusicSegB_040
	.word MusicSegB_041
	.word MusicSegB_042
	.word MusicSegB_043
	.word MusicSegB_044
	.word MusicSegB_045
	.byte $00, $00
	.word MusicSegB_047
	.word MusicSegB_048
	.word MusicSegB_049
	.word MusicSegB_050
	.word MusicSegB_051
	.word MusicSegB_052
	.word MusicSegB_053
	.word MusicSegB_054
	.word MusicSegB_055
	.word MusicSegB_056
	.word MusicSegB_057
	.word MusicSegB_058
	.word MusicSegB_059
	.word MusicSegB_060
	.word MusicSegB_061
	.word MusicSegB_062
	.word MusicSegB_063
	.word MusicSegB_064
	.word MusicSegB_065
	.word MusicSegB_066
	.word MusicSegB_067
	.word MusicSegB_068
	.word MusicSegB_069
	.word MusicSegB_070
	.word MusicSegB_071
	.word MusicSegB_072
	.word MusicSegB_073
	.word MusicSegB_074
	.word MusicSegB_075
	.word MusicSegB_076
	.word MusicSegB_077
	.word MusicSegB_078
MusicSegB_027:
	.byte $00
	.word MusicSegB_027_Data
	.byte $00, $13, $00, $00
MusicSegB_028:
	.byte $00
	.word MusicSegB_028_Data
	.byte $00, $0F, $00, $00
MusicSegB_030:
	.byte $00
	.word MusicSegB_030_Data
	.byte $00, $0A, $00, $00
MusicSegB_025:
	.byte $00, $8A, $C3, $00, $0B, $00, $00
MusicSegB_023:
	.byte $00
	.word MusicSegB_023_Data
	.byte $2E, $19, $00, $00
MusicSegB_011:
	.byte $40
	.word MusicSegB_011_Data
	.byte $87, $5D, $00, $00
MusicSegB_012:
	.byte $40
	.word MusicSegB_012_Data
	.byte $B7, $6F, $00, $00
MusicSegB_016:
	.byte $40
	.word MusicSegB_016_Data
	.byte $91, $29, $00, $00
MusicSegB_017:
	.byte $40
	.word MusicSegB_017_Data
	.byte $91, $3B, $00, $00
MusicSegB_018:
	.byte $40
	.word MusicSegB_018_Data
	.byte $1F, $11, $00, $00
MusicSegB_009:
	.byte $40
	.word MusicSegB_009_Data
	.byte $67, $3B, $00, $8F
MusicSegB_013:
	.byte $40
	.word MusicSegB_013_Data
	.byte $00, $47, $00, $00
MusicSegB_014:
	.byte $40
	.word MusicSegB_014_Data
	.byte $00, $4D, $00, $00
MusicSegB_010:
	.byte $40
	.word MusicSegB_010_Data
	.byte $6B, $45, $00, $91
MusicSegB_032:
	.byte $50
	.word MusicSegB_032_Data
	.byte $07, $04, $10, $00
MusicSegB_022:
	.byte $00
	.word MusicSegB_022_Data
	.byte $13, $0A, $00, $1C
MusicSegB_019:
	.byte $40
	.word MusicSegB_019_Data
	.byte $71, $29, $00, $B9
MusicSegB_020:
	.byte $40
	.word MusicSegB_020_Data
	.byte $69, $1F, $00, $AF
MusicSegB_021:
	.byte $10, $CE, $CD, $29, $15, $37, $50
MusicSegB_024:
	.byte $80
	.word MusicSegB_024_Data
	.byte $37, $1A, $49, $4F
MusicSegB_007:
	.byte $80
	.word MusicSegB_007_Data
	.byte $35, $18, $00, $00
MusicSegB_001:
	.byte $40
	.word MusicSegB_001_Data
	.byte $6D, $35, $00, $95
MusicSegB_003:
	.byte $30
	.word MusicSegB_003_Data
	.byte $21, $11, $00, $31
MusicSegB_006:
	.byte $40
	.word MusicSegB_006_Data
	.byte $A3, $53, $00, $CF
MusicSegB_008:
	.byte $60
	.word MusicSegB_008_Data
	.byte $00
MusicSegB_002:
	.byte $30
	.word MusicSegB_002_Data
	.byte $20, $12, $00, $00
MusicSegB_004:
	.byte $40
	.word MusicSegB_004_Data
	.byte $4D, $27, $00, $73
MusicSegB_031:
	.byte $30
	.word MusicSegB_031_Data
	.byte $29, $14, $00, $00
MusicSegC_051:
	.byte $00
	.word MusicSegC_051_Data
	.byte $00, $1B, $00, $00
MusicSegC_053:
	.byte $00
	.word MusicSegC_053_Data
	.byte $00, $21, $00, $00
MusicSegB_005:
	.byte $30
	.word MusicSegB_005_Data
	.byte $6F, $4C, $00, $BA
MusicSegB_047:
	.byte $40
	.word MusicSegB_047_Data
	.byte $63, $27, $85, $00
MusicSegB_048:
	.byte $40
	.word MusicSegB_048_Data
	.byte $57, $21, $75, $00
MusicSegB_049:
	.byte $40
	.word MusicSegB_049_Data
	.byte $61, $25, $83, $00
MusicSegB_050:
	.byte $40
	.word MusicSegB_050_Data
	.byte $57, $19, $69, $00
MusicSegB_051:
	.byte $40
	.word MusicSegB_051_Data
	.byte $53, $35, $00, $93
MusicSegB_052:
	.byte $40
	.word MusicSegB_052_Data
	.byte $4F, $35, $00, $97
MusicSegB_053:
	.byte $40
	.word MusicSegB_053_Data
	.byte $3D, $37, $00, $7F
MusicSegB_033:
	.byte $40, $F9, $CE, $2F, $27, $00, $83
MusicSegB_034:
	.byte $40, $AE, $CF, $33, $27, $00, $87
MusicSegB_035:
	.byte $40, $69, $D0, $2F, $27, $00, $83
MusicSegB_036:
	.byte $40, $1E, $D1, $2F, $27, $00, $83
MusicSegB_037:
	.byte $40, $D7, $D1, $33, $27, $00, $6B
MusicSegB_038:
	.byte $40, $96, $D2, $39, $29, $00, $85
MusicSegB_039:
	.byte $40, $87, $D3, $3B, $2B, $00, $87
MusicSegB_040:
	.byte $40, $7A, $D4, $39, $29, $00, $85
MusicSegB_041:
	.byte $40, $6B, $D5, $29, $1D, $00, $8B
MusicSegB_042:
	.byte $40, $3E, $D6, $2F, $23, $00, $7D
MusicSegB_043:
	.byte $40, $EF, $D6, $31, $25, $00, $A9
MusicSegB_044:
	.byte $40, $E8, $D7, $25, $1D, $00, $75
MusicSegB_045:
	.byte $40, $89, $D8, $11, $09, $00, $61
MusicSegB_054:
	.byte $40
	.word MusicSegB_054_Data
	.byte $39, $35, $00, $3D
MusicSegB_055:
	.byte $40
	.word MusicSegB_055_Data
	.byte $45, $41, $00, $49
MusicSegB_056:
	.byte $40
	.word MusicSegB_056_Data
	.byte $3F, $2D, $00, $43
MusicSegB_057:
	.byte $40
	.word MusicSegB_057_Data
	.byte $51, $31, $00, $55
MusicSegB_058:
	.byte $40
	.word MusicSegB_058_Data
	.byte $3D, $25, $00, $41
MusicSegB_059:
	.byte $40
	.word MusicSegB_059_Data
	.byte $31, $21, $00, $35
MusicSegB_060:
	.byte $40
	.word MusicSegB_060_Data
	.byte $43, $31, $00, $47
MusicSegB_061:
	.byte $40
	.word MusicSegB_061_Data
	.byte $33, $29, $00, $37
MusicSegB_062:
	.byte $40
	.word MusicSegB_062_Data
	.byte $39, $35, $00, $3D
MusicSegB_063:
	.byte $40
	.word MusicSegB_063_Data
	.byte $45, $31, $00, $49
MusicSegB_064:
	.byte $40
	.word MusicSegB_064_Data
	.byte $00, $35, $00, $55
MusicSegB_065:
	.byte $40
	.word MusicSegB_065_Data
	.byte $49, $35, $00, $4D
MusicSegB_066:
	.byte $40
	.word MusicSegB_066_Data
	.byte $00, $3B, $00, $3F
MusicSegB_067:
	.byte $40
	.word MusicSegB_067_Data
	.byte $0D, $05, $00, $11
MusicSegB_068:
	.byte $40
	.word MusicSegB_068_Data
	.byte $0D, $05, $00, $13
MusicSegB_069:
	.byte $40
	.word MusicSegB_069_Data
	.byte $23, $15, $00, $27
MusicSegB_070:
	.byte $40
	.word MusicSegB_070_Data
	.byte $23, $1F, $00, $29
MusicSegB_071:
	.byte $40
	.word MusicSegB_071_Data
	.byte $21, $09, $00, $25
MusicSegB_072:
	.byte $40
	.word MusicSegB_072_Data
	.byte $1D, $05, $00, $21
MusicSegB_073:
	.byte $40
	.word MusicSegB_073_Data
	.byte $29, $11, $00, $2D
MusicSegB_074:
	.byte $40
	.word MusicSegB_074_Data
	.byte $21, $11, $00, $25
MusicSegB_075:
	.byte $40
	.word MusicSegB_075_Data
	.byte $57, $35, $00, $5B
MusicSegB_076:
	.byte $40
	.word MusicSegB_076_Data
	.byte $41, $3D, $00, $45
MusicSegB_077:
	.byte $40
	.word MusicSegB_077_Data
	.byte $67, $35, $00, $6B
MusicSegB_078:
	.byte $40
	.word MusicSegB_078_Data
	.byte $75, $3D, $00
MusicB_FirstSegment:
	.byte $79, $08, $0A, $0C, $2E, $12, $32, $0F, $15, $16, $17, $35, $1A, $1E, $1F
MusicB_LastSegment:
	.byte $20, $09, $0B, $0D, $31, $13, $34, $11, $15, $16, $17, $4D, $1D, $1E, $1F
MusicB_LoopSegment:
	.byte $2C, $08, $0A, $0C, $2E, $12, $32, $0F, $15, $16, $17, $35, $1A, $1E, $1F
MusicC_SegmentBank:
	.byte $24, $24, $24, $24, $24, $24, $24, $24
MusicB_SongBank:
	.byte $24, $24, $24, $24, $24, $24, $24, $24, $24, $24, $24, $27, $24, $24, $24, $23
Sound_EnvelopePtrs_00:
	.byte $90, $92, $94
	.res 55, $95
	.byte $96, $96, $15, $17, $58, $1A
Sound_EnvelopePtrsShort_00:
	.byte $90, $92, $94, $95, $95, $95, $95, $95, $95, $95, $95, $95, $95, $95, $95, $95
	.byte $95, $96, $96, $15, $17, $58, $1A
Envelope_A3E8:
	.res 42, $50
	.byte $51, $51, $51, $51, $51, $51, $52, $52, $52, $53, $53, $53, $54, $54, $55, $55
	.byte $56, $56, $57, $58, $59, $1A
Envelope_A428:
	.byte $50, $50, $50, $50, $50, $50, $50, $50, $50, $50, $50, $51, $51, $51, $52, $52
	.byte $53, $54, $55, $56, $57, $59, $1A
Sound_EnvelopeValue_Data1_01:
	.byte $90, $91, $91, $91, $92, $92, $92, $93, $93, $94, $94, $94, $94, $95, $95, $95
	.byte $95, $96, $96, $96, $97, $97, $97, $97, $97, $97, $97
	.res 29, $98
	.byte $99, $99, $99, $9A, $9A, $99, $98, $97
Sound_EnvelopeValue_Data2_01:
	.byte $90, $90, $90, $90, $90, $90, $90, $90, $90, $90, $90, $91, $91, $91, $93, $95
	.byte $97, $98, $99, $9A, $9A, $99, $98, $97
Sound_EnvelopeValue_Data1_02:
	.byte $94, $95, $95, $95, $95, $95
	.res 52, $96
	.byte $97, $97, $97, $98, $98, $98
Sound_EnvelopeValue_Data2_02:
	.res 18, $90
	.byte $97, $97, $98, $98, $98
Sound_EnvelopeValue_Data2_03:
	.byte $51, $51, $52, $52, $53, $53, $53, $54, $54, $55, $56, $57, $57, $57, $57, $56
	.byte $56, $56, $55, $55, $54, $53, $53
Sound_EnvelopeValue_Data1_03:
	.byte $51, $51, $51, $51, $51, $51, $52, $52, $52, $52, $52, $52, $52, $52, $52, $52
	.byte $52, $52, $52, $52, $52, $53, $53, $53, $53, $53, $54, $54, $54, $54, $54, $54
	.byte $55, $55, $55, $55, $55, $55, $55, $55, $55, $55, $56, $56, $56, $56, $57, $57
	.byte $57, $57, $57, $57, $57, $57, $57, $57, $56, $56, $56, $55, $55, $54, $53, $53
Sound_EnvelopeValue_Data2_04:
	.byte $50, $50, $50, $50, $50, $50, $50, $50, $50, $50, $50, $50, $51, $51, $52, $53
	.byte $54, $55, $56, $57, $58, $59, $5A
Sound_EnvelopeValue_Data1_04:
	.byte $50, $50, $50, $51, $51, $51, $51, $51, $51, $51, $51, $51, $52, $52, $52, $53
	.byte $50, $50, $51, $51, $51, $51, $52, $52, $52, $52, $53, $53, $53, $54, $54, $55
	.byte $50, $51, $51, $52, $52, $52, $53, $53, $53, $54, $54, $55, $55, $56, $56, $57
	.byte $51, $52, $52, $52, $53, $53, $54, $54, $55, $55, $56, $56, $57, $58, $59, $5A
Sound_EnvelopeValue_Data1_06:
	.res 16, $50
	.res 38, $51
	.byte $52, $53, $54, $55, $56, $57, $58, $19, $DA, $9B
Sound_EnvelopeValue_Data2_06:
	.byte $50, $51, $51, $51, $51, $51, $51, $51, $51, $51, $51, $51, $51, $52, $53, $54
	.byte $55, $56, $57, $58, $19, $DA, $9B, $15, $07, $C8, $E8, $E0, $03
MusicC_SegmentPtrs:
	.byte $D0
Sound_SharedData1:
	.byte $F4
	.word MusicSegC_001
	.word MusicSegC_002
	.word MusicSegC_003
	.word MusicSegC_002
	.word MusicSegC_005
	.word MusicSegC_006
	.word MusicSegC_007
	.word MusicSegC_008
	.word MusicSegC_009
	.word MusicSegC_010
	.word MusicSegC_010
	.word MusicSegC_012
	.word MusicSegC_013
	.word MusicSegC_013
	.word MusicSegC_015
	.word MusicSegC_016
	.word MusicSegC_017
	.word MusicSegC_017
	.word MusicSegC_019
	.word MusicSegC_020
	.word MusicSegC_021
	.word MusicSegC_022
	.word MusicSegC_023
	.word MusicSegC_023
	.word MusicSegC_025
	.word MusicSegC_025
	.word MusicSegC_027
	.word MusicSegC_028
	.word MusicSegC_028
	.word MusicSegC_030
	.word MusicSegC_031
	.word MusicSegC_032
	.word MusicSegC_033
	.word MusicSegC_034
	.word MusicSegC_035
	.word MusicSegC_036
	.word MusicSegC_037
	.word MusicSegC_036
	.word MusicSegC_039
	.word MusicSegC_040
	.word MusicSegC_041
	.word MusicSegC_042
	.word MusicSegC_043
	.word MusicSegC_044
	.word MusicSegC_045
	.word MusicSegC_046
	.word MusicSegC_047
	.word MusicSegC_048
	.word MusicSegC_049
	.word MusicSegC_050
	.word MusicSegC_051
	.word MusicSegC_051
	.word MusicSegC_053
	.word MusicSegC_054
	.word MusicSegC_055
	.word MusicSegC_056
	.word MusicSegC_057
	.word MusicSegC_058
	.word MusicSegC_059
	.word MusicSegC_060
	.word MusicSegC_061
	.word MusicSegC_062
	.word MusicSegC_063
	.word MusicSegC_064
	.word MusicSegC_065
	.word MusicSegC_066
	.word MusicSegC_067
	.word MusicSegC_068
	.word MusicSegC_069
	.word MusicSegC_070
	.word MusicSegC_071
	.word MusicSegC_072
	.word MusicSegC_073
	.word MusicSegC_074
	.word MusicSegC_075
	.word MusicSegC_076
	.word MusicSegC_077
	.word MusicSegC_078
	.word MusicSegC_079
	.word MusicSegC_080
	.word MusicSegC_081
	.word MusicSegC_082
	.word MusicSegC_083
	.word MusicSegC_084
	.word MusicSegC_085
	.word MusicSegC_086
	.word MusicSegC_087
	.word MusicSegC_088
	.word MusicSegC_089
	.word MusicSegC_090
	.word MusicSegC_091
	.word MusicSegC_092
	.word MusicSegC_093
	.word MusicSegC_094
	.word MusicSegC_095
	.word MusicSegC_096
	.word MusicSegC_097
	.word MusicSegC_098
MusicSegC_031:
	.byte $30
	.word MusicSegC_031_Data
	.byte $21, $11, $00, $00
MusicSegC_032:
	.byte $30
	.word MusicSegC_032_Data
	.byte $32, $15, $73, $83
MusicSegC_033:
	.byte $30
	.word MusicSegC_033_Data
	.byte $23, $12, $32, $42
MusicSegC_034:
	.byte $30
	.word MusicSegC_032_Data
	.byte $32, $29, $73, $83
MusicSegC_035:
	.byte $30
	.word MusicSegC_035_Data
	.byte $52, $29, $7B, $8B
MusicSegC_036:
	.byte $30
	.word MusicSegC_036_Data
	.byte $26, $15, $68, $6E
MusicSegC_037:
	.byte $30
	.word MusicSegC_037_Data
	.byte $23, $13, $32, $38
MusicSegC_039:
	.byte $30
	.word MusicSegC_039_Data
	.byte $36, $1C, $46, $59
MusicSegC_013:
	.byte $00
	.word MusicSegC_013_Data
	.byte $1F, $10, $00, $2E
MusicSegC_015:
	.byte $00
	.word MusicSegC_015_Data
	.byte $15, $0A, $00, $1E
MusicSegC_020:
	.byte $00
	.word MusicSegC_020_Data
	.byte $19, $0D, $00, $29
MusicSegC_021:
	.byte $00
	.word MusicSegC_021_Data
	.byte $51, $29, $7D, $88
MusicSegC_009:
	.byte $00
	.word MusicSegC_009_Data
	.byte $19, $0D, $00, $00
MusicSegC_010:
	.byte $00
	.word MusicSegC_010_Data
	.byte $37, $1C, $B2, $B8
MusicSegC_012:
	.byte $00
	.word MusicSegC_012_Data
	.byte $39, $1D, $5A, $60
MusicSegC_001:
	.byte $30
	.word MusicSegC_001_Data
	.byte $29, $18, $41, $45
MusicSegC_002:
	.byte $30
	.word MusicSegC_002_Data
	.byte $54, $2C, $AF, $BE
MusicSegC_003:
	.byte $30
	.word MusicSegC_003_Data
	.byte $50, $2B, $95, $A4
MusicSegC_005:
	.byte $30
	.word MusicSegC_005_Data
	.byte $21, $12, $2F, $48
MusicSegC_006:
	.byte $30
	.word MusicSegC_006_Data
	.byte $69, $35, $7A, $89
MusicSegC_007:
	.byte $30
	.word MusicSegC_007_Data
	.byte $5F, $30, $72, $81
MusicSegC_028:
	.byte $00
	.word MusicSegC_028_Data
	.byte $27, $14, $00, $70
MusicSegC_030:
	.byte $00
	.word MusicSegC_030_Data
	.byte $27, $14, $00, $38
MusicSegC_022:
	.byte $30
	.word MusicSegC_022_Data
	.byte $0D, $07, $00, $13
MusicSegC_023:
	.byte $30
	.word MusicSegC_023_Data
	.byte $2B, $00, $3C, $42
MusicSegC_025:
	.byte $30
	.word MusicSegC_025_Data
	.byte $28, $16, $39, $3F
MusicSegC_027:
	.byte $30
	.word MusicSegC_027_Data
	.byte $43, $22, $64, $85
MusicSegC_008:
	.byte $50
	.word MusicSegC_008_Data
	.byte $4B, $00, $AE, $95
MusicSegC_016:
	.byte $40
	.word MusicSegC_016_Data
	.byte $31, $19, $3C, $59
MusicSegC_017:
	.byte $40
	.word MusicSegC_017_Data
	.byte $45, $23, $5C, $62
MusicSegC_019:
	.byte $40
	.word MusicSegC_019_Data
	.byte $45, $23, $64, $6A
MusicSegC_040:
	.byte $70
	.word MusicSegC_040_Data
	.byte $1B, $0E, $28, $00
MusicSegC_041:
	.byte $70
	.word MusicSegC_041_Data
	.byte $43, $22, $6E, $78
MusicSegC_042:
	.byte $70
	.word MusicSegC_041_Data
	.byte $48, $22, $6E, $78
MusicSegC_043:
	.byte $70
	.word MusicSegC_041_Data
	.byte $53, $22, $6E, $78
MusicSegC_044:
	.byte $70
	.word MusicSegC_041_Data
	.byte $65, $22, $6E, $78
MusicSegC_045:
	.byte $40, $71, $C7, $31, $19, $00, $00
MusicSegC_046:
	.byte $40
	.word MusicSegC_046_Data
	.byte $91, $61, $D9, $00
MusicSegC_047:
	.byte $40
	.word MusicSegC_047_Data
	.byte $4D, $33, $67, $00
MusicSegC_048:
	.byte $40
	.word MusicSegC_048_Data
	.byte $7F, $4F, $AF, $00
MusicSegC_049:
	.byte $40
	.word MusicSegC_049_Data
	.byte $AF, $6B, $00, $00
MusicSegC_050:
	.byte $40
	.word MusicSegC_050_Data
	.byte $5D, $37, $00, $00
MusicSegC_054:
	.byte $40
	.word MusicSegC_054_Data
	.byte $00, $05, $17, $2D
MusicSegC_055:
	.byte $40
	.word MusicSegC_055_Data
	.byte $55, $2F, $81, $CD
MusicSegC_056:
	.byte $40
	.word MusicSegC_056_Data
	.byte $4B, $2B, $73, $BD
MusicSegC_057:
	.byte $40
	.word MusicSegC_057_Data
	.byte $57, $2D, $81, $CD
MusicSegC_058:
	.byte $40
	.word MusicSegC_058_Data
	.byte $3D, $21, $5B, $8D
MusicSegC_059:
	.byte $40
	.word MusicSegC_059_Data
	.byte $3F, $21, $5F, $91
MusicSegC_060:
	.byte $40
	.word MusicSegC_060_Data
	.byte $4B, $2D, $73, $A9
MusicSegC_061:
	.byte $40
	.word MusicSegC_061_Data
	.byte $59, $2F, $87, $A6
MusicSegC_062:
	.byte $40
	.word MusicSegC_062_Data
	.byte $4D, $2D, $77, $A2
MusicSegC_063:
	.byte $40
	.word MusicSegC_063_Data
	.byte $5F, $33, $91, $BC
MusicSegC_064:
	.byte $40
	.word MusicSegC_064_Data
	.byte $3D, $1F, $67, $90
MusicSegC_065:
	.byte $40
	.word MusicSegC_065_Data
	.byte $4D, $25, $6F, $9C
MusicSegC_066:
	.byte $40
	.word MusicSegC_066_Data
	.byte $00, $07, $0B, $3B
MusicSegC_067:
	.byte $40, $4E, $CD, $71, $39, $00, $C1
MusicSegC_068:
	.byte $40, $1B, $CE, $59, $2D, $00, $AD
MusicSegC_069:
	.byte $40, $D6, $CE, $2F, $19, $45, $6B
MusicSegC_070:
	.byte $40
	.word MusicSegC_070_Data
	.byte $00, $5B, $00, $81
MusicSegC_071:
	.byte $40
	.word MusicSegC_071_Data
	.byte $75, $3D, $00, $8F
MusicSegC_072:
	.byte $40
	.word MusicSegC_072_Data
	.byte $65, $3D, $00, $91
MusicSegC_073:
	.byte $40
	.word MusicSegC_073_Data
	.byte $65, $3D, $00, $91
MusicSegC_074:
	.byte $40
	.word MusicSegC_074_Data
	.byte $65, $3D, $00, $91
MusicSegC_075:
	.byte $40
	.word MusicSegC_075_Data
	.byte $5F, $3D, $00, $79
MusicSegC_076:
	.byte $40
	.word MusicSegC_076_Data
	.byte $00, $3D, $00, $77
MusicSegC_077:
	.byte $40
	.word MusicSegC_077_Data
	.byte $73, $3D, $00, $8D
MusicSegC_078:
	.byte $40
	.word MusicSegC_078_Data
	.byte $63, $3D, $00, $8F
MusicSegC_079:
	.byte $40
	.word MusicSegC_079_Data
	.byte $63, $3D, $00, $8F
MusicSegC_080:
	.byte $40
	.word MusicSegC_080_Data
	.byte $63, $3D, $00, $8F
MusicSegC_081:
	.byte $40
	.word MusicSegC_081_Data
	.byte $65, $3D, $00, $7B
MusicSegC_082:
	.byte $40
	.word MusicSegC_082_Data
	.byte $00, $3D, $00, $77
MusicSegC_083:
	.byte $40
	.word MusicSegC_083_Data
	.byte $57, $39, $00, $75
MusicSegC_084:
	.byte $40
	.word MusicSegC_084_Data
	.byte $37, $2F, $00, $87
MusicSegC_085:
	.byte $40
	.word MusicSegC_085_Data
	.byte $3D, $29, $00, $71
MusicSegC_086:
	.byte $40
	.word MusicSegC_086_Data
	.byte $6F, $29, $00, $A1
MusicSegC_087:
	.byte $40
	.word MusicSegC_087_Data
	.byte $37, $1D, $00, $81
MusicSegC_088:
	.byte $40
	.word MusicSegC_088_Data
	.byte $3B, $1F, $00, $8B
MusicSegC_089:
	.byte $40
	.word MusicSegC_089_Data
	.byte $53, $2B, $00, $9D
MusicSegC_090:
	.byte $40
	.word MusicSegC_090_Data
	.byte $29, $17, $00, $4D
MusicSegC_091:
	.byte $40
	.word MusicSegC_091_Data
	.byte $7D, $61, $00, $A1
MusicSegC_092:
	.byte $40
	.word MusicSegC_092_Data
	.byte $25, $0B, $00, $6F
MusicSegC_093:
	.byte $40
	.word MusicSegC_093_Data
	.byte $27, $0B, $00, $77
MusicSegC_094:
	.byte $40
	.word MusicSegC_094_Data
	.byte $2F, $0B, $00, $79
MusicSegC_095:
	.byte $40
	.word MusicSegC_095_Data
	.byte $2F, $09, $00, $79
MusicSegC_096:
	.byte $40
	.word MusicSegC_096_Data
	.byte $43, $3D, $00, $49
MusicSegC_097:
	.byte $40
	.word MusicSegC_097_Data
	.byte $00, $3D, $00, $43
MusicSegC_098:
	.byte $40, $10, $D5, $00, $09, $00
MusicC_FirstSegment:
	.byte $0F, $00, $07, $08, $0C, $0F, $13, $15, $1B, $1E, $2D, $27, $45, $32, $35
MusicC_LastSegment:
	.byte $42, $06, $07, $0B, $0E, $12, $14, $1A, $1D, $26, $31, $2B, $60, $34, $41
MusicC_LoopSegment:
	.byte $44, $01, $07, $09, $0C, $10, $13, $18, $1B, $1F, $31, $28, $45, $32, $36
MusicC_SongBank:
	.byte $00, $1F, $1F, $1F, $1F, $1F, $1F, $1F, $1F, $1F, $1F, $1F, $26, $24
Music_SegmentPtrs:
	.byte $21
Sound_SharedData2:
	.byte $21, $00, $00
	.word MusicSeg_002
	.word MusicSeg_003
	.word MusicSeg_004
	.word MusicSeg_005
	.word MusicSeg_006
	.word MusicSeg_007
	.word MusicSeg_008
	.word MusicSeg_009
	.word MusicSeg_010
	.word MusicSeg_011
	.word MusicSeg_012
	.word MusicSeg_013
	.word MusicSeg_014
	.word MusicSeg_015
	.word MusicSeg_016
	.word MusicSeg_017
	.word MusicSeg_018
	.word MusicSeg_019
	.word MusicSeg_020
	.word MusicSeg_021
	.word MusicSeg_022
	.word MusicSeg_023
	.word MusicSeg_024
	.word MusicSeg_025
	.word MusicSeg_026
	.word MusicSeg_027
	.word MusicSeg_028
	.word MusicSeg_029
	.word MusicSeg_030
	.word MusicSeg_031
	.word MusicSeg_032
	.word MusicSeg_033
	.word MusicSeg_034
	.word MusicSeg_035
	.word MusicSeg_036
	.word MusicSeg_037
	.word MusicSeg_038
	.word MusicSeg_039
	.word MusicSeg_040
	.word MusicSeg_041
	.word MusicSeg_042
	.word MusicSeg_043
	.word MusicSeg_044
	.word MusicSeg_045
	.word MusicSeg_046
	.word MusicSeg_047
	.word MusicSeg_048
	.word MusicSeg_049
	.word MusicSeg_050
	.word MusicSeg_051
	.word MusicSeg_052
	.word MusicSeg_053
	.word MusicSeg_054
	.word MusicSeg_055
	.word MusicSeg_056
	.word MusicSeg_057
	.word MusicSeg_058
	.word MusicSeg_059
	.word MusicSeg_060
	.word MusicSeg_061
	.word MusicSeg_062
	.word MusicSeg_062
	.word MusicSeg_062
	.word MusicSeg_065
	.word MusicSeg_066
	.word MusicSeg_067
	.word MusicSeg_068
	.word MusicSeg_069
	.word MusicSeg_070
	.word MusicSeg_071
	.word MusicSeg_072
	.word MusicSeg_073
	.word MusicSeg_074
	.word MusicSeg_075
	.word MusicSeg_076
	.word MusicSeg_077
	.word MusicSeg_078
	.word MusicSeg_079
	.word MusicSeg_080
	.word MusicSeg_081
	.word MusicSeg_082
	.word MusicSeg_083
	.word MusicSeg_084
	.word MusicSeg_085
	.word MusicSeg_086
	.word MusicSeg_087
	.word MusicSeg_088
	.word MusicSeg_089
	.word MusicSeg_090
	.word MusicSeg_091
	.word MusicSeg_092
	.word MusicSeg_093
	.word MusicSeg_094
	.word MusicSeg_095
	.word MusicSeg_096
	.word MusicSeg_097
	.word MusicSeg_098
	.word MusicSeg_099
	.word MusicSeg_100
	.word MusicSeg_101
	.word MusicSeg_102
	.word MusicSeg_103
	.word MusicSeg_104
	.word MusicSeg_105
	.word MusicSeg_106
	.word MusicSeg_107
	.word MusicSeg_108
	.word MusicSeg_109
	.word MusicSeg_110
	.word MusicSeg_111
	.word MusicSeg_112
	.word MusicSeg_113
	.word MusicSeg_114
	.word MusicSeg_115
	.word MusicSeg_116
	.word MusicSeg_117
	.word MusicSeg_118
	.word MusicSeg_119
	.word MusicSeg_120
	.word MusicSeg_121
	.word MusicSeg_122
	.word MusicSeg_123
	.word MusicSeg_124
	.word MusicSeg_125
	.word MusicSeg_126
	.word MusicSeg_127
Sound_SharedData3:
Sound_SharedData4 = * + 1
	.word MusicSeg_128
	.word MusicSeg_129
	.word MusicSeg_130
	.word MusicSeg_131
	.word MusicSeg_132
	.word MusicSeg_133
	.word MusicSeg_134
	.word MusicSeg_135
	.word MusicSeg_136
	.word MusicSeg_137
	.word MusicSeg_138
	.word MusicSeg_139
	.word MusicSeg_140
	.word MusicSeg_141
	.word MusicSeg_142
	.word MusicSeg_143
	.word MusicSeg_144
	.word MusicSeg_145
	.word MusicSeg_146
	.word MusicSeg_147
	.word MusicSeg_148
	.word MusicSeg_149
	.word MusicSeg_150
	.word MusicSeg_151
	.word MusicSeg_152
	.word MusicSeg_153
	.word MusicSeg_154
	.word MusicSeg_155
	.word MusicSeg_156
	.word MusicSeg_157
	.word MusicSeg_158
	.word MusicSeg_159
	.word MusicSeg_160
	.word MusicSeg_161
	.word MusicSeg_162
	.word MusicSeg_163
	.word MusicSeg_164
	.word MusicSeg_165
	.word MusicSeg_166
	.word MusicSeg_167
	.word MusicSeg_168
	.word MusicSeg_169
	.word MusicSeg_170
	.word MusicSeg_171
	.word MusicSeg_172
	.word MusicSeg_173
	.word MusicSeg_174
	.word MusicSeg_175
	.word MusicSeg_176
	.word MusicSeg_177
	.word MusicSeg_178
	.word MusicSeg_179
	.word MusicSeg_180
MusicSeg_002:
	.byte $40
	.word MusicSeg_002_Data
	.byte $4F, $29, $5D, $83
MusicSeg_003:
	.byte $40
	.word MusicSeg_003_Data
	.byte $45, $23, $55, $77
MusicSeg_004:
	.byte $40
	.word MusicSeg_004_Data
	.byte $49, $25, $59, $7D
MusicSeg_005:
	.byte $40
	.word MusicSeg_005_Data
	.byte $4D, $27, $5D, $83
MusicSeg_006:
	.byte $40
	.word MusicSeg_006_Data
	.byte $43, $23, $55, $75
MusicSeg_007:
	.byte $40
	.word MusicSeg_007_Data
	.byte $4F, $29, $5F, $85
MusicSeg_008:
	.byte $40
	.word MusicSeg_008_Data
	.byte $41, $21, $51, $71
MusicSeg_009:
	.byte $40
	.word MusicSeg_009_Data
	.byte $4D, $27, $5D, $83
MusicSeg_010:
	.byte $40
	.word MusicSeg_010_Data
	.byte $59, $2F, $00, $79
MusicSeg_011:
	.byte $40
	.word MusicSeg_011_Data
	.byte $47, $25, $00, $69
MusicSeg_012:
	.byte $40
	.word MusicSeg_012_Data
	.byte $3D, $1F, $00, $5B
MusicSeg_013:
	.byte $40
	.word MusicSeg_013_Data
	.byte $2F, $19, $00, $57
MusicSeg_014:
	.byte $40
	.word MusicSeg_014_Data
	.byte $41, $21, $00, $75
MusicSeg_015:
	.byte $40
	.word MusicSeg_015_Data
	.byte $3B, $1F, $00, $5B
MusicSeg_016:
	.byte $40
	.word MusicSeg_016_Data
	.byte $23, $13, $00, $69
MusicSeg_017:
	.byte $40
	.word MusicSeg_017_Data
	.byte $23, $1D, $00, $75
MusicSeg_018:
	.byte $40
	.word MusicSeg_018_Data
	.byte $27, $1F, $00, $37
MusicSeg_019:
	.byte $40
	.word MusicSeg_019_Data
	.byte $39, $1D, $00, $43
MusicSeg_020:
	.byte $40
	.word MusicSeg_020_Data
	.byte $1F, $11, $00, $83
MusicSeg_021:
	.byte $40
	.word MusicSeg_021_Data
	.byte $5F, $31, $00, $6F
MusicSeg_022:
	.byte $40
	.word MusicSeg_022_Data
	.byte $37, $17, $00, $43
MusicSeg_023:
	.byte $40
	.word MusicSeg_023_Data
	.byte $19, $07, $00, $63
MusicSeg_024:
	.byte $40
	.word MusicSeg_024_Data
	.byte $1B, $09, $00, $73
MusicSeg_025:
	.byte $40
	.word MusicSeg_025_Data
	.byte $33, $1B, $00, $A3
MusicSeg_026:
	.byte $40
	.word MusicSeg_026_Data
	.byte $43, $33, $00, $73
MusicSeg_027:
	.byte $40
	.word MusicSeg_027_Data
	.byte $3F, $2F, $00, $6B
MusicSeg_028:
	.byte $40
	.word MusicSeg_028_Data
	.byte $5B, $35, $00, $8D
MusicSeg_029:
	.byte $40
	.word MusicSeg_029_Data
	.byte $49, $27, $00, $6B
MusicSeg_030:
	.byte $40
	.word MusicSeg_030_Data
	.byte $3F, $23, $00, $5D
MusicSeg_031:
	.byte $40
	.word MusicSeg_031_Data
	.byte $53, $2B, $00, $7B
MusicSeg_032:
	.byte $40
	.word MusicSeg_032_Data
	.byte $B9, $61, $00, $00
MusicSeg_033:
	.byte $40
	.word MusicSeg_033_Data
	.byte $9F, $45, $00, $AD
MusicSeg_034:
	.byte $40
	.word MusicSeg_034_Data
	.byte $A5, $45, $00, $B5
MusicSeg_035:
	.byte $40
	.word MusicSeg_035_Data
	.byte $AB, $49, $00, $BF
MusicSeg_036:
	.byte $40
	.word MusicSeg_036_Data
	.byte $7F, $71, $8D, $00
MusicSeg_037:
	.byte $40
	.word MusicSeg_037_Data
	.byte $A1, $55, $00, $00
MusicSeg_038:
	.byte $40
	.word MusicSeg_038_Data
	.byte $65, $35, $00, $00
MusicSeg_039:
	.byte $40
	.word MusicSeg_039_Data
	.byte $A9, $5D, $00, $00
MusicSeg_040:
	.byte $40
	.word MusicSeg_040_Data
	.byte $79, $51, $00, $00
MusicSeg_041:
	.byte $40
	.word MusicSeg_041_Data
	.byte $BD, $81, $00, $00
MusicSeg_042:
	.byte $40
	.word MusicSeg_042_Data
	.byte $49, $41, $53, $00
MusicSeg_043:
	.byte $40
	.word MusicSeg_043_Data
	.byte $5B, $55, $00, $00
MusicSeg_044:
	.byte $40
	.word MusicSeg_044_Data
	.byte $5D, $57, $00, $00
MusicSeg_045:
	.byte $40
	.word MusicSeg_045_Data
	.byte $5D, $57, $00, $00
MusicSeg_046:
	.byte $40
	.word MusicSeg_046_Data
	.byte $5B, $55, $00, $00
MusicSeg_047:
	.byte $40
	.word MusicSeg_047_Data
	.byte $5D, $57, $00, $00
MusicSeg_048:
	.byte $40
	.word MusicSeg_048_Data
	.byte $5D, $57, $00, $00
MusicSeg_049:
	.byte $40
	.word MusicSeg_049_Data
	.byte $5B, $55, $00, $00
MusicSeg_050:
	.byte $40
	.word MusicSeg_050_Data
	.byte $5B, $55, $00, $00
MusicSeg_051:
	.byte $40
	.word MusicSeg_051_Data
	.byte $69, $57, $00, $00
MusicSeg_052:
	.byte $40
	.word MusicSeg_052_Data
	.byte $67, $57, $00, $00
MusicSeg_053:
	.byte $40
	.word MusicSeg_053_Data
	.byte $61, $55, $00, $00
MusicSeg_054:
	.byte $40
	.word MusicSeg_054_Data
	.byte $5D, $57, $00, $00
MusicSeg_055:
	.byte $40
	.word MusicSeg_055_Data
	.byte $5D, $57, $00, $00
MusicSeg_056:
	.byte $40
	.word MusicSeg_056_Data
	.byte $5B, $55, $00, $00
MusicSeg_057:
	.byte $40, $CA, $C9, $23, $21, $00, $00
MusicSeg_058:
	.byte $40
	.word MusicSeg_058_Data
	.byte $75, $39, $00, $8B
MusicSeg_059:
	.byte $40
	.word MusicSeg_059_Data
	.byte $9B, $4B, $00, $BB
MusicSeg_060:
	.byte $40
	.word MusicSeg_060_Data
	.byte $85, $35, $00, $A3
MusicSeg_061:
	.byte $40
	.word MusicSeg_061_Data
	.byte $1D, $09, $00, $25
MusicSeg_062:
	.byte $40
	.word MusicSeg_064_Data
	.byte $00, $33, $00, $00
MusicSeg_065:
	.byte $40
	.word MusicSeg_065_Data
	.byte $71, $3B, $00, $00
MusicSeg_066:
	.byte $40
	.word MusicSeg_066_Data
	.byte $7D, $3F, $00, $00
MusicSeg_067:
	.byte $40
	.word MusicSeg_067_Data
	.byte $71, $3B, $00, $00
MusicSeg_068:
	.byte $40
	.word MusicSeg_068_Data
	.byte $7D, $41, $00, $00
MusicSeg_069:
	.byte $40
	.word MusicSeg_069_Data
	.byte $37, $1D, $00, $00
MusicSeg_070:
	.byte $40
	.word MusicSeg_070_Data
	.byte $59, $2D, $00, $00
MusicSeg_071:
	.byte $40
	.word MusicSeg_071_Data
	.byte $19, $0F, $00, $00
MusicSeg_072:
	.byte $40
	.word MusicSeg_072_Data
	.byte $45, $25, $00, $57
MusicSeg_073:
	.byte $40
	.word MusicSeg_073_Data
	.byte $3D, $21, $00, $4F
MusicSeg_074:
	.byte $40
	.word MusicSeg_074_Data
	.byte $47, $25, $00, $55
MusicSeg_075:
	.byte $40
	.word MusicSeg_075_Data
	.byte $5D, $37, $00, $75
MusicSeg_076:
	.byte $40
	.word MusicSeg_076_Data
	.byte $61, $35, $00, $7F
MusicSeg_077:
	.byte $40
	.word MusicSeg_077_Data
	.byte $2D, $17, $00, $51
MusicSeg_078:
	.byte $40
	.word MusicSeg_078_Data
	.byte $19, $15, $00, $35
MusicSeg_079:
	.byte $40
	.word MusicSeg_079_Data
	.byte $3B, $33, $00, $73
MusicSeg_080:
	.byte $40
	.word MusicSeg_080_Data
	.byte $47, $33, $00, $7F
MusicSeg_081:
	.byte $40
	.word MusicSeg_081_Data
	.byte $11, $0B, $00, $31
MusicSeg_082:
	.byte $40
	.word MusicSeg_082_Data
	.byte $5F, $25, $00, $83
MusicSeg_083:
	.byte $40
	.word MusicSeg_083_Data
	.byte $37, $09, $00, $6F
MusicSeg_084:
	.byte $40
	.word MusicSeg_084_Data
	.byte $33, $09, $00, $5F
MusicSeg_085:
	.byte $40
	.word MusicSeg_085_Data
	.byte $7B, $4D, $00, $B7
MusicSeg_086:
	.byte $40
	.word MusicSeg_086_Data
	.byte $7D, $4B, $00, $BB
MusicSeg_087:
	.byte $40
	.word MusicSeg_087_Data
	.byte $75, $3F, $00, $A7
MusicSeg_088:
	.byte $40
	.word MusicSeg_088_Data
	.byte $6F, $33, $00, $AB
MusicSeg_089:
	.byte $40
	.word MusicSeg_089_Data
	.byte $5B, $27, $00, $9B
MusicSeg_090:
	.byte $40
	.word MusicSeg_090_Data
	.byte $5B, $23, $00, $9B
MusicSeg_091:
	.byte $40
	.word MusicSeg_091_Data
	.byte $7B, $43, $00, $BB
MusicSeg_092:
	.byte $40
	.word MusicSeg_092_Data
	.byte $59, $33, $81, $91
MusicSeg_093:
	.byte $40
	.word MusicSeg_093_Data
	.byte $31, $1F, $53, $81
MusicSeg_094:
	.byte $40
	.word MusicSeg_094_Data
	.byte $2B, $19, $49, $77
MusicSeg_095:
	.byte $40
	.word MusicSeg_095_Data
	.byte $31, $1F, $53, $81
MusicSeg_096:
	.byte $40
	.word MusicSeg_096_Data
	.byte $31, $1F, $53, $81
MusicSeg_097:
	.byte $40
	.word MusicSeg_097_Data
	.byte $31, $1F, $53, $81
MusicSeg_098:
	.byte $40
	.word MusicSeg_098_Data
	.byte $4D, $37, $75, $A5
MusicSeg_099:
	.byte $40
	.word MusicSeg_099_Data
	.byte $61, $39, $7F, $B1
MusicSeg_100:
	.byte $40
	.word MusicSeg_100_Data
	.byte $57, $33, $67, $C7
MusicSeg_101:
	.byte $40
	.word MusicSeg_101_Data
	.byte $57, $33, $67, $C7
MusicSeg_102:
	.byte $40
	.word MusicSeg_102_Data
	.byte $51, $2D, $61, $C1
MusicSeg_103:
	.byte $40
	.word MusicSeg_103_Data
	.byte $35, $23, $3D, $6B
MusicSeg_104:
	.byte $40
	.word MusicSeg_104_Data
	.byte $5F, $31, $00, $00
MusicSeg_105:
	.byte $40
	.word MusicSeg_105_Data
	.byte $7F, $41, $00, $00
MusicSeg_106:
	.byte $40
	.word MusicSeg_106_Data
	.byte $99, $87, $00, $00
MusicSeg_107:
	.byte $40
	.word MusicSeg_107_Data
	.byte $8F, $85, $00, $00
MusicSeg_108:
	.byte $40
	.word MusicSeg_108_Data
	.byte $BD, $AB, $00, $00
MusicSeg_109:
	.byte $40
	.word MusicSeg_109_Data
	.byte $00, $AB, $00, $00
MusicSeg_110:
	.byte $40
	.word MusicSeg_110_Data
	.byte $BF, $AB, $00, $00
MusicSeg_111:
	.byte $40
	.word MusicSeg_111_Data
	.byte $00, $AB, $00, $00
MusicSeg_112:
	.byte $40
	.word MusicSeg_112_Data
	.byte $BD, $AB, $00, $00
MusicSeg_113:
	.byte $40
	.word MusicSeg_113_Data
	.byte $59, $55, $00, $00
MusicSeg_114:
	.byte $40
	.word MusicSeg_114_Data
	.byte $61, $57, $00, $00
MusicSeg_115:
	.byte $40
	.word MusicSeg_115_Data
	.byte $13, $09, $00, $00
MusicSeg_116:
	.byte $40
	.word MusicSeg_116_Data
	.byte $9D, $4F, $00, $00
MusicSeg_117:
	.byte $40
	.word MusicSeg_117_Data
	.byte $B7, $5D, $00, $00
MusicSeg_118:
	.byte $40
	.word MusicSeg_118_Data
	.byte $3F, $1F, $00, $00
MusicSeg_119:
	.byte $40
	.word MusicSeg_119_Data
	.byte $9B, $4F, $00, $00
MusicSeg_120:
	.byte $40
	.word MusicSeg_120_Data
	.byte $7F, $41, $00, $00
MusicSeg_121:
	.byte $40
	.word MusicSeg_121_Data
	.byte $BD, $61, $00, $00
MusicSeg_122:
	.byte $40
	.word MusicSeg_122_Data
	.byte $81, $41, $00, $00
MusicSeg_123:
	.byte $40
	.word MusicSeg_123_Data
	.byte $4B, $27, $00, $00
MusicSeg_124:
	.byte $40
	.word MusicSeg_124_Data
	.byte $63, $37, $00, $83
MusicSeg_125:
	.byte $40
	.word MusicSeg_125_Data
	.byte $59, $19, $00, $79
MusicSeg_126:
	.byte $40
	.word MusicSeg_126_Data
	.byte $4F, $0F, $00, $6F
MusicSeg_127:
	.byte $40
	.word MusicSeg_127_Data
	.byte $6B, $2B, $00, $8B
MusicSeg_128:
	.byte $40
	.word MusicSeg_128_Data
	.byte $57, $17, $00, $77
MusicSeg_129:
	.byte $40
	.word MusicSeg_129_Data
	.byte $65, $25, $00, $85
MusicSeg_130:
	.byte $40
	.word MusicSeg_130_Data
	.byte $63, $23, $00, $83
MusicSeg_131:
	.byte $40
	.word MusicSeg_131_Data
	.byte $5D, $1D, $00, $7D
MusicSeg_132:
	.byte $40
	.word MusicSeg_132_Data
	.byte $57, $17, $00, $77
MusicSeg_133:
	.byte $40
	.word MusicSeg_133_Data
	.byte $59, $19, $00, $79
MusicSeg_134:
	.byte $40
	.word MusicSeg_134_Data
	.byte $4F, $0F, $00, $6F
MusicSeg_135:
	.byte $40
	.word MusicSeg_135_Data
	.byte $6B, $2B, $00, $8B
MusicSeg_136:
	.byte $40
	.word MusicSeg_136_Data
	.byte $57, $17, $00, $77
MusicSeg_137:
	.byte $40
	.word MusicSeg_137_Data
	.byte $65, $25, $00, $85
MusicSeg_138:
	.byte $40
	.word MusicSeg_138_Data
	.byte $65, $25, $00, $85
MusicSeg_139:
	.byte $40
	.word MusicSeg_139_Data
	.byte $65, $25, $00, $85
MusicSeg_140:
	.byte $40
	.word MusicSeg_140_Data
	.byte $39, $15, $00, $51
MusicSeg_141:
	.byte $40
	.word MusicSeg_141_Data
	.byte $65, $25, $00, $85
MusicSeg_142:
	.byte $40
	.word MusicSeg_142_Data
	.byte $59, $19, $00, $79
MusicSeg_143:
	.byte $40
	.word MusicSeg_143_Data
	.byte $65, $25, $00, $85
MusicSeg_144:
	.byte $40
	.word MusicSeg_144_Data
	.byte $55, $15, $00, $75
MusicSeg_145:
	.byte $40
	.word MusicSeg_145_Data
	.byte $65, $25, $00, $85
MusicSeg_146:
	.byte $40
	.word MusicSeg_146_Data
	.byte $65, $25, $00, $85
MusicSeg_147:
	.byte $40
	.word MusicSeg_147_Data
	.byte $65, $25, $00, $85
MusicSeg_148:
	.byte $40
	.word MusicSeg_148_Data
	.byte $45, $05, $00, $65
MusicSeg_149:
	.byte $40
	.word MusicSeg_149_Data
	.byte $00, $8F, $00, $A1
MusicSeg_150:
	.byte $40
	.word MusicSeg_150_Data
	.byte $00, $79, $00, $99
MusicSeg_151:
	.byte $40
	.word MusicSeg_151_Data
	.byte $00, $5B, $00, $65
MusicSeg_152:
	.byte $40
	.word MusicSeg_152_Data
	.byte $00, $41, $00, $51
MusicSeg_153:
	.byte $40
	.word MusicSeg_153_Data
	.byte $00, $5B, $00, $6F
MusicSeg_154:
	.byte $40
	.word MusicSeg_154_Data
	.byte $00, $45, $00, $59
MusicSeg_155:
	.byte $40
	.word MusicSeg_155_Data
	.byte $00, $57, $00, $61
MusicSeg_156:
	.byte $40
	.word MusicSeg_156_Data
	.byte $00, $3F, $00, $51
MusicSeg_157:
	.byte $40
	.word MusicSeg_157_Data
	.byte $00, $55, $00, $69
MusicSeg_158:
	.byte $40
	.word MusicSeg_158_Data
	.byte $53, $3F, $00, $7F
MusicSeg_159:
	.byte $40
	.word MusicSeg_159_Data
	.byte $5D, $53, $00, $97
MusicSeg_160:
	.byte $40
	.word MusicSeg_160_Data
	.byte $55, $43, $00, $8D
MusicSeg_161:
	.byte $40
	.word MusicSeg_161_Data
	.byte $73, $5F, $00, $A7
MusicSeg_162:
	.byte $40
	.word MusicSeg_162_Data
	.byte $55, $3F, $00, $8B
MusicSeg_163:
	.byte $40
	.word MusicSeg_163_Data
	.byte $3B, $35, $00, $5F
MusicSeg_164:
	.byte $40, $11, $CA, $73, $47, $00, $B7
MusicSeg_165:
	.byte $40, $D4, $CA, $7F, $57, $00, $00
MusicSeg_166:
	.byte $40, $A7, $CB, $57, $2F, $00, $AD
MusicSeg_167:
	.byte $40, $64, $CC, $75, $39, $00, $E1
MusicSeg_168:
	.byte $40, $53, $CD, $4D, $3B, $00, $CD
MusicSeg_169:
	.byte $40, $2A, $CE, $5F, $43, $00, $DF
MusicSeg_170:
	.byte $40, $19, $CF, $61, $49, $00, $D7
MusicSeg_171:
	.byte $40, $02, $D0, $4D, $41, $00, $8D
MusicSeg_172:
	.byte $40, $D3, $D0, $49, $41, $00, $89
MusicSeg_173:
	.byte $40, $C6, $D1, $4D, $41, $00, $8D
MusicSeg_174:
	.byte $40, $8B, $D2, $59, $41, $00, $99
MusicSeg_175:
	.byte $40, $3C, $D3, $4D, $41, $00, $8D
MusicSeg_176:
	.byte $40, $31, $D4, $49, $41, $00, $89
MusicSeg_177:
	.byte $40, $FE, $D4, $4F, $41, $00, $8F
MusicSeg_178:
	.byte $40, $CB, $D5, $8D, $55, $00, $B3
MusicSeg_179:
	.byte $40, $96, $D6, $00, $55, $00, $9F
MusicSeg_180:
	.byte $40, $55, $D7, $00, $1F, $00
Music_FirstSegment:
	.byte $3D, $01, $09, $1F, $23, $2A, $5B, $3F, $44, $51, $67, $72, $39, $7B, $20, $94
Music_LastSegment:
	.byte $A3, $08, $1E, $1F, $29, $37, $66, $43, $50, $5A, $71, $7A, $3C, $93, $22, $A2
Music_LoopSegment:
	.byte $B3, $01, $0A, $00, $23, $2A, $5C, $40, $47, $54, $67, $72, $39, $7C, $20, $94
; Bank mapped at $C000 for each song's data (banks 31-37, 39).
Music_SongBank:
	.byte $A3, $20, $20, $20, $20, $21, $22, $21, $1F, $22, $22, $1F, $20, $23, $24, $25
	.byte $25
Sound_SharedSub1:
	STA $04EE
	LDA #$46
	STA MMC3_BANK_SELECT
	LDA $04EE
	STA MMC3_BANK_DATA
	RTS
	.res 4118, $FF
