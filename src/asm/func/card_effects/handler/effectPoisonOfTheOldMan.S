.file "effectPoisonOfTheOldMan.S"
.thumb
EffectPoisonOfTheOldMan:
    push	{lr}
    add	r2, r0, #0
    movs	r0, #8
    ldrb	r1, [r2, #2]
    and	r0, r1
    cmp	r0, #0
    bne	.L_skip_12
    ldr	r0, =EffectContext
    ldr	r1, =EffectContext_handler_step
    add	r0, r0, r1
    ldrb	r0, [r0, #0]
    cmp	r0, #128
    bne	.L_skip_12
    ldrb	r1, [r2, #9]
    cmp	r1, #0
    beq	.L_skip_13
    cmp	r1, #1
    beq	.L_skip_14
    b	.L_skip_12
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_13:
    ldrb	r2, [r2, #0]
    lsl	r0, r2, #31
    lsr	r0, r0, #31
    movs	r1, #150
    lsl	r1, r1, #3
    bl	GainLifePoints
    movs	r0, #10
    b	.L_return
.L_skip_14:
    ldrb	r2, [r2, #0]
    lsl	r0, r2, #31
    lsr	r0, r0, #31
    sub	r0, r1, r0
    movs	r1, #200
    lsl	r1, r1, #2
    bl	InflictDamage
    movs	r0, #10
    b	.L_return
.L_skip_12:
    movs	r0, #0
.L_return:
    pop	{r1}
    bx	r1
