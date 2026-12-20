.file "effectElementalHeroThunderGiant.S"
.thumb
EffectElementalHeroThunderGiant:
    push	{r4, lr}
    add	r4, r0, #0
    movs	r0, #8
    ldrb	r1, [r4, #2]
    and	r0, r1
    cmp	r0, #0
    bne	.L_skip
    movs	r0, #15
    ldrb	r3, [r4, #8]
    and	r0, r3
    cmp	r0, #1
    bne	.L_skip_2
    ldrb	r1, [r4, #9]
    add	r0, r4, #0
    bl	CanTargetElementalHeroThunderGiant
    lsl	r0, r0, #16
    cmp	r0, #0
    beq	.L_skip_2
    ldrb	r1, [r4, #0]
    lsl	r0, r1, #31
    lsr	r0, r0, #31
    ldrb	r1, [r4, #9]
    ldrh	r3, [r4, #0]
    lsl	r2, r3, #23
    lsr	r2, r2, #24
    bl	DestroyCard
.L_skip_2:
    ldrh	r4, [r4, #0]
    lsl	r0, r4, #23
    lsr	r0, r0, #24
    bl	F_08018850
.L_skip:
    movs	r0, #0
    pop	{r4}
    pop	{r1}
    bx	r1
    .hword 0x0000
