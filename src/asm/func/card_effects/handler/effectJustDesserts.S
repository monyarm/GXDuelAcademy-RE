.file "effectJustDesserts.S"
.thumb
EffectJustDesserts:
    push	{r4, r5, lr}
    add	r4, r0, #0
    ldrb	r1, [r4, #0]
    lsl	r0, r1, #31
    lsr	r0, r0, #31
    movs	r5, #1
    sub	r0, r5, r0
    bl	CountMonsters
    add	r2, r0, #0
    movs	r0, #8
    ldrb	r1, [r4, #2]
    and	r0, r1
    cmp	r0, #0
    bne	.L_skip
    cmp	r2, #0
    ble	.L_skip
    ldrb	r4, [r4, #0]
    lsl	r0, r4, #31
    lsr	r0, r0, #31
    sub	r0, r5, r0
    lsl	r1, r2, #5
    sub	r1, r1, r2
    lsl	r1, r1, #2
    add	r1, r1, r2
    lsl	r1, r1, #2
    bl	InflictDamage
.L_skip:
    movs	r0, #0
    pop	{r4, r5}
    pop	{r1}
    bx	r1
