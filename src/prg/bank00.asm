; Bank 0 ($00), mapped at $C000-$DFFF
; ROM file offset $00010

.segment "PRG00"

Slope_ListPtrs:
	.word Slope_ListPtrs_00
	.word Slope_List1
	.word Slope_List2
	.word Slope_List3
Slope_ListPtrs_00:
	.byte $03, $03, $08, $05, $06, $11, $12, $13, $14, $01, $07, $02, $0C, $0D, $0E, $0F
	.byte $07, $03, $03, $03, $03, $03, $03, $07, $04, $07, $04, $04, $03, $03, $03, $03
	.byte $03, $07, $04, $07, $04, $04, $04, $04, $04
Slope_List1:
	.res 29, $03
Slope_List2:
	.byte $01, $07, $02, $0C, $0D, $0E, $0F, $05, $06, $11, $12, $13, $14, $08, $07, $04
	.byte $07, $04, $04, $08
	.res 18, $03
	.byte $08
Slope_List3:
	.byte $01, $07, $02, $0C, $0D, $0E, $0F, $05, $06, $11, $12, $13, $14, $07, $03, $03
	.byte $03, $03, $08, $07, $04, $07, $04, $04, $08, $08, $04
Slope_Heights:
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
Player_Update_Data1:
	.byte $00, $FD, $03, $00, $00, $FD, $03, $00, $00, $00, $00, $00, $FE, $FE, $02, $02
	.byte $00, $FE, $FE, $02, $02
Slope_RowOffset:
	.byte $00, $FE, $02, $00, $00, $FE, $02, $00, $00, $80, $00, $80, $FF, $FF, $01, $01
	.byte $00, $FF, $FF, $01, $01
Tile_TypeTable:
	.byte $FF, $FF, $FF, $DA, $FF, $FF, $FF, $DA, $FF, $FF, $FF, $C1, $FF, $FF, $FF, $DA
	.byte $FF, $FF, $FF, $DB, $02, $3F, $8A, $C0, $FF, $FF, $FF, $DA, $FF, $FF, $8A, $DA
	.byte $FF, $FF, $FF, $DA, $FF, $FF, $FF, $DA, $FF, $FF, $FF, $DA, $FF, $FF, $FF, $DA
	.byte $FF, $FF, $FF, $DA, $FF, $FF, $FF, $C1, $FF, $FF, $FF, $DB
; Offsets from an object's position to the points tested against the level's tiles.
Probe_OffsetX:
	.byte $00
Probe_OffsetY:
	.byte $10
Probe_Offsets:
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
ObjBox_Offsets:
	.byte $02
Objects_SharedData1:
	.byte $04
Objects_SharedData2:
	.byte $02
Objects_SharedData3:
	.byte $08, $01, $0D, $02, $08, $02, $0C, $02, $18, $0A, $1B, $FE, $12, $08, $38, $08
	.byte $38, $02, $1F, $FE, $12, $02, $1B, $FE, $22, $02, $14, $02, $0C, $02, $2B, $FE
	.byte $12, $02, $14, $02, $1C, $02, $0C, $02, $14, $00, $1F, $FF, $0E, $01, $0E, $FE
	.byte $0D, $04, $11, $0A, $13, $04, $08, $05, $28, $02, $2B, $02, $0C
ObjBox_ByID:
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
Objects_SharedData4:
	.byte $40, $E8, $58, $D0, $70, $B8, $88, $A0, $40, $E8, $58, $D0, $70, $B8, $88
; Y = the index for per-object tables: Objects_ID,X, with ids $E0 and up moved down by $2C.
Object_IDToIndex:
	LDY Objects_ID,X
	CPY #$E0
	BCC loc_00_C41A
	TYA
	SEC
	SBC #$2C
	TAY
loc_00_C41A:
	RTS
	.byte $32, $05
Objects_SharedSub1:
	LDA Music_CurrentB
	BNE loc_00_C42F
	LDA #<Objects_SharedSub90
	STA FarCall_Target
	LDA #>Objects_SharedSub90
	STA FarCall_Target+1
	LDA #.bank(Objects_SharedSub90)
	JMP FarCall_MapC000
loc_00_C42F:
	RTS
; Y = a free slot among extra objects 0-5; if none, returns from the caller.
ExtraObj_FindSlot:
	LDY #$05
; Y = a free extra object slot at or below Y; if none, returns from the caller.
ExtraObj_FindSlotBelow:
	LDA ExtraObj_ID,Y
	BEQ loc_00_C43D
	DEY
	BPL ExtraObj_FindSlotBelow
loc_00_C43A:
	PLA
	PLA
	RTS
loc_00_C43D:
	JSR Object_IsOffscreen
	BNE loc_00_C43A
	LDA #$00
	STA $04B5,Y
	RTS
; X = a free slot among 0-4; if none, returns from the caller.
Object_FindFreeSlot:
	LDX #$04
loc_00_C44A:
	LDA Objects_State,X
	BEQ loc_00_C457
	DEX
	BPL loc_00_C44A
	PLA
	PLA
	LDX Object_Slot
	RTS
loc_00_C457:
	JSR Object_ClearVars
	LDA #$02
	STA Objects_State,X
	RTS
Objects_SharedSub2:
	PHA
	TYA
	TAX
	PLA
; A = points index: a score pop-up for it at the object.
Object_AwardPoints:
	CLC
	ADC #$05
	JSR ScorePopup_Spawn
	LDX Object_Slot
	RTS
; A = value: a score pop-up at the object's screen position.
ScorePopup_Spawn:
	PHA
	STY Temp_0E
	JSR ScorePopup_FindSlot
	PLA
	STA ScorePopup_Value,Y
	LDA a:Objects_ScreenY,X
	SEC
	SBC #$10
	CMP #$C0
	BCC loc_00_C483
	LDA #$05
loc_00_C483:
	STA ScorePopup_Y,Y
	LDA a:Objects_ScreenX,X
	STA ScorePopup_X,Y
	LDA #$30
	STA $0795,Y
	LDY Temp_0E
	RTS
; Y = a free score pop-up slot (or 4 if all are busy).
ScorePopup_FindSlot:
	LDY #$04
loc_00_C496:
	LDA ScorePopup_Value,Y
	BEQ loc_00_C4A0
	DEY
	BPL loc_00_C496
	LDY #$04
loc_00_C4A0:
	RTS
; Starts a short effect in one of four slots at $042F (sound effect 1 with it).
Effect42F_Spawn:
	LDY #$03
loc_00_C4A3:
	LDA Effect42F_Active,Y
	BEQ loc_00_C4AD
	DEY
	BPL loc_00_C4A3
	LDY #$03
loc_00_C4AD:
	LDA Sound_RequestSFX
	ORA #$01
	STA Sound_RequestSFX
	LDA #$01
	STA Effect42F_Active,Y
	LDA Temp_00
	SEC
	SBC Camera_Y
	SBC #$18
	STA $0433,Y
	LDA Temp_01
	SEC
	SBC Scroll_X
	STA $0437,Y
	LDA #$FB
	STA $043B,Y
	LDA #$01
	STA $043F,Y
	RTS
Objects_SharedData5:
	.byte $FF, $01
Objects_SharedData6:
	.byte $FF, $00
Objects_SharedSub3:
	LDA Objects_Collision,X
	AND #$03
	BNE loc_00_C4FB
	LDA $04A0
	SEC
	SBC #$34
	CMP #$02
	BCS loc_00_C4FB
	TAY
	LDA Objects_X,X
	ADC Objects_SharedData5,Y
	STA Objects_X,X
	LDA Objects_XHi,X
	ADC Objects_SharedData6,Y
	STA Objects_XHi,X
loc_00_C4FB:
	RTS
Obj_3F_Main_Sub1:
	LDA $055D
	BNE loc_00_C4FB
	LDA $04A0
	SEC
	SBC #$34
	CMP #$02
	BCS loc_00_C4FB
	TAY
	LDA Objects_SharedData5,Y
	LDY #$FF
	EOR Objects_XVel,X
	BMI loc_00_C517
	LDY #$01
loc_00_C517:
	STY $07A6
	RTS
; Snaps the object to the top of its 16-pixel row (plus Object_FloorOffset, for slopes) and stops its fall.
Object_LandOnFloor:
	LDA Objects_Collision,X
	BPL loc_00_C539
	LDA Objects_Y,X
	SEC
	SBC Camera_Y
	AND #$F0
	CLC
	ADC #$01
	CLC
	ADC Camera_Y
	STA Objects_Y,X
	LDA #$00
	ADC #$00
	STA Objects_YHi,X
	JMP loc_00_C548
loc_00_C539:
	LDA Objects_Inverted,X
	BNE loc_00_C54D
	LDA Objects_Y,X
	AND #$F0
	CLC
	ADC Object_FloorOffset
	STA Objects_Y,X
loc_00_C548:
	LDA #$00
	STA Objects_YVel,X
	RTS
loc_00_C54D:
	LDA Objects_Y,X
	AND #$F0
	CLC
	ADC Object_FloorOffset
	STA Objects_Y,X
	JMP loc_00_C548
; Fills Objects_Collision from the level's tiles (the previous result kept in Object_LastCollision).
Object_DetectCollisions:
	LDA #$FF
	BNE loc_00_C564
; No caller found.
Object_DetectCollisions_Sub1:
	LDA #$08
	BNE loc_00_C564
Objects_SharedSub4:
	LDA #$04
loc_00_C564:
	PHA
	CPX #$05
	BNE loc_00_C571
	LDA $79EA,X
	BEQ loc_00_C571
	DEC $79EA,X
loc_00_C571:
	LDA Objects_Collision,X
	STA Object_LastCollision
	LDA #$00
	STA Objects_Collision,X
	STA Object_FloorOffset
	STA $07A6
	LDA Objects_Inverted,X
	BEQ loc_00_C58A
	LDA #$0F
	STA Object_FloorOffset
loc_00_C58A:
	JSR Objects_SharedSub5
	PLA
	STA Temp_00
	LDY $0636
	LDA $0634
	CMP $7CE7,Y
	BCC loc_00_C5A6
	LDA #$01
	LDY Objects_XVel,X
	BPL loc_00_C5A2
	ASL A
loc_00_C5A2:
	ORA Objects_Collision,X
	STA Objects_Collision,X
loc_00_C5A6:
	LDY $0635
	LDA Objects_YVel,X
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
	LDA Objects_Collision,X
	ORA #$08
	STA Objects_Collision,X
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
	LDA Objects_Y,X
	LDY Objects_Collision,X
	BPL loc_00_C5FF
	SEC
	SBC Camera_Y
loc_00_C5FF:
	AND #$0F
	STA Temp_00
	LDA Temp_0F
	AND #$0F
	STA Temp_0F
	LDY $060A
	LDA Slope_RowOffset,Y
	CMP #$80
	BNE loc_00_C616
	JMP loc_00_C6B4
loc_00_C616:
	LDA #<Slope_Heights
	STA Slope_Ptr
	TYA
	LSR A
	LSR A
	LSR A
	LSR A
	CLC
	ADC #>Slope_Heights
	STA Slope_Ptr+1
	TYA
	ASL A
	ASL A
	ASL A
	ASL A
	CLC
	ADC Temp_0F
	TAY
	LDA Objects_Inverted,X
	BEQ loc_00_C648
	LDA (Slope_Ptr),Y
	LSR A
	LSR A
	LSR A
	LSR A
	STA Temp_01
	LDA Temp_00
	CMP #$04
	BCC loc_00_C658
	CMP Temp_01
	BEQ loc_00_C658
	BCC loc_00_C658
	BCS loc_00_C6B4
loc_00_C648:
	LDA (Slope_Ptr),Y
	AND #$0F
	STA Temp_01
	LDA Temp_00
	CMP #$0C
	BCS loc_00_C658
	CMP Temp_01
	BCC loc_00_C6B4
loc_00_C658:
	LDA Temp_01
	STA Object_FloorOffset
	LDA Objects_Collision,X
	ORA #$04
	STA Objects_Collision,X
	LDY $060A
	LDA Objects_XVel,X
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
	LDX Slope_RowOffset,Y
	CPX #$00
	BNE loc_00_C680
	LDX #$00
	TXA
loc_00_C680:
	CPX #$00
	BPL loc_00_C687
	JSR Math_Negate
loc_00_C687:
	STX Temp_00
	LDX Object_Slot
	STA $07A7,X
	LDA Temp_00
	LDY Objects_XVel,X
	BPL loc_00_C697
	JSR Math_Negate
loc_00_C697:
	STA $07A6
	RTS
