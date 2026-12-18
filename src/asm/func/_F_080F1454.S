.file "_F_080F1454.S"
.thumb
F_080F1454:
    push	{r4, r5, lr}
    add	r5, r0, #0
    ldr	r3, =UnkRam_03000D6C
    movs	r4, #8
.L_loop:
    ldrb	r1, [r3, #31]
    movs	r0, #128
    and	r0, r1
    cmp	r0, #0
    beq	.L_skip
    movs	r2, #14
    ldrsh	r0, [r3, r2]
    cmp	r0, r5
    bne	.L_skip
    movs	r0, #4
    orr	r1, r0
    strb	r1, [r3, #31]
    movs	r2, #1
    add	r0, r1, #0
    and	r0, r2
    cmp	r0, #0
    beq	.L_skip
    strh	r2, [r3, #12]
    movs	r0, #254
    and	r1, r0
    strb	r1, [r3, #31]
.L_skip:
    add	r3, #40
    sub	r4, #1
    cmp	r4, #0
    bne	.L_loop
    pop	{r4, r5}
    pop	{r0}
    bx	r0
    .ltorg
