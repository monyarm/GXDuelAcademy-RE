.file "effectStatueOfTheWicked.S"
.thumb
EffectStatueOfTheWicked:
    push	{r4, lr}
    add	r4, r0, #0
    movs	r0, #8
    ldrb	r2, [r4, #2]
    and	r0, r2
    cmp	r0, #0
    bne	.L_skip
    add	r0, r4, #0
    bl	ConditionCanActivate
    cmp	r0, #0
    beq	.L_skip
    ldrb	r1, [r4, #0]
    lsl	r0, r1, #31
    lsr	r0, r0, #31
    bl	CountEmptyFieldSlots
    cmp	r0, #0
    beq	.L_skip
    ldr	r0, [r4, #0]
    ldr	r1, =0x0007FE00
    and	r0, r1
    movs	r1, #228
    lsl	r1, r1, #9
    cmp	r0, r1
    bne	.L_skip
    ldrb	r4, [r4, #0]
    lsl	r1, r4, #31
    lsr	r0, r1, #31
    add	r1, r0, #0
    movs	r2, #6
    bl	F_0806CB30
.L_skip:
    movs	r0, #0
    pop	{r4}
    pop	{r1}
    bx	r1
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