loc_00_C69B:
	LDA $0581
	BNE loc_00_C6AD
	LDA Objects_Inverted,X
	BNE loc_00_C6E4
	LDA Objects_Y,X
	AND #$0F
	CMP Temp_00
	BCS loc_00_C6B3
loc_00_C6AD:
	LDA Objects_Collision,X
	ORA #$04
	STA Objects_Collision,X
loc_00_C6B3:
	RTS
loc_00_C6B4:
	LDA $0559
	BEQ loc_00_C6E3
	LDY #$00
	LDA Objects_Inverted,X
	BEQ loc_00_C6C9
	LDA $07A7,X
	JSR Math_Negate
	JMP loc_00_C6CC
loc_00_C6C9:
	LDA $07A7,X
loc_00_C6CC:
	BEQ loc_00_C6E3
	BPL loc_00_C6D1
	DEY
loc_00_C6D1:
	CLC
	ADC Objects_Y,X
	STA Objects_Y,X
	TYA
	ADC Objects_YHi,X
	STA Objects_YHi,X
	LDA #$00
	STA $07A7,X
	JMP Object_DetectCollisions
loc_00_C6E3:
	RTS
loc_00_C6E4:
	LDA Objects_Y,X
	AND #$0F
	STA Temp_01
	LDA #$10
	SEC
	SBC Temp_00
	CMP Temp_01
	BCS loc_00_C6B3
	BCC loc_00_C6AD
loc_00_C6F5:
	LDA Objects_State,X
	CMP #$06
	BEQ loc_00_C717
	CMP #$04
	BEQ loc_00_C717
	LDY Objects_Inverted,X
	BNE loc_00_C718
	LDA Objects_Y,X
	AND #$F0
	SEC
	SBC #$01
	STA Objects_Y,X
	LDA Objects_YHi,X
	SBC #$00
	STA Objects_YHi,X
	JMP Object_DetectCollisions
loc_00_C717:
	RTS
loc_00_C718:
	LDA Objects_Y,X
	AND #$F0
	CLC
	ADC #$10
	STA Objects_Y,X
	LDA Objects_YHi,X
	ADC #$00
	STA Objects_YHi,X
	JMP Object_DetectCollisions
Objects_SharedSub5:
	LDY #$A2
	JSR Objects_SharedSub6
	ASL A
	ROL A
	ROL A
	AND #$03
	STA Temp_00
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
	LDA Level_TilesetMinus1
	CMP #$04
	BNE loc_00_C759
	LDA $E5
	CMP #$E2
	BCS loc_00_C76A
loc_00_C759:
	LDA Level_TilesetMinus1
	ASL A
	ASL A
	CLC
	ADC Temp_00
	TAY
	LDA Tile_TypeTable,Y
	CMP $E5
	BCS loc_00_C76A
	INX
loc_00_C76A:
	TXA
	LDX Object_Slot
	CMP $0694,X
	BEQ loc_00_C794
	PHA
	LDA $E5
	LDY Temp_00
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
	JSR Objects_SharedSub7
	PLA
loc_00_C794:
	STA $0694,X
loc_00_C797:
	LDA $E5
	STA $0458,X
	LDY Object_GroupIndex
	LDA ObjGroup_Attr2,Y
	AND #$F0
	LSR A
	STA Temp_00
	LSR A
	CLC
	ADC Temp_00
	PHA
	TAY
	LDA Objects_YVel,X
	BPL loc_00_C7B4
	INY
	INY
	INY
loc_00_C7B4:
	JSR Objects_SharedSub6
	STA $04A0
	STA $0633
	PHA
	LDY Level_TilesetMinus1
	LDA Tileset_PropE,Y
	BEQ loc_00_C7D5
	SEC
	SBC $E5
	CMP #$02
	BCS loc_00_C7D5
	INC $06C4,X
	LDA #$06
	STA Objects_State,X
loc_00_C7D5:
	PLA
	ASL A
	ROL A
	ROL A
	AND #$03
	STA $0635
	TAY
	LDA $04A5
	STA Temp_0F
	LDA $0559
	BEQ loc_00_C80B
	LDA $E5
	CMP $7CE3,Y
	BCC loc_00_C80B
	PHA
	TYA
	ASL A
	TAX
	LDA Slope_ListPtrs,X
	STA Temp_02
	LDA Slope_ListPtrs+1,X
	STA Temp_03
	PLA
	SEC
	SBC $7CE3,Y
	TAY
	LDA (Temp_02),Y
	STA $060A
	LDX Object_Slot
loc_00_C80B:
	LDA #$00
	STA $04A1
	PLA
	CMP #$0C
	BNE loc_00_C82B
	LDY $0559
	BEQ loc_00_C82B
	PHA
	LDA Object_LastCollision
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
	LDA Objects_XVel,X
	BMI loc_00_C836
	INY
	INY
	INY
loc_00_C836:
	JSR Objects_SharedSub6
	STA $04A1
	STA $0634
	ASL A
	ROL A
	ROL A
	AND #$03
	STA $0636
	RTS
Objects_SharedSub6:
	LDA Level_IsVertical
	BEQ loc_00_C850
	JMP loc_00_C95A
loc_00_C850:
	LDA $0581
	BEQ loc_00_C890
	BPL loc_00_C86D
	LDA Objects_Y,X
	CLC
Spawn_CheckRow:
	ADC Probe_OffsetY,Y
	SEC
	SBC Camera_Y
	CMP #$20
	BCS loc_00_C86D
	LDA #$00
	STA $04A2
	JMP loc_00_C8B6
loc_00_C86D:
	LDA Objects_Y,X
	CLC
	ADC Probe_OffsetY,Y
	SEC
	SBC Camera_Y
	CMP #$A0
	BCC loc_00_C890
	SBC #$10
	AND #$F0
	STA $04A3
	LDA Objects_Collision,X
	ORA #$80
	STA Objects_Collision,X
	LDA #$01
	STA $04A2
	JMP loc_00_C8B6
loc_00_C890:
	LDA Objects_Inverted,X
	BEQ loc_00_C89E
	LDA Objects_Y,X
	CLC
	ADC Probe_OffsetX,Y
	JMP loc_00_C8A4
loc_00_C89E:
	LDA Objects_Y,X
	CLC
	ADC Probe_OffsetY,Y
loc_00_C8A4:
	AND #$F0
	STA $04A3
	LDA Objects_YHi,X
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
	STA Temp_02
	LDA Objects_X,X
	ADC Probe_Offsets,Y
	STA $04A5
	LDA Objects_XHi,X
	ADC #$00
	STA $04A4
	CMP #$10
	BCS loc_00_C910
	PHA
	LDA Objects_Collision,X
	BPL loc_00_C8EE
	LDA Temp_02
	PHA
	LDA #<Spawn_CheckRow_Sub1
	STA FarCall_Target
	LDA #>Spawn_CheckRow_Sub1
	STA FarCall_Target+1
	LDA #.bank(Spawn_CheckRow_Sub1)
	JSR FarCall_MapC000
	PLA
	STA Temp_02
loc_00_C8EE:
	PLA
loc_00_C8EF:
	ASL A
	TAY
	LDA TileMem_ScreenPtrs,Y
	STA Temp_00
	LDA TileMem_ScreenPtrs+1,Y
	ADC Temp_02
	STA Temp_01
	LDA $04A5
	LSR A
	LSR A
	LSR A
	LSR A
	ORA $04A3
	TAY
loc_00_C908:
	LDA (Temp_00),Y
	JSR Slope_LookupTile
	JMP loc_00_C912
loc_00_C910:
	LDA #$00
loc_00_C912:
	STA $E5
	RTS
Object_ProbeTile:
	LDA Level_IsVertical
	BNE loc_00_C93F
	LDA $04A2
	CMP #$02
	BCS loc_00_C910
	AND #$01
	STA Temp_02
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
	STA Temp_02
	LDA $04A2
	CMP #$10
	BCS loc_00_C910
	ADC #$60
	STA Temp_01
	LDA $04A5
	JMP loc_00_C992
loc_00_C95A:
	LDA Objects_Inverted,X
	BEQ loc_00_C968
	LDA Objects_Y,X
	CLC
	ADC Probe_OffsetX,Y
	JMP loc_00_C96E
loc_00_C968:
	LDA Objects_Y,X
	CLC
	ADC Probe_OffsetY,Y
loc_00_C96E:
	AND #$F0
	STA $04A3
	STA Temp_02
	LDA Objects_YHi,X
	ADC #$00
	STA $04A2
	CMP #$10
	BCS loc_00_C910
	ADC #$60
	STA Temp_01
	LDA Objects_XHi,X
	STA $04A4
	LDA Objects_X,X
	CLC
	ADC Probe_Offsets,Y
	STA $04A5
loc_00_C992:
	LSR A
	LSR A
	LSR A
	LSR A
	ORA Temp_02
	STA Temp_00
	LDY #$00
	JMP loc_00_C908
Slope_LookupTile_Data1:
	.byte $40, $67, $66, $05
Slope_LookupTile_Data2:
	.byte $67, $40, $40, $40
Slope_LookupTile_Data3:
	.byte $03, $00, $00, $00
Slope_LookupTile:
	LDY $055D
	BEQ loc_00_C9C3
	LDY #$03
loc_00_C9B2:
	CMP Slope_LookupTile_Data1,Y
	BNE loc_00_C9C0
	LDA Slope_LookupTile_Data3,Y
	STA $E6
	LDA Slope_LookupTile_Data2,Y
	RTS
loc_00_C9C0:
	DEY
	BPL loc_00_C9B2
loc_00_C9C3:
	RTS
Objects_SharedSub7:
	LDA #$02
Objects_SharedSub8:
	STA Temp_00
	LDA $79EA,X
	BNE loc_00_CA17
	LDA Objects_ID,X
	CMP #$1F
	BEQ loc_00_CA17
	LDA Objects_YVel,X
	BMI loc_00_C9EB
	LDA Objects_ID,X
	CMP #$62
	BEQ loc_00_CA17
	CMP #$6A
	BEQ loc_00_CA17
	CMP #$61
	BEQ loc_00_CA17
	LDA #$00
	STA Objects_YVel,X
loc_00_C9EB:
	JSR Object_IsOffscreen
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
	LDA Objects_Y,X
	SEC
	SBC #$04
	AND #$F0
	CLC
	ADC Temp_00
	STA $0411,Y
	LDA Objects_X,X
	STA $0414,Y
loc_00_CA17:
	RTS
Objects_Update:
	JMP loc_00_CA1E
	.byte $35, $F0, $0C
loc_00_CA1E:
	LDA $79E0
	BEQ loc_00_CA26
	DEC $79E0
loc_00_CA26:
	LDA Player_Power
	CMP #$06
	BNE loc_00_CA31
	LDA #$4F
	STA CHRBank_Regs+5
loc_00_CA31:
	LDA $F1
	CMP #$03
	BNE loc_00_CA3F
	LDA CHRBank_Regs+2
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
	LDA #.bank(Objects_Update_Sub6)
	STA Page_A000
	JSR MapPage_A000
	JSR Objects_Update_Sub6
	JSR Objects_Update_Sub1
	DEC Objects_FlickerCycle
	BPL Objects_UpdateAll
	LDA #$07
	STA Objects_FlickerCycle
; Each slot from 7 down: counts its timers down (unless Objects_Frozen or its Objects_TimerHold), picks its sprite RAM offset (rotated each frame), maps its group bank and runs it.
Objects_UpdateAll:
	LDX #$07
loc_00_CA6C:
	STX Object_Slot
	LDA Objects_Frozen
	ORA Objects_TimerHold,X
	BNE loc_00_CAB0
	LDA Objects_Timer,X
	BEQ loc_00_CA7D
	DEC Objects_Timer,X
loc_00_CA7D:
	LDA Objects_Timer2,X
	BEQ loc_00_CA85
	DEC Objects_Timer2,X
loc_00_CA85:
	CPX #$05
	BCS loc_00_CAB0
	LDA Objects_Timer3,X
	BEQ loc_00_CA91
	DEC Objects_Timer3,X
loc_00_CA91:
	LDA Objects_Timer4,X
	BEQ loc_00_CAB0
	CMP #$60
	BCC loc_00_CAAD
	LDA #$01
	LDY Objects_State,X
	CPY #$02
	BEQ loc_00_CAAD
	CPY #$04
	BNE loc_00_CAA9
	LDA #$03
loc_00_CAA9:
	AND Frame_Counter
	BNE loc_00_CAB0
loc_00_CAAD:
	DEC Objects_Timer4,X
