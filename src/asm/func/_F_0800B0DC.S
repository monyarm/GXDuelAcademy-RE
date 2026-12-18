.file "_F_0800B0DC.S"
.thumb
F_0800B0DC:
    push	{r4, lr}
    ldr	r4, =DuelState
    ldr	r0, [r4, #8]
    ldrb	r1, [r4, #14]
    cmp	r1, #0
    beq	.L_skip
    cmp	r1, #1
    beq	.L_skip_2
    movs	r0, #17
    neg	r0, r0
    ldrb	r1, [r4, #1]
    and	r0, r1
    strb	r0, [r4, #1]
    b	.L_return
    .ltorg
.L_skip:
    bl	F_080986D8
    b	.L_skip_3
.L_skip_2:
    bl	F_08098804
    cmp	r0, #0
    beq	.L_return
.L_skip_3:
    ldrb	r0, [r4, #14]
    add	r0, #1
    strb	r0, [r4, #14]
.L_return:
    pop	{r4}
    pop	{r0}
    bx	r0
    .hword 0x0000   @ pad to 4-byte boundary
