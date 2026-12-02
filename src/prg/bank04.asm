; Bank 4 ($04), mapped at $A000-$BFFF
; ROM file offset $08010

.segment "PRG04"

ObjGroup4_Init:
	.word Goomba_Init
	.word Goomba_Init
	.word Goomba_Init
	.word Goomba_Init
	.word Goomba_Init
	.word Goomba_Init
	.word Goomba_Init
	.word Goomba_Init
	.word Goomba_Init
	.word Obj_75_Init
	.word Obj_76_Init
	.word Obj_77_Init
	.word Obj_76_Init
	.word Obj_76_Init
	.word Obj_7A_Init
	.word Obj_7A_Init
	.word Obj_7A_Init
	.word Obj_7D_Init
	.word Obj_7A_Init
	.word Obj_7F_Init
	.word Obj_76_Init
	.word Obj_81_Init
	.word Obj_82_Init
	.word Obj_83_Init
	.word Obj_76_Init
	.word Obj_85_Init
	.word Obj_86_Init
	.word Obj_87_Init
	.word Obj_88_Init
	.word Obj_89_Init
	.word Obj_8A_Init
	.word Obj_8A_Init
	.word Obj_8C_Init
	.word Goomba_Init
	.word Obj_76_Init
	.word Obj_77_Init
ObjGroup4_Main:
	.word Goomba_Main
	.word Obj_6D_Main
	.word Goomba_Main
	.word Obj_6F_Main
	.word Goomba_Main
	.word Goomba_Main
	.word Goomba_Main
	.word Obj_73_Main
	.word Obj_74_Main
	.word Obj_75_Main
	.word Obj_76_Main
	.word Obj_77_Main
	.word Obj_78_Main
	.word Obj_78_Main
	.word Goomba_Main
	.word Obj_6D_Main
	.word Goomba_Main
	.word Obj_7D_Main
	.word Goomba_Main
	.word Obj_7D_Main
	.word Obj_80_Main
	.word Obj_81_Main
	.word Obj_82_Main
	.word Obj_83_Main
	.word Obj_84_Main
	.word Obj_85_Main
	.word Obj_86_Main
	.word Obj_87_Main
	.word Obj_88_Main
	.word Obj_89_Main
	.word Obj_8A_Main
	.word Obj_8A_Main
	.word Obj_8C_Main
	.word Obj_8D_Main
	.word Obj_8E_Main
	.word Obj_8F_Main
ObjGroup4_AttrWords:
	.byte $00, $00, $00, $00, $6C, $08, $6D, $08, $00, $00, $00, $00, $00, $00, $72, $08
	.byte $72, $08, $72, $08
	.res 16, $00
	.byte $7A, $08, $00, $00, $6C, $08, $00, $04, $00, $04, $00, $04, $00, $00, $00, $00
	.byte $00, $04, $00, $04
	.res 16, $00
ObjGroup4_Attr1:
	.byte $16, $15, $16, $15, $17, $15, $17, $15, $17, $15, $15, $16, $17, $17, $2A, $29
	.byte $2B, $2A, $2A, $29, $16, $1B, $1A, $15, $15, $16, $2A, $19, $17, $11, $16, $15
	.byte $15, $15, $12, $26
ObjGroup4_Attr2:
	.byte $12, $12, $10, $10, $12, $12, $12, $10, $10, $14, $11, $11, $11, $11, $22, $22
	.byte $22, $21, $22, $21, $12, $21, $21, $11, $12, $12, $21, $21, $11, $11, $15, $15
	.byte $11, $12, $11, $11
ObjGroup4_Attr3:
	.byte $45, $45, $45, $45, $45, $65, $1A, $15, $15, $85, $05, $25, $05, $05, $45, $45
	.byte $15, $35, $45, $25, $45, $05, $05, $05, $25, $11, $05, $05, $25, $A5, $15, $15
	.byte $01, $25, $A5, $A5
ObjGroup4_CHRBank:
	.byte $CF, $CF, $CF, $CF, $0B, $0B, $CF, $CF, $CF, $00, $CF, $00, $00, $00, $3D, $3D
	.byte $3D, $3D, $3D, $3D, $CF, $4E, $4E, $0B, $0B, $00, $4E, $4E, $CF, $0A, $00, $00
	.byte $00, $21, $00, $93
ObjGroup4_Attr4:
	.byte $02, $02, $02, $02, $02, $02, $00, $02, $02, $11, $01, $05, $05, $08, $06, $06
	.byte $06, $27, $06, $27, $02, $03, $03, $09, $01, $00, $05, $03, $01, $01, $01, $01
	.byte $01, $09, $49, $05
ObjGroup4_Attr5:
	.byte $57, $57, $57, $57, $65, $73, $81, $81, $81, $03, $93, $93, $89, $89, $3B, $3B
	.byte $47, $33, $3B, $33, $57, $D5, $D5, $AD, $9F, $A5, $B9, $C9, $93, $0F, $15, $15
	.byte $1B, $21, $ED, $2D
ObjGroup4_Jump:
Objects_SharedData75 = * + 1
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
	.byte $A5, $A7, $A1, $A3, $AF, $B9, $89, $8B, $8D, $8F, $A9, $AB, $AD, $AF
Obj_75_Data1:
	.byte $10, $F0
Obj_75_Init:
	JSR Object_PlayerDistX
	LDA Obj_75_Data1,Y
	STA Objects_XVel,X
	LDA #$02
	STA Objects_Var1,X
	STA Objects_Var2,X
	LDA #$02
	STA Sound_RequestSFX3
	RTS
Obj_75_Data2:
	.byte $80, $88, $90
Obj_75_Data3:
	.byte $98, $20
Obj_75_Data4:
	.byte $3B, $03, $00
Obj_75_Main:
	LDA Objects_Var1,X
	TAY
	LDA Obj_75_Data3,Y
	STA CHRBank_Regs+3,Y
	LDA Objects_Timer,X
	CMP #$01
	BNE loc_04_A2D2
	JSR Obj_75_Sub1
loc_04_A2D2:
	TXA
	AND #$03
	TAY
	LDA Obj_75_Data2,Y
	STA Objects_SpriteOffset,X
	JSR Object_DeleteIfOffscreen
	LDA Objects_Frozen
	BNE loc_04_A350
	JSR Objects_SharedSub78
	JSR Object_PlayerInteract
	LDA $0788,X
	BEQ loc_04_A2F1
	JSR Player_Hurt
loc_04_A2F1:
	LDY Objects_Var1,X
	LDA Frame_Counter
	LSR A
	AND #$01
	CLC
	ADC Obj_75_Data4,Y
	STA Objects_Frame,X
	JSR Object_MoveX
	JSR Object_MoveY
	LDA Objects_Var2,X
	BNE loc_04_A33B
	LDA Objects_Y,X
	PHA
	CLC
	ADC $0774,X
	STA Objects_Y,X
	JSR Object_DetectCollisions
	PLA
	STA Objects_Y,X
	LDA Objects_Collision,X
	AND #$04
	BEQ loc_04_A350
	LDA $0774,X
	AND #$0F
	STA Object_FloorOffset
	JSR Object_LandOnFloor
	INC Objects_Var2,X
	LDY #$F0
	LDA Objects_SpriteAttr,X
	AND #$40
	BEQ loc_04_A336
	LDY #$10
loc_04_A336:
	NOP
	NOP
	JMP loc_04_A350
loc_04_A33B:
	LDY Objects_Var1,X
	LDA Obj_75_Data4,Y
	CLC
	ADC #$02
	STA Objects_Frame,X
	ASL Objects_SpriteAttr,X
	LDA Frame_Counter
	LSR A
	LSR A
	ROR Objects_SpriteAttr,X
loc_04_A350:
	JMP Object_Draw
; No caller found.
Unused_Rts_04_A353:
	RTS
Obj_75_Sub1:
	JSR ExtraObj_FindSlot
	LDA Objects_Y,X
	STA ExtraObj_Y,Y
	LDA Objects_YHi,X
	STA Objects_Var3+5,Y
	LDA Objects_X,X
	STA ExtraObj_X,Y
	LDA #$16
	STA ExtraObj_ID,Y
	LDA #$17
	STA ExtraObj_Var1,Y
	RTS
Obj_81_Data1:
	.byte $00, $00, $00, $81, $82, $86, $87, $00, $00, $00
Obj_81_Init:
	LDA $055C
	CMP #$07
	BNE loc_04_A398
	LDY a:$001E
	LDA Obj_81_Data1,Y
	CMP #$81
	BEQ loc_04_A399
	STA Objects_ID,X
	DEC Objects_State,X
	RTS
Obj_82_Init:
	LDA Random_Bytes+1,X
	STA Objects_Var1,X
loc_04_A398:
	RTS
loc_04_A399:
	LDA Random_Bytes+1,X
	STA Objects_Var7,X
	RTS
Objects_SharedData76:
	.byte $40, $00
Obj_82_Main:
	JSR Object_DeleteIfOffscreen
	JSR Objects_SharedSub75
	LDA Objects_Frozen
	BNE loc_04_A398
	JSR Object_MoveXY
	JSR Object_PlayerInteract
	LDA Objects_Collision,X
	AND #$04
	BEQ loc_04_A3BB
	JSR Object_LandOnFloor
loc_04_A3BB:
	LDA Frame_Counter
	AND #$0F
	BNE loc_04_A3CA
	JSR Object_PlayerDistX
	LDA Objects_SharedData76,Y
	STA Objects_SpriteAttr,X
loc_04_A3CA:
	LDA Objects_Var1,X
	AND #$03
	JSR JumpTable_Dispatch
Obj_82_Main_Table:
	.word loc_04_A3D9
	.word Obj_82_Main_Table_01
	.word loc_04_A3D9
	.word Obj_82_Main_Table_03
loc_04_A3D9:
	LDA Objects_Timer4,X
	BNE loc_04_A3E5
	INC Objects_Var1,X
	LDA #$40
	STA Objects_Timer4,X
loc_04_A3E5:
	LDA #$00
	STA Objects_XVel,X
	RTS
Obj_82_Main_Table_03:
	LDA #$F8
	BNE loc_04_A3F0
Obj_82_Main_Table_01:
	LDA #$08
loc_04_A3F0:
	STA Objects_XVel,X
	INC Objects_Var2,X
	INC Objects_Var2,X
	LDA Frame_Counter
	BNE loc_04_A403
	LDA Random_Bytes+1,X
	BPL loc_04_A403
	LDA #$D0
	STA Objects_YVel,X
loc_04_A403:
	LDA Objects_Timer4,X
	BNE loc_04_A40F
	INC Objects_Var1,X
	LDA #$10
	STA Objects_Timer4,X
loc_04_A40F:
	LDA Objects_Var7,X
	INC Objects_Var7,X
	AND #$BF
	CMP #$1F
	BNE loc_04_A423
	LDA #$0F
	STA Objects_Timer,X
	JSR Obj_82_Sub1
loc_04_A423:
	RTS
Obj_81_Data2:
	.byte $D0, $00, $A0
Obj_81_Data3:
	.byte $28, $00, $20, $01, $00, $FF
Obj_81_Data4:
	.byte $40, $00
Obj_81_Main:
	JSR Object_DeleteIfOffscreen
	JSR Object_PlayerDistX
	LDA Obj_81_Data4,Y
	STA Objects_SpriteAttr,X
	LDA Objects_Frozen
	BEQ loc_04_A442
	JMP Objects_SharedSub75
loc_04_A442:
	INC Objects_Var1,X
	LDY #$06
	LDA Objects_Var1,X
	AND #$40
	BNE loc_04_A44E
	LDY #$FA
loc_04_A44E:
	STY Objects_XVel,X
	LDA Objects_Collision,X
	AND #$04
	BNE loc_04_A45A
	STA Objects_Var2,X
	BEQ loc_04_A490
loc_04_A45A:
	LDA Objects_Timer2,X
	BNE loc_04_A490
	INC Objects_Var2,X
	JSR Object_LandOnFloor
	LDA Objects_Timer4,X
	BNE loc_04_A490
	LDA Random_Bytes+1,X
	AND #$3E
	ADC #$C0
	STA Objects_Timer4,X
	LDY #$02
	LDA Objects_Y,X
	BMI loc_04_A485
	LDY #$00
	CMP #$30
	BCC loc_04_A485
	LDA Random_Bytes+1,X
	AND #$02
	TAY
loc_04_A485:
	LDA Obj_81_Data2,Y
	STA Objects_YVel,X
	LDA Obj_81_Data3,Y
	STA Objects_Timer2,X
loc_04_A490:
	JSR Object_MoveXY
	LDA Frame_Counter
	AND #$07
	BEQ loc_04_A49C
	INC Objects_Var7,X
loc_04_A49C:
	LDY #$3F
	LDA Objects_Collision,X
	AND #$04
	BEQ loc_04_A4A6
	LDY #$1F
loc_04_A4A6:
	TYA
	AND Objects_Var7,X
	CMP #$1F
	BNE Objects_SharedSub75
	LDA Objects_Timer,X
	BNE Objects_SharedSub75
	LDA #$0F
	STA Objects_Timer,X
	JSR Objects_SharedSub76
Objects_SharedSub75:
	LDY #$00
	LDA Objects_Var2,X
	AND #$10
	BEQ loc_04_A4C4
	INY
loc_04_A4C4:
	LDA Objects_Timer,X
	BEQ loc_04_A4CB
	INY
	INY
