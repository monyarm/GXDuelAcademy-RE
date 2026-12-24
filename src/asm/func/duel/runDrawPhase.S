.file "runDrawPhase.S"
.thumb
RunDrawPhase:
    push	{r4, r5, r6, r7, lr}
    mov	r7, sl
    mov	r6, r9
    mov	r5, r8
    push	{r5, r6, r7}
    sub	sp, #16
    ldr	r6, .L_pool
    ldr	r1, .L_pool_2
    add	r0, r6, r1
    ldrb	r0, [r0, #0]
    lsl	r2, r0, #30
    lsr	r3, r2, #31
    mov	r8, r3
    movs	r0, #0
    str	r0, [sp, #4]
    add	r1, #6
    add	r4, r6, r1
    ldr	r3, [r4, #0]
    lsl	r0, r3, #9
    lsr	r1, r0, #24
    cmp	r1, #10
    bne	.L_skip
    b	.L_skip_2
.L_skip:
    cmp	r1, #10
    bgt	.L_skip_3
    cmp	r1, #1
    bne	.L_skip_4
    b	.L_skip_5
.L_skip_4:
    cmp	r1, #1
    bgt	.L_skip_6
    cmp	r1, #0
    beq	.L_skip_7
    b	.L_skip_8
    .hword 0x0000   @ pad to 4-byte boundary before the pool
.L_pool:
    .word Duelist
.L_pool_2:
    .word 0x0000562E
.L_skip_6:
    cmp	r1, #2
    bne	.L_skip_9
    b	.L_skip_10
.L_skip_9:
    b	.L_skip_8
.L_skip_3:
    cmp	r1, #100
    beq	.L_skip_11
    cmp	r1, #100
    ble	.L_skip_12
    b	.L_skip_8
.L_skip_12:
    cmp	r1, #11
    bne	.L_skip_13
    b	.L_skip_14
.L_skip_13:
    b	.L_skip_8
.L_skip_11:
    ldr	r0, .L_pool_3
    bl	AskQuestion
    ldr	r2, [r4, #0]
    lsl	r1, r2, #9
    lsr	r1, r1, #24
    add	r1, #1
    movs	r0, #255
    and	r1, r0
    lsl	r1, r1, #15
    ldr	r0, .L_pool_4
    and	r0, r2
    b	.L_skip_15
.L_pool_3:
    .word str_skip_the_draw_phase
.L_pool_4:
    .word 0xFF807FFF
.L_skip_7:
    ldr	r0, [pc, #108]
    movs	r2, #130
    lsl	r2, r2, #2
    add	r0, r0, r2
    ldrb	r0, [r0, #0]
    lsl	r0, r0, #29
    lsr	r0, r0, #29
    cmp	r0, #3
    bne	.L_skip_16
    b	.L_skip_8
.L_skip_16:
    bl	FindStrongestAttackTarget
    ldr	r2, .L_pool_5
    mov	r0, r8
    mul	r0, r2
    add	r4, r0, r6
    ldr	r3, .L_pool_6
    add	r0, r4, r3
    ldrb	r0, [r0, #0]
    lsl	r0, r0, #28
    lsr	r0, r0, #29
    cmp	r0, #0
    beq	.L_skip_17
    movs	r0, #45
    mov	r6, r8
    cmp	r6, #0
    beq	.L_skip_18
    ldr	r0, .L_pool_7
.L_skip_18:
    movs	r1, #0
    bl	QueueActionParam
    ldr	r1, .L_pool_8
    add	r0, r4, r1
    ldrb	r0, [r0, #0]
    lsl	r0, r0, #31
    cmp	r0, #0
    beq	.L_skip_19
    movs	r0, #54
    mov	r2, r8
    cmp	r2, #0
    beq	.L_skip_20
    ldr	r0, .L_pool_9
.L_skip_20:
    ldr	r1, .L_pool_10
    movs	r2, #0
    bl	QueueActionParams
.L_skip_19:
    ldr	r2, .L_pool_11
    ldr	r3, .L_pool_12
    add	r2, r2, r3
    ldr	r0, [r2, #0]
    ldr	r1, .L_pool_13
    and	r0, r1
    movs	r1, #200
    lsl	r1, r1, #14
    b	.L_skip_21
    .hword 0x0000
    lsl	r0, r0, #1
    lsl	r0, r0, #12
.L_pool_5:
    .word 0x00002B08
.L_pool_6:
    .word 0x00002AA6
.L_pool_7:
    .word 0x0000802D
.L_pool_8:
    .word 0x00002AEE
.L_pool_9:
    .word 0x00008036
.L_pool_10:
    .word 0x00001504
.L_pool_11:
    .word Duelist
.L_pool_12:
    .word 0x00005634
.L_pool_13:
    .word 0xFF807FFF
.L_loop:
    mov	r0, r8
    add	r1, r2, #0
    bl	QueueHighlightCard
    b	.L_skip_22
.L_skip_17:
    ldr	r1, .L_pool_14
    add	r0, r4, r1
    ldrb	r0, [r0, #0]
    lsl	r0, r0, #31
    cmp	r0, #0
    beq	.L_skip_23
    movs	r5, #0
    ldrb	r3, [r4, #27]
    lsr	r1, r3, #7
    movs	r0, #63
    ldrb	r3, [r4, #28]
    and	r0, r3
    lsl	r0, r0, #1
    orr	r0, r1
    ldr	r1, [sp, #4]
    cmp	r1, r0
    bge	.L_skip_22
    ldr	r3, .L_pool_15
    mov	sl, r3
    mov	r9, r6
    add	r7, r2, #0
    ldr	r6, .L_pool_16
.L_loop_2:
    mov	r0, r8
    movs	r1, #15
    add	r2, r5, #0
    bl	GetCardLocationAtSlot
    add	r2, r0, #0
    cmp	r2, #255
    beq	.L_skip_24
    movs	r0, #127
    and	r0, r2
    lsl	r1, r0, #2
    add	r1, r1, r0
    lsl	r1, r1, #4
    movs	r0, #128
    and	r0, r2
    asr	r0, r0, #7
    mul	r0, r7
    add	r1, r1, r0
    add	r1, r9
    ldrh	r1, [r1, #36]
    lsl	r0, r1, #17
    lsr	r0, r0, #16
    add	r0, sl
    ldrh	r0, [r0, #0]
    cmp	r0, r6
    beq	.L_loop
.L_skip_24:
    add	r5, #1
    ldrb	r0, [r4, #27]
    lsr	r1, r0, #7
    movs	r0, #63
    ldrb	r2, [r4, #28]
    and	r0, r2
    lsl	r0, r0, #1
    orr	r0, r1
    cmp	r5, r0
    blt	.L_loop_2
.L_skip_22:
    movs	r0, #54
    mov	r3, r8
    cmp	r3, #0
    beq	.L_skip_25
    ldr	r0, .L_pool_17
.L_skip_25:
    ldr	r1, .L_pool_16
    movs	r2, #0
    bl	QueueActionParams
    bl	CleanupCardActions
    movs	r5, #0
    ldr	r4, .L_pool_18
    ldr	r0, .L_pool_19
    mov	r3, r8
    mul	r3, r0
    add	r2, r3, r4
    ldrb	r6, [r2, #27]
    lsr	r1, r6, #7
    movs	r0, #63
    ldrb	r6, [r2, #28]
    and	r0, r6
    lsl	r0, r0, #1
    orr	r0, r1
    cmp	r5, r0
    bge	.L_skip_26
    add	r7, r4, #0
    add	r6, r3, #0
    add	r4, r2, #0
.L_loop_3:
    add	r0, r5, r6
    ldr	r2, .L_pool_20
    add	r1, r7, r2
    add	r0, r0, r1
    ldrb	r0, [r0, #0]
    movs	r1, #1
    movs	r2, #255
    bl	SendCardToGraveyard
    add	r5, #1
    ldrb	r3, [r4, #27]
    lsr	r1, r3, #7
    movs	r0, #63
    ldrb	r2, [r4, #28]
    and	r0, r2
    lsl	r0, r0, #1
    orr	r0, r1
    cmp	r5, r0
    blt	.L_loop_3
.L_skip_26:
    bl	ProcessCardActions
.L_skip_23:
    ldr	r4, .L_pool_18
    ldr	r0, .L_pool_19
    mov	r1, r8
    mul	r1, r0
    add	r1, r1, r4
    ldr	r3, .L_pool_14
    add	r1, r1, r3
    movs	r0, #3
    neg	r0, r0
    ldrb	r6, [r1, #0]
    and	r0, r6
    strb	r0, [r1, #0]
    movs	r0, #21
    mov	r1, r8
    cmp	r1, #0
    beq	.L_skip_27
    ldr	r0, .L_pool_21
.L_skip_27:
    bl	QueueAction
    ldr	r2, .L_pool_22
    add	r3, r4, r2
    ldr	r2, [r3, #0]
    lsl	r1, r2, #9
    lsr	r1, r1, #24
    add	r1, #1
    movs	r0, #255
    and	r1, r0
    lsl	r1, r1, #15
    ldr	r0, .L_pool_23
    and	r0, r2
    orr	r0, r1
    str	r0, [r3, #0]
    movs	r0, #0
    b	.L_skip_28
    .hword 0x0000   @ pad to 4-byte boundary before the pool
.L_pool_14:
    .word 0x00002AEE
.L_pool_15:
    .word card_number_to_id
.L_pool_16:
    .word 0x00001504
.L_pool_17:
    .word 0x00008036
.L_pool_18:
    .word Duelist
.L_pool_19:
    .word 0x00002B08
.L_pool_20:
    .word 0x00002824
.L_pool_21:
    .word 0x00008015
.L_pool_22:
    .word 0x00005634
.L_pool_23:
    .word 0xFF807FFF
.L_skip_5:
    ldr	r0, [pc, #128]
    mov	r3, r8
    mul	r3, r0
    add	r0, r3, #0
    add	r1, r0, r6
    ldrh	r2, [r1, #28]
    lsl	r0, r2, #19
    lsr	r0, r0, #25
    cmp	r0, #0
    bne	.L_skip_29
    ldr	r3, .L_pool_24
    add	r1, r1, r3
    movs	r0, #1
    ldrb	r2, [r1, #0]
    orr	r0, r2
    strb	r0, [r1, #0]
    bl	HandleWinCondition
    ldr	r0, .L_pool_25
    ldr	r3, .L_pool_26
    add	r0, r0, r3
    mov	r1, sp
    ldrb	r1, [r1, #4]
    strb	r1, [r0, #0]
    ldr	r2, .L_pool_27
    add	r0, r6, r2
    mov	r3, sp
    ldrb	r3, [r3, #4]
    strb	r3, [r0, #0]
    ldr	r0, .L_pool_28
    add	r2, r6, r0
    movs	r0, #3
    neg	r0, r0
    ldrb	r1, [r2, #0]
    and	r0, r1
    movs	r1, #2
    neg	r1, r1
    and	r0, r1
    strb	r0, [r2, #0]
    ldr	r1, .L_pool_29
    ldr	r2, .L_pool_30
    add	r1, r1, r2
    movs	r0, #33
    neg	r0, r0
    ldrb	r3, [r1, #0]
    and	r0, r3
    strb	r0, [r1, #0]
    ldr	r2, .L_pool_31
    ldr	r0, .L_pool_32
    ldrh	r1, [r2, #0]
    and	r0, r1
    movs	r1, #18
    orr	r0, r1
    strh	r0, [r2, #0]
    ldr	r0, [r4, #0]
    ldr	r1, .L_pool_33
    and	r0, r1
    str	r0, [r4, #0]
    ldr	r2, .L_pool_34
    add	r1, r6, r2
    ldr	r0, .L_pool_35
    ldrh	r3, [r1, #0]
    and	r0, r3
    strh	r0, [r1, #0]
    movs	r0, #0
    b	.L_skip_28
    cmp	r3, #8
    .hword 0x0000   @ pad to 4-byte boundary before the pool
.L_pool_24:
    .word 0x00002AA4
.L_pool_25:
    .word ActionQueue
.L_pool_26:
    .word 0x0000090C
.L_pool_27:
    .word 0x0000563C
.L_pool_28:
    .word 0x00005628
.L_pool_29:
    .word DuelEngine
.L_pool_30:
    .word 0x0000034F
.L_pool_31:
    .word DuelProgress
.L_pool_32:
    .word 0xFFFFFE01
.L_pool_33:
    .word 0xFF807FFF
.L_pool_34:
    .word 0x00005636
.L_pool_35:
    .word 0xFFFF807F
.L_skip_29:
    mov	r0, r8
    cmp	r0, #0
    beq	.L_skip_30
    ldr	r1, .L_pool_36
    add	r0, r6, r1
    ldrh	r0, [r0, #0]
    cmp	r0, #1
    bgt	.L_skip_30
    cmp	r0, #0
    blt	.L_skip_30
    ldr	r0, .L_pool_37
    movs	r2, #130
    lsl	r2, r2, #2
    add	r0, r0, r2
    ldrh	r0, [r0, #0]
    lsl	r4, r0, #22
    lsr	r0, r4, #26
    cmp	r0, #23
    bne	.L_skip_31
    add	r4, r0, #0
    ldr	r0, .L_pool_38
    bl	CardIdToNumber
    lsl	r0, r0, #16
    lsr	r0, r0, #16
    bl	GetCardNameFromOrdId
    add	r2, r0, #0
    add	r0, r4, #0
    movs	r1, #1
    movs	r3, #0
    bl	ShowEffectActivationDialogue
    b	.L_skip_30
.L_pool_36:
    .word 0x0000562C
.L_pool_37:
    .word SysState
.L_pool_38:
    .word 0x000013A7
.L_skip_31:
    lsr	r0, r4, #26
    movs	r1, #1
    movs	r2, #0
    movs	r3, #0
    bl	ShowEffectActivationDialogue
.L_skip_30:
    mov	r0, r8
    movs	r1, #1
    bl	DrawCards
    mov	r0, r8
    bl	GainFromSolemnWishes
    movs	r3, #255
    str	r3, [sp, #8]
    movs	r6, #0
    str	r6, [sp, #0]
    movs	r0, #0
    str	r0, [sp, #4]
    movs	r1, #5
    mov	sl, r1
    ldr	r2, .L_pool_39
    mov	r9, r2
.L_loop_4:
    movs	r0, #11
    mov	r3, r8
    mul	r3, r0
    add	r0, r3, #0
    add	r0, sl
    ldr	r1, .L_pool_40
    add	r1, r9
    add	r0, r0, r1
    ldrb	r4, [r0, #0]
    cmp	r4, #255
    beq	.L_skip_32
    movs	r2, #127
    add	r1, r4, #0
    and	r1, r2
    add	r0, r1, #0
    sub	r0, #100
    cmp	r0, #26
    bls	.L_skip_32
    lsl	r0, r1, #2
    add	r0, r0, r1
    lsl	r0, r0, #4
    movs	r6, #128
    lsr	r1, r4, #7
    ldr	r7, .L_pool_41
    mul	r1, r7
    add	r0, r0, r1
    mov	r1, r9
    add	r5, r0, r1
    add	r0, r5, #0
    add	r0, #51
    ldrb	r0, [r0, #0]
    lsl	r0, r0, #27
    cmp	r0, #0
    bge	.L_skip_32
    add	r0, r4, #0
    movs	r1, #31
    str	r2, [sp, #12]
    bl	TestCardFlagAt
    lsl	r0, r0, #16
    ldr	r2, [sp, #12]
    cmp	r0, #0
    bne	.L_skip_32
    ldr	r0, .L_pool_42
    ldrh	r5, [r5, #36]
    lsl	r1, r5, #17
    lsr	r1, r1, #16
    add	r1, r1, r0
    ldr	r0, .L_pool_43
    ldrh	r1, [r1, #0]
    cmp	r1, r0
    bne	.L_skip_32
    mov	r0, r8
    mul	r0, r7
    mov	r3, r9
    add	r1, r0, r3
    ldrh	r3, [r1, #28]
    lsl	r0, r3, #19
    lsr	r0, r0, #25
    cmp	r0, #0
    beq	.L_skip_32
    movs	r0, #1
    str	r0, [sp, #4]
    ldr	r3, .L_pool_44
    add	r0, r1, r3
    ldrb	r0, [r0, #0]
    str	r0, [sp, #8]
    ldr	r3, .L_pool_45
    and	r0, r2
    lsl	r1, r0, #2
    add	r1, r1, r0
    lsl	r1, r1, #4
    ldr	r0, [sp, #8]
    and	r6, r0
    asr	r0, r6, #7
    mul	r0, r7
    add	r1, r1, r0
    add	r1, r9
    ldrh	r1, [r1, #36]
    lsl	r2, r1, #17
    lsr	r0, r2, #15
    add	r0, r0, r3
    ldr	r0, [r0, #0]
    movs	r1, #248
    lsl	r1, r1, #17
    and	r0, r1
    lsr	r0, r0, #20
    cmp	r0, #20
    bhi	.L_skip_33
    lsr	r0, r2, #15
    add	r0, r0, r3
    ldr	r0, [r0, #0]
    movs	r1, #192
    lsl	r1, r1, #12
    and	r0, r1
    cmp	r0, #0
    bne	.L_skip_33
    mov	r0, r8
    ldr	r1, [sp, #4]
    and	r0, r1
    lsl	r0, r0, #31
    movs	r1, #176
    lsl	r1, r1, #18
    orr	r4, r1
    orr	r0, r4
    movs	r3, #255
    lsl	r3, r3, #8
    add	r2, r3, #0
    ldr	r1, [sp, #8]
    orr	r1, r2
    bl	TriggerCardEffectEventAtLocation
    movs	r6, #1
    str	r6, [sp, #0]
    b	.L_skip_32
.L_pool_39:
    .word Duelist
.L_pool_40:
    .word 0x00005610
.L_pool_41:
    .word 0x00002B08
.L_pool_42:
    .word card_number_to_id
.L_pool_43:
    .word 0x000016CD
.L_pool_44:
    .word 0x000028A4
.L_pool_45:
    .word card_stats
.L_skip_33:
    mov	r0, r8
    add	r1, r4, #0
    bl	QueueShowSummonFromHand
.L_skip_32:
    movs	r0, #1
    add	sl, r0
    mov	r1, sl
    cmp	r1, #9
    bgt	.L_skip_34
    b	.L_loop_4
.L_skip_34:
    ldr	r2, [sp, #0]
    cmp	r2, #0
    bne	.L_skip_35
    ldr	r2, .L_pool_46
    ldr	r3, .L_pool_47
    add	r1, r2, r3
    movs	r0, #2
    ldrb	r1, [r1, #0]
    and	r0, r1
    cmp	r0, #0
    bne	.L_skip_36
    ldr	r6, [sp, #4]
    cmp	r6, #0
    beq	.L_skip_36
    ldr	r0, .L_pool_48
    add	r2, r2, r0
    ldr	r0, [r2, #0]
    ldr	r1, .L_pool_49
    and	r0, r1
    movs	r1, #160
    lsl	r1, r1, #11
    b	.L_skip_21
.L_pool_46:
    .word Duelist
.L_pool_47:
    .word 0x0000562E
.L_pool_48:
    .word 0x00005634
.L_pool_49:
    .word 0xFF807FFF
.L_skip_36:
    ldr	r0, [pc, #60]
    ldr	r1, .L_pool_51
    add	r0, r0, r1
    ldrb	r0, [r0, #0]
    lsl	r0, r0, #30
    lsr	r0, r0, #31
    ldr	r3, [sp, #8]
    lsl	r2, r3, #24
    lsr	r2, r2, #24
    movs	r6, #255
    lsl	r6, r6, #8
    add	r1, r6, #0
    orr	r2, r1
    movs	r1, #1
    bl	TriggerCardEffectEvent
.L_skip_35:
    ldr	r2, .L_pool_50
    ldr	r0, .L_pool_52
    add	r2, r2, r0
    ldr	r3, [r2, #0]
    lsl	r1, r3, #9
    lsr	r1, r1, #24
    add	r1, #1
    movs	r0, #255
    and	r1, r0
    lsl	r1, r1, #15
    ldr	r0, .L_pool_53
    and	r0, r3
.L_skip_21:
    orr	r0, r1
    str	r0, [r2, #0]
    movs	r0, #0
    b	.L_skip_28
.L_pool_50:
    .word Duelist
.L_pool_51:
    .word 0x0000562E
.L_pool_52:
    .word 0x00005634
.L_pool_53:
    .word 0xFF807FFF
.L_skip_10:
    lsr	r0, r0, #24
    add	r0, #1
    movs	r1, #255
    and	r0, r1
    lsl	r0, r0, #15
    ldr	r1, .L_pool_54
    and	r1, r3
    orr	r1, r0
    str	r1, [r4, #0]
    movs	r0, #0
    b	.L_skip_28
    .hword 0x0000   @ pad to 4-byte boundary before the pool
.L_pool_54:
    .word 0xFF807FFF
.L_skip_2:
    ldr	r0, [pc, #24]
    bl	AskQuestion
    ldr	r2, [r4, #0]
    lsl	r1, r2, #9
    lsr	r1, r1, #24
    add	r1, #1
    movs	r0, #255
    and	r1, r0
    lsl	r1, r1, #15
    ldr	r0, .L_pool_55
    and	r0, r2
    b	.L_skip_15
    .hword 0x0000
.ifdef REGION_JP
    .word str_select_5_s_7_monster_to_offer + 0x32
.else
    .word str_select_5_s_7_monster_to_offer + 0x20
.endif
.L_pool_55:
    .word 0xFF807FFF
.L_skip_14:
    lsr	r0, r2, #31
    ldr	r1, [sp, #8]
    lsl	r2, r1, #24
    lsr	r2, r2, #24
    movs	r3, #255
    lsl	r3, r3, #8
    add	r1, r3, #0
    orr	r2, r1
    movs	r1, #1
    bl	TriggerCardEffectEvent
    ldr	r0, [r4, #0]
    ldr	r1, .L_pool_56
    and	r0, r1
    movs	r1, #128
    lsl	r1, r1, #9
.L_skip_15:
    orr	r0, r1
    str	r0, [r4, #0]
    movs	r0, #0
    b	.L_skip_28
.L_pool_56:
    .word 0xFF807FFF
.L_skip_8:
    movs	r0, #1
.L_skip_28:
    add	sp, #16
    pop	{r3, r4, r5}
    mov	r8, r3
    mov	r9, r4
    mov	sl, r5
    pop	{r4, r5, r6, r7}
    pop	{r1}
    bx	r1
    .hword 0x0000   @ pad to 4-byte boundary
