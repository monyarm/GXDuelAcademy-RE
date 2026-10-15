.file "_F_080F08E8.S"
.thumb
    push	{r4, r5, lr}
    movs	r4, #16
    movs	r3, #7
    ldr	r2, =UnkRam_03000E84
    movs	r5, #128
.L_loop:
    ldrb	r1, [r2, #31]
    add	r0, r5, #0
    and	r0, r1
    cmp	r0, #0
    beq	.L_skip
    add	r0, r2, #0
    add	r0, #36
    ldrb	r0, [r0, #0]
    cmp	r0, r4
    bge	.L_skip
    add	r4, r0, #0
.L_skip:
    sub	r2, #40
    sub	r3, #1
    cmp	r3, #0
    bge	.L_loop
    add	r0, r4, #0
    pop	{r4, r5}
    pop	{r1}
    bx	r1
    .ltorg