loc_00_CAB0:
	TXA
	CLC
	ADC Objects_FlickerCycle
	TAY
	LDA Objects_SharedData4,Y
	STA Objects_SpriteOffset,X
	JSR Object_Run
	JSR Objects_UpdateAll_Sub1
	LDA Objects_State,X
	BNE loc_00_CACC
	LDA #$FF
	STA Objects_SpawnIndex,X
loc_00_CACC:
	DEX
	BPL loc_00_CA6C
	LDA $05DD
	BEQ loc_00_CADF
	LDA #.bank(Objects_UpdateAll_Sub4)
	STA Page_A000
	JSR MapPage_A000
	JSR Objects_UpdateAll_Sub4
loc_00_CADF:
	LDA $053D
	BEQ loc_00_CAF5
	LDA $056B
	ORA $0580
	BNE loc_00_CAF0
	LDA Player_InAir
	BNE loc_00_CAF5
loc_00_CAF0:
	LDA #$00
	STA $053D
loc_00_CAF5:
	LDA Block_ChangeType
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
	STA Block_ChangeType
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
Object_Run_Data1:
	.byte $00, $24, $48, $6C, $90
; Maps the object's group bank and CHR bank, then runs the routine for its Objects_State.
Object_Run:
	LDA Objects_State,X
	BEQ loc_00_CB3A
	CMP #$08
	BEQ loc_00_CB89
	LDA Objects_ID,X
	CMP #$E0
	BCC loc_00_CB57
	SEC
	SBC #$E0
	LDY #$29
	BNE loc_00_CB69
loc_00_CB57:
	LDY #$04
loc_00_CB59:
	LDA Objects_ID,X
	CMP Object_Run_Data1,Y
	BCS loc_00_CB64
	DEY
	BNE loc_00_CB59
loc_00_CB64:
	INY
	SEC
	SBC loc_00_CB3A,Y
loc_00_CB69:
	STA Object_GroupIndex
	STY Page_A000
	TAY
	JSR MapPage_A000
	LDA $79E4,X
	BNE loc_00_CB89
	LDX #$00
	LDA ObjGroup_CHRBank,Y
	BEQ loc_00_CB87
	BPL loc_00_CB82
	INX
loc_00_CB82:
	AND #$7F
	STA CHRBank_Regs+4,X
loc_00_CB87:
	LDX Object_Slot
loc_00_CB89:
	JSR Object_Run_Sub7
	JSR Object_CalcOffscreenV
	JSR Object_CalcOffscreenH
	LDA Objects_State,X
	CMP #$01
	BEQ Object_Run_Sub1
	LDA Objects_TimerHold,X
	BEQ Object_Run_Sub1
	JMP loc_00_DFED
Object_Run_Sub1:
	LDA Objects_State,X
	JSR JumpTable_Dispatch
Object_StateRoutines:
	.word Object_DoNothing
	.word Object_StateInit
	.word Object_StateMain
	.word Object_StateRoutines_03
	.word Object_StateRoutines_04
	.word Object_StateRoutines_05
	.word Object_StateRoutines_06
	.word Object_StateRoutines_07
	.word Object_StateRoutines_08
Object_Run_Data2:
	.byte $47, $45, $41, $43
Object_StateRoutines_08:
	LDA Objects_Timer,X
	BNE loc_00_CBC5
	JMP loc_00_D1C4
loc_00_CBC5:
	JSR Object_IsOffscreen
	BNE loc_00_CC07
	JSR Object_CalcScreenPos
	LDY Objects_SpriteOffset,X
	LDA Objects_ScreenY,X
	STA Sprite_RAM,Y
	STA Sprite_RAM+4,Y
	LDA Objects_ScreenX,X
	STA Sprite_RAM+3,Y
	CLC
	ADC #$08
	STA Sprite_RAM+7,Y
	LDA Objects_Timer,X
	LSR A
	LSR A
	LSR A
	TAX
	LDA Object_Run_Data2,X
	STA Sprite_RAM+1,Y
	STA Sprite_RAM+5,Y
	LDA $055B
	LSR A
	LSR A
	ROR A
	AND #$80
	ORA #$01
	STA Sprite_RAM+2,Y
	EOR #$C0
	STA Sprite_RAM+6,Y
	LDX Object_Slot
loc_00_CC07:
	RTS
Objects_SharedData7:
	.byte $02, $02, $04, $08, $10, $10
Objects_SharedData8:
	.byte $0A, $F6
Object_StateRoutines_03:
	LDY Object_GroupIndex
	LDA ObjGroup_Attr3,Y
	AND #$10
	BEQ loc_00_CC27
	LDA #$10
	STA Objects_Timer4,X
	LDA #$07
	STA Objects_State,X
	JMP Object_Draw
loc_00_CC27:
	LDA Objects_Frozen
	BNE loc_00_CC72
	JSR Object_Run_Sub6
	JSR Object_MoveXY
	LDA Objects_Collision,X
	AND #$04
	BEQ loc_00_CC5C
	LDA Objects_YVel,X
	BMI loc_00_CC5C
	PHA
	JSR Object_LandOnFloor
	LDA Objects_XVel,X
	PHP
	BPL loc_00_CC47
	JSR Math_Negate
loc_00_CC47:
	LSR A
	PLP
	BPL loc_00_CC4E
	JSR Math_Negate
loc_00_CC4E:
	STA Objects_XVel,X
	PLA
	LSR A
	LSR A
	JSR Math_Negate
	CMP #$FE
	BCS loc_00_CC5C
	STA Objects_YVel,X
loc_00_CC5C:
	LDA Objects_Collision,X
	AND #$08
	BEQ loc_00_CC66
	LDA #$10
	STA Objects_YVel,X
loc_00_CC66:
	LDA Objects_Collision,X
	AND #$03
	BEQ loc_00_CC6F
	JSR Object_TurnAround
loc_00_CC6F:
	JSR Object_PlayerInteract
loc_00_CC72:
	JSR Object_Run_Sub2
loc_00_CC75:
	JSR Object_DeleteIfOffscreen
Objects_SharedSub9:
	LDA #$02
	STA Objects_Frame,X
	LDA $0470,X
	BEQ loc_00_CC92
	JSR ObjGroup4_Jump
Objects_SharedSub10:
	LDA Objects_Timer4,X
	CMP #$60
	BCS loc_00_CC91
	AND #$07
	STA Objects_Timer3,X
loc_00_CC91:
	RTS
loc_00_CC92:
	LDA Objects_ID,X
	CMP #$50
	BEQ loc_00_CC9D
	CMP #$55
	BNE loc_00_CCA5
loc_00_CC9D:
	LDA $EF
	STA Objects_SpriteAttr,X
	JMP Object_Draw
loc_00_CCA5:
	JSR Object_DrawMirrored
	JSR Object_IDToIndex
	CPY #$60
	BEQ loc_00_CCCA
	JSR Objects_SharedSub10
	CPY #$70
	BNE loc_00_CCCB
	LDY Objects_SpriteAttr,X
	BMI loc_00_CCCA
	LDY Objects_SpriteOffset,X
	LDA Sprite_RAM,Y
	CLC
	ADC #$01
	STA Sprite_RAM,Y
	STA Sprite_RAM+4,Y
loc_00_CCCA:
	RTS
loc_00_CCCB:
	CPY #$71
	BEQ loc_00_CCCA
	LDA Objects_Timer4,X
	CMP #$50
	BCS loc_00_CD3A
	LSR A
	LSR A
	LSR A
	LSR A
	TAY
	LDA Objects_Timer4,X
	AND Objects_SharedData7,Y
	BEQ loc_00_CD3A
	LDA #$01
	LDY Objects_SpriteAttr,X
	BMI loc_00_CCEB
	LSR A
loc_00_CCEB:
	LDY Objects_SpriteOffset,X
	TAX
	LDA Sprite_RAM,Y
	CMP #$F8
	BEQ loc_00_CD01
	CLC
	ADC Objects_SharedData8,X
	CMP #$C5
	BCS loc_00_CD0F
	STA Sprite_RAM+8,Y
loc_00_CD01:
	LDA Sprite_RAM+4,Y
	CMP #$F8
	BEQ loc_00_CD0F
	CLC
	ADC Objects_SharedData8,X
	STA Sprite_RAM+12,Y
loc_00_CD0F:
	LDA Sprite_RAM+3,Y
	SEC
	SBC #$03
	STA Sprite_RAM+11,Y
	LDA Sprite_RAM+7,Y
	CLC
	ADC #$03
	STA Sprite_RAM+15,Y
	LDA Sprite_RAM+2,Y
	AND #$80
	ORA #$03
	STA Sprite_RAM+10,Y
	ORA #$40
	STA Sprite_RAM+14,Y
	LDA #$F9
	STA Sprite_RAM+9,Y
	STA Sprite_RAM+13,Y
	LDX Object_Slot
loc_00_CD3A:
	RTS
Object_Run_Sub2:
	TXA
	CLC
	ADC Frame_Counter
	LSR A
	BCS loc_00_CD82
	JSR Object_IsOffscreen
	BNE loc_00_CD82
	JSR Object_CalcBoxB
	TXA
	BEQ loc_00_CD82
	DEX
loc_00_CD4E:
	JSR Object_IDToIndex
	LDA ObjBox_ByID,Y
	AND #$10
	BEQ loc_00_CD7D
	LDA Objects_State,X
	CMP #$02
	BNE loc_00_CD7D
	JSR Object_IsOffscreen
	BNE loc_00_CD7D
	JSR Object_CalcBoxA
	JSR Box_Overlap
	BCC loc_00_CD7D
	LDY Object_Slot
	LDA Objects_ScreenX,X
	CMP a:Objects_ScreenX,Y
	LDY #$00
	BCC loc_00_CD79
	LDY #$40
loc_00_CD79:
	TYA
	STA Objects_SpriteAttr,X
loc_00_CD7D:
	DEX
	BPL loc_00_CD4E
	LDX Object_Slot
loc_00_CD82:
	RTS
Object_Run_Data3:
	.byte $18, $E8
Object_StateRoutines_05:
	LDA Objects_Frozen
	BEQ loc_00_CD8C
	JMP loc_00_CE67
loc_00_CD8C:
	JSR Object_MoveXY
	JSR Object_CalcOffscreenH
	LDA Objects_Collision,X
	AND #$04
	BEQ loc_00_CDAB
	LDA Objects_XVel,X
	BNE loc_00_CDA4
	JSR Object_PlayerDistX
	LDA Object_Run_Data3,Y
	STA Objects_XVel,X
loc_00_CDA4:
	JSR Object_LandOnFloor
	LDA #$0C
	STA Objects_YVel,X
loc_00_CDAB:
	LDA Objects_Collision,X
	AND #$03
	BNE loc_00_CDB4
	JMP loc_00_CE13
loc_00_CDB4:
	LDA a:Objects_ScreenX,X
	LDY Objects_XVel,X
	BPL loc_00_CDC1
	CMP #$06
	BCC loc_00_CDF9
	BCS loc_00_CDC5
loc_00_CDC1:
	CMP #$E4
	BCS loc_00_CDF9
loc_00_CDC5:
	JSR Object_IsOffscreen
	BNE loc_00_CDF9
	LDA Page_A000
	PHA
	LDA #.bank(Objects_SharedSub89)
	STA Page_A000
	JSR MapPage_A000
	LDA $04A2
	STA Temp_0C
	LDA $04A3
	STA Temp_0D
	LDA $04A4
	STA Temp_0E
	LDA $04A5
	STA Temp_0F
	LDA $04A1
	JSR Objects_SharedSub89
	LDX Object_Slot
	PLA
	STA Page_A000
	JSR MapPage_A000
loc_00_CDF9:
	LDA Sound_RequestSFX1
	ORA #$02
	STA Sound_RequestSFX1
	LDA Objects_TimerHold,X
	BNE loc_00_CE0D
	LDA Objects_ID,X
	CMP #$60
	BNE loc_00_CE10
loc_00_CE0D:
	JMP loc_00_D450
loc_00_CE10:
	JSR Object_TurnAround
loc_00_CE13:
	JSR Object_PlayerInteract
	TXA
	CLC
	ADC Frame_Counter
	LSR A
	BCC loc_00_CE67
	LDA $0762,Y
	BNE loc_00_CE67
Object_Run_Sub3:
	JSR Objects_SharedSub23
	BCC loc_00_CE67
	LDA Sound_RequestSFX1
	ORA #$08
	STA Sound_RequestSFX1
	LDA Objects_XVel,X
	ASL A
	LDA #$10
	BCC loc_00_CE38
	LDA #$F0