loc_04_A4CB:
	TYA
	STA Objects_Frame,X
	LDA Objects_Y,X
	PHA
	CLC
	ADC #$08
	STA Objects_Y,X
	LDA Objects_YHi,X
	PHA
	ADC #$00
	STA Objects_YHi,X
	JSR Object_DrawByFrame
	PLA
	STA Objects_YHi,X
	PLA
	STA Objects_Y,X
	JSR Object_CalcScreenPos
	JMP Object_InteractOrStand
Objects_SharedData77:
	.byte $12, $EE
Objects_SharedSub76:
	LDA Objects_OffscreenH,X
	BNE loc_04_A529
	LDY #$05
loc_04_A4F6:
	LDA ExtraObj_ID,Y
	BEQ loc_04_A4FF
	DEY
	BPL loc_04_A4F6
	RTS
loc_04_A4FF:
	LDA Objects_X,X
	STA ExtraObj_X,Y
	LDA Objects_Y,X
	STA ExtraObj_Y,Y
	LDA Objects_YHi,X
	STA Objects_Var3+5,Y
	LDA #$D0
	STA ExtraObj_XVel,Y
	STY Temp_00
	JSR Object_PlayerDistX
	LDA Objects_SharedData77,Y
	LDY Temp_00
	STA ExtraObj_YVel,Y
	LDA #$00
	STA $05A5,Y
	LDA #$01
	BNE loc_04_A566
loc_04_A529:
	RTS
Obj_82_Data1:
	.byte $20, $E0
Obj_82_Data2:
	.byte $01, $00
Obj_82_Sub1:
	JSR ExtraObj_FindSlot
	LDA Objects_X,X
	STA ExtraObj_X,Y
	LDA Objects_Y,X
	STA ExtraObj_Y,Y
	LDA Objects_YHi,X
	STA Objects_Var3+5,Y
	STY Temp_00
	JSR Object_PlayerDistX
	LDA Obj_82_Data1,Y
	PHA
	LDA Obj_82_Data2,Y
	LDY Temp_00
	STA $058D,Y
	PLA
	STA ExtraObj_YVel,Y
	LDA #$EA
	STA ExtraObj_XVel,Y
	LDA #$00
	STA $05A5,Y
	LDA #$40
	STA $06AC,Y
	LDA #$02
loc_04_A566:
	STA ExtraObj_ID,Y
	TXA
	ASL A
	ASL A
	ASL A
	ASL A
	ORA #$0F
	STA ExtraObj_Var1,Y
	LDA #$00
	STA ExtraObj_SpawnIndex,Y
	RTS
Obj_88_Data1:
	.byte $01, $FF
Obj_88_Data2:
	.byte $10, $F0
Obj_88_Main:
	LDA Objects_Frozen
	BNE loc_04_A5B7
	LDA #$10
	LDY Objects_SpriteAttr,X
	BNE loc_04_A58A
	LDA #$F0
loc_04_A58A:
	STA Objects_XVel,X
	JSR Objects_SharedSub13
	JSR Object_DeleteIfOffscreen
	INC Objects_Var1,X
	JSR Object_MoveX
	JSR Object_MoveY
	LDA Objects_Var1,X
	AND #$01
	BNE loc_04_A5B4
	LDA Objects_Var2,X
	AND #$01
	TAY
	LDA Objects_YVel,X
	CLC
	ADC Obj_88_Data1,Y
	STA Objects_YVel,X
	CMP Obj_88_Data2,Y
	BNE loc_04_A5B4
	INC Objects_Var2,X
loc_04_A5B4:
	JSR Object_PlayerContact
loc_04_A5B7:
	LDA Objects_Var1,X
	LSR A
	LSR A
	LSR A
	AND #$01
	STA Objects_Frame,X
	JSR Objects_SharedSub78
	JMP Object_DrawOffsetB
Obj_87_Init:
	LDA Random_Bytes+1,X
	STA Objects_Var7,X
	LDA #$90
	STA Objects_Var4,X
Obj_88_Init:
	RTS
Obj_87_Data1:
	.byte $40, $00
Obj_87_Main:
	JSR Object_DeleteIfOffscreen
	JSR Object_PlayerDistX
	LDA Obj_87_Data1,Y
	STA Objects_SpriteAttr,X
	INC Objects_Var4,X
	LDA Objects_Var4,X
	CMP #$A0
	BNE loc_04_A600
	LDA #$00
	STA Objects_Var4,X
	LDA #$50
	LDY Random_Bytes+1,X
	BPL loc_04_A5F9
	LDA #$30
loc_04_A5F9:
	STA Objects_Timer,X
	LDA #$00
	STA Objects_XVel,X
loc_04_A600:
	LDY #$00
	LDA Objects_Var3,X
	AND #$08
	BEQ loc_04_A60A
	INY
loc_04_A60A:
	LDA Objects_Timer,X
	BEQ loc_04_A624
	CMP #$20
	BNE loc_04_A622
	LDA Random_Bytes+1,X
	BMI loc_04_A622
	LDA Objects_Collision,X
	AND #$04
	BEQ loc_04_A622
	LDA #$C8
	STA Objects_YVel,X
loc_04_A622:
	LDY #$02
loc_04_A624:
	TYA
	STA Objects_Frame,X
	LDA Objects_Y,X
	PHA
	CLC
	ADC #$08
	STA Objects_Y,X
	LDA Objects_YHi,X
	PHA
	ADC #$00
	STA Objects_YHi,X
	JSR Object_DrawByFrame
	PLA
	STA Objects_YHi,X
	PLA
	STA Objects_Y,X
	JSR Object_CalcScreenPos
	LDA Objects_Frozen
	BNE loc_04_A673
	JSR Object_PlayerInteract
	LDA Objects_Timer,X
	CMP #$40
	BCS loc_04_A65A
	AND #$1F
	CMP #$0F
	BNE loc_04_A65A
	JSR Obj_87_Sub1
loc_04_A65A:
	LDA Objects_Timer,X
	BNE loc_04_A663
	LDA Objects_Var1,X
	BEQ loc_04_A674
loc_04_A663:
	JSR Object_MoveXY
	LDA Objects_Collision,X
	AND #$04
	BEQ loc_04_A673
	LDA #$00
	STA Objects_Var1,X
	JSR Object_LandOnFloor
loc_04_A673:
	RTS
loc_04_A674:
	LDA Objects_Var5,X
	BEQ loc_04_A67C
	DEC Objects_Var5,X
loc_04_A67C:
	INC Objects_Var7,X
	LDA Objects_Var7,X
	AND #$1F
	BNE loc_04_A69E
	LDA Random_Bytes+1,X
	AND #$01
	BNE loc_04_A69E
	LDA Objects_Collision,X
	AND #$04
	BEQ loc_04_A69E
	INC Objects_Var1,X
	LDA #$D8
	STA Objects_YVel,X
	LDA #$00
	STA Objects_XVel,X
	RTS
loc_04_A69E:
	LDA Objects_Var2,X
	AND #$03
	JSR JumpTable_Dispatch
Obj_87_Main_Table:
	.word Obj_87_Main_Table_00
	.word loc_04_A6C0
	.word Obj_87_Main_Table_02
	.word loc_04_A6C0
Obj_87_Main_Table_00:
	LDA Objects_Var5,X
	BNE loc_04_A6B9
	INC Objects_Var2,X
	LDA #$10
	STA Objects_Var5,X
loc_04_A6B9:
	LDA #$F8
	STA Objects_XVel,X
	JMP loc_04_A6DF
loc_04_A6C0:
	LDA Objects_Var5,X
	BNE loc_04_A6CC
	INC Objects_Var2,X
	LDA #$20
	STA Objects_Var5,X
loc_04_A6CC:
	JMP loc_04_A6F8
Obj_87_Main_Table_02:
	LDA Objects_Var5,X
	BNE loc_04_A6DB
	INC Objects_Var2,X
	LDA #$10
	STA Objects_Var5,X
loc_04_A6DB:
	LDA #$08
	STA Objects_XVel,X
loc_04_A6DF:
	LDA Objects_Var5,X
	AND #$3F
	BNE loc_04_A6F8
	LDA Objects_Var5,X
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
	STA Objects_YVel,X
loc_04_A6F8:
	JSR Object_MoveXY
	LDA Objects_Collision,X
	AND #$04
	BEQ loc_04_A707
	INC Objects_Var3,X
	JSR Object_LandOnFloor
loc_04_A707:
	RTS
Obj_87_Data2:
	.byte $20, $E0
Obj_87_Sub1:
	JSR ExtraObj_FindSlot
	LDA Sound_RequestSFX1
	ORA #$20
	STA Sound_RequestSFX1
	LDA Objects_X,X
	CLC
	ADC #$04
	STA ExtraObj_X,Y
	LDA Objects_Y,X
	CLC
	ADC #$03
	STA ExtraObj_Y,Y
	LDA Objects_YHi,X
	ADC #$00
	STA Objects_Var3+5,Y
	LDA #$20
	STA ExtraObj_XVel,Y
	STY Temp_00
	JSR Object_PlayerDistX
	LDA Obj_87_Data2,Y
	LDY Temp_00
	STA ExtraObj_YVel,Y
	LDA #$0C
	STA ExtraObj_ID,Y
	LDA #$00
	STA ExtraObj_Var1,Y
	RTS
Obj_86_Init:
	INC $0470,X
	RTS
Obj_86_Data1:
	.byte $40, $00
Obj_86_Main:
	LDA Objects_State,X
	CMP #$02
	BEQ loc_04_A759
	JMP Obj_86_Sub1
loc_04_A759:
	LDA Objects_Timer2,X
	BEQ loc_04_A776
	LDA Player_InAir
	BNE loc_04_A776
	INC Player_InAir
	LDA #$20
	STA $7C21
	LDA #$F0
	STA Player_YVel
	DEC Player_Y
	LDY Player_Y
	INY
	BNE loc_04_A776
	DEC Player_YHi
loc_04_A776:
	JSR Object_DeleteIfOffscreen
	JSR Object_PlayerDistX
	LDA Obj_86_Data1,Y
	STA Objects_SpriteAttr,X
	TXA
	ASL A
	ASL A
	ASL A
	ADC $055B
	AND #$3F
	ORA Objects_Timer,X
	BNE loc_04_A798
	LDA #$10
	STA Objects_Timer,X
	JSR Objects_SharedSub76
loc_04_A798:
	LDY #$00
	LDA Objects_Var3,X
	AND #$10
	BEQ loc_04_A7A2
	INY
loc_04_A7A2:
	LDA Objects_Timer,X
	BEQ loc_04_A7A9
	INY
	INY
loc_04_A7A9:
	TYA
	STA Objects_Frame,X
	JSR Obj_86_Sub1
	LDA Objects_Frozen
	BNE loc_04_A805
	LDA Objects_Var1,X
	BEQ loc_04_A806
	JSR Object_MoveX
	JSR Object_MoveY
	JSR Object_DetectCollisions
	JSR Object_PlayerInteract
	LDA Objects_YVel,X
	BMI loc_04_A7CE
	CMP #$70
	BCS loc_04_A7E2
	BCC loc_04_A7D3
loc_04_A7CE:
	EOR #$FF
	CLC
	ADC #$01
loc_04_A7D3:
	LSR A
	LSR A
	LDY Objects_YVel,X
	BPL loc_04_A7DB
	LSR A
	LSR A
loc_04_A7DB:
	CLC
	ADC #$01
	ADC Objects_YVel,X
	STA Objects_YVel,X
loc_04_A7E2:
	LDA Objects_Collision,X
	AND #$04
	BEQ loc_04_A805
	LDA #$00
	STA Objects_Var1,X
	LDA #$0C
	STA $7C20
	LDA Sound_RequestSFX
	ORA #$08
	STA Sound_RequestSFX
	JSR Object_LandOnFloor
	LDA Player_InAir
	BNE loc_04_A805
	LDA #$40
	STA Objects_Timer2,X
loc_04_A805:
	RTS
loc_04_A806:
	LDA Objects_Var5,X
	BEQ loc_04_A80E
	DEC Objects_Var5,X
loc_04_A80E:
	TXA
	ASL A
	ASL A
	ASL A
	ASL A
	ADC $055B
	AND #$7F
	BNE loc_04_A82C
	LDA Random_Bytes+1,X
	AND #$03
	BEQ loc_04_A82C
	INC Objects_Var1,X
	LDA #$A8
	STA Objects_YVel,X
	LDA #$00
	STA Objects_XVel,X
	RTS
loc_04_A82C:
	LDA Objects_Var2,X
	AND #$03
	JSR JumpTable_Dispatch
Obj_86_Main_Table:
	.word Obj_86_Main_Table_00
	.word loc_04_A84E
	.word Obj_86_Main_Table_02
	.word loc_04_A84E
Obj_86_Main_Table_00:
	LDA Objects_Var5,X
	BNE loc_04_A847
	INC Objects_Var2,X
	LDA #$20
	STA Objects_Var5,X
loc_04_A847:
	LDA #$FC
	STA Objects_XVel,X
	JMP loc_04_A870
loc_04_A84E:
	LDA Objects_Var5,X
	BNE loc_04_A85A
	INC Objects_Var2,X
	LDA #$40
	STA Objects_Var5,X
loc_04_A85A:
	JSR Object_DetectCollisions
	JMP Object_PlayerInteract
Obj_86_Main_Table_02:
	LDA Objects_Var5,X
	BNE loc_04_A86C
	INC Objects_Var2,X
	LDA #$20
	STA Objects_Var5,X
