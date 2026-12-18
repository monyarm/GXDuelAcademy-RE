.file "conditionFrozenSoul.S"
.thumb
ConditionFrozenSoul:
    push	{r4, lr}
    ldr	r4, =PlayerDuelData
    ldrb	r0, [r0, #0]
    lsl	r1, r0, #31
    lsr	r0, r1, #31
    ldr	r3, =PLAYER_DUEL_DATA_SIZE
    add	r2, r0, #0
    mul	r2, r3
    add	r2, r2, r4
    add	r1, r0, #0
    movs	r0, #1
    sub	r0, r0, r1
    mul	r0, r3
    add	r0, r0, r4
    ldr	r0, [r0, #0]
    ldr	r1, =0xFFFFF830
    add	r0, r0, r1
    ldr	r1, [r2, #0]
    cmp	r1, r0
    bhi	.L_skip
    movs	r0, #1
    b	.L_return
    .ltorg
.L_skip:
    movs	r0, #0
.L_return:
    pop	{r4}
    pop	{r1}
    bx	r1
