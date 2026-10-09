.file "_F_08055A64.S"
.thumb
    push	{lr}
    add	r2, r0, #0
    add	r3, r1, #0
    ldr	r0, [r2, #0]
    movs	r1, #252
    lsl	r1, r1, #11
    and	r0, r1
    movs	r1, #224
    lsl	r1, r1, #8
    cmp	r0, r1
    bne	.L_skip
    add	r0, r2, #0
    add	r1, r3, #0
    bl	F_08053E7C
    lsl	r0, r0, #16
    lsr	r0, r0, #16
    b	.L_return
.L_skip:
    movs	r0, #16
    neg	r0, r0
    ldrb	r1, [r2, #8]
    and	r0, r1
    strb	r0, [r2, #8]
    movs	r0, #1
.L_return:
    pop	{r1}
    bx	r1