loc_04_A86C:
	LDA #$04
	STA Objects_XVel,X
loc_04_A870:
	JSR Object_MoveXY
	JSR Object_PlayerInteract
	LDA Objects_Collision,X
	AND #$04
	BEQ loc_04_A882
	INC Objects_Var3,X
	JSR Object_LandOnFloor
loc_04_A882:
	RTS
Objects_SharedData78:
	.byte $20, $80
Objects_SharedData79:
	.byte $10, $00
Obj_86_Sub1:
	LDA Objects_X,X
	PHA
	LDA Objects_XHi,X
	PHA
	LDA Objects_OffscreenH,X
	STA Object_LastCollision
	LDA Objects_SpriteAttr,X
	AND #$40
	BEQ loc_04_A8AA
	ASL Objects_OffscreenH,X
	LDA Objects_X,X
	CLC
	ADC #$08
	STA Objects_X,X
	LDA Objects_XHi,X
	ADC #$00
	STA Objects_XHi,X
loc_04_A8AA:
	JSR Object_DrawByFrame
	PLA
	STA Objects_XHi,X
	PLA
	STA Objects_X,X
	JSR Object_CalcScreenPos
	LDY #$00
	LDA Objects_SpriteAttr,X
	AND #$40
	BEQ loc_04_A8C0
	INY
loc_04_A8C0:
	LDA Object_LastCollision
	AND Objects_SharedData78,Y
	BNE loc_04_A92A
	LDA Objects_ScreenX,X
	CLC
	ADC Objects_SharedData79,Y
	STA Temp_01
	LDY Objects_SpriteOffset,X
	LDA Temp_01
	STA Sprite_RAM+19,Y
	STA Sprite_RAM+23,Y
	LDA Objects_OffscreenV,X
	STA Temp_00
	LDA Objects_ScreenY,X
	LSR Temp_00
	BCS loc_04_A8E9
	STA Sprite_RAM+16,Y
loc_04_A8E9:
	LSR Temp_00
	BCS loc_04_A8F3
	CLC
	ADC #$10
	STA Sprite_RAM+20,Y
loc_04_A8F3:
	LDA Sprite_RAM+2,Y
	STA Sprite_RAM+18,Y
	STA Sprite_RAM+22,Y
	LDA #$00
	CMP Objects_Timer,X
	LDA #$9F
	BCS loc_04_A907
	LDA #$95
loc_04_A907:
	STA Sprite_RAM+17,Y
	LDA Objects_Frame,X
	LSR A
	LDA #$9B
	BCS loc_04_A914
	LDA #$AD
loc_04_A914:
	STA Sprite_RAM+21,Y
	LDA Objects_SpriteAttr,X
	BPL loc_04_A92A
	LDA Sprite_RAM+16,Y
	PHA
	LDA Sprite_RAM+20,Y
	STA Sprite_RAM+16,Y
	PLA
	STA Sprite_RAM+20,Y
loc_04_A92A:
	RTS
Obj_84_Data1:
	.byte $40, $00
Obj_84_Main:
	LDA Objects_Frozen
	BNE loc_04_A988
	JSR Object_DeleteIfOffscreen
	LDA Frame_Counter
	LSR A
	LSR A
	LSR A
	AND #$01
	STA Objects_Frame,X
	LDA $0694,X
	BEQ loc_04_A952
	LDA Objects_XVel,X
	PHA
	ASL A
	ROR Objects_XVel,X
	JSR Object_MoveXY
	PLA
	STA Objects_XVel,X
	JMP loc_04_A965
loc_04_A952:
	LDA Objects_YVel,X
	CMP #$30
	BPL loc_04_A95C
	INC Objects_YVel,X
	INC Objects_YVel,X
loc_04_A95C:
	JSR Object_MoveY
	JSR Object_MoveX
	JSR Objects_SharedSub4
loc_04_A965:
	JSR Object_PlayerInteract
	LDA Objects_Collision,X
	AND #$04
	BEQ loc_04_A988
	LDA #$71
	STA Objects_ID,X
	JSR Object_PlayerDistX
	LDA Obj_84_Data1,Y
	STA Objects_SpriteAttr,X
	JSR Object_LandOnFloor
	LDA $0694,X
	BNE loc_04_A988
	LDA #$F2
	STA Objects_YVel,X
loc_04_A988:
	LDA Objects_Collision,X
	AND #$03
	BEQ loc_04_A991
	JSR Object_TurnAround
loc_04_A991:
	JSR Object_DrawOffsetA
	LDA Sprite_RAM+6,Y
	ORA #$80
	STA Sprite_RAM+6,Y
	RTS
Obj_83_Init:
	LDA #$01
	STA $7C1C
	LDA Objects_Y,X
	STA $0774,X
	LDA Objects_YHi,X
	STA Objects_Var7+5,X
	RTS
Obj_83_Data1:
	.byte $01, $FF
Obj_83_Data2:
	.byte $20, $E0
Obj_83_Data3:
	.byte $F1, $F2, $F1, $F0
Obj_83_Main:
	LDA Objects_State,X
	CMP #$02
	BEQ loc_04_AA12
	LDA Objects_SpriteAttr,X
	ORA #$80
	STA Objects_SpriteAttr,X
	JSR Objects_SharedSub17
	LDY Objects_SpriteOffset,X
	LDA #$83
	STA Sprite_RAM+10,Y
	LDA #$C3
	STA Sprite_RAM+14,Y
	LDA Objects_Frozen
	BNE loc_04_AA11
	JSR Object_MoveXY
	LDA $0694,X
	BNE loc_04_A9E2
	DEC Objects_YVel,X
loc_04_A9E2:
	LDA Objects_YHi,X
	CMP #$02
	BMI loc_04_AA11
	LDA Scroll_X
	SEC
	SBC #$00
	STA Objects_X,X
	LDA Scroll_XHi
	SBC #$02
	STA Objects_XHi,X
	LDA #$02
	STA Objects_State,X
	LDA $0774,X
	PHA
	STA Objects_Y,X
	LDA Objects_Var7+5,X
	PHA
	STA Objects_YHi,X
	JSR Object_ClearVars
	PLA
	STA Objects_Var7+5,X
	PLA
	STA $0774,X
loc_04_AA11:
	RTS
loc_04_AA12:
	LDA Objects_Frozen
	BNE loc_04_AA74
	LDA $7C1C
	BNE loc_04_AA1E
	JSR Object_DeleteIfOffscreen
loc_04_AA1E:
	JSR Object_PlayerContact
	JSR Object_PlayerDistX
	LDA $7C1C
	BNE loc_04_AA2D
	TYA
	EOR #$01
	TAY
loc_04_AA2D:
	STY Objects_Var1,X
	INC Objects_Var3,X
	LDA Objects_Var3,X
	AND #$01
	BNE loc_04_AA46
	LDA Objects_XVel,X
	CMP Obj_83_Data2,Y
	BEQ loc_04_AA46
	CLC
	ADC Obj_83_Data1,Y
	STA Objects_XVel,X
loc_04_AA46:
	LDA #$7F
	AND Objects_Var3,X
	BNE loc_04_AA57
	LDA $7C1C
	BEQ loc_04_AA57
	LDA #$1F
	STA Objects_Timer,X
loc_04_AA57:
	LDY Objects_Timer,X
	DEY
	BNE loc_04_AA60
	JSR Obj_83_Sub1
loc_04_AA60:
	LDA Objects_XVel,X
	PHA
	LDA $077A
	ASL A
	ASL A
	ASL A
	ASL A
	ADC Objects_XVel,X
	STA Objects_XVel,X
	JSR Object_MoveX
	PLA
	STA Objects_XVel,X
loc_04_AA74:
	JSR Object_DrawOffsetA
	LDA #$F6
	STA Temp_00
	LDA Objects_Timer,X
	BEQ loc_04_AA93
	CMP #$10
	BCC loc_04_AAA3
	SBC #$10
	LSR A
	EOR #$07
	CLC
	ADC #$01
	SBC #$10
	STA Temp_00
	JMP loc_04_AAA3
loc_04_AA93:
	LDA Objects_Var3,X
	LSR A
	LSR A
	LSR A
	AND #$03
	TAX
	LDA Obj_83_Data3,X
	LDX Object_Slot
	STA Temp_00
loc_04_AAA3:
	LDA Sprite_RAM,Y
	CMP #$F8
	BEQ loc_04_AAB0
	CLC
	ADC Temp_00
	STA Sprite_RAM+8,Y
loc_04_AAB0:
	LDA Sprite_RAM+4,Y
	CMP #$F8
	BEQ loc_04_AABD
	CLC
	ADC Temp_00
	STA Sprite_RAM+12,Y
loc_04_AABD:
	LDA Sprite_RAM+3,Y
	STA Sprite_RAM+11,Y
	LDA Sprite_RAM+7,Y
	STA Sprite_RAM+15,Y
	LDA #$9D
	STA Sprite_RAM+9,Y
	STA Sprite_RAM+13,Y
	LDA #$03
	STA Sprite_RAM+10,Y
	LDA #$43
	STA Sprite_RAM+14,Y
	RTS
Obj_83_Sub1:
	LDY #$04
loc_04_AADE:
	LDA Objects_State,Y
	BEQ loc_04_AAE7
	DEY
	BPL loc_04_AADE
	RTS
loc_04_AAE7:
	STY Temp_00
	LDX Temp_00
	JSR Object_ClearVars
	LDX Object_Slot
	LDA #$02
	STA Objects_State,Y
	LDA #$01
	STA Objects_SpriteAttr2,Y
	LDA #$00
	CMP $0559
	LDA #$84
	STA Objects_ID,Y
	LDA Objects_Y,X
	SBC #$0C
	STA a:Objects_Y,Y
	LDA Objects_YHi,X
	SBC #$00
	STA a:Objects_YHi,Y
	LDA Objects_X,X
	STA a:Objects_X,Y
	LDA Objects_XHi,X
	STA a:Objects_XHi,Y
	LDA #$D0
	STA a:Objects_YVel,Y
	LDA $077A
	ASL A
	ASL A
	ASL A
	STA Temp_00
	LDA Objects_Var1,X
	LSR A
	LDA #$10
	BCC loc_04_AB32
	LDA #$F0
loc_04_AB32:
	CLC
	ADC Temp_00
	STA a:Objects_XVel,Y
	RTS
Obj_73_Main:
	JSR Object_DeleteIfOffscreen
	LDA Objects_Frozen
	BEQ loc_04_AB43
	JMP Objects_SharedSub77
loc_04_AB43:
	LDY #$08
	LDA Objects_SpriteAttr,X
	BNE loc_04_AB4C
	LDY #$F8
loc_04_AB4C:
	STY Objects_XVel,X
	JSR Object_MoveXY
	DEC Objects_YVel,X
	LDA Frame_Counter
	LSR A
	LSR A
	LSR A
	AND #$01
	STA Objects_Frame,X
	JSR Objects_SharedSub77
	INC Objects_Var1,X
	LDA Objects_Var2,X
	BNE loc_04_AB70
	LDA Objects_YVel,X
	BPL loc_04_AB70
	INC Objects_Var3,X
	INC Objects_Var3,X
loc_04_AB70:
	INC Objects_Var3,X
	LDA Objects_Collision,X
	AND #$08
	BEQ loc_04_AB7D
	LDA #$01
	STA Objects_YVel,X
loc_04_AB7D:
	LDA Objects_Collision,X
	AND #$04
	BEQ loc_04_ABBA
	LDA Objects_Var1,X
	AND #$3F
	BNE loc_04_AB92
	JSR Object_PlayerDistX
	LDA dat_04_AF3E,Y
	STA Objects_SpriteAttr,X
loc_04_AB92:
	JSR Object_LandOnFloor
	LDA Objects_Var2,X
	BNE loc_04_AB9E
	LDA #$00
	STA Objects_Var3,X
loc_04_AB9E:
	LDA Objects_Timer,X
	BNE loc_04_ABBA
	INC Objects_Var2,X
	LDY #$F0
	LDA Objects_Var2,X
	CMP #$04
	BNE loc_04_ABB8
	LDA #$00
	STA Objects_Var2,X
	LDA #$50
	STA Objects_Timer,X
	LDY #$D0
loc_04_ABB8:
	STY Objects_YVel,X
loc_04_ABBA:
	LDA Objects_Collision,X
	AND #$03
	BEQ Object_InteractOrStand
	JSR Object_FlipH
Object_InteractOrStand:
	LDA Objects_ID,X
	CMP #$8A
	BEQ loc_04_ABCE
	CMP #$8B
	BNE loc_04_ABD3
loc_04_ABCE:
	JSR Object_StandOnTest
	BCS loc_04_ABD6
loc_04_ABD3:
	JMP Object_PlayerInteract
loc_04_ABD6:
	INC $053C
	BIT Pad_PressedNow
	BVC loc_04_ABE7
	LDA #$01
	STA $0684
	LDA #$04
	STA Objects_State,X
loc_04_ABE7:
	RTS
Objects_SharedSub77:
	JSR Object_DrawOffsetA
	LDY Objects_SpriteOffset,X
	LDA Sprite_RAM,Y
	CMP #$F8
	BEQ loc_04_ABFB
	SEC
	SBC #$0A
	STA Sprite_RAM+8,Y
loc_04_ABFB:
	LDA Sprite_RAM+4,Y
	CMP #$F8
	BEQ loc_04_AC08
	SEC
	SBC #$0A
	STA Sprite_RAM+12,Y
