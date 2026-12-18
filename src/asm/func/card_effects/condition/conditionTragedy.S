.file "conditionTragedy.S"
.thumb
ConditionTragedy:
    push	{r4, r5, lr}
    add	r5, r0, #0
    ldr	r0, [r5, #0]
    movs	r1, #252
    lsl	r1, r1, #11
    and	r0, r1
    movs	r1, #176
    lsl	r1, r1, #9
    cmp	r0, r1
    bne	.L_skip
    ldr	r4, =PlayerDuelData
    ldrh	r2, [r5, #4]
    movs	r0, #127
    and	r0, r2
    lsl	r1, r0, #2
    add	r1, r1, r0
    lsl	r1, r1, #4
    movs	r3, #128
    add	r0, r3, #0
    and	r0, r2
    lsl	r0, r0, #16
    lsr	r0, r0, #23
    ldr	r2, =PLAYER_DUEL_DATA_SIZE
    mul	r0, r2
    add	r1, r1, r0
    add	r1, r1, r4
    ldr	r0, [r1, #48]
    lsl	r0, r0, #12
    lsr	r0, r0, #24
    and	r3, r0
    lsl	r3, r3, #16
    ldrb	r5, [r5, #0]
    lsl	r0, r5, #31
    lsr	r3, r3, #23
    lsr	r0, r0, #31
    cmp	r3, r0
    beq	.L_skip
    add	r0, r1, #0
    add	r0, #51
    ldrb	r1, [r0, #0]
    lsl	r0, r1, #26
    cmp	r0, #0
    bge	.L_skip
    lsl	r0, r1, #27
    cmp	r0, #0
    bge	.L_skip
    movs	r0, #1
    b	.L_return
    .ltorg
.L_skip:
    movs	r0, #0
.L_return:
    pop	{r4, r5}
    pop	{r1}
    bx	r1
