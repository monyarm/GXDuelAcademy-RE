.file "effectStrayLambs.S"
.thumb
EffectStrayLambs:
    push	{r4, r5, r6, lr}
    add	r4, r0, #0
    movs	r0, #8
    ldrb	r2, [r4, #2]
    and	r0, r2
    cmp	r0, #0
    bne	.L_skip
    ldr	r5, =EffectContext
    ldr	r0, =EffectContext_handler_step
    add	r6, r5, r0
    ldrb	r0, [r6, #0]
    add	r2, r5, #0
    cmp	r0, #127
    beq	.L_skip_2
    cmp	r0, #127
    bgt	.L_skip_3
    cmp	r0, #126
    beq	.L_skip_4
    b	.L_skip
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_3:
    cmp	r0, #128
    bne	.L_skip
    add	r0, r4, #0
    bl	ConditionStrayLambs
    cmp	r0, #0
    beq	.L_skip_5
    ldr	r1, =0x000007C7
    add	r0, r5, r1
    movs	r1, #2
    strb	r1, [r0, #0]
    ldrb	r0, [r6, #0]
    sub	r0, #1
    strb	r0, [r6, #0]
    add	r2, r5, #0
.L_skip_2:
    ldr	r0, =0x000007C7
    add	r5, r2, r0
    ldrb	r0, [r5, #0]
    cmp	r0, #0
    beq	.L_skip_5
    ldrb	r4, [r4, #0]
    lsl	r1, r4, #31
    lsr	r0, r1, #31
    add	r1, r0, #0
    movs	r2, #12
    movs	r3, #1
    bl	F_0806CA2C
    cmp	r0, #0
    bne	.L_skip_6
    b	.L_skip_5
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_4:
    ldr	r1, =0x000007C7
    add	r0, r5, r1
    ldrb	r0, [r0, #0]
    cmp	r0, #0
    beq	.L_skip
    movs	r0, #127
    b	.L_return
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_6:
    ldrb	r0, [r5, #0]
    sub	r0, #1
    strb	r0, [r5, #0]
    movs	r0, #126
    b	.L_return
.L_skip:
    movs	r0, #1
    ldrb	r4, [r4, #0]
    and	r0, r4
    movs	r1, #51
    cmp	r0, #0
    beq	.L_skip_7
    ldr	r1, =0x00008033
.L_skip_7:
    add	r0, r1, #0
    movs	r1, #7
    movs	r2, #0
    bl	QueueActionParams
.L_skip_5:
    movs	r0, #0
.L_return:
    pop	{r4, r5, r6}
    pop	{r1}
    bx	r1
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
