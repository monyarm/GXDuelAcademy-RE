.file "conditionDivineWrath.S"
.thumb
ConditionDivineWrath:
    push	{r4, r5, r6, lr}
    add	r6, r0, #0
    add	r5, r1, #0
    cmp	r5, #0
    beq	.L_skip
    ldr	r4, =card_stats
    ldr	r3, =PlayerDuelData
    ldrh	r0, [r5, #0]
    lsl	r2, r0, #23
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
    cmp	r0, #22
    bgt	.L_skip_2
    cmp	r0, #21
    bge	.L_skip
.L_skip_2:
    add	r0, r6, #0
    add	r1, r5, #0
    bl	ConditionHandNotEmpty
    cmp	r0, #0
    beq	.L_skip
    movs	r0, #1
    b	.L_return
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip:
    movs	r0, #0
.L_return:
    pop	{r4, r5, r6}
    pop	{r1}
    bx	r1