loc_04_AC08:
	LDA Sprite_RAM+3,Y
	SEC
	SBC #$02
	STA Sprite_RAM+11,Y
	LDA Sprite_RAM+7,Y
	CLC
	ADC #$02
	STA Sprite_RAM+15,Y
	LDA #$42
	STA Sprite_RAM+10,Y
	LDA #$02
	STA Sprite_RAM+14,Y
	LDA Objects_Var3,X
	LDX #$CD
	AND #$08
	BNE loc_04_AC2F
	LDX #$CF
loc_04_AC2F:
	TXA
	STA Sprite_RAM+9,Y
	STA Sprite_RAM+13,Y
	LDX Object_Slot
	RTS
Obj_74_Data1:
	.byte $01, $FF
Obj_74_Data2:
	.byte $14, $EC
Obj_74_Main:
	JSR Object_DeleteIfOffscreen
	LDA Objects_Frozen
	BEQ loc_04_AC47
	JMP Objects_SharedSub77
loc_04_AC47:
	LDY $07A6
	INY
	INY
	LDA Obj_74_Data3,Y
	LDY #$00
	AND Objects_Var1,X
	BEQ loc_04_AC56
	INY
loc_04_AC56:
	TYA
	STA Objects_Frame,X
	JSR Objects_SharedSub77
	JSR Object_InteractOrStand
	LDA Objects_Var2,X
	JSR JumpTable_Dispatch
Obj_74_Main_Table:
	.word Obj_74_Main_Table_00
	.word Obj_74_Main_Table_01
	.word Obj_74_Main_Table_02
Obj_74_Main_Table_00:
	INC Objects_Var1,X
	LDY #$08
	LDA Objects_SpriteAttr,X
	BNE loc_04_AC76
	LDY #$F8
loc_04_AC76:
	STY Objects_XVel,X
	JSR Object_MoveXY
	DEC Objects_YVel,X
	DEC Objects_YVel,X
	LDY #$08
	LDA Objects_Collision,X
	AND #$04
	BEQ loc_04_ACA6
	LDA Objects_Var1,X
	AND #$3F
	BNE loc_04_AC96
	JSR Object_PlayerDistX
	LDA dat_04_AF3E,Y
	STA Objects_SpriteAttr,X
loc_04_AC96:
	JSR Object_LandOnFloor
	LDY #$00
	LDA Objects_Timer,X
	BEQ loc_04_ACAD
	CMP #$20
	BCS loc_04_ACA6
	LDY #$08
loc_04_ACA6:
	TYA
	STA Objects_Var3,X
	JMP loc_04_ACAF
loc_04_ACAD:
	INC Objects_Var2,X
loc_04_ACAF:
	LDA Objects_Collision,X
	AND #$03
	BEQ loc_04_ACB8
	JSR Object_FlipH
loc_04_ACB8:
	RTS
Obj_74_Main_Table_01:
	INC Objects_Var3,X
	INC Objects_Var3,X
	INC Objects_Var3,X
	JSR Object_PlayerDistY
	CPY #$00
	BNE loc_04_ACDB
	LDA Temp_0F
	CMP #$38
	BCC loc_04_ACDB
	INC Objects_YVel,X
	BNE loc_04_ACDF
	INC Objects_Var2,X
	LDA #$80
	STA Objects_Timer,X
	RTS
loc_04_ACDB:
	LDA #$F0
	STA Objects_YVel,X
loc_04_ACDF:
	JSR Object_MoveY
	JMP loc_04_AD10
Obj_74_Main_Table_02:
	LDY Objects_Timer,X
	BNE loc_04_ACF3
	LDA #$00
	STA Objects_Var2,X
	LDA #$80
	STA Objects_Timer,X
loc_04_ACF3:
	INC Objects_Var3,X
	INC Objects_Var3,X
	INC Objects_Var1,X
	LDA Objects_Var1,X
	AND #$1F
	BNE loc_04_AD04
	JSR Obj_74_Sub1
loc_04_AD04:
	LDY #$08
	LDA Objects_Var1,X
	AND #$10
	BEQ loc_04_AD0E
	LDY #$F8
loc_04_AD0E:
	STY Objects_YVel,X
loc_04_AD10:
	LDY #$00
	LDA Objects_SpriteAttr,X
	BNE loc_04_AD18
	INY
loc_04_AD18:
	LDA Objects_XVel,X
	CMP Obj_74_Data2,Y
	BEQ loc_04_AD25
	CLC
	ADC Obj_74_Data1,Y
	STA Objects_XVel,X
loc_04_AD25:
	INC Objects_Var6,X
	LDA Objects_Var6,X
	AND #$3F
	BNE loc_04_AD38
	JSR Object_PlayerDistX
	LDA dat_04_AF3E,Y
	STA Objects_SpriteAttr,X
loc_04_AD38:
	JSR Object_MoveX
	JMP Object_MoveY
Obj_74_Sub1:
	LDY #$05
	JSR ExtraObj_FindSlotBelow
	LDA #$06
	STA ExtraObj_ID,Y
	LDA #$00
	STA ExtraObj_Var1,Y
	LDA Objects_Y,X
	CLC
	ADC #$04
	STA ExtraObj_Y,Y
	LDA Objects_YHi,X
	ADC #$00
	STA Objects_Var3+5,Y
	LDA Objects_X,X
	CLC
	ADC #$04
	STA ExtraObj_X,Y
	LDA #$00
	STA ExtraObj_XVel,Y
	STA ExtraObj_YVel,Y
	RTS
Obj_76_Main:
	JSR Objects_SharedSub13
	LDA Objects_Frozen
	BNE loc_04_AD84
	INC Objects_Var1,X
	JSR Object_MoveX
	JSR Object_MoveY
	JSR Object_DetectCollisions
	INC Objects_YVel,X
	JSR Object_PlayerContact
loc_04_AD84:
	JSR Object_DeleteIfOffscreen
loc_04_AD87:
	LDA Objects_Var1,X
	LSR A
	LSR A
	LSR A
	AND #$01
	LDY Objects_Var5,X
	BEQ loc_04_AD96
	CLC
	ADC #$03
loc_04_AD96:
	STA Objects_Frame,X
	JSR Objects_SharedSub78
	JMP Object_DrawOffsetB
Obj_8F_Main_Data1:
	.byte $01, $FF
Obj_8F_Main_Data2:
	.byte $04, $FC
Obj_77_Main:
	LDA Objects_Var5,X
	BEQ loc_04_ADAF
	LDA #$1A
	STA CHRBank_Regs+4
	BNE Obj_8F_Main
loc_04_ADAF:
	LDA #$4F
	STA CHRBank_Regs+5
Obj_8F_Main:
	LDA Objects_State,X
	CMP #$02
	BEQ loc_04_ADCF
	LDA Objects_Var5,X
	BEQ loc_04_ADC5
	LDA #$05
	STA Objects_Frame,X
loc_04_ADC5:
	LDA Objects_ID,X
	CMP #$8F
	BEQ loc_04_AE2B
	JMP Object_DrawOffsetB
loc_04_ADCF:
	JSR Objects_SharedSub13
	LDA Objects_Frozen
	BNE loc_04_AE1E
	INC Objects_Var1,X
	LDA Frame_Counter
	AND #$07
	BNE loc_04_ADF2
	LDA Objects_Var2,X
	AND #$01
	TAY
	LDA Objects_YVel,X
	CLC
	ADC Obj_8F_Main_Data1,Y
	STA Objects_YVel,X
	CMP Obj_8F_Main_Data2,Y
	BNE loc_04_ADF2
	INC Objects_Var2,X
loc_04_ADF2:
	JSR Object_MoveX
	JSR Object_MoveY
	LDA Objects_Var5,X
	BNE loc_04_AE1B
	LDA Objects_X,X
	CMP $7BF4,X
	BEQ loc_04_AE12
	CMP $7BF9,X
	BEQ loc_04_AE12
	JSR Objects_SharedSub4
	LDA Objects_Collision,X
	AND #$03
	BEQ loc_04_AE1B
loc_04_AE12:
	JSR Object_TurnAround
	JSR Object_MoveX
	JSR Object_MoveX
loc_04_AE1B:
	JSR Object_PlayerContact
loc_04_AE1E:
	JSR Objects_SharedSub14
	LDA Objects_ID,X
	CMP #$8F
	BEQ loc_04_AE2B
	JMP loc_04_AD87
loc_04_AE2B:
	JSR Objects_SharedSub78
	LDA Objects_Frozen
	BNE loc_04_AE3C
	LDA Frame_Counter
	LSR A
	LSR A
	LSR A
	AND #$01
	STA Objects_Frame,X
loc_04_AE3C:
	JSR Object_Draw
	LDA Temp_07
	AND #$20
	BNE loc_04_AE65
	LDA Sprite_RAM,Y
	STA Sprite_RAM+8,Y
	LDA Objects_Frame,X
	ASL A
	ASL A
	CLC
	ADC #$E9
	STA Sprite_RAM+9,Y
	LDA Sprite_RAM+2,Y
	STA Sprite_RAM+10,Y
	LDA Sprite_RAM+3,Y
	CLC
	ADC #$10
	STA Sprite_RAM+11,Y
loc_04_AE65:
	BIT Temp_02
	BVC loc_04_AE7A
	LDA Sprite_RAM+9,Y
	STA Sprite_RAM+1,Y
	LDA Sprite_RAM+5,Y
	STA Sprite_RAM+9,Y
	LDA #$E7
	STA Sprite_RAM+5,Y
loc_04_AE7A:
	RTS
Obj_78_Data1:
	.byte $01, $FF
Obj_78_Data2:
	.byte $18, $E8
Obj_78_Data3:
	.byte $40, $00
Obj_78_Main:
	LDA Objects_Var7,X
	BEQ loc_04_AE8D
	LDA #$4F
	STA CHRBank_Regs+4
	BNE loc_04_AE92
loc_04_AE8D:
	LDA #$4F
	STA CHRBank_Regs+5
loc_04_AE92:
	LDA Objects_Frozen
	BNE loc_04_AEFB
	JSR Object_DeleteIfOffscreen
	JSR Object_PlayerContact
	JSR Object_MoveX
	LDA Objects_ID,X
	CMP #$79
	BNE loc_04_AEFB
	LDA Frame_Counter
	ORA #$F8
	STA $0762,X
	AND #$03
	STA Objects_SpriteAttr2,X
	LDA Objects_Var3,X
	BEQ loc_04_AECC
	JSR Object_PlayerDistX
	STY Temp_00
	LDY #$00
	LDA Objects_XVel,X
	BPL loc_04_AEC3
	INY
loc_04_AEC3:
	CPY Temp_00
	BEQ loc_04_AEFB
	DEC Objects_Var3,X
	BNE loc_04_AEFB
loc_04_AECC:
	LDA Frame_Counter
	AND #$01
	BNE loc_04_AEFB
	LDA Objects_Var2,X
	BMI loc_04_AEFB
	AND #$01
	TAY
	LDA Obj_78_Data3,Y
	STA Objects_SpriteAttr,X
	LDA Objects_XVel,X
	CLC
	ADC Obj_78_Data1,Y
	STA Objects_XVel,X
	CMP #$00
	NOP
	BNE loc_04_AEF2
	PHA
	LDA #$00
	STA Objects_Var1,X
	PLA
loc_04_AEF2:
	CMP Obj_78_Data2,Y
	BNE loc_04_AEFB
	LDA #$FF
	STA Objects_Var2,X
loc_04_AEFB:
	LDA Objects_Var1,X
	BEQ loc_04_AF0C
	DEC Objects_Var1,X
	LDA #$03
	STA Objects_Frame,X
	JSR Object_DrawOffsetA
	JMP loc_04_AF3B
loc_04_AF0C:
	LDA #$00
	STA Objects_Frame,X
	LDA Objects_SpriteOffset,X
	PHA
	CLC
	ADC #$08
	STA Objects_SpriteOffset,X
	JSR Object_DrawOffsetB
	LDA Objects_Var7,X
	BEQ loc_04_AF36
	LDY Objects_SpriteOffset,X
	LDA Sprite_RAM+1,Y
	AND #$BF
	STA Sprite_RAM+1,Y
	LDA Sprite_RAM+5,Y
	AND #$BF
	STA Sprite_RAM+5,Y
loc_04_AF36:
	PLA
	STA Objects_SpriteOffset,X
	RTS
loc_04_AF3B:
	JMP loc_00_D732
dat_04_AF3E:
	.byte $40, $00
Obj_77_Data1:
	.byte $08, $F8, $A9, $10, $95, $D0, $D0, $03
Obj_7A_Init:
	INC $0470,X
; Objects $6C and $72 (the Goomba, seen in World 1-1).
Goomba_Init:
	JSR Object_PlayerDistX
	LDA dat_04_AF3E,Y
	STA Objects_SpriteAttr,X
Obj_76_Init:
	RTS
Obj_77_Init:
	INC $0694,X
	JSR Object_PlayerDistX
	LDA Obj_77_Data1,Y
	STA Objects_XVel,X
	LDA #$00
	STA Objects_Var5,X
	LDA Objects_X,X
	SEC
	SBC #$30
	STA $7BF4,X
	CLC
	ADC #$60
	STA $7BF9,X
	RTS
