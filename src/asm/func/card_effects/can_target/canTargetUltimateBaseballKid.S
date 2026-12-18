.file "canTargetUltimateBaseballKid.S"
.thumb
CanTargetUltimateBaseballKid:
    push	{r4, r5, r6, r7, lr}
    add	r5, r0, #0
    lsl	r1, r1, #16
    lsr	r2, r1, #16
    add	r7, r2, #0
    ldrh	r1, [r5, #0]
    lsl	r0, r1, #23
    lsr	r0, r0, #24
    cmp	r2, r0
    beq	.L_skip
    cmp	r2, #255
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
    add	r2, r1, r4
    ldr	r0, [r2, #48]
    lsl	r1, r0, #12
    lsr	r0, r1, #24
    and	r3, r0
    lsl	r3, r3, #16
    ldrb	r5, [r5, #0]
    lsl	r0, r5, #31
    lsr	r3, r3, #23
    lsr	r0, r0, #31
    cmp	r3, r0
    bne	.L_skip
    lsr	r1, r1, #24
    add	r0, r6, #0
    and	r0, r1
    cmp	r0, #0
    bne	.L_skip
    add	r0, r2, #0
    add	r0, #51
    ldrb	r0, [r0, #0]
    lsl	r0, r0, #27
    cmp	r0, #0
    bge	.L_skip
    ldr	r0, =card_number_to_id
    ldrh	r2, [r2, #36]
    lsl	r1, r2, #17
    lsr	r1, r1, #16
    add	r1, r1, r0
    ldr	r0, =CARD_DARK_MAGICIAN_OF_CHAOS
    ldrh	r1, [r1, #0]
    cmp	r1, r0
    beq	.L_skip
    add	r0, r7, #0
    movs	r1, #4
    bl	F_0800DDC0
    lsl	r0, r0, #16
    lsr	r0, r0, #16
    b	.L_return
    .ltorg
.L_skip:
    movs	r0, #0
.L_return:
    pop	{r4, r5, r6, r7}
    pop	{r1}
    bx	r1
