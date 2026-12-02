; RAM variables (written by tools/disasm.py from the "ram" lines of
; info/disasm.cfg; names are added as they are worked out)

Frame_SyncFlag          = $0010
Scroll_XHi              = $0012
Pad_HeldNow             = $0017
Pad_PressedNow          = $0018
Level_LayoutPtr         = $0061
Level_ObjectsPtr        = $0065
FarCall_Target          = $0067
Player_XHi              = $0075
Player_YHi              = $0087
Player_X                = $0090
Player_Y                = $00A2
Title_State             = $00A4
DebugMenu_Cursor        = $00B1
DebugMenu_World         = $00B4
Player_XVel             = $00BD
Player_YVel             = $00CF
Pad_Pressed             = $00F5
Pad_Held                = $00F7
Scroll_Y                = $00FC
Scroll_X                = $00FD
NMI_Mode                = $0100
IRQ_Mode                = $0101
Debug_Unlocked          = $0160
Level_Tileset           = $070A
CHRBank_Regs            = $0719
Page_C000               = $071F
Page_A000               = $0720
MMC3_SelectShadow       = $0721
Player_Current          = $0726
Player_Character        = $0727
World_Current           = $0729
Level_PaletteIndex      = $0738
Sound_DMCRequest        = $07D4
Sound_DMCPlaying        = $07D5