loc_00_CE38:
	STA a:Objects_XVel,Y
	LDA Objects_State,Y
	CMP #$05
	BNE loc_00_CE57
	LDA $05D5,Y
	JSR Object_AwardPoints
	JSR Object_KnockOut
	LDA a:Objects_XVel,Y
	ASL A
	LDA #$10
	BCS loc_00_CE55
	LDA #$F0
loc_00_CE55:
	STA Objects_XVel,X
loc_00_CE57:
	TYA
	TAX
	JSR Object_KnockOut
	LDX Object_Slot
	LDA $05D5,X
	INC $05D5,X
	JSR Objects_SharedSub2
loc_00_CE67:
	JSR Object_DeleteIfOffscreen
	LDA Objects_TimerHold,X
	BNE loc_00_CEC7
	LDA Objects_ID,X
	CMP #$60
	BEQ loc_00_CEA3
	JSR Objects_SharedSub12
	BEQ loc_00_CEA0
	LDA $0470,X
	BNE loc_00_CEAC
	LDA $055B
	LSR A
	AND #$03
	TAY
	LDA Objects_SpriteAttr,X
	AND #$BF
	ORA Object_Run_Data4,Y
	STA Objects_SpriteAttr,X
	LDA Object_Run_Data5,Y
	STA Objects_Frame,X
	TYA
	AND #$01
	BNE loc_00_CEA0
	JMP Object_DrawMirrored
loc_00_CEA0:
	JMP Object_Draw
loc_00_CEA3:
	LDA Frame_Counter
	LSR A
	STA $0762,X
	JMP Object_DrawMirrored
loc_00_CEAC:
	JMP ObjGroup4_Jump
; Object state 6 (falling off the screen), its position kept in $79E2/$79E3.
Object_KnockOut:
	LDA #$06
	STA Objects_State,X
	LDA #$D0
	STA Objects_YVel,X
	LDA Objects_Y,X
	STA $79E2
	LDA Objects_X,X
	STA $79E3
	LDA #$0A
	STA $79E1
loc_00_CEC7:
	RTS
Object_Run_Data4:
	.byte $00, $00, $00, $40
Object_Run_Data5:
	.byte $04, $06, $05, $06
ObjectRAM_ShiftPrev:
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
Obj_4B_Sub3_Sub1:
	STA Temp_07
	LDA Page_A000
	PHA
	LDA #.bank(Objects_SharedSub89)
	STA Page_A000
	JSR MapPage_A000
	LDA $04A2
	STA Temp_0C
	LDA $04A3
	STA Temp_0D
	LDA $04A4
	STA Temp_0E
	LDA $04A5
	STA Temp_0F
	LDA Temp_07
	JSR Objects_SharedSub89
	LDX Object_Slot
	PLA
	STA Page_A000
	JSR MapPage_A000
	RTS
Objects_SharedData9:
	.byte $D0, $30
Objects_SharedData10:
	.byte $00, $40
Objects_SharedData11:
	.byte $D8, $28
Objects_SharedData12:
	.byte $0B, $F5, $04, $FC, $04, $0B, $ED, $04, $F8, $04, $00
Objects_SharedData13:
	.byte $00, $FF, $00, $FF, $00, $00, $FF, $00, $FF, $00, $00
Objects_SharedData14:
	.byte $F8, $08
Object_StateRoutines_04:
	LDA $F1
	BEQ loc_00_CF51
	JMP loc_00_D0DD
loc_00_CF51:
	JSR Object_Run_Sub6
	BIT Pad_HeldNow
	BVC Objects_SharedSub11
loc_00_CF58:
	JMP loc_00_D018
Objects_SharedSub11:
	LDA Player_PipeState
	BNE loc_00_CF58
	LDA Sound_RequestSFX1
	ORA #$08
	STA Sound_RequestSFX1
	LDA #$0C
	STA $0545
	LDA #$10
	STA Objects_Timer2,X
	LDA Objects_ID,X
	CMP #$50
	BEQ loc_00_CF7D
	CMP #$55
	BNE loc_00_CFA2
loc_00_CF7D:
	LDA #$02
	STA Objects_State,X
	LDA #$E0
	STA Objects_YVel,X
	JSR Object_PlayerDistX
	LDA Objects_SharedData11,Y
	STA Objects_XVel,X
	EOR Player_XVel
	BMI loc_00_CF9F
	LDA Player_XVel
	STA Temp_00
	ASL Temp_00
	ROR A
	CLC
	ADC Objects_SharedData9,Y
	STA Objects_XVel,X
loc_00_CF9F:
	JMP Object_Draw
loc_00_CFA2:
	LDA #$00
	STA $05D5,X
	LDA Objects_State,X
	CMP #$04
	BNE loc_00_CFE7
	LDA Objects_ID,X
	CMP #$60
	BEQ loc_00_CFDD
	LDY #$01
	LDA $EF
	BNE loc_00_CFBD
	LDY #$FF
loc_00_CFBD:
	STY Objects_XVel,X
	JSR Object_DetectCollisions
	LDA Objects_Collision,X
	AND #$03
	BEQ loc_00_CFDD
	LDA #$05
	JSR ScorePopup_Spawn
	LDA #$06
	STA Objects_State,X
	LDA #$C0
	STA Objects_YVel,X
	LDA #$00
	STA Objects_XVel,X
	JMP loc_00_D0DD
loc_00_CFDD:
	LDY #$00
	LDA $EF
	BEQ loc_00_CFE4
	INY
loc_00_CFE4:
	JMP loc_00_CFEF
loc_00_CFE7:
	JSR Object_PlayerDistX
	LDA Objects_SharedData10,Y
	STA $EF
loc_00_CFEF:
	LDA Objects_SharedData9,Y
	STA Objects_XVel,X
	EOR Player_XVel
	BMI loc_00_D005
	LDA Player_XVel
	STA Temp_00
	ASL Temp_00
	ROR A
	CLC
	ADC Objects_SharedData9,Y
	STA Objects_XVel,X
loc_00_D005:
	LDA Objects_State,X
	CMP #$06
	BEQ loc_00_D011
	LDA #$05
	STA Objects_State,X
loc_00_D011:
	LDA #$00
	STA Objects_YVel,X
	JMP loc_00_D0DD
loc_00_D018:
	LDA #$01
	STA $0684
	LDA Player_PipeState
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
	STA Objects_SpriteOffset,X
loc_00_D048:
	LDA Player_X
	CLC
	ADC Objects_SharedData12,Y
	STA Objects_X,X
	LDA Player_XHi
	ADC Objects_SharedData13,Y
	STA Objects_XHi,X
	LDY #$00
	LDA $0470,X
	BNE loc_00_D064
	INY
	LDA Player_Power
	BNE loc_00_D064
	INY
loc_00_D064:
	LDA Gravity_Inverted
	BEQ loc_00_D06C
	INY
	INY
	INY
loc_00_D06C:
	LDA Objects_SharedData15,Y
	PHA
	CLC
	ADC Player_Y
	STA Objects_Y,X
	LDY #$00
	PLA
	BPL loc_00_D07B
	DEY
loc_00_D07B:
	TYA
	ADC Player_YHi
	STA Objects_YHi,X
	LDA Player_XVel
	STA Objects_XVel,X
	LDA Player_YVel
	STA Objects_YVel,X
	LDA Gravity_Inverted
	CMP Objects_Inverted,X
	BEQ loc_00_D09B
	STA Objects_Inverted,X
	LDA Objects_SpriteAttr,X
	EOR #$80
	STA Objects_SpriteAttr,X
loc_00_D09B:
	JSR Object_DetectCollisions
	JSR Object_CalcScreenPos
	JSR Objects_SharedSub23
	BCC loc_00_D0DD
	LDA Objects_Timer2,X
	ORA Player_PipeState
	BNE loc_00_D0DD
	LDA Sound_RequestSFX1
	ORA #$08
	STA Sound_RequestSFX1
	LDA #$06
	STA Objects_State,X
	LDA #$D0
	STA Objects_YVel,X
	LDA #$06
	STA Objects_State,Y
	LDA #$D0
	STA a:Objects_YVel,Y
	LDA #$00
	JSR Object_AwardPoints
	LDA #$10
	STA Objects_Timer2,X
	TYA
	TAX
	JSR Object_PlayerDistX
	LDA Objects_SharedData14,Y
	STA Objects_XVel,X
loc_00_D0DD:
	LDX Object_Slot
	LDA $F1
	BNE loc_00_D0EA
	LDA Sprite_RAM+40
	CMP #$F8
	BEQ loc_00_D0F5
loc_00_D0EA:
	LDA Objects_ID,X
	JSR Objects_SharedSub12
	BEQ loc_00_D0F5
	JSR Objects_SharedSub9
loc_00_D0F5:
	RTS
Objects_SharedSub12:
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
Objects_SharedData15:
	.byte $FE, $0D, $0F, $02, $02, $02
Object_StateRoutines_06:
	JSR Object_Run_Sub5
	LDY Object_GroupIndex
	LDA ObjGroup_Attr4,Y
	AND #$0F
	BEQ loc_00_D125
	CPX #$05
	BCS loc_00_D125
	PHA
	LDA #$02
	STA Objects_Frame,X
	PLA
loc_00_D125:
	JSR JumpTable_Dispatch
Object_Run_Table:
	.word Object_Run_Table_00
	.word Object_Run_Table_01
	.word Object_Run_Table_02
	.word Object_Run_Table_03
	.word Object_Run_Table_04
	.word Object_Run_Table_05
	.word Object_Run_Table_06
	.word loc_00_D151
	.word Object_Run_Table_08
	.word Object_Run_Table_09
Object_Run_Table_00:
	JSR Object_RunByType
	JMP loc_00_D177
Object_Run_Table_05:
	JSR Object_RunMain
	JMP loc_00_D177
Object_Run_Table_09:
	JMP Object_RunMain
Object_Run_Table_06:
	JSR ObjGroup4_Jump
	JMP loc_00_D177
loc_00_D151:
	LDA #$08
	STA Objects_State,X
	LDA #$1F
	STA Objects_Timer,X
	RTS
Object_Run_Table_08:
	JSR Object_Draw
	JMP Object_Run_Sub4
Object_Run_Table_04:
	JSR Objects_SharedSub17
	JMP loc_00_D177
Object_Run_Table_03:
	JSR Object_DrawByFrame
	JMP loc_00_D177
Object_Run_Table_02:
	JSR Object_DrawMirrored
	JMP loc_00_D177
Object_Run_Table_01:
	JSR Object_Draw
loc_00_D177:
	LDA Objects_Frozen
	BNE loc_00_D1B0
	LDA $06C4,X
	BEQ loc_00_D1A1
	INC $06C4,X
	CMP #$90
	BNE loc_00_D18A
	JMP Object_Delete
loc_00_D18A:
	LDA #$04
	STA Objects_YVel,X
	JSR Object_MoveY
	LDA Objects_SpriteAttr,X
	ORA #$20
	STA Objects_SpriteAttr,X
	CPX #$05
	BCC loc_00_D1A0
	JMP Object_HitTestPlayer
loc_00_D1A0:
	RTS
loc_00_D1A1:
	LDA Objects_SpriteAttr,X
	ORA #$80
	STA Objects_SpriteAttr,X
Object_Run_Sub4:
	LDA Objects_Frozen
	BNE loc_00_D1B0
	JSR Object_MoveXY
loc_00_D1B0:
	RTS
Object_Run_Sub5:
	LDA Level_IsVertical
	BEQ loc_00_D1BC
	LDA Objects_ScreenY,X
	CMP #$C8
	BCC loc_00_D1B0
loc_00_D1BC:
	LDA Objects_YHi,X
	CMP #$02
	BMI loc_00_D1B0
	PLA
	PLA
loc_00_D1C4:
	JMP Object_Erase
Object_StateRoutines_07:
	LDA Objects_Timer4,X
	BEQ loc_00_D1EA
	JSR Object_MoveXY
	LDA Objects_Collision,X
	AND #$04
	BEQ loc_00_D1DA
	JSR Object_LandOnFloor
	STA Objects_XVel,X
loc_00_D1DA:
	LDA #$03
	STA Objects_Frame,X
	LDA $0470,X
	BNE loc_00_D1E7
	JMP Object_DrawMirrored
loc_00_D1E7:
	JMP ObjGroup4_Jump
loc_00_D1EA:
	JMP Object_Erase
Object_MoveXY_Data1:
	.byte $40, $10
Object_MoveXY_Data2:
	.byte $03, $01
