.file "conditionRoyalMagicalLibrary.S"
.thumb
ConditionRoyalMagicalLibrary:
    push	{r4, lr}
    add	r4, r0, #0
    bl	ConditionCanDraw
    cmp	r0, #0
    beq	.L_skip
    ldr	r3, =PlayerDuelData
    ldrh	r4, [r4, #0]
    lsl	r2, r4, #23
    lsr	r1, r2, #24
    movs	r0, #127
    and	r0, r1
    lsl	r1, r0, #2
    add	r1, r1, r0
    lsl	r1, r1, #4
    lsr	r2, r2, #24
    movs	r0, #128
    and	r0, r2
    lsl	r0, r0, #16
    lsr	r0, r0, #23
    ldr	r2, =PLAYER_DUEL_DATA_SIZE
    mul	r0, r2
    add	r1, r1, r0
    add	r1, r1, r3
    add	r1, #59
    ldrb	r1, [r1, #0]
    cmp	r1, #2
    bhi	.L_skip_2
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
