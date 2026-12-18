.file "effectForgivingMaiden.S"
.thumb
EffectForgivingMaiden:
@ name: low confidence, shared by #5109; #5193; #5196; The Forgiving Maiden
    push	{r4, r5, r6, r7, lr}
    add	r6, r0, #0
    ldr	r0, =EffectContext
    ldr	r1, =0x000007C6
    add	r0, r0, r1
    ldrb	r5, [r0, #0]
    cmp	r5, #127
    beq	.L_skip
    cmp	r5, #127
    bgt	.L_skip_2
    cmp	r5, #126
    beq	.L_skip_3
    b	.L_skip_4
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_2:
    cmp	r5, #128
    beq	.L_skip_5
    b	.L_skip_4
.L_skip_5:
    ldrb	r1, [r6, #0]
    lsl	r0, r1, #31
    lsr	r0, r0, #31
    ldr	r7, =0x000013F5
    add	r1, r7, #0
    movs	r2, #0
    bl	F_0805AEB0
    cmp	r0, #0
    bne	.L_skip_6
    b	.L_skip_4
.L_skip_6:
    ldr	r4, =card_number_to_id
    ldr	r3, =PlayerDuelData
    ldrh	r6, [r6, #0]
    lsl	r2, r6, #23
    lsr	r1, r2, #24
    movs	r0, #127
    and	r0, r1
    lsl	r1, r0, #2
    add	r1, r1, r0
    lsl	r1, r1, #4
    lsr	r2, r2, #24
    and	r5, r2
    lsr	r2, r5, #7
    ldr	r0, =PLAYER_DUEL_DATA_SIZE
    mul	r0, r2
    add	r1, r1, r0
    add	r1, r1, r3
    ldrh	r1, [r1, #36]
    lsl	r0, r1, #17
    lsr	r0, r0, #16
    add	r0, r0, r4
    ldrh	r2, [r0, #0]
    ldr	r0, =CARD_ORD_5193
    cmp	r2, r0
    beq	.L_skip_7
    cmp	r2, r0
    bgt	.L_skip_8
    cmp	r2, r7
    beq	.L_skip_9
    b	.L_skip_4
    .ltorg
.L_skip_8:
    ldr	r0, =CARD_ORD_5196
    cmp	r2, r0
    beq	.L_skip_7
    add	r0, #11
    cmp	r2, r0
    beq	.L_skip_9
    b	.L_skip_4
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_7:
    ldr	r0, =str_select_monster_to_return_to_the_deck
    b	.L_skip_10
    .ltorg
.L_skip_9:
    ldr	r0, =str_select_monster_to_return_to_the_hand
.L_skip_10:
    bl	AskQuestion
    movs	r0, #127
    b	.L_return
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip:
    ldrb	r6, [r6, #0]
    lsl	r0, r6, #31
    lsr	r0, r0, #31
    ldr	r2, =0x000013F5
    movs	r1, #18
    movs	r3, #0
    bl	FusionSummonDialogue
    movs	r0, #126
    b	.L_return
    .ltorg
.L_skip_3:
    bl	CleanupCardActions
    ldr	r4, =card_number_to_id
    ldr	r3, =PlayerDuelData
    ldrh	r6, [r6, #0]
    lsl	r5, r6, #23
    lsr	r1, r5, #24
    movs	r0, #127
    and	r0, r1
    lsl	r1, r0, #2
    add	r1, r1, r0
    lsl	r1, r1, #4
    lsr	r2, r5, #24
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
    ldr	r0, =CARD_ORD_5193
    cmp	r1, r0
    beq	.L_skip_11
    cmp	r1, r0
    bgt	.L_skip_12
    sub	r0, #84
    b	.L_skip_13
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_12:
    ldr	r0, =CARD_ORD_5196
    cmp	r1, r0
    beq	.L_skip_14
    add	r0, #11
.L_skip_13:
    cmp	r1, r0
    beq	.L_skip_15
    b	.L_skip_4
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_11:
    ldr	r0, =DuelState
    ldr	r0, [r0, #36]
    lsl	r0, r0, #13
    lsr	r0, r0, #24
    lsr	r2, r5, #24
    movs	r1, #16
    b	.L_skip_16
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_14:
    ldr	r0, =DuelState
    ldr	r0, [r0, #36]
    lsl	r0, r0, #13
    lsr	r0, r0, #24
    lsr	r2, r5, #24
    movs	r1, #32
    b	.L_skip_16
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_15:
    ldr	r0, =DuelState
    ldr	r0, [r0, #36]
    lsl	r0, r0, #13
    lsr	r0, r0, #24
    lsr	r2, r5, #24
    movs	r1, #4
.L_skip_16:
    bl	SendCardToGraveyard
    bl	ProcessCardActions
    movs	r0, #120
    b	.L_return
    .ltorg
.L_skip_4:
    movs	r0, #0
.L_return:
    pop	{r4, r5, r6, r7}
    pop	{r1}
    bx	r1
