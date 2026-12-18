.file "canTargetMaskOfDispel.S"
.thumb
CanTargetMaskOfDispel:
    push	{r4, lr}
    add	r3, r0, #0
    lsl	r1, r1, #16
    lsr	r2, r1, #16
    ldr	r0, [r3, #0]
    ldr	r1, =0x0007FE00
    and	r0, r1
    movs	r1, #152
    lsl	r1, r1, #7
    cmp	r0, r1
    beq	.L_skip
    ldrh	r3, [r3, #0]
    lsl	r0, r3, #23
    lsr	r0, r0, #24
    cmp	r2, r0
    beq	.L_skip_2
    ldr	r3, =PlayerDuelData
    movs	r4, #127
    add	r0, r2, #0
    and	r0, r4
    lsl	r1, r0, #2
    add	r1, r1, r0
    lsl	r1, r1, #4
    movs	r0, #128
    and	r0, r2
    lsl	r0, r0, #16
    lsr	r0, r0, #23
    ldr	r2, =PLAYER_DUEL_DATA_SIZE
    mul	r0, r2
    add	r1, r1, r0
    add	r2, r1, r3
    add	r0, r2, #0
    add	r0, #51
    ldrb	r0, [r0, #0]
    lsl	r0, r0, #27
    cmp	r0, #0
    bge	.L_skip_2
    ldr	r0, [r2, #48]
    lsl	r0, r0, #12
    lsr	r0, r0, #24
    add	r1, r4, #0
    and	r1, r0
    cmp	r1, #5
    beq	.L_skip_3
    cmp	r1, #10
    bne	.L_skip_2
.L_skip_3:
    ldr	r1, =card_stats
    ldrh	r2, [r2, #36]
    lsl	r0, r2, #17
    lsr	r0, r0, #15
    add	r0, r0, r1
    ldr	r0, [r0, #0]
    movs	r1, #248
    lsl	r1, r1, #17
    and	r0, r1
    lsr	r0, r0, #20
    cmp	r0, #22
    bne	.L_skip_2
.L_skip:
    movs	r0, #1
    b	.L_return
    .ltorg
.L_skip_2:
    movs	r0, #0
.L_return:
    pop	{r4}
    pop	{r1}
    bx	r1
