.file "conditionChaosGreed.S"
.thumb
ConditionChaosGreed:
    push	{r4, r5, r6, r7, lr}
    add	r4, r0, #0
    add	r7, r1, #0
    ldr	r6, =PlayerDuelData
    ldrb	r0, [r4, #0]
    lsl	r3, r0, #31
    lsr	r0, r3, #31
    ldr	r5, =PLAYER_DUEL_DATA_SIZE
    add	r1, r0, #0
    mul	r1, r5
    add	r1, r1, r6
    ldrb	r0, [r1, #31]
    lsr	r2, r0, #3
    add	r1, #32
    movs	r0, #3
    ldrb	r1, [r1, #0]
    and	r0, r1
    lsl	r0, r0, #5
    orr	r0, r2
    cmp	r0, #3
    bls	.L_skip
    lsr	r0, r3, #31
    mul	r0, r5
    add	r0, r0, r6
    ldr	r0, [r0, #28]
    lsl	r0, r0, #12
    lsr	r0, r0, #25
    cmp	r0, #0
    bne	.L_skip
    add	r0, r4, #0
    add	r1, r7, #0
    bl	ConditionCanDraw
    lsl	r0, r0, #16
    lsr	r0, r0, #16
    b	.L_return
    .ltorg
.L_skip:
    movs	r0, #0
.L_return:
    pop	{r4, r5, r6, r7}
    pop	{r1}
    bx	r1
