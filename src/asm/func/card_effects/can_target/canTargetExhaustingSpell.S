.file "canTargetExhaustingSpell.S"
.thumb
CanTargetExhaustingSpell:
    push	{r4, lr}
    lsl	r1, r1, #16
    lsr	r4, r1, #16
    cmp	r4, #255
    beq	.L_skip_3
    movs	r2, #127
    and	r2, r4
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
    and	r0, r4
    lsl	r0, r0, #16
    lsr	r0, r0, #23
    ldr	r2, =PLAYER_DUEL_DATA_SIZE
    mul	r0, r2
    add	r1, r1, r0
    add	r1, r1, r3
    add	r0, r1, #0
    add	r0, #51
    ldrb	r0, [r0, #0]
    lsl	r0, r0, #27
    cmp	r0, #0
    bge	.L_skip_3
    add	r0, r1, #0
    add	r0, #59
    ldrb	r0, [r0, #0]
    cmp	r0, #0
    bne	.L_skip_4
.L_skip_3:
    movs	r0, #0
    b	.L_return_2
    .ltorg
.L_skip_4:
    movs	r0, #1
.L_return_2:
    pop	{r4}
    pop	{r1}
    bx	r1
