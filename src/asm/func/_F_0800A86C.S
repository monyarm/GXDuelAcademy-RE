.file "_F_0800A86C.S"
.thumb
F_0800A86C:
    push	{r4, r5, lr}
    ldr	r4, =DuelState
    ldrb	r1, [r4, #20]
    lsl	r0, r1, #31
    lsr	r5, r0, #31
    lsr	r3, r1, #1
    ldrb	r0, [r4, #21]
    lsl	r1, r0, #26
    lsr	r1, r1, #26
    lsl	r0, r0, #25
    lsr	r2, r0, #31
    ldrb	r0, [r4, #14]
    cmp	r0, #0
    beq	.L_skip
    cmp	r0, #1
    beq	.L_skip_2
    b	.L_skip_3
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip:
    bl	F_08091ED4
    cmp	r0, #0
    beq	.L_return
    ldrb	r0, [r4, #14]
    add	r0, #1
    strb	r0, [r4, #14]
    b	.L_return
.L_skip_2:
    cmp	r3, #0
    beq	.L_skip_4
    cmp	r3, #5
    bne	.L_skip_3
.L_skip_4:
    add	r1, r3, r1
    ldrh	r3, [r4, #12]
    add	r0, r5, #0
    bl	F_08009F5C
.L_skip_3:
    ldr	r1, =DuelState
    movs	r0, #17
    neg	r0, r0
    ldrb	r2, [r1, #1]
    and	r0, r2
    strb	r0, [r1, #1]
.L_return:
    pop	{r4, r5}
    pop	{r0}
    bx	r0
    .ltorg
