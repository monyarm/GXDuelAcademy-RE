.file "effectMaraudingCaptain.S"
.thumb
EffectMaraudingCaptain:
    push	{r4, lr}
    add	r4, r0, #0
    ldr	r0, =EffectContext
    ldr	r2, =EffectContext_handler_step
    add	r0, r0, r2
    ldrb	r0, [r0, #0]
    cmp	r0, #128
    bne	.L_skip
    add	r0, r4, #0
    bl	ConditionOnSummon
    cmp	r0, #0
    beq	.L_skip
    movs	r0, #15
    ldrb	r1, [r4, #8]
    and	r0, r1
    cmp	r0, #1
    bne	.L_skip
    ldrb	r1, [r4, #9]
    add	r0, r4, #0
    bl	F_0802B02C
    cmp	r0, #0
    beq	.L_skip
    ldrb	r2, [r4, #0]
    lsl	r0, r2, #31
    lsr	r0, r0, #31
    ldrb	r1, [r4, #9]
    movs	r2, #1
    movs	r3, #4
    bl	RecordMonsterSet
    movs	r0, #127
    b	.L_return
    .ltorg
.L_skip:
    movs	r0, #0
.L_return:
    pop	{r4}
    pop	{r1}
    bx	r1
