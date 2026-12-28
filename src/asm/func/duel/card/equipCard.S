.file "equipCard.S"
.thumb
EquipCard:
    push	{r4, r5, r6, r7, lr}
    mov	r7, sl
    mov	r6, r9
    mov	r5, r8
    push	{r5, r6, r7}
    sub	sp, #24
    mov	r8, r0
    lsl	r1, r1, #16
    lsr	r6, r1, #16
    lsl	r2, r2, #16
    lsr	r5, r2, #16
    ldr	r4, =Duelist
    movs	r3, #127
    add	r0, r5, #0
    and	r0, r3
    lsl	r1, r0, #2
    add	r1, r1, r0
    lsl	r1, r1, #4
    movs	r0, #128
    mov	sl, r0
    add	r0, r5, #0
    mov	r2, sl
    and	r0, r2
    lsl	r0, r0, #16
    lsr	r0, r0, #23
    ldr	r2, =DUELIST_SIZE
    mul	r0, r2
    add	r1, r1, r0
    add	r1, r1, r4
    mov	r9, r1
    ldrh	r7, [r1, #36]
    lsl	r0, r7, #17
    lsr	r0, r0, #17
    str	r0, [sp, #16]
    add	r0, r6, #0
    and	r0, r3
    lsl	r1, r0, #2
    add	r1, r1, r0
    lsl	r1, r1, #4
    add	r0, r6, #0
    mov	r3, sl
    and	r0, r3
    lsl	r0, r0, #16
    lsr	r0, r0, #23
    mul	r0, r2
    add	r1, r1, r0
    add	r7, r1, r4
    ldrh	r1, [r7, #36]
    lsl	r0, r1, #17
    lsr	r0, r0, #17
    str	r0, [sp, #20]
    movs	r0, #3
    mov	r2, r8
    cmp	r2, #0
    beq	.L_skip
    ldr	r0, =ACTION_PLAYER_1 | ACTION_REFRESH_CARD_STATS
.L_skip:
    add	r1, r6, #0
    bl	QueueActionParam
    movs	r0, #72
    mov	r3, r8
    cmp	r3, #0
    beq	.L_skip_2
    ldr	r0, =ACTION_PLAYER_1 | ACTION_LINK_EQUIP
.L_skip_2:
    add	r1, r6, #0
    add	r2, r5, #0
    bl	QueueActionParams
    movs	r0, #3
    mov	r1, r8
    cmp	r1, #0
    beq	.L_skip_3
    ldr	r0, =ACTION_PLAYER_1 | ACTION_REFRESH_CARD_STATS
.L_skip_3:
    add	r1, r5, #0
    bl	QueueActionParam
    ldr	r2, =card_stats
    mov	r3, r9
    ldrh	r3, [r3, #36]
    lsl	r0, r3, #17
    lsr	r0, r0, #15
    add	r0, r0, r2
    ldr	r0, [r0, #0]
    movs	r3, #248
    lsl	r3, r3, #17
    and	r0, r3
    lsr	r0, r0, #20
    cmp	r0, #20
    bhi	.L_skip_4
    ldrh	r0, [r7, #36]
    lsl	r1, r0, #17
    lsr	r0, r1, #15
    add	r0, r0, r2
    ldr	r0, [r0, #0]
    and	r0, r3
    lsr	r0, r0, #20
    cmp	r0, #22
    bne	.L_skip_4
    lsr	r0, r1, #15
    add	r0, r0, r2
    ldr	r0, [r0, #0]
    movs	r1, #224
    lsl	r1, r1, #12
    and	r0, r1
    lsr	r0, r0, #17
    cmp	r0, #3
    bne	.L_skip_4
    movs	r1, #255
    add	r0, sp, #12
    strb	r1, [r0, #0]
    ldr	r0, =CARD_MORALE_BOOST
    add	r1, #7
    str	r1, [sp, #0]
    movs	r1, #0
    str	r1, [sp, #4]
    add	r1, sp, #12
    str	r1, [sp, #8]
    movs	r1, #255
    movs	r2, #3
    movs	r3, #32
    bl	FindCardInZones
    add	r4, r0, #0
    cmp	r4, #0
    ble	.L_skip_4
    add	r0, sp, #12
    ldrb	r0, [r0, #0]
    cmp	r0, #255
    beq	.L_skip_4
    add	r0, sp, #12
    ldrb	r1, [r0, #0]
    mov	r0, r8
    bl	QueueHighlightCard
    ldr	r1, [r7, #48]
    lsl	r1, r1, #12
    lsr	r1, r1, #24
    mov	r0, sl
    and	r0, r1
    lsl	r0, r0, #16
    lsr	r0, r0, #23
    lsl	r1, r4, #5
    sub	r1, r1, r4
    lsl	r1, r1, #2
    add	r1, r1, r4
    lsl	r1, r1, #3
    bl	GainLifePoints
.L_skip_4:
    ldr	r4, =card_number_to_id
    ldr	r2, [sp, #16]
    lsl	r0, r2, #1
    add	r0, r0, r4
    ldrh	r1, [r0, #0]
    ldr	r0, =CARD_GEARFRIED_THE_IRON_KNIGHT
    cmp	r1, r0
    beq	.L_skip_5
    ldr	r0, =CARD_GEARFRIED_THE_SWORDMASTER
    cmp	r1, r0
    beq	.L_skip_6
    b	.L_skip_7
    .ltorg
.L_skip_5:
    movs	r0, #87
    mov	r3, r8
    cmp	r3, #0
    beq	.L_skip_8
    ldr	r0, =ACTION_PLAYER_1 | ACTION_HIGHLIGHT_CARD
.L_skip_8:
    add	r1, r5, #0
    movs	r2, #1
    bl	QueueActionParams
    bl	CleanupCardActions
    add	r0, r6, #0
    movs	r1, #65
    add	r2, r5, #0
    bl	SendCardToGraveyard
    ldr	r7, [sp, #20]
    lsl	r0, r7, #1
    add	r0, r0, r4
    ldrh	r1, [r0, #0]
    ldr	r0, =CARD_PREMATURE_BURIAL
    cmp	r1, r0
    beq	.L_skip_9
    ldr	r0, =CARD_AUTONOMOUS_ACTION_UNIT
    cmp	r1, r0
    bne	.L_skip_10
.L_skip_9:
    add	r0, r5, #0
    movs	r1, #65
    add	r2, r6, #0
    bl	SendCardToGraveyard
.L_skip_10:
    bl	ProcessCardActions
    b	.L_skip_11
    .ltorg
.L_skip_6:
    ldr	r0, =Duelist
    mov	r9, r0
    movs	r1, #127
    mov	r8, r1
    add	r0, r6, #0
    and	r0, r1
    lsl	r1, r0, #2
    add	r1, r1, r0
    lsl	r1, r1, #4
    movs	r3, #128
    add	r0, r6, #0
    and	r0, r3
    lsl	r0, r0, #16
    lsr	r0, r0, #23
    ldr	r7, =DUELIST_SIZE
    mul	r0, r7
    add	r1, r1, r0
    add	r1, r9
    ldrh	r2, [r1, #36]
    lsl	r0, r2, #17
    lsr	r0, r0, #16
    add	r0, r0, r4
    ldrh	r2, [r0, #0]
    ldr	r0, =CARD_SNATCH_STEAL
    cmp	r2, r0
    beq	.L_skip_12
    ldr	r0, =CARD_AUTONOMOUS_ACTION_UNIT
    cmp	r2, r0
    bne	.L_skip_13
.L_skip_12:
    ldr	r1, [r1, #48]
    lsl	r1, r1, #12
    lsr	r1, r1, #24
    add	r0, r3, #0
    and	r0, r1
    lsl	r0, r0, #16
    lsr	r0, r0, #23
    lsl	r0, r0, #31
    movs	r1, #255
    and	r1, r5
    movs	r2, #243
    lsl	r2, r2, #21
    orr	r1, r2
    orr	r0, r1
    lsl	r1, r5, #16
    orr	r1, r6
    bl	TryTriggerCardEffect
    b	.L_skip_7
    .ltorg
.L_skip_13:
    add	r0, r5, #0
    mov	r1, r8
    and	r0, r1
    lsl	r1, r0, #2
    add	r1, r1, r0
    lsl	r1, r1, #4
    add	r0, r5, #0
    and	r0, r3
    lsl	r0, r0, #16
    lsr	r0, r0, #23
    mul	r0, r7
    add	r1, r1, r0
    add	r1, r9
    ldr	r1, [r1, #48]
    lsl	r1, r1, #12
    lsr	r1, r1, #24
    add	r0, r3, #0
    and	r0, r1
    lsl	r0, r0, #16
    lsr	r0, r0, #23
    lsl	r0, r0, #31
    movs	r1, #255
    and	r1, r5
    movs	r2, #243
    lsl	r2, r2, #21
    orr	r1, r2
    orr	r0, r1
    lsl	r1, r5, #16
    orr	r1, r6
    bl	TryTriggerCardEffect
.L_skip_7:
    ldr	r0, =EffectContext
    movs	r2, #192
    lsl	r2, r2, #2
    add	r0, r0, r2
    ldrh	r0, [r0, #0]
    cmp	r0, #0
    bne	.L_skip_11
    ldr	r0, =Duelist
    ldr	r3, =TargetSelect - Duelist + TargetSelect_duel_music_enabled
    add	r0, r0, r3
    ldrb	r0, [r0, #0]
    lsl	r0, r0, #30
    lsr	r0, r0, #31
    lsl	r2, r5, #16
    orr	r2, r6
    movs	r1, #15
    bl	TriggerCardEffectEvent
.L_skip_11:
    add	sp, #24
    pop	{r3, r4, r5}
    mov	r8, r3
    mov	r9, r4
    mov	sl, r5
    pop	{r4, r5, r6, r7}
    pop	{r0}
    bx	r0
    .ltorg
