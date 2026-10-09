.file "_F_0800AF48.S"
.thumb
    push	{r4, lr}
    ldr	r0, =0x02019F00
    ldrb	r1, [r0, #4]
    ldrh	r3, [r0, #4]
    lsr	r2, r3, #8
    ldr	r3, [r0, #8]
    add	r4, r0, #0
    cmp	r1, #0
    beq	.L_skip
    ldrb	r0, [r4, #14]
    cmp	r0, #0
    beq	.L_skip_2
    cmp	r0, #1
    beq	.L_skip_3
    b	.L_skip
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_2:
    bl	F_08098A48
    b	.L_skip_4
.L_skip_3:
    add	r0, r3, #0
    bl	F_08098FA4
    cmp	r0, #0
    beq	.L_return
.L_skip_4:
    ldrb	r0, [r4, #14]
    add	r0, #1
    strb	r0, [r4, #14]
    b	.L_return
.L_skip:
    movs	r0, #17
    neg	r0, r0
    ldrb	r1, [r4, #1]
    and	r0, r1
    strb	r0, [r4, #1]
.L_return:
    pop	{r4}
    pop	{r0}
    bx	r0
