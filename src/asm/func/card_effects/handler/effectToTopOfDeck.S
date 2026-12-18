.file "effectToTopOfDeck.S"
.thumb
EffectToTopOfDeck:
    push	{r4, r5, r6, lr}
    add	r5, r0, #0
    movs	r0, #8
    ldrb	r1, [r5, #2]
    and	r0, r1
    cmp	r0, #0
    bne	.L_skip
    movs	r6, #15
    ldrb	r2, [r5, #8]
    and	r6, r2
    cmp	r6, #1
    bne	.L_skip
    ldrb	r1, [r5, #9]
    add	r0, r5, #0
    bl	F_080616B8
    cmp	r0, #0
    beq	.L_skip
    bl	CleanupCardActions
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
    ldr	r0, =CARD_A_FEATHER_OF_THE_PHOENIX
    cmp	r1, r0
    beq	.L_skip_2
    cmp	r1, r0
    bgt	.L_skip_3
    sub	r0, #54
    cmp	r1, r0
    beq	.L_skip_2
    b	.L_skip_4
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_3:
    ldr	r0, =CARD_PHOENIX_WING_WIND_BLAST
    cmp	r1, r0
    beq	.L_skip_5
    add	r0, #163
    cmp	r1, r0
    beq	.L_skip_6
    b	.L_skip_4
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_2:
    ldrb	r0, [r5, #9]
    ldrb	r2, [r5, #0]
    lsl	r1, r2, #31
    lsr	r1, r1, #31
    lsl	r1, r1, #15
    b	.L_skip_7
.L_skip_5:
    ldrb	r0, [r5, #9]
    movs	r1, #33
.L_loop:
    bl	F_0800E158
.L_loop_2:
    lsl	r0, r0, #16
    cmp	r0, #0
.L_loop_3:
    bne	.L_skip_4
    ldrb	r0, [r5, #9]
.L_loop_4:
    ldrb	r2, [r5, #0]
    lsl	r1, r2, #31
.L_loop_5:
    lsr	r1, r1, #31
    and	r6, r1
.L_loop_6:
    lsl	r1, r6, #15
.L_skip_7:
    movs	r2, #16
.L_loop_7:
    orr	r1, r2
    ldrh	r5, [r5, #0]
.L_loop_8:
    lsl	r2, r5, #23
    lsr	r2, r2, #24
.L_loop_9:
    bl	SendCardToGraveyard
.L_loop_10:
    b	.L_skip_4
.L_skip_6:
    ldrb	r0, [r5, #9]
.L_loop_11:
    movs	r1, #33
    bl	F_0800E158
    lsl	r0, r0, #16
.L_loop_13:
    cmp	r0, #0
    bne	.L_skip_4
.L_loop_14:
    ldrb	r0, [r5, #9]
    ldrb	r2, [r5, #0]
.L_loop_15:
    lsl	r1, r2, #31
    lsr	r1, r1, #31
.L_loop_16:
    and	r6, r1
    lsl	r1, r6, #15
.L_loop_17:
    movs	r2, #32
    orr	r1, r2
.L_loop_18:
    ldrh	r5, [r5, #0]
    lsl	r2, r5, #23
.L_loop_19:
    lsr	r2, r2, #24
    bl	SendCardToGraveyard
.L_skip_4:
    bl	ProcessCardActions
.L_skip:
    movs	r0, #0
.L_loop_21:
    pop	{r4, r5, r6}
    pop	{r1}
.L_loop_22:
    bx	r1
    .hword 0x0000
.L_loop_23:
