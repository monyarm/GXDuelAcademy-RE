.file "_F_080B88E8.S"
.thumb
F_080B88E8:
    push	{r4, lr}
    ldr	r2, =CardListData
    ldr	r1, =2 * CARD_LIST_HALF_SIZE
    add	r0, r2, r1
    ldr	r0, [r0, #0]
    lsl	r0, r0, #13
    lsr	r0, r0, #28
    ldr	r1, =CARD_LIST_HALF_SIZE
    mul	r0, r1
    add	r0, r0, r2
    ldr	r2, =0x000070C0
    add	r0, r0, r2
    ldr	r0, [r0, #0]
    lsl	r0, r0, #12
    lsr	r4, r0, #24
    ldr	r1, =CardListScreen
    ldr	r0, =CardListScreen_unk_180C_0
    add	r1, r1, r0
    movs	r0, #1
    ldrb	r1, [r1, #0]
    and	r0, r1
    cmp	r0, #0
    bne	.L_return
    bl	F_080B8454
    lsl	r0, r0, #16
    cmp	r0, #0
    beq	.L_skip
    cmp	r4, #6
    bgt	.L_skip
    cmp	r4, #4
    blt	.L_skip
    add	r4, #6
.L_skip:
    movs	r0, #4
    bl	F_080B8B58
    movs	r0, #0
    bl	F_080AF904
    ldr	r0, =CardListScreen
    ldr	r1, =CardListScreen_unk_1818_0
    add	r0, r0, r1
    movs	r1, #63
    neg	r1, r1
    ldrb	r2, [r0, #0]
    and	r1, r2
    movs	r2, #2
    orr	r1, r2
    strb	r1, [r0, #0]
    bl	F_080B986C
    movs	r0, #0
    add	r1, r4, #0
    bl	F_080AE458
.L_return:
    pop	{r4}
    pop	{r0}
    bx	r0
    .ltorg