Obj_6D_Main:
	JSR Object_Check799C
	JSR Object_DeleteIfOffscreen
	LDA Objects_Var1,X
	LSR A
	LSR A
	LSR A
	AND #$01
	STA Objects_Frame,X
	JSR Object_DrawMaybeBehind
	LDA Objects_Frozen
	BNE loc_04_AFC6
	INC Objects_Var1,X
	JSR Object_SkipOddFrame
	LDA #$08
	LDY Objects_SpriteAttr,X
	BNE loc_04_AF99
	LDA #$F8
loc_04_AF99:
	STA Objects_XVel,X
	JSR Object_MoveXY
	LDA Objects_Collision,X
	AND #$03
	BEQ loc_04_AFA7
	JSR Object_FlipH
loc_04_AFA7:
	LDA Objects_Collision,X
	AND #$04
	BNE loc_04_AFBF
	LDA Objects_Var2,X
	BNE loc_04_AFC6
	INC Objects_Var2,X
	JSR Object_TurnAround
	JSR Object_MoveX
	JSR Object_MoveX
	JMP loc_04_AFC3
loc_04_AFBF:
	LDA #$00
	STA Objects_Var2,X
loc_04_AFC3:
	JSR Object_LandOnFloor
loc_04_AFC6:
	JMP Object_InteractOrStand
Objects_SharedData80:
	.byte $01, $FF
Objects_SharedData81:
	.byte $10, $F0
Obj_80_Main:
	JSR Objects_SharedSub15
	JSR Object_DrawLower
	LDA Objects_Frozen
	BNE loc_04_B01F
	LDY #$40
	LDA Objects_XVel,X
	BEQ loc_04_AFE5
	BPL loc_04_AFE1
	LDY #$00
loc_04_AFE1:
	TYA
	STA Objects_SpriteAttr,X
loc_04_AFE5:
	INC Objects_Var1,X
	LDA Objects_Var1,X
	LSR A
	LSR A
	LSR A
	AND #$01
	STA Objects_Frame,X
	JSR Object_MoveX
	JSR Object_MoveY
	LDA Objects_Timer,X
	BNE loc_04_B01F
	INC Objects_Var2,X
	LDA Objects_Var2,X
	AND #$03
	BNE loc_04_B01F
	LDA Objects_Var3,X
	AND #$01
	TAY
	LDA Objects_XVel,X
	CLC
	ADC Objects_SharedData80,Y
	STA Objects_XVel,X
	CMP Objects_SharedData81,Y
	BNE loc_04_B01F
	INC Objects_Var3,X
	LDA #$30
	STA Objects_Timer,X
loc_04_B01F:
	LDY #$02
	LDA Objects_Var1,X
	AND #$20
	BEQ loc_04_B029
	LDY #$FE
loc_04_B029:
	STY Objects_YVel,X
	JMP Object_PlayerContact
Obj_6F_Main:
	JSR Object_DeleteIfOffscreen
	JSR Object_DrawLower
	LDA Objects_Frozen
	BNE loc_04_B06F
	INC Objects_Var1,X
	LDA Objects_Var1,X
	LSR A
	LSR A
	LSR A
	AND #$01
	STA Objects_Frame,X
	JSR Object_MoveY
	LDA Objects_Timer,X
	BNE loc_04_B06F
	INC Objects_Var2,X
	LDA Objects_Var2,X
	AND #$03
	BNE loc_04_B06F
	LDA Objects_Var3,X
	AND #$01
	TAY
	LDA Objects_YVel,X
	CLC
	ADC Objects_SharedData80,Y
	STA Objects_YVel,X
	CMP Objects_SharedData81,Y
	BNE loc_04_B06F
	INC Objects_Var3,X
	LDA #$30
	STA Objects_Timer,X
loc_04_B06F:
	JMP Object_PlayerContact
Obj_74_Data3:
	.byte $04, $08, $08, $08, $10
Goomba_Main_Data1:
	.byte $FF, $C0, $80, $60, $40
Goomba_Main_Data2:
	.byte $F8, $08, $FA, $06, $FB, $05, $F0, $10, $F4, $0C, $F7, $09
; Objects $6C and $72 (the Goomba).
Goomba_Main:
	JSR Object_Check799C
	JSR Object_DeleteIfOffscreen
	LDA Objects_Frozen
	BEQ loc_04_B095
	JMP Object_DrawMaybeBehind
loc_04_B095:
	LDA Objects_SpriteAttr,X
	ASL A
	ASL A
	ROL A
	AND #$01
	TAY
	LDA Objects_Var7,X
	BEQ loc_04_B0BD
	LDA Objects_ID,X
	CMP #$8D
	BEQ loc_04_B0AA
loc_04_B0AA:
	LDA Goomba_Main_Data2,Y
	ASL A
	STA Objects_XVel,X
	LDA Objects_Var1,X
	LSR A
	AND #$01
	ORA #$04
	STA Objects_Frame,X
	JMP loc_04_B0D8
loc_04_B0BD:
	LDA Objects_Var7+5,X
	BPL loc_04_B0CA
	INY
	INY
	CMP #$FE
	BNE loc_04_B0CA
	INY
	INY
loc_04_B0CA:
	LDA Goomba_Main_Data2,Y
	STA Objects_XVel,X
	LDA Objects_Var1,X
	LSR A
	LSR A
	AND #$01
	STA Objects_Frame,X
loc_04_B0D8:
	LDA Objects_Var5,X
	BEQ loc_04_B0EB
	DEC Objects_Var5,X
	JSR Object_MoveX
	INC Objects_Var1,X
	JSR Object_DrawMaybeBehind
	JMP Object_PlayerContact
loc_04_B0EB:
	JSR Object_DrawMaybeBehind
	JSR Object_MoveXY
	LDA $07A6
	STA Objects_Var7+5,X
	JSR Object_SkipOddFrame
	LDY $07A6
	INY
	INY
	LDA Objects_Var4,X
	CLC
	ADC Goomba_Main_Data1,Y
	STA Objects_Var4,X
	BCC loc_04_B10D
	INC Objects_Var1,X
loc_04_B10D:
	LDA Objects_Collision,X
	AND #$04
	BNE loc_04_B132
	LDA Objects_Collision,X
	AND #$08
	BEQ loc_04_B11D
	LDA #$01
	STA Objects_YVel,X
loc_04_B11D:
	LDY Objects_ID,X
	CPY #$6E
	BEQ loc_04_B12D
	CPY #$7E
	BEQ loc_04_B12D
	STA Objects_Var1,X
	JMP loc_04_B14B
loc_04_B12D:
	DEC Objects_YVel,X
	JMP loc_04_B14B
loc_04_B132:
	JSR Object_LandOnFloor
	LDA Objects_ID,X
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
	STA Objects_YVel,X
loc_04_B14B:
	LDA Objects_Collision,X
	AND #$03
	BEQ loc_04_B154
	JSR Object_FlipH
loc_04_B154:
	JMP Object_InteractOrStand
; No caller found.
Unused_Rts_04_B157:
	RTS
Object_SkipOddFrame:
	TXA
	CLC
	ADC Frame_Counter
	LSR A
	BCS loc_04_B160
loc_04_B15F:
	RTS
loc_04_B160:
	LDA Objects_OffscreenV,X
	BNE loc_04_B15F
	LDA Objects_OffscreenH,X
	AND #$C0
	CMP #$C0
	BEQ loc_04_B1E5
	JSR Object_CalcBoxB
	TXA
	BEQ loc_04_B1E5
	DEX
loc_04_B175:
	LDA Objects_State,X
	CMP #$02
	BEQ loc_04_B180
	CMP #$03
	BNE loc_04_B1E0
loc_04_B180:
	JSR Object_IDToIndex
	LDA ObjBox_ByID,Y
	AND #$10
	BEQ loc_04_B1E0
	LDA Objects_Var5,X
	BNE loc_04_B1E0
	LDA Objects_OffscreenV,X
	BNE loc_04_B1E0
	LDA Objects_OffscreenH,X
	AND #$C0
	CMP #$C0
	BEQ loc_04_B1E0
	JSR Object_CalcScreenPos
	JSR Object_CalcBoxA
	JSR Box_Overlap
	BCC loc_04_B1E0
	LDY Object_Slot
	LDA Objects_X,X
	SBC a:Objects_X,Y
	PHA
	LDA Objects_XHi,X
	SBC a:Objects_XHi,Y
	STA Temp_00
	ROL Temp_01
	PLA
	ADC #$80
	LDA Temp_00
	ADC #$00
	BNE loc_04_B1E0
	LSR Temp_01
	LDY #$00
	BCS loc_04_B1CA
	LDY #$40
loc_04_B1CA:
	TYA
	STA Temp_00
	LDY Object_Slot
	STA Objects_SpriteAttr,Y
	LDA Objects_State,X
	CMP #$02
	BNE loc_04_B1E0
	LDA Temp_00
	EOR #$40
	STA Objects_SpriteAttr,X
loc_04_B1E0:
	DEX
	BPL loc_04_B175
	LDX Object_Slot
loc_04_B1E5:
	RTS
Object_DrawLower_Data1:
	.byte $06, $05
Object_DrawLower_Data2:
	.byte $C7
Object_DrawLower_Data3:
	.byte $C9, $C7, $F9, $FB, $F9
; Draws behind the background while Objects_Var5 is set.
Object_DrawMaybeBehind:
	LDA Objects_Var5,X
	BEQ Object_DrawSpecial
	LDA Objects_SpriteAttr,X
	PHA
	ORA #$20
	STA Objects_SpriteAttr,X
	JSR Object_DrawSpecial
	PLA
	STA Objects_SpriteAttr,X
	RTS
Object_DrawSpecial:
	LDA Objects_ID,X
	CMP #$2B
	BEQ loc_04_B1E5
	CMP #$85
	BEQ loc_04_B226
	CMP #$70
	BCC Object_DrawLower
	CMP #$8A
	BEQ loc_04_B226
	CMP #$8B
	BEQ loc_04_B226
	CMP #$8D
	BEQ loc_04_B229
	CMP #$7A
	BCC loc_04_B22C
	JMP ObjGroup4_Jump
loc_04_B226:
	JMP Object_Draw
loc_04_B229:
	JMP Object_DrawOffsetA
loc_04_B22C:
	LDY Object_GroupIndex
	LDA ObjGroup4_Attr3,Y
	AND #$10
	BNE loc_04_B239
	JMP Object_DrawOffsetB
loc_04_B239:
	JMP Object_DrawOffsetA
Object_DrawLower:
	LDA Objects_SpriteOffset,X
	CLC
	ADC #$08
	STA Objects_SpriteOffset,X
	LDY Objects_Frame,X
	LDA Object_DrawLower_Data1,Y
	TAY
	JSR Object_DrawOffsetC
	NOP
	LDA Objects_SpriteAttr,X
	STA Temp_01
	BIT Temp_01
	BVC loc_04_B25D
	INY
	INY
	INY
	INY
loc_04_B25D:
	LDA Objects_Inverted,X
	BEQ loc_04_B26F
	LDA Sprite_RAM,Y
	CMP #$F8
	BEQ loc_04_B294
	CLC
	ADC #$10
	JMP loc_04_B279
loc_04_B26F:
	LDA Sprite_RAM,Y
	CMP #$F8
	BEQ loc_04_B294
	SEC
	SBC #$10
loc_04_B279:
	STA $01F8,Y
	LDA #$C1
	STA $01F9,Y
	LDA Sprite_RAM+3,Y
	STA $01FB,Y
	LDA Sprite_RAM+2,Y
	AND #$FC
	ORA #$03
	STA $01FA,Y
	STA Sprite_RAM+2,Y
loc_04_B294:
	TYA
	EOR #$04
	TAY
	LDA Objects_ID,X
	CMP #$6E
	BCC loc_04_B2E3
	LDA Objects_Inverted,X
	BEQ loc_04_B2B1
	LDA Sprite_RAM,Y
	CMP #$F8
	BEQ loc_04_B2E3
	CLC
	ADC #$08
	JMP loc_04_B2BB
loc_04_B2B1:
	LDA Sprite_RAM,Y
	CMP #$F8
	BEQ loc_04_B2E3
	SEC
	SBC #$08
loc_04_B2BB:
	STA $01F8,Y
	LDA #$CD
	STA Temp_00
	LDA Objects_Var1,X
	ADC #$02
	AND #$04
	BEQ loc_04_B2CE
	LDA #$CF
	STA Temp_00
loc_04_B2CE:
	LDA Temp_00
	STA $01F9,Y
	LDA Sprite_RAM+3,Y
	STA $01FB,Y
	LDA Sprite_RAM+2,Y
	AND #$FC
	ORA #$01
	STA $01FA,Y
loc_04_B2E3:
	LDA Objects_Inverted,X
	BEQ loc_04_B2EE
	LDA #$F0
	STA Temp_00
	BNE loc_04_B2F2
loc_04_B2EE:
	LDA #$10
	STA Temp_00
loc_04_B2F2:
	LDY Objects_SpriteOffset,X
	LDA Sprite_RAM,Y
	CMP #$F8
	BEQ loc_04_B302
	CLC
	ADC Temp_00
	STA Sprite_RAM+8,Y
loc_04_B302:
	LDA Sprite_RAM+4,Y
	CMP #$F8
	BEQ loc_04_B30F
	CLC
	ADC Temp_00
	STA Sprite_RAM+12,Y
loc_04_B30F:
	LDA Sprite_RAM+3,Y
	STA Sprite_RAM+11,Y
	LDA Sprite_RAM+7,Y
	STA Sprite_RAM+15,Y
	LDA Sprite_RAM+2,Y
	AND #$FC
	ORA #$03
	STA Sprite_RAM+10,Y
	STA Sprite_RAM+14,Y
	LDA Objects_Frame,X
	LDX #$00
	LSR A
	BCC loc_04_B333
	INX
	INX
	INX
