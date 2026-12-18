.file "effectHarpiesHuntingGround.S"
.thumb
EffectHarpiesHuntingGround:
    push	{lr}
    add	r2, r0, #0
    movs	r0, #30
    ldrb	r3, [r2, #1]
    and	r0, r3
    cmp	r0, #12
    bne	.L_skip
    add	r0, r2, #0
    bl	EffectDestroyTarget
    b	.L_skip_2
.L_skip:
    add	r0, r2, #0
    bl	EffectFieldSpell
.L_skip_2:
    lsl	r0, r0, #16
    lsr	r0, r0, #16
    pop	{r1}
    bx	r1
