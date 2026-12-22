.file "stateMachineBattlePhase.S"
.thumb
.balign 4
StateMachineBattlePhase:
    push	{r4, r5, r6, lr}
    ldr	r1, .L_data_1
    ldr	r2, .L_data_2
    add	r0, r1, r2
    ldr	r0, [r0, #0]
    lsl	r0, r0, #9
    lsr	r0, r0, #24
    add	r4, r1, #0
    cmp	r0, #21
    bls	.L_loc_2
    b	.L_loc_21
.L_loc_2:
    lsl	r0, r0, #2
    ldr	r1, .L_data_3
    add	r0, r0, r1
    ldr	r0, [r0, #0]
    mov	pc, r0
.L_data_1:
    .word Duelist
.L_data_2:
    .word 0x00005634
.L_data_3:
    .word .L_data_4
.L_data_4:
    .word .L_loc_3
    .word .L_loc_21
    .word .L_loc_21
    .word .L_loc_21
    .word .L_loc_21
    .word .L_loc_21
    .word .L_loc_21
    .word .L_loc_21
    .word .L_loc_21
    .word .L_loc_21
    .word .L_loc_5
    .word .L_loc_10
    .word .L_loc_13
    .word .L_loc_21
    .word .L_loc_21
    .word .L_loc_21
    .word .L_loc_21
    .word .L_loc_21
    .word .L_loc_21
    .word .L_loc_21
    .word .L_loc_14
    .word .L_loc_18
.L_loc_3:
    movs	r0, #23
    bl	QueueAction
.L_loc_4:
    ldr	r2, .L_data_5
    ldr	r3, .L_data_6
    add	r2, r2, r3
    ldr	r3, [r2, #0]
    lsl	r1, r3, #9
    lsr	r1, r1, #24
    add	r1, #1
    movs	r0, #255
    and	r1, r0
    lsl	r1, r1, #15
    ldr	r0, .L_data_7
    and	r0, r3
    b	.L_loc_24
.L_data_5:
    .word Duelist
.L_data_6:
    .word 0x00005634
.L_data_7:
    .word 0xFF807FFF
.L_loc_5:
    movs	r0, #0
    bl	F_08061E2C
    cmp	r0, #0
    beq	.L_loc_7
    ldr	r4, .L_data_8
    ldr	r5, .L_data_9
    add	r0, r4, r5
    ldrb	r0, [r0, #0]
    lsl	r0, r0, #26
    cmp	r0, #0
    blt	.L_loc_7
    ldr	r2, .L_data_10
    ldr	r1, .L_data_11
    movs	r0, #130
    lsl	r0, r0, #2
    add	r1, r1, r0
    movs	r0, #7
    ldrb	r1, [r1, #0]
    and	r0, r1
    cmp	r0, #3
    bne	.L_loc_6
    add	r2, #24
.L_loc_6:
    ldr	r0, .L_data_12
    ldr	r3, .L_data_13
    add	r1, r0, r3
    ldr	r5, .L_data_14
    add	r3, r0, r5
    bl	AskMultiple
    ldr	r0, .L_data_15
    add	r2, r4, r0
    ldr	r0, [r2, #0]
    ldr	r1, .L_data_16
    and	r0, r1
    movs	r1, #160
    lsl	r1, r1, #12
    b	.L_loc_24
.L_data_8:
    .word Duelist
.L_data_9:
    .word Duelist_unk_2AA6_0
.L_data_10:
    .word str_end_turn
.L_data_11:
    .word SysState
.L_data_12:
    .word str_start_over + 0x12
.L_data_13:
    .word 0x00000CFE
.L_data_14:
    .word 0x00000D4A
.L_data_15:
    .word 0x00005634
.L_data_16:
    .word 0xFF807FFF
.L_loc_7:
    ldr	r1, .L_data_17
    movs	r2, #130
    lsl	r2, r2, #2
    add	r1, r1, r2
    movs	r0, #7
    ldrb	r1, [r1, #0]
    and	r0, r1
    cmp	r0, #3
    bne	.L_loc_8
    ldr	r0, .L_data_18
    bl	AskYesOrNoQuestion
    b	.L_loc_9
    .hword 0x0000
.L_data_17:
    .word SysState
.L_data_18:
    .word str_will_you_surrender
.L_loc_8:
    ldr	r0, .L_data_19
    bl	AskYesOrNoQuestion
.L_loc_9:
    ldr	r2, .L_data_20
    ldr	r3, .L_data_21
    add	r2, r2, r3
    ldr	r3, [r2, #0]
    lsl	r1, r3, #9
    lsr	r1, r1, #24
    add	r1, #1
    movs	r0, #255
    and	r1, r0
    lsl	r1, r1, #15
    ldr	r0, .L_data_22
    and	r0, r3
    b	.L_loc_24
.L_data_19:
    .word str_will_you_end_your_turn
.L_data_20:
    .word Duelist
.L_data_21:
    .word 0x00005634
.L_data_22:
    .word 0xFF807FFF
.L_loc_10:
    ldr	r0, .L_data_23
    ldr	r5, .L_data_24
    add	r0, r0, r5
    ldrh	r0, [r0, #0]
    cmp	r0, #0
    beq	.L_loc_12
    ldr	r1, .L_data_25
    movs	r0, #130
    lsl	r0, r0, #2
    add	r1, r1, r0
    movs	r0, #7
    ldrb	r1, [r1, #0]
    and	r0, r1
    cmp	r0, #3
    bne	.L_loc_11
    bl	F_08005F40
    ldr	r2, .L_data_26
    ldr	r1, .L_data_27
    add	r2, r2, r1
    ldr	r0, [r2, #0]
    ldr	r1, .L_data_28
    and	r0, r1
    movs	r1, #128
    lsl	r1, r1, #8
    b	.L_loc_24
.L_data_23:
    .word PromptState
.L_data_24:
    .word PromptState_answer
.L_data_25:
    .word SysState
.L_data_26:
    .word Duelist
.L_data_27:
    .word 0x00005634
.L_data_28:
    .word 0xFF807FFF
.L_loc_11:
    movs	r0, #1
    movs	r1, #3
    movs	r2, #0
    bl	TriggerCardEffectEvent
    b	.L_loc_4
.L_loc_12:
    ldr	r5, .L_data_29
    add	r2, r4, r5
    ldr	r0, [r2, #0]
    ldr	r1, .L_data_30
    and	r0, r1
    movs	r1, #128
    lsl	r1, r1, #8
    b	.L_loc_24
.L_data_29:
    .word 0x00005634
.L_data_30:
    .word 0xFF807FFF
.L_loc_13:
    ldr	r1, .L_data_31
    add	r0, r4, r1
    ldrb	r0, [r0, #0]
    lsl	r0, r0, #26
    cmp	r0, #0
    bge	.L_loc_19
    movs	r0, #47
    movs	r1, #0
    bl	QueueActionParam
    b	.L_loc_19
    .hword 0x0000   @ pad
.L_data_31:
    .word Duelist_unk_2AA6_0
.L_loc_14:
    ldr	r0, .L_data_32
    ldr	r2, .L_data_33
    add	r0, r0, r2
    ldrh	r0, [r0, #0]
    cmp	r0, #0
    beq	.L_loc_15
    cmp	r0, #1
    beq	.L_loc_16
    ldr	r3, .L_data_34
    add	r2, r4, r3
    ldr	r0, [r2, #0]
    ldr	r1, .L_data_35
    and	r0, r1
    movs	r1, #128
    lsl	r1, r1, #8
    b	.L_loc_24
.L_data_32:
    .word PromptState
.L_data_33:
    .word PromptState_answer
.L_data_34:
    .word 0x00005634
.L_data_35:
    .word 0xFF807FFF
.L_loc_15:
    ldr	r5, .L_data_36
    add	r1, r4, r5
    movs	r0, #127
    ldrb	r2, [r1, #0]
    and	r0, r2
    strb	r0, [r1, #0]
    ldr	r3, .L_data_37
    add	r1, r4, r3
    ldr	r0, [r1, #0]
    ldr	r2, .L_data_38
    and	r0, r2
    str	r0, [r1, #0]
    sub	r5, #7
    add	r4, r4, r5
    ldr	r3, [r4, #0]
    lsl	r0, r3, #9
    lsr	r0, r0, #24
    add	r0, #1
    movs	r1, #255
    and	r0, r1
    lsl	r0, r0, #15
    and	r2, r3
    orr	r2, r0
    str	r2, [r4, #0]
    movs	r0, #1
    movs	r1, #3
    movs	r2, #0
    bl	TriggerCardEffectEvent
    b	.L_loc_25
.L_data_36:
    .word 0x0000563B
.L_data_37:
    .word 0x00005630
.L_data_38:
    .word 0xFF807FFF
.L_loc_16:
    ldr	r1, .L_data_39
    movs	r0, #130
    lsl	r0, r0, #2
    add	r1, r1, r0
    movs	r0, #7
    ldrb	r1, [r1, #0]
    and	r0, r1
    cmp	r0, #3
    bne	.L_loc_17
    bl	F_08005F40
.L_loc_17:
    movs	r0, #1
    movs	r1, #3
    movs	r2, #0
    bl	TriggerCardEffectEvent
    ldr	r2, .L_data_40
    ldr	r1, .L_data_41
    add	r2, r2, r1
    ldr	r0, [r2, #0]
    ldr	r1, .L_data_42
    and	r0, r1
    movs	r1, #192
    lsl	r1, r1, #11
    b	.L_loc_24
    .hword 0x0000
.L_data_39:
    .word SysState
.L_data_40:
    .word Duelist
.L_data_41:
    .word 0x00005634
.L_data_42:
    .word 0xFF807FFF
.L_loc_18:
    movs	r0, #0
    bl	F_08063D04
    cmp	r0, #0
    beq	.L_loc_25
    ldr	r2, .L_data_43
    ldr	r3, .L_data_44
    add	r1, r2, r3
    movs	r0, #128
    ldrb	r1, [r1, #0]
    and	r0, r1
    cmp	r0, #0
    beq	.L_loc_20
.L_loc_19:
    movs	r0, #1
    b	.L_loc_26
    .hword 0x0000
.L_data_43:
    .word Duelist
.L_data_44:
    .word 0x0000563B
.L_loc_20:
    ldr	r5, .L_data_45
    add	r2, r2, r5
    ldr	r0, [r2, #0]
    ldr	r1, .L_data_46
    and	r0, r1
    movs	r1, #128
    lsl	r1, r1, #8
    b	.L_loc_24
.L_data_45:
    .word 0x00005634
.L_data_46:
    .word 0xFF807FFF
.L_loc_21:
    add	r6, r4, #0
    ldr	r0, .L_data_47
    add	r5, r6, r0
    movs	r0, #1
    ldrb	r1, [r5, #0]
    and	r0, r1
    cmp	r0, #0
    beq	.L_loc_22
    bl	F_08078688
    b	.L_loc_25
    .hword 0x0000   @ pad
.L_data_47:
    .word 0x00005669
.L_loc_22:
    movs	r0, #3
    movs	r1, #0
    bl	F_0800912C
    lsl	r0, r0, #16
    lsr	r0, r0, #16
    cmp	r0, #1
    beq	.L_loc_23
    cmp	r0, #2
    bne	.L_loc_25
    movs	r0, #1
    ldrb	r2, [r5, #0]
    orr	r0, r2
    strb	r0, [r5, #0]
    ldr	r3, .L_data_48
    add	r2, r6, r3
    ldr	r0, [r2, #0]
    ldr	r1, .L_data_49
    and	r0, r1
    str	r0, [r2, #0]
    ldr	r5, .L_data_50
    add	r1, r6, r5
    movs	r0, #31
    neg	r0, r0
    ldrb	r2, [r1, #0]
    and	r0, r2
    strb	r0, [r1, #0]
    ldr	r0, .L_data_51
    ldrh	r3, [r1, #0]
    and	r0, r3
    strh	r0, [r1, #0]
    b	.L_loc_25
.L_data_48:
    .word 0x00005668
.L_data_49:
    .word 0xFFFE01FF
.L_data_50:
    .word 0x0000566A
.L_data_51:
    .word 0xFFFFFE1F
.L_loc_23:
    ldr	r5, .L_data_52
    add	r2, r4, r5
    ldr	r0, [r2, #0]
    ldr	r1, .L_data_53
    and	r0, r1
    movs	r1, #160
    lsl	r1, r1, #11
.L_loc_24:
    orr	r0, r1
    str	r0, [r2, #0]
.L_loc_25:
    movs	r0, #0
.L_loc_26:
    pop	{r4, r5, r6}
    pop	{r1}
    bx	r1
    .hword 0x0000
.L_data_52:
    .word 0x00005634
.L_data_53:
    .word 0xFF807FFF
F_08064FA8:
.L_loc_27:
    push	{r4, r5, r6, r7, lr}
    mov	r7, sl
    mov	r6, r9
    mov	r5, r8
    push	{r5, r6, r7}
    mov	sl, r0
    add	r7, r1, #0
    ldr	r0, .L_data_54
    mov	r8, r0
    movs	r4, #127
    add	r0, r7, #0
    and	r0, r4
    lsl	r3, r0, #2
    add	r3, r3, r0
    lsl	r3, r3, #4
    movs	r2, #128
    add	r0, r7, #0
    and	r0, r2
    asr	r0, r0, #7
    ldr	r1, .L_data_55
    mul	r0, r1
    add	r3, r3, r0
    add	r3, r8
    ldr	r0, [r3, #48]
    lsl	r0, r0, #12
    lsr	r1, r0, #24
    and	r2, r1
    lsl	r2, r2, #16
    lsr	r2, r2, #23
    mov	ip, r2
    add	r0, r1, #0
    add	r6, r4, #0
    and	r6, r0
    ldrh	r0, [r3, #36]
    lsl	r2, r0, #17
    add	r0, r3, #0
    add	r0, #51
    ldrb	r0, [r0, #0]
    lsl	r1, r0, #27
    lsr	r5, r1, #31
    lsl	r0, r0, #26
    lsr	r0, r0, #31
    mov	r9, r0
    add	r3, #60
    ldrb	r4, [r3, #0]
    ldr	r0, .L_data_56
    lsr	r2, r2, #16
    add	r2, r2, r0
    ldrh	r1, [r2, #0]
    ldr	r0, .L_data_57
    cmp	r1, r0
    bne	.L_loc_28
    b	.L_loc_73
.L_loc_28:
    cmp	r1, r0
    bgt	.L_loc_42
    sub	r0, #161
    cmp	r1, r0
    bne	.L_loc_29
    b	.L_loc_59
.L_loc_29:
    cmp	r1, r0
    bgt	.L_loc_35
    sub	r0, #158
    cmp	r1, r0
    bne	.L_loc_30
    b	.L_loc_68
.L_loc_30:
    cmp	r1, r0
    bgt	.L_loc_33
    sub	r0, #207
    cmp	r1, r0
    bne	.L_loc_31
    b	.L_loc_65
.L_loc_31:
    add	r0, #156
    cmp	r1, r0
    bne	.L_loc_32
    b	.L_loc_65
.L_loc_32:
    b	.L_loc_75
.L_data_54:
    .word Duelist
.L_data_55:
    .word DUELIST_SIZE
.L_data_56:
    .word card_number_to_id
.L_data_57:
    .word CARD_BLIND_DESTRUCTION
.L_loc_33:
    ldr	r0, .L_data_58
    cmp	r1, r0
    bne	.L_loc_34
    b	.L_loc_65
.L_loc_34:
    add	r0, #128
    cmp	r1, r0
    beq	.L_loc_59
    b	.L_loc_75
.L_data_58:
    .word CARD_KISEITAI
.L_loc_35:
    ldr	r0, .L_data_59
    cmp	r1, r0
    bne	.L_loc_36
    b	.L_loc_71
.L_loc_36:
    cmp	r1, r0
    bgt	.L_loc_39
    sub	r0, #75
    cmp	r1, r0
    bne	.L_loc_37
    b	.L_loc_60
.L_loc_37:
    add	r0, #74
    cmp	r1, r0
    bne	.L_loc_38
    b	.L_loc_70
.L_loc_38:
    b	.L_loc_75
    .hword 0x0000   @ pad
.L_data_59:
    .word CARD_DANCING_FAIRY
.L_loc_39:
    ldr	r0, .L_data_60
    cmp	r1, r0
    bne	.L_loc_40
    b	.L_loc_69
.L_loc_40:
    cmp	r1, r0
    bgt	.L_loc_41
    sub	r0, #49
    b	.L_loc_57
.L_data_60:
    .word CARD_AQUA_SPIRIT
.L_loc_41:
    ldr	r0, .L_data_61
    b	.L_loc_54
.L_data_61:
    .word CARD_GRAVEROBBER_S_RETRIBUTION
.L_loc_42:
    ldr	r0, .L_data_62
    cmp	r1, r0
    bne	.L_loc_43
    b	.L_loc_73
.L_loc_43:
    cmp	r1, r0
    bgt	.L_loc_49
    sub	r0, #169
    cmp	r1, r0
    bne	.L_loc_44
    b	.L_loc_73
.L_loc_44:
    cmp	r1, r0
    bgt	.L_loc_46
    sub	r0, #147
    cmp	r1, r0
    bne	.L_loc_45
    b	.L_loc_73
.L_loc_45:
    add	r0, #142
    b	.L_loc_54
.L_data_62:
    .word CARD_WAVE_MOTION_CANNON
.L_loc_46:
    ldr	r0, .L_data_63
    cmp	r1, r0
    bne	.L_loc_47
    b	.L_loc_72
.L_loc_47:
    cmp	r1, r0
    bgt	.L_loc_48
    sub	r0, #43
    b	.L_loc_57
.L_data_63:
    .word CARD_LAVA_GOLEM
.L_loc_48:
    movs	r0, #173
    lsl	r0, r0, #5
    b	.L_loc_54
.L_loc_49:
    ldr	r0, .L_data_64
    cmp	r1, r0
    bne	.L_loc_50
    b	.L_loc_72
.L_loc_50:
    cmp	r1, r0
    bgt	.L_loc_52
    sub	r0, #199
    cmp	r1, r0
    bne	.L_loc_51
    b	.L_loc_72
.L_loc_51:
    add	r0, #14
    b	.L_loc_57
    .hword 0x0000   @ pad
.L_data_64:
    .word CARD_BALLOON_LIZARD
.L_loc_52:
    ldr	r0, .L_data_65
    cmp	r1, r0
    bne	.L_loc_53
    b	.L_loc_72
.L_loc_53:
    cmp	r1, r0
    bgt	.L_loc_56
    sub	r0, #31
.L_loc_54:
    cmp	r1, r0
    bne	.L_loc_55
    b	.L_loc_73
.L_loc_55:
    b	.L_loc_75
    .hword 0x0000   @ pad
.L_data_65:
    .word CARD_WHITE_MAGICIAN_PIKERU
.L_loc_56:
    ldr	r0, .L_data_66
.L_loc_57:
    cmp	r1, r0
    bne	.L_loc_58
    b	.L_loc_72
.L_loc_58:
    b	.L_loc_75
    .hword 0x0000   @ pad
.L_data_66:
    .word CARD_EBON_MAGICIAN_CURRAN
.L_loc_59:
    movs	r0, #127
    and	r0, r7
    lsl	r1, r0, #2
    add	r1, r1, r0
    lsl	r1, r1, #4
    movs	r3, #128
    add	r0, r7, #0
    and	r0, r3
    asr	r0, r0, #7
    ldr	r2, .L_data_67
    mul	r0, r2
    add	r1, r1, r0
    add	r1, r8
    ldr	r0, [r1, #48]
    lsl	r0, r0, #12
    lsr	r0, r0, #24
    and	r3, r0
    lsl	r3, r3, #16
    ldr	r0, .L_data_68
    add	r0, r8
    ldrb	r0, [r0, #0]
    lsl	r0, r0, #30
    lsr	r3, r3, #23
    lsr	r0, r0, #31
    cmp	r3, r0
    beq	.L_loc_60
    b	.L_loc_75
.L_loc_60:
    cmp	r6, #5
    beq	.L_loc_61
    b	.L_loc_75
.L_loc_61:
    cmp	r5, #0
    bne	.L_loc_62
    b	.L_loc_75
.L_loc_62:
    add	r0, r7, #0
    movs	r1, #31
    bl	TestCardFlagAt
    lsl	r0, r0, #16
.L_loc_63:
    cmp	r0, #0
    bne	.L_loc_64
    b	.L_loc_74
.L_loc_64:
    b	.L_loc_75
.L_data_67:
    .word DUELIST_SIZE
.L_data_68:
    .word 0x0000562E
.L_loc_65:
    movs	r3, #127
    add	r0, r4, #0
    and	r0, r3
    lsl	r1, r0, #2
    add	r1, r1, r0
    lsl	r1, r1, #4
    movs	r0, #128
    and	r4, r0
    lsl	r0, r4, #16
    lsr	r0, r0, #23
    ldr	r2, .L_data_69
    mul	r0, r2
    add	r1, r1, r0
    add	r1, r8
    ldr	r0, [r1, #48]
    lsl	r0, r0, #12
    lsr	r0, r0, #24
    and	r3, r0
    cmp	r3, #0
    beq	.L_loc_66
    b	.L_loc_75
.L_loc_66:
    cmp	r6, #5
    beq	.L_loc_67
    b	.L_loc_75
.L_loc_67:
    ldr	r0, .L_data_70
    add	r0, r8
    ldrb	r0, [r0, #0]
    lsl	r1, r0, #30
    lsr	r1, r1, #31
    movs	r0, #1
    sub	r0, r0, r1
    cmp	ip, r0
    bne	.L_loc_75
    b	.L_loc_61
.L_data_69:
    .word DUELIST_SIZE
.L_data_70:
    .word 0x0000562E
.L_loc_68:
    cmp	r6, #5
    bne	.L_loc_75
    ldr	r0, .L_data_71
    add	r0, r8
    ldrb	r0, [r0, #0]
    lsl	r1, r0, #30
    lsr	r1, r1, #31
    movs	r0, #1
    sub	r0, r0, r1
    cmp	ip, r0
    bne	.L_loc_75
    b	.L_loc_61
.L_data_71:
    .word 0x0000562E
.L_loc_69:
    cmp	r6, #0
    bne	.L_loc_75
    ldr	r0, .L_data_72
    add	r0, r8
    ldrb	r0, [r0, #0]
    lsl	r1, r0, #30
    lsr	r1, r1, #31
    movs	r0, #1
    sub	r0, r0, r1
    cmp	ip, r0
    bne	.L_loc_75
    cmp	r5, #0
    beq	.L_loc_75
    mov	r0, sl
    add	r1, r7, #0
    movs	r2, #2
    bl	F_08031174
    lsl	r0, r0, #16
    lsr	r0, r0, #16
    b	.L_loc_76
    .hword 0x0000   @ pad
.L_data_72:
    .word 0x0000562E
.L_loc_70:
    ldr	r0, .L_data_73
    add	r0, r8
    ldrb	r0, [r0, #0]
    lsl	r0, r0, #30
    lsr	r0, r0, #31
    cmp	ip, r0
    bne	.L_loc_75
    cmp	r6, #0
    bne	.L_loc_75
    cmp	r5, #0
    beq	.L_loc_75
    mov	r0, r9
    b	.L_loc_63
    .hword 0x0000   @ pad
.L_data_73:
    .word 0x0000562E
.L_loc_71:
    ldr	r0, .L_data_74
    add	r0, r8
    ldrb	r0, [r0, #0]
    lsl	r0, r0, #30
    lsr	r0, r0, #31
    cmp	ip, r0
    bne	.L_loc_75
    cmp	r6, #0
    bne	.L_loc_75
    cmp	r5, #0
    beq	.L_loc_75
    mov	r0, r9
    cmp	r0, #0
    bne	.L_loc_74
    b	.L_loc_75
    .hword 0x0000   @ pad
.L_data_74:
    .word 0x0000562E
.L_loc_72:
    ldr	r0, .L_data_75
    add	r0, r8
    ldrb	r0, [r0, #0]
    lsl	r0, r0, #30
    lsr	r0, r0, #31
    cmp	ip, r0
    bne	.L_loc_75
    cmp	r6, #0
    bne	.L_loc_75
    cmp	r5, #0
    bne	.L_loc_74
    b	.L_loc_75
.L_data_75:
    .word 0x0000562E
.L_loc_73:
    cmp	r6, #5
    bne	.L_loc_75
    ldr	r0, .L_data_76
    add	r0, r8
    ldrb	r0, [r0, #0]
    lsl	r0, r0, #30
    lsr	r0, r0, #31
    cmp	ip, r0
    bne	.L_loc_75
    cmp	r5, #0
    beq	.L_loc_75
    add	r0, r7, #0
    movs	r1, #31
    bl	TestCardFlagAt
    lsl	r0, r0, #16
    cmp	r0, #0
    bne	.L_loc_75
.L_loc_74:
    movs	r0, #1
    b	.L_loc_76
.L_data_76:
    .word 0x0000562E
.L_loc_75:
    movs	r0, #0
.L_loc_76:
    pop	{r3, r4, r5}
    mov	r8, r3
    mov	r9, r4
    mov	sl, r5
    pop	{r4, r5, r6, r7}
    pop	{r1}
    bx	r1
