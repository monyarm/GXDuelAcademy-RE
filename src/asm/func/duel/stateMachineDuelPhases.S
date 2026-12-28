.file "stateMachineDuelPhases.S"
.thumb
StateMachineDuelPhases:
    push	{r4, r5, r6, r7, lr}
    mov	r7, r8
    push	{r7}
    sub	sp, #280
    mov	r8, r0
    ldr	r0, =Duelist
    ldr	r2, =TargetSelect - Duelist + TargetSelect_phase_substep
    add	r1, r0, r2
    ldrh	r1, [r1, #0]
    lsl	r1, r1, #17
    lsr	r1, r1, #24
    add	r5, r0, #0
    cmp	r1, #30
    bls	.L_skip
    b	.L_case_3
.L_skip:
    lsl	r0, r1, #2
    ldr	r1, =.L_jumptable
    add	r0, r0, r1
    ldr	r0, [r0, #0]
    mov	pc, r0
    .ltorg
.L_jumptable:
    .word .L_case
    .word .L_case_2
    .word .L_case_3
    .word .L_case_3
    .word .L_case_3
    .word .L_case_3
    .word .L_case_3
    .word .L_case_3
    .word .L_case_3
    .word .L_case_3
    .word .L_case_4
    .word .L_case_3
    .word .L_case_3
    .word .L_case_3
    .word .L_case_3
    .word .L_case_3
    .word .L_case_3
    .word .L_case_3
    .word .L_case_3
    .word .L_case_3
    .word .L_case_5
    .word .L_case_6
    .word .L_case_3
    .word .L_case_3
    .word .L_case_3
    .word .L_case_3
    .word .L_case_3
    .word .L_case_3
    .word .L_case_3
    .word .L_case_3
    .word .L_case_7
.L_case:
    ldr	r2, =BattleState
    movs	r0, #5
    neg	r0, r0
    ldrb	r3, [r2, #0]
    and	r0, r3
    movs	r1, #2
    neg	r1, r1
    and	r0, r1
    sub	r1, #7
    and	r0, r1
    strb	r0, [r2, #0]
    ldrb	r4, [r2, #1]
    and	r1, r4
    strb	r1, [r2, #1]
    ldr	r0, =TargetSelect - Duelist + TargetSelect_phase_substep
    add	r3, r5, r0
    ldrh	r2, [r3, #0]
    lsl	r1, r2, #17
    lsr	r1, r1, #24
    add	r1, #1
    movs	r0, #255
    and	r1, r0
    lsl	r1, r1, #7
    ldr	r0, =~TargetSelect_phase_substep_MASK
    and	r0, r2
    orr	r0, r1
    strh	r0, [r3, #0]
.L_loop:
    movs	r0, #0
    b	.L_skip_2
    .ltorg
.L_case_2:
    mov	r1, r8
    cmp	r1, #0
    beq	.L_skip_3
    b	.L_skip_4
.L_skip_3:
    ldr	r2, =TargetSelect - Duelist + TargetSelect_command_running
    add	r4, r5, r2
    movs	r0, #1
    ldrb	r3, [r4, #0]
    and	r0, r3
    cmp	r0, #0
    beq	.L_skip_5
    bl	RunCardCommand
    b	.L_loop
    .ltorg
.L_skip_5:
    movs	r0, #3
    movs	r1, #0
    bl	RunFieldCommands
    lsl	r0, r0, #16
    lsr	r0, r0, #16
    cmp	r0, #1
    beq	.L_skip_6
    cmp	r0, #2
    bne	.L_loop
    movs	r0, #1
    ldrb	r1, [r4, #0]
    orr	r0, r1
    strb	r0, [r4, #0]
    ldr	r3, =TargetSelect - Duelist + TargetSelect_picked_location
    add	r2, r5, r3
    ldr	r0, [r2, #0]
    ldr	r1, =~TargetSelect_command_step_MASK
    and	r0, r1
    str	r0, [r2, #0]
    ldr	r4, =TargetSelect - Duelist + TargetSelect_summon_cost_step
    add	r1, r5, r4
    movs	r0, #31
    neg	r0, r0
    ldrb	r2, [r1, #0]
    and	r0, r2
    strb	r0, [r1, #0]
    ldr	r0, =~TargetSelect_summon_cost_paid_MASK
    ldrh	r3, [r1, #0]
    and	r0, r3
    b	.L_skip_7
    .ltorg
.L_skip_6:
    ldr	r1, =DuelProgress
    ldrb	r1, [r1, #0]
    and	r0, r1
    cmp	r0, #0
    bne	.L_loop
    ldr	r2, =str_end_turn
    ldr	r1, =SysState
    movs	r4, #130
    lsl	r4, r4, #2
    add	r1, r1, r4
    movs	r0, #7
    ldrb	r1, [r1, #0]
    and	r0, r1
    cmp	r0, #3
    bne	.L_skip_8
.ifdef REGION_JP
    add	r2, #24
.else
    add	r2, #10
.endif
.L_skip_8:
    ldr	r1, =Duelist_normal_summon_used
    add	r0, r5, r1
    ldrb	r0, [r0, #0]
    lsl	r0, r0, #26
    cmp	r0, #0
    bge	.L_skip_9
    ldr	r0, =str_will_you_end_the_battle_phase
.ifdef REGION_JP
    ldr	r3, =0x00000F1A
    add	r1, r0, r3
    ldr	r4, =0x00000F38
.else
    movs	r3, #252
    lsl	r3, r3, #4
    add	r1, r0, r3
    ldr	r4, =CARD_ORD_4062
.endif
    add	r3, r0, r4
    bl	AskMultiple
    b	.L_skip_10
    .ltorg
.L_skip_9:
    ldr	r0, =str_will_you_end_the_battle_phase
.ifdef REGION_JP
    ldr	r3, =0x00000F68
    add	r1, r0, r3
    ldr	r4, =0x00000F38
.else
    ldr	r3, =CARD_CLOWN_ZOMBIE
    add	r1, r0, r3
    ldr	r4, =CARD_ORD_4062
.endif
    add	r3, r0, r4
    bl	AskMultiple
.L_skip_10:
    ldr	r0, =Duelist
    ldr	r1, =TargetSelect - Duelist + TargetSelect_phase_substep
    add	r0, r0, r1
    ldr	r1, =~TargetSelect_phase_substep_MASK
    ldrh	r2, [r0, #0]
    and	r1, r2
    movs	r3, #160
    lsl	r3, r3, #3
    add	r2, r3, #0
    b	.L_skip_11
    .ltorg
.L_skip_4:
    bl	SaveDuelistsForAi
    add	r0, sp, #8
    bl	ChooseAttack
    lsl	r0, r0, #16
    lsr	r4, r0, #16
    bl	RestoreDuelistsForAi
    ldr	r0, =BattleState
    ldr	r0, [r0, #0]
    movs	r1, #255
    lsl	r1, r1, #13
    and	r0, r1
    cmp	r0, r1
    beq	.L_skip_12
    ldr	r0, =CARD_THE_DARK_DOOR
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
    beq	.L_skip_12
    movs	r4, #0
.L_skip_12:
    cmp	r4, #0
    beq	.L_skip_13
    ldr	r2, =BattleState
    add	r0, sp, #8
    ldrb	r0, [r0, #0]
    lsl	r3, r0, #13
    ldr	r0, [r2, #0]
    ldr	r1, =~BattleState_attacker_MASK
    and	r0, r1
    orr	r0, r3
    str	r0, [r2, #0]
    add	r0, sp, #8
    ldrb	r1, [r0, #1]
    movs	r4, #255
    lsl	r1, r1, #5
    ldr	r0, =~BattleState_target_MASK
    ldrh	r3, [r2, #2]
    and	r0, r3
    orr	r0, r1
    strh	r0, [r2, #2]
    add	r0, sp, #8
    ldrb	r1, [r0, #2]
    lsl	r1, r1, #31
    lsr	r1, r1, #31
    movs	r0, #2
    neg	r0, r0
    ldrb	r3, [r2, #0]
    and	r0, r3
    orr	r0, r1
    strb	r0, [r2, #0]
    ldr	r2, =Duelist
    ldr	r0, =TargetSelect - Duelist + TargetSelect_phase_substep
    add	r2, r2, r0
    ldrh	r3, [r2, #0]
    lsl	r0, r3, #17
    lsr	r0, r0, #24
    add	r0, #1
    and	r0, r4
    lsl	r0, r0, #7
    ldr	r1, =~TargetSelect_phase_substep_MASK
    and	r1, r3
    orr	r1, r0
    strh	r1, [r2, #0]
    b	.L_loop
    .ltorg
.L_skip_13:
    ldr	r2, =Duelist
    ldr	r1, =TargetSelect - Duelist + TargetSelect_link_lost
    add	r3, r2, r1
    ldr	r0, [r3, #0]
    ldr	r1, =~TargetSelect_phase_step_MASK
    and	r0, r1
    movs	r1, #224
    lsl	r1, r1, #10
    orr	r0, r1
    str	r0, [r3, #0]
    ldr	r3, =TargetSelect - Duelist + TargetSelect_phase_substep
    add	r2, r2, r3
    ldr	r0, =~TargetSelect_phase_substep_MASK
    ldrh	r4, [r2, #0]
    and	r0, r4
    b	.L_skip_14
.ifndef REGION_JP
    .ltorg
.endif
    .ltorg
.L_case_4:
    ldr	r0, =PromptState
    ldr	r1, =PromptState_answer
    add	r0, r0, r1
    ldrh	r0, [r0, #0]
    cmp	r0, #1
    beq	.L_skip_15
    cmp	r0, #1
    bgt	.L_skip_16
    cmp	r0, #0
    beq	.L_skip_17
    b	.L_loop
.ifndef REGION_JP
    .ltorg
.endif
    .ltorg
.L_skip_16:
    cmp	r0, #2
    beq	.L_skip_18
    b	.L_loop
.L_skip_17:
    ldr	r3, =TargetSelect - Duelist + TargetSelect_link_lost
    add	r2, r5, r3
    ldr	r0, [r2, #0]
    ldr	r1, =~TargetSelect_phase_step_MASK
    and	r0, r1
    movs	r1, #224
    lsl	r1, r1, #10
    orr	r0, r1
    str	r0, [r2, #0]
    ldr	r4, =TargetSelect - Duelist + TargetSelect_phase_substep
    add	r1, r5, r4
    ldr	r0, =~TargetSelect_phase_substep_MASK
    ldrh	r2, [r1, #0]
    and	r0, r2
    strh	r0, [r1, #0]
    add	r3, #11
    add	r1, r5, r3
    movs	r0, #127
    ldrb	r4, [r1, #0]
    and	r0, r4
    b	.L_skip_19
    .ltorg
.L_skip_15:
    ldr	r1, =SysState
    movs	r0, #130
    lsl	r0, r0, #2
    add	r1, r1, r0
    movs	r0, #7
    ldrb	r1, [r1, #0]
    and	r0, r1
    cmp	r0, #3
    bne	.L_skip_20
    bl	SurrenderDuel
    ldr	r2, =Duelist
    ldr	r1, =TargetSelect - Duelist + TargetSelect_link_lost
    add	r3, r2, r1
    ldr	r0, [r3, #0]
    ldr	r1, =~TargetSelect_phase_step_MASK
    and	r0, r1
    movs	r1, #224
    lsl	r1, r1, #10
    orr	r0, r1
    str	r0, [r3, #0]
    ldr	r3, =TargetSelect - Duelist + TargetSelect_phase_substep
    add	r1, r2, r3
    ldr	r0, =~TargetSelect_phase_substep_MASK
    ldrh	r4, [r1, #0]
    and	r0, r4
    strh	r0, [r1, #0]
    ldr	r0, =TargetSelect - Duelist + TargetSelect_skip_main_phase_2
    add	r2, r2, r0
    movs	r0, #127
    ldrb	r1, [r2, #0]
    and	r0, r1
    strb	r0, [r2, #0]
    b	.L_loop
.ifndef REGION_JP
    .ltorg
.endif
    .ltorg
.L_skip_20:
    ldr	r3, =TargetSelect - Duelist + TargetSelect_link_lost
    add	r2, r5, r3
    ldr	r0, [r2, #0]
    ldr	r1, =~TargetSelect_phase_step_MASK
    and	r0, r1
    movs	r1, #224
    lsl	r1, r1, #10
    orr	r0, r1
    str	r0, [r2, #0]
    ldr	r4, =TargetSelect - Duelist + TargetSelect_phase_substep
    add	r1, r5, r4
    ldr	r0, =~TargetSelect_phase_substep_MASK
    ldrh	r2, [r1, #0]
    and	r0, r2
    strh	r0, [r1, #0]
    add	r3, #11
    add	r1, r5, r3
    movs	r0, #128
    ldrb	r4, [r1, #0]
    orr	r0, r4
.L_skip_19:
    strb	r0, [r1, #0]
    b	.L_loop
    .ltorg
.L_skip_18:
    ldr	r1, =TargetSelect - Duelist + TargetSelect_phase_substep
    add	r0, r5, r1
    ldr	r1, =~TargetSelect_phase_substep_MASK
    ldrh	r2, [r0, #0]
    and	r1, r2
    movs	r2, #128
.L_skip_11:
    orr	r1, r2
    strh	r1, [r0, #0]
    b	.L_loop
.ifndef REGION_JP
    .ltorg
.endif
    .ltorg
.L_case_5:
    ldr	r7, =BattleState
    ldr	r0, [r7, #0]
    lsl	r4, r0, #11
    lsr	r1, r4, #24
    movs	r3, #127
    add	r0, r3, #0
    and	r0, r1
    lsl	r1, r0, #2
    add	r1, r1, r0
    lsl	r1, r1, #4
    lsr	r2, r4, #24
    movs	r0, #128
    and	r0, r2
    lsl	r0, r0, #16
    lsr	r0, r0, #23
    ldr	r2, =DUELIST_SIZE
    mul	r0, r2
    add	r1, r1, r0
    add	r1, r1, r5
    ldr	r0, [r1, #48]
    lsl	r0, r0, #12
    lsr	r0, r0, #24
    add	r6, r3, #0
    and	r6, r0
    cmp	r6, #0
    beq	.L_skip_21
    ldr	r3, =TargetSelect - Duelist + TargetSelect_phase_substep
    add	r1, r5, r3
    ldr	r0, =~TargetSelect_phase_substep_MASK
    ldrh	r4, [r1, #0]
    and	r0, r4
    b	.L_skip_7
.ifndef REGION_JP
    .ltorg
.endif
    .ltorg
.L_skip_21:
    lsr	r0, r4, #24
    bl	CanMonsterAttack
    cmp	r0, #0
    bne	.L_skip_22
    b	.L_skip_23
.L_skip_22:
    ldr	r0, [r7, #0]
    lsl	r0, r0, #11
    lsr	r0, r0, #24
    movs	r1, #13
    bl	TestCardFlagAt
    lsl	r0, r0, #16
    cmp	r0, #0
    bne	.L_skip_24
    ldr	r3, =TargetSelect - Duelist + TargetSelect_phase_substep
    add	r1, r5, r3
    ldr	r0, =~TargetSelect_phase_substep_MASK
    ldrh	r4, [r1, #0]
    and	r0, r4
    b	.L_skip_7
    .ltorg
.L_skip_24:
    mov	r0, r8
    cmp	r0, #0
    bne	.L_skip_25
    add	r4, sp, #16
    ldr	r5, =str_the_battle_has_been_rewound_will_you_con
    ldr	r0, [r7, #0]
    lsl	r0, r0, #11
    lsr	r0, r0, #24
    bl	GetCardName
    add	r2, r0, #0
    add	r0, r4, #0
    add	r1, r5, #0
    bl	ReplaceStringInTemplate2
    add	r0, r4, #0
    bl	AskYesOrNoQuestion
    b	.L_skip_26
    .ltorg
.L_skip_25:
    bl	SaveDuelistsForAi
    add	r4, sp, #272
    add	r0, r4, #0
    bl	ChooseAttack
    ldr	r1, =PromptState
    ldr	r2, =PromptState_answer
    add	r5, r1, r2
    strh	r0, [r5, #0]
    bl	RestoreDuelistsForAi
    ldrh	r0, [r5, #0]
    cmp	r0, #0
    beq	.L_skip_26
    ldr	r2, [r7, #0]
    lsl	r0, r2, #11
    lsr	r0, r0, #24
    ldrb	r3, [r4, #0]
    cmp	r0, r3
    beq	.L_skip_27
    strh	r6, [r5, #0]
    b	.L_skip_26
    .ltorg
.L_skip_27:
    lsl	r1, r0, #13
    ldr	r0, =~BattleState_attacker_MASK
    and	r0, r2
    orr	r0, r1
    str	r0, [r7, #0]
    ldrb	r1, [r4, #1]
    lsl	r1, r1, #5
    ldr	r0, =~BattleState_target_MASK
    ldrh	r2, [r7, #2]
    and	r0, r2
    orr	r0, r1
    strh	r0, [r7, #2]
    ldrb	r1, [r4, #2]
    lsl	r1, r1, #31
    lsr	r1, r1, #31
    movs	r0, #2
    neg	r0, r0
    ldrb	r3, [r7, #0]
    and	r0, r3
    orr	r0, r1
    strb	r0, [r7, #0]
.L_skip_26:
    ldr	r2, =Duelist
    ldr	r4, =TargetSelect - Duelist + TargetSelect_phase_substep
    add	r2, r2, r4
    ldrh	r3, [r2, #0]
    lsl	r1, r3, #17
    lsr	r1, r1, #24
    add	r1, #1
    movs	r0, #255
    and	r1, r0
    lsl	r1, r1, #7
    ldr	r0, =~TargetSelect_phase_substep_MASK
    and	r0, r3
    orr	r0, r1
.L_skip_14:
    strh	r0, [r2, #0]
    b	.L_loop
    .ltorg
.L_case_6:
    ldr	r0, =PromptState
    ldr	r1, =PromptState_answer
    add	r0, r0, r1
    ldrh	r0, [r0, #0]
    cmp	r0, #0
    bne	.L_skip_28
    ldr	r0, =BattleState
    ldr	r0, [r0, #0]
    lsl	r0, r0, #11
    lsr	r0, r0, #24
    bl	OnAttackNegated
    ldr	r1, =Duelist
    ldr	r2, =TargetSelect - Duelist + TargetSelect_phase_substep
    add	r1, r1, r2
    ldr	r0, =~TargetSelect_phase_substep_MASK
    ldrh	r3, [r1, #0]
    and	r0, r3
    b	.L_skip_7
.ifndef REGION_JP
    .ltorg
.endif
    .ltorg
.L_skip_28:
    ldr	r0, =BattleState
    movs	r1, #2
    neg	r1, r1
    ldrb	r4, [r0, #0]
    and	r1, r4
    movs	r2, #9
    neg	r2, r2
    and	r1, r2
    strb	r1, [r0, #0]
    b	.L_case_3
    .ltorg
.L_case_7:
    add	r6, r5, #0
    ldr	r7, =BattleState
    ldr	r0, [r7, #0]
    lsl	r4, r0, #11
    lsr	r1, r4, #24
    movs	r3, #127
    add	r0, r3, #0
    and	r0, r1
    lsl	r1, r0, #2
    add	r1, r1, r0
    lsl	r1, r1, #4
    lsr	r2, r4, #24
    movs	r0, #128
    and	r0, r2
    lsl	r0, r0, #16
    lsr	r0, r0, #23
    ldr	r2, =DUELIST_SIZE
    mul	r0, r2
    add	r1, r1, r0
    add	r1, r1, r6
    ldr	r0, [r1, #48]
    lsl	r0, r0, #12
    lsr	r0, r0, #24
    and	r3, r0
    cmp	r3, #0
    beq	.L_skip_29
    ldr	r0, =TargetSelect - Duelist + TargetSelect_phase_substep
    add	r1, r6, r0
    b	.L_skip_30
    .ltorg
.L_skip_29:
    lsr	r0, r4, #24
    bl	CanMonsterAttack
    cmp	r0, #0
    bne	.L_skip_31
    ldr	r3, =TargetSelect - Duelist + TargetSelect_phase_substep
    add	r1, r6, r3
    ldr	r0, =~TargetSelect_phase_substep_MASK
    ldrh	r4, [r1, #0]
    and	r0, r4
    b	.L_skip_7
    .ltorg
.L_skip_31:
    ldr	r0, [r7, #0]
    lsl	r0, r0, #11
    lsr	r0, r0, #24
    movs	r1, #13
    bl	TestCardFlagAt
    lsl	r0, r0, #16
    cmp	r0, #0
    bne	.L_skip_32
    ldr	r0, =TargetSelect - Duelist + TargetSelect_phase_substep
    add	r1, r6, r0
    b	.L_skip_30
    .ltorg
.L_skip_32:
    movs	r0, #98
    mov	r3, r8
    cmp	r3, #0
    beq	.L_skip_33
    ldr	r0, =0x00008062
.L_skip_33:
    ldr	r1, [r7, #0]
    lsl	r1, r1, #11
    lsr	r1, r1, #24
    bl	QueueActionParam
    movs	r0, #59
    mov	r4, r8
    cmp	r4, #0
    beq	.L_skip_34
    ldr	r0, =ACTION_PLAYER_1 | ACTION_SET_CARD_FLAG
.L_skip_34:
    ldr	r1, [r7, #0]
    lsl	r1, r1, #11
    lsr	r1, r1, #24
    movs	r2, #8
    bl	QueueActionParams
.L_skip_23:
    ldr	r0, =TargetSelect - Duelist + TargetSelect_phase_substep
    add	r1, r5, r0
.L_skip_30:
    ldr	r0, =~TargetSelect_phase_substep_MASK
    ldrh	r2, [r1, #0]
    and	r0, r2
.L_skip_7:
    strh	r0, [r1, #0]
    b	.L_loop
    .ltorg
.L_case_3:
    movs	r0, #1
    mov	r3, r8
    cmp	r3, #0
    beq	.L_skip_35
    ldr	r0, =ACTION_PLAYER_1 | ACTION_REFRESH_SELECTED_CARD
.L_skip_35:
    ldr	r4, =BattleState
    ldr	r1, [r4, #0]
    lsl	r1, r1, #11
    lsr	r1, r1, #24
    bl	QueueActionParam
    movs	r0, #5
    neg	r0, r0
    ldrb	r1, [r4, #1]
    and	r0, r1
    strb	r0, [r4, #1]
    movs	r0, #17
    neg	r0, r0
    ldrb	r2, [r4, #0]
    and	r0, r2
    strb	r0, [r4, #0]
    movs	r0, #1
.L_skip_2:
    add	sp, #280
    pop	{r3}
    mov	r8, r3
    pop	{r4, r5, r6, r7}
    pop	{r1}
    bx	r1
    .ltorg
