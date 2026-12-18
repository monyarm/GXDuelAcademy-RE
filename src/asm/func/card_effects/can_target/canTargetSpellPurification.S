.file "canTargetSpellPurification.S"
.thumb
CanTargetSpellPurification:
    push	{r4, lr}
    lsl	r1, r1, #16
    lsr	r1, r1, #16
    add	r4, r1, #0
    cmp	r1, #255
    beq	.L_skip_3
    movs	r2, #127
    and	r2, r1
    add	r0, r2, #0
    sub	r0, #100
    lsl	r0, r0, #16
    lsr	r0, r0, #16
    cmp	r0, #26
    bls	.L_skip_3
    ldr	r3, =PlayerDuelData
    lsl	r1, r2, #2
    add	r1, r1, r2
    lsl	r1, r1, #4
    movs	r0, #128
    and	r4, r0
    lsl	r0, r4, #16
    lsr	r0, r0, #23
    ldr	r2, =PLAYER_DUEL_DATA_SIZE
    mul	r0, r2
    add	r1, r1, r0
    add	r2, r1, r3
    ldr	r0, [r2, #48]
    lsl	r0, r0, #12
    lsr	r0, r0, #24
    cmp	r0, #5
    bne	.L_skip_3
    ldr	r4, =card_stats
    ldrh	r0, [r2, #36]
    lsl	r3, r0, #17
    lsr	r0, r3, #15
    add	r0, r0, r4
    ldr	r0, [r0, #0]
    movs	r1, #248
    lsl	r1, r1, #17
    and	r0, r1
    lsr	r0, r0, #20
    cmp	r0, #22
    bne	.L_skip_3
    lsr	r0, r3, #15
    add	r0, r0, r4
    ldr	r0, [r0, #0]
    movs	r1, #224
    lsl	r1, r1, #12
    and	r0, r1
    lsr	r0, r0, #17
    cmp	r0, #4
    bne	.L_skip_3
    add	r0, r2, #0
    add	r0, #51
    ldrb	r0, [r0, #0]
    lsl	r0, r0, #27
    lsr	r0, r0, #31
    b	.L_return_3
    .ltorg
.L_skip_3:
    movs	r0, #0
.L_return_3:
    pop	{r4}
    pop	{r1}
    bx	r1
