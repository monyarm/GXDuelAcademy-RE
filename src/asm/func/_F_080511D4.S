.file "_F_080511D4.S"
.thumb
F_080511D4:
    push	{r4, lr}
    add	r4, r0, #0
    bl	F_08051088
    ldr	r1, =upkeep_costs
    lsl	r0, r0, #2
    add	r0, r0, r1
    ldrb	r0, [r0, #1]
    lsr	r0, r0, #6
    cmp	r0, #0
    bne	.L_skip
    ldr	r2, =card_number_to_id
    ldr	r3, =PlayerDuelData
    movs	r0, #127
    and	r0, r4
    lsl	r1, r0, #2
    add	r1, r1, r0
    lsl	r1, r1, #4
    movs	r0, #128
    and	r0, r4
    asr	r0, r0, #7
    ldr	r4, =PLAYER_DUEL_DATA_SIZE
    mul	r0, r4
    add	r1, r1, r0
    add	r1, r1, r3
    ldrh	r1, [r1, #36]
    lsl	r0, r1, #17
    lsr	r0, r0, #16
    add	r0, r0, r2
    ldrh	r1, [r0, #0]
    movs	r0, #155
    lsl	r0, r0, #5
    cmp	r1, r0
    beq	.L_skip_2
    cmp	r1, r0
    bgt	.L_skip_3
    sub	r0, #22
    cmp	r1, r0
    beq	.L_skip_4
    b	.L_skip
    .ltorg
.L_skip_3:
    ldr	r0, =CARD_MASK_OF_BRUTALITY
    cmp	r1, r0
    beq	.L_skip_5
    add	r0, #5
    cmp	r1, r0
    beq	.L_skip_6
    b	.L_skip
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_2:
    ldr	r1, =PLAYER_DUEL_DATA_SIZE
    add	r0, r3, r1
    ldr	r1, [r0, #0]
    movs	r0, #250
    lsl	r0, r0, #3
.L_loop:
    cmp	r1, r0
    bhi	.L_skip_4
    ldr	r1, [r3, #0]
    ldr	r0, =0x000003E7
    cmp	r1, r0
    bls	.L_skip_4
    b	.L_skip
    .ltorg
.L_skip_5:
    add	r0, r3, r4
    ldr	r1, [r0, #0]
    ldr	r0, =0x00000BB8
    b	.L_loop
    .ltorg
.L_skip_6:
    add	r0, r3, r4
    ldr	r1, [r0, #0]
    movs	r0, #250
    lsl	r0, r0, #3
    cmp	r1, r0
    bhi	.L_skip_4
    ldr	r1, [r3, #0]
    ldr	r0, =0x000003E7
    cmp	r1, r0
    bhi	.L_skip
.L_skip_4:
    movs	r0, #1
    b	.L_return
    .ltorg
.L_skip:
    movs	r0, #0
.L_return:
    pop	{r4}
    pop	{r1}
    bx	r1
