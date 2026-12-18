.file "canTargetBlastJuggler.S"
.thumb
CanTargetBlastJuggler:
    push	{r4, r5, r6, lr}
    add	r5, r0, #0
    lsl	r1, r1, #16
    lsr	r4, r1, #16
    cmp	r4, #255
    beq	.L_skip
    ldr	r6, =PlayerDuelData
    movs	r3, #127
    add	r0, r4, #0
    and	r0, r3
    lsl	r2, r0, #2
    add	r2, r2, r0
    lsl	r2, r2, #4
    movs	r0, #128
    and	r0, r4
    lsl	r0, r0, #16
    lsr	r0, r0, #23
    ldr	r1, =PLAYER_DUEL_DATA_SIZE
    mul	r0, r1
    add	r2, r2, r0
    add	r1, r2, r6
    ldr	r0, [r1, #48]
    lsl	r0, r0, #12
    lsr	r0, r0, #24
    and	r3, r0
    cmp	r3, #0
    bne	.L_skip
    ldrh	r5, [r5, #0]
    lsl	r0, r5, #23
    lsr	r0, r0, #24
    cmp	r4, r0
    beq	.L_skip
    add	r0, r1, #0
    add	r0, #51
    ldrb	r0, [r0, #0]
    lsl	r0, r0, #27
    cmp	r0, #0
    bge	.L_skip
    add	r0, r6, #0
    add	r0, #40
    add	r0, r2, r0
    ldr	r1, [r0, #0]
    movs	r0, #250
    lsl	r0, r0, #2
    cmp	r1, r0
    bhi	.L_skip
    movs	r0, #1
    b	.L_return
    .ltorg
.L_skip:
    movs	r0, #0
.L_return:
    pop	{r4, r5, r6}
    pop	{r1}
    bx	r1
