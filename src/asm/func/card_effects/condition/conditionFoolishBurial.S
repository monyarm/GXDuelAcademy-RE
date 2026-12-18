.file "conditionFoolishBurial.S"
.thumb
ConditionFoolishBurial:
    push	{r4, lr}
    add	r4, r0, #0
    bl	ConditionSendToGraveyard
    cmp	r0, #0
    beq	.L_skip
    ldr	r2, =PlayerDuelData
    ldrb	r4, [r4, #0]
    lsl	r0, r4, #31
    lsr	r0, r0, #31
    ldr	r1, =PLAYER_DUEL_DATA_SIZE
    mul	r0, r1
    add	r0, r0, r2
    ldrh	r0, [r0, #28]
    lsl	r0, r0, #19
    lsr	r0, r0, #25
    cmp	r0, #0
    bne	.L_skip_2
.L_skip:
    movs	r0, #0
    b	.L_return
    .ltorg
.L_skip_2:
    movs	r0, #1
.L_return:
    pop	{r4}
    pop	{r1}
    bx	r1
