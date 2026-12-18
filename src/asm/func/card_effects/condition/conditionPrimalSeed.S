.file "conditionPrimalSeed.S"
.thumb
ConditionPrimalSeed:
    push	{r4, r5, lr}
    sub	sp, #8
    add	r5, r0, #0
    ldr	r0, =CARD_BLACK_LUSTER_SOLDIER_ENVOY_OF_THE_BEGINNING
    movs	r4, #14
    str	r4, [sp, #0]
    movs	r1, #0
    str	r1, [sp, #4]
    movs	r1, #255
    movs	r2, #3
    movs	r3, #1
    bl	ShowConfirmationPrompt
    add	r1, r0, #0
    cmp	r1, #0
    bne	.L_skip_4
    ldr	r0, =CARD_CHAOS_EMPEROR_DRAGON_ENVOY_OF_THE_END
    str	r4, [sp, #0]
    str	r1, [sp, #4]
    movs	r1, #255
    movs	r2, #3
    movs	r3, #1
    bl	ShowConfirmationPrompt
    cmp	r0, #0
    beq	.L_skip_5
.L_skip_4:
    ldr	r2, =PlayerDuelData
    ldrb	r5, [r5, #0]
    lsl	r0, r5, #31
    lsr	r0, r0, #31
    ldr	r1, =PLAYER_DUEL_DATA_SIZE
    mul	r1, r0
    add	r1, r1, r2
    ldrb	r0, [r1, #31]
    lsr	r2, r0, #3
    add	r1, #32
    movs	r0, #3
    ldrb	r1, [r1, #0]
    and	r0, r1
    lsl	r0, r0, #5
    orr	r0, r2
    cmp	r0, #1
    bhi	.L_skip_6
.L_skip_5:
    movs	r0, #0
    b	.L_skip_7
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_6:
    movs	r0, #1
.L_skip_7:
    add	sp, #8
    pop	{r4, r5}
    pop	{r1}
    bx	r1
    .hword 0x0000