loc_04_B333:
	LDA Temp_01
	AND #$40
	BEQ loc_04_B33A
	INX
loc_04_B33A:
	LDA Object_DrawLower_Data2,X
	STA Sprite_RAM+9,Y
	LDA Object_DrawLower_Data3,X
	STA Sprite_RAM+13,Y
	LDX Object_Slot
	RTS
loc_04_B349:
	LDA Objects_ID,X
	CMP #$7C
	BNE Object_DrawShifted
	LDA Objects_SpriteAttr,X
	PHA
	AND #$BF
	STA Temp_00
	LDA Objects_Var1,X
	AND #$04
	ASL A
	ASL A
	ASL A
	ASL A
	ORA Temp_00
	STA Objects_SpriteAttr,X
	JSR Object_DrawShifted
	PLA
	STA Objects_SpriteAttr,X
	RTS
Object_DrawShifted:
	LDA Objects_X,X
	PHA
	LDA Objects_XHi,X
	PHA
	LDA Objects_Y,X
	PHA
	CLC
	LDY Objects_SpriteAttr,X
	BMI loc_04_B37E
	ADC #$08
loc_04_B37E:
	STA Objects_Y,X
	LDA Objects_YHi,X
	PHA
	ADC #$00
	STA Objects_YHi,X
	LDA Objects_OffscreenH,X
	STA Object_LastCollision
	LDA Objects_SpriteAttr,X
	AND #$40
	BEQ loc_04_B3A4
	ASL Objects_OffscreenH,X
	LDA Objects_X,X
	CLC
	ADC #$08
	STA Objects_X,X
	LDA Objects_XHi,X
	ADC #$00
	STA Objects_XHi,X
loc_04_B3A4:
	JSR Object_DrawByFrame
	PLA
	STA Objects_YHi,X
	PLA
	STA Objects_Y,X
	PLA
	STA Objects_XHi,X
	PLA
	STA Objects_X,X
	JSR Object_CalcScreenPos
	LDY #$00
	LDA Objects_SpriteAttr,X
	AND #$40
	BEQ loc_04_B3C0
	INY
loc_04_B3C0:
	LDA Object_LastCollision
	AND Objects_SharedData78,Y
	BNE loc_04_B421
	SEC
	LDA Objects_Timer3,X
	BEQ loc_04_B3CF
	LSR A
loc_04_B3CF:
	LDA Objects_ScreenX,X
	SBC #$00
	CLC
	ADC Objects_SharedData79,Y
	STA Temp_01
	LDY Objects_SpriteOffset,X
	LDA Temp_01
	STA Sprite_RAM+19,Y
	STA Sprite_RAM+23,Y
	LDA Objects_OffscreenV,X
	STA Temp_00
	LDA Objects_ScreenY,X
	CLC
	ADC #$08
	LSR Temp_00
	BCS loc_04_B3F5
	STA Sprite_RAM+16,Y
loc_04_B3F5:
	LSR Temp_00
	BCS loc_04_B3FF
	CLC
	ADC #$10
	STA Sprite_RAM+20,Y
loc_04_B3FF:
	LDA Sprite_RAM+2,Y
	STA Sprite_RAM+18,Y
	STA Sprite_RAM+22,Y
	LDA Objects_SpriteAttr,X
	BPL loc_04_B421
	LDA Sprite_RAM+16,Y
	PHA
	LDA Sprite_RAM+20,Y
	SEC
	SBC #$08
	STA Sprite_RAM+16,Y
	PLA
	SEC
	SBC #$08
	STA Sprite_RAM+20,Y
loc_04_B421:
	LDA Objects_ID,X
	CMP #$7C
	BNE loc_04_B42B
	JMP loc_04_B4B0
loc_04_B42B:
	LDA Objects_State,X
	CMP #$02
	BEQ loc_04_B435
	JMP loc_04_B4D5
loc_04_B435:
	LDY #$00
	LDA Objects_SpriteAttr,X
	AND #$40
	BEQ loc_04_B440
	LDY #$04
loc_04_B440:
	STY Temp_03
	TYA
	CLC
	ADC Objects_SpriteOffset,X
	TAY
	LDA Sprite_RAM,Y
	CMP #$F8
	BEQ loc_04_B455
	SEC
	SBC #$08
	STA Sprite_RAM,Y
loc_04_B455:
	LDA Sprite_RAM+8,Y
	CMP #$F8
	BEQ loc_04_B462
	SEC
	SBC #$08
	STA Sprite_RAM+8,Y
loc_04_B462:
	LDA Sprite_RAM+2,Y
	ORA #$03
	STA Sprite_RAM+2,Y
	STA Sprite_RAM+10,Y
	LDA Temp_03
	EOR #$04
	CLC
	ADC Objects_SpriteOffset,X
	TAY
	LDA Sprite_RAM+10,Y
	ORA #$03
	STA Sprite_RAM+10,Y
	LDY Objects_SpriteOffset,X
	LDA #$91
	STA Sprite_RAM+17,Y
	LDA Objects_Frame,X
	LSR A
	LDA #$9F
	BCS loc_04_B490
	LDA #$97
loc_04_B490:
	STA Sprite_RAM+21,Y
	LDA Objects_ID,X
	CMP #$7E
	BCC loc_04_B4A7
	LDA Objects_Frame,X
	LSR A
	LDA #$B9
	BCC loc_04_B4A4
	LDA #$BB
loc_04_B4A4:
	STA Sprite_RAM+17,Y
loc_04_B4A7:
	LDA Sprite_RAM+22,Y
	ORA #$03
	STA Sprite_RAM+22,Y
	RTS
loc_04_B4B0:
	LDA Objects_State,X
	CMP #$07
	BEQ loc_04_B4C2
	LDA #$85
	STA Sprite_RAM+17,Y
	LDA #$8B
	STA Sprite_RAM+21,Y
	RTS
loc_04_B4C2:
	LDA #$71
	STA Sprite_RAM+17,Y
	LDA #$BD
	STA Sprite_RAM+21,Y
	LDA Sprite_RAM+22,Y
	EOR #$40
	STA Sprite_RAM+22,Y
	RTS
loc_04_B4D5:
	LDA #$B1
	STA Sprite_RAM+17,Y
	LDA #$B5
	STA Sprite_RAM+21,Y
	LDA Sprite_RAM+18,Y
	EOR #$40
	STA Sprite_RAM+18,Y
	STA Sprite_RAM+22,Y
	RTS
Obj_7D_Init:
	LDA #$04
	BNE loc_04_B4F1
Obj_7F_Init:
	LDA #$0C
loc_04_B4F1:
	CLC
	ADC Objects_X,X
	STA Objects_X,X
	LDY #$21
	LDA Objects_Y,X
	STA Objects_Var1,X
	TYA
	STA $0774,X
	LDA Objects_YHi,X
	STA Objects_Var4,X
	LDA #$20
	STA Objects_SpriteAttr,X
	INC $0470,X
	RTS
Obj_7D_Data1:
	.byte $30, $30, $30, $30
Obj_7D_Main:
	JSR Object_DeleteIfOffscreen
	LDA Objects_Var2,X
	AND #$03
	BNE loc_04_B523
	LDA #$FF
	STA Objects_OffscreenH,X
	JMP loc_04_B534
loc_04_B523:
	LDA $055B
	LSR A
	LSR A
	LSR A
	AND #$01
	STA Objects_Frame,X
	JSR Obj_7D_Sub1
	JSR Object_PlayerContact
loc_04_B534:
	LDA Objects_Frozen
	BNE loc_04_B594
	INC Objects_Var3,X
	LDA Objects_Var2,X
	AND #$03
	JSR JumpTable_Dispatch
Obj_7D_Main_Table:
	.word Obj_7D_Main_Table_00
	.word Obj_7D_Main_Table_01
	.word Obj_7D_Main_Table_02
	.word Obj_7D_Main_Table_03
Obj_7D_Main_Table_01:
	LDA Objects_Var1,X
	SEC
	SBC $0774,X
	PHA
	LDA Objects_Var4,X
	SBC #$00
	STA Temp_00
	PLA
	CMP Objects_Y,X
	LDA Temp_00
	SBC Objects_YHi,X
	BCS loc_04_B587
	LDA #$F0
	BNE loc_04_B57D
Obj_7D_Main_Table_03:
	LDA Objects_Y,X
	CLC
	ADC #$01
	PHA
	LDA Objects_YHi,X
	ADC #$00
	STA Temp_00
	PLA
	CMP Objects_Var1,X
	LDA Temp_00
	SBC Objects_Var4,X
	BCS loc_04_B587
	LDA #$10
loc_04_B57D:
	STA Objects_YVel,X
	JMP Object_MoveY
Obj_7D_Main_Table_02:
	LDA Objects_Timer,X
	BNE loc_04_B5A6
loc_04_B587:
	INC Objects_Var2,X
	LDA Objects_Var2,X
	AND #$03
	TAY
	LDA Obj_7D_Data1,Y
	STA Objects_Timer,X
loc_04_B594:
	RTS
Obj_7D_Main_Table_00:
	LDA Objects_Timer,X
	BNE loc_04_B5A6
	JSR Object_PlayerDistX
	LDA Temp_0F
	CLC
	ADC #$18
	CMP #$31
	BCS loc_04_B587
loc_04_B5A6:
	RTS
Obj_7D_Sub1:
	LDA Objects_X,X
	PHA
	LDA Objects_XHi,X
	PHA
	LDA Objects_OffscreenH,X
	STA Object_LastCollision
	LDA Objects_SpriteAttr,X
	AND #$40
	BEQ loc_04_B5CA
	ASL Objects_OffscreenH,X
	LDA Objects_X,X
	CLC
	ADC #$08
	STA Objects_X,X
	LDA Objects_XHi,X
	ADC #$00
	STA Objects_XHi,X
loc_04_B5CA:
	JSR Object_DrawByFrame
	PLA
	STA Objects_XHi,X
	PLA
	STA Objects_X,X
	JSR Object_CalcScreenPos
	LDY #$00
	LDA Objects_SpriteAttr,X
	AND #$40
	BEQ loc_04_B5E0
	INY
loc_04_B5E0:
	LDA Object_LastCollision
	AND Objects_SharedData78,Y
	BNE loc_04_B647
	LDA Objects_ScreenX,X
	CLC
	ADC Objects_SharedData79,Y
	STA Temp_01
	LDY Objects_SpriteOffset,X
	LDA Temp_01
	STA Sprite_RAM+19,Y
	STA Sprite_RAM+23,Y
	LDA Objects_OffscreenV,X
	STA Temp_00
	LDA Objects_ScreenY,X
	LSR Temp_00
	BCS loc_04_B609
	STA Sprite_RAM+16,Y
loc_04_B609:
	LSR Temp_00
	BCS loc_04_B613
	CLC
	ADC #$10
	STA Sprite_RAM+20,Y
loc_04_B613:
	LDA Sprite_RAM+2,Y
	EOR #$40
	STA Sprite_RAM+18,Y
	STA Sprite_RAM+22,Y
	LDA Objects_Frame,X
	LSR A
	LDA #$A1
	BCC loc_04_B628
	LDA #$A9
loc_04_B628:
	STA Sprite_RAM+17,Y
	LDA #$A5
	BCC loc_04_B631
	LDA #$AD
loc_04_B631:
	STA Sprite_RAM+21,Y
	LDA Objects_SpriteAttr,X
	BPL loc_04_B647
	LDA Sprite_RAM+16,Y
	PHA
	LDA Sprite_RAM+20,Y
	STA Sprite_RAM+16,Y
	PLA
	STA Sprite_RAM+20,Y
loc_04_B647:
	RTS
; No caller found.
Unused_04_B648:
	STA Temp_01
	TXA
	PHA
	TYA
	PHA
	JSR Object_PlayerDistY
	STY Temp_02
	LDA Temp_0F
	BPL loc_04_B65C
	EOR #$FF
	CLC
	ADC #$01
loc_04_B65C:
	STA Temp_0C
	JSR Object_PlayerDistX
	STY Temp_03
	LDA Temp_0F
	BPL loc_04_B66C
	EOR #$FF
	CLC
	ADC #$01
loc_04_B66C:
	STA Temp_0D
	LDY #$00
	LDA Temp_0D
	CMP Temp_0C
	BCS loc_04_B67F
	INY
	PHA
	LDA Temp_0C
	STA Temp_0D
	PLA
	STA Temp_0C
loc_04_B67F:
	LDA #$00
	STA Temp_0B
	STA Temp_00
	LDX Temp_01
loc_04_B687:
	LDA Temp_0B
	CLC
	ADC Temp_0C
	CMP Temp_0D
	BCC loc_04_B694
	SBC Temp_0D
	INC Temp_00
loc_04_B694:
	STA Temp_0B
	DEX
	BNE loc_04_B687
	TYA
	BEQ loc_04_B6A6
	LDA Temp_00
	PHA
	LDA Temp_01
	STA Temp_00
	PLA
	STA Temp_01
loc_04_B6A6:
	LDA Temp_00
	LDY Temp_02
	BEQ loc_04_B6B3
	EOR #$FF
	CLC
	ADC #$01
	STA Temp_00
