.file "effectShadowOfEyes.S"
.thumb
EffectShadowOfEyes:
    push	{r4, lr}
    add	r4, r0, #0
    movs	r0, #8
    ldrb	r2, [r4, #2]
    and	r0, r2
    cmp	r0, #0
    bne	.L_skip_11
    add	r0, r4, #0
    bl	ConditionOpponentSets
    cmp	r0, #0
    beq	.L_skip_11
    ldrb	r1, [r4, #0]
    lsl	r0, r1, #31
    lsr	r0, r0, #31
    ldrh	r1, [r4, #4]
    movs	r2, #1
    movs	r3, #0
    bl	ChangeBattlePosition
.L_skip_11:
    movs	r0, #0
    pop	{r4}
    pop	{r1}
    bx	r1
