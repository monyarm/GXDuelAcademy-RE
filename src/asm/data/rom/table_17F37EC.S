.thumb
table_17F37EC:   @ _F_080D583C; meaning not traced
    .word 0x00000000
D_097F37F0:
    .word str_the_card_password_is_incorrect_or_cannot, str_you_cannot_acquire_this_card_from_the_pa
    .word str_you_have_already_used_this_password, str_yes, str_no, str_card_details
password_color_ramp:   @ 8 BGR555 colors (_F_080D62F0)
    rgb 24, 22, 1
    rgb 26, 24, 1
    rgb 27, 26, 1
    rgb 29, 28, 1
    rgb 30, 30, 2
    rgb 31, 31, 3
    rgb 31, 31, 7
    rgb 31, 31, 15
D_097F3818:   @ 16 BGR555 colors (yellow ramp)
    rgb 15, 31, 31
    rgb 2, 31, 31
    rgb 10, 31, 31
    rgb 0, 30, 30
    rgb 6, 31, 31
    rgb 0, 26, 26
    rgb 2, 31, 31
    rgb 0, 23, 23
    rgb 0, 30, 30
    rgb 0, 19, 19
    rgb 0, 26, 26
    rgb 0, 15, 15
    rgb 0, 23, 23
    rgb 0, 11, 11
    rgb 0, 19, 19
    rgb 0, 7, 7
D_097F3838:
    .word 0x00400044, 0x00420042, 0x00420000, 0x00000044
D_097F3848:   @ 8 BGR555 colors (red ramp)
    rgb 0, 0, 0
    rgb 6, 0, 0
    rgb 12, 0, 0
    rgb 19, 0, 0
    rgb 25, 0, 0
    rgb 31, 0, 0
    rgb 31, 5, 5
    rgb 31, 10, 10
D_097F3858:
    .word F_080D7DD0+1, F_080D7DF0+1, F_080D7E50+1, F_080D8280+1
    .word F_080D82A4+1, 0x00000000, F_080D83C4+1, 0x00000000
    .word F_080D834C+1
