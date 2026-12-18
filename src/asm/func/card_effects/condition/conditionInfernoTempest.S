.file "conditionInfernoTempest.S"
.thumb
ConditionInfernoTempest:
    push	{r4, r5, lr}
    add	r5, r0, #0
    ldrb	r1, [r5, #0]
    lsl	r0, r1, #31
    lsr	r0, r0, #31
    bl	F_0802D1C0
    cmp	r0, #0
    beq	.L_skip
    ldr	r0, [r5, #0]
    lsl	r0, r0, #13
    lsr	r0, r0, #26
    cmp	r0, #20
    bne	.L_skip
    ldr	r4, =PlayerDuelData
    ldrb	r2, [r5, #6]
    movs	r0, #127
    and	r0, r2
    lsl	r1, r0, #2
    add	r1, r1, r0
    lsl	r1, r1, #4
    movs	r3, #128
    add	r0, r3, #0
    and	r0, r2
    lsl	r0, r0, #24
    lsr	r0, r0, #31
    ldr	r2, =PLAYER_DUEL_DATA_SIZE
    mul	r0, r2
    add	r1, r1, r0
    add	r1, r1, r4
    ldr	r0, [r1, #48]
    lsl	r0, r0, #12
    lsr	r0, r0, #24
    and	r3, r0
    lsl	r3, r3, #16
    lsr	r3, r3, #23
    ldrb	r0, [r5, #0]
    lsl	r1, r0, #31
    lsr	r1, r1, #31
    movs	r0, #1
    sub	r0, r0, r1
    cmp	r3, r0
    bne	.L_skip
    ldr	r0, =0x00000BB7
    ldrh	r5, [r5, #4]
    cmp	r5, r0
    bls	.L_skip
    movs	r0, #1
    b	.L_return
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip:
    movs	r0, #0
.L_return:
    pop	{r4, r5}
    pop	{r1}
    bx	r1
