.file "_F_080E8C70.S"
.thumb
.balign 4
F_080E8C70:
    push	{r4, lr}
    movs	r0, #192
    lsl	r0, r0, #19
    movs	r1, #192
    lsl	r1, r1, #9
    bl	FastClearMemory
    ldr	r0, .L_data_1
    movs	r1, #186
    lsl	r1, r1, #1
    add	r0, r0, r1
    movs	r4, #0
    ldr	r1, .L_data_2
    strh	r1, [r0, #0]
    bl	F_080DC4A4
    bl	F_080E3ED8
    ldr	r0, .L_data_3
    bl	F_080E3ED8
    ldr	r0, .L_data_4
    bl	F_080E137C
    bl	BgResetOffsets
    bl	FadeScreenToBlack
    movs	r2, #128
    lsl	r2, r2, #19
    strh	r4, [r2, #0]
    ldr	r1, .L_data_5
    movs	r3, #208
    lsl	r3, r3, #5
    add	r0, r3, #0
    strh	r0, [r1, #0]
    add	r1, #2
    ldr	r3, .L_data_6
    add	r0, r3, #0
    strh	r0, [r1, #0]
    add	r1, #2
    ldr	r3, .L_data_7
    add	r0, r3, #0
    strh	r0, [r1, #0]
    add	r1, #2
    ldr	r3, .L_data_8
    add	r0, r3, #0
    strh	r0, [r1, #0]
    strh	r4, [r2, #0]
    movs	r1, #160
    lsl	r1, r1, #19
    movs	r0, #15
    strh	r0, [r1, #0]
    ldr	r1, .L_data_9
    movs	r0, #4
    neg	r0, r0
    ldrb	r2, [r1, #20]
    and	r0, r2
    strb	r0, [r1, #20]
    movs	r0, #1
    pop	{r4}
    pop	{r1}
    bx	r1
    .hword 0x0000
.L_data_1:
    .word SysState
.L_data_2:
    .word CARD_MYSTIC_HORSEMAN
.L_data_3:
    .word UnkRam_0203B120
.L_data_4:
    .word UnkRam_0202B120
.L_data_5:
    .word REG_BG0CNT
.L_data_6:
    .word 0x00001B01
.L_data_7:
    .word 0x00009C02
.L_data_8:
    .word 0x00009E03
.L_data_9:
    .word ScreenWork
