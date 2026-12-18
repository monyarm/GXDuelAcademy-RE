.file "canTargetThunderCrash.S"
.thumb
CanTargetThunderCrash:
    push	{r4, r5, r6, lr}
    add	r6, r0, #0
    lsl	r1, r1, #16
    lsr	r1, r1, #16
    ldr	r4, =PlayerDuelData
    movs	r3, #127
    add	r0, r1, #0
    and	r0, r3
    lsl	r2, r0, #2
    add	r2, r2, r0
    lsl	r2, r2, #4
    movs	r5, #128
    and	r1, r5
    lsl	r1, r1, #16
    lsr	r1, r1, #23
    ldr	r0, =PLAYER_DUEL_DATA_SIZE
    mul	r0, r1
    add	r2, r2, r0
    add	r2, r2, r4
    ldr	r0, [r2, #48]
    lsl	r1, r0, #12
    lsr	r0, r1, #24
    and	r3, r0
    cmp	r3, #0
    bne	.L_skip
    add	r1, r5, #0
    and	r1, r0
    lsl	r1, r1, #16
    ldrb	r6, [r6, #0]
    lsl	r0, r6, #31
    lsr	r1, r1, #23
    lsr	r0, r0, #31
    cmp	r1, r0
    bne	.L_skip
    movs	r0, #1
    b	.L_return
    .ltorg
.L_skip:
    movs	r0, #0
.L_return:
    pop	{r4, r5, r6}
    pop	{r1}
    bx	r1
