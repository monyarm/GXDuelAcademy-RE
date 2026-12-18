.file "canTargetBESCrystalCore.S"
.thumb
CanTargetBESCrystalCore:
    push	{r4, r5, r6, lr}
    add	r6, r0, #0
    lsl	r1, r1, #16
    lsr	r2, r1, #16
    cmp	r2, #255
    beq	.L_skip
    ldr	r4, =PlayerDuelData
    movs	r3, #127
    add	r0, r2, #0
    and	r0, r3
    lsl	r1, r0, #2
    add	r1, r1, r0
    lsl	r1, r1, #4
    movs	r5, #128
    add	r0, r2, #0
    and	r0, r5
    lsl	r0, r0, #16
    lsr	r0, r0, #23
    ldr	r2, =PLAYER_DUEL_DATA_SIZE
    mul	r0, r2
    add	r1, r1, r0
    add	r4, r1, r4
    ldr	r0, [r4, #48]
    lsl	r1, r0, #12
    lsr	r0, r1, #24
    and	r3, r0
    cmp	r3, #0
    bne	.L_skip
    add	r1, r5, #0
    and	r1, r0
    lsl	r1, r1, #16
    lsr	r1, r1, #23
    ldrb	r6, [r6, #0]
    lsl	r2, r6, #31
    lsr	r2, r2, #31
    movs	r0, #1
    sub	r0, r0, r2
    cmp	r1, r0
    bne	.L_skip
    add	r0, r4, #0
    add	r0, #51
    ldrb	r1, [r0, #0]
    lsl	r0, r1, #26
    cmp	r0, #0
    blt	.L_skip
    lsl	r0, r1, #27
    cmp	r0, #0
    bge	.L_skip
    movs	r0, #1
    b	.L_return
    .ltorg
.L_skip:
    movs	r0, #0
.L_return:
    pop	{r4, r5, r6}
    pop	{r1}
    bx	r1
