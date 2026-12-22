.file "_F_080C6530.S"
.thumb
.balign 4
F_080C6530:
    push	{r4, r5, lr}
    sub	sp, #8
    ldr	r5, .L_data_1
    movs	r0, #2
    ldrb	r1, [r5, #8]
    orr	r0, r1
    strb	r0, [r5, #8]
    add	r1, r5, #0
    add	r1, #44
    movs	r0, #1
    ldrb	r2, [r1, #0]
    orr	r0, r2
    strb	r0, [r1, #0]
    movs	r0, #11
    movs	r1, #13
    movs	r2, #1
    movs	r3, #2
    bl	F_080DEF70
    ldr	r0, .L_data_2
    ldrb	r0, [r0, #1]
    lsl	r0, r0, #29
    lsr	r0, r0, #31
    cmp	r0, #0
    beq	.L_loc_2
    cmp	r0, #1
    bne	.L_loc_3
    ldr	r4, .L_data_3
    movs	r0, #8
    str	r0, [sp, #0]
    movs	r0, #7
    str	r0, [sp, #4]
    movs	r0, #0
    movs	r1, #44
    movs	r2, #2
    add	r3, r4, #0
    bl	F_080C4898
    movs	r0, #3
    neg	r0, r0
    ldrb	r1, [r5, #8]
    and	r0, r1
    strb	r0, [r5, #8]
    ldr	r2, .L_data_4
    add	r4, r4, r2
    movs	r0, #4
    movs	r1, #20
    movs	r2, #8
    add	r3, r4, #0
    bl	F_080E03B8
    b	.L_loc_3
.L_data_1:
    .word TextState
.L_data_2:
    .word PdaScreen
.L_data_3:
    .word ui_link_battle
.L_data_4:
    .word 0x000003B6
.L_loc_2:
    ldr	r4, .L_data_5
    movs	r0, #8
    str	r0, [sp, #0]
    movs	r0, #7
    str	r0, [sp, #4]
    movs	r0, #0
    movs	r1, #44
    movs	r2, #2
    add	r3, r4, #0
    bl	F_080C4898
    movs	r0, #3
    neg	r0, r0
    ldrb	r1, [r5, #8]
    and	r0, r1
    strb	r0, [r5, #8]
    ldr	r2, .L_data_6
    add	r4, r4, r2
    movs	r0, #4
    movs	r1, #20
    movs	r2, #8
    add	r3, r4, #0
    bl	F_080E03B8
.L_loc_3:
    ldr	r0, .L_data_7
    movs	r1, #0
    bl	F_080E0A84
    ldr	r1, .L_data_8
    add	r1, #44
    movs	r0, #2
    neg	r0, r0
    ldrb	r2, [r1, #0]
    and	r0, r2
    strb	r0, [r1, #0]
    bl	F_080C4BA4
    add	sp, #8
    pop	{r4, r5}
    pop	{r0}
    bx	r0
    .hword 0x0000
.L_data_5:
    .word str_trade_card
.L_data_6:
    .word SoundDriver_unk_504
.L_data_7:
    .word 0x0600A940
.L_data_8:
    .word TextState
