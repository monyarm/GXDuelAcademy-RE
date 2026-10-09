.file "stringIsDifferent.S"
.thumb
StringIsDifferent:
    push	{r4, lr}
    add	r4, r0, #0
    add	r3, r1, #0
    cmp	r2, #0
    beq	.L_skip
.L_loop:
    ldrb	r1, [r4, #0]
    ldrb	r0, [r3, #0]
    add	r3, #1
    add	r4, #1
    cmp	r1, r0
    beq	.L_skip_2
    movs	r0, #1
    b	.L_return
.L_skip_2:
    sub	r2, #1
    cmp	r2, #0
    bne	.L_loop
.L_skip:
    movs	r0, #0
.L_return:
    pop	{r4}
    pop	{r1}
    bx	r1
