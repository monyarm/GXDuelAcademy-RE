.file "effectInfernoFireBlast.S"
.thumb
EffectInfernoFireBlast:
    push	{r4, r5, r6, lr}
    add	r5, r0, #0
    movs	r0, #8
    ldrb	r1, [r5, #2]
    and	r0, r1
    cmp	r0, #0
    bne	.L_skip
    movs	r6, #15
    ldrb	r2, [r5, #8]
    and	r6, r2
    cmp	r6, #1
    bne	.L_skip
    ldrb	r1, [r5, #9]
    add	r0, r5, #0
    bl	F_080616B8
    cmp	r0, #0
    beq	.L_skip
    ldrb	r0, [r5, #0]
    lsl	r4, r0, #31
    lsr	r4, r4, #31
    sub	r4, r6, r4
    ldrb	r0, [r5, #9]
    bl	F_080122EC
    add	r1, r0, #0
    add	r0, r4, #0
    bl	F_0801ABF0
    ldr	r2, =PlayerDuelData
    ldrb	r5, [r5, #0]
    lsl	r0, r5, #31
    lsr	r0, r0, #31
    ldr	r1, =PLAYER_DUEL_DATA_SIZE
    mul	r1, r0
    add	r1, r1, r2
    ldr	r2, =0x00002AF0
    add	r1, r1, r2
    movs	r0, #32
    ldrb	r2, [r1, #0]
    orr	r0, r2
    strb	r0, [r1, #0]
.L_skip:
    movs	r0, #0
    pop	{r4, r5, r6}
    pop	{r1}
    bx	r1
    .ltorg
