.file "runEndPhase.S"
.thumb
RunEndPhase:
    push	{r4, r5, r6, r7, lr}
    mov	r7, sl
    mov	r6, r9
    mov	r5, r8
    push	{r5, r6, r7}
    sub	sp, #16
    ldr	r0, =Duelist
    ldr	r1, =TargetSelect - Duelist + TargetSelect_duel_music_enabled
    add	r7, r0, r1
    ldrb	r3, [r7, #0]
    lsl	r2, r3, #30
    lsr	r1, r2, #31
    mov	r8, r1
    ldr	r3, =TargetSelect - Duelist + TargetSelect_unused_24_0
    add	r6, r0, r3
    ldr	r4, [r6, #0]
    lsl	r3, r4, #9
    lsr	r1, r3, #24
    add	r5, r0, #0
    cmp	r1, #1
    beq	.L_skip
    cmp	r1, #1
    bgt	.L_skip_2
    cmp	r1, #0
    beq	.L_skip_3
    b	.L_skip_4
    .ltorg
.L_skip_2:
    cmp	r1, #2
    bne	.L_skip_5
    b	.L_skip_6
.L_skip_5:
    cmp	r1, #3
    bne	.L_skip_7
    b	.L_skip_8
.L_skip_7:
    b	.L_skip_4
.L_skip_3:
    ldr	r0, =DUELIST_SIZE
    mov	r1, r8
    mul	r1, r0
    add	r0, r1, #0
    add	r0, r0, r5
    ldr	r2, =Duelist_skip_turn
    add	r0, r0, r2
    ldrb	r0, [r0, #0]
    lsl	r0, r0, #26
    cmp	r0, #0
    bge	.L_skip_9
    movs	r0, #47
    mov	r3, r8
    cmp	r3, #0
    beq	.L_skip_10
    ldr	r0, =ACTION_PLAYER_1 | ACTION_SKIP_BATTLE
.L_skip_10:
    movs	r1, #0
    bl	QueueActionParam
.L_skip_9:
    movs	r0, #26
    mov	r1, r8
    cmp	r1, #0
    beq	.L_skip_11
    ldr	r0, =ACTION_PLAYER_1 | ACTION_ENTER_END_PHASE
.L_skip_11:
    bl	QueueAction
    ldr	r2, =Duelist
    ldr	r3, =TargetSelect - Duelist + TargetSelect_phase_frames + 0x1
    add	r1, r2, r3
    movs	r0, #127
    ldrb	r3, [r1, #0]
    and	r0, r3
    strb	r0, [r1, #0]
    ldr	r0, =TargetSelect - Duelist + TargetSelect_unused_28_7
    add	r1, r2, r0
    movs	r0, #128
    neg	r0, r0
    ldrb	r3, [r1, #0]
    and	r0, r3
    strb	r0, [r1, #0]
    ldr	r0, =~TargetSelect_unused_28_7_MASK
    ldrh	r3, [r1, #0]
    and	r0, r3
    strh	r0, [r1, #0]
    ldr	r0, =TargetSelect - Duelist + TargetSelect_unused_24_0
    add	r2, r2, r0
    b	.L_skip_12
    .ltorg
.L_skip:
    bl	CleanupCardActions
    movs	r1, #0
    mov	sl, r1
.L_loop_2:
    movs	r2, #0
    str	r2, [sp, #8]
    mov	r3, sl
    add	r3, #1
    str	r3, [sp, #12]
.L_loop:
    movs	r0, #11
    mov	r1, sl
    mul	r1, r0
    add	r0, r1, #0
    ldr	r2, [sp, #8]
    add	r0, r2, r0
    ldr	r3, =Duelist
    ldr	r2, =TargetSelect - Duelist
    add	r1, r3, r2
    add	r0, r0, r1
    ldrb	r5, [r0, #0]
    cmp	r5, #255
    bne	.L_skip_13
    b	.L_skip_14
.L_skip_13:
    movs	r3, #127
    mov	r9, r3
    add	r0, r5, #0
    and	r0, r3
    lsl	r1, r0, #2
    add	r1, r1, r0
    lsl	r1, r1, #4
    lsr	r2, r5, #7
    ldr	r0, =DUELIST_SIZE
    mul	r0, r2
    add	r1, r1, r0
    ldr	r0, =Duelist
    add	r7, r1, r0
    ldr	r0, [r7, #48]
    lsl	r0, r0, #12
    mov	ip, r0
    movs	r6, #128
    lsr	r4, r0, #31
    lsr	r0, r0, #24
    mov	r2, r9
    and	r2, r0
    ldrh	r1, [r7, #36]
    lsl	r0, r1, #17
    add	r1, r7, #0
    add	r1, #58
    ldrb	r3, [r1, #0]
    ldr	r1, =card_number_to_id
    lsr	r0, r0, #16
    add	r0, r0, r1
    ldrh	r1, [r0, #0]
    ldr	r0, =CARD_FUSHI_NO_TORI
    cmp	r1, r0
    bgt	.L_skip_15
    sub	r0, #9
    cmp	r1, r0
    blt	.L_skip_16
    b	.L_skip_17
.L_skip_16:
    ldr	r0, =CARD_KARATE_MAN
    cmp	r1, r0
    bne	.L_skip_18
    b	.L_skip_19
.L_skip_18:
    cmp	r1, r0
    bgt	.L_skip_20
    ldr	r0, =CARD_SWORDS_OF_REVEALING_LIGHT
    cmp	r1, r0
    bne	.L_skip_21
    b	.L_skip_22
.L_skip_21:
    cmp	r1, r0
    bgt	.L_skip_23
    ldr	r0, =CARD_ORD_4029
    cmp	r1, r0
    bne	.L_skip_24
    b	.L_skip_25
.L_skip_24:
    b	.L_skip_14
    .ltorg
.L_skip_23:
    movs	r0, #149
    lsl	r0, r0, #5
    cmp	r1, r0
    bne	.L_skip_26
    b	.L_skip_27
.L_skip_26:
    add	r0, #12
    cmp	r1, r0
    bne	.L_skip_28
    b	.L_skip_29
.L_skip_28:
    b	.L_skip_14
.L_skip_20:
    ldr	r0, =CARD_GOBLIN_ATTACK_FORCE
    cmp	r1, r0
    bne	.L_skip_30
    b	.L_skip_31
.L_skip_30:
    cmp	r1, r0
    bgt	.L_skip_32
    sub	r0, #25
    cmp	r1, r0
    bne	.L_skip_33
    b	.L_skip_34
.L_skip_33:
    b	.L_skip_14
    .ltorg
.L_skip_32:
    ldr	r0, =CARD_DESTINY_BOARD
    cmp	r1, r0
    bne	.L_skip_35
    b	.L_skip_36
.L_skip_35:
    add	r0, #31
    cmp	r1, r0
    bne	.L_skip_37
    b	.L_skip_38
.L_skip_37:
    b	.L_skip_14
    .ltorg
.L_skip_15:
    ldr	r0, =CARD_MIRAGE_KNIGHT
    cmp	r1, r0
    bne	.L_skip_39
    b	.L_skip_40
.L_skip_39:
    cmp	r1, r0
    bgt	.L_skip_41
    sub	r0, #221
    cmp	r1, r0
    bne	.L_skip_42
    b	.L_skip_31
.L_skip_42:
    cmp	r1, r0
    bgt	.L_skip_43
    sub	r0, #64
    cmp	r1, r0
    beq	.L_skip_17
    add	r0, #26
    b	.L_skip_44
    .ltorg
.L_skip_43:
    movs	r0, #173
    lsl	r0, r0, #5
    cmp	r1, r0
    bne	.L_skip_45
    b	.L_skip_46
.L_skip_45:
    add	r0, #50
    b	.L_skip_47
.L_skip_41:
    ldr	r0, =CARD_LABYRINTH_OF_NIGHTMARE
    cmp	r1, r0
    bne	.L_skip_48
    b	.L_skip_49
.L_skip_48:
    cmp	r1, r0
    bgt	.L_skip_50
    ldr	r0, =CARD_TSUKUYOMI
    cmp	r1, r0
    beq	.L_skip_17
    ldr	r0, =CARD_THE_FIRST_SARCOPHAGUS
.L_skip_44:
    cmp	r1, r0
    bne	.L_skip_51
    b	.L_skip_36
.L_skip_51:
    b	.L_skip_14
    .ltorg
.L_skip_50:
    ldr	r0, =CARD_GOBLIN_ELITE_ATTACK_FORCE
    cmp	r1, r0
    bne	.L_skip_52
    b	.L_skip_31
.L_skip_52:
    add	r0, #3
.L_skip_47:
    cmp	r1, r0
    bne	.L_skip_53
    b	.L_skip_31
.L_skip_53:
    b	.L_skip_14
    .ltorg
.L_skip_17:
    cmp	r2, #0
    beq	.L_skip_54
    b	.L_skip_14
.L_skip_54:
    movs	r0, #127
    and	r0, r5
    lsl	r1, r0, #2
    add	r1, r1, r0
    lsl	r1, r1, #4
    movs	r3, #128
    lsr	r2, r5, #7
    ldr	r0, =DUELIST_SIZE
    mul	r0, r2
    add	r1, r1, r0
    ldr	r2, =Duelist
    add	r1, r1, r2
    add	r0, r1, #0
    add	r0, #51
    ldrb	r0, [r0, #0]
    lsl	r0, r0, #27
    cmp	r0, #0
    blt	.L_skip_55
    b	.L_skip_14
.L_skip_55:
    ldr	r0, [r1, #48]
    lsl	r0, r0, #12
    lsr	r0, r0, #24
    and	r3, r0
    lsl	r1, r3, #8
    movs	r0, #4
    b	.L_skip_56
    .ltorg
.L_skip_25:
    cmp	r4, r8
    beq	.L_skip_57
    b	.L_skip_14
.L_skip_57:
    cmp	r2, #0
    beq	.L_skip_58
    b	.L_skip_14
.L_skip_58:
    add	r0, r7, #0
    add	r0, #51
    ldrb	r0, [r0, #0]
    lsl	r0, r0, #27
    cmp	r0, #0
    blt	.L_skip_59
    b	.L_skip_14
.L_skip_59:
    mov	r3, ip
    lsr	r0, r3, #24
    and	r6, r0
    lsl	r1, r6, #8
    movs	r0, #4
    b	.L_skip_56
.L_skip_22:
    movs	r0, #1
    mov	r1, r8
    sub	r0, r0, r1
    cmp	r4, r0
    beq	.L_skip_60
    b	.L_skip_14
.L_skip_60:
    cmp	r2, #5
    beq	.L_skip_61
    b	.L_skip_14
.L_skip_61:
    add	r0, r7, #0
    add	r0, #51
    ldrb	r0, [r0, #0]
    lsl	r0, r0, #27
    cmp	r0, #0
    blt	.L_skip_62
    b	.L_skip_14
.L_skip_62:
    cmp	r3, #2
    beq	.L_skip_63
    cmp	r3, #2
    bgt	.L_skip_64
    cmp	r3, #0
    bge	.L_skip_65
    b	.L_skip_14
.L_skip_65:
    b	.L_skip_66
.L_skip_64:
    cmp	r3, #3
    beq	.L_skip_66
    b	.L_skip_14
.L_skip_66:
    movs	r0, #64
    mov	r2, r8
    cmp	r2, #1
    bne	.L_skip_67
    b	.L_skip_68
.L_skip_67:
    b	.L_skip_69
.L_skip_27:
    add	r0, r5, #0
    movs	r1, #14
    bl	TestCardFlagAt
    lsl	r0, r0, #16
    cmp	r0, #0
    bne	.L_skip_70
    b	.L_skip_14
.L_skip_70:
    ldr	r0, [r7, #48]
    lsl	r2, r0, #12
    lsr	r1, r2, #24
    mov	r0, r9
    and	r0, r1
    cmp	r0, #0
    beq	.L_skip_71
    b	.L_skip_14
.L_skip_71:
    add	r0, r1, #0
    and	r6, r0
    lsl	r0, r6, #24
    movs	r1, #166
    lsl	r1, r1, #20
    b	.L_skip_72
.L_skip_29:
    cmp	r4, r8
    beq	.L_skip_73
    b	.L_skip_14
.L_skip_73:
    add	r0, r7, #0
    add	r0, #51
    ldrb	r0, [r0, #0]
    lsl	r0, r0, #27
    cmp	r0, #0
    blt	.L_skip_74
    b	.L_skip_14
.L_skip_74:
    movs	r0, #64
    mov	r1, r8
    cmp	r1, #0
    beq	.L_skip_75
    ldr	r0, =ACTION_PLAYER_1 | ACTION_INCREMENT_TURN_COUNTER
.L_skip_75:
    add	r4, r5, #0
    add	r1, r4, #0
    bl	QueueActionParam
    movs	r0, #1
    mov	r2, r8
    cmp	r2, #0
    beq	.L_skip_76
    ldr	r0, =ACTION_PLAYER_1 | ACTION_REFRESH_SELECTED_CARD
.L_skip_76:
    add	r1, r4, #0
    bl	QueueActionParam
    mov	r0, r8
    add	r1, r5, #0
    bl	QueueShowSummonFromHand
    b	.L_skip_14
    .ltorg
.L_skip_19:
    cmp	r4, r8
    beq	.L_skip_77
    b	.L_skip_14
.L_skip_77:
    cmp	r2, #0
    beq	.L_skip_78
    b	.L_skip_14
.L_skip_78:
    add	r0, r5, #0
    movs	r1, #14
    bl	TestCardFlagAt
    lsl	r0, r0, #16
    cmp	r0, #0
    beq	.L_skip_79
    b	.L_skip_14
.L_skip_79:
    ldr	r0, [r7, #48]
    lsl	r0, r0, #12
    lsr	r0, r0, #24
    and	r6, r0
    lsl	r1, r6, #8
    movs	r0, #65
    b	.L_skip_56
.L_skip_34:
    movs	r0, #1
    mov	r1, r8
    sub	r0, r0, r1
    cmp	r4, r0
    beq	.L_skip_80
    b	.L_skip_14
.L_skip_80:
    cmp	r2, #5
    beq	.L_skip_81
    b	.L_skip_14
.L_skip_81:
    add	r0, r7, #0
    add	r0, #51
    ldrb	r0, [r0, #0]
    lsl	r0, r0, #27
    cmp	r0, #0
    blt	.L_skip_82
    b	.L_skip_14
.L_skip_82:
    cmp	r3, #1
    beq	.L_skip_63
    cmp	r3, #1
    bgt	.L_skip_83
    cmp	r3, #0
    beq	.L_skip_84
    b	.L_skip_14
.L_skip_83:
    cmp	r3, #2
    beq	.L_skip_84
    b	.L_skip_14
.L_skip_84:
    movs	r0, #64
    mov	r2, r8
    cmp	r2, #1
    beq	.L_skip_68
    b	.L_skip_69
.L_skip_63:
    movs	r0, #64
    mov	r3, r8
    cmp	r3, #1
    beq	.L_skip_85
    ldr	r0, =ACTION_PLAYER_1 | ACTION_INCREMENT_TURN_COUNTER
.L_skip_85:
    add	r4, r5, #0
    add	r1, r4, #0
    bl	QueueActionParam
    add	r0, r5, #0
    movs	r1, #31
    bl	TestCardFlagAt
    lsl	r0, r0, #16
    cmp	r0, #0
    beq	.L_skip_86
    b	.L_skip_14
.L_skip_86:
    ldr	r0, [r7, #48]
    lsl	r0, r0, #12
    lsr	r0, r0, #24
    and	r6, r0
    lsl	r1, r6, #8
    movs	r0, #65
    orr	r1, r0
    add	r0, r5, #0
    add	r2, r4, #0
    bl	SendCardToGraveyard
    b	.L_skip_14
    .ltorg
.L_skip_38:
    cmp	r2, #0
    beq	.L_skip_87
    b	.L_skip_14
.L_skip_87:
    ldr	r1, =TargetSelect + TargetSelect_duel_music_enabled
    ldrb	r1, [r1, #0]
    lsl	r0, r1, #30
    lsr	r0, r0, #31
    movs	r6, #1
    sub	r0, r6, r0
    cmp	r4, r0
    beq	.L_skip_88
    b	.L_skip_14
.L_skip_88:
    add	r0, r7, #0
    add	r0, #51
    ldrb	r0, [r0, #0]
    lsl	r0, r0, #27
    cmp	r0, #0
    blt	.L_skip_89
    b	.L_skip_14
.L_skip_89:
    add	r0, r4, #0
    add	r1, r5, #0
    movs	r2, #5
    bl	CanActivateOnEvent
    cmp	r0, #0
    bne	.L_skip_90
    b	.L_skip_14
.L_skip_90:
    and	r4, r6
    lsl	r0, r4, #31
    movs	r1, #166
    lsl	r1, r1, #20
    b	.L_skip_72
    .ltorg
.L_skip_46:
    cmp	r4, r8
    beq	.L_skip_91
    b	.L_skip_14
.L_skip_91:
    cmp	r2, #5
    beq	.L_skip_92
    b	.L_skip_14
.L_skip_92:
    add	r0, r7, #0
    add	r0, #51
    ldrb	r0, [r0, #0]
    lsl	r0, r0, #27
    cmp	r0, #0
    blt	.L_skip_93
    b	.L_skip_14
.L_skip_93:
    movs	r0, #64
    mov	r2, r8
    cmp	r2, #0
    beq	.L_skip_68
.L_skip_69:
    ldr	r0, =ACTION_PLAYER_1 | ACTION_INCREMENT_TURN_COUNTER
.L_skip_68:
    add	r1, r5, #0
    bl	QueueActionParam
    b	.L_skip_14
    .ltorg
.L_skip_40:
    cmp	r4, r8
    beq	.L_skip_94
    b	.L_skip_14
.L_skip_94:
    cmp	r2, #0
    bne	.L_skip_14
    add	r0, r5, #0
    movs	r1, #14
    bl	TestCardFlagAt
    lsl	r0, r0, #16
    cmp	r0, #0
    beq	.L_skip_14
    ldr	r0, [r7, #48]
    lsl	r0, r0, #12
    lsr	r0, r0, #24
    and	r6, r0
    lsl	r1, r6, #8
    movs	r0, #2
.L_skip_56:
    orr	r1, r0
    add	r2, r5, #0
    add	r0, r2, #0
    bl	SendCardToGraveyard
    b	.L_skip_14
.L_skip_31:
    cmp	r4, r8
    bne	.L_skip_14
    cmp	r2, #0
    bne	.L_skip_14
    add	r0, r5, #0
    movs	r1, #9
    bl	TestCardFlagAt
    lsl	r0, r0, #16
    cmp	r0, #0
    beq	.L_skip_14
    add	r0, r5, #0
    movs	r1, #14
    bl	TestCardFlagAt
    lsl	r0, r0, #16
    cmp	r0, #0
    beq	.L_skip_95
    add	r1, r5, #0
    ldr	r0, =ACTION_PLAYER_1 | ACTION_CLEAR_CARD_FLAG
    movs	r2, #14
    bl	QueueActionParams
    b	.L_skip_14
    .ltorg
.L_skip_95:
    add	r1, r5, #0
    ldr	r0, =ACTION_PLAYER_1 | ACTION_CLEAR_CARD_FLAG
    movs	r2, #9
    bl	QueueActionParams
    b	.L_skip_14
    .ltorg
.L_skip_36:
    movs	r6, #1
    mov	r3, r8
    sub	r0, r6, r3
    cmp	r4, r0
    bne	.L_skip_14
    cmp	r2, #5
    bne	.L_skip_14
    movs	r1, #127
    and	r1, r5
    lsl	r0, r1, #2
    add	r0, r0, r1
    lsl	r0, r0, #4
    lsr	r2, r5, #7
    ldr	r1, =DUELIST_SIZE
    mul	r1, r2
    add	r0, r0, r1
    ldr	r1, =Duelist
    add	r0, r0, r1
    add	r0, #51
    ldrb	r0, [r0, #0]
    lsl	r0, r0, #27
    cmp	r0, #0
    bge	.L_skip_14
    add	r0, r5, #0
    movs	r1, #31
    bl	TestCardFlagAt
    lsl	r0, r0, #16
    cmp	r0, #0
    bne	.L_skip_14
    and	r4, r6
    lsl	r0, r4, #31
    movs	r1, #172
    lsl	r1, r1, #20
.L_skip_72:
    orr	r5, r1
    orr	r0, r5
    movs	r1, #0
    bl	TriggerCardEffectEventAtLocation
    b	.L_skip_14
    .ltorg
.L_skip_49:
    cmp	r2, #5
    bne	.L_skip_14
    add	r0, r7, #0
    add	r0, #51
    ldrb	r0, [r0, #0]
    lsl	r0, r0, #27
    cmp	r0, #0
    bge	.L_skip_14
    add	r0, r5, #0
    movs	r1, #31
    bl	TestCardFlagAt
    lsl	r0, r0, #16
    cmp	r0, #0
    bne	.L_skip_14
    lsl	r0, r4, #31
    movs	r1, #172
    lsl	r1, r1, #20
    orr	r5, r1
    orr	r0, r5
    movs	r1, #0
    bl	TriggerCardEffectEventAtLocation
.L_skip_14:
    ldr	r2, [sp, #8]
    add	r2, #1
    str	r2, [sp, #8]
    cmp	r2, #10
    bgt	.L_skip_96
    b	.L_loop
.L_skip_96:
    ldr	r3, [sp, #12]
    mov	sl, r3
    cmp	r3, #1
    bgt	.L_skip_97
    b	.L_loop_2
.L_skip_97:
    bl	ProcessCardActions
    ldr	r0, =EffectContext
    movs	r1, #192
    lsl	r1, r1, #2
    add	r0, r0, r1
    ldrh	r0, [r0, #0]
    cmp	r0, #0
    beq	.L_skip_98
    b	.L_skip_99
.L_skip_98:
    ldr	r0, =Duelist
    ldr	r2, =TargetSelect - Duelist + TargetSelect_duel_music_enabled
    add	r0, r0, r2
    ldrb	r0, [r0, #0]
    lsl	r0, r0, #30
    lsr	r0, r0, #31
    movs	r1, #5
    movs	r2, #0
    bl	TriggerCardEffectEvent
    b	.L_skip_99
    .ltorg
.L_loop_4:
    ldrb	r5, [r5, #0]
    lsl	r0, r5, #30
    lsr	r0, r0, #31
    add	r1, r3, #0
    bl	QueueShowSummonFromHand
    b	.L_skip_100
.L_skip_6:
    lsr	r0, r2, #31
    ldr	r1, =DUELIST_SIZE
    mul	r0, r1
    add	r0, r0, r5
    ldr	r3, =Duelist_countdown_active
    add	r0, r0, r3
    ldr	r0, [r0, #0]
    lsl	r0, r0, #15
    lsr	r0, r0, #28
    cmp	r0, #0
    beq	.L_skip_99
    movs	r0, #0
    mov	r8, r0
    mov	sl, r0
    lsr	r0, r2, #31
    mul	r0, r1
    add	r0, r0, r5
    add	r0, r0, r3
    ldr	r0, [r0, #0]
    lsl	r0, r0, #15
    lsr	r0, r0, #28
    cmp	r8, r0
    bge	.L_skip_101
    add	r6, r5, #0
    add	r5, r7, #0
    add	r4, r1, #0
.L_loop_3:
    ldrb	r1, [r5, #0]
    lsl	r0, r1, #30
    lsr	r0, r0, #31
    mul	r0, r4
    add	r0, sl
    ldr	r2, =Duelist_power_bond_monsters
    add	r1, r6, r2
    add	r0, r0, r1
    ldrb	r0, [r0, #0]
    bl	GetOriginalAtk
    add	r8, r0
    movs	r3, #1
    add	sl, r3
    ldrb	r1, [r5, #0]
    lsl	r0, r1, #30
    lsr	r0, r0, #31
    mul	r0, r4
    add	r0, r0, r6
    ldr	r2, =Duelist_countdown_active
    add	r0, r0, r2
    ldr	r0, [r0, #0]
    lsl	r0, r0, #15
    lsr	r0, r0, #28
    cmp	sl, r0
    blt	.L_loop_3
.L_skip_101:
    movs	r3, #0
    mov	sl, r3
    ldr	r4, =Duelist
    ldr	r0, =TargetSelect - Duelist + TargetSelect_duel_music_enabled
    add	r5, r4, r0
    ldr	r7, =card_number_to_id
    ldr	r6, =CARD_POWER_BOND
.L_loop_5:
    ldrb	r1, [r5, #0]
    lsl	r0, r1, #30
    lsr	r0, r0, #31
    movs	r1, #5
    mov	r2, sl
    bl	GetCardLocationAtSlot
    add	r3, r0, #0
    cmp	r3, #255
    beq	.L_skip_102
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
    add	r1, r1, r4
    ldrh	r1, [r1, #36]
    lsl	r0, r1, #17
    lsr	r0, r0, #16
    add	r0, r0, r7
    ldrh	r0, [r0, #0]
    cmp	r0, r6
    beq	.L_loop_4
.L_skip_102:
    movs	r2, #1
    add	sl, r2
    mov	r3, sl
    cmp	r3, #4
    ble	.L_loop_5
.L_skip_100:
    ldr	r5, =Duelist
    ldr	r0, =TargetSelect - Duelist + TargetSelect_duel_music_enabled
    add	r4, r5, r0
    ldrb	r1, [r4, #0]
    lsl	r0, r1, #30
    lsr	r0, r0, #31
    mov	r1, r8
    bl	InflictDamage
    ldrb	r4, [r4, #0]
    lsl	r0, r4, #30
    lsr	r0, r0, #31
    ldr	r1, =DUELIST_SIZE
    mul	r1, r0
    add	r1, r1, r5
    ldr	r2, =Duelist_countdown_active
    add	r1, r1, r2
    ldr	r0, [r1, #0]
    ldr	r2, =0xFFFE1FFF
    and	r0, r2
    str	r0, [r1, #0]
.L_skip_99:
    ldr	r2, =Duelist
    ldr	r3, =TargetSelect - Duelist + TargetSelect_unused_24_0
    add	r2, r2, r3
.L_skip_12:
    ldr	r3, [r2, #0]
    lsl	r1, r3, #9
    lsr	r1, r1, #24
    add	r1, #1
    movs	r0, #255
    and	r1, r0
    lsl	r1, r1, #15
    ldr	r0, =~TargetSelect_phase_state_MASK
    and	r0, r3
    orr	r0, r1
    str	r0, [r2, #0]
    movs	r0, #0
    b	.L_skip_103
    .ltorg
.L_skip_8:
    lsr	r0, r3, #24
    add	r0, #1
    movs	r1, #255
    and	r0, r1
    lsl	r0, r0, #15
    ldr	r1, =~TargetSelect_phase_state_MASK
    and	r1, r4
    orr	r1, r0
    str	r1, [r6, #0]
    movs	r0, #0
    b	.L_skip_103
    .ltorg
.L_skip_4:
    movs	r6, #6
    ldr	r0, =DUELIST_SIZE
    mov	r1, r8
    mul	r1, r0
    add	r0, r1, #0
    add	r4, r0, r5
    ldr	r2, =Duelist_hino_kagu_tsuchi_active
    add	r0, r4, r2
    ldrb	r0, [r0, #0]
    lsl	r0, r0, #26
    cmp	r0, #0
    bge	.L_skip_104
    movs	r6, #7
.L_skip_104:
    ldr	r0, =CARD_INFINITE_CARDS
    movs	r1, #135
    lsl	r1, r1, #1
    str	r1, [sp, #0]
    movs	r1, #1
    str	r1, [sp, #4]
    movs	r1, #255
    movs	r2, #3
    movs	r3, #32
    bl	CountCardInZones
    cmp	r0, #0
    bne	.L_skip_105
    ldrb	r3, [r4, #27]
    lsr	r1, r3, #7
    movs	r0, #63
    ldrb	r4, [r4, #28]
    and	r0, r4
    lsl	r0, r0, #1
    orr	r0, r1
    cmp	r0, r6
    ble	.L_skip_105
    sub	r1, r0, r6
    mov	r0, r8
    movs	r2, #0
    movs	r3, #0
    bl	RequestDiscard
.L_skip_105:
    movs	r0, #1
.L_skip_103:
    add	sp, #16
    pop	{r3, r4, r5}
    mov	r8, r3
    mov	r9, r4
    mov	sl, r5
    pop	{r4, r5, r6, r7}
    pop	{r1}
    bx	r1
    .ltorg
