.file "_F_080D83C4.S"
.thumb
F_080D83C4:
    push	{r4, r5, r6, lr}
    ldr	r4, =ShopState
    add	r6, r4, #0
    add	r6, #222
    ldrb	r5, [r6, #0]
    cmp	r5, #0
    beq	.L_skip
    cmp	r5, #1
    beq	.L_skip_2
    b	.L_skip_3
    .ltorg
.L_skip:
    bl	RunPackOpening
    cmp	r0, #0
    beq	.L_skip_3
    bl	F_080D7CBC
    movs	r0, #0
    bl	F_080D9D68
    add	r0, r4, #0
    add	r0, #223
    movs	r1, #6
    strb	r1, [r0, #0]
    ldrb	r0, [r6, #0]
    add	r0, #1
    strb	r0, [r6, #0]
    b	.L_skip_3
.L_skip_2:
    bl	F_080D7DF0
    lsl	r0, r0, #16
    cmp	r0, #0
    beq	.L_skip_3
    add	r1, r4, #0
    add	r1, #115
    movs	r0, #7
    ldrb	r2, [r1, #0]
    and	r0, r2
    strb	r0, [r1, #0]
    add	r1, #1
    movs	r0, #32
    neg	r0, r0
    ldrb	r2, [r1, #0]
    and	r0, r2
    strb	r0, [r1, #0]
    add	r1, #108
    movs	r0, #0
    strb	r0, [r1, #0]
    strb	r5, [r6, #0]
    add	r1, #2
    movs	r0, #11
    strb	r0, [r1, #0]
    sub	r1, #3
    movs	r0, #2
    strb	r0, [r1, #0]
.L_skip_3:
    movs	r0, #0
    pop	{r4, r5, r6}
    pop	{r1}
    bx	r1
