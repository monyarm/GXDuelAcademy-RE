.file "canTargetTranscendentWings.S"
.thumb
CanTargetTranscendentWings:
    push	{r4, r5, r6, r7, lr}
    add	r6, r0, #0
    lsl	r1, r1, #16
    lsr	r5, r1, #16
    cmp	r5, #255
    beq	.L_skip
    movs	r7, #127
    add	r2, r5, #0
    and	r2, r7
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
    add	r2, r1, r4
    ldr	r0, [r2, #48]
    lsl	r1, r0, #12
    lsr	r0, r1, #24
    and	r3, r0
    lsl	r3, r3, #16
    ldrb	r6, [r6, #0]
    lsl	r0, r6, #31
    lsr	r3, r3, #23
    lsr	r0, r0, #31
    cmp	r3, r0
    bne	.L_skip
    lsr	r1, r1, #24
    add	r0, r7, #0
    and	r0, r1
    cmp	r0, #0
    bne	.L_skip
    ldr	r0, =card_number_to_id
    ldrh	r2, [r2, #36]
    lsl	r1, r2, #17
    lsr	r1, r1, #16
    add	r1, r1, r0
    ldr	r0, =CARD_WINGED_KURIBOH
    ldrh	r1, [r1, #0]
    cmp	r1, r0
    beq	.L_skip_2
.L_skip:
    movs	r0, #0
    b	.L_return
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_2:
    movs	r0, #1
.L_return:
    pop	{r4, r5, r6, r7}
    pop	{r1}
    bx	r1