Object_MoveXY:
	LDA Objects_XVel,X
	PHA
	LDY $0694,X
	BEQ loc_00_D203
	LDY Objects_State,X
	CPY #$02
	BEQ loc_00_D203
	ASL A
	ROR Objects_XVel,X
loc_00_D203:
	JSR Object_MoveX
	PLA
	STA Objects_XVel,X
	JSR Object_MoveY
	LDA Objects_State,X
	CMP #$05
	BNE loc_00_D21B
	LDA Objects_ID,X
	JSR Objects_SharedSub12
	BEQ loc_00_D21E
loc_00_D21B:
	JSR Objects_SharedSub4
loc_00_D21E:
	LDY $0694,X
	LDA Objects_YVel,X
	BPL loc_00_D233
	CPY #$00
	BEQ loc_00_D233
	CMP #$E8
	BCS loc_00_D233
	LDA #$E8
	STA Objects_YVel,X
	BNE loc_00_D233
loc_00_D233:
	LDA Objects_YVel,X
	CLC
	ADC Object_MoveXY_Data2,Y
	STA Objects_YVel,X
	BMI loc_00_D247
	CMP Object_MoveXY_Data1,Y
	BCC loc_00_D247
	LDA Object_MoveXY_Data1,Y
	STA Objects_YVel,X
loc_00_D247:
	RTS
Object_Run_Data6:
	.byte $40, $00
Object_Run_Sub6:
	LDA Objects_ID,X
	JSR Objects_SharedSub12
	BEQ loc_00_D26F
	CMP #$50
	BEQ loc_00_D25A
	CMP #$55
	BNE loc_00_D272
loc_00_D25A:
	LDA Objects_Timer,X
	BNE loc_00_D267
	LDA #$02
	STA Objects_State,X
	JMP loc_03_A7C3
loc_00_D267:
	CMP #$40
	BCS loc_00_D26E
	STA $0762,X
loc_00_D26E:
	RTS
loc_00_D26F:
	JMP Object_StateMain
loc_00_D272:
	CMP #$60
	BNE loc_00_D291
	LDA Objects_Timer4,X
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
	LDA Objects_Timer4,X
	BNE loc_00_D2CB
	LDA Objects_State,X
	CMP #$04
	BNE loc_00_D2B8
	JSR Object_DetectCollisions
	LDA Objects_Collision,X
	BEQ loc_00_D2B8
	LDA #$05
	JSR ScorePopup_Spawn
	LDA #$06
	STA Objects_State,X
	LDA #$C0
	STA Objects_YVel,X
	LDA #$00
	STA Objects_XVel,X
	BEQ loc_00_D2C6
loc_00_D2B8:
	LDA #$02
	STA Objects_State,X
	JSR Object_PlayerDistX
	LDA Object_Run_Data6,Y
	STA Objects_SpriteAttr,X
loc_00_D2C6:
	PLA
	PLA
	JMP loc_00_CC75
loc_00_D2CB:
	RTS
; Reverses the X velocity and flips the sprite.
Object_TurnAround:
	LDA Objects_XVel,X
	JSR Math_Negate
	STA Objects_XVel,X
Object_FlipH:
	LDA Objects_SpriteAttr,X
	EOR #$40
	STA Objects_SpriteAttr,X
	RTS
; Knocked off (with points) by the player's attack ($04A0 = $F3), otherwise Object_PlayerContact.
Object_PlayerInteract:
	JSR Object_IsOffscreen
	BNE loc_00_D333
	LDA $04A0
	CMP #$F3
	BNE Object_PlayerContact
	LDA #$D0
	STA Objects_YVel,X
	JSR Object_PlayerDistX
	LDA Objects_SharedData27,Y
	STA Objects_XVel,X
	LDA #$80
	STA Objects_SpriteAttr,X
	LDY Object_GroupIndex
	LDA ObjGroup_Attr3,Y
	AND #$40
	BNE loc_00_D30D
	LDA #$06
	STA Objects_State,X
	LDA #$00
	JMP Object_AwardPoints
loc_00_D30D:
	LDA Object_GroupIndex
	ASL A
	TAY
	LDA ObjGroup_AttrWords+1,Y
	AND #$F8
	CMP #$08
	BNE loc_00_D326
	LDA ObjGroup_AttrWords,Y
	STA Objects_ID,X
	LDA #$00
	JSR Object_AwardPoints
loc_00_D326:
	JMP loc_00_D4E6
; On contact with the player: the usual results (stomped, kicked, or hurting the player).
Object_PlayerContact:
	JSR Object_HitTestPlayer1
	LDA #$00
	STA $0788,X
	BCS loc_00_D334
loc_00_D333:
	RTS
loc_00_D334:
	LDA Objects_Timer2,X
	BNE loc_00_D333
	LDA $0538
	BNE loc_00_D34A
	LDY Object_GroupIndex
	LDA ObjGroup_Attr2,Y
	AND #$02
	BEQ Object_PlayerContact_Sub1
	BNE loc_00_D374
loc_00_D34A:
	JSR Object_PlayerContact_Sub1
	LDA Objects_State,X
	CMP #$02
	BEQ loc_00_D373
	STA Temp_03
	JSR Object_Defeat
	LDA Random_Bytes+1,X
	AND #$1F
	ADC #$B4
	STA Objects_YVel,X
	LDA #$06
	STA Objects_State,X
	LDA Player_XVel
	STA Temp_00
	ASL Temp_00
	ROR A
	CLC
	ADC Objects_XVel,X
	STA Objects_XVel,X
loc_00_D373:
	RTS
loc_00_D374:
	LDA Player_InAir
	BNE Object_PlayerContact_Sub1
	LDA Objects_YVel,X
	CMP #$0A
	BMI loc_00_D381
loc_00_D37E:
	JMP loc_00_D4FE
loc_00_D381:
	LDA Objects_Collision,X
	AND #$04
	BNE loc_00_D37E
Object_PlayerContact_Sub1:
	LDA Objects_Inverted,X
	EOR Gravity_Inverted
	BNE loc_00_D37E
	LDY #$11
	LDA Objects_ID,X
	CMP #$6B
	BEQ loc_00_D3A5
	CMP #$64
	BEQ loc_00_D3A5
	LDY #$13
	LDA $0470,X
	BEQ loc_00_D3A5
	LDY #$08
loc_00_D3A5:
	STY Temp_01
	LDA Objects_Inverted,X
	BNE loc_00_D3EE
	LDA Objects_Y,X
	SEC
	SBC Temp_01
	ROL Temp_00
	CMP Player_Y
	PHP
	LSR Temp_00
	LDA Objects_YHi,X
	SBC #$00
	PLP
	SBC Player_YHi
	BMI loc_00_D37E
loc_00_D3C1:
	LDA Player_YVel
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
	LDY Object_GroupIndex
	LDA ObjGroup_Attr3,Y
	AND #$20
	BEQ loc_00_D41E
loc_00_D3E3:
	LDA $056D
	ORA $0570
	BNE loc_00_D41E
	JMP loc_00_D522
loc_00_D3EE:
	LDA Objects_Y,X
	CLC
	ADC #$10
	CLC
	ADC Temp_01
	STA Temp_01
	LDA Objects_YHi,X
	ADC #$00
	STA Temp_00
	LDA Player_Y
	SEC
	SBC #$16
	STA Temp_03
	LDA Player_YHi
	SBC #$00
	STA Temp_02
	LDA Temp_00
	CMP Temp_02
	BEQ loc_00_D415
	BCS loc_00_D3C1
	BCC loc_00_D41B
loc_00_D415:
	LDA Temp_01
	CMP Temp_03
	BCS loc_00_D3C1
loc_00_D41B:
	JMP loc_00_D37E
loc_00_D41E:
	LDY Object_GroupIndex
	LDA ObjGroup_Attr2,Y
	AND #$04
	BNE loc_00_D46E
	LDA $06E2,X
	BNE loc_00_D46E
	LDA $0570
	ORA $056D
	BEQ loc_00_D456
	LDA ObjGroup_Attr4,Y
	AND #$40
	BEQ loc_00_D43F
	JMP loc_00_D522
loc_00_D43F:
	JSR Object_PlayerContact_Sub2
	LDY Object_GroupIndex
	LDA ObjGroup_Attr3,Y
	AND #$10
	BEQ loc_00_D450
	LDA #$03
	BNE loc_00_D452
loc_00_D450:
	LDA #$06
loc_00_D452:
	STA Objects_State,X
	RTS
loc_00_D456:
	LDA Objects_State,X
	CMP #$03
	BNE Object_PlayerContact_Sub2
loc_00_D45D:
	LDA $05D4
	INC $05D4
	JSR Object_AwardPoints
	JSR Objects_SharedSub11
	LDA #$00
	STA $0545
loc_00_D46E:
	LDA #$00
	STA $06E2,X
	RTS
Object_PlayerContact_Sub2:
	LDA #$08
	STA Objects_Timer2,X
	LDA #$C0
	STA Player_YVel
	LDA Sound_RequestSFX1
	ORA #$04
	STA Sound_RequestSFX1
	DEC $7C23,X
	BPL loc_00_D46E
	LDA Object_GroupIndex
	ASL A
	PHA
	TAY
	LDA ObjGroup_AttrWords+1,Y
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
	JSR Object_AwardPoints
	PLA
	TAY
	LDA ObjGroup_AttrWords+1,Y
	AND #$F8
	CMP #$08
	BNE loc_00_D4C1
	LDA ObjGroup_AttrWords,Y
	STA Objects_ID,X
	INC $7C23,X
	JMP loc_00_D4DE
loc_00_D4C1:
	LDY Object_GroupIndex
	LDA ObjGroup_Attr2,Y
	AND #$01
	BEQ loc_00_D4E3
	LDA Sound_RequestSFX1
	AND #$FB
	ORA #$08
	STA Sound_RequestSFX1
	LDA #$06
	STA Objects_State,X
	LDA #$00
	STA Objects_XVel,X
loc_00_D4DE:
	LDA #$00
	STA Objects_YVel,X
	RTS
loc_00_D4E3:
	INC $7C23,X
loc_00_D4E6:
	LDA #$03
	STA Objects_State,X
	LDA #$FF
	STA Objects_Timer4,X
	LDA Objects_Inverted,X
	BEQ loc_00_D4FD
	LDA Objects_SpriteAttr,X
	ORA #$80
	STA Objects_SpriteAttr,X
loc_00_D4FD:
	RTS
loc_00_D4FE:
	LDA Objects_State,X
	CMP #$03
	BNE loc_00_D522
	LDA $056D
	ORA $0570
	BEQ loc_00_D510
	JMP loc_00_D45D
loc_00_D510:
	LDA $0685
	BNE loc_00_D56C
	BIT Pad_HeldNow
	BVS loc_00_D51C
	JMP Objects_SharedSub11
loc_00_D51C:
	LDA #$04
	STA Objects_State,X
	RTS
loc_00_D522:
	LDA Player_HurtTimer
	ORA $0570
	ORA Objects_Timer2,X
	ORA $0541
	BNE loc_00_D56C
	LDA Objects_State,X
	CMP #$05
	BNE loc_00_D54F
	LDY #$00
	LDA Player_XVel
	BEQ loc_00_D54F
	BPL loc_00_D540
	INY
loc_00_D540:
	STY Temp_00
	EOR Objects_XVel,X
	BMI loc_00_D54F
	JSR Object_PlayerDistX
	CPY Temp_00
	BNE loc_00_D56C
	BEQ loc_00_D569
loc_00_D54F:
	JSR Object_IDToIndex
	LDA ObjBox_ByID,Y
	AND #$10
	BEQ loc_00_D569
	JSR Object_PlayerDistX
	LDA Objects_SpriteAttr,X
	AND #$BF
	DEY
	BEQ loc_00_D566
	ORA #$40
loc_00_D566:
	STA Objects_SpriteAttr,X
loc_00_D569:
	JMP Player_Hurt
loc_00_D56C:
	RTS
Object_DoNothing:
	RTS
loc_00_D56E:
	STA Page_A000
	JSR MapPage_A000
	JMP loc_00_D57D
Object_StateInit:
	JSR Object_ClearVars
	INC Objects_State,X
loc_00_D57D:
	JSR Objects_SharedSub13
	LDA Object_GroupIndex
	ASL A
	TAY
	LDA ObjGroup_Init,Y
	STA Temp_00
	LDA ObjGroup_Init+1,Y
	STA Temp_01
	JMP (Temp_00)
Objects_SharedSub13:
	LDY Object_GroupIndex
	LDA ObjGroup_Attr1,Y
	AND #$03
	STA Objects_SpriteAttr2,X
	RTS
