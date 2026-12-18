.file "canTargetBlockAttack.S"
.thumb
CanTargetBlockAttack:
    push	{r4, r5, r6, lr}
    add	r6, r0, #0
    lsl	r1, r1, #16
    lsr	r1, r1, #16
    ldr	r5, =PlayerDuelData
    movs	r4, #127
    add	r0, r1, #0
    and	r0, r4
    lsl	r2, r0, #2
    add	r2, r2, r0
    lsl	r2, r2, #4
    movs	r3, #128
    and	r1, r3
    lsl	r1, r1, #16
    lsr	r1, r1, #23
    ldr	r0, =PLAYER_DUEL_DATA_SIZE
    mul	r0, r1
    add	r2, r2, r0
    add	r2, r2, r5
    ldr	r0, [r2, #48]
    lsl	r0, r0, #12
    lsr	r1, r0, #24
    and	r3, r1
    lsl	r3, r3, #16
    lsr	r3, r3, #23
    add	r0, r1, #0
    and	r4, r0
    cmp	r4, #0
    bne	.L_skip
    ldrb	r6, [r6, #0]
    lsl	r0, r6, #31
    lsr	r0, r0, #31
    cmp	r3, r0
    beq	.L_skip
    add	r0, r2, #0
    add	r0, #51
    ldrb	r2, [r0, #0]
    lsl	r0, r2, #26
    cmp	r0, #0
    blt	.L_skip
    lsl	r0, r2, #27
    lsr	r0, r0, #31
    b	.L_return
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip:
    movs	r0, #0
.L_return:
    pop	{r4, r5, r6}
    pop	{r1}
    bx	r1
