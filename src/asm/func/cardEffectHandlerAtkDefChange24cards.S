.file "cardEffectHandlerAtkDefChange24cards.S"
.thumb
CardEffectHandlerAtkDefChange24cards:
    push	{r4, r5, r6, lr}
    add	r5, r0, #0
    movs	r0, #8
    ldrb	r1, [r5, #2]
    and	r0, r1
    cmp	r0, #0
    bne	.L_skip
    movs	r0, #15
    ldrb	r1, [r5, #8]
    and	r0, r1
    cmp	r0, #1
    bne	.L_skip
    ldrb	r6, [r5, #9]
    ldr	r4, =PlayerDuelData
    movs	r3, #127
    add	r1, r6, #0
    and	r1, r3
    lsl	r0, r1, #2
    add	r0, r0, r1
    lsl	r0, r0, #4
    lsr	r2, r6, #7
    ldr	r1, =PLAYER_DUEL_DATA_SIZE
    mul	r1, r2
    add	r0, r0, r1
    add	r0, r0, r4
    ldr	r0, [r0, #48]
    lsl	r0, r0, #12
    lsr	r0, r0, #24
    add	r4, r3, #0
    and	r4, r0
    add	r0, r5, #0
    add	r1, r6, #0
    bl	F_080616B8
    cmp	r0, #0
    beq	.L_skip
    cmp	r4, #5
    beq	.L_skip_2
    cmp	r4, #5
    bgt	.L_skip_3
    cmp	r4, #0
    beq	.L_skip_2
    b	.L_skip
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_3:
    cmp	r4, #10
    bne	.L_skip
.L_skip_2:
    ldr	r4, =card_number_to_id
    ldr	r3, =PlayerDuelData
    ldrh	r0, [r5, #0]
    lsl	r2, r0, #23
    lsr	r1, r2, #24
    movs	r0, #127
    and	r0, r1
    lsl	r1, r0, #2
    add	r1, r1, r0
    lsl	r1, r1, #4
    lsr	r2, r2, #24
    movs	r0, #128
    and	r0, r2
    lsl	r0, r0, #16
    lsr	r0, r0, #23
    ldr	r2, =PLAYER_DUEL_DATA_SIZE
    mul	r0, r2
    add	r1, r1, r0
    add	r1, r1, r3
    ldrh	r1, [r1, #36]
    lsl	r0, r1, #17
    lsr	r0, r0, #16
    add	r0, r0, r4
    ldrh	r1, [r0, #0]
    ldr	r0, =CARD_TRIBUTE_TO_THE_DOOMED
    cmp	r1, r0
    beq	.L_skip_4
    ldr	r0, =CARD_THOUSAND_KNIVES
    cmp	r1, r0
    bne	.L_skip_5
.L_skip_4:
    add	r0, r6, #0
    bl	F_0806149C
    cmp	r0, #0
    bne	.L_skip
.L_skip_5:
    ldrb	r1, [r5, #0]
    lsl	r0, r1, #31
    lsr	r0, r0, #31
    ldrh	r5, [r5, #0]
    lsl	r2, r5, #23
    lsr	r2, r2, #24
    add	r1, r6, #0
    bl	F_080184C0
.L_skip:
    movs	r0, #0
    pop	{r4, r5, r6}
    pop	{r1}
    bx	r1
    .ltorg
