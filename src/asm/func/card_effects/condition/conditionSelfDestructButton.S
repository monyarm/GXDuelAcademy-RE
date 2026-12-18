.file "conditionSelfDestructButton.S"
.thumb
ConditionSelfDestructButton:
    push	{r4, lr}
    ldr	r4, =PlayerDuelData
    ldrb	r0, [r0, #0]
    lsl	r1, r0, #31
    lsr	r0, r1, #31
    ldr	r3, =PLAYER_DUEL_DATA_SIZE
    mul	r0, r3
    add	r0, r0, r4
    ldr	r2, [r0, #0]
    lsr	r1, r1, #31
    movs	r0, #1
    sub	r0, r0, r1
    mul	r0, r3
    add	r0, r0, r4
    ldr	r0, [r0, #0]
    ldr	r1, =0x00001B58
    add	r2, r2, r1
    cmp	r2, r0
    bgt	.L_skip
    movs	r0, #1
    b	.L_return
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip:
    movs	r0, #0
.L_return:
    pop	{r4}
    pop	{r1}
    bx	r1
