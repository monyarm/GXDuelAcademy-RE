.file "resolveBattleDestruction.S"
.thumb
ResolveBattleDestruction:
    push	{r4, r5, r6, r7, lr}
    mov	r7, sl
    mov	r6, r9
    mov	r5, r8
    push	{r5, r6, r7}
    sub	sp, #24
    add	r7, r0, #0
    ldr	r6, =BattleState
    ldrb	r0, [r6, #11]
    cmp	r0, #1
    bne	.L_skip
    bl	.L_far
.L_skip:
    cmp	r0, #1
    bgt	.L_skip_2
    cmp	r0, #0
    beq	.L_skip_3
    bl	.L_return_1
    .ltorg
.L_skip_2:
    cmp	r0, #2
    bne	.L_skip_4
    bl	.L_far_2
.L_skip_4:
    bl	.L_return_1
.L_skip_3:
    ldrb	r1, [r6, #0]
    movs	r0, #2
    and	r0, r1
    cmp	r0, #0
    beq	.L_skip_5
    bl	.L_return_1
.L_skip_5:
    movs	r0, #1
    and	r0, r1
    cmp	r0, #0
    beq	.L_skip_6
    ldr	r4, =card_number_to_id
    ldr	r3, =Duelist
    ldr	r0, [r6, #0]
    lsl	r5, r0, #11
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
    ldr	r2, =DUELIST_SIZE
    mul	r0, r2
    add	r1, r1, r0
    add	r1, r1, r3
    ldrh	r1, [r1, #36]
    lsl	r0, r1, #17
    lsr	r0, r0, #16
    add	r0, r0, r4
    ldrh	r1, [r0, #0]
    ldr	r0, =CARD_BLACK_LUSTER_SOLDIER_ENVOY_OF_THE_BEGINNING
    cmp	r1, r0
    beq	.L_skip_7
    ldr	r0, =CARD_ELEMENT_DRAGON
    cmp	r1, r0
    beq	.L_skip_7
    bl	.L_return_1
.L_skip_7:
    movs	r0, #60
    cmp	r7, #0
    beq	.L_skip_8
    ldr	r0, =ACTION_PLAYER_1 | ACTION_CLEAR_CARD_FLAG
.L_skip_8:
    lsr	r1, r5, #24
    movs	r2, #19
    bl	QueueActionParams
    bl	.L_return_1
    .ltorg
.L_skip_6:
    bl	CleanupCardActions
    ldrh	r0, [r6, #2]
    lsl	r0, r0, #19
    mov	r8, r0
    lsr	r1, r0, #24
    movs	r2, #127
    mov	r9, r2
    mov	r0, r9
    and	r0, r1
    lsl	r1, r0, #2
    add	r1, r1, r0
    lsl	r1, r1, #4
    mov	r3, r8
    lsr	r2, r3, #24
    movs	r0, #128
    mov	ip, r0
    and	r0, r2
    lsl	r0, r0, #16
    lsr	r0, r0, #23
    ldr	r2, =DUELIST_SIZE
    mov	sl, r2
    mov	r3, sl
    mul	r3, r0
    add	r0, r3, #0
    add	r1, r1, r0
    ldr	r0, =Duelist
    add	r1, r1, r0
    ldr	r1, [r1, #48]
    lsl	r1, r1, #12
    lsr	r1, r1, #24
    mov	r0, r9
    and	r0, r1
    cmp	r0, #17
    beq	.L_skip_9
    b	.L_skip_10
.L_skip_9:
    movs	r5, #255
    movs	r1, #65
    str	r1, [sp, #16]
    ldr	r3, =card_number_to_id
    ldr	r0, [r6, #0]
    lsl	r4, r0, #11
    lsr	r1, r4, #24
    mov	r0, r9
    and	r0, r1
    lsl	r1, r0, #2
    add	r1, r1, r0
    lsl	r1, r1, #4
    lsr	r2, r4, #24
    mov	r0, ip
    and	r0, r2
    lsl	r0, r0, #16
    lsr	r0, r0, #23
    mov	r2, sl
    mul	r2, r0
    add	r0, r2, #0
    add	r1, r1, r0
    ldr	r0, =Duelist
    add	r1, r1, r0
    ldrh	r1, [r1, #36]
    lsl	r0, r1, #17
    lsr	r0, r0, #16
    add	r0, r0, r3
    ldrh	r1, [r0, #0]
    ldr	r0, =CARD_DECAYED_COMMANDER
    cmp	r1, r0
    bne	.L_skip_11
    b	.L_skip_12
.L_skip_11:
    cmp	r1, r0
    bgt	.L_skip_13
    ldr	r0, =CARD_MYSTICAL_BEAST_SERKET
    cmp	r1, r0
    beq	.L_skip_14
    cmp	r1, r0
    bgt	.L_skip_15
    movs	r0, #149
    lsl	r0, r0, #5
    cmp	r1, r0
    beq	.L_skip_16
    b	.L_skip_17
    .ltorg
.L_skip_15:
    ldr	r0, =CARD_LESSER_FIEND
    cmp	r1, r0
    beq	.L_skip_14
    add	r0, #68
    cmp	r1, r0
    beq	.L_skip_18
    b	.L_skip_17
    .ltorg
.L_skip_13:
    ldr	r0, =CARD_FENRIR
    cmp	r1, r0
    bne	.L_skip_19
    b	.L_skip_20
.L_skip_19:
    cmp	r1, r0
    bgt	.L_skip_21
    sub	r0, #237
    b	.L_skip_22
    .ltorg
.L_skip_21:
    ldr	r0, =CARD_DARK_MAGICIAN_OF_CHAOS
    cmp	r1, r0
    beq	.L_skip_14
    ldr	r0, =CARD_HOLY_KNIGHT_ISHZARK
.L_skip_22:
    cmp	r1, r0
    beq	.L_skip_14
    b	.L_skip_17
    .ltorg
.L_skip_16:
    lsr	r0, r4, #24
    movs	r1, #14
    bl	TestCardFlagAt
    lsl	r0, r0, #16
    cmp	r0, #0
    .ifdef REGION_JP
    bne	.L_skip_23
    .else
    beq	.L_skip_23
    .endif
    b	.L_skip_17
.L_skip_23:
    ldr	r1, [r6, #0]
    lsl	r1, r1, #11
    lsr	r1, r1, #24
    add	r0, r7, #0
    bl	QueueShowSummonFromHand
    movs	r0, #59
    cmp	r7, #0
    beq	.L_skip_24
    ldr	r0, =ACTION_PLAYER_1 | ACTION_SET_CARD_FLAG
.L_skip_24:
    ldr	r1, [r6, #0]
    lsl	r1, r1, #11
    lsr	r1, r1, #24
    movs	r2, #14
    bl	QueueActionParams
    b	.L_skip_17
    .ltorg
.L_skip_14:
    movs	r1, #66
    str	r1, [sp, #16]
    b	.L_skip_17
.L_skip_18:
    mov	r2, r8
    lsr	r1, r2, #24
    mov	r0, r9
    and	r0, r1
    lsl	r1, r0, #2
    add	r1, r1, r0
    lsl	r1, r1, #4
    lsr	r2, r2, #24
    mov	r0, ip
    and	r0, r2
    lsl	r0, r0, #16
    lsr	r0, r0, #23
    mov	r3, sl
    mul	r3, r0
    add	r0, r3, #0
    add	r1, r1, r0
    ldr	r0, =Duelist
    add	r1, r1, r0
    ldr	r1, [r1, #48]
    lsl	r1, r1, #12
    lsr	r1, r1, #24
    mov	r0, r9
    and	r0, r1
    cmp	r0, #17
    beq	.L_skip_17
    movs	r0, #8
    ldrb	r6, [r6, #0]
    and	r0, r6
    cmp	r0, #0
    beq	.L_skip_17
    movs	r1, #0
    str	r1, [sp, #16]
    b	.L_skip_17
    .ltorg
.L_skip_12:
    lsr	r0, r4, #24
    ldr	r5, =CARD_ZOMBIE_TIGER
    add	r1, r5, #0
    movs	r2, #1
    movs	r3, #4
    bl	CountLinkedCardsNamed
    cmp	r0, #0
    beq	.L_skip_17
    movs	r2, #1
    sub	r4, r2, r7
    mov	r0, sl
    mul	r0, r4
    ldr	r3, =Duelist
    add	r0, r0, r3
    ldrb	r1, [r0, #27]
    lsr	r2, r1, #7
    movs	r1, #63
    ldrb	r0, [r0, #28]
    and	r1, r0
    lsl	r1, r1, #1
    orr	r1, r2
    cmp	r1, #0
    beq	.L_skip_17
    movs	r2, #1
    lsl	r2, r7
    lsl	r2, r2, #16
    lsr	r2, r2, #16
    movs	r0, #6
    str	r0, [sp, #0]
    movs	r3, #1
    str	r3, [sp, #4]
    add	r0, sp, #12
    str	r0, [sp, #8]
    add	r0, r5, #0
    movs	r1, #255
    movs	r3, #32
    bl	FindCardInZones
    add	r0, sp, #12
    ldrb	r0, [r0, #0]
    cmp	r0, #255
    beq	.L_skip_25
    add	r0, sp, #12
    ldrb	r1, [r0, #0]
    add	r0, r7, #0
    bl	QueueShowSummonFromHand
.L_skip_25:
    add	r0, r4, #0
    movs	r1, #1
    movs	r2, #1
    bl	RequestRandomDiscard
    b	.L_skip_17
    .ltorg
.L_skip_20:
    add	r0, r7, #0
    movs	r1, #1
    and	r0, r1
    lsl	r0, r0, #31
    lsr	r1, r4, #24
    and	r5, r1
    ldr	r1, =0x26600000
    orr	r1, r5
    orr	r0, r1
    mov	r2, r8
    lsr	r1, r2, #24
    movs	r2, #255
    lsl	r2, r2, #16
    orr	r1, r2
    bl	TriggerCardEffectEventAtLocation
.L_skip_17:
    ldr	r4, =card_number_to_id
    ldr	r3, =Duelist
    ldr	r6, =BattleState
    ldrh	r0, [r6, #2]
    lsl	r5, r0, #19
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
    ldr	r2, =DUELIST_SIZE
    mul	r0, r2
    add	r1, r1, r0
    add	r1, r1, r3
    ldrh	r1, [r1, #36]
    lsl	r0, r1, #17
    lsr	r0, r0, #16
    add	r0, r0, r4
    ldrh	r1, [r0, #0]
    ldr	r0, =CARD_THOUSAND_EYES_RESTRICT
    cmp	r1, r0
    beq	.L_skip_26
    cmp	r1, r0
    bgt	.L_skip_27
    sub	r0, #3
    cmp	r1, r0
    beq	.L_skip_26
    b	.L_skip_28
    .ltorg
.L_skip_27:
    ldr	r0, =CARD_ATOMIC_FIREFLY
    cmp	r1, r0
    beq	.L_skip_29
    b	.L_skip_28
    .ltorg
.L_skip_26:
    ldr	r6, =BattleState
    ldrh	r1, [r6, #2]
    lsl	r0, r1, #19
    lsr	r0, r0, #24
    bl	GetLinkedSpellTrap
    add	r5, r0, #0
    cmp	r5, #255
    beq	.L_skip_28
    movs	r2, #1
    mov	sl, r2
    sub	r4, r2, r7
    add	r0, r4, #0
    movs	r1, #0
    bl	FindFreeMonsterZone
    add	r3, r0, #0
    movs	r0, #1
    neg	r0, r0
    cmp	r3, r0
    beq	.L_skip_28
    movs	r0, #0
    str	r0, [sp, #16]
    ldrh	r6, [r6, #2]
    lsl	r6, r6, #19
    mov	r8, r6
    lsr	r0, r6, #24
    mov	r1, sl
    and	r4, r1
    lsl	r1, r4, #15
    movs	r2, #63
    and	r2, r3
    lsl	r2, r2, #4
    orr	r1, r2
    ldr	r2, =Duelist
    mov	r9, r2
    add	r3, r0, #0
    movs	r5, #127
    add	r2, r5, #0
    and	r2, r3
    lsl	r3, r2, #2
    add	r3, r3, r2
    lsl	r3, r3, #4
    add	r6, r0, #0
    movs	r4, #128
    add	r2, r4, #0
    and	r2, r6
    lsl	r2, r2, #16
    lsr	r2, r2, #23
    ldr	r6, =DUELIST_SIZE
    mul	r2, r6
    add	r3, r3, r2
    add	r3, r9
    add	r3, #51
    ldrb	r3, [r3, #0]
    lsl	r3, r3, #27
    lsr	r3, r3, #31
    mov	r2, sl
    and	r2, r3
    lsl	r2, r2, #3
    orr	r1, r2
    mov	r3, r8
    lsr	r2, r3, #24
    and	r5, r2
    lsl	r2, r5, #2
    add	r2, r2, r5
    lsl	r2, r2, #4
    lsr	r3, r3, #24
    and	r4, r3
    lsl	r4, r4, #16
    lsr	r4, r4, #23
    add	r3, r4, #0
    mul	r3, r6
    add	r2, r2, r3
    add	r2, r9
    add	r2, #51
    ldrb	r2, [r2, #0]
    lsl	r3, r2, #26
    lsr	r3, r3, #31
    mov	r2, sl
    and	r2, r3
    lsl	r2, r2, #2
    orr	r1, r2
    bl	ActionMoveCard
    b	.L_skip_28
    .ltorg
.L_skip_29:
    movs	r0, #64
    ldrb	r6, [r6, #3]
    and	r0, r6
    cmp	r0, #0
    beq	.L_skip_28
    movs	r1, #1
    sub	r0, r1, r7
    and	r0, r1
    lsl	r0, r0, #31
    lsr	r1, r5, #24
    ldr	r2, =0x26600000
    orr	r1, r2
    orr	r0, r1
    lsr	r1, r5, #24
    movs	r2, #255
    lsl	r2, r2, #16
    orr	r1, r2
    bl	TriggerCardEffectEventAtLocation
.L_skip_28:
    ldr	r5, =BattleState
    ldrh	r1, [r5, #2]
    lsl	r0, r1, #19
    lsr	r0, r0, #24
    bl	FindEquippedUnion
    cmp	r0, #255
    beq	.L_skip_30
    movs	r2, #1
    mov	sl, r2
    sub	r4, r2, r7
    add	r0, r4, #0
    movs	r1, #0
    bl	FindFreeMonsterZone
    add	r3, r0, #0
    cmp	r3, #255
    beq	.L_skip_30
    movs	r0, #0
    str	r0, [sp, #16]
    ldrh	r5, [r5, #2]
    lsl	r5, r5, #19
    mov	r8, r5
    lsr	r0, r5, #24
    mov	r1, sl
    and	r4, r1
    lsl	r1, r4, #15
    movs	r2, #63
    and	r2, r3
    lsl	r2, r2, #4
    orr	r1, r2
    ldr	r2, =Duelist
    mov	r9, r2
    add	r3, r0, #0
    movs	r5, #127
    add	r2, r5, #0
    and	r2, r3
    lsl	r3, r2, #2
    add	r3, r3, r2
    lsl	r3, r3, #4
    mov	r2, r8
    lsr	r6, r2, #24
    movs	r4, #128
    add	r2, r4, #0
    and	r2, r6
    lsl	r2, r2, #16
    lsr	r2, r2, #23
    ldr	r6, =DUELIST_SIZE
    mul	r2, r6
    add	r3, r3, r2
    add	r3, r9
    add	r3, #51
    ldrb	r3, [r3, #0]
    lsl	r3, r3, #27
    lsr	r3, r3, #31
    mov	r2, sl
    and	r2, r3
    lsl	r2, r2, #3
    orr	r1, r2
    mov	r3, r8
    lsr	r2, r3, #24
    and	r5, r2
    lsl	r2, r5, #2
    add	r2, r2, r5
    lsl	r2, r2, #4
    lsr	r3, r3, #24
    and	r4, r3
    lsl	r4, r4, #16
    lsr	r4, r4, #23
    add	r3, r4, #0
    mul	r3, r6
    add	r2, r2, r3
    add	r2, r9
    add	r2, #51
    ldrb	r2, [r2, #0]
    lsl	r3, r2, #26
    lsr	r3, r3, #31
    mov	r2, sl
    and	r2, r3
    lsl	r2, r2, #2
    orr	r1, r2
    bl	ActionMoveCard
.L_skip_30:
    movs	r0, #64
    ldr	r1, [sp, #16]
    and	r0, r1
    cmp	r0, #0
    beq	.L_skip_31
    ldr	r3, =BattleState
    ldrh	r2, [r3, #2]
    lsl	r0, r2, #19
    lsr	r0, r0, #24
    movs	r2, #1
    add	r1, r7, #0
    and	r1, r2
    lsl	r1, r1, #15
    ldr	r2, [sp, #16]
    orr	r2, r1
    str	r2, [sp, #16]
    ldr	r2, [r3, #0]
    lsl	r2, r2, #11
    lsr	r2, r2, #24
    ldr	r1, [sp, #16]
    bl	SendCardToGraveyard
    b	.L_skip_31
    .ltorg
.L_skip_10:
    ldr	r3, =card_number_to_id
    ldr	r0, [r6, #0]
    lsl	r5, r0, #11
    lsr	r1, r5, #24
    mov	r0, r9
    and	r0, r1
    lsl	r1, r0, #2
    add	r1, r1, r0
    lsl	r1, r1, #4
    lsr	r2, r5, #24
    mov	r0, ip
    and	r0, r2
    lsl	r0, r0, #16
    lsr	r0, r0, #23
    mov	r2, sl
    mul	r2, r0
    add	r0, r2, #0
    add	r1, r1, r0
    ldr	r0, =Duelist
    add	r1, r1, r0
    ldrh	r1, [r1, #36]
    lsl	r0, r1, #17
    lsr	r0, r0, #16
    add	r0, r0, r3
    ldrh	r1, [r0, #0]
    ldr	r0, =CARD_BLACK_LUSTER_SOLDIER_ENVOY_OF_THE_BEGINNING
    cmp	r1, r0
    beq	.L_skip_32
    ldr	r0, =CARD_ELEMENT_DRAGON
    cmp	r1, r0
    bne	.L_skip_31
.L_skip_32:
    movs	r0, #60
    cmp	r7, #0
    beq	.L_skip_33
    ldr	r0, =ACTION_PLAYER_1 | ACTION_CLEAR_CARD_FLAG
.L_skip_33:
    lsr	r1, r5, #24
    movs	r2, #19
    bl	QueueActionParams
.L_skip_31:
    ldr	r1, =BattleState
    mov	sl, r1
    ldr	r0, [r1, #0]
    lsl	r0, r0, #11
    mov	r8, r0
    lsr	r1, r0, #24
    movs	r6, #127
    add	r0, r6, #0
    and	r0, r1
    lsl	r1, r0, #2
    add	r1, r1, r0
    lsl	r1, r1, #4
    mov	r3, r8
    lsr	r2, r3, #24
    movs	r0, #128
    mov	ip, r0
    and	r0, r2
    lsl	r0, r0, #16
    lsr	r0, r0, #23
    ldr	r2, =DUELIST_SIZE
    mov	r9, r2
    mov	r3, r9
    mul	r3, r0
    add	r0, r3, #0
    add	r1, r1, r0
    ldr	r0, =Duelist
    add	r1, r1, r0
    ldr	r1, [r1, #48]
    lsl	r1, r1, #12
    lsr	r1, r1, #24
    add	r0, r6, #0
    and	r0, r1
    cmp	r0, #17
    beq	.L_skip_34
    b	.L_skip_35
.L_skip_34:
    movs	r5, #255
    movs	r1, #65
    str	r1, [sp, #20]
    ldr	r3, =card_number_to_id
    mov	r2, sl
    ldrh	r2, [r2, #2]
    lsl	r4, r2, #19
    lsr	r1, r4, #24
    add	r0, r6, #0
    and	r0, r1
    lsl	r1, r0, #2
    add	r1, r1, r0
    lsl	r1, r1, #4
    lsr	r2, r4, #24
    mov	r0, ip
    and	r0, r2
    lsl	r0, r0, #16
    lsr	r0, r0, #23
    mov	r2, r9
    mul	r2, r0
    add	r0, r2, #0
    add	r1, r1, r0
    ldr	r0, =Duelist
    add	r1, r1, r0
    ldrh	r1, [r1, #36]
    lsl	r0, r1, #17
    lsr	r0, r0, #16
    add	r0, r0, r3
    ldrh	r1, [r0, #0]
    ldr	r0, =CARD_DECAYED_COMMANDER
    cmp	r1, r0
    beq	.L_skip_36
    cmp	r1, r0
    bgt	.L_skip_37
    ldr	r0, =CARD_MYSTICAL_BEAST_SERKET
    cmp	r1, r0
    beq	.L_skip_38
    cmp	r1, r0
    bgt	.L_skip_39
    movs	r0, #149
    lsl	r0, r0, #5
    cmp	r1, r0
    beq	.L_skip_40
    b	.L_skip_41
    .ltorg
.L_skip_39:
    ldr	r0, =CARD_LESSER_FIEND
    b	.L_skip_42
    .ltorg
.L_skip_37:
    ldr	r0, =CARD_FENRIR
    cmp	r1, r0
    beq	.L_skip_43
    cmp	r1, r0
    bgt	.L_skip_44
    sub	r0, #237
    b	.L_skip_42
    .ltorg
.L_skip_44:
    ldr	r0, =CARD_DARK_MAGICIAN_OF_CHAOS
    cmp	r1, r0
    beq	.L_skip_38
    ldr	r0, =CARD_HOLY_KNIGHT_ISHZARK
.L_skip_42:
    cmp	r1, r0
    beq	.L_skip_38
    b	.L_skip_41
    .ltorg
.L_skip_40:
    lsr	r0, r4, #24
    movs	r1, #14
    bl	TestCardFlagAt
    lsl	r0, r0, #16
    cmp	r0, #0
    .ifdef REGION_JP
    beq	.L_skip_41
    .else
    bne	.L_skip_41
    .endif
    mov	r2, sl
    ldrh	r2, [r2, #2]
    lsl	r1, r2, #19
    lsr	r1, r1, #24
    add	r0, r7, #0
    bl	QueueShowSummonFromHand
    movs	r0, #60
    cmp	r7, #0
    beq	.L_skip_45
    ldr	r0, =ACTION_PLAYER_1 | ACTION_CLEAR_CARD_FLAG
.L_skip_45:
    mov	r3, sl
    ldrh	r3, [r3, #2]
    lsl	r1, r3, #19
    lsr	r1, r1, #24
    movs	r2, #14
    bl	QueueActionParams
    b	.L_skip_41
    .ltorg
.L_skip_38:
    movs	r0, #66
    str	r0, [sp, #20]
    b	.L_skip_41
.L_skip_36:
    lsr	r0, r4, #24
    ldr	r6, =CARD_ZOMBIE_TIGER
    add	r1, r6, #0
    movs	r2, #1
    movs	r3, #4
    bl	CountLinkedCardsNamed
    cmp	r0, #0
    beq	.L_skip_41
    mov	r0, r9
    mul	r0, r7
    ldr	r1, =Duelist
    add	r0, r0, r1
    ldrb	r3, [r0, #27]
    lsr	r2, r3, #7
    movs	r1, #63
    ldrb	r0, [r0, #28]
    and	r1, r0
    lsl	r1, r1, #1
    orr	r1, r2
    cmp	r1, #0
    beq	.L_skip_41
    movs	r1, #1
    sub	r5, r1, r7
    add	r2, r1, #0
    lsl	r2, r5
    lsl	r2, r2, #16
    lsr	r2, r2, #16
    movs	r0, #6
    str	r0, [sp, #0]
    str	r1, [sp, #4]
    mov	r4, sp
    add	r4, #13
    str	r4, [sp, #8]
    add	r0, r6, #0
    movs	r1, #255
    movs	r3, #32
    bl	FindCardInZones
    ldrb	r0, [r4, #0]
    cmp	r0, #255
    beq	.L_skip_46
    add	r1, r0, #0
    add	r0, r5, #0
    bl	QueueShowSummonFromHand
.L_skip_46:
    add	r0, r7, #0
    movs	r1, #1
    movs	r2, #1
    bl	RequestRandomDiscard
    b	.L_skip_41
    .ltorg
.L_skip_43:
    movs	r1, #1
    sub	r0, r1, r7
    and	r0, r1
    lsl	r0, r0, #31
    lsr	r1, r4, #24
    and	r5, r1
    ldr	r1, =0x26600000
    orr	r1, r5
    orr	r0, r1
    mov	r2, r8
    lsr	r1, r2, #24
    movs	r2, #255
    lsl	r2, r2, #16
    orr	r1, r2
    bl	TriggerCardEffectEventAtLocation
.L_skip_41:
    ldr	r5, =card_number_to_id
    ldr	r4, =Duelist
    ldr	r3, =BattleState
    ldr	r0, [r3, #0]
    lsl	r6, r0, #11
    lsr	r1, r6, #24
    movs	r0, #127
    and	r0, r1
    lsl	r1, r0, #2
    add	r1, r1, r0
    lsl	r1, r1, #4
    lsr	r2, r6, #24
    movs	r0, #128
    and	r0, r2
    lsl	r0, r0, #16
    lsr	r0, r0, #23
    ldr	r2, =DUELIST_SIZE
    mul	r0, r2
    add	r1, r1, r0
    add	r1, r1, r4
    ldrh	r1, [r1, #36]
    lsl	r0, r1, #17
    lsr	r0, r0, #16
    add	r0, r0, r5
    ldrh	r1, [r0, #0]
    ldr	r0, =CARD_DECAYED_COMMANDER
    cmp	r1, r0
    beq	.L_skip_47
    cmp	r1, r0
    bgt	.L_skip_48
    sub	r0, #80
    cmp	r1, r0
    beq	.L_skip_47
    cmp	r1, r0
    bgt	.L_skip_49
    ldr	r0, =CARD_RELINQUISHED
    cmp	r1, r0
    beq	.L_skip_50
    add	r0, #3
    cmp	r1, r0
    beq	.L_skip_50
    b	.L_skip_51
    .ltorg
.L_skip_49:
    ldr	r0, =CARD_Y_DRAGON_HEAD
    cmp	r1, r0
    beq	.L_skip_47
    add	r0, #29
    b	.L_skip_52
    .ltorg
.L_skip_48:
    ldr	r0, =CARD_ORD_5591
    cmp	r1, r0
    bgt	.L_skip_53
    sub	r0, #1
    cmp	r1, r0
    bge	.L_skip_47
    sub	r0, #4
    cmp	r1, r0
    beq	.L_skip_47
    add	r0, #2
.L_skip_52:
    cmp	r1, r0
    beq	.L_skip_47
    b	.L_skip_51
    .ltorg
.L_skip_53:
    ldr	r0, =CARD_AITSU
    cmp	r1, r0
    beq	.L_skip_47
    ldr	r0, =CARD_ATOMIC_FIREFLY
    cmp	r1, r0
    bne	.L_skip_54
    b	.L_skip_55
.L_skip_54:
    b	.L_skip_51
    .ltorg
.L_skip_50:
    ldr	r3, =BattleState
    ldr	r0, [r3, #0]
    lsl	r0, r0, #11
    lsr	r0, r0, #24
    bl	GetLinkedSpellTrap
    add	r5, r0, #0
    cmp	r5, #255
    bne	.L_skip_56
    b	.L_skip_51
.L_skip_56:
    add	r0, r7, #0
    movs	r1, #0
    bl	FindFreeMonsterZone
    add	r3, r0, #0
    movs	r0, #1
    neg	r0, r0
    cmp	r3, r0
    bne	.L_skip_57
    b	.L_skip_51
.L_skip_57:
    movs	r0, #0
    str	r0, [sp, #20]
    ldr	r1, =BattleState
    ldr	r6, [r1, #0]
    lsl	r6, r6, #11
    lsr	r0, r6, #24
    movs	r2, #1
    mov	r9, r2
    add	r1, r7, #0
    b	.L_skip_58
    .ltorg
.L_skip_47:
    ldr	r1, =BattleState
    ldr	r0, [r1, #0]
    lsl	r0, r0, #11
    lsr	r0, r0, #24
    bl	FindEquippedUnion
    add	r5, r0, #0
    cmp	r5, #255
    beq	.L_skip_51
    add	r0, r7, #0
    movs	r1, #0
    bl	FindFreeMonsterZone
    add	r3, r0, #0
    cmp	r3, #255
    beq	.L_skip_51
    movs	r2, #0
    str	r2, [sp, #20]
    ldr	r0, =BattleState
    ldr	r6, [r0, #0]
    lsl	r6, r6, #11
    lsr	r0, r6, #24
    movs	r1, #1
    mov	r9, r1
    add	r1, r7, #0
    mov	r2, r9
.L_skip_58:
    and	r1, r2
    lsl	r1, r1, #15
    movs	r2, #63
    and	r2, r3
    lsl	r2, r2, #4
    orr	r1, r2
    ldr	r3, =Duelist
    mov	sl, r3
    add	r3, r0, #0
    movs	r5, #127
    add	r2, r5, #0
    and	r2, r3
    lsl	r3, r2, #2
    add	r3, r3, r2
    lsl	r3, r3, #4
    mov	ip, r3
    add	r2, r0, #0
    mov	r8, r2
    movs	r4, #128
    add	r2, r4, #0
    mov	r3, r8
    and	r2, r3
    lsl	r2, r2, #16
    lsr	r2, r2, #23
    ldr	r3, =DUELIST_SIZE
    mov	r8, r3
    mov	r3, r8
    mul	r3, r2
    add	r2, r3, #0
    add	r2, ip
    add	r2, sl
    add	r3, r2, #0
    add	r3, #51
    ldrb	r3, [r3, #0]
    lsl	r3, r3, #27
    lsr	r3, r3, #31
    mov	r2, r9
    and	r2, r3
    lsl	r2, r2, #3
    orr	r1, r2
    add	r2, r0, #0
    and	r5, r2
    lsl	r2, r5, #2
    add	r2, r2, r5
    lsl	r2, r2, #4
    add	r6, r0, #0
    and	r4, r6
    lsl	r4, r4, #16
    lsr	r4, r4, #23
    mov	r3, r8
    mul	r3, r4
    add	r2, r2, r3
    add	r2, sl
    add	r2, #51
    ldrb	r2, [r2, #0]
    lsl	r2, r2, #26
    lsr	r2, r2, #31
    mov	r3, r9
    and	r3, r2
    lsl	r3, r3, #2
    orr	r1, r3
    bl	ActionMoveCard
    movs	r0, #98
    cmp	r7, #0
    beq	.L_skip_59
    ldr	r0, =0x00008062
.L_skip_59:
    ldr	r2, =BattleState
    ldr	r1, [r2, #0]
    lsl	r1, r1, #11
    lsr	r1, r1, #24
    bl	QueueActionParam
    movs	r0, #59
    cmp	r7, #0
    beq	.L_skip_60
    ldr	r0, =ACTION_PLAYER_1 | ACTION_SET_CARD_FLAG
.L_skip_60:
    ldr	r3, =BattleState
    ldr	r1, [r3, #0]
    lsl	r1, r1, #11
    lsr	r1, r1, #24
    movs	r2, #8
    bl	QueueActionParams
    b	.L_skip_51
    .ltorg
.L_skip_55:
    lsl	r0, r7, #31
    lsr	r1, r6, #24
    ldr	r2, =0x26600000
    orr	r1, r2
    orr	r0, r1
    lsr	r1, r6, #24
    movs	r2, #255
    lsl	r2, r2, #16
    orr	r1, r2
    bl	TriggerCardEffectEventAtLocation
.L_skip_51:
    movs	r0, #64
    ldr	r1, [sp, #20]
    and	r0, r1
    cmp	r0, #0
    beq	.L_skip_35
    ldr	r3, =BattleState
    ldr	r0, [r3, #0]
    lsl	r0, r0, #11
    lsr	r0, r0, #24
    movs	r2, #1
    sub	r1, r2, r7
    and	r1, r2
    lsl	r1, r1, #15
    ldr	r2, [sp, #20]
    orr	r2, r1
    str	r2, [sp, #20]
    ldrh	r3, [r3, #2]
    lsl	r2, r3, #19
    lsr	r2, r2, #24
    ldr	r1, [sp, #20]
    bl	SendCardToGraveyard
.L_skip_35:
    bl	ProcessCardActions
    ldr	r1, =BattleState
    ldrb	r0, [r1, #11]
    add	r0, #1
    strb	r0, [r1, #11]
    movs	r0, #0
    b	.L_return
    .ltorg
.L_far:
    ldr	r1, [r6, #0]
    lsl	r1, r1, #11
    lsr	r1, r1, #24
    ldrh	r3, [r6, #2]
    lsl	r2, r3, #19
    lsr	r2, r2, #24
    sub	r0, r0, r7
    lsl	r4, r0, #1
    add	r4, r4, r0
    lsl	r4, r4, #3
    add	r0, r6, #0
    add	r0, #20
    add	r0, r4, r0
    ldr	r3, [r0, #0]
    add	r0, r6, #0
    add	r0, #24
    add	r4, r4, r0
    ldr	r0, [r4, #0]
    str	r0, [sp, #0]
    add	r0, r7, #0
    b	.L_far_3
.L_far_2:
    movs	r0, #1
    sub	r0, r0, r7
    ldrh	r2, [r6, #2]
    lsl	r1, r2, #19
    lsr	r1, r1, #24
    ldr	r2, [r6, #0]
    lsl	r2, r2, #11
    lsr	r2, r2, #24
    lsl	r4, r7, #1
    add	r4, r4, r7
    lsl	r4, r4, #3
    add	r3, r6, #0
    add	r3, #20
    add	r3, r4, r3
    ldr	r3, [r3, #0]
    add	r5, r6, #0
    add	r5, #24
    add	r4, r4, r5
    ldr	r4, [r4, #0]
    str	r4, [sp, #0]
.L_far_3:
    bl	TriggerBattleDestroyEffects
    ldrb	r0, [r6, #11]
    add	r0, #1
    strb	r0, [r6, #11]
    movs	r0, #0
    b	.L_return
.L_return_1:
    movs	r0, #1
.L_return:
    add	sp, #24
    pop	{r3, r4, r5}
    mov	r8, r3
    mov	r9, r4
    mov	sl, r5
    pop	{r4, r5, r6, r7}
    pop	{r1}
    bx	r1
    .hword 0x0000
