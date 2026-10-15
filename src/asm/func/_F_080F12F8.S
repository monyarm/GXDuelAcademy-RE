.file "_F_080F12F8.S"
.thumb
    push	{r4, lr}
    add	r4, r0, #0
    movs	r3, #128
    add	r0, r1, #0
    and	r0, r3
    cmp	r0, #0
    beq	.L_skip
    movs	r0, #15
    and	r0, r1
    sub	r1, r0, #4
.L_skip:
    lsl	r0, r1, #2
    add	r0, r0, r1
    lsl	r0, r0, #3
    ldr	r1, =UnkRam_03000E0C
    add	r1, r0, r1
    ldrb	r2, [r1, #31]
    add	r0, r3, #0
    and	r0, r2
    cmp	r0, #0
    beq	.L_return
    movs	r3, #14
    ldrsh	r0, [r1, r3]
    cmp	r0, r4
    bne	.L_return
    movs	r0, #8
    orr	r0, r2
    strb	r0, [r1, #31]
.L_return:
    pop	{r4}
    pop	{r0}
    bx	r0
    .ltorg