Objects_SharedData16:
	.byte $40, $B0
Objects_SharedData17:
	.byte $01, $FF
Objects_SharedData18:
	.byte $20, $D0, $80, $80, $40, $B0
Objects_SharedData19:
	.byte $01, $FF, $01, $FF, $01, $FF
Objects_SharedSub14:
	LDA #$04
	BNE loc_00_D5B8
Objects_SharedSub15:
	LDA #$02
	BNE loc_00_D5B8
; Deletes the object once it is past a margin beyond the screen (one side checked each frame).
Object_DeleteIfOffscreen:
	LDA #$00
loc_00_D5B8:
	STA Temp_00
	JSR Object_IsOffscreen
	BEQ loc_00_D628
	LDA Level_IsVertical
	BNE loc_00_D629
	LDA Objects_YHi,X
	CMP #$02
	BPL Object_Delete
	TXA
	CLC
	ADC Frame_Counter
	LSR A
	BCS loc_00_D628
	AND #$01
	STA Temp_01
	ADC Temp_00
	TAY
	LDA Scroll_X
	CLC
	ADC Objects_SharedData18,Y
	ROL Temp_00
	CMP Objects_X,X
	PHP
	LDA Scroll_XHi
	LSR Temp_00
	ADC Objects_SharedData19,Y
	PLP
	SBC Objects_XHi,X
	STA Temp_00
	LDY Temp_01
	BEQ loc_00_D5F7
	EOR #$80
	STA Temp_00
loc_00_D5F7:
	LDA Temp_00
	BPL loc_00_D628
; Frees the object's slot; its spawn entry may spawn it again.
Object_Delete:
	LDA Objects_ID,X
	CMP #$58
	BEQ loc_00_D60E
	CMP #$6A
	BEQ loc_00_D60E
	CMP #$61
	BEQ loc_00_D60E
	CMP #$59
	BNE loc_00_D616
loc_00_D60E:
	LDY Objects_Var7,X
	LDA #$00
	STA $0691,Y
loc_00_D616:
	LDY Objects_SpawnIndex,X
	BMI Object_Erase
	LDA Level_SpawnState,Y
	AND #$7F
	STA Level_SpawnState,Y
Object_Erase:
	LDA #$00
	STA Objects_State,X
loc_00_D628:
	RTS
loc_00_D629:
	LDA Frame_Counter
	LSR A
	BCS loc_00_D628
	AND #$01
	STA Temp_01
	TAY
	LDA Camera_Y
	CLC
	ADC Objects_SharedData16,Y
	ROL Temp_00
	CMP Objects_Y,X
	PHP
	LDA $0535
	LSR Temp_00
	ADC Objects_SharedData17,Y
	PLP
	SBC Objects_YHi,X
	STA Temp_00
	LDY Temp_01
	BEQ loc_00_D654
	EOR #$80
	STA Temp_00
loc_00_D654:
	LDA Temp_00
	BPL loc_00_D628
	BMI Object_Delete
	.byte $10, $00, $F0, $E0
Object_ClearVars:
	LDA #$00
	STA Objects_Var5,X
	STA Objects_Var6,X
	STA Objects_ScreenX,X
	STA Objects_Timer,X
	STA Objects_Timer2,X
	STA Objects_XVel,X
	STA Objects_YVel,X
	STA Objects_SpriteAttr,X
	STA Objects_Frame,X
	STA $0762,X
	STA Objects_Inverted,X
	STA Objects_TimerHold,X
	STA $0468,X
	STA $06E2,X
	STA Objects_Collision,X
	STA $0788,X
	STA Objects_Var4,X
	STA Objects_Var1,X
	CPX #$06
	BCS loc_00_D6A1
	STA $79E4,X
	STA $79EA,X
	STA $06C4,X
	STA $0694,X
loc_00_D6A1:
	CPX #$05
	BCS loc_00_D6D4
	STA Objects_Var2,X
	STA Objects_Timer3,X
	STA Objects_Timer4,X
	STA $07A7,X
	STA Objects_Var3,X
	STA Objects_Var7,X
	STA Objects_Var7+5,X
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
Object_StateMain:
	LDA Objects_Frozen
	BEQ Object_RunMain
	JMP Object_RunByType
; Runs the object's main routine from its group bank's ObjGroup_Main table.
Object_RunMain:
	LDA Object_GroupIndex
	ASL A
	TAY
	LDA ObjGroup_Main,Y
	STA Temp_00
	LDA ObjGroup_Main+1,Y
	STA Temp_01
	JMP (Temp_00)
; While $CE is set: runs a routine chosen by the object's type (low nibble of ObjGroup_Attr3).
Object_RunByType:
	LDY Object_GroupIndex
	LDA ObjGroup_Attr3,Y
	AND #$0F
	JSR JumpTable_Dispatch
Object_RunByType_Table:
	.word Object_RunByType_Table_00
	.word Object_Draw
	.word Object_DrawByFrame
	.word Object_RunByType_Table_03
	.word Object_DoNothing
	.word Object_RunByType_Table_05
	.word Object_RunByType_Table_06
	.word Object_DoNothing
	.word $0000
	.word Object_DoNothing
	.word Object_DrawMirrored
	.word Object_DrawPalette2
	.word Object_DoNothing
	.word $0000
	.word Object_RunByType_Table_0E
Object_RunByType_Table_05:
	LDA Objects_State,X
	CMP #$02
	BNE loc_00_D721
	JMP Object_RunMain
loc_00_D721:
	RTS
Object_CalcScreenPos:
	LDA Objects_Y,X
	SEC
	SBC Camera_Y
	STA Objects_ScreenY,X
	LDA Objects_X,X
	SEC
	SBC Scroll_X
	STA Objects_ScreenX,X
	RTS
loc_00_D732:
	LDA Objects_Collision,X
	AND #$04
	BNE loc_00_D756
Objects_SharedSub16:
	LDA $05DC
	BEQ loc_00_D756
	LDA $03D5
	CMP #$01
	BEQ loc_00_D756
	LDY #$00
	LDA $0779
	BPL loc_00_D74C
	DEY
loc_00_D74C:
	CLC
	ADC Objects_Y,X
	STA Objects_Y,X
	TYA
	ADC Objects_YHi,X
	STA Objects_YHi,X
loc_00_D756:
	RTS
; Screen position into Objects_ScreenX/Y and Temp_00/01, sprite attributes into Temp_02, for the sprite routines below.
Object_DrawPrepare:
	LDA Objects_Y,X
	SEC
	SBC Camera_Y
	STA Objects_ScreenY,X
	STA Temp_00
	SEC
	LDA Objects_Timer3,X
	BEQ loc_00_D76E
	CMP #$40
	BCC loc_00_D76D
	LSR A
	LSR A
loc_00_D76D:
	LSR A
loc_00_D76E:
	LDA Objects_X,X
	SBC Scroll_X
	STA Objects_ScreenX,X
	STA Temp_01
	LDA Objects_SpriteAttr,X
	STA Temp_02
	LDY Object_GroupIndex
	LDA $0762,X
	BEQ loc_00_D78A
	DEC $0762,X
	AND #$03
	BPL loc_00_D78D
loc_00_D78A:
	LDA Objects_SpriteAttr2,X
loc_00_D78D:
	STA Temp_03
	LDA Objects_OffscreenV,X
	STA Temp_04
	LDA Objects_OffscreenH,X
	STA Temp_07
	LDA Objects_Frame,X
	ASL A
	STA Temp_05
	LDA ObjGroup_Attr5,Y
	CLC
	ADC Temp_05
	STA Temp_05
	TAX
	LDY Object_Slot
	LDA Objects_SpriteOffset,Y
	STA Temp_06
	TAY
	RTS
Objects_SharedData20:
	.byte $08, $04, $02, $01
Object_Draw:
	JSR Object_DrawPrepare
	JSR Object_DrawSpritePair
	LDX Object_Slot
	RTS
; Object_Draw, with the right sprite a horizontally flipped copy of the left.
Object_DrawMirrored:
	JSR Object_Draw
	LDA Sprite_RAM+2,Y
	AND #$BF
	STA Sprite_RAM+2,Y
	ORA #$40
	STA Sprite_RAM+6,Y
	RTS
Objects_SharedSub17:
	JSR Object_DrawByFrame
	LDA $01FA,Y
	AND #$BF
	STA $01FA,Y
	STA Sprite_RAM+2,Y
	ORA #$40
	STA $01FE,Y
	STA Sprite_RAM+6,Y
	RTS
Object_DrawByFrame:
	JSR Object_DrawPrepare
Objects_SharedSub18:
	LDX Object_Slot
	LDA Objects_Frame,X
	ASL A
	CLC
	ADC Temp_05
	STA Temp_05
	TAX
	LDA Temp_02
	BPL loc_00_D7FB
	INX
	INX
loc_00_D7FB:
	JSR Object_DrawSpritePair
	LSR Temp_04
	TYA
	CLC
	ADC #$08
	TAY
	LDX Temp_05
	LDA Temp_02
	BMI loc_00_D80D
	INX
	INX
loc_00_D80D:
	LDA #$10
	CLC
	ADC Temp_00
	STA Temp_00
	JSR Object_DrawSpritePair
	LDX Object_Slot
	RTS
Object_RunByType_Table_06:
	JSR Object_DrawPrepare
	LDX Object_Slot
	LDA Objects_Frame,X
	CLC
	ADC Temp_05
	STA Temp_05
	TAX
	JSR Objects_SharedSub20
	LDX Object_Slot
	RTS
Objects_SharedSub19:
	LDA Objects_XVel,X
	BNE loc_00_D833
	RTS
loc_00_D833:
	BPL loc_00_D838
	JSR Math_Negate
loc_00_D838:
	AND #$F0
	LSR A
	LSR A
	LSR A
	LSR A
	TAY
	LDA Objects_SharedData20,Y
	LDY #$00
	AND Frame_Counter
	BEQ loc_00_D849
	INY
loc_00_D849:
	TYA
	STA Objects_Frame,X
	RTS
; Writes two side-by-side sprites at sprite RAM offset Y, tiles from ObjGroup_SpriteTiles,X.
Object_DrawSpritePair:
	LDA Temp_04
	LSR A
	BCS Return_D894
	LDA Temp_00
	BIT Temp_07
	BMI loc_00_D85C
	STA Sprite_RAM,Y
loc_00_D85C:
	BVS loc_00_D861
	STA Sprite_RAM+4,Y
loc_00_D861:
	LDA Temp_01
	STA Sprite_RAM+3,Y
	CLC
	ADC #$08
	STA Sprite_RAM+7,Y
	LDA ObjGroup_SpriteTiles,X
	STA Sprite_RAM+1,Y
	LDA ObjGroup_SpriteTiles+1,X
	STA Sprite_RAM+5,Y
	LDA Temp_02
	ORA Temp_03
	STA Sprite_RAM+2,Y
	STA Sprite_RAM+6,Y
	BIT Temp_02
	BVC Return_D894
	LDA Sprite_RAM+1,Y
	PHA
	LDA Sprite_RAM+5,Y
	STA Sprite_RAM+1,Y
	PLA
	STA Sprite_RAM+5,Y
Return_D894:
	RTS
Objects_SharedSub20:
	LDA Temp_04
	LSR A
	BCS loc_00_D8F4
	LDA Temp_07
	ASL A
	STA Temp_09
	LDA Temp_00
	BCS loc_00_D8A6
	STA Sprite_RAM,Y
loc_00_D8A6:
	BIT Temp_09
	BMI loc_00_D8AD
	STA Sprite_RAM+4,Y
loc_00_D8AD:
	BVS loc_00_D8B2
	STA Sprite_RAM+8,Y
loc_00_D8B2:
	LDA Temp_01
	STA Sprite_RAM+3,Y
	CLC
	ADC #$08
	STA Sprite_RAM+7,Y
	CLC
	ADC #$08
	STA Sprite_RAM+11,Y
	LDA ObjGroup2_SpriteTiles,X
	STA Sprite_RAM+1,Y
	LDA Objects_SharedData50,X
	STA Sprite_RAM+5,Y
	LDA Objects_SharedData51,X
	STA Sprite_RAM+9,Y
	LDA Temp_02
	ORA Temp_03
	STA Sprite_RAM+2,Y
	STA Sprite_RAM+6,Y
	STA Sprite_RAM+10,Y
	BIT Temp_02
	BVC Return_D894
	LDA Sprite_RAM+1,Y
	PHA
	LDA Sprite_RAM+9,Y
	STA Sprite_RAM+1,Y
	PLA
	STA Sprite_RAM+9,Y
