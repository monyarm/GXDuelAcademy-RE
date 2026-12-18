.file "_F_0800DDC0.S"
.thumb
F_0800DDC0:
    push	{r4, r5, r6, lr}
    add	r4, r0, #0
    add	r5, r1, #0
    cmp	r4, #255
    beq	.L_skip
    movs	r1, #127
    and	r1, r4
    add	r0, r1, #0
    sub	r0, #100
    ldr	r6, =PlayerDuelData
    cmp	r0, #26
    bls	.L_skip_2
    ldr	r3, =card_number_to_id
    lsl	r0, r1, #2
    add	r0, r0, r1
    lsl	r0, r0, #4
    movs	r1, #128
    and	r1, r4
    asr	r1, r1, #7
    ldr	r2, =PLAYER_DUEL_DATA_SIZE
    mul	r1, r2
    add	r0, r0, r1
    add	r0, r0, r6
    ldrh	r0, [r0, #36]
    lsl	r0, r0, #17
    lsr	r0, r0, #16
    add	r0, r0, r3
    ldr	r1, =CARD_ELEMENTAL_MISTRESS_DORIADO
    ldrh	r0, [r0, #0]
    cmp	r0, r1
    bne	.L_skip_2
    cmp	r5, #6
    bgt	.L_skip_2
    cmp	r5, #3
    bge	.L_skip_3
.L_skip_2:
    movs	r0, #127
    and	r0, r4
    lsl	r1, r0, #2
    add	r1, r1, r0
    lsl	r1, r1, #4
    movs	r0, #128
    and	r0, r4
    asr	r0, r0, #7
    ldr	r2, =PLAYER_DUEL_DATA_SIZE
    mul	r0, r2
    add	r1, r1, r0
    add	r1, r1, r6
    add	r1, #48
    ldrb	r1, [r1, #0]
    lsr	r0, r1, #5
    cmp	r0, r5
    bne	.L_skip
.L_skip_3:
    movs	r0, #1
    b	.L_return
    .ltorg
.L_skip:
    movs	r0, #0
.L_return:
    pop	{r4, r5, r6}
    pop	{r1}
    bx	r1
