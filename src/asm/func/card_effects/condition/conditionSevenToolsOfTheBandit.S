.file "conditionSevenToolsOfTheBandit.S"
.thumb
ConditionSevenToolsOfTheBandit:
    push	{r4, r5, lr}
    add	r5, r0, #0
    cmp	r1, #0
    beq	.L_skip_2
    movs	r0, #30
    ldrb	r2, [r1, #1]
    and	r0, r2
    cmp	r0, #12
    beq	.L_skip_2
    ldr	r4, =card_stats
    ldr	r3, =PlayerDuelData
    ldrh	r1, [r1, #0]
    lsl	r2, r1, #23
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
    ldrh	r1, [r1, #36]
    lsl	r0, r1, #17
    lsr	r0, r0, #15
    add	r0, r0, r4
    ldr	r0, [r0, #0]
    movs	r1, #248
    lsl	r1, r1, #17
    and	r0, r1
    lsr	r0, r0, #20
    cmp	r0, #21
    bne	.L_skip_2
    ldrb	r1, [r5, #0]
    lsl	r0, r1, #31
    lsr	r0, r0, #31
    ldrh	r5, [r5, #0]
    lsl	r1, r5, #23
    lsr	r1, r1, #24
    movs	r2, #250
    lsl	r2, r2, #2
    bl	F_08030280
    lsl	r0, r0, #16
    lsr	r0, r0, #16
    b	.L_return_2
    .ltorg
.L_skip_2:
    movs	r0, #0
.L_return_2:
    pop	{r4, r5}
    pop	{r1}
    bx	r1
