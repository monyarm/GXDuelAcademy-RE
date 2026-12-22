.file "_F_08086374.S"
.thumb
.balign 4
F_08086374:
    push	{r4, r5, r6, lr}
    lsl	r0, r0, #16
    lsr	r0, r0, #16
    lsl	r1, r1, #16
    lsr	r1, r1, #16
    lsl	r2, r2, #16
    lsr	r6, r2, #16
    lsl	r2, r1, #4
    add	r2, #32
    add	r5, r2, #0
    add	r4, r0, r1
    cmp	r4, #0
    ble	.L_loc_2
    add	r0, r2, #0
    sub	r0, #8
    lsl	r0, r0, #16
    movs	r1, #112
    orr	r0, r1
    movs	r1, #128
    lsl	r1, r1, #7
    ldr	r2, .L_data_1
    bl	AddOamEntry
.L_loc_2:
    sub	r0, r6, #1
    cmp	r4, r0
    bge	.L_loc_3
    add	r0, r5, #0
    add	r0, #16
    lsl	r0, r0, #16
    movs	r1, #112
    orr	r0, r1
    movs	r1, #128
    lsl	r1, r1, #7
    ldr	r2, .L_data_2
    bl	AddOamEntry
.L_loc_3:
    pop	{r4, r5, r6}
    pop	{r0}
    bx	r0
    .hword 0x0000
.L_data_1:
    .word CARD_CONTRACT_WITH_THE_ABYSS
.L_data_2:
    .word CARD_CRIMSON_NINJA
