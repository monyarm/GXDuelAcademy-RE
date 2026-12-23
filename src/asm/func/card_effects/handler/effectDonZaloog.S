.file "effectDonZaloog.S"
.thumb
EffectDonZaloog:
    push	{lr}
    add	r2, r0, #0
    movs	r0, #8
    ldrb	r1, [r2, #2]
    and	r0, r1
    cmp	r0, #0
    bne	.L_skip_15
    ldr	r0, =EffectContext
    ldr	r1, =EffectContext_handler_step
    add	r0, r0, r1
    ldrb	r0, [r0, #0]
    cmp	r0, #128
    bne	.L_skip_15
    ldrb	r1, [r2, #9]
    cmp	r1, #1
    beq	.L_skip_16
    cmp	r1, #1
    bgt	.L_skip_15
    cmp	r1, #0
    bne	.L_skip_15
    ldrb	r2, [r2, #0]
    lsl	r1, r2, #31
    lsr	r1, r1, #31
    movs	r0, #1
    sub	r0, r0, r1
    movs	r1, #1
    movs	r2, #1
    bl	RequestRandomDiscard
    movs	r0, #10
    b	.L_return_3
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_16:
    ldrb	r2, [r2, #0]
    lsl	r0, r2, #31
    lsr	r0, r0, #31
    sub	r0, r1, r0
    movs	r1, #2
    movs	r2, #1
    bl	F_0801AB64
    movs	r0, #10
    b	.L_return_3
.L_skip_15:
    movs	r0, #0
.L_return_3:
    pop	{r1}
    bx	r1
    .hword 0x0000
