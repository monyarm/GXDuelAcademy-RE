.file "effectDeclareType.S"
.thumb
EffectDeclareType:
    push	{lr}
    add	r2, r0, #0
    movs	r0, #8
    ldrb	r1, [r2, #2]
    and	r0, r1
    cmp	r0, #0
    bne	.L_skip
    ldr	r0, =EffectContext
    ldr	r3, =EffectContext_handler_step
    add	r0, r0, r3
    ldrb	r0, [r0, #0]
    cmp	r0, #128
    bne	.L_skip
    movs	r1, #15
    ldrb	r0, [r2, #8]
    and	r1, r0
    cmp	r1, #1
    bne	.L_skip
    ldrb	r0, [r2, #9]
    cmp	r0, #0
    beq	.L_skip
    ldrb	r3, [r2, #0]
    and	r1, r3
    movs	r0, #61
    cmp	r1, #0
    beq	.L_skip_2
    ldr	r0, =0x0000803D
.L_skip_2:
    ldrh	r3, [r2, #0]
    lsl	r1, r3, #23
    lsr	r1, r1, #24
    ldrb	r2, [r2, #9]
    bl	QueueActionParams
    movs	r0, #127
    b	.L_return
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip:
    movs	r0, #0
.L_return:
    pop	{r1}
    bx	r1
    .hword 0x0000
