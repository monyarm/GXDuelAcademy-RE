.file "canTargetXYDragonCannon.S"
.thumb
CanTargetXYDragonCannon:
    push	{r4, r5, r6, lr}
    add	r5, r0, #0
    lsl	r1, r1, #16
    lsr	r1, r1, #16
    ldr	r3, =PlayerDuelData
    movs	r6, #127
    add	r0, r1, #0
    and	r0, r6
    lsl	r2, r0, #2
    add	r2, r2, r0
    lsl	r2, r2, #4
    movs	r4, #128
    and	r1, r4
    lsl	r1, r1, #16
    lsr	r1, r1, #23
    ldr	r0, =PLAYER_DUEL_DATA_SIZE
    mul	r0, r1
    add	r2, r2, r0
    add	r2, r2, r3
    add	r0, r2, #0
    add	r0, #51
    ldrb	r0, [r0, #0]
    lsl	r0, r0, #27
    cmp	r0, #0
    bge	.L_skip
    ldr	r0, [r2, #48]
    lsl	r3, r0, #12
    lsr	r0, r3, #24
    add	r1, r4, #0
    and	r1, r0
    lsl	r1, r1, #16
    lsr	r1, r1, #23
    ldrb	r5, [r5, #0]
    lsl	r2, r5, #31
    lsr	r2, r2, #31
    movs	r0, #1
    sub	r0, r0, r2
    cmp	r1, r0
    bne	.L_skip
    lsr	r0, r3, #24
    add	r1, r6, #0
    and	r1, r0
    cmp	r1, #5
    beq	.L_skip_2
    cmp	r1, #10
    bne	.L_skip
.L_skip_2:
    movs	r0, #1
    b	.L_return
    .ltorg
.L_skip:
    movs	r0, #0
.L_return:
    pop	{r4, r5, r6}
    pop	{r1}
    bx	r1
