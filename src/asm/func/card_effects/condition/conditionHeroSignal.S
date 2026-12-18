.file "conditionHeroSignal.S"
.thumb
ConditionHeroSignal:
    push	{r4, r5, r6, lr}
    add	r5, r0, #0
    ldr	r0, [r5, #0]
    movs	r1, #252
    lsl	r1, r1, #11
    and	r0, r1
    movs	r1, #224
    lsl	r1, r1, #9
    cmp	r0, r1
    bne	.L_skip_3
    ldrb	r2, [r5, #4]
    movs	r6, #128
    ldrh	r0, [r5, #4]
    lsr	r1, r0, #15
    ldrb	r3, [r5, #0]
    lsl	r0, r3, #31
    lsr	r0, r0, #31
    cmp	r1, r0
    bne	.L_skip_3
    add	r0, r2, #0
    movs	r1, #5
    bl	F_0800E158
    lsl	r0, r0, #16
    cmp	r0, #0
    beq	.L_skip_3
    ldr	r4, =PlayerDuelData
    ldrh	r2, [r5, #4]
    movs	r3, #127
    add	r0, r3, #0
    and	r0, r2
    lsl	r1, r0, #2
    add	r1, r1, r0
    lsl	r1, r1, #4
    and	r6, r2
    lsr	r2, r6, #7
    ldr	r0, =PLAYER_DUEL_DATA_SIZE
    mul	r0, r2
    add	r1, r1, r0
    add	r1, r1, r4
    ldr	r0, [r1, #48]
    lsl	r0, r0, #12
    lsr	r0, r0, #24
    and	r3, r0
    cmp	r3, #13
    bne	.L_skip_3
    movs	r0, #1
    b	.L_return_2
    .ltorg
.L_skip_3:
    movs	r0, #0
.L_return_2:
    pop	{r4, r5, r6}
    pop	{r1}
    bx	r1
