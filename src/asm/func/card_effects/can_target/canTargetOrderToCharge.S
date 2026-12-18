.file "canTargetOrderToCharge.S"
.thumb
CanTargetOrderToCharge:
    push	{r4, r5, r6, r7, lr}
    add	r7, r0, #0
    lsl	r1, r1, #16
    lsr	r4, r1, #16
    mov	ip, r4
    cmp	r4, #255
    beq	.L_skip
    movs	r6, #127
    add	r2, r4, #0
    and	r2, r6
    add	r0, r2, #0
    sub	r0, #100
    lsl	r0, r0, #16
    lsr	r0, r0, #16
    cmp	r0, #26
    bls	.L_skip
    ldr	r3, =PlayerDuelData
    lsl	r1, r2, #2
    add	r1, r1, r2
    lsl	r1, r1, #4
    movs	r5, #128
    add	r0, r4, #0
    and	r0, r5
    lsl	r0, r0, #16
    lsr	r0, r0, #23
    ldr	r2, =PLAYER_DUEL_DATA_SIZE
    mul	r0, r2
    add	r1, r1, r0
    add	r3, r1, r3
    ldr	r0, [r3, #48]
    lsl	r2, r0, #12
    lsr	r1, r2, #24
    add	r0, r6, #0
    and	r0, r1
    cmp	r0, #0
    bne	.L_skip
    lsr	r0, r2, #24
    add	r1, r5, #0
    and	r1, r0
    lsl	r1, r1, #16
    ldrb	r2, [r7, #0]
    lsl	r0, r2, #31
    lsr	r1, r1, #23
    lsr	r0, r0, #31
    cmp	r1, r0
    bne	.L_skip
    add	r0, r3, #0
    add	r0, #51
    ldrb	r0, [r0, #0]
    lsl	r0, r0, #27
    cmp	r0, #0
    bge	.L_skip
    ldr	r4, =card_stats
    ldrh	r3, [r3, #36]
    lsl	r2, r3, #17
    lsr	r0, r2, #15
    add	r0, r0, r4
    ldr	r0, [r0, #0]
    movs	r1, #248
    lsl	r1, r1, #17
    and	r0, r1
    lsr	r0, r0, #20
    cmp	r0, #20
    bhi	.L_skip
    lsr	r0, r2, #15
    add	r0, r0, r4
    ldr	r0, [r0, #0]
    movs	r1, #192
    lsl	r1, r1, #12
    and	r0, r1
    cmp	r0, #0
    bne	.L_skip
    ldrh	r7, [r7, #0]
    lsl	r2, r7, #23
    lsr	r2, r2, #24
    mov	r0, ip
    movs	r1, #3
    bl	F_08010814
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
