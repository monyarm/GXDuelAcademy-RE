.file "effectRockBombardment.S"
.thumb
EffectRockBombardment:
    push	{r4, r5, lr}
    add	r5, r0, #0
    movs	r0, #8
    ldrb	r1, [r5, #2]
    and	r0, r1
    cmp	r0, #0
    bne	.L_skip
    ldrb	r1, [r5, #0]
    lsl	r0, r1, #31
    lsr	r0, r0, #31
    movs	r4, #1
    sub	r0, r4, r0
    movs	r1, #250
    lsl	r1, r1, #1
    bl	InflictDamage
    ldrb	r5, [r5, #0]
    and	r4, r5
    movs	r0, #36
    cmp	r4, #0
    beq	.L_skip_2
    ldr	r0, =0x00008024
.L_skip_2:
    bl	QueueAction
.L_skip:
    movs	r0, #0
    pop	{r4, r5}
    pop	{r1}
    bx	r1
    .ltorg
