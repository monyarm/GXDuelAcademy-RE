.file "_F_080BA538.S"
.thumb
.balign 4
F_080BA538:
    push	{r4, lr}
    ldr	r0, .L_data_1
    movs	r1, #128
    lsl	r1, r1, #4
    bl	FastClearMemory
    ldr	r1, .L_data_2
    movs	r2, #193
    lsl	r2, r2, #2
    add	r0, r2, #0
    strh	r0, [r1, #0]
    movs	r2, #128
    lsl	r2, r2, #19
    ldrh	r0, [r2, #0]
    movs	r3, #128
    lsl	r3, r3, #2
    add	r1, r3, #0
    orr	r0, r1
    strh	r0, [r2, #0]
    ldr	r0, .L_data_3
    movs	r1, #0
    strh	r1, [r0, #0]
    add	r0, #2
    strh	r1, [r0, #0]
    movs	r0, #18
    movs	r1, #8
    movs	r2, #1
    movs	r3, #2
    bl	F_080DEF70
    ldr	r2, .L_data_4
    ldr	r0, .L_data_5
    movs	r1, #7
    ldrb	r0, [r0, #0]
    and	r1, r0
    neg	r1, r1
    lsr	r1, r1, #31
    movs	r4, #2
    neg	r4, r4
    add	r0, r4, #0
    ldrb	r3, [r2, #8]
    and	r0, r3
    orr	r0, r1
    movs	r1, #3
    neg	r1, r1
    and	r0, r1
    strb	r0, [r2, #8]
    ldr	r1, .L_data_6
    lsl	r0, r0, #31
    lsr	r0, r0, #31
    lsl	r0, r0, #3
    add	r0, r0, r1
    ldr	r0, [r0, #0]
    str	r0, [r2, #4]
    ldr	r0, .L_data_7
    ldr	r1, .L_data_8
    movs	r2, #32
    bl	LoadDataInWordChuncks
    ldr	r2, .L_data_9
    movs	r0, #65
    neg	r0, r0
    ldrb	r1, [r2, #3]
    and	r0, r1
    movs	r1, #127
    and	r0, r1
    strb	r0, [r2, #3]
    ldrb	r3, [r2, #4]
    and	r4, r3
    strb	r4, [r2, #4]
    movs	r0, #0
    strh	r0, [r2, #6]
    movs	r0, #15
    ldrb	r1, [r2, #10]
    orr	r0, r1
    strb	r0, [r2, #10]
    pop	{r4}
    pop	{r0}
    bx	r0
    .hword 0x0000
.L_data_1:
    .word 0x06001800
.L_data_2:
    .word REG_BG1CNT
.L_data_3:
    .word REG_BG1HOFS
.L_data_4:
    .word TextState
.L_data_5:
    .word SaveData
.L_data_6:
    .word font_desc_glyphs
.L_data_7:
    .word 0x050001E0
.L_data_8:
    .word ui_duel_number_glyphs_pal_token
.L_data_9:
    .word UnkRam_02028250
