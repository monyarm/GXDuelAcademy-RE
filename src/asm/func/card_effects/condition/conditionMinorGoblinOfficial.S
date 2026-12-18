.file "conditionMinorGoblinOfficial.S"
.thumb
ConditionMinorGoblinOfficial:
    push	{r4, lr}
    add	r3, r0, #0
    ldr	r0, [r3, #0]
    ldr	r1, =0x0007FE00
    and	r0, r1
    movs	r1, #152
    lsl	r1, r1, #7
    cmp	r0, r1
    bne	.L_skip
    movs	r0, #1
    b	.L_return
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip:
    movs	r4, #0
    ldr	r2, =PlayerDuelData
    ldrb	r3, [r3, #0]
    lsl	r0, r3, #31
    lsr	r0, r0, #31
    movs	r1, #1
    sub	r1, r1, r0
    ldr	r0, =PLAYER_DUEL_DATA_SIZE
    mul	r0, r1
    add	r0, r0, r2
    ldr	r1, [r0, #0]
    ldr	r0, =0x00000BB8
    cmp	r1, r0
    bhi	.L_skip_2
    movs	r4, #1
.L_skip_2:
    add	r0, r4, #0
.L_return:
    pop	{r4}
    pop	{r1}
    bx	r1
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
