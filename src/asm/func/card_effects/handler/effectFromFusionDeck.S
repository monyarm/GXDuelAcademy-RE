.file "effectFromFusionDeck.S"
.thumb
EffectFromFusionDeck:
    push	{r4, r5, r6, r7, lr}
    sub	sp, #4
    add	r7, r0, #0
    movs	r0, #8
    ldrb	r1, [r7, #2]
    and	r0, r1
    lsl	r0, r0, #24
    lsr	r5, r0, #24
    cmp	r5, #0
    beq	.L_skip
    b	.L_skip_2
.L_skip:
    ldr	r0, =EffectContext
    ldr	r2, =0x000007C6
    add	r0, r0, r2
    ldrb	r6, [r0, #0]
    cmp	r6, #127
    beq	.L_skip_3
    cmp	r6, #127
    bgt	.L_skip_4
    cmp	r6, #126
    bne	.L_skip_5
    b	.L_skip_6
.L_skip_5:
    b	.L_skip_2
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_4:
    cmp	r6, #128
    beq	.L_skip_7
    b	.L_skip_2
.L_skip_7:
    ldr	r5, =PlayerDuelData
    ldrb	r1, [r7, #0]
    lsl	r0, r1, #31
    mov	ip, r0
    lsr	r0, r0, #31
    ldr	r4, =PLAYER_DUEL_DATA_SIZE
    mul	r0, r4
    add	r0, r0, r5
    ldrh	r0, [r0, #30]
    lsl	r0, r0, #21
    lsr	r0, r0, #25
    cmp	r0, #0
    bne	.L_skip_8
    b	.L_skip_2
.L_skip_8:
    movs	r0, #1
    and	r0, r1
    cmp	r0, #0
    beq	.L_skip_9
    ldrh	r7, [r7, #0]
    lsl	r2, r7, #23
    lsr	r1, r2, #24
    movs	r0, #127
    and	r0, r1
    lsl	r1, r0, #2
    add	r1, r1, r0
    lsl	r1, r1, #4
    lsr	r2, r2, #24
    and	r6, r2
    lsr	r0, r6, #7
    mul	r0, r4
    add	r1, r1, r0
    add	r1, r1, r5
    ldrh	r1, [r1, #36]
    lsl	r0, r1, #17
    lsr	r0, r0, #17
    movs	r1, #0
    bl	F_08072ECC
    cmp	r0, #0
    bne	.L_skip_10
    b	.L_skip_2
.L_skip_10:
    movs	r0, #126
    b	.L_skip_11
    .ltorg
.L_skip_9:
    ldr	r3, =card_number_to_id
    ldrh	r7, [r7, #0]
    lsl	r2, r7, #23
    lsr	r1, r2, #24
    movs	r0, #127
    and	r0, r1
    lsl	r1, r0, #2
    add	r1, r1, r0
    lsl	r1, r1, #4
    lsr	r2, r2, #24
    and	r6, r2
    lsr	r0, r6, #7
    mul	r0, r4
    add	r1, r1, r0
    add	r1, r1, r5
    ldrh	r1, [r1, #36]
    lsl	r0, r1, #17
    lsr	r0, r0, #16
    add	r0, r0, r3
    ldrh	r2, [r0, #0]
    ldr	r0, =CARD_CYBER_STEIN
    cmp	r2, r0
    beq	.L_skip_12
    add	r0, #86
    cmp	r2, r0
    beq	.L_skip_13
    b	.L_skip_2
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_12:
    mov	r1, ip
    lsr	r0, r1, #31
    bl	CountEmptyFieldSlots
    cmp	r0, #0
    bne	.L_skip_14
    b	.L_skip_2
.L_skip_14:
    ldr	r0, =str_select_monster_in_the_list_to_special_su_2
    b	.L_skip_15
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_13:
    ldr	r0, =str_select_monster_in_the_list_to_discard_to
.L_skip_15:
    bl	AskQuestion
    movs	r0, #127
    b	.L_skip_11
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_3:
    ldrb	r2, [r7, #0]
    lsl	r0, r2, #31
    lsr	r0, r0, #31
    ldr	r5, =card_number_to_id
    ldr	r4, =PlayerDuelData
    ldrh	r7, [r7, #0]
    lsl	r3, r7, #23
    lsr	r1, r3, #24
    and	r1, r6
    lsl	r2, r1, #2
    add	r2, r2, r1
    lsl	r2, r2, #4
    lsr	r3, r3, #24
    movs	r1, #128
    and	r1, r3
    lsl	r1, r1, #16
    lsr	r1, r1, #23
    ldr	r3, =PLAYER_DUEL_DATA_SIZE
    mul	r1, r3
    add	r2, r2, r1
    add	r2, r2, r4
    ldrh	r2, [r2, #36]
    lsl	r1, r2, #17
    lsr	r1, r1, #16
    add	r1, r1, r5
    ldrh	r2, [r1, #0]
    movs	r1, #18
    movs	r3, #0
    bl	FusionSummonDialogue
    movs	r0, #126
    b	.L_skip_11
    .ltorg
.L_skip_6:
    ldr	r4, =card_number_to_id
    ldr	r3, =PlayerDuelData
    ldrh	r0, [r7, #0]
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
    ldr	r0, =CARD_CYBER_STEIN
    cmp	r1, r0
    beq	.L_skip_16
    add	r0, #86
    cmp	r1, r0
    beq	.L_skip_17
    b	.L_skip_2
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_16:
    ldrb	r7, [r7, #0]
    lsl	r0, r7, #31
    lsr	r0, r0, #31
    ldr	r1, =DuelState
    ldr	r1, [r1, #36]
    lsl	r1, r1, #13
    lsr	r1, r1, #24
    str	r5, [sp, #0]
    movs	r2, #0
    movs	r3, #1
    bl	RecordMonsterSummon
    movs	r0, #100
    b	.L_skip_11
    .ltorg
.L_skip_17:
    bl	CleanupCardActions
    ldr	r0, =DuelState
    ldr	r0, [r0, #36]
    lsl	r0, r0, #13
    lsr	r0, r0, #24
    ldrb	r2, [r7, #0]
    lsl	r1, r2, #31
    movs	r2, #1
    lsr	r1, r1, #31
    lsl	r1, r1, #15
    orr	r1, r2
    ldrh	r7, [r7, #0]
    lsl	r2, r7, #23
    lsr	r2, r2, #24
    bl	SendCardToGraveyard
    bl	ProcessCardActions
    movs	r0, #100
    b	.L_skip_11
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_2:
    movs	r0, #0
.L_skip_11:
    add	sp, #4
    pop	{r4, r5, r6, r7}
    pop	{r1}
    bx	r1
    .hword 0x0000   @ pad to 4-byte boundary
