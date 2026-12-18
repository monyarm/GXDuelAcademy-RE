.file "canTargetCastleGate.S"
.thumb
CanTargetCastleGate:
    push	{r4, r5, r6, r7, lr}
    add	r5, r0, #0
    lsl	r1, r1, #16
    lsr	r2, r1, #16
    add	r7, r2, #0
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
    ldrb	r4, [r5, #0]
    lsl	r0, r4, #31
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
    add	r0, #49
    ldrb	r0, [r0, #0]
    lsl	r0, r0, #28
    lsr	r0, r0, #28
    cmp	r0, #5
    bhi	.L_skip
    ldrh	r5, [r5, #0]
    lsl	r2, r5, #23
    lsr	r2, r2, #24
    add	r0, r7, #0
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
