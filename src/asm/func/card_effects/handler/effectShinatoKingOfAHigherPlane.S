.file "effectShinatoKingOfAHigherPlane.S"
.thumb
EffectShinatoKingOfAHigherPlane:
    push	{r4, lr}
    add	r4, r0, #0
    movs	r0, #8
    ldrb	r1, [r4, #2]
    and	r0, r1
    cmp	r0, #0
    bne	.L_skip
    movs	r0, #30
    ldrb	r1, [r4, #1]
    and	r0, r1
    cmp	r0, #6
    bne	.L_skip
    ldrh	r0, [r4, #6]
    cmp	r0, #255
    beq	.L_skip
    ldrh	r0, [r4, #6]
    bl	GetOriginalAtk
    add	r1, r0, #0
    ldrb	r4, [r4, #0]
    lsl	r2, r4, #31
    lsr	r2, r2, #31
    movs	r0, #1
    sub	r0, r0, r2
    bl	InflictDamage
.L_skip:
    movs	r0, #0
    pop	{r4}
    pop	{r1}
    bx	r1
