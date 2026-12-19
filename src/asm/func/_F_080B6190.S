.file "_F_080B6190.S"
.thumb
F_080B6190:
    push	{r4, r5, lr}
    lsl	r0, r0, #16
    lsr	r4, r0, #16
    ldr	r0, =CardListScreen
    ldr	r1, =CardListScreen_unk_1822_0
    add	r5, r0, r1
    ldrb	r1, [r5, #0]
    lsl	r0, r1, #31
    lsr	r0, r0, #31
    cmp	r0, r4
    beq	.L_return
    cmp	r4, #0
    bne	.L_skip
    movs	r0, #2
    neg	r0, r0
    and	r0, r1
    b	.L_skip_2
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip:
    ldr	r3, =CardListData
    ldr	r2, =0x0000E189
    add	r1, r3, r2
    movs	r0, #120
    ldrb	r1, [r1, #0]
    and	r0, r1
    cmp	r0, #8
    bne	.L_skip_3
    ldr	r1, =2 * CARD_LIST_HALF_SIZE
    add	r0, r3, r1
    ldr	r1, [r0, #0]
    lsl	r1, r1, #13
    lsr	r0, r1, #28
    add	r1, r0, #0
    ldr	r2, =CARD_LIST_HALF_SIZE
    mul	r1, r2
    add	r1, r1, r3
    sub	r2, #4
    add	r1, r1, r2
    ldrh	r1, [r1, #0]
    lsl	r1, r1, #20
    lsr	r1, r1, #20
    bl	GetCardListCard
    lsl	r0, r0, #16
    lsr	r0, r0, #16
    bl	F_080B5C7C
    cmp	r0, #0
    beq	.L_skip_3
    movs	r0, #1
    add	r1, r4, #0
    and	r1, r0
    movs	r0, #2
    neg	r0, r0
    ldrb	r2, [r5, #0]
    and	r0, r2
    orr	r0, r1
.L_skip_2:
    strb	r0, [r5, #0]
.L_skip_3:
    ldr	r1, =CardListScreen
    ldr	r2, =CardListScreen_unk_1822_0
    add	r0, r1, r2
    ldrb	r0, [r0, #0]
    lsl	r0, r0, #31
    lsr	r0, r0, #31
    cmp	r0, r4
    bne	.L_return
    sub	r2, #2
    add	r0, r1, r2
    ldrb	r1, [r0, #0]
    movs	r0, #31
    and	r0, r1
    cmp	r0, #0
    bne	.L_return
    lsl	r1, r1, #27
    lsr	r1, r1, #27
    movs	r0, #1
    bl	F_080AE458
.L_return:
    pop	{r4, r5}
    pop	{r0}
    bx	r0
    .ltorg
