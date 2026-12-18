.thumb
D_097F0D94:
    .word table_17D738C + 0xC
D_097F0D98:
    .word F_080BBDD8+1, FormatTextProcessor+1, F_080BCB84+1, F_080BCCB4+1
    .word F_080BCE78+1, F_080BCF3C+1, F_080BD0E4+1, F_080BD19C+1
    .word F_080BD20C+1, F_080BD358+1
    .word 0x00000000   @ end of table
thresholds_17F0DC4:   @ _F_080BD89C compares a value against entry n (meaning not traced)
    .hword 112, 450, 1800, 16200
