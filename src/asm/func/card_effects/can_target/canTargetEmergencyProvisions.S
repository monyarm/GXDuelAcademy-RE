.file "canTargetEmergencyProvisions.S"
.thumb
CanTargetEmergencyProvisions:
    push	{r4, r5, r6, lr}
    add	r5, r0, #0
    lsl	r1, r1, #16
    lsr	r2, r1, #16
    cmp	r2, #255
    beq	.L_skip
    ldrh	r1, [r5, #0]
    lsl	r0, r1, #23
    lsr	r0, r0, #24
    cmp	r2, r0
    beq	.L_skip
    ldr	r4, =PlayerDuelData
    movs	r6, #127
    add	r0, r2, #0
    and	r0, r6
    lsl	r1, r0, #2
    add	r1, r1, r0
    lsl	r1, r1, #4
    movs	r3, #128
    add	r0, r2, #0
    and	r0, r3
    lsl	r0, r0, #16
    lsr	r0, r0, #23
    ldr	r2, =PLAYER_DUEL_DATA_SIZE
    mul	r0, r2
    add	r1, r1, r0
    add	r1, r1, r4
    ldr	r0, [r1, #48]
    lsl	r2, r0, #12
    lsr	r0, r2, #24
    and	r3, r0
    lsl	r3, r3, #16
    ldrb	r5, [r5, #0]
    lsl	r0, r5, #31
    lsr	r3, r3, #23
    lsr	r0, r0, #31
    cmp	r3, r0
    bne	.L_skip
    lsr	r0, r2, #24
    add	r2, r6, #0
    and	r2, r0
    cmp	r2, #5
    beq	.L_skip_2
    cmp	r2, #10
    bne	.L_skip
.L_skip_2:
    ldr	r0, =card_number_to_id
    ldrh	r1, [r1, #36]
    lsl	r1, r1, #17
    lsr	r1, r1, #16
    add	r1, r1, r0
    ldr	r0, =CARD_DARK_MAGICIAN_OF_CHAOS
    ldrh	r1, [r1, #0]
    cmp	r1, r0
    beq	.L_skip
    movs	r0, #1
    b	.L_return
    .ltorg
.L_skip:
    movs	r0, #0
.L_return:
    pop	{r4, r5, r6}
    pop	{r1}
    bx	r1
