.file "canTargetDarkFactoryOfMassProduction.S"
.thumb
CanTargetDarkFactoryOfMassProduction:
    push	{r4, r5, r6, lr}
    add	r6, r0, #0
    lsl	r1, r1, #16
    lsr	r5, r1, #16
    movs	r2, #127
    and	r2, r5
    add	r0, r2, #0
    sub	r0, #100
    lsl	r0, r0, #16
    lsr	r0, r0, #16
    cmp	r0, #26
    bls	.L_skip
    ldr	r4, =PlayerDuelData
    lsl	r1, r2, #2
    add	r1, r1, r2
    lsl	r1, r1, #4
    movs	r3, #128
    add	r0, r5, #0
    and	r0, r3
    lsl	r0, r0, #16
    lsr	r0, r0, #23
    ldr	r2, =PLAYER_DUEL_DATA_SIZE
    mul	r0, r2
    add	r1, r1, r0
    add	r4, r1, r4
    ldr	r2, [r4, #48]
    lsl	r2, r2, #12
    lsr	r2, r2, #24
    ldrb	r6, [r6, #0]
    lsl	r0, r6, #31
    lsr	r0, r0, #31
    lsl	r0, r0, #7
    and	r0, r3
    movs	r1, #13
    orr	r0, r1
    cmp	r2, r0
    bne	.L_skip
    ldr	r3, =card_stats
    ldrh	r4, [r4, #36]
    lsl	r2, r4, #17
    lsr	r0, r2, #15
    add	r0, r0, r3
    ldr	r0, [r0, #0]
    movs	r1, #248
    lsl	r1, r1, #17
    and	r0, r1
    lsr	r0, r0, #20
    cmp	r0, #20
    bhi	.L_skip
    lsr	r0, r2, #15
    add	r0, r0, r3
    ldr	r0, [r0, #0]
    movs	r1, #192
    lsl	r1, r1, #12
    and	r0, r1
    cmp	r0, #0
    bne	.L_skip
    movs	r0, #1
    b	.L_return
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip:
    movs	r0, #0
.L_return:
    pop	{r4, r5, r6}
    pop	{r1}
    bx	r1
