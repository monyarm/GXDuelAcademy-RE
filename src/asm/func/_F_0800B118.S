.file "_F_0800B118.S"
.thumb
F_0800B118:
    push	{r4, r5, r6, lr}
    ldr	r0, =DuelState
    ldrb	r3, [r0, #4]
    ldrh	r1, [r0, #4]
    lsr	r5, r1, #8
    ldr	r6, [r0, #8]
    ldr	r2, =BaseMemoryAddr
    movs	r1, #128
    ldrb	r2, [r2, #0]
    and	r1, r2
    add	r4, r0, #0
    cmp	r1, #0
    beq	.L_skip
    cmp	r3, #0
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
    add	r0, r3, #0
    add	r1, r5, #0
    add	r2, r6, #0
    bl	F_08094708
    b	.L_skip_4
.L_skip_3:
    add	r0, r3, #0
    add	r1, r5, #0
    bl	F_08094C30
.L_skip_4:
    cmp	r0, #0
    beq	.L_return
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
    pop	{r4, r5, r6}
    pop	{r0}
    bx	r0
