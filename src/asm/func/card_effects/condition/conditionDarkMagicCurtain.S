.file "conditionDarkMagicCurtain.S"
.thumb
ConditionDarkMagicCurtain:
    push	{r4, r5, r6, lr}
    add	r4, r0, #0
    add	r5, r1, #0
    ldr	r3, =PlayerDuelData
    ldrb	r0, [r4, #0]
    lsl	r1, r0, #31
    lsr	r0, r1, #31
    ldr	r2, =PLAYER_DUEL_DATA_SIZE
    mul	r0, r2
    add	r0, r0, r3
    ldr	r6, =0x00002AA5
    add	r0, r0, r6
    ldrb	r0, [r0, #0]
    lsl	r0, r0, #28
    cmp	r0, #0
    blt	.L_skip
    lsr	r0, r1, #31
    mul	r0, r2
    add	r0, r0, r3
    ldr	r1, =0x00002AA5
    add	r0, r0, r1
    ldrb	r0, [r0, #0]
    lsl	r0, r0, #27
    cmp	r0, #0
    blt	.L_skip
    add	r0, r4, #0
    add	r1, r5, #0
    bl	ConditionOnSummon
    lsl	r0, r0, #16
    cmp	r0, #0
    beq	.L_skip
    add	r0, r4, #0
    add	r1, r5, #0
    bl	ConditionDeckHasMatch
    lsl	r0, r0, #16
    lsr	r0, r0, #16
    b	.L_return
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip:
    movs	r0, #0
.L_return:
    pop	{r4, r5, r6}
    pop	{r1}
    bx	r1