loc_00_D8F4:
	RTS
Object_FindFreeSlotRandom_Data1:
	.byte $00, $01, $02, $03, $04, $05, $03, $07, $00, $01, $02, $03, $04, $05, $02
Object_FindFreeSlotRandom:
	TXA
	PHA
	LDY #$07
loc_00_D908:
	STY Temp_06
	LDX Object_Slot
	LDA Random_Bytes+1,X
	AND #$07
	CLC
	ADC Temp_06
	TAY
	LDA Object_FindFreeSlotRandom_Data1,Y
	TAY
	STY Temp_08
	LDA Objects_State,Y
	BEQ loc_00_D931
loc_00_D920:
	LDY Temp_06
	DEY
	BPL loc_00_D908
	LDX #$20
	LDA Random_Bytes+1
	BPL loc_00_D92E
	LDX #$24
loc_00_D92E:
	JMP loc_00_D957
loc_00_D931:
	TYA
	CLC
	ADC Objects_FlickerCycle
	TAY
	LDX Objects_SharedData4,Y
	LDY #$05
	LDA Temp_08
	CMP #$05
	BCC loc_00_D944
	LDY #$01
loc_00_D944:
	STY Temp_07
	LDA Sprite_RAM,X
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
	STX Temp_06
	TXA
	TAY
	PLA
	TAX
	LDA Temp_07
	RTS
Object_PickSpriteOffset_Data1:
	.byte $01, $02, $03, $04, $00, $01, $02, $03, $04
Object_PickSpriteOffset:
	CLC
	ADC Object_Slot
	TAY
	LDA Object_PickSpriteOffset_Data1,Y
Object_PickSpriteOffset2:
	CLC
	ADC Objects_FlickerCycle
	TAY
	LDA Objects_SharedData4,Y
	TAY
	RTS
Objects_SharedData21:
	.byte $00, $08, $10, $18, $20, $28
Objects_SharedData22:
	.byte $80, $40, $20, $10, $08, $04
; Objects_OffscreenH: which of the object's columns (width from ObjGroup_Attr1 bits 4-6) are off screen.
Object_CalcOffscreenH:
	LDY Object_GroupIndex
	LDA ObjGroup_Attr1,Y
	AND #$70
	LSR A
	LSR A
	LSR A
	LSR A
	TAY
Objects_SharedSub21:
	LDA Objects_State,X
	CMP #$02
	BPL loc_00_D9A0
	LDA #$FC
	STA Objects_OffscreenH,X
	RTS
loc_00_D9A0:
	LDA #$00
	STA Objects_OffscreenH,X
loc_00_D9A5:
	LDA Objects_X,X
	CLC
	ADC Objects_SharedData21,Y
	STA Temp_0E
	LDA Objects_XHi,X
	ADC #$00
	STA Temp_0F
	LDA Temp_0E
	CMP Scroll_X
	LDA Temp_0F
	SBC Scroll_XHi
	BEQ loc_00_D9C6
	LDA Objects_OffscreenH,X
	ORA Objects_SharedData22,Y
	STA Objects_OffscreenH,X
loc_00_D9C6:
	DEY
	BPL loc_00_D9A5
	RTS
; Objects_OffscreenV: which of the object's 16-pixel rows (height from ObjGroup_Attr1 bits 2-3) are off screen.
Object_CalcOffscreenV:
	LDY Object_GroupIndex
	LDA ObjGroup_Attr1,Y
	AND #$0C
	LSR A
	LSR A
	TAY
Objects_SharedSub22:
	LDA #$01
	STA Temp_02
	LDA #$00
	STA Objects_OffscreenV,X
	LDA Objects_YHi,X
	STA Temp_00
	LDA Objects_Y,X
	STA Temp_01
loc_00_D9E6:
	LDA Temp_01
	CLC
	ADC #$10
	STA Temp_01
	BCC loc_00_D9F1
	INC Temp_00
loc_00_D9F1:
	LDA Temp_01
	SEC
	SBC Camera_Y
	STA Temp_03
	LDA Temp_00
	SBC $0535
	BNE loc_00_DA06
	LDA Temp_03
	CMP #$F0
	BCC loc_00_DA0E
loc_00_DA06:
	LDA Temp_02
	ORA Objects_OffscreenV,X
	STA Objects_OffscreenV,X
loc_00_DA0E:
	ASL Temp_02
	DEY
	BPL loc_00_D9E6
loc_00_DA13:
	RTS
Objects_SharedData23:
	.byte $04
Objects_SharedData24:
	.byte $08
Objects_SharedData25:
	.byte $11
Objects_SharedData26:
	.byte $0D, $03, $0A, $05, $19, $04, $08, $00, $0D, $03, $0A, $00, $19
Objects_SharedData27:
	.byte $F8, $08
Object_HitTestPlayer1:
	LDA #$01
	BNE loc_00_DA2C
; C = 1 if the object touches the player (whose box depends on Player_Power and Gravity_Inverted).
Object_HitTestPlayer:
	LDA #$00
loc_00_DA2C:
	STA Temp_0F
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
	JSR Object_CalcBoxA
	LDA Player_Power
	BEQ loc_00_DA56
	LDA #$00
	LDY $0565
	BNE loc_00_DA56
	LDA #$01
loc_00_DA56:
	LDY Gravity_Inverted
	BEQ loc_00_DA5E
	CLC
	ADC #$02
loc_00_DA5E:
	ASL A
	ASL A
	TAY
	LDA Player_ScreenX
	CLC
	ADC Objects_SharedData23,Y
	STA Temp_02
	LDA Player_ScreenY
	CLC
	ADC Objects_SharedData25,Y
	STA Temp_06
	LDA Objects_SharedData24,Y
	STA Temp_03
	LDA Objects_SharedData26,Y
	STA Temp_07
	JSR Box_Overlap
	BCC loc_00_DA13
	STA Temp_00
	LDA Level_IsVertical
	BNE loc_00_DAAD
	LDA Player_X
	SEC
	SBC Objects_X,X
	STA Temp_0E
	LDA Player_XHi
	SBC Objects_XHi,X
	STA Temp_0D
	BPL loc_00_DAA5
	LDA Temp_0E
	JSR Math_Negate
	STA Temp_0E
	LDA Temp_0D
	EOR #$FF
	ADC #$00
	STA Temp_0D
loc_00_DAA5:
	LDA Temp_0D
	BNE loc_00_DB23
	LDA Temp_0E
	BMI loc_00_DB23
loc_00_DAAD:
	LDA Player_Y
	SEC
	SBC Objects_Y,X
	STA Temp_0E
	LDA Player_YHi
	SBC Objects_YHi,X
	STA Temp_0D
	BPL loc_00_DACB
	LDA Temp_0E
	JSR Math_Negate
	STA Temp_0E
	LDA Temp_0D
	EOR #$FF
	ADC #$00
	STA Temp_0D
loc_00_DACB:
	LDA Temp_0D
	BNE loc_00_DB23
	LDA Temp_0E
	BMI loc_00_DB23
	LDA Temp_0B
	LSR A
	BCC loc_00_DAE7
	LDA Temp_00
	SEC
	SBC Temp_0A
	CMP #$08
	BMI loc_00_DAE7
	LDA Temp_0B
	EOR #$01
	STA Temp_0B
loc_00_DAE7:
	LDA Temp_0B
	ORA $0788,X
	STA $0788,X
	LDA $0541
	BEQ loc_00_DB25
	JSR Object_IDToIndex
	LDA ObjBox_ByID,Y
	AND #$80
	BNE loc_00_DB25
	LDA #$06
	STA Objects_State,X
	LDA #$C8
	STA Objects_YVel,X
	LDA Sound_RequestSFX1
	ORA #$08
	STA Sound_RequestSFX1
	LDA $05D4
	INC $05D4
	CLC
	ADC #$05
	JSR ScorePopup_Spawn
	JSR Object_PlayerDistX
	LDA Objects_SharedData27,Y
	STA Objects_XVel,X
loc_00_DB23:
	CLC
	RTS
loc_00_DB25:
	LDA Temp_0F
	BNE loc_00_DB2C
	JSR Object_RunAttrRoutine
loc_00_DB2C:
	SEC
	RTS
; The object's collision box (by its id's entry in $C32B, offsets from $C2EB) into Temp_00/Temp_04.
Object_CalcBoxA:
	JSR Object_IDToIndex
	LDA ObjBox_ByID,Y
	AND #$0F
	ASL A
	ASL A
	TAY
	LDA Objects_ScreenX,X
	CLC
	ADC ObjBox_Offsets,Y
	STA Temp_00
	LDA Objects_ScreenY,X
	CLC
	ADC Objects_SharedData2,Y
	STA Temp_04
	LDA Objects_SharedData1,Y
	STA Temp_01
	LDA Objects_SharedData3,Y
	STA Temp_05
	RTS
Object_CalcBoxB:
	JSR Object_IDToIndex
	LDA ObjBox_ByID,Y
	AND #$0F
	ASL A
	ASL A
	TAY
	LDA Objects_ScreenX,X
	CLC
	ADC ObjBox_Offsets,Y
	STA Temp_02
	LDA Objects_ScreenY,X
	CLC
	ADC Objects_SharedData2,Y
	STA Temp_06
	LDA Objects_SharedData1,Y
	STA Temp_03
	LDA Objects_SharedData3,Y
	STA Temp_07
	RTS
Box_Overlap:
	LDY #$00
	STY Temp_0B
	LDA Temp_02
	SEC
	SBC Temp_00
	STA Temp_0A
	ASL A
	LDA Temp_01
	BCC loc_00_DB96
	LDA Temp_0A
	EOR #$FF
	STA Temp_0A
	INC Temp_0A
	INC Temp_0B
	LDA Temp_03
loc_00_DB96:
	CMP Temp_0A
	BCC loc_00_DBB6
	ASL Temp_0B
	LDA Temp_06
	SEC
	SBC Temp_04
	STA Temp_0A
	ASL A
	LDA Temp_05
	BCC loc_00_DBB4
	LDA Temp_0A
	EOR #$FF
	STA Temp_0A
	INC Temp_0A
	INC Temp_0B
	LDA Temp_07
loc_00_DBB4:
	CMP Temp_0A
loc_00_DBB6:
	RTS
Object_RunAttrRoutine:
	LDX Object_Slot
	LDA Object_GroupIndex
	ASL A
	TAY
	LDA ObjGroup_AttrWords,Y
	STA Temp_00
	LDA ObjGroup_AttrWords+1,Y
	STA Temp_01
	JMP (Temp_00)
; Unless the player is protected (any of several timers and flags): a powered-up player drops to a lower power with Player_HurtTimer frames of safety; a small one dies (Player_Die).
Player_Hurt:
	LDA Player_HurtTimer
	ORA $0570
	ORA $0541
	ORA $0542
	ORA Objects_Frozen
	ORA $0544
	ORA $04BF
	ORA $0547
	BNE loc_00_DBB6
	LDA $056D
	BNE loc_00_DC05
	LDA Player_Power
	CMP #$02
	BMI loc_00_DC30
	LDA Player_Power
	STA $F3
	LDA #$30
	STA $053F
	LDA Sound_RequestSFX
	ORA #$10
	STA Sound_RequestSFX1
	LDA #$02
	JMP loc_00_DC26
loc_00_DC05:
	TAY
	DEY
	LDA Objects_Var7,Y
	BMI loc_00_DC11
	CMP Object_Slot
	BNE loc_00_DC11
	RTS
loc_00_DC11:
	LDA Sound_RequestSFX
	ORA #$A0
	STA Sound_RequestSFX
	LDX $056D
	DEX
	LDA #$03
	STA Objects_Var2,X
	LDX Object_Slot
	JMP loc_00_DC29
loc_00_DC26:
	STA $056E
loc_00_DC29:
	LDA #$00
	STA $056D
	BEQ loc_00_DC49
loc_00_DC30:
	LDA Player_Power
	BEQ loc_00_DC56
	LDA #$02
	STA $056E
	LDA Sound_RequestSFX1
	ORA #$10
	STA Sound_RequestSFX1
	LDA #$2F
	STA $053F
	DEC $056E
loc_00_DC49:
	LDA #$71
	STA Player_HurtTimer
	LDA #$00
	STA $053D
	BEQ loc_00_DCA8
; No caller found.
Player_Hurt_Sub1:
	RTS
loc_00_DC56:
	LDX Object_Slot
