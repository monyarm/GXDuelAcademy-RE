.file "_F_080D843C.S"
.thumb
F_080D843C:
    push	{r4, r5, lr}
    ldr	r1, =D_097F3858
    ldr	r4, =ShopState
    add	r5, r4, #0
    add	r5, #223
    ldrb	r2, [r5, #0]
    lsl	r0, r2, #2
    add	r0, r0, r1
    ldr	r0, [r0, #0]
    cmp	r0, #0
    beq	.L_skip
    bl	CallFunctionBxR0
    lsl	r0, r0, #16
    cmp	r0, #0
    beq	.L_skip_2
    ldrb	r0, [r5, #0]
    add	r0, #1
    movs	r1, #0
    strb	r0, [r5, #0]
    add	r0, r4, #0
    add	r0, #222
    strb	r1, [r0, #0]
    add	r0, #2
    strb	r1, [r0, #0]
.L_skip_2:
    movs	r0, #0
    b	.L_return
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip:
    movs	r0, #1
.L_return:
    pop	{r4, r5}
    pop	{r1}
    bx	r1
