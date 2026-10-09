.file "_F_080F223C.S"
.thumb
    push	{r4, lr}
    add	r4, r0, #0
    sub	r3, r2, #1
    cmp	r2, #0
    beq	.L_return
    movs	r2, #1
    neg	r2, r2
.L_loop:
    ldrb	r0, [r4, #0]
    strb	r0, [r1, #0]
    add	r4, #1
    add	r1, #1
    sub	r3, #1
    cmp	r3, r2
    bne	.L_loop
.L_return:
    pop	{r4}
    pop	{r0}
    bx	r0
    .hword 0x0000   @ pad to 4-byte boundary
