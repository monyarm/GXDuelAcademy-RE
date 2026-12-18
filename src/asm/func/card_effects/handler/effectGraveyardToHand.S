.file "effectGraveyardToHand.S"
.thumb
EffectGraveyardToHand:
    push	{r4, r5, r6, lr}
    add	r6, r0, #0
    movs	r0, #8
    ldrb	r1, [r6, #2]
    and	r0, r1
    cmp	r0, #0
    bne	.L_skip
    movs	r0, #15
    ldrb	r1, [r6, #8]
    and	r0, r1
    cmp	r0, #1
    bne	.L_skip
    ldr	r5, =PlayerDuelData
    ldrb	r2, [r6, #9]
    movs	r4, #127
    add	r0, r4, #0
    and	r0, r2
    lsl	r1, r0, #2
    add	r1, r1, r0
    lsl	r1, r1, #4
    movs	r3, #128
    add	r0, r3, #0
    and	r0, r2
    lsl	r0, r0, #24
    lsr	r0, r0, #31
    ldr	r2, =PLAYER_DUEL_DATA_SIZE
    mul	r0, r2
    add	r1, r1, r0
    add	r1, r1, r5
    ldr	r0, [r1, #48]
    lsl	r0, r0, #12
    lsr	r1, r0, #24
    and	r3, r1
    lsl	r3, r3, #16
    lsr	r3, r3, #23
    add	r0, r1, #0
    and	r4, r0
    ldrb	r0, [r6, #0]
    lsl	r1, r0, #31
    lsr	r0, r1, #31
    cmp	r3, r0
    bne	.L_skip
    cmp	r4, #13
    bne	.L_skip
    ldrb	r1, [r6, #9]
    ldrh	r6, [r6, #0]
    lsl	r2, r6, #23
    lsr	r2, r2, #24
    bl	F_08018570
.L_skip:
    movs	r0, #0
    pop	{r4, r5, r6}
    pop	{r1}
    bx	r1
    .ltorg
