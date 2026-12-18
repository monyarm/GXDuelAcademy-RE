.file "_F_0801BC1C.S"
.thumb
F_0801BC1C:
    push	{r4, r5, r6, r7, lr}
    ldr	r4, =UnkRam_020214E0
    ldrh	r6, [r4, #2]
    movs	r7, #20
    ldr	r5, =card_number_to_id
    ldr	r3, =PlayerDuelData
    movs	r0, #127
    and	r0, r6
    lsl	r1, r0, #2
    add	r1, r1, r0
    lsl	r1, r1, #4
    movs	r0, #128
    and	r0, r6
    asr	r0, r0, #7
    ldr	r2, =PLAYER_DUEL_DATA_SIZE
    mul	r0, r2
    add	r1, r1, r0
    add	r1, r1, r3
    ldrh	r1, [r1, #36]
    lsl	r0, r1, #17
    lsr	r0, r0, #16
    add	r0, r0, r5
    ldrh	r1, [r0, #0]
    ldr	r0, =CARD_SKILLED_DARK_MAGICIAN
    cmp	r1, r0
    bgt	.L_skip
    sub	r0, #1
    cmp	r1, r0
    bge	.L_skip_2
    ldr	r0, =CARD_HANNIBAL_NECROMANCER
    cmp	r1, r0
    beq	.L_skip_3
    b	.L_skip_4
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip:
    ldr	r0, =CARD_BREAKER_THE_MAGICAL_WARRIOR
    cmp	r1, r0
    beq	.L_skip_3
    add	r0, #3
    cmp	r1, r0
    bne	.L_skip_4
.L_skip_2:
    movs	r7, #3
    b	.L_skip_4
    .ltorg
.L_skip_3:
    movs	r7, #1
.L_skip_4:
    movs	r0, #127
    and	r0, r6
    lsl	r1, r0, #2
    add	r1, r1, r0
    lsl	r1, r1, #4
    movs	r0, #128
    and	r6, r0
    asr	r2, r6, #7
    ldr	r0, =PLAYER_DUEL_DATA_SIZE
    mul	r0, r2
    add	r1, r1, r0
    add	r1, r1, r3
    add	r1, #59
    ldrb	r0, [r1, #0]
    cmp	r0, r7
    bge	.L_skip_5
    add	r0, #1
    strb	r0, [r1, #0]
.L_skip_5:
    movs	r0, #145
    lsl	r0, r0, #4
    add	r1, r4, r0
    movs	r0, #33
    neg	r0, r0
    ldrb	r2, [r1, #0]
    and	r0, r2
    strb	r0, [r1, #0]
    pop	{r4, r5, r6, r7}
    pop	{r0}
    bx	r0
    .ltorg
