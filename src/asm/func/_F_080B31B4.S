.file "_F_080B31B4.S"
.thumb
F_080B31B4:
    push	{lr}
    ldr	r1, =CardListData
    ldr	r2, =0x0000E189
    add	r0, r1, r2
    movs	r2, #120
    ldrb	r0, [r0, #0]
    and	r2, r0
    cmp	r2, #8
    beq	.L_skip
    cmp	r2, #24
    bne	.L_return
.L_skip:
    ldr	r2, =CARD_LIST_HALF_SIZE + CardListHalf_unk_70C0_0
    add	r0, r1, r2
    ldr	r0, [r0, #0]
    lsl	r0, r0, #12
    lsr	r0, r0, #24
    lsl	r0, r0, #1
    ldr	r2, =CARD_LIST_HALF_SIZE + CardListHalf_unk_12C0
    add	r1, r1, r2
    add	r0, r0, r1
    ldrh	r0, [r0, #0]
    cmp	r0, #0
    bne	.L_skip_2
    ldr	r0, =CardListScreen
    ldr	r1, =CardListScreen_unk_1814
    add	r0, r0, r1
    ldr	r1, [r0, #0]
    movs	r0, #1
    bl	CallFunctionBxR1
    b	.L_skip_3
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_2:
    ldr	r0, =CardListScreen
    ldr	r2, =CardListScreen_unk_1808_0
    add	r0, r0, r2
    movs	r1, #1
    ldrb	r2, [r0, #0]
    orr	r1, r2
    movs	r2, #31
    neg	r2, r2
    and	r1, r2
    strb	r1, [r0, #0]
.L_skip_3:
    bl	F_080B2D54
.L_return:
    pop	{r0}
    bx	r0
    .ltorg
