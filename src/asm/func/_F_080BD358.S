.file "_F_080BD358.S"
.thumb
    push	{r4, lr}
    ldr	r0, =0x03000040
    movs	r1, #228
    lsl	r1, r1, #1
    add	r0, r0, r1
    ldr	r1, [r0, #0]
    cmp	r1, #0
    beq	.L_skip
    movs	r0, #204
    lsl	r0, r0, #1
    add	r3, r1, r0
    ldrb	r2, [r3, #0]
    movs	r4, #1
    add	r0, r4, #0
    and	r0, r2
    cmp	r0, #0
    bne	.L_skip_2
    movs	r0, #1
    orr	r0, r2
    strb	r0, [r3, #0]
.L_skip_2:
    ldr	r0, [r1, #4]
    cmp	r0, #0
    bne	.L_skip
    str	r4, [r1, #4]
.L_skip:
    movs	r0, #1
    pop	{r4}
    pop	{r1}
    bx	r1
    .ltorg
