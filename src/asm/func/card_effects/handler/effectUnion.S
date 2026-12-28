.file "effectUnion.S"
.thumb
EffectUnion:
    push	{r4, r5, r6, r7, lr}
    mov	r7, sl
    mov	r6, r9
    mov	r5, r8
    push	{r5, r6, r7}
    sub	sp, #4
    add	r5, r0, #0
    ldrb	r1, [r5, #1]
    lsl	r0, r1, #27
    lsr	r0, r0, #28
    cmp	r0, #3
    beq	.L_skip
    cmp	r0, #6
    bne	.L_skip_2
    b	.L_skip_3
.L_skip_2:
    b	.L_skip_4
.L_skip:
    ldr	r0, =EffectContext
    ldr	r2, =EffectContext_handler_step
    add	r0, r0, r2
    ldrb	r0, [r0, #0]
    cmp	r0, #127
    beq	.L_skip_5
    cmp	r0, #127
    bgt	.L_skip_6
    cmp	r0, #126
    bne	.L_skip_7
    b	.L_skip_8
.L_skip_7:
    b	.L_skip_4
    .ltorg
.L_skip_6:
    cmp	r0, #128
    beq	.L_skip_9
    b	.L_skip_4
.L_skip_9:
    movs	r0, #15
    ldrb	r1, [r5, #8]
    and	r0, r1
    cmp	r0, #0
    bne	.L_skip_10
    b	.L_skip_4
.L_skip_10:
    ldrb	r2, [r5, #0]
    lsl	r0, r2, #31
    lsr	r0, r0, #31
    ldrh	r2, [r5, #0]
    lsl	r1, r2, #23
    lsr	r1, r1, #24
    ldrb	r2, [r5, #9]
    bl	CanEquipUnionMonster
    lsl	r0, r0, #16
    cmp	r0, #0
    bne	.L_skip_11
    b	.L_skip_4
.L_skip_11:
    movs	r6, #1
    add	r0, r6, #0
    ldrb	r1, [r5, #0]
    and	r0, r1
    movs	r2, #60
    cmp	r0, #0
    beq	.L_skip_12
    ldr	r2, =ACTION_PLAYER_1 | ACTION_CLEAR_CARD_FLAG
.L_skip_12:
    ldrh	r0, [r5, #0]
    lsl	r1, r0, #23
    lsr	r1, r1, #24
    add	r0, r2, #0
    movs	r2, #19
    bl	QueueActionParams
    ldrh	r1, [r5, #0]
    lsl	r4, r1, #23
    lsr	r4, r4, #24
    ldrb	r2, [r5, #0]
    lsl	r0, r2, #31
    lsr	r0, r0, #31
    bl	FindEmptySpellTrapZone
    ldrb	r1, [r5, #0]
    lsl	r2, r1, #31
    lsr	r2, r2, #31
    add	r1, r6, #0
    and	r1, r2
    lsl	r1, r1, #15
    movs	r2, #63
    and	r2, r0
    lsl	r2, r2, #4
    movs	r0, #160
    lsl	r0, r0, #5
    orr	r2, r0
    orr	r1, r2
    movs	r0, #8
    orr	r1, r0
    add	r0, r4, #0
    bl	ActionMoveCard
    ldrh	r5, [r5, #0]
    lsl	r0, r5, #23
    lsr	r0, r0, #24
    bl	CleanupCardLinks
    movs	r0, #127
    b	.L_skip_13
    .ltorg
.L_skip_5:
    movs	r4, #1
    add	r0, r4, #0
    ldrb	r2, [r5, #0]
    and	r0, r2
    movs	r2, #3
    cmp	r0, #0
    beq	.L_skip_14
    ldr	r2, =ACTION_PLAYER_1 | ACTION_REFRESH_CARD_STATS
.L_skip_14:
    ldrh	r0, [r5, #0]
    lsl	r1, r0, #23
    lsr	r1, r1, #24
    add	r0, r2, #0
    bl	QueueActionParam
    add	r0, r4, #0
    ldrb	r1, [r5, #0]
    and	r0, r1
    movs	r3, #73
    cmp	r0, #0
    beq	.L_skip_15
    ldr	r3, =ACTION_PLAYER_1 | ACTION_LINK_EQUIP_CARD
.L_skip_15:
    ldrh	r2, [r5, #0]
    lsl	r1, r2, #23
    lsr	r1, r1, #24
    ldrb	r2, [r5, #9]
    add	r0, r3, #0
    movs	r3, #1
    bl	QueueActionParams3
    add	r0, r4, #0
    ldrb	r1, [r5, #0]
    and	r0, r1
    movs	r2, #3
    cmp	r0, #0
    beq	.L_skip_16
    ldr	r2, =ACTION_PLAYER_1 | ACTION_REFRESH_CARD_STATS
.L_skip_16:
    ldrb	r1, [r5, #9]
    add	r0, r2, #0
    bl	QueueActionParam
    movs	r0, #126
    b	.L_skip_13
    .ltorg
.L_loop:
    ldrb	r2, [r5, #0]
    lsl	r0, r2, #31
    lsr	r0, r0, #31
    add	r1, r3, #0
    bl	QueueHighlightCard
    b	.L_skip_17
.L_skip_8:
    ldr	r6, =CARD_MORALE_BOOST
    movs	r0, #0
    add	r1, r6, #0
    movs	r2, #255
    bl	CountCardInEffect
    add	r4, r0, #0
    movs	r0, #1
    add	r1, r6, #0
    movs	r2, #255
    bl	CountCardInEffect
    add	r7, r4, r0
    cmp	r7, #0
    bgt	.L_skip_18
    b	.L_skip_4
.L_skip_18:
    movs	r4, #0
    lsl	r0, r7, #5
    mov	sl, r0
    ldr	r1, =card_number_to_id
    mov	r9, r1
    ldr	r2, =Duelist
    mov	r8, r2
.L_loop_2:
    ldrb	r1, [r5, #0]
    lsl	r0, r1, #31
    lsr	r0, r0, #31
    movs	r1, #5
    add	r2, r4, #0
    bl	GetCardLocationAtSlot
    add	r3, r0, #0
    cmp	r3, #255
    beq	.L_skip_19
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
    add	r1, r8
    ldrh	r1, [r1, #36]
    lsl	r0, r1, #17
    lsr	r0, r0, #16
    add	r0, r9
    ldrh	r0, [r0, #0]
    cmp	r0, r6
    beq	.L_loop
.L_skip_19:
    add	r4, #1
    cmp	r4, #4
    ble	.L_loop_2
.L_skip_17:
    ldr	r4, =Duelist
    ldrh	r5, [r5, #0]
    lsl	r3, r5, #23
    lsr	r1, r3, #24
    movs	r0, #127
    and	r0, r1
    lsl	r2, r0, #2
    add	r2, r2, r0
    lsl	r2, r2, #4
    add	r3, r1, #0
    movs	r0, #128
    add	r1, r0, #0
    and	r1, r3
    lsl	r1, r1, #16
    lsr	r1, r1, #23
    ldr	r3, =DUELIST_SIZE
    mul	r1, r3
    add	r2, r2, r1
    add	r2, r2, r4
    ldr	r1, [r2, #48]
    lsl	r1, r1, #12
    lsr	r1, r1, #24
    and	r0, r1
    lsl	r0, r0, #16
    lsr	r0, r0, #23
    mov	r2, sl
    sub	r1, r2, r7
    lsl	r1, r1, #2
    add	r1, r1, r7
    lsl	r1, r1, #3
    bl	GainLifePoints
    b	.L_skip_4
    .ltorg
.L_skip_3:
    movs	r0, #8
    ldrb	r1, [r5, #2]
    and	r0, r1
    lsl	r0, r0, #24
    lsr	r2, r0, #24
    cmp	r2, #0
    bne	.L_skip_4
    ldr	r0, =EffectContext
    ldr	r1, =EffectContext_handler_step
    add	r0, r0, r1
    ldrb	r0, [r0, #0]
    cmp	r0, #127
    beq	.L_skip_20
    cmp	r0, #127
    bgt	.L_skip_21
    cmp	r0, #126
    beq	.L_skip_22
    b	.L_skip_4
    .ltorg
.L_skip_21:
    cmp	r0, #128
    bne	.L_skip_4
    movs	r0, #1
    ldrb	r2, [r5, #0]
    and	r0, r2
    movs	r2, #76
    cmp	r0, #0
    beq	.L_skip_23
    ldr	r2, =ACTION_PLAYER_1 | ACTION_UNLINK_CARD
.L_skip_23:
    ldrh	r5, [r5, #0]
    lsl	r1, r5, #23
    lsr	r1, r1, #24
    add	r0, r2, #0
    bl	QueueActionParam
    movs	r0, #127
    b	.L_skip_13
    .ltorg
.L_skip_20:
    ldrb	r1, [r5, #0]
    lsl	r0, r1, #31
    lsr	r0, r0, #31
    ldrh	r5, [r5, #0]
    lsl	r1, r5, #23
    lsr	r1, r1, #24
    str	r2, [sp, #0]
    movs	r2, #0
    movs	r3, #1
    bl	RecordSpecialSummon
    movs	r0, #126
    b	.L_skip_13
.L_skip_22:
    movs	r0, #1
    ldrb	r2, [r5, #0]
    and	r0, r2
    movs	r2, #60
    cmp	r0, #0
    beq	.L_skip_24
    ldr	r2, =ACTION_PLAYER_1 | ACTION_CLEAR_CARD_FLAG
.L_skip_24:
    ldrh	r5, [r5, #0]
    lsl	r1, r5, #23
    lsr	r1, r1, #24
    add	r0, r2, #0
    movs	r2, #19
    bl	QueueActionParams
.L_skip_4:
    movs	r0, #0
.L_skip_13:
    add	sp, #4
    pop	{r3, r4, r5}
    mov	r8, r3
    mov	r9, r4
    mov	sl, r5
    pop	{r4, r5, r6, r7}
    pop	{r1}
    bx	r1
    .ltorg
