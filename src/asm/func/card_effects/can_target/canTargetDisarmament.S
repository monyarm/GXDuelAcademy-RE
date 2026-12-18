.file "canTargetDisarmament.S"
.thumb
CanTargetDisarmament:
    push	{r4, lr}
    lsl	r1, r1, #16
    lsr	r1, r1, #16
    ldr	r3, =PlayerDuelData
    movs	r4, #127
    add	r0, r1, #0
    and	r0, r4
    lsl	r2, r0, #2
    add	r2, r2, r0
    lsl	r2, r2, #4
    movs	r0, #128
    and	r0, r1
    lsl	r0, r0, #16
    lsr	r0, r0, #23
    ldr	r1, =PLAYER_DUEL_DATA_SIZE
    mul	r0, r1
    add	r2, r2, r0
    add	r2, r2, r3
    add	r0, r2, #0
    add	r0, #51
    ldrb	r0, [r0, #0]
    lsl	r0, r0, #27
    cmp	r0, #0
    bge	.L_skip_5
    ldr	r1, [r2, #48]
    lsl	r1, r1, #12
    lsr	r1, r1, #24
    add	r0, r4, #0
    and	r0, r1
    cmp	r0, #5
    bne	.L_skip_5
    add	r0, r2, #0
    add	r0, #61
    ldrb	r0, [r0, #0]
    cmp	r0, #1
    blt	.L_skip_5
    cmp	r0, #2
    ble	.L_skip_6
    cmp	r0, #6
    bne	.L_skip_5
.L_skip_6:
    movs	r0, #1
    b	.L_return_3
    .ltorg
.L_skip_5:
    movs	r0, #0
.L_return_3:
    pop	{r4}
    pop	{r1}
    bx	r1
