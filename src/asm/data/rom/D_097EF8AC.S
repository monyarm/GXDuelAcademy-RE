.thumb
D_097EF8AC:
    .word F_080B708C+1, F_080B70B0+1, F_080B70E4+1, F_080B711C+1
    .word F_080B7154+1, F_080B7188+1, F_080B71BC+1, F_080B7228+1
    .word F_080B71F0+1, F_080B7264+1, F_080B7260+1, F_080B729C+1
table_17EF8DC:   @ _F_080B7790's 3-frame sprite animation (frame = u16 at SysState + 0x1FA / 5 % 3),
                 @ 4 OBJ pieces per frame, tiles from 0x3A0 + 3 * frame
    obj_frame 4
    obj_piece 0x00, 0, 0, 0, 0
    obj_piece 0x01, 3, 0, 1, 0
    obj_piece 0x20, 0, 1, 2, 0
    obj_piece 0x21, 3, 1, 0, 1
    obj_frame 4
    obj_piece 0x00, 1, 1, 0, 0
    obj_piece 0x01, 2, 1, 1, 0
    obj_piece 0x40, 1, 8, 0, 0
    obj_piece 0x41, 2, 8, 1, 0
    obj_frame 4
    obj_piece 0x00, 2, 2, 0, 0
    obj_piece 0x02, 9, 2, 0, 0
    obj_piece 0x40, 2, 7, 0, 0
    obj_piece 0x42, 9, 7, 0, 0
deck_screen_records:   @ 72 bytes each: u8 flags, Shift-JIS name (67 bytes, zero-padded), handler (_F_080B7F48, _F_080B7DEC)
    .byte 0x08
    .sjis "チュートリアル"
    .space 52
    .word F_080BB5C8+1
    .byte 0x00
    .sjis "デッキ編集画面"
    .space 52
    .word F_080B0864+1
    .byte 0x00
    .sjis "デッキ入れ替え"
    .space 52
    .word F_080B08FC+1
    .byte 0x00
    .sjis "カード選択画面"
    .space 52
    .word F_080B08B0+1
D_097EFA38:
    .word F_080B7DEC+1, F_080B7F24+1, F_080B7FE8+1, F_080B80F8+1
    .word F_080B811C+1, NULL, F_080B8150+1
