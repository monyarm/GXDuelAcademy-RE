.file "_F_080E8B30.S"
.thumb
.balign 4
F_080E8B30:
    push	{r4, r5, lr}
    sub	sp, #4
    ldr	r0, .L_data_1
    ldr	r1, .L_data_2
    ldr	r2, .L_data_3
    bl	LoadDataInWordChuncks
    ldr	r0, .L_data_4
    ldr	r1, .L_data_5
    movs	r2, #128
    bl	LoadDataInWordChuncks
    ldr	r0, .L_data_6
    ldr	r1, .L_data_7
    ldr	r5, .L_data_8
    movs	r4, #199
    str	r4, [sp, #0]
    add	r2, r5, #0
    movs	r3, #0
    bl	F_080DC76C
    ldr	r0, .L_data_9
    ldr	r1, .L_data_10
    str	r4, [sp, #0]
    add	r2, r5, #0
    movs	r3, #0
    bl	F_080DC76C
    ldr	r0, .L_data_11
    ldr	r1, .L_data_12
    movs	r2, #150
    lsl	r2, r2, #6
    bl	LoadDataInWordChuncks
    ldr	r0, .L_data_13
    ldr	r1, .L_data_14
    movs	r2, #230
    lsl	r2, r2, #1
    str	r2, [sp, #0]
    add	r2, r5, #0
    movs	r3, #0
    bl	F_080DC76C
    add	sp, #4
    pop	{r4, r5}
    pop	{r0}
    bx	r0
    .hword 0x0000
.L_data_1:
    .word 0x06001900
.L_data_2:
    .word bg_title_logo_en
.L_data_3:
    .word 0x000020A0
.L_data_4:
    .word 0x050000C0
.L_data_5:
    .word bg_title_logo_en_pal_0
.L_data_6:
    .word 0x0600D800
.L_data_7:
    .word bg_title_logo_en_map_0
.L_data_8:
    .word CARD_DOKUROYAIBA
.L_data_9:
    .word 0x0600D000
.L_data_10:
    .word bg_title_logo_en_map_1
.L_data_11:
    .word 0x060039A0
.L_data_12:
    .word bg_title_castle
.L_data_13:
    .word 0x0600E800
.L_data_14:
    .word bg_title_castle_map_0