loc_04_B6B3:
	LDA Temp_01
	LDY Temp_03
	BEQ loc_04_B6C0
	EOR #$FF
	CLC
	ADC #$01
	STA Temp_01
loc_04_B6C0:
	PLA
	TAY
	PLA
	TAX
	RTS
Object_DrawOffsetA:
	LDY #$00
	LDA #$80
	BNE loc_04_B6CF
Object_DrawOffsetB:
	LDY #$00
Object_DrawOffsetC:
	LDA #$00
loc_04_B6CF:
	STA Temp_08
	LDA Objects_Inverted,X
	BEQ loc_04_B6DB
	TYA
	JSR Math_Negate
	TAY
loc_04_B6DB:
	STY Temp_00
	JSR Object_CalcScreenPos
	LDY Objects_SpriteOffset,X
	LDA Objects_OffscreenV,X
	LSR A
	BCS loc_04_B763
	LDA Objects_OffscreenH,X
	STA Temp_02
	LDA Objects_ScreenY,X
	SEC
	SBC Temp_00
	ASL Temp_02
	BCS loc_04_B6FA
	STA Sprite_RAM,Y
loc_04_B6FA:
	ASL Temp_02
	BCS loc_04_B701
	STA Sprite_RAM+4,Y
loc_04_B701:
	LDA Objects_ScreenX,X
	STA Sprite_RAM+3,Y
	CLC
	ADC #$08
	STA Sprite_RAM+7,Y
	LDA Objects_SpriteAttr,X
	STA Temp_00
	ORA Objects_SpriteAttr2,X
	ASL Temp_08
	BCC loc_04_B71A
	AND #$BF
loc_04_B71A:
	STA Sprite_RAM+2,Y
	BCC loc_04_B721
	ORA #$40
loc_04_B721:
	STA Sprite_RAM+6,Y
	LDA Objects_Frame,X
	LDX Object_GroupIndex
	ASL A
	CLC
	ADC ObjGroup4_Attr5,X
	TAX
	LDA ObjGroup4_Jump,X
	BIT Temp_00
	BVS loc_04_B743
	STA Sprite_RAM+1,Y
	LDA Objects_SharedData75,X
	STA Sprite_RAM+5,Y
	JMP loc_04_B74C
loc_04_B743:
	STA Sprite_RAM+5,Y
	LDA Objects_SharedData75,X
	STA Sprite_RAM+1,Y
loc_04_B74C:
	LDX Object_Slot
	LDA Objects_Inverted,X
	BEQ loc_04_B763
	LDA Sprite_RAM+2,Y
	ORA #$80
	STA Sprite_RAM+2,Y
	LDA Sprite_RAM+6,Y
	ORA #$80
	STA Sprite_RAM+6,Y
loc_04_B763:
	RTS
Obj_89_Init:
	LDA Objects_X,X
	STA $7C03,X
	STA $7BCC,X
	STA $7BD1,X
	STA $7BD6,X
	STA $7BDB,X
	SEC
	SBC #$2C
	STA $7BF4,X
	CLC
	ADC #$58
	STA $7BF9,X
	LDA Objects_Y,X
	STA $7C08,X
	STA $7BE0,X
	STA $7BE5,X
	STA $7BEA,X
	STA $7BEF,X
	SEC
	SBC #$38
	STA $7BFE,X
	LDA Objects_YHi,X
	SBC #$00
	STA Objects_Var4,X
	RTS
; No caller found.
Unused_04_B7A0:
	LDY #$01
loc_04_B7A2:
	LDA $0691,Y
	BEQ loc_04_B7AB
	DEY
	BPL loc_04_B7A2
	RTS
loc_04_B7AB:
	LDA #$00
	STA Objects_ID,X
	LDA #$04
	STA Objects_Var4,X
	LDA #$01
	STA $0691,Y
	JSR Object_CalcScreenPos
	LDA Objects_ScreenY,X
	STA Temp_00
	LDA Objects_ScreenX,X
	STA Temp_01
	TYA
	STA Objects_Var7,X
	LSR A
	ROR A
	LSR A
	LSR A
	TAX
	LDY #$1F
loc_04_B7D0:
	LDA Temp_00
	STA $7B8C,X
	LDA Temp_01
	STA $7B4C,X
	INX
	DEY
	BPL loc_04_B7D0
	LDX Object_Slot
	LDA #$00
	STA Objects_Timer,X
	RTS
Obj_89_Data1:
	.byte $E0, $C0, $D0, $B0
Obj_89_Data2:
	.byte $50, $30, $40, $20
Obj_89_Data3:
	.byte $03, $0D, $08, $0D
Obj_89_Data4:
	.byte $0C, $0A, $0A, $08
Obj_89_Main:
	JSR Obj_89_Sub2
	LDA Objects_Frozen
	BNE loc_04_B86E
	JSR Object_PlayerContact
	JSR Objects_SharedSub14
	JSR Objects_SharedSub78
	INC Objects_Var3,X
	INC Objects_Var2,X
	LDA Objects_Var2,X
	LSR A
	LSR A
	LSR A
	AND #$01
	STA Objects_Frame,X
	LDA Objects_Var1,X
	JSR JumpTable_Dispatch
Obj_89_Main_Table:
	.word Obj_89_Main_Table_00
	.word Obj_89_Main_Table_01
	.word Obj_89_Main_Table_02
Obj_89_Main_Table_00:
	LDA Objects_Timer,X
	BNE loc_04_B86E
	LDA Random_Bytes+1,X
	AND #$03
	JSR Object_PlayerDistX
	LDA Temp_0F
	PHP
	BPL loc_04_B834
	EOR #$FF
loc_04_B834:
	CMP #$40
	BCC loc_04_B840
	LDA Random_Bytes+1,X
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
	STA Objects_Var7+5,X
	TAY
	LDA Obj_89_Data1,Y
	STA Objects_YVel,X
	LDA Obj_89_Data2,Y
	PLP
	BPL loc_04_B85B
	EOR #$FF
	CLC
	ADC #$01
loc_04_B85B:
	STA Objects_XVel,X
	LDA #$28
	STA Objects_Timer,X
	INC Objects_Var1,X
	INC Objects_Var5,X
	LDA Objects_Var5,X
	CMP #$32
	BNE loc_04_B86E
loc_04_B86E:
	RTS
Obj_89_Main_Table_01:
	LDA Objects_Timer,X
	BNE loc_04_B892
	LDA Random_Bytes+1,X
	AND #$3F
	ORA #$20
	STA Objects_Timer,X
	INC Objects_Var1,X
	LDA #$00
	STA Objects_YVel,X
	LDY #$08
	LDA Objects_X,X
	CMP $7C03,X
	BCC loc_04_B88F
	LDY #$F8
loc_04_B88F:
	STY Objects_XVel,X
	RTS
loc_04_B892:
	LDA Objects_X,X
	CMP $7BF4,X
	BCC loc_04_B8AD
	CMP $7BF9,X
	BCS loc_04_B8AD
	LDA Objects_Y,X
	CMP $7BFE,X
	LDA Objects_YHi,X
	SBC Objects_Var4,X
	BCC loc_04_B8AD
	JMP Obj_89_Sub3
loc_04_B8AD:
	INC a:Objects_Var2,X
	INC a:Objects_Var2,X
	LDA #$04
	STA Temp_03
	LDA $7C03,X
	SEC
	SBC Objects_X,X
	JSR Obj_89_Sub1
	CLC
	ADC Objects_X,X
	STA $7BCC,X
	ADC Temp_00
	STA $7BD1,X
	ADC Temp_00
	STA $7BD6,X
	ADC Temp_00
	STA $7BDB,X
	LDA #$05
	STA Temp_03
	LDA $7C08,X
	SEC
	SBC Objects_Y,X
	JSR Obj_89_Sub1
	CLC
	ADC Objects_Y,X
	STA $7BE0,X
	ADC Temp_00
	STA $7BE5,X
	ADC Temp_00
	STA $7BEA,X
	ADC Temp_00
	STA $7BEF,X
	LDA Objects_SpriteOffset,X
	CLC
	ADC #$08
	LDY Objects_YVel,X
	TAX
	CPY #$D0
	BCS loc_04_B907
	INX
	INX
	INX
loc_04_B907:
	LDY #$03
	LDA Frame_Counter
	LSR A
	LSR A
loc_04_B90D:
	BCC loc_04_B912
	INC Sprite_RAM,X
loc_04_B912:
	INX
	INX
	INX
	INX
	DEY
	BPL loc_04_B90D
	LDX Object_Slot
	RTS
Obj_89_Sub1:
	PHP
	BPL loc_04_B924
	EOR #$FF
	CLC
	ADC #$01
loc_04_B924:
	LDY #$FF
loc_04_B926:
	SBC Temp_03
	INY
	BCS loc_04_B926
	TYA
	PLP
	BPL loc_04_B934
	EOR #$FF
	CLC
	ADC #$01
loc_04_B934:
	STA Temp_00
	RTS
Obj_89_Data5:
	.byte $1F, $0F
Obj_89_Data6:
	.byte $10, $20
Obj_89_Main_Table_02:
	JSR Object_PlayerDistX
	LDA Temp_0F
	ADC #$60
	CMP #$C0
	LDY #$00
	BCS loc_04_B95B
	INC Objects_Var2,X
	LDA Objects_Timer,X
	BNE loc_04_B95A
	LDA #$00
	STA Objects_Timer,X
	STA Objects_Var1,X
	STA $0774,X
	RTS
loc_04_B95A:
	INY
loc_04_B95B:
	STY Temp_0F
	JSR Obj_89_Sub3
	INC Objects_YVel,X
	INC Objects_YVel,X
	INC Objects_YVel,X
	LDA $0774,X
	BEQ loc_04_B988
	LDA $7C08,X
	STA Temp_00
	LDY #$03
loc_04_B972:
	LDA $7BE0,X
	CMP Temp_00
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
	LDX Object_Slot
loc_04_B988:
	LDA Objects_Y,X
	CMP $7C08,X
	BCC loc_04_B9FE
	LDA #$01
	STA $0774,X
	LDA Objects_YVel,X
	PHA
	JSR Object_LandOnFloor
	PLA
	CMP #$28
	BCC loc_04_B9A8
	LDA #$E8
	STA Objects_YVel,X
	LDA #$00
	STA Objects_Var3,X
loc_04_B9A8:
	LDA #$03
	LDY Temp_0F
	BEQ loc_04_B9B0
	LDA #$00
loc_04_B9B0:
	STA Objects_Var7+5,X
	LDA Objects_Var3,X
	AND Obj_89_Data5,Y
	BNE loc_04_B9CF
	LDA Obj_89_Data6,Y
	PHA
	LDA $7C03,X
	CMP Objects_X,X
	BCS loc_04_B9CC
	PLA
	EOR #$FF
	ADC #$01
	PHA
loc_04_B9CC:
	PLA
	STA Objects_XVel,X
loc_04_B9CF:
	LDA Random_Bytes+1,X
	AND #$D5
	BNE loc_04_B9DA
	LDA #$00
	STA Objects_XVel,X
loc_04_B9DA:
	LDA Objects_X,X
	LDY Objects_SpriteAttr,X
	BNE loc_04_B9E8
	CMP $7BF4,X
	BCC loc_04_B9ED
	BCS loc_04_B9FE
loc_04_B9E8:
	CMP $7BF9,X
	BCC loc_04_B9FE
loc_04_B9ED:
	LDY Temp_0F
	LDA Obj_89_Data6,Y
	BCC loc_04_B9F9
	EOR #$FF
	CLC
	ADC #$01
loc_04_B9F9:
	STA Objects_XVel,X
	JSR Obj_89_Sub3
loc_04_B9FE:
	RTS
Obj_89_Sub2:
	JSR Object_DrawOffsetB
	CLC
	TYA
	ADC #$14
	STA Temp_0D
	LDA #$03
	STA Temp_0F
loc_04_BA0C:
	LDA Temp_0F
	ASL A
	ASL A
	ADC Temp_0F
	ADC Object_Slot
	TAY
	LDA $7BE0,Y
	SEC
	SBC Camera_Y
	CLC
	ADC #$04
	STA Temp_00
	LDA $7BCC,Y
	SEC
	SBC Scroll_X
	CLC
	ADC #$04
	STA Temp_01
	JSR Obj_89_Sub4
	BCS loc_04_BA5A
	LDA Temp_0D
	TAY
	SEC
	SBC #$04
	STA Temp_0D
	LDA Temp_00
	STA Sprite_RAM,Y
	LDA Temp_01
	STA Sprite_RAM+3,Y
	LDA #$9B
	STA Sprite_RAM+1,Y
	LDA Objects_Var5,X
	CMP #$2F
	LDA #$03
	BCC loc_04_BA57
	LDA $055B
	LSR A
	AND #$03
loc_04_BA57:
	STA Sprite_RAM+2,Y
loc_04_BA5A:
	DEC Temp_0F
	BPL loc_04_BA0C
	LDX Object_Slot
	RTS
