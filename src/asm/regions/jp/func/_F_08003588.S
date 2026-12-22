.file "_F_08003588.S"
.thumb
.balign 4
F_08003588:
    push	{r4, r5, lr}
    add	r5, r0, #0
    ldr	r4, .L_data_1
    ldr	r0, .L_data_2
    movs	r1, #7
    ldrb	r0, [r0, #0]
    and	r1, r0
    neg	r1, r1
    lsr	r1, r1, #31
    movs	r0, #2
    neg	r0, r0
    ldrb	r2, [r4, #8]
    and	r0, r2
    orr	r0, r1
    movs	r1, #2
    orr	r0, r1
    strb	r0, [r4, #8]
    ldr	r2, .L_data_3
    lsl	r1, r0, #30
    lsr	r1, r1, #31
    lsl	r1, r1, #2
    lsl	r0, r0, #31
    lsr	r0, r0, #31
    lsl	r0, r0, #3
    add	r1, r1, r0
    add	r1, r1, r2
    ldr	r0, [r1, #0]
    str	r0, [r4, #4]
    movs	r0, #16
    movs	r1, #62
    movs	r2, #1
    movs	r3, #2
    bl	F_080DEF70
    movs	r0, #2
    movs	r1, #2
    movs	r2, #7
    add	r3, r5, #0
    bl	F_080E03B8
    ldr	r1, .L_data_4
    ldrh	r4, [r4, #14]
    lsl	r0, r4, #22
    lsr	r0, r0, #22
    add	r0, #2
    str	r0, [r1, #32]
    movs	r0, #0
    str	r0, [r1, #28]
    ldr	r0, .L_data_5
    movs	r1, #8
    bl	F_080E0A84
    pop	{r4, r5}
    pop	{r0}
    bx	r0
    .hword 0x0000
.L_data_1:
    .word TextState
.L_data_2:
    .word SaveData
.L_data_3:
    .word font_desc_glyphs
.L_data_4:
    .word UnkRam_0200A240
.L_data_5:
    .word 0x06010040
