.file "conditionChainDisappearance.S"
.thumb
ConditionChainDisappearance:
    push	{r4, lr}
    ldrh	r2, [r0, #4]
    ldr	r4, =PlayerDuelData
    movs	r3, #127
    add	r0, r2, #0
    and	r0, r3
    lsl	r1, r0, #2
    add	r1, r1, r0
    lsl	r1, r1, #4
    movs	r0, #128
    and	r2, r0
    asr	r2, r2, #7
    ldr	r0, =PLAYER_DUEL_DATA_SIZE
    mul	r0, r2
    add	r1, r1, r0
    add	r2, r1, r4
    ldr	r0, [r2, #48]
    lsl	r0, r0, #12
    lsr	r0, r0, #24
    and	r3, r0
    add	r4, #40
    add	r1, r1, r4
    ldr	r1, [r1, #0]
    cmp	r3, #0
    bne	.L_skip_12
    add	r0, r2, #0
    add	r0, #51
    ldrb	r0, [r0, #0]
    lsl	r0, r0, #27
    cmp	r0, #0
    bge	.L_skip_12
    movs	r0, #250
    lsl	r0, r0, #2
    cmp	r1, r0
    bgt	.L_skip_12
    movs	r0, #1
    b	.L_return_4
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_12:
    movs	r0, #0
.L_return_4:
    pop	{r4}
    pop	{r1}
    bx	r1
