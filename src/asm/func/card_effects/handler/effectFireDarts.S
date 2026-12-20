.file "effectFireDarts.S"
.thumb
EffectFireDarts:
    push	{r4, r5, r6, lr}
    add	r5, r0, #0
    movs	r0, #8
    ldrb	r1, [r5, #2]
    and	r0, r1
    cmp	r0, #0
    bne	.L_skip
    ldr	r0, =EffectContext
    ldr	r2, =EffectContext_handler_step
    add	r1, r0, r2
    ldrb	r0, [r1, #0]
    cmp	r0, #127
    beq	.L_skip_2
    cmp	r0, #127
    bgt	.L_skip_3
    cmp	r0, #126
    beq	.L_skip_4
    b	.L_skip
    .ltorg
.L_skip_3:
    cmp	r0, #128
    bne	.L_skip
    movs	r0, #16
    neg	r0, r0
    ldrb	r3, [r5, #8]
    and	r0, r3
    strb	r0, [r5, #8]
    ldrb	r0, [r1, #0]
    sub	r0, #1
    strb	r0, [r1, #0]
.L_skip_2:
    bl	Random
    ldrb	r1, [r5, #8]
    lsl	r4, r1, #28
    lsr	r4, r4, #28
    add	r6, r5, #0
    add	r6, #9
    add	r4, r6, r4
    movs	r1, #6
    bl	__modsi3
    add	r0, #1
    strb	r0, [r4, #0]
    movs	r0, #1
    ldrb	r2, [r5, #0]
    and	r0, r2
    movs	r2, #11
    cmp	r0, #0
    beq	.L_skip_5
    ldr	r2, =0x0000800B
.L_skip_5:
    ldrb	r3, [r5, #8]
    lsl	r0, r3, #28
    lsr	r0, r0, #28
    add	r0, r6, r0
    ldrb	r1, [r0, #0]
    add	r0, r2, #0
    bl	QueueActionParam
    ldrb	r2, [r5, #8]
    lsl	r1, r2, #28
    lsr	r1, r1, #28
    add	r1, #1
    movs	r0, #15
    and	r1, r0
    movs	r0, #16
    neg	r0, r0
    and	r0, r2
    orr	r0, r1
    strb	r0, [r5, #8]
    lsl	r0, r0, #28
    lsr	r0, r0, #28
    cmp	r0, #2
    bhi	.L_skip_6
    movs	r0, #127
    b	.L_return
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_6:
    movs	r0, #126
    b	.L_return
.L_skip_4:
    ldrb	r0, [r5, #0]
    lsl	r1, r0, #31
    lsr	r1, r1, #31
    movs	r0, #1
    sub	r0, r0, r1
    ldrb	r2, [r5, #10]
    ldrb	r3, [r5, #9]
    add	r1, r2, r3
    ldrb	r5, [r5, #11]
    add	r1, r5, r1
    movs	r2, #100
    mul	r1, r2
    bl	InflictDamage
.L_skip:
    movs	r0, #0
.L_return:
    pop	{r4, r5, r6}
    pop	{r1}
    bx	r1