Player_Die:
	LDA Music_RequestB
	ORA #$01
	STA Music_RequestB
	LDA #$00
	STA Player_XVel
	STA $053D
	STA Player_HurtTimer
	STA $056D
	STA $0541
	STA $0570
	STA $055D
	LDA #$01
	STA $056E
	LDA #$C0
	STA Player_YVel
	LDA #$30
	STA $0500
	TXA
	PHA
	LDX Player_Current
	LDA $0734,X
	BNE loc_00_DCA2
	LDA #$04
	STA $F1
	LDA #$FF
	STA Slope_Ptr
	STA Slope_Ptr+1
	LDA #$02
	STA Music_RequestB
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
Object_Defeat_Data1:
	.byte $F8, $08
Objects_UpdateAll_Data1:
	.byte $11, $F6
Objects_UpdateAll_Sub1:
	LDA $0788,X
	AND #$F7
	STA $0788,X
	JSR Objects_UpdateAll_Sub2
	LDA $07A4
	CMP #$FF
	BEQ loc_00_DCD7
	STA Temp_06
	LDA #$0F
	STA Temp_07
	LDA $07A5
	STA Temp_02
	LDA #$0F
	STA Temp_03
	JSR Objects_UpdateAll_Sub3
loc_00_DCD7:
	RTS
Objects_UpdateAll_Data2:
	.byte $10, $F0
Objects_UpdateAll_Sub2:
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
	LDA Objects_UpdateAll_Data1,Y
	CLC
	ADC Player_ScreenX
	STA Temp_02
	LDA #$0A
	STA Temp_03
	LDA Player_ScreenY
	CLC
	ADC #$10
	STA Temp_06
	LDA #$0F
	STA Temp_07
Objects_UpdateAll_Sub3:
	LDY Objects_State,X
	LDA Objects_SharedData28,Y
	BNE loc_00_DCD7
	JSR Object_IsOffscreen
	BNE loc_00_DCD7
	JSR Object_CalcBoxA
	JSR Box_Overlap
	BCC loc_00_DCD7
	LDA $0788,X
	ORA #$08
	STA $0788,X
	LDY Object_GroupIndex
	LDA ObjGroup1_Attr3,Y
	AND #$80
	BNE loc_00_DCD7
	LDA Temp_03
	CMP #$0F
	BEQ Object_Defeat
	LDY #$00
	LDA $EF
	BEQ loc_00_DD3B
	INY
loc_00_DD3B:
	LDA Objects_UpdateAll_Data2,Y
	CLC
	ADC Player_X
	STA $79E3
	LDA Player_Y
	CLC
	ADC #$10
	STA $79E2
	LDA #$0A
	STA $79E1
; Sound effect, Objects_Timer2, and points (unless the object's attributes say not).
Object_Defeat:
	LDA #$0C
	STA Objects_Timer2,X
	LDA Sound_RequestSFX1
	ORA #$08
	STA Sound_RequestSFX1
	LDY Object_GroupIndex
	LDA ObjGroup_Attr3,Y
	AND #$40
	BNE loc_00_DD77
	LDA $0538
	BNE loc_00_DD73
	LDA $05D4
	JSR Object_AwardPoints
loc_00_DD73:
	LDA #$06
	BNE loc_00_DD90
loc_00_DD77:
	TYA
	ASL A
	TAY
	LDA ObjGroup_AttrWords+1,Y
	AND #$F8
	CMP #$08
	BNE loc_00_DD89
	LDA ObjGroup_AttrWords,Y
	STA Objects_ID,X
loc_00_DD89:
	LDA #$FF
	STA Objects_Timer4,X
	LDA #$03
loc_00_DD90:
	STA Objects_State,X
	LDA #$D0
	LDY Temp_03
	CPY #$0F
	BEQ loc_00_DD9D
	LDA #$B0
loc_00_DD9D:
	STA Objects_YVel,X
	JSR Object_PlayerDistX
	LDA Object_Defeat_Data1,Y
	STA Objects_XVel,X
	LDA Objects_SpriteAttr,X
	ORA #$80
	STA Objects_SpriteAttr,X
	RTS
Objects_SharedData28:
	.byte $01, $01, $00, $00, $00, $00, $01, $01, $01
Objects_SharedSub23:
	LDA Objects_OffscreenV,X
	BNE loc_00_DE1D
	LDA Objects_OffscreenH,X
	AND #$C0
	CMP #$C0
	BEQ loc_00_DE1D
	JSR Object_CalcBoxB
Objects_SharedSub24:
	LDX #$04
Objects_SharedSub25:
	CPX Object_Slot
	BEQ loc_00_DE1A
	LDY Objects_State,X
	LDA Objects_SharedData28,Y
	BNE loc_00_DE1A
	LDA Objects_OffscreenV,X
	BNE loc_00_DE1A
	LDA Objects_OffscreenH,X
	AND #$C0
	CMP #$C0
	BEQ loc_00_DE1A
	JSR Object_CalcBoxA
	JSR Box_Overlap
	BCC loc_00_DE1A
	LDY Object_Slot
	LDA Objects_X,X
	SEC
	SBC a:Objects_X,Y
	PHA
	LDA Objects_XHi,X
	SBC a:Objects_XHi,Y
	STA Temp_00
	PLA
	ADC #$80
	LDA Temp_00
	ADC #$00
	BNE loc_00_DE1A
	JSR Object_IDToIndex
	SEC
	LDA ObjBox_ByID,Y
	AND #$80
	BEQ loc_00_DE20
	LDA $0504
	BEQ loc_00_DE1A
	SEC
	BCS loc_00_DE20
loc_00_DE1A:
	DEX
	BPL Objects_SharedSub25
loc_00_DE1D:
	CLC
	BCC loc_00_DE25
loc_00_DE20:
	TXA
	TAY
	LDA Objects_ID,Y
loc_00_DE25:
	LDX Object_Slot
	RTS
TileMem_PointAtXY:
	PHA
	LDA Level_IsVertical
	BEQ loc_00_DE44
	LDY Temp_0C
	LDA Temp_0D
	JSR Coord_AddYWrap
	PHA
	LDA TileMem_VScreenLo,Y
	STA Temp_00
	LDA TileMem_VScreenHi,Y
	STA Temp_01
	PLA
	JMP loc_00_DE5A
loc_00_DE44:
	LDA Temp_0E
	ASL A
	TAY
	LDA TileMem_ScreenPtrs,Y
	STA Temp_00
	LDA TileMem_ScreenPtrs+1,Y
	STA Temp_01
	LDA Temp_0C
	BEQ loc_00_DE58
	INC Temp_01
loc_00_DE58:
	LDA Temp_0D
loc_00_DE5A:
	AND #$F0
	STA Temp_02
	LDA Temp_0F
	LSR A
	LSR A
	LSR A
	LSR A
	ORA Temp_02
	TAY
	PLA
	STA (Temp_00),Y
	RTS
; Temp_0E = (object X - player X) / 4; Temp_0F = $40 if the object is to the left.
Object_OffsetFromPlayerX:
	LDA Objects_X,X
	SEC
	SBC Player_X
	STA Temp_0E
	LDA Objects_XHi,X
	SBC Player_XHi
	LSR A
	ROR Temp_0E
	LSR A
	ROR Temp_0E
	ASL A
	AND #$40
	STA Temp_0F
	RTS
; Temp_0E = (object Y - player Y) / 4.
Object_OffsetFromPlayerY:
	LDA Objects_Y,X
	SEC
	SBC Player_Y
	STA Temp_0E
	LDA Objects_YHi,X
	SBC Player_YHi
	STA Temp_0F
	LSR A
	ROR Temp_0E
	LSR A
	ROR Temp_0E
	RTS
; Limits the falling speed to $40, then Object_MoveY.
Object_MoveYCapped:
	LDA Objects_YVel,X
	BMI Object_MoveY
	CMP #$40
	BMI Object_MoveY
	LDA #$40
	STA Objects_YVel,X
; As Object_MoveX for Y: offsets X by $12 to reach the Y arrays.
Object_MoveY:
	TXA
	CLC
	ADC #$12
	TAX
	LDY #$12
	LDA $06BB,X
	BEQ loc_00_DEB4
	JSR Object_MoveY_Sub1
	JMP loc_00_DEBA
loc_00_DEB4:
	JSR Object_ApplyXVel
	STA $0758
loc_00_DEBA:
	LDX Object_Slot
	RTS
Object_MoveX:
	LDY #$00
	JSR Object_ApplyXVel
	STA $0746
	LDY Level_IsVertical
	BEQ loc_00_DED8
	PHA
	LDY Object_GroupIndex
	LDA ObjGroup_Attr2,Y
	AND #$08
	BNE loc_00_DED7
	STA Objects_XHi,X
loc_00_DED7:
	PLA
loc_00_DED8:
	RTS
Object_MoveY_Sub1:
	LDA Objects_XVel,X
	PHA
	JSR Math_Negate
	STA Objects_XVel,X
	JSR Object_ApplyXVel
	STA $0758
	PLA
	STA Objects_XVel,X
	RTS
; X += XVel/16, the remainder kept in Objects_XFrac.
Object_ApplyXVel:
	LDA Objects_XVel,X
	ASL A
	ASL A
	ASL A
	ASL A
	CLC
	ADC Objects_XFrac,X
	STA Objects_XFrac,X
	PHP
	PHP
	LDY #$00
	LDA Objects_XVel,X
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
	ADC Objects_X,X
	STA Objects_X,X
	TYA
	ADC Objects_XHi,X
	STA Objects_XHi,X
	PLA
	PLP
	ADC #$00
	RTS
; Temp_0F = player X - object X (low byte); Y = 0 if the player is to the right, 1 if to the left.
Object_PlayerDistX:
	LDA Player_X
	SEC
	SBC Objects_X,X
	STA Temp_0F
	LDY #$00
	LDA Player_XHi
	SBC Objects_XHi,X
	BPL loc_00_DF29
	INY
loc_00_DF29:
	RTS
; Temp_0F = player Y - object Y (low byte); Y = 0 if the player is below, 1 if above.
Object_PlayerDistY:
	LDA Player_Y
	SEC
	SBC Objects_Y,X
	STA Temp_0F
	LDY #$00
	LDA Player_YHi
	SBC Objects_YHi,X
	BPL loc_00_DF3A
	INY
loc_00_DF3A:
	RTS
Math_Negate:
	EOR #$FF
	CLC
	ADC #$01
	RTS
Object_IsOffscreen:
	LDA Objects_OffscreenH,X
	ORA Objects_OffscreenV,X
	RTS
; Records an effect in one of two slots at $0526 (positions at $0529/$052C).
Effect526_Spawn:
	LDY #$00
	LDA $0526,Y
	BEQ loc_00_DF55
	INY
	LDA $0526,Y
	BNE loc_00_DF6E
loc_00_DF55:
	LDA Temp_0B
	STA $0526,Y
	LDA Temp_0E
	STA $0529,Y
	LDA Temp_0F
	STA $052C,Y
	LDA Temp_0C
	STA $052F,Y
	LDA Temp_0D
	STA $0532,Y
loc_00_DF6E:
	RTS
Player_Update_Sub1:
	LDA $05DF
	STA $05DE
	JSR Object_SkipUnless5DE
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
	ADC Player_X
	STA Player_X
	BCC loc_00_DF96
	INC Player_XHi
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
	LDY Player_InAir
	BEQ loc_00_DFBA
	LDY #$00
	CLC
	ADC $0779
	CMP #$FF
	BNE loc_00_DFBA
	DEY
loc_00_DFBA:
	CLC
	ADC Player_Y
	STA Player_Y
	TYA
	ADC Player_YHi
	STA Player_YHi
	RTS
Object_Run_Sub7:
	JSR Object_SkipUnless5DE
	LDA Objects_X,X
	CLC
	ADC $7952
	STA Objects_X,X
	BCC loc_00_DFD4
	INC Objects_XHi,X
loc_00_DFD4:
	LDA Objects_Y,X
	CLC
	ADC $7953
	STA Objects_Y,X
	BCC loc_00_DFE0
	INC Objects_YHi,X
loc_00_DFE0:
	RTS
; Returns from the caller unless $05DE and Objects_Frozen are both set.
Object_SkipUnless5DE:
	LDA $05DE
	BEQ loc_00_DFEA
	LDA Objects_Frozen
	BEQ loc_00_DFEC
loc_00_DFEA:
	PLA
	PLA
loc_00_DFEC:
	RTS
loc_00_DFED:
	LDA #<Object_Run_Sub8
	STA FarCall_Target
	LDA #>Object_Run_Sub8
	STA FarCall_Target+1
	LDA #.bank(Object_Run_Sub8)
	JMP FarCall_MapC000
	.byte $00, $00, $00, $00, $00, $00
