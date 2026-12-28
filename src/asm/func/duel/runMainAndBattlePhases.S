.file "runMainAndBattlePhases.S"
.thumb
RunMainAndBattlePhases:
    push	{r4, r5, r6, lr}
    ldr	r1, =Duelist
    ldr	r2, =TargetSelect - Duelist + TargetSelect_unused_24_0
    add	r0, r1, r2
    ldr	r0, [r0, #0]
    lsl	r0, r0, #9
    lsr	r0, r0, #24
    add	r4, r1, #0
    cmp	r0, #21
    bls	.L_skip
    b	.L_case_2
.L_skip:
    lsl	r0, r0, #2
    ldr	r1, =.L_jumptable
    add	r0, r0, r1
    ldr	r0, [r0, #0]
    mov	pc, r0
    .ltorg
.L_jumptable:
    .word .L_case
    .word .L_case_2
    .word .L_case_2
    .word .L_case_2
    .word .L_case_2
    .word .L_case_2
    .word .L_case_2
    .word .L_case_2
    .word .L_case_2
    .word .L_case_2
    .word .L_case_3
    .word .L_case_4
    .word .L_case_5
    .word .L_case_2
    .word .L_case_2
    .word .L_case_2
    .word .L_case_2
    .word .L_case_2
    .word .L_case_2
    .word .L_case_2
    .word .L_jp
    .word .L_jp_2
.L_case:
    movs	r0, #23
    bl	QueueAction
.L_loop:
    ldr	r2, =Duelist
    ldr	r3, =TargetSelect - Duelist + TargetSelect_unused_24_0
    add	r2, r2, r3
    ldr	r3, [r2, #0]
    lsl	r1, r3, #9
    lsr	r1, r1, #24
    add	r1, #1
    movs	r0, #255
    and	r1, r0
    lsl	r1, r1, #15
    ldr	r0, =~TargetSelect_phase_state_MASK
    and	r0, r3
    b	.L_skip_2
    .ltorg
.L_case_3:
.ifdef REGION_JP
    movs	r0, #0
    bl	CanEnterBattlePhase
    cmp	r0, #0
    beq	.L_jp_3
.else
    movs	r0, #0
    bl	CanEnterBattlePhase
    cmp	r0, #0
    beq	.L_to_1
.endif
    ldr	r4, =Duelist
    ldr	r5, =Duelist_skip_turn
    add	r0, r4, r5
    ldrb	r0, [r0, #0]
    lsl	r0, r0, #26
    cmp	r0, #0
.ifdef REGION_JP
    blt	.L_jp_3
    ldr	r2, =str_end_turn
    ldr	r1, =SysState
    movs	r0, #130
    lsl	r0, r0, #2
    add	r1, r1, r0
    movs	r0, #7
    ldrb	r1, [r1, #0]
    and	r0, r1
    cmp	r0, #3
    bne	.L_jp_6
    add	r2, #24
.L_jp_6:
    ldr	r0, =str_start_over + 0x12
    ldr	r3, =0x00000CFE
    add	r1, r0, r3
    ldr	r5, =0x00000D4A
.else
    blt	.L_to_1
    ldr	r2, =str_end_turn
    ldr	r1, =SysState
    movs	r0, #130
    lsl	r0, r0, #2
    add	r1, r1, r0
    movs	r0, #7
    ldrb	r1, [r1, #0]
    and	r0, r1
    cmp	r0, #3
    bne	.L_to_2
    add	r2, #10
.L_to_2:
    ldr	r0, =str_will_you_end_the_main_phase
    ldr	r3, =0x00000D2E
    add	r1, r0, r3
    ldr	r5, =0x00000D76
.endif
    add	r3, r0, r5
    bl	AskMultiple
    ldr	r0, =TargetSelect - Duelist + TargetSelect_unused_24_0
    add	r2, r4, r0
    ldr	r0, [r2, #0]
    ldr	r1, =~TargetSelect_phase_state_MASK
    and	r0, r1
    movs	r1, #160
    lsl	r1, r1, #12
    b	.L_skip_2
    .ltorg
.ifdef REGION_JP
    .ltorg
.L_jp_3:
    ldr	r1, =SysState
.else
    .ltorg
.L_to_1:
    ldr	r1, =SysState
.endif
    movs	r2, #130
    lsl	r2, r2, #2
    add	r1, r1, r2
    movs	r0, #7
    ldrb	r1, [r1, #0]
    and	r0, r1
    cmp	r0, #3
    bne	.L_skip_4
    ldr	r0, =str_will_you_surrender
    bl	AskYesOrNoQuestion
    b	.L_skip_5
    .ltorg
.L_skip_4:
    ldr	r0, =str_will_you_end_your_turn
    bl	AskYesOrNoQuestion
.L_skip_5:
    ldr	r2, =Duelist
    ldr	r3, =TargetSelect - Duelist + TargetSelect_unused_24_0
    add	r2, r2, r3
    ldr	r3, [r2, #0]
    lsl	r1, r3, #9
    lsr	r1, r1, #24
    add	r1, #1
    movs	r0, #255
    and	r1, r0
    lsl	r1, r1, #15
    ldr	r0, =~TargetSelect_phase_state_MASK
    and	r0, r3
    b	.L_skip_2
    .ltorg
.L_case_4:
    ldr	r0, =PromptState
    ldr	r5, =PromptState_answer
    add	r0, r0, r5
    ldrh	r0, [r0, #0]
    cmp	r0, #0
    beq	.L_skip_6
    ldr	r1, =SysState
    movs	r0, #130
    lsl	r0, r0, #2
    add	r1, r1, r0
    movs	r0, #7
    ldrb	r1, [r1, #0]
    and	r0, r1
    cmp	r0, #3
    bne	.L_skip_7
    bl	SurrenderDuel
    ldr	r2, =Duelist
    ldr	r1, =TargetSelect - Duelist + TargetSelect_unused_24_0
    add	r2, r2, r1
    ldr	r0, [r2, #0]
    ldr	r1, =~TargetSelect_phase_state_MASK
    and	r0, r1
    movs	r1, #128
    lsl	r1, r1, #8
    b	.L_skip_2
    .ltorg
.L_skip_7:
    movs	r0, #1
    movs	r1, #3
    movs	r2, #0
    bl	TriggerCardEffectEvent
    b	.L_loop
.L_skip_6:
    ldr	r5, =TargetSelect - Duelist + TargetSelect_unused_24_0
    add	r2, r4, r5
    ldr	r0, [r2, #0]
    ldr	r1, =~TargetSelect_phase_state_MASK
    and	r0, r1
    movs	r1, #128
    lsl	r1, r1, #8
    b	.L_skip_2
    .ltorg
.L_case_5:
    ldr	r1, =Duelist_skip_turn
    add	r0, r4, r1
    ldrb	r0, [r0, #0]
    lsl	r0, r0, #26
    cmp	r0, #0
    bge	.L_skip_8
    movs	r0, #47
    movs	r1, #0
    bl	QueueActionParam
    b	.L_skip_8
    .ltorg
.L_jp:
    ldr	r0, =PromptState
    ldr	r2, =PromptState_answer
    add	r0, r0, r2
    ldrh	r0, [r0, #0]
    cmp	r0, #0
    beq	.L_skip_9
    cmp	r0, #1
    beq	.L_skip_10
    ldr	r3, =TargetSelect - Duelist + TargetSelect_unused_24_0
    add	r2, r4, r3
    ldr	r0, [r2, #0]
    ldr	r1, =~TargetSelect_phase_state_MASK
    and	r0, r1
    movs	r1, #128
    lsl	r1, r1, #8
    b	.L_skip_2
    .ltorg
.L_skip_9:
    ldr	r5, =TargetSelect - Duelist + TargetSelect_skip_main_phase_2
    add	r1, r4, r5
    movs	r0, #127
    ldrb	r2, [r1, #0]
    and	r0, r2
    strb	r0, [r1, #0]
    ldr	r3, =TargetSelect - Duelist + TargetSelect_link_lost
    add	r1, r4, r3
    ldr	r0, [r1, #0]
    ldr	r2, =~TargetSelect_phase_step_MASK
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
    b	.L_skip_11
    .ltorg
.L_skip_10:
    ldr	r1, =SysState
    movs	r0, #130
    lsl	r0, r0, #2
    add	r1, r1, r0
    movs	r0, #7
    ldrb	r1, [r1, #0]
    and	r0, r1
    cmp	r0, #3
    bne	.L_skip_12
    bl	SurrenderDuel
.L_skip_12:
    movs	r0, #1
    movs	r1, #3
    movs	r2, #0
    bl	TriggerCardEffectEvent
    ldr	r2, =Duelist
    ldr	r1, =TargetSelect - Duelist + TargetSelect_unused_24_0
    add	r2, r2, r1
    ldr	r0, [r2, #0]
    ldr	r1, =~TargetSelect_phase_state_MASK
    and	r0, r1
    movs	r1, #192
    lsl	r1, r1, #11
    b	.L_skip_2
    .ltorg
.L_jp_2:
    movs	r0, #0
    bl	RunBattlePhaseSteps
    cmp	r0, #0
    beq	.L_skip_11
    ldr	r2, =Duelist
    ldr	r3, =TargetSelect - Duelist + TargetSelect_skip_main_phase_2
    add	r1, r2, r3
    movs	r0, #128
    ldrb	r1, [r1, #0]
    and	r0, r1
    cmp	r0, #0
    beq	.L_skip_13
.L_skip_8:
    movs	r0, #1
    b	.L_return
    .ltorg
.L_skip_13:
    ldr	r5, =TargetSelect - Duelist + TargetSelect_unused_24_0
    add	r2, r2, r5
    ldr	r0, [r2, #0]
    ldr	r1, =~TargetSelect_phase_state_MASK
    and	r0, r1
    movs	r1, #128
    lsl	r1, r1, #8
    b	.L_skip_2
    .ltorg
.L_case_2:
    add	r6, r4, #0
    ldr	r0, =TargetSelect - Duelist + TargetSelect_command_running
    add	r5, r6, r0
    movs	r0, #1
    ldrb	r1, [r5, #0]
    and	r0, r1
    cmp	r0, #0
    beq	.L_skip_14
    bl	RunCardCommand
    b	.L_skip_11
    .ltorg
.L_skip_14:
    movs	r0, #3
    movs	r1, #0
    bl	RunFieldCommands
    lsl	r0, r0, #16
    lsr	r0, r0, #16
    cmp	r0, #1
    beq	.L_skip_15
    cmp	r0, #2
    bne	.L_skip_11
    movs	r0, #1
    ldrb	r2, [r5, #0]
    orr	r0, r2
    strb	r0, [r5, #0]
    ldr	r3, =TargetSelect - Duelist + TargetSelect_picked_location
    add	r2, r6, r3
    ldr	r0, [r2, #0]
    ldr	r1, =~TargetSelect_command_step_MASK
    and	r0, r1
    str	r0, [r2, #0]
    ldr	r5, =TargetSelect - Duelist + TargetSelect_summon_cost_step
    add	r1, r6, r5
    movs	r0, #31
    neg	r0, r0
    ldrb	r2, [r1, #0]
    and	r0, r2
    strb	r0, [r1, #0]
    ldr	r0, =~TargetSelect_summon_cost_paid_MASK
    ldrh	r3, [r1, #0]
    and	r0, r3
    strh	r0, [r1, #0]
    b	.L_skip_11
    .ltorg
.L_skip_15:
    ldr	r5, =TargetSelect - Duelist + TargetSelect_unused_24_0
    add	r2, r4, r5
    ldr	r0, [r2, #0]
    ldr	r1, =~TargetSelect_phase_state_MASK
    and	r0, r1
    movs	r1, #160
    lsl	r1, r1, #11
.L_skip_2:
    orr	r0, r1
    str	r0, [r2, #0]
.L_skip_11:
    movs	r0, #0
.L_return:
    pop	{r4, r5, r6}
    pop	{r1}
    bx	r1
    .ltorg
CanActivateInStandbyPhase:
    push	{r4, r5, r6, r7, lr}
    mov	r7, sl
    mov	r6, r9
    mov	r5, r8
    push	{r5, r6, r7}
    mov	sl, r0
    add	r7, r1, #0
    ldr	r0, =Duelist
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
    ldr	r1, =DUELIST_SIZE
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
    ldr	r0, =card_number_to_id
    lsr	r2, r2, #16
    add	r2, r2, r0
    ldrh	r1, [r2, #0]
    ldr	r0, =CARD_BLIND_DESTRUCTION
    cmp	r1, r0
    bne	.L_skip_16
    b	.L_skip_17
.L_skip_16:
    cmp	r1, r0
    bgt	.L_skip_18
    sub	r0, #161
    cmp	r1, r0
    bne	.L_skip_19
    b	.L_skip_20
.L_skip_19:
    cmp	r1, r0
    bgt	.L_skip_21
    sub	r0, #158
    cmp	r1, r0
    bne	.L_skip_22
    b	.L_skip_23
.L_skip_22:
    cmp	r1, r0
    bgt	.L_skip_24
    sub	r0, #207
    cmp	r1, r0
    bne	.L_skip_25
    b	.L_skip_26
.L_skip_25:
    add	r0, #156
    cmp	r1, r0
    bne	.L_skip_27
    b	.L_skip_26
.L_skip_27:
    b	.L_skip_28
    .ltorg
.L_skip_24:
    ldr	r0, =CARD_KISEITAI
    cmp	r1, r0
    bne	.L_skip_29
    b	.L_skip_26
.L_skip_29:
    add	r0, #128
    cmp	r1, r0
    beq	.L_skip_20
    b	.L_skip_28
    .ltorg
.L_skip_21:
    ldr	r0, =CARD_DANCING_FAIRY
    cmp	r1, r0
    bne	.L_skip_30
    b	.L_skip_31
.L_skip_30:
    cmp	r1, r0
    bgt	.L_skip_32
    sub	r0, #75
    cmp	r1, r0
    bne	.L_skip_33
    b	.L_skip_34
.L_skip_33:
    add	r0, #74
    cmp	r1, r0
    bne	.L_skip_35
    b	.L_skip_36
.L_skip_35:
    b	.L_skip_28
    .ltorg
.L_skip_32:
    ldr	r0, =CARD_AQUA_SPIRIT
    cmp	r1, r0
    bne	.L_skip_37
    b	.L_skip_38
.L_skip_37:
    cmp	r1, r0
    bgt	.L_skip_39
    sub	r0, #49
    b	.L_skip_40
    .ltorg
.L_skip_39:
    ldr	r0, =CARD_GRAVEROBBERS_RETRIBUTION
    b	.L_skip_41
    .ltorg
.L_skip_18:
    ldr	r0, =CARD_WAVE_MOTION_CANNON
    cmp	r1, r0
    bne	.L_skip_42
    b	.L_skip_17
.L_skip_42:
    cmp	r1, r0
    bgt	.L_skip_43
    sub	r0, #169
    cmp	r1, r0
    bne	.L_skip_44
    b	.L_skip_17
.L_skip_44:
    cmp	r1, r0
    bgt	.L_skip_45
    sub	r0, #147
    cmp	r1, r0
    bne	.L_skip_46
    b	.L_skip_17
.L_skip_46:
    add	r0, #142
    b	.L_skip_41
    .ltorg
.L_skip_45:
    ldr	r0, =CARD_LAVA_GOLEM
    cmp	r1, r0
    bne	.L_skip_47
    b	.L_skip_48
.L_skip_47:
    cmp	r1, r0
    bgt	.L_skip_49
    sub	r0, #43
    b	.L_skip_40
    .ltorg
.L_skip_49:
    movs	r0, #173
    lsl	r0, r0, #5
    b	.L_skip_41
.L_skip_43:
    ldr	r0, =CARD_BALLOON_LIZARD
    cmp	r1, r0
    bne	.L_skip_50
    b	.L_skip_48
.L_skip_50:
    cmp	r1, r0
    bgt	.L_skip_51
    sub	r0, #199
    cmp	r1, r0
    bne	.L_skip_52
    b	.L_skip_48
.L_skip_52:
    add	r0, #14
    b	.L_skip_40
    .ltorg
.L_skip_51:
    ldr	r0, =CARD_WHITE_MAGICIAN_PIKERU
    cmp	r1, r0
    bne	.L_skip_53
    b	.L_skip_48
.L_skip_53:
    cmp	r1, r0
    bgt	.L_skip_54
    sub	r0, #31
.L_skip_41:
    cmp	r1, r0
    bne	.L_skip_55
    b	.L_skip_17
.L_skip_55:
    b	.L_skip_28
    .ltorg
.L_skip_54:
    ldr	r0, =CARD_EBON_MAGICIAN_CURRAN
.L_skip_40:
    cmp	r1, r0
    bne	.L_skip_56
    b	.L_skip_48
.L_skip_56:
    b	.L_skip_28
    .ltorg
.L_skip_20:
    movs	r0, #127
    and	r0, r7
    lsl	r1, r0, #2
    add	r1, r1, r0
    lsl	r1, r1, #4
    movs	r3, #128
    add	r0, r7, #0
    and	r0, r3
    asr	r0, r0, #7
    ldr	r2, =DUELIST_SIZE
    mul	r0, r2
    add	r1, r1, r0
    add	r1, r8
    ldr	r0, [r1, #48]
    lsl	r0, r0, #12
    lsr	r0, r0, #24
    and	r3, r0
    lsl	r3, r3, #16
    ldr	r0, =TargetSelect - Duelist + TargetSelect_duel_music_enabled
    add	r0, r8
    ldrb	r0, [r0, #0]
    lsl	r0, r0, #30
    lsr	r3, r3, #23
    lsr	r0, r0, #31
    cmp	r3, r0
    beq	.L_skip_34
    b	.L_skip_28
.L_skip_34:
    cmp	r6, #5
    beq	.L_skip_57
    b	.L_skip_28
.L_skip_57:
    cmp	r5, #0
    bne	.L_skip_58
    b	.L_skip_28
.L_skip_58:
    add	r0, r7, #0
    movs	r1, #31
    bl	TestCardFlagAt
    lsl	r0, r0, #16
.L_loop_2:
    cmp	r0, #0
    bne	.L_skip_59
    b	.L_skip_60
.L_skip_59:
    b	.L_skip_28
    .ltorg
.L_skip_26:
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
    ldr	r2, =DUELIST_SIZE
    mul	r0, r2
    add	r1, r1, r0
    add	r1, r8
    ldr	r0, [r1, #48]
    lsl	r0, r0, #12
    lsr	r0, r0, #24
    and	r3, r0
    cmp	r3, #0
    beq	.L_skip_61
    b	.L_skip_28
.L_skip_61:
    cmp	r6, #5
    beq	.L_skip_62
    b	.L_skip_28
.L_skip_62:
    ldr	r0, =TargetSelect - Duelist + TargetSelect_duel_music_enabled
    add	r0, r8
    ldrb	r0, [r0, #0]
    lsl	r1, r0, #30
    lsr	r1, r1, #31
    movs	r0, #1
    sub	r0, r0, r1
    cmp	ip, r0
    bne	.L_skip_28
    b	.L_skip_57
    .ltorg
.L_skip_23:
    cmp	r6, #5
    bne	.L_skip_28
    ldr	r0, =TargetSelect - Duelist + TargetSelect_duel_music_enabled
    add	r0, r8
    ldrb	r0, [r0, #0]
    lsl	r1, r0, #30
    lsr	r1, r1, #31
    movs	r0, #1
    sub	r0, r0, r1
    cmp	ip, r0
    bne	.L_skip_28
    b	.L_skip_57
    .ltorg
.L_skip_38:
    cmp	r6, #0
    bne	.L_skip_28
    ldr	r0, =TargetSelect - Duelist + TargetSelect_duel_music_enabled
    add	r0, r8
    ldrb	r0, [r0, #0]
    lsl	r1, r0, #30
    lsr	r1, r1, #31
    movs	r0, #1
    sub	r0, r0, r1
    cmp	ip, r0
    bne	.L_skip_28
    cmp	r5, #0
    beq	.L_skip_28
    mov	r0, sl
    add	r1, r7, #0
    movs	r2, #2
    bl	CanActivateOnEvent
    lsl	r0, r0, #16
    lsr	r0, r0, #16
    b	.L_return_2
    .ltorg
.L_skip_36:
    ldr	r0, =TargetSelect - Duelist + TargetSelect_duel_music_enabled
    add	r0, r8
    ldrb	r0, [r0, #0]
    lsl	r0, r0, #30
    lsr	r0, r0, #31
    cmp	ip, r0
    bne	.L_skip_28
    cmp	r6, #0
    bne	.L_skip_28
    cmp	r5, #0
    beq	.L_skip_28
    mov	r0, r9
    b	.L_loop_2
    .ltorg
.L_skip_31:
    ldr	r0, =TargetSelect - Duelist + TargetSelect_duel_music_enabled
    add	r0, r8
    ldrb	r0, [r0, #0]
    lsl	r0, r0, #30
    lsr	r0, r0, #31
    cmp	ip, r0
    bne	.L_skip_28
    cmp	r6, #0
    bne	.L_skip_28
    cmp	r5, #0
    beq	.L_skip_28
    mov	r0, r9
    cmp	r0, #0
    bne	.L_skip_60
    b	.L_skip_28
    .ltorg
.L_skip_48:
    ldr	r0, =TargetSelect - Duelist + TargetSelect_duel_music_enabled
    add	r0, r8
    ldrb	r0, [r0, #0]
    lsl	r0, r0, #30
    lsr	r0, r0, #31
    cmp	ip, r0
    bne	.L_skip_28
    cmp	r6, #0
    bne	.L_skip_28
    cmp	r5, #0
    bne	.L_skip_60
    b	.L_skip_28
    .ltorg
.L_skip_17:
    cmp	r6, #5
    bne	.L_skip_28
    ldr	r0, =TargetSelect - Duelist + TargetSelect_duel_music_enabled
    add	r0, r8
    ldrb	r0, [r0, #0]
    lsl	r0, r0, #30
    lsr	r0, r0, #31
    cmp	ip, r0
    bne	.L_skip_28
    cmp	r5, #0
    beq	.L_skip_28
    add	r0, r7, #0
    movs	r1, #31
    bl	TestCardFlagAt
    lsl	r0, r0, #16
    cmp	r0, #0
    bne	.L_skip_28
.L_skip_60:
    movs	r0, #1
    b	.L_return_2
    .ltorg
.L_skip_28:
    movs	r0, #0
.L_return_2:
    pop	{r3, r4, r5}
    mov	r8, r3
    mov	r9, r4
    mov	sl, r5
    pop	{r4, r5, r6, r7}
    pop	{r1}
    bx	r1
