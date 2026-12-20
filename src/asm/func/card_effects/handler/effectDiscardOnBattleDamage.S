.file "effectDiscardOnBattleDamage.S"
.thumb
EffectDiscardOnBattleDamage:
    push	{lr}
    add	r1, r0, #0
    ldr	r0, =EffectContext
    ldr	r2, =EffectContext_handler_step
    add	r0, r0, r2
    ldrb	r0, [r0, #0]
    cmp	r0, #128
    beq	.L_skip
    movs	r0, #0
    b	.L_return
    .ltorg
.L_skip:
    ldrb	r1, [r1, #0]
    lsl	r1, r1, #31
    lsr	r1, r1, #31
    movs	r0, #1
    sub	r0, r0, r1
    movs	r1, #1
    movs	r2, #1
    bl	F_08026ADC
    movs	r0, #10
.L_return:
    pop	{r1}
    bx	r1
