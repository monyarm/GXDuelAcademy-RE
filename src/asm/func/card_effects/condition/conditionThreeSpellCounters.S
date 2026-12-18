.file "conditionThreeSpellCounters.S"
.thumb
ConditionThreeSpellCounters:
    push	{r4, r5, r6, lr}
    add	r5, r0, #0
    add	r6, r1, #0
    ldr	r3, =PlayerDuelData
    ldrh	r0, [r5, #0]
    lsl	r4, r0, #23
    lsr	r1, r4, #24
    movs	r0, #127
    and	r0, r1
    lsl	r1, r0, #2
    add	r1, r1, r0
    lsl	r1, r1, #4
    lsr	r2, r4, #24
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
    cmp	r1, #3
    bne	.L_skip
    lsr	r0, r4, #24
    add	r2, r0, #0
    movs	r1, #3
    bl	F_08010814
    lsl	r0, r0, #16
    cmp	r0, #0
    beq	.L_skip
    add	r0, r5, #0
    add	r1, r6, #0
    bl	ConditionDeckHasMatch
    lsl	r0, r0, #16
    lsr	r0, r0, #16
    b	.L_return
    .ltorg
.L_skip:
    movs	r0, #0
.L_return:
    pop	{r4, r5, r6}
    pop	{r1}
    bx	r1
