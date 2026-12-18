.file "effectDDDynamite.S"
.thumb
EffectDDDynamite:
    push	{lr}
    add	r1, r0, #0
    movs	r0, #8
    ldrb	r2, [r1, #2]
    and	r0, r2
    cmp	r0, #0
    bne	.L_skip
    ldrb	r1, [r1, #0]
    lsl	r1, r1, #31
    lsr	r0, r1, #31
    movs	r2, #1
    sub	r0, r2, r0
    ldr	r3, =PlayerDuelData
    lsr	r1, r1, #31
    sub	r2, r2, r1
    ldr	r1, =PLAYER_DUEL_DATA_SIZE
    mul	r2, r1
    add	r2, r2, r3
    ldrb	r1, [r2, #31]
    lsr	r3, r1, #3
    add	r2, #32
    movs	r1, #3
    ldrb	r2, [r2, #0]
    and	r1, r2
    lsl	r1, r1, #5
    orr	r1, r3
    lsl	r2, r1, #2
    add	r2, r2, r1
    lsl	r1, r2, #4
    sub	r1, r1, r2
    lsl	r1, r1, #2
    bl	F_0801ABF0
.L_skip:
    movs	r0, #0
    pop	{r1}
    bx	r1
    .ltorg
