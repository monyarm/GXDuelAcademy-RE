.file "effectSpiralSpearStrike.S"
.thumb
EffectSpiralSpearStrike:
    push	{r4, lr}
    add	r4, r0, #0
    add	r2, r1, #0
    movs	r0, #8
    ldrb	r1, [r4, #2]
    and	r0, r1
    cmp	r0, #0
    bne	.L_skip
    ldr	r0, [r4, #0]
    ldr	r1, =0x0007FE00
    and	r0, r1
    movs	r1, #163
    lsl	r1, r1, #10
    cmp	r0, r1
    bne	.L_skip
    ldr	r0, =EffectContext
    ldr	r1, =EffectContext_handler_step
    add	r0, r0, r1
    ldrb	r0, [r0, #0]
    cmp	r0, #127
    beq	.L_skip_2
    cmp	r0, #128
    bne	.L_skip
    add	r0, r4, #0
    add	r1, r2, #0
    bl	ConditionCanDraw
    lsl	r0, r0, #16
    cmp	r0, #0
    beq	.L_skip
    ldrb	r4, [r4, #0]
    lsl	r0, r4, #31
    lsr	r0, r0, #31
    movs	r1, #2
    bl	DrawCards
    movs	r0, #127
    b	.L_return
    .ltorg
.L_skip_2:
    ldrb	r4, [r4, #0]
    lsl	r0, r4, #31
    lsr	r0, r0, #31
    movs	r1, #1
    movs	r2, #0
    movs	r3, #0
    bl	F_08026A3C
    movs	r0, #126
    b	.L_return
.L_skip:
    movs	r0, #0
.L_return:
    pop	{r4}
    pop	{r1}
    bx	r1
