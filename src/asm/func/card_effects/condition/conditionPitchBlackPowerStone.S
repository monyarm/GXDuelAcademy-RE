.file "conditionPitchBlackPowerStone.S"
.thumb
ConditionPitchBlackPowerStone:
    push	{r4, lr}
    add	r4, r0, #0
    ldrh	r1, [r4, #0]
    lsl	r0, r1, #23
    lsr	r0, r0, #24
    movs	r1, #32
    bl	F_0800E158
    lsl	r0, r0, #16
    cmp	r0, #0
    bne	.L_skip
    movs	r0, #1
    b	.L_return
.L_skip:
    ldr	r3, =PlayerDuelData
    ldrh	r4, [r4, #0]
    lsl	r4, r4, #23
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
    ldrb	r0, [r1, #0]
    cmp	r0, #0
    bne	.L_skip_2
    movs	r0, #0
    b	.L_return
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_2:
    lsr	r0, r4, #24
    movs	r1, #14
    bl	F_0800E158
    lsl	r0, r0, #16
    lsr	r0, r0, #16
.L_return:
    pop	{r4}
    pop	{r1}
    bx	r1
    .hword 0x0000
