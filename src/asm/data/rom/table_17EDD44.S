.thumb
table_17EDD44:   @ 2 Shift-JIS codes (_F_080A95EC); meaning not traced
    .sjis_codes "ハは"
table_17EDD48:   @ 6 Shift-JIS codes (_F_080A962C); meaning not traced
    .sjis_codes "タサカたさか"
table_17EDD54:   @ 14 BGR555 colours, a pulse (_F_080AE0C0)
    rgb 17, 7, 0
    rgb 20, 13, 0
    rgb 24, 19, 1
    rgb 28, 25, 1
    rgb 31, 31, 2
    rgb 31, 31, 8
    rgb 31, 31, 14
    rgb 31, 31, 20
    rgb 31, 31, 14
    rgb 31, 31, 8
    rgb 31, 31, 2
    rgb 28, 25, 1
    rgb 24, 19, 1
    rgb 20, 13, 0
table_17EDD70:   @ x of the item pointer sprite per item, mode 0 of _F_080AE5A8 (13 items)
    .hword 0x0020, 0x0048, 0x0058, 0x0048, 0x0030, 0x0028, 0x0038, 0x0030
    .hword 0x0030, 0x0030, 0x0048, 0x0048, 0x0050
table_17EDD8A:   @ the same, mode 1 (21 items)
    .hword 0x0058, 0x0028, 0x0030, 0x0030, 0x0028, 0x0050, 0x0030, 0x0050
    .hword 0x0048, 0x0028, 0x0030, 0x0048, 0x0048, 0x0028, 0x0040, 0x0028
    .hword 0x0050, 0x0040, 0x0058, 0x0060, 0x0038
D_097EDDB4:   @ the same, mode 2 (4 items)
    .hword 0x0020, 0x0048, 0x0040, 0x0050
D_097EDDBC:   @ the same, mode 3 (14 items)
    .hword 0x0038, 0x0030, 0x0038, 0x0038, 0x0040, 0x0028, 0x0040, 0x0028
    .hword 0x0030, 0x0028, 0x0048, 0x0048, 0x0040, 0x0048
D_097EDDD8:
    .word F_080B056C+1, CardSelectionScreenMainLoop+1, F_080B06CC+1, F_080B06F4+1
    .word NULL
D_097EDDEC:
    .word F_080B056C+1, CardSelectionScreenMainLoop+1, F_080B06CC+1, F_080B06F4+1
    .word NULL
D_097EDE00:
    .word F_080B056C+1, CardSelectionScreenMainLoop+1, F_080B06CC+1, F_080B06F4+1
    .word NULL

@ _F_080B0D7C's 3-frame sprite animation (frame = u16 at SysState + 0x1FA / 5 % 3), one
@ frame of 4 OBJ pieces each (obj_frame/obj_piece, gba.inc), tiles from 0x3A0 + 3 * frame
unknown_17EDE10:
    obj_frame 4
    obj_piece 0x00, 0, 0, 0, 1
    obj_piece 0x01, 9, 0, 0, 1
    obj_piece 0x20, 0, 10, 0, 1
    obj_piece 0x21, 9, 10, 0, 1
    obj_frame 4
    obj_piece 0x00, 1, 1, 0, 0
    obj_piece 0x01, 8, 1, 1, 0
    obj_piece 0x20, 1, 9, 2, 0
    obj_piece 0x21, 8, 9, 0, 1
    obj_frame 4
    obj_piece 0x00, 2, 2, 0, 0
    obj_piece 0x01, 7, 2, 1, 0
    obj_piece 0x20, 2, 8, 2, 0
    obj_piece 0x21, 7, 8, 0, 1
