.file "conditionOpponentSets.S"
.thumb
ConditionOpponentSets:
@ name: low confidence, shared by D.D. Trap Hole; Shadow of Eyes
    push	{r4, r5, lr}
    add	r5, r0, #0
    ldrh	r2, [r5, #4]
    ldr	r0, [r5, #0]
    movs	r1, #252
    lsl	r1, r1, #11
    and	r0, r1
    movs	r1, #144
    lsl	r1, r1, #9
    cmp	r0, r1
    bne	.L_skip
    ldr	r4, =PlayerDuelData
    movs	r0, #127
    and	r0, r2
    lsl	r1, r0, #2
    add	r1, r1, r0
    lsl	r1, r1, #4
    movs	r3, #128
    and	r2, r3
    asr	r2, r2, #7
    ldr	r0, =PLAYER_DUEL_DATA_SIZE
    mul	r0, r2
    add	r1, r1, r0
    add	r4, r1, r4
    ldr	r2, [r4, #48]
    lsl	r2, r2, #12
    lsr	r2, r2, #24
    ldrb	r5, [r5, #0]
    lsl	r0, r5, #31
    lsr	r0, r0, #31
    movs	r1, #1
    eor	r0, r1
    lsl	r0, r0, #7
    and	r0, r3
    cmp	r2, r0
    bne	.L_skip
    add	r0, r4, #0
    add	r0, #51
    ldrb	r1, [r0, #0]
    lsl	r0, r1, #27
    cmp	r0, #0
    blt	.L_skip
    lsl	r0, r1, #26
    lsr	r0, r0, #31
    b	.L_return
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip:
    movs	r0, #0
.L_return:
    pop	{r4, r5}
    pop	{r1}
    bx	r1
