.file "conditionARivalAppears.S"
.thumb
ConditionARivalAppears:
    push	{r4, lr}
    add	r3, r0, #0
    add	r4, r1, #0
    ldr	r2, =PlayerDuelData
    ldrb	r1, [r3, #0]
    lsl	r0, r1, #31
    lsr	r0, r0, #31
    ldr	r1, =PLAYER_DUEL_DATA_SIZE
    mul	r1, r0
    add	r1, r1, r2
    ldrb	r0, [r1, #27]
    lsr	r2, r0, #7
    movs	r0, #63
    ldrb	r1, [r1, #28]
    and	r0, r1
    lsl	r0, r0, #1
    orr	r0, r2
    cmp	r0, #0
    beq	.L_skip
    add	r0, r3, #0
    add	r1, r4, #0
    bl	ConditionCanActivate
    lsl	r0, r0, #16
    lsr	r0, r0, #16
    b	.L_return
    .ltorg
.L_skip:
    movs	r0, #0
.L_return:
    pop	{r4}
    pop	{r1}
    bx	r1
