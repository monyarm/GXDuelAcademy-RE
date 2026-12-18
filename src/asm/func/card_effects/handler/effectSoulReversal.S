.file "effectSoulReversal.S"
.thumb
EffectSoulReversal:
    push	{r4, r5, lr}
    add	r5, r0, #0
    movs	r0, #8
    ldrb	r1, [r5, #2]
    and	r0, r1
    cmp	r0, #0
    bne	.L_skip
    movs	r0, #15
    ldrb	r1, [r5, #8]
    and	r0, r1
    cmp	r0, #1
    bne	.L_skip
    ldr	r4, =PlayerDuelData
    ldrb	r2, [r5, #9]
    movs	r3, #127
    add	r0, r3, #0
    and	r0, r2
    lsl	r1, r0, #2
    add	r1, r1, r0
    lsl	r1, r1, #4
    movs	r0, #128
    and	r0, r2
    lsl	r0, r0, #24
    lsr	r0, r0, #31
    ldr	r2, =PLAYER_DUEL_DATA_SIZE
    mul	r0, r2
    add	r1, r1, r0
    add	r1, r1, r4
    ldr	r0, [r1, #48]
    lsl	r0, r0, #12
    lsr	r0, r0, #24
    and	r3, r0
    cmp	r3, #13
    bne	.L_skip
    ldrb	r1, [r5, #0]
    lsl	r0, r1, #31
    lsr	r0, r0, #31
    ldrb	r1, [r5, #9]
    ldrh	r5, [r5, #0]
    lsl	r3, r5, #23
    lsr	r3, r3, #24
    movs	r2, #1
    bl	F_0801859C
.L_skip:
    movs	r0, #0
    pop	{r4, r5}
    pop	{r1}
    bx	r1
    .ltorg
