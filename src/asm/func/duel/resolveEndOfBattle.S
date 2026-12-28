.file "resolveEndOfBattle.S"
.thumb
ResolveEndOfBattle:
    push	{r4, r5, r6, r7, lr}
    mov	r7, sl
    mov	r6, r9
    mov	r5, r8
    push	{r5, r6, r7}
    add	r7, r0, #0
    bl	CleanupCardActions
    ldr	r3, =card_number_to_id
    ldr	r0, =Duelist
    mov	sl, r0
    ldr	r1, =BattleState
    mov	r9, r1
    ldr	r0, [r1, #0]
    lsl	r4, r0, #11
    lsr	r1, r4, #24
    movs	r5, #127
    add	r0, r5, #0
    and	r0, r1
    lsl	r1, r0, #2
    add	r1, r1, r0
    lsl	r1, r1, #4
    lsr	r2, r4, #24
    movs	r6, #128
    add	r0, r6, #0
    and	r0, r2
    lsl	r0, r0, #16
    lsr	r0, r0, #23
    ldr	r2, =DUELIST_SIZE
    mov	r8, r2
    mov	r2, r8
    mul	r2, r0
    add	r0, r2, #0
    add	r1, r1, r0
    add	r1, sl
    ldrh	r1, [r1, #36]
    lsl	r0, r1, #17
    lsr	r0, r0, #16
    add	r0, r0, r3
    ldrh	r1, [r0, #0]
    ldr	r0, =CARD_PENUMBRAL_SOLDIER_LADY
    cmp	r1, r0
    beq	.L_skip_3c
    cmp	r1, r0
    bgt	.L_skip_2_3c
    ldr	r0, =CARD_SPEAR_DRAGON
    cmp	r1, r0
    beq	.L_skip_3_3c
    cmp	r1, r0
    bgt	.L_skip_4_3c
    ldr	r0, =CARD_INSECT_SOLDIERS_OF_THE_SKY
    cmp	r1, r0
    beq	.L_skip_3c
    ldr	r0, =CARD_LUMINOUS_SOLDIER
    cmp	r1, r0
    beq	.L_skip_3c
    b	.L_skip_5_3c
    .ltorg
.L_skip_4_3c:
    ldr	r0, =CARD_GETSU_FUHMA
    cmp	r1, r0
    bne	.L_skip_6_3c
    b	.L_skip_7_3c
.L_skip_6_3c:
    add	r0, #1
    cmp	r1, r0
    bne	.L_skip_8_3c
    b	.L_skip_9_3c
.L_skip_8_3c:
    b	.L_skip_5_3c
    .ltorg
.L_skip_2_3c:
    ldr	r0, =CARD_MASTER_MONK
    cmp	r1, r0
    bgt	.L_skip_10_3c
    sub	r0, #1
    cmp	r1, r0
    blt	.L_skip_11_3c
    b	.L_skip_12_3c
.L_skip_11_3c:
    sub	r0, #129
    cmp	r1, r0
    bne	.L_skip_13_3c
    b	.L_skip_14_3c
.L_skip_13_3c:
    add	r0, #35
    cmp	r1, r0
    bne	.L_skip_15_3c
    b	.L_skip_12_3c
.L_skip_15_3c:
    b	.L_skip_5_3c
    .ltorg
.L_skip_10_3c:
    ldr	r0, =CARD_STEAMROID
    cmp	r1, r0
    bne	.L_skip_16_3c
    b	.L_skip_17_3c
.L_skip_16_3c:
    add	r0, #33
    cmp	r1, r0
    bne	.L_skip_18_3c
    b	.L_skip_14_3c
.L_skip_18_3c:
    b	.L_skip_5_3c
    .ltorg
.L_skip_3c:
    ldr	r4, =BattleState
    ldr	r0, [r4, #0]
    lsl	r0, r0, #11
    lsr	r0, r0, #24
    movs	r1, #14
    bl	TestCardFlagAt
    lsl	r0, r0, #16
    cmp	r0, #0
    bne	.L_skip_19_3c
    b	.L_skip_5_3c
.L_skip_19_3c:
    movs	r0, #60
    cmp	r7, #0
    beq	.L_skip_20_3c
    ldr	r0, =ACTION_PLAYER_1 | ACTION_CLEAR_CARD_FLAG
.L_skip_20_3c:
    ldr	r1, [r4, #0]
    lsl	r1, r1, #11
    lsr	r1, r1, #24
    movs	r2, #14
    bl	QueueActionParams
    movs	r0, #1
    cmp	r7, #0
    beq	.L_skip_21_3c
    ldr	r0, =ACTION_PLAYER_1 | ACTION_REFRESH_SELECTED_CARD
.L_skip_21_3c:
    ldr	r1, [r4, #0]
    b	.L_skip_22_3c
    .ltorg
.L_skip_3_3c:
    lsl	r0, r7, #1
    add	r0, r0, r7
    lsl	r0, r0, #3
    add	r0, r9
    add	r0, #36
    ldrb	r0, [r0, #0]
    lsl	r0, r0, #31
    cmp	r0, #0
    beq	.L_skip_23_3c
    b	.L_skip_5_3c
.L_skip_23_3c:
    lsr	r1, r4, #24
    add	r0, r5, #0
    and	r0, r1
    lsl	r1, r0, #2
    add	r1, r1, r0
    lsl	r1, r1, #4
    lsr	r2, r4, #24
    add	r0, r6, #0
    and	r0, r2
    lsl	r0, r0, #16
    lsr	r0, r0, #23
    mov	r3, r8
    mul	r3, r0
    add	r0, r3, #0
    add	r1, r1, r0
    add	r1, sl
    ldr	r1, [r1, #48]
    lsl	r1, r1, #12
    lsr	r1, r1, #24
    add	r0, r5, #0
    and	r0, r1
    cmp	r0, #0
    beq	.L_skip_24_3c
    b	.L_skip_5_3c
.L_skip_24_3c:
    add	r1, r2, #0
    add	r0, r5, #0
    and	r0, r1
    lsl	r1, r0, #2
    add	r1, r1, r0
    lsl	r1, r1, #4
    add	r0, r6, #0
    and	r0, r2
    lsl	r0, r0, #16
    lsr	r0, r0, #23
    mov	r2, r8
    mul	r2, r0
    add	r0, r2, #0
    add	r1, r1, r0
    add	r1, sl
    add	r1, #51
    ldrb	r1, [r1, #0]
    lsl	r0, r1, #26
    cmp	r0, #0
    bge	.L_skip_25_3c
    b	.L_skip_5_3c
.L_skip_25_3c:
    lsr	r1, r4, #24
    add	r0, r7, #0
    bl	QueueHighlightCard
    mov	r3, r9
    ldr	r1, [r3, #0]
    lsl	r1, r1, #11
    lsr	r1, r1, #24
    add	r0, r7, #0
    movs	r2, #0
    movs	r3, #0
    bl	ChangeBattlePosition
    b	.L_skip_5_3c
.L_skip_7_3c:
    movs	r0, #1
    mov	r1, r9
    ldrb	r1, [r1, #0]
    and	r0, r1
    cmp	r0, #0
    beq	.L_skip_26_3c
    b	.L_skip_27_3c
.L_skip_26_3c:
    mov	r2, r9
    ldrh	r2, [r2, #2]
    lsl	r3, r2, #19
    lsr	r1, r3, #24
    add	r0, r5, #0
    and	r0, r1
    lsl	r1, r0, #2
    add	r1, r1, r0
    lsl	r1, r1, #4
    lsr	r2, r3, #24
    add	r0, r6, #0
    and	r0, r2
    lsl	r0, r0, #16
    lsr	r0, r0, #23
    mov	r2, r8
    mul	r2, r0
    add	r0, r2, #0
    add	r1, r1, r0
    add	r1, sl
    add	r1, #48
    ldrb	r1, [r1, #0]
    lsl	r0, r1, #27
    lsr	r0, r0, #27
    cmp	r0, #3
    ble	.L_skip_28_3c
    b	.L_skip_5_3c
.L_skip_28_3c:
    cmp	r0, #2
    bge	.L_skip_29_3c
    b	.L_skip_5_3c
.L_skip_29_3c:
    lsr	r1, r3, #24
    add	r0, r5, #0
    and	r0, r1
    lsl	r1, r0, #2
    add	r1, r1, r0
    lsl	r1, r1, #4
    lsr	r2, r3, #24
    add	r0, r6, #0
    and	r0, r2
    lsl	r0, r0, #16
    lsr	r0, r0, #23
    mov	r3, r8
    mul	r3, r0
    add	r0, r3, #0
    add	r1, r1, r0
    add	r1, sl
    ldr	r1, [r1, #48]
    lsl	r1, r1, #12
    lsr	r1, r1, #24
    add	r0, r5, #0
    and	r0, r1
    cmp	r0, #0
    beq	.L_skip_30_3c
    b	.L_skip_5_3c
.L_skip_30_3c:
    lsr	r1, r4, #24
    add	r0, r7, #0
    bl	QueueShowSummonFromHand
    mov	r4, r9
    ldrh	r4, [r4, #2]
    lsl	r0, r4, #19
    lsr	r0, r0, #24
    movs	r2, #1
    add	r1, r7, #0
    and	r1, r2
    lsl	r1, r1, #15
    movs	r2, #65
    orr	r1, r2
    mov	r3, r9
    b	.L_skip_31_3c
.L_skip_9_3c:
    movs	r0, #1
    mov	r1, r9
    ldrb	r1, [r1, #0]
    and	r0, r1
    cmp	r0, #0
    beq	.L_skip_32_3c
    b	.L_skip_27_3c
.L_skip_32_3c:
    mov	r2, r9
    ldrh	r2, [r2, #2]
    lsl	r3, r2, #19
    lsr	r1, r3, #24
    add	r0, r5, #0
    and	r0, r1
    lsl	r1, r0, #2
    add	r1, r1, r0
    lsl	r1, r1, #4
    lsr	r2, r3, #24
    add	r0, r6, #0
    and	r0, r2
    lsl	r0, r0, #16
    lsr	r0, r0, #23
    mov	r2, r8
    mul	r2, r0
    add	r0, r2, #0
    add	r1, r1, r0
    add	r1, sl
    add	r1, #48
    ldrb	r1, [r1, #0]
    lsl	r0, r1, #27
    lsr	r0, r0, #27
    cmp	r0, #15
    beq	.L_skip_33_3c
    cmp	r0, #18
    beq	.L_skip_33_3c
    b	.L_skip_5_3c
.L_skip_33_3c:
    lsr	r1, r3, #24
    add	r0, r5, #0
    and	r0, r1
    lsl	r1, r0, #2
    add	r1, r1, r0
    lsl	r1, r1, #4
    lsr	r2, r3, #24
    add	r0, r6, #0
    and	r0, r2
    lsl	r0, r0, #16
    lsr	r0, r0, #23
    mov	r3, r8
    mul	r3, r0
    add	r0, r3, #0
    add	r1, r1, r0
    add	r1, sl
    ldr	r1, [r1, #48]
    lsl	r1, r1, #12
    lsr	r1, r1, #24
    add	r0, r5, #0
    and	r0, r1
    cmp	r0, #0
    beq	.L_skip_34_3c
    b	.L_skip_5_3c
.L_skip_34_3c:
    lsr	r1, r4, #24
    add	r0, r7, #0
    bl	QueueShowSummonFromHand
    mov	r4, r9
    ldrh	r4, [r4, #2]
    lsl	r0, r4, #19
    lsr	r0, r0, #24
    movs	r2, #1
    add	r1, r7, #0
    and	r1, r2
    lsl	r1, r1, #15
    movs	r2, #65
    orr	r1, r2
    mov	r3, r9
    b	.L_skip_31_3c
.L_loop_3c:
    add	r0, r7, #0
    add	r1, r3, #0
    bl	QueueShowSummonFromHand
    b	.L_skip_35_3c
.L_skip_12_3c:
    ldr	r1, =BattleState
    movs	r0, #1
    ldrb	r4, [r1, #0]
    and	r0, r4
    cmp	r0, #0
    beq	.L_skip_36_3c
    b	.L_skip_27_3c
.L_skip_36_3c:
    ldr	r5, =Duelist
    ldr	r4, =DUELIST_SIZE
    add	r0, r7, #0
    mul	r0, r4
    add	r0, r0, r5
    ldr	r2, =Duelist_deck_devastation_virus_turns
    add	r0, r0, r2
    ldrb	r0, [r0, #0]
    lsl	r0, r0, #27
    cmp	r0, #0
    blt	.L_skip_37_3c
    b	.L_skip_5_3c
.L_skip_37_3c:
    ldrh	r1, [r1, #2]
    lsl	r2, r1, #19
    lsr	r1, r2, #24
    movs	r3, #127
    add	r0, r3, #0
    and	r0, r1
    lsl	r1, r0, #2
    add	r1, r1, r0
    lsl	r1, r1, #4
    lsr	r2, r2, #24
    movs	r0, #128
    and	r0, r2
    lsl	r0, r0, #16
    lsr	r0, r0, #23
    mul	r0, r4
    add	r1, r1, r0
    add	r1, r1, r5
    ldr	r0, [r1, #48]
    lsl	r0, r0, #12
    lsr	r0, r0, #24
    and	r3, r0
    cmp	r3, #0
    beq	.L_skip_38_3c
    b	.L_skip_5_3c
.L_skip_38_3c:
    movs	r4, #0
    ldr	r3, =card_number_to_id
    mov	r8, r3
    add	r6, r5, #0
    ldr	r5, =CARD_KAMINOTE_BLOW
.L_loop_2_3c:
    add	r0, r7, #0
    movs	r1, #5
    add	r2, r4, #0
    bl	GetCardLocationAtSlot
    add	r3, r0, #0
    cmp	r3, #255
    beq	.L_skip_39_3c
    movs	r0, #127
    and	r0, r3
    lsl	r1, r0, #2
    add	r1, r1, r0
    lsl	r1, r1, #4
    movs	r0, #128
    and	r0, r3
    asr	r0, r0, #7
    ldr	r2, =DUELIST_SIZE
    mul	r0, r2
    add	r1, r1, r0
    add	r1, r1, r6
    ldrh	r1, [r1, #36]
    lsl	r0, r1, #17
    lsr	r0, r0, #16
    add	r0, r8
    ldrh	r0, [r0, #0]
    cmp	r0, r5
    beq	.L_loop_3c
.L_skip_39_3c:
    add	r4, #1
    cmp	r4, #4
    ble	.L_loop_2_3c
.L_skip_35_3c:
    ldr	r3, =BattleState
    ldrh	r4, [r3, #2]
    lsl	r0, r4, #19
    lsr	r0, r0, #24
    movs	r2, #1
    add	r1, r7, #0
    and	r1, r2
    lsl	r1, r1, #15
    movs	r2, #65
    orr	r1, r2
.L_skip_31_3c:
    ldr	r2, [r3, #0]
    lsl	r2, r2, #11
    lsr	r2, r2, #24
    bl	SendCardToGraveyard
    b	.L_skip_5_3c
    .ltorg
.L_skip_14_3c:
    ldr	r0, =Duelist
    mov	r8, r0
    ldr	r1, =BattleState
    mov	r9, r1
    ldr	r0, [r1, #0]
    lsl	r3, r0, #11
    lsr	r1, r3, #24
    movs	r4, #127
    add	r0, r4, #0
    and	r0, r1
    lsl	r1, r0, #2
    add	r1, r1, r0
    lsl	r1, r1, #4
    lsr	r2, r3, #24
    movs	r6, #128
    add	r0, r6, #0
    and	r0, r2
    lsl	r0, r0, #16
    lsr	r0, r0, #23
    ldr	r5, =DUELIST_SIZE
    mul	r0, r5
    add	r1, r1, r0
    add	r1, r8
    ldr	r1, [r1, #48]
    lsl	r1, r1, #12
    lsr	r1, r1, #24
    add	r0, r4, #0
    and	r0, r1
    cmp	r0, #0
    bne	.L_skip_5_3c
    add	r1, r2, #0
    add	r0, r4, #0
    and	r0, r1
    lsl	r1, r0, #2
    add	r1, r1, r0
    lsl	r1, r1, #4
    add	r0, r6, #0
    and	r0, r2
    lsl	r0, r0, #16
    lsr	r0, r0, #23
    mul	r0, r5
    add	r1, r1, r0
    add	r1, r8
    add	r1, #58
    ldrb	r0, [r1, #0]
    cmp	r0, #0
    beq	.L_skip_40_3c
    movs	r0, #65
    cmp	r7, #0
    beq	.L_skip_41_3c
    ldr	r0, =ACTION_PLAYER_1 | ACTION_DECREMENT_TURN_COUNTER
.L_skip_41_3c:
    lsr	r1, r3, #24
    bl	QueueActionParam
    movs	r0, #1
    cmp	r7, #0
    beq	.L_skip_42_3c
    ldr	r0, =ACTION_PLAYER_1 | ACTION_REFRESH_SELECTED_CARD
.L_skip_42_3c:
    mov	r2, r9
    ldr	r1, [r2, #0]
.L_skip_22_3c:
    lsl	r1, r1, #11
    lsr	r1, r1, #24
    bl	QueueActionParam
    b	.L_skip_5_3c
    .ltorg
.L_skip_40_3c:
    lsr	r0, r3, #24
    movs	r2, #1
    add	r1, r7, #0
    and	r1, r2
    lsl	r1, r1, #15
    movs	r2, #65
    orr	r1, r2
    add	r2, r0, #0
    bl	SendCardToGraveyard
    b	.L_skip_5_3c
.L_skip_17_3c:
    movs	r0, #60
    cmp	r7, #0
    beq	.L_skip_43_3c
    ldr	r0, =ACTION_PLAYER_1 | ACTION_CLEAR_CARD_FLAG
.L_skip_43_3c:
    lsr	r1, r4, #24
    movs	r2, #27
    bl	QueueActionParams
    movs	r0, #1
    cmp	r7, #0
    beq	.L_skip_44_3c
    ldr	r0, =ACTION_PLAYER_1 | ACTION_REFRESH_SELECTED_CARD
.L_skip_44_3c:
    mov	r3, r9
    ldr	r1, [r3, #0]
    lsl	r1, r1, #11
    lsr	r1, r1, #24
    bl	QueueActionParam
.L_skip_5_3c:
    ldr	r1, =BattleState
    movs	r0, #1
    ldrb	r4, [r1, #0]
    and	r0, r4
    mov	sl, r1
    cmp	r0, #0
    beq	.L_skip_45_3c
    b	.L_skip_27_3c
.L_skip_45_3c:
    ldr	r4, =card_number_to_id
    ldr	r3, =Duelist
    ldrh	r0, [r1, #2]
    lsl	r0, r0, #19
    mov	r8, r0
    lsr	r1, r0, #24
    movs	r5, #127
    add	r0, r5, #0
    and	r0, r1
    lsl	r1, r0, #2
    add	r1, r1, r0
    lsl	r1, r1, #4
    mov	r0, r8
    lsr	r2, r0, #24
    movs	r0, #128
    mov	r9, r0
    and	r0, r2
    lsl	r0, r0, #16
    lsr	r0, r0, #23
    ldr	r2, =DUELIST_SIZE
    mov	ip, r2
    mov	r2, ip
    mul	r2, r0
    add	r0, r2, #0
    add	r1, r1, r0
    add	r1, r1, r3
    ldrh	r1, [r1, #36]
    lsl	r0, r1, #17
    lsr	r0, r0, #16
    add	r0, r0, r4
    ldrh	r1, [r0, #0]
    ldr	r0, =CARD_BIG_CORE
    add	r6, r3, #0
    cmp	r1, r0
    bne	.L_skip_46_3c
    b	.L_skip_47_3c
.L_skip_46_3c:
    cmp	r1, r0
    bgt	.L_skip_48_3c
    ldr	r0, =CARD_GETSU_FUHMA
    cmp	r1, r0
    bne	.L_skip_49_3c
    b	.L_skip_50_3c
.L_skip_49_3c:
    cmp	r1, r0
    bgt	.L_skip_51_3c
    ldr	r0, =CARD_ORD_4764
    cmp	r1, r0
    beq	.L_skip_52_3c
    add	r0, #251
    b	.L_skip_53_3c
    .ltorg
.L_skip_51_3c:
    ldr	r0, =CARD_RYU_KOKKI
    cmp	r1, r0
    bne	.L_skip_54_3c
    b	.L_skip_55_3c
.L_skip_54_3c:
    add	r0, #223
.L_skip_53_3c:
    cmp	r1, r0
    beq	.L_skip_56_3c
    b	.L_skip_27_3c
    .ltorg
.L_skip_48_3c:
    ldr	r0, =CARD_MASTER_MONK
    cmp	r1, r0
    bgt	.L_skip_57_3c
    sub	r0, #1
    cmp	r1, r0
    blt	.L_skip_58_3c
    b	.L_skip_59_3c
.L_skip_58_3c:
    sub	r0, #94
    cmp	r1, r0
    bne	.L_skip_60_3c
    b	.L_skip_59_3c
.L_skip_60_3c:
    b	.L_skip_27_3c
    .ltorg
.L_skip_57_3c:
    ldr	r0, =CARD_B_E_S_CRYSTAL_CORE
    cmp	r1, r0
    bne	.L_skip_61_3c
    b	.L_skip_47_3c
.L_skip_61_3c:
    cmp	r1, r0
    bgt	.L_skip_62_3c
    sub	r0, #33
    cmp	r1, r0
    bne	.L_skip_63_3c
    b	.L_skip_64_3c
.L_skip_63_3c:
    b	.L_skip_27_3c
    .ltorg
.L_skip_62_3c:
    ldr	r0, =CARD_GIANT_KOZAKY
    cmp	r1, r0
    bne	.L_skip_65_3c
    b	.L_skip_66_3c
.L_skip_65_3c:
    b	.L_skip_27_3c
    .ltorg
.L_skip_56_3c:
    mov	r3, sl
    ldrh	r3, [r3, #2]
    lsl	r0, r3, #19
    lsr	r0, r0, #24
    movs	r1, #14
    bl	TestCardFlagAt
    lsl	r0, r0, #16
    cmp	r0, #0
    bne	.L_skip_67_3c
    b	.L_skip_27_3c
.L_skip_67_3c:
    movs	r0, #60
    cmp	r7, #1
    beq	.L_skip_68_3c
    ldr	r0, =ACTION_PLAYER_1 | ACTION_CLEAR_CARD_FLAG
.L_skip_68_3c:
    mov	r4, sl
    ldrh	r4, [r4, #2]
    lsl	r1, r4, #19
    lsr	r1, r1, #24
    movs	r2, #14
    bl	QueueActionParams
    movs	r0, #1
    cmp	r7, #1
    beq	.L_skip_69_3c
    ldr	r0, =ACTION_PLAYER_1 | ACTION_REFRESH_SELECTED_CARD
.L_skip_69_3c:
    mov	r2, sl
    ldrh	r2, [r2, #2]
    lsl	r1, r2, #19
    b	.L_skip_70_3c
    .ltorg
.L_skip_52_3c:
    movs	r4, #1
    sub	r3, r4, r7
    lsl	r0, r3, #1
    add	r0, r0, r3
    lsl	r0, r0, #3
    mov	r1, sl
    add	r4, r0, r1
    add	r0, r4, #0
    add	r0, #36
    ldrb	r0, [r0, #0]
    lsl	r0, r0, #31
    cmp	r0, #0
    beq	.L_skip_71_3c
    b	.L_skip_27_3c
.L_skip_71_3c:
    movs	r1, #127
    ldrb	r2, [r4, #16]
    add	r0, r2, #0
    and	r0, r1
    lsl	r1, r0, #2
    add	r1, r1, r0
    lsl	r1, r1, #4
    movs	r0, #128
    and	r2, r0
    lsl	r2, r2, #24
    lsr	r2, r2, #31
    mov	r0, ip
    mul	r0, r2
    add	r1, r1, r0
    add	r1, r1, r6
    add	r1, #51
    ldrb	r1, [r1, #0]
    lsl	r0, r1, #26
    cmp	r0, #0
    blt	.L_skip_72_3c
    b	.L_skip_27_3c
.L_skip_72_3c:
    mov	r2, r8
    lsr	r1, r2, #24
    add	r0, r3, #0
    bl	QueueHighlightCard
    ldrb	r1, [r4, #16]
    add	r0, r7, #0
    movs	r2, #0
    movs	r3, #0
    bl	ChangeBattlePosition
    b	.L_skip_27_3c
.L_skip_50_3c:
    mov	r3, sl
    ldr	r0, [r3, #0]
    lsl	r3, r0, #11
    lsr	r1, r3, #24
    add	r0, r5, #0
    and	r0, r1
    lsl	r1, r0, #2
    add	r1, r1, r0
    lsl	r1, r1, #4
    lsr	r2, r3, #24
    mov	r0, r9
    and	r0, r2
    lsl	r0, r0, #16
    lsr	r0, r0, #23
    mov	r4, ip
    mul	r4, r0
    add	r0, r4, #0
    add	r1, r1, r0
    add	r1, r1, r6
    add	r1, #48
    ldrb	r1, [r1, #0]
    lsl	r0, r1, #27
    lsr	r0, r0, #27
    cmp	r0, #3
    ble	.L_skip_73_3c
    b	.L_skip_27_3c
.L_skip_73_3c:
    cmp	r0, #2
    bge	.L_skip_74_3c
    b	.L_skip_27_3c
.L_skip_74_3c:
    add	r1, r2, #0
    add	r0, r5, #0
    and	r0, r1
    lsl	r1, r0, #2
    add	r1, r1, r0
    lsl	r1, r1, #4
    mov	r0, r9
    and	r0, r2
    lsl	r0, r0, #16
    lsr	r0, r0, #23
    mov	r2, ip
    mul	r2, r0
    add	r0, r2, #0
    add	r1, r1, r0
    add	r1, r1, r6
    ldr	r1, [r1, #48]
    lsl	r1, r1, #12
    lsr	r1, r1, #24
    add	r0, r5, #0
    and	r0, r1
    cmp	r0, #0
    beq	.L_skip_75_3c
    b	.L_skip_27_3c
.L_skip_75_3c:
    mov	r3, r8
    lsr	r1, r3, #24
    add	r0, r7, #0
    bl	QueueShowSummonFromHand
    mov	r4, sl
    ldr	r0, [r4, #0]
    lsl	r0, r0, #11
    lsr	r0, r0, #24
    movs	r2, #1
    sub	r1, r2, r7
    and	r1, r2
    lsl	r1, r1, #15
    movs	r2, #65
    orr	r1, r2
    ldrh	r3, [r4, #2]
    b	.L_skip_76_3c
.L_skip_55_3c:
    mov	r4, sl
    ldr	r0, [r4, #0]
    lsl	r3, r0, #11
    lsr	r1, r3, #24
    add	r0, r5, #0
    and	r0, r1
    lsl	r1, r0, #2
    add	r1, r1, r0
    lsl	r1, r1, #4
    lsr	r2, r3, #24
    mov	r0, r9
    and	r0, r2
    lsl	r0, r0, #16
    lsr	r0, r0, #23
    mov	r2, ip
    mul	r2, r0
    add	r0, r2, #0
    add	r1, r1, r0
    add	r1, r1, r6
    add	r1, #48
    ldrb	r1, [r1, #0]
    lsl	r0, r1, #27
    lsr	r0, r0, #27
    cmp	r0, #15
    beq	.L_skip_77_3c
    cmp	r0, #18
    beq	.L_skip_77_3c
    b	.L_skip_27_3c
.L_skip_77_3c:
    lsr	r1, r3, #24
    add	r0, r5, #0
    and	r0, r1
    lsl	r1, r0, #2
    add	r1, r1, r0
    lsl	r1, r1, #4
    lsr	r2, r3, #24
    mov	r0, r9
    and	r0, r2
    lsl	r0, r0, #16
    lsr	r0, r0, #23
    mov	r3, ip
    mul	r3, r0
    add	r0, r3, #0
    add	r1, r1, r0
    add	r1, r1, r6
    ldr	r1, [r1, #48]
    lsl	r1, r1, #12
    lsr	r1, r1, #24
    add	r0, r5, #0
    and	r0, r1
    cmp	r0, #0
    beq	.L_skip_78_3c
    b	.L_skip_27_3c
.L_skip_78_3c:
    mov	r4, r8
    lsr	r1, r4, #24
    add	r0, r7, #0
    bl	QueueShowSummonFromHand
    mov	r1, sl
    ldr	r0, [r1, #0]
    lsl	r0, r0, #11
    lsr	r0, r0, #24
    movs	r2, #1
    sub	r1, r2, r7
    and	r1, r2
    lsl	r1, r1, #15
    movs	r2, #65
    orr	r1, r2
    mov	r3, sl
    ldrh	r3, [r3, #2]
.L_skip_76_3c:
    lsl	r2, r3, #19
    lsr	r2, r2, #24
    bl	SendCardToGraveyard
    b	.L_skip_27_3c
.L_skip_47_3c:
    mov	r4, sl
    ldrh	r4, [r4, #2]
    lsl	r3, r4, #19
    lsr	r1, r3, #24
    movs	r4, #127
    add	r0, r4, #0
    and	r0, r1
    lsl	r1, r0, #2
    add	r1, r1, r0
    lsl	r1, r1, #4
    lsr	r2, r3, #24
    movs	r0, #128
    mov	r8, r0
    and	r0, r2
    lsl	r0, r0, #16
    lsr	r0, r0, #23
    ldr	r5, =DUELIST_SIZE
    mul	r0, r5
    add	r1, r1, r0
    add	r1, r1, r6
    ldr	r1, [r1, #48]
    lsl	r1, r1, #12
    lsr	r1, r1, #24
    add	r0, r4, #0
    and	r0, r1
    cmp	r0, #0
    beq	.L_skip_79_3c
    b	.L_skip_27_3c
.L_skip_79_3c:
    add	r1, r2, #0
    add	r0, r4, #0
    and	r0, r1
    lsl	r1, r0, #2
    add	r1, r1, r0
    lsl	r1, r1, #4
    mov	r0, r8
    and	r0, r2
    lsl	r0, r0, #16
    lsr	r0, r0, #23
    mul	r0, r5
    add	r1, r1, r0
    add	r1, r1, r6
    add	r1, #58
    ldrb	r0, [r1, #0]
    cmp	r0, #0
    beq	.L_skip_80_3c
    movs	r0, #65
    cmp	r7, #1
    beq	.L_skip_81_3c
    ldr	r0, =ACTION_PLAYER_1 | ACTION_DECREMENT_TURN_COUNTER
.L_skip_81_3c:
    lsr	r1, r3, #24
    bl	QueueActionParam
    movs	r0, #1
    cmp	r7, #1
    beq	.L_skip_82_3c
    ldr	r0, =ACTION_PLAYER_1 | ACTION_REFRESH_SELECTED_CARD
.L_skip_82_3c:
    mov	r2, sl
    ldrh	r2, [r2, #2]
    lsl	r1, r2, #19
    b	.L_skip_70_3c
    .ltorg
.L_skip_80_3c:
    lsr	r0, r3, #24
    movs	r2, #1
    sub	r1, r2, r7
    and	r1, r2
    lsl	r1, r1, #15
    movs	r2, #65
    orr	r1, r2
    b	.L_skip_83_3c
.L_loop_3_3c:
    add	r0, r7, #0
    add	r1, r3, #0
    bl	QueueShowSummonFromHand
    b	.L_skip_84_3c
.L_skip_59_3c:
    movs	r0, #1
    sub	r0, r0, r7
    ldr	r4, =DUELIST_SIZE
    mul	r0, r4
    add	r0, r0, r6
    ldr	r3, =Duelist_deck_devastation_virus_turns
    add	r0, r0, r3
    ldrb	r0, [r0, #0]
    lsl	r0, r0, #27
    cmp	r0, #0
    blt	.L_skip_85_3c
    b	.L_skip_27_3c
.L_skip_85_3c:
    mov	r0, sl
    ldr	r2, [r0, #0]
    lsl	r2, r2, #11
    lsr	r1, r2, #24
    movs	r3, #127
    add	r0, r3, #0
    and	r0, r1
    lsl	r1, r0, #2
    add	r1, r1, r0
    lsl	r1, r1, #4
    lsr	r2, r2, #24
    movs	r0, #128
    and	r0, r2
    lsl	r0, r0, #16
    lsr	r0, r0, #23
    mul	r0, r4
    add	r1, r1, r0
    add	r1, r1, r6
    ldr	r0, [r1, #48]
    lsl	r0, r0, #12
    lsr	r0, r0, #24
    and	r3, r0
    cmp	r3, #0
    beq	.L_skip_86_3c
    b	.L_skip_27_3c
.L_skip_86_3c:
    movs	r4, #0
    ldr	r1, =card_number_to_id
    mov	r8, r1
    ldr	r5, =CARD_KAMINOTE_BLOW
.L_loop_4_3c:
    add	r0, r7, #0
    movs	r1, #5
    add	r2, r4, #0
    bl	GetCardLocationAtSlot
    add	r3, r0, #0
    cmp	r3, #255
    beq	.L_skip_87_3c
    movs	r0, #127
    and	r0, r3
    lsl	r1, r0, #2
    add	r1, r1, r0
    lsl	r1, r1, #4
    movs	r0, #128
    and	r0, r3
    asr	r0, r0, #7
    ldr	r2, =DUELIST_SIZE
    mul	r0, r2
    add	r1, r1, r0
    add	r1, r1, r6
    ldrh	r1, [r1, #36]
    lsl	r0, r1, #17
    lsr	r0, r0, #16
    add	r0, r8
    ldrh	r0, [r0, #0]
    cmp	r0, r5
    beq	.L_loop_3_3c
.L_skip_87_3c:
    add	r4, #1
    cmp	r4, #4
    ble	.L_loop_4_3c
.L_skip_84_3c:
    ldr	r0, =BattleState
    ldrh	r0, [r0, #2]
    lsl	r2, r0, #19
    lsr	r0, r2, #24
    movs	r3, #1
    sub	r1, r3, r7
    and	r1, r3
    lsl	r1, r1, #15
    movs	r3, #65
    orr	r1, r3
.L_skip_83_3c:
    add	r2, r0, #0
    bl	SendCardToGraveyard
    b	.L_skip_27_3c
    .ltorg
.L_skip_64_3c:
    movs	r0, #60
    cmp	r7, #1
    beq	.L_skip_88_3c
    ldr	r0, =ACTION_PLAYER_1 | ACTION_CLEAR_CARD_FLAG
.L_skip_88_3c:
    mov	r2, r8
    lsr	r1, r2, #24
    movs	r2, #28
    bl	QueueActionParams
    movs	r0, #1
    cmp	r7, #1
    beq	.L_skip_89_3c
    ldr	r0, =ACTION_PLAYER_1 | ACTION_REFRESH_SELECTED_CARD
.L_skip_89_3c:
    mov	r3, sl
    ldrh	r3, [r3, #2]
    lsl	r1, r3, #19
.L_skip_70_3c:
    lsr	r1, r1, #24
    bl	QueueActionParam
    b	.L_skip_27_3c
    .ltorg
.L_skip_66_3c:
    movs	r6, #1
    movs	r4, #0
.L_loop_6_3c:
    movs	r5, #0
    add	r0, r4, #1
    mov	ip, r0
    cmp	r6, #0
    beq	.L_skip_90_3c
    ldr	r1, =Duelist
    mov	r8, r1
    ldr	r2, =card_number_to_id
    mov	r9, r2
    movs	r0, #11
    add	r1, r4, #0
    mul	r1, r0
    ldr	r0, =TargetSelect - Duelist
    add	r0, r8
    add	r3, r1, r0
.L_loop_5_3c:
    ldrb	r2, [r3, #0]
    cmp	r2, #255
    beq	.L_skip_91_3c
    movs	r1, #127
    and	r1, r2
    add	r0, r1, #0
    sub	r0, #100
    cmp	r0, #26
    bls	.L_skip_91_3c
    lsl	r0, r1, #2
    add	r0, r0, r1
    lsl	r0, r0, #4
    lsr	r2, r2, #7
    ldr	r1, =DUELIST_SIZE
    mul	r1, r2
    add	r0, r0, r1
    mov	r4, r8
    add	r2, r0, r4
    add	r0, r2, #0
    add	r0, #51
    ldrb	r0, [r0, #0]
    lsl	r0, r0, #27
    cmp	r0, #0
    bge	.L_skip_91_3c
    ldrh	r2, [r2, #36]
    lsl	r0, r2, #17
    lsr	r0, r0, #16
    add	r0, r9
    ldr	r1, =CARD_KOZAKY
    ldrh	r0, [r0, #0]
    cmp	r0, r1
    bne	.L_skip_91_3c
    movs	r6, #0
.L_skip_91_3c:
    add	r3, #1
    add	r5, #1
    cmp	r5, #4
    bgt	.L_skip_90_3c
    cmp	r6, #0
    bne	.L_loop_5_3c
.L_skip_90_3c:
    mov	r4, ip
    cmp	r4, #1
    bgt	.L_skip_92_3c
    cmp	r6, #0
    bne	.L_loop_6_3c
.L_skip_92_3c:
    cmp	r6, #0
    beq	.L_skip_27_3c
    mov	r0, sl
    ldrh	r0, [r0, #2]
    lsl	r2, r0, #19
    lsr	r0, r2, #24
    movs	r3, #1
    sub	r1, r3, r7
    and	r1, r3
    lsl	r1, r1, #15
    movs	r3, #65
    orr	r1, r3
    add	r2, r0, #0
    bl	SendCardToGraveyard
.L_skip_27_3c:
    bl	ProcessCardActions
    movs	r0, #1
    pop	{r3, r4, r5}
    mov	r8, r3
    mov	r9, r4
    mov	sl, r5
    pop	{r4, r5, r6, r7}
    pop	{r1}
    bx	r1
    .ltorg
