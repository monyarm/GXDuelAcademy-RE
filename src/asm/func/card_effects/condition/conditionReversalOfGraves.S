.file "conditionReversalOfGraves.S"
.thumb
ConditionReversalOfGraves:
    push	{r4, lr}
    add	r4, r0, #0
    ldr	r2, =PlayerDuelData
    ldrb	r0, [r4, #0]
    lsl	r3, r0, #31
    lsr	r1, r3, #31
    ldr	r0, =PLAYER_DUEL_DATA_SIZE
    mul	r0, r1
    add	r0, r0, r2
    ldr	r0, [r0, #28]
    lsl	r0, r0, #12
    lsr	r0, r0, #25
    cmp	r0, #14
    bls	.L_skip
    add	r0, r1, #0
    ldrh	r4, [r4, #0]
    lsl	r1, r4, #23
    lsr	r1, r1, #24
    movs	r2, #250
    lsl	r2, r2, #2
    bl	F_08030280
    lsl	r0, r0, #16
    lsr	r0, r0, #16
    b	.L_return
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip:
    movs	r0, #0
.L_return:
    pop	{r4}
    pop	{r1}
    bx	r1