Obj_89_Sub3:
	JSR Object_MoveY
	STA Temp_00
	JSR Object_MoveX
	STA Temp_01
	LDY Objects_Var7+5,X
	LDA Objects_XVel,X
	BMI loc_04_BAC8
	LDA $7BCC,X
	CLC
	ADC Obj_89_Data4,Y
	CMP Objects_X,X
	BCS loc_04_BAC5
	LDA $7BCC,X
	CLC
	ADC Temp_01
	STA $7BCC,X
	LDA $7BD1,X
	CLC
	ADC Obj_89_Data4,Y
	CMP $7BCC,X
	BCS loc_04_BAC5
	LDA $7BD1,X
	CLC
	ADC Temp_01
	STA $7BD1,X
	LDA $7BD6,X
	CLC
	ADC Obj_89_Data4,Y
	CMP $7BD1,X
	BCS loc_04_BAC5
	LDA $7BD6,X
	CLC
	ADC Temp_01
	STA $7BD6,X
	LDA $7BDB,X
	CLC
	ADC Obj_89_Data4,Y
	CMP $7BD6,X
	BCS loc_04_BAC5
	LDA $7BDB,X
	CLC
	ADC Temp_01
	STA $7BDB,X
loc_04_BAC5:
	JMP loc_04_BB1B
loc_04_BAC8:
	LDA $7BCC,X
	SEC
	SBC Obj_89_Data4,Y
	CMP Objects_X,X
	BCC loc_04_BB1B
	LDA $7BCC,X
	CLC
	ADC Temp_01
	STA $7BCC,X
	LDA $7BD1,X
	SEC
	SBC Obj_89_Data4,Y
	CMP $7BCC,X
	BCC loc_04_BB1B
	LDA $7BD1,X
	CLC
	ADC Temp_01
	STA $7BD1,X
	LDA $7BD6,X
	SEC
	SBC Obj_89_Data4,Y
	CMP $7BD1,X
	BCC loc_04_BB1B
	LDA $7BD6,X
	CLC
	ADC Temp_01
	STA $7BD6,X
	LDA $7BDB,X
	SEC
	SBC Obj_89_Data4,Y
	CMP $7BD6,X
	BCC loc_04_BB1B
	LDA $7BDB,X
	CLC
	ADC Temp_01
	STA $7BDB,X
loc_04_BB1B:
	LDA Objects_YVel,X
	BMI loc_04_BB73
	LDA $7BE0,X
	CLC
	ADC Obj_89_Data3,Y
	CMP Objects_Y,X
	BCS loc_04_BB72
	LDA $7BE0,X
	CLC
	ADC Temp_00
	STA $7BE0,X
	LDA $7BE5,X
	CLC
	ADC Obj_89_Data3,Y
	CMP $7BE0,X
	BCS loc_04_BB72
	LDA $7BE5,X
	CLC
	ADC Temp_00
	STA $7BE5,X
	LDA $7BEA,X
	CLC
	ADC Obj_89_Data3,Y
	CMP $7BE5,X
	BCS loc_04_BB72
	LDA $7BEA,X
	CLC
	ADC Temp_00
	STA $7BEA,X
	LDA $7BEF,X
	CLC
	ADC Obj_89_Data3,Y
	CMP $7BEA,X
	BCS loc_04_BB72
	LDA $7BEF,X
	CLC
	ADC Temp_00
	STA $7BEF,X
loc_04_BB72:
	RTS
loc_04_BB73:
	LDA $7BE0,X
	SEC
	SBC Obj_89_Data3,Y
	CMP Objects_Y,X
	BCC loc_04_BBC6
	LDA $7BE0,X
	CLC
	ADC Temp_00
	STA $7BE0,X
	LDA $7BE5,X
	SEC
	SBC Obj_89_Data3,Y
	CMP $7BE0,X
	BCC loc_04_BBC6
	LDA $7BE5,X
	CLC
	ADC Temp_00
	STA $7BE5,X
	LDA $7BEA,X
	SEC
	SBC Obj_89_Data3,Y
	CMP $7BE5,X
	BCC loc_04_BBC6
	LDA $7BEA,X
	CLC
	ADC Temp_00
	STA $7BEA,X
	LDA $7BEF,X
	SEC
	SBC Obj_89_Data3,Y
	CMP $7BEA,X
	BCC loc_04_BBC6
	LDA $7BEF,X
	CLC
	ADC Temp_00
	STA $7BEF,X
loc_04_BBC6:
	RTS
Objects_SharedSub78:
	LDA Objects_SpriteAttr,X
	AND #$BF
	LDY Objects_XVel,X
	BEQ loc_04_BBD7
	BMI loc_04_BBD4
	ORA #$40
loc_04_BBD4:
	STA Objects_SpriteAttr,X
loc_04_BBD7:
	RTS
Obj_89_Sub4:
	LDA Objects_OffscreenV,X
	BNE loc_04_BBF8
	LDA Objects_ScreenY,X
	CMP #$C8
	BCS loc_04_BBF8
	LDY #$40
	LDA Objects_ScreenX,X
	BMI loc_04_BBEB
	LDY #$C0
loc_04_BBEB:
	CPY Temp_01
	EOR Objects_OffscreenH,X
	BMI loc_04_BBF6
	BCC loc_04_BBF8
	BCS loc_04_BBFA
loc_04_BBF6:
	BCC loc_04_BBFA
loc_04_BBF8:
	SEC
	RTS
loc_04_BBFA:
	CLC
	RTS
Obj_8A_Init:
	JSR Obj_8C_Init
	JMP Goomba_Init
Obj_8A_Main:
	LDA Objects_State,X
	CMP #$02
	BNE loc_04_BC16
	LDA Objects_ID,X
	SEC
	SBC #$8A
	JSR JumpTable_Dispatch
Obj_8A_Main_Table:
	.word Goomba_Main
	.word Obj_6D_Main
loc_04_BC16:
	LDA a:$00EF
	STA Objects_SpriteAttr,X
	LDA Frame_Counter
	AND #$01
	BNE loc_04_BC2A
	LDA Objects_Frame,X
	EOR #$01
	STA Objects_Frame,X
loc_04_BC2A:
	JMP Object_DrawOffsetB
Object_StandOnTest:
	JSR Object_HitTestPlayer1
	BCC loc_04_BC44
	LDA Player_ScreenY
	CLC
	ADC #$18
	CMP Objects_ScreenY,X
	BCS loc_04_BC44
	LDA Player_YVel
	BMI loc_04_BC42
	JSR Player_StandOnObject
loc_04_BC42:
	SEC
	RTS
loc_04_BC44:
	CLC
	RTS
; Puts the player on top of the object (landed).
Player_StandOnObject:
	LDA Objects_Y,X
	SEC
	SBC #$1C
	STA Player_Y
	LDA Objects_YHi,X
	SBC #$00
	STA Player_YHi
	LDY #$00
	STY Player_InAir
	LDA Player_ScreenX
	CMP #$10
	BCC loc_04_BC6D
	LDA $0746
	BPL loc_04_BC63
	DEY
loc_04_BC63:
	CLC
	ADC Player_X
	STA Player_X
	TYA
	ADC Player_XHi
	STA Player_XHi
loc_04_BC6D:
	RTS
Obj_8C_Init:
	LDA #$86
	STA CHRBank_Regs+4
	RTS
Obj_8C_Main:
	JSR Object_DeleteIfOffscreen
	JSR Object_MoveXY
	JSR Object_PlayerDistX
	LDA Objects_SharedData76,Y
	STA Objects_SpriteAttr,X
	LDA Objects_Collision,X
	AND #$04
	BEQ loc_04_BC8C
	JSR Object_LandOnFloor
loc_04_BC8C:
	LDA Objects_Collision,X
	AND #$08
	BEQ loc_04_BC96
	LDA #$00
	STA Objects_YVel,X
loc_04_BC96:
	JSR Obj_8C_Sub1
	JSR Object_Draw
	JMP Object_PlayerInteract
Obj_8C_Sub1:
	LDA Objects_Var2,X
	JSR JumpTable_Dispatch
Obj_8C_Sub1_Table:
	.word Obj_8C_Sub1_Table_00
	.word loc_04_BCC5
	.word loc_04_BCC5
Obj_8C_Sub1_Table_00:
	INC Objects_Var1,X
	LDA Objects_Var1,X
	AND #$08
	LSR A
	LSR A
	LSR A
	STA Objects_Frame,X
	LDA Objects_Var1,X
	CMP #$30
	BCC loc_04_BCC2
	INC Objects_Var2,X
	LDA #$00
	STA Objects_Var1,X
loc_04_BCC2:
	RTS
	.byte $E0, $C0
loc_04_BCC5:
	LDA Objects_Collision,X
	AND #$04
	BEQ loc_04_BCED
	LDA #$00
	STA Objects_Frame,X
	INC Objects_Var1,X
	LDA Objects_Var1,X
	CMP #$20
	BCC loc_04_BCED
	LDA Objects_Var2,X
	TAY
	LDA loc_04_BCC2,Y
	STA Objects_YVel,X
	INC Objects_Frame,X
	LDA #$00
	STA Objects_Var1,X
	CPY #$01
	BNE loc_04_BCED
	INC Objects_Var2,X
loc_04_BCED:
	RTS
Object_Check799C:
	LDA a:Objects_Collision,X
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
	ADC Objects_Y,X
	STA Objects_Y,X
	TYA
	ADC Objects_YHi,X
	STA Objects_YHi,X
loc_04_BD0E:
	RTS
Obj_8E_Main:
	JSR Obj_8E_Sub2
	LDA Objects_Frozen
	BNE loc_04_BD0E
	LDA Frame_Counter
	AND #$08
	LSR A
	LSR A
	LSR A
	STA Objects_Frame,X
	LDA Objects_Var2,X
	JSR JumpTable_Dispatch
Obj_8E_Main_Table:
	.word Obj_8E_Main_Table_00
	.word Obj_8E_Main_Table_01
	.word Obj_8E_Main_Table_02
	.word Object_Delete
Obj_8E_Main_Table_00:
	JSR Obj_8E_Sub1
	JSR Object_MoveXY
	LDA a:Objects_Collision,X
	AND #$04
	BEQ loc_04_BD44
	JSR Object_LandOnFloor
	INC Objects_Var2,X
	LDA #$02
	STA Sound_RequestSFX3
loc_04_BD44:
	RTS
Obj_8E_Main_Table_01:
	JSR Obj_8E_Sub1
	LDA Objects_Timer,X
	BNE loc_04_BD5F
	INC Objects_Var5,X
	LDA #$0A
	STA Objects_Timer,X
	LDA Objects_Var5,X
	CMP #$02
	BNE loc_04_BD5F
	INC a:Objects_Var2,X
loc_04_BD5F:
	RTS
Obj_8E_Main_Table_02:
	JSR Obj_8E_Sub1
	LDA Objects_Timer,X
	BNE loc_04_BD5F
	DEC Objects_Var5,X
	LDA #$0A
	STA Objects_Timer,X
	LDA Objects_Var5,X
	BPL loc_04_BD5F
	INC Objects_Var5,X
	INC a:Objects_Var2,X
	RTS
Obj_8E_Sub1:
	LDA Objects_Var5,X
	STA Temp_09
loc_04_BD81:
	JSR Object_PlayerContact
	LDA Objects_ScreenY,X
	SEC
	SBC #$10
	STA Objects_ScreenY,X
	DEC Temp_09
	BPL loc_04_BD81
	RTS
Obj_8E_Sub2:
	JSR Object_Draw
	LDA Objects_Var5,X
	BEQ loc_04_BDB3
	STA Temp_09
loc_04_BD9A:
	LDA Objects_ScreenY,X
	SEC
	SBC #$10
	STA Objects_ScreenY,X
	STA Temp_00
	TYA
	CLC
	ADC #$08
	TAY
	LDX Temp_05
	JSR Object_DrawSpritePair
	LDX Object_Slot
	DEC Temp_09
	BNE loc_04_BD9A
loc_04_BDB3:
	LDX Object_Slot
	RTS
Obj_8D_Main:
	LDA Objects_State,X
	CMP #$02
	BEQ loc_04_BDE2
	LDA Objects_Var7,X
	BNE loc_04_BDE5
	LDA Objects_SpriteAttr,X
	AND #$7F
	STA Objects_SpriteAttr,X
	JSR Object_MoveXY
	LDA a:Objects_Collision,X
	AND #$04
	BEQ loc_04_BDF0
	JSR Object_LandOnFloor
	JSR Goomba_Init
	INC Objects_Var7,X
	LDA #$02
	STA Objects_State,X
loc_04_BDE2:
	JMP Goomba_Main
loc_04_BDE5:
	LDA Objects_SpriteAttr,X
	ORA #$80
	STA Objects_SpriteAttr,X
	JSR Object_MoveXY
loc_04_BDF0:
	JMP Object_DrawOffsetA
Obj_85_Init:
	LDA #$F8
	STA CHRBank_Regs+4
	RTS
Obj_85_Main:
	LDA Objects_Timer4,X
	BNE loc_04_BE06
	JSR Obj_85_Sub1
	LDA #$80
	STA Objects_Timer4,X
loc_04_BE06:
	JMP Obj_6D_Main
Obj_85_Data1:
	.byte $E0, $20
Obj_85_Sub1:
	LDA Objects_SpriteAttr,X
	ASL A
	ROL A
	ROL A
	AND #$01
	TAY
	LDA Obj_85_Data1,Y
	STA Temp_00
	JSR ExtraObj_FindSlot
	LDA Objects_Y,X
	STA ExtraObj_Y,Y
	LDA Objects_YHi,X
	STA Objects_Var3+5,Y
	LDA Objects_X,X
	CLC
	ADC #$04
	STA ExtraObj_X,Y
	LDA #$05
	STA ExtraObj_ID,Y
	LDA Temp_00
	STA ExtraObj_YVel,Y
	LDA #$00
	STA ExtraObj_XVel,Y
	RTS
	.res 450, $FF
