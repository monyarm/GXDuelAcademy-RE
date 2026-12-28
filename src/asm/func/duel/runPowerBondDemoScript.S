.file "runPowerBondDemoScript.S"
.thumb
RunPowerBondDemoScript:
    push	{r4, r5, r6, r7, lr}
    ldr	r1, =Duelist
    ldr	r2, =TargetSelect - Duelist + TargetSelect_unused_24_0
    add	r0, r1, r2
    ldr	r0, [r0, #0]
    lsl	r0, r0, #9
    lsr	r0, r0, #24
    add	r4, r1, #0
    cmp	r0, #15
    bls	.L_skip
    b	.L_skip_2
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
    .word .L_case_3
    .word .L_case_4
    .word .L_case_5
    .word .L_case_6
    .word .L_case_7
    .word .L_case_8
    .word .L_case_9
    .word .L_case_10
    .word .L_case_11
    .word .L_case_12
    .word .L_case_13
    .word .L_case_14
    .word .L_case_15
    .word .L_case_16
.L_case:
    ldr	r0, =demo_power_bond_lines
    bl	AnnounceMove
    b	.L_skip_3
    .ltorg
.L_case_2:
    ldr	r0, =ACTION_PLAYER_1 | ACTION_ENTER_DRAW_PHASE
    bl	QueueAction
    movs	r0, #1
    movs	r1, #1
    bl	DrawCards
    ldr	r2, =Duelist
    ldr	r7, =TargetSelect - Duelist + TargetSelect_phase_frames
    add	r3, r2, r7
    ldr	r0, =~TargetSelect_phase_frames_MASK
    ldrh	r1, [r3, #0]
    and	r0, r1
    movs	r1, #128
    orr	r0, r1
    strh	r0, [r3, #0]
    b	.L_skip_4
    .ltorg
.L_case_3:
    ldr	r7, =TargetSelect - Duelist + TargetSelect_phase_frames
    add	r5, r4, r7
    ldrh	r0, [r5, #0]
    lsl	r1, r0, #17
    lsr	r1, r1, #24
    lsl	r0, r1, #1
    add	r0, r0, r1
    lsl	r0, r0, #2
    ldr	r1, =demo_power_bond_lines
    add	r0, r0, r1
    bl	AnnounceMove
    ldrh	r1, [r5, #0]
    lsl	r0, r1, #17
    lsr	r0, r0, #24
    cmp	r0, #1
    bne	.L_skip_5
    ldr	r2, =TargetSelect - Duelist + TargetSelect_duel_music_enabled
    add	r1, r4, r2
    movs	r0, #2
    neg	r0, r0
    ldrb	r3, [r1, #0]
    and	r0, r3
    strb	r0, [r1, #0]
    movs	r0, #29
    bl	PlayMusic
.L_skip_5:
    ldrh	r2, [r5, #0]
    lsl	r1, r2, #17
    lsr	r1, r1, #24
    add	r1, #1
    movs	r0, #255
    and	r1, r0
    lsl	r1, r1, #7
    ldr	r0, =~TargetSelect_phase_frames_MASK
    and	r0, r2
    orr	r0, r1
    strh	r0, [r5, #0]
    lsl	r0, r0, #17
    lsr	r0, r0, #24
    cmp	r0, #7
    bhi	.L_skip_6
.L_loop:
    movs	r0, #0
    b	.L_return
    .ltorg
.L_skip_6:
    ldr	r7, =TargetSelect - Duelist + TargetSelect_unused_24_0
    b	.L_skip_7
    .ltorg
.L_case_4:
    ldr	r0, =ACTION_PLAYER_1 | ACTION_ENTER_STANDBY_PHASE
    bl	QueueAction
    ldr	r0, =ACTION_PLAYER_1 | ACTION_ENTER_MAIN_PHASE_1
    bl	QueueAction
    ldr	r0, =demo_power_bond_lines_8
    bl	AnnounceMove
    ldr	r2, =Duelist
    ldr	r0, =TargetSelect - Duelist + TargetSelect_unused_24_0
    add	r2, r2, r0
    b	.L_skip_8
    .ltorg
.L_case_5:
    ldr	r0, =demo_power_bond_lines_9
    bl	AnnounceMove
    ldr	r2, =Duelist
    ldr	r1, =TargetSelect - Duelist + TargetSelect_unused_24_0
    add	r2, r2, r1
    b	.L_skip_8
    .ltorg
.L_case_6:
    movs	r0, #1
    bl	FindEmptySpellTrapZone
    movs	r1, #63
    and	r1, r0
    lsl	r1, r1, #4
    ldr	r0, =0x00009408
    orr	r1, r0
    movs	r0, #130
    bl	ActionMoveCard
    b	.L_skip_3
    .ltorg
.L_case_7:
    ldr	r7, =TargetSelect - Duelist + TargetSelect_duel_music_enabled
    add	r1, r4, r7
    movs	r0, #1
    ldrb	r2, [r1, #0]
    orr	r0, r2
    strb	r0, [r1, #0]
    ldr	r2, =AiWork
    add	r1, r2, #0
    add	r1, #232
    movs	r0, #128
    strh	r0, [r1, #0]
    add	r1, #2
    movs	r0, #129
    strh	r0, [r1, #0]
    sub	r1, #5
    movs	r0, #132
    strb	r0, [r1, #0]
    ldr	r0, =0x80200082
    movs	r1, #0
    bl	TriggerCardEffectEventAtLocation
    b	.L_skip_9
    .ltorg
.L_case_8:
    ldr	r1, =AiState
    movs	r0, #0
    strb	r0, [r1, #1]
    ldr	r0, =TargetSelect - Duelist + TargetSelect_phase_frames
    add	r1, r4, r0
    ldr	r0, =~TargetSelect_phase_frames_MASK
    ldrh	r2, [r1, #0]
    and	r0, r2
    strh	r0, [r1, #0]
    ldr	r7, =TargetSelect - Duelist + TargetSelect_unused_24_0
    add	r3, r4, r7
    ldr	r2, [r3, #0]
    lsl	r1, r2, #9
    lsr	r1, r1, #24
    add	r1, #1
    movs	r0, #255
    and	r1, r0
    lsl	r1, r1, #15
    ldr	r0, =~TargetSelect_phase_state_MASK
    and	r0, r2
    orr	r0, r1
    str	r0, [r3, #0]
.L_case_9:
    bl	RunAiBattlePhase
    cmp	r0, #0
    bne	.L_skip_10
    b	.L_loop
.L_skip_10:
    ldr	r2, =Duelist
    ldr	r0, =TargetSelect - Duelist + TargetSelect_unused_24_0
    add	r2, r2, r0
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
    b	.L_loop
    .ltorg
.L_case_10:
    ldr	r0, =ACTION_PLAYER_1 | ACTION_ENTER_END_PHASE
    bl	QueueAction
    ldr	r0, =ACTION_PLAYER_1 | ACTION_FINISH_TURN
    bl	QueueAction
    ldr	r0, =ACTION_PLAYER_1 | ACTION_SHOW_TURN_PASS
    bl	QueueAction
    ldr	r2, =Duelist
    ldr	r1, =TargetSelect - Duelist + TargetSelect_unused_24_0
    add	r2, r2, r1
    b	.L_skip_8
    .ltorg
.L_case_11:
    movs	r0, #2
    movs	r1, #14
    movs	r2, #0
    movs	r3, #0
    bl	ShowEffectActivationDialogue
    b	.L_skip_3
.L_case_12:
    ldr	r7, =TargetSelect - Duelist + TargetSelect_duel_music_enabled
    add	r1, r4, r7
    movs	r0, #3
    neg	r0, r0
    ldrb	r2, [r1, #0]
    and	r0, r2
    strb	r0, [r1, #0]
    ldr	r3, =TargetSelect - Duelist + TargetSelect_turn
    add	r1, r4, r3
    ldrh	r0, [r1, #0]
    add	r0, #1
    strh	r0, [r1, #0]
    movs	r0, #12
    bl	QueueAction
.L_skip_9:
    add	r7, #6
.L_skip_7:
    add	r3, r4, r7
    ldr	r2, [r3, #0]
    lsl	r1, r2, #9
    lsr	r1, r1, #24
    add	r1, #1
    movs	r0, #255
    and	r1, r0
    lsl	r1, r1, #15
    ldr	r0, =~TargetSelect_phase_state_MASK
    and	r0, r2
    orr	r0, r1
    str	r0, [r3, #0]
    b	.L_loop
    .ltorg
.L_case_13:
    movs	r0, #21
    bl	QueueAction
    movs	r0, #0
    movs	r1, #1
    bl	DrawCards
    ldr	r0, =ACTION_PLAYER_1 | ACTION_ENTER_STANDBY_PHASE
    bl	QueueAction
    ldr	r0, =ACTION_PLAYER_1 | ACTION_ENTER_MAIN_PHASE_1
    bl	QueueAction
    ldr	r4, =Duelist
    ldr	r0, =Duelist_skip_turn
    add	r6, r4, r0
    movs	r3, #65
    neg	r3, r3
    ldrb	r1, [r6, #0]
    and	r3, r1
    movs	r0, #127
    and	r3, r0
    ldr	r2, =Duelist_normal_summon_used
    add	r5, r4, r2
    sub	r0, #132
    ldrb	r7, [r5, #0]
    and	r0, r7
    movs	r1, #9
    neg	r1, r1
    and	r0, r1
    movs	r2, #17
    neg	r2, r2
    and	r0, r2
    ldr	r7, =Duelist_piercing_damage
    add	r2, r4, r7
    ldrb	r7, [r2, #0]
    and	r1, r7
    strb	r1, [r2, #0]
    movs	r1, #4
    orr	r0, r1
    strb	r0, [r5, #0]
    ldr	r0, =Duelist_cannot_draw
    add	r5, r4, r0
    ldrb	r2, [r5, #0]
    lsl	r0, r2, #25
    lsr	r0, r0, #29
    movs	r1, #1
    orr	r1, r0
    lsl	r1, r1, #4
    movs	r0, #113
    neg	r0, r0
    and	r0, r2
    orr	r0, r1
    strb	r0, [r5, #0]
    movs	r0, #128
    orr	r3, r0
    strb	r3, [r6, #0]
    ldr	r1, =TargetSelect - Duelist + TargetSelect_unused_24_0
    add	r4, r4, r1
    ldr	r2, [r4, #0]
    lsl	r1, r2, #9
    lsr	r1, r1, #24
    add	r1, #1
    movs	r0, #255
    and	r1, r0
    lsl	r1, r1, #15
    ldr	r0, =~TargetSelect_phase_state_MASK
    and	r0, r2
    orr	r0, r1
    str	r0, [r4, #0]
    b	.L_loop
    .ltorg
.L_case_14:
    ldr	r2, =TargetSelect - Duelist + TargetSelect_command_running
    add	r5, r4, r2
    movs	r0, #1
    ldrb	r3, [r5, #0]
    and	r0, r3
    cmp	r0, #0
    beq	.L_skip_11
    bl	RunCardCommand
    b	.L_loop
    .ltorg
.L_skip_11:
    movs	r0, #3
    movs	r1, #0
    bl	RunFieldCommands
    lsl	r0, r0, #16
    lsr	r0, r0, #16
    cmp	r0, #1
    beq	.L_skip_12
    cmp	r0, #2
    beq	.L_skip_13
    b	.L_loop
.L_skip_13:
    movs	r0, #1
    ldrb	r7, [r5, #0]
    orr	r0, r7
    strb	r0, [r5, #0]
    ldr	r0, =TargetSelect - Duelist + TargetSelect_picked_location
    add	r2, r4, r0
    ldr	r0, [r2, #0]
    ldr	r1, =~TargetSelect_command_step_MASK
    and	r0, r1
    str	r0, [r2, #0]
    ldr	r2, =TargetSelect - Duelist + TargetSelect_summon_cost_step
    add	r1, r4, r2
    movs	r0, #31
    neg	r0, r0
    ldrb	r3, [r1, #0]
    and	r0, r3
    strb	r0, [r1, #0]
    ldr	r0, =~TargetSelect_summon_cost_paid_MASK
    ldrh	r7, [r1, #0]
    and	r0, r7
    strh	r0, [r1, #0]
    b	.L_loop
    .ltorg
.L_skip_12:
    movs	r1, #224
    lsl	r1, r1, #1
    add	r0, r4, r1
    ldr	r1, [r0, #0]
    lsl	r1, r1, #12
    lsr	r1, r1, #24
    movs	r2, #127
    add	r0, r2, #0
    and	r0, r1
    cmp	r0, #11
    bne	.L_skip_14
    movs	r3, #184
    lsl	r3, r3, #1
    add	r0, r4, r3
    ldr	r0, [r0, #0]
    lsl	r0, r0, #12
    lsr	r0, r0, #24
    add	r1, r2, #0
    and	r1, r0
    cmp	r1, #5
    beq	.L_skip_15
    cmp	r1, #15
    bne	.L_skip_16
    movs	r0, #0
    bl	FindEmptySpellTrapZone
    movs	r1, #63
    and	r1, r0
    lsl	r1, r1, #4
    ldr	r0, =CARD_FAIRY_METEOR_CRUSH
    orr	r1, r0
    movs	r0, #4
    bl	ActionMoveCard
    b	.L_skip_16
    .ltorg
.L_skip_15:
    movs	r0, #58
    movs	r1, #4
    bl	QueueActionParam
.L_skip_16:
    ldr	r0, =0x00200004
    b	.L_skip_17
    .ltorg
.L_skip_14:
    ldr	r7, =0x00002C78
    add	r0, r4, r7
    ldr	r1, [r0, #0]
    lsl	r1, r1, #12
    lsr	r1, r1, #24
    add	r0, r2, #0
    and	r0, r1
    cmp	r0, #0
    bne	.L_skip_18
    movs	r0, #1
    movs	r1, #5
    bl	QueueActionParam
    ldr	r0, =0x00600005
.L_skip_17:
    movs	r1, #0
    bl	TriggerCardEffectEventAtLocation
    b	.L_loop
    .ltorg
.L_skip_18:
    ldr	r0, =TargetSelect - Duelist + TargetSelect_link_lost
    add	r1, r4, r0
    ldr	r0, [r1, #0]
    ldr	r2, =~TargetSelect_phase_step_MASK
    and	r0, r2
    str	r0, [r1, #0]
    ldr	r3, =TargetSelect - Duelist + TargetSelect_phase_substep
    add	r1, r4, r3
    ldr	r0, =~TargetSelect_phase_substep_MASK
    ldrh	r7, [r1, #0]
    and	r0, r7
    strh	r0, [r1, #0]
    ldr	r0, =TargetSelect - Duelist + TargetSelect_unused_24_0
    add	r4, r4, r0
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
    b	.L_loop
    .ltorg
.L_case_15:
    movs	r0, #94
    movs	r1, #1
    movs	r2, #0
    bl	QueueActionParams
    movs	r0, #24
    bl	QueueAction
    movs	r0, #1
    movs	r1, #5
    bl	QueueActionParam
    movs	r0, #97
    movs	r1, #5
    movs	r2, #1
    bl	QueueActionParams
    movs	r0, #59
    movs	r1, #5
    movs	r2, #13
    bl	QueueActionParams
    ldr	r2, =BattleState
    movs	r0, #1
    ldrb	r1, [r2, #0]
    orr	r0, r1
    strb	r0, [r2, #0]
    ldr	r0, [r2, #0]
    ldr	r1, =~BattleState_attacker_MASK
    and	r0, r1
    movs	r1, #160
    lsl	r1, r1, #8
    orr	r0, r1
    str	r0, [r2, #0]
    movs	r0, #0
    strb	r0, [r2, #10]
    strb	r0, [r2, #11]
.L_skip_3:
    ldr	r2, =Duelist
.L_skip_4:
    ldr	r3, =TargetSelect - Duelist + TargetSelect_unused_24_0
    add	r2, r2, r3
.L_skip_8:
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
    b	.L_loop
    .ltorg
.L_case_16:
    ldr	r7, =TargetSelect - Duelist + TargetSelect_duel_music_enabled
    add	r0, r4, r7
    movs	r1, #2
    neg	r1, r1
    ldrb	r2, [r0, #0]
    and	r1, r2
    strb	r1, [r0, #0]
    movs	r0, #0
    bl	RunBattleSteps
    lsl	r0, r0, #16
    lsr	r0, r0, #16
    b	.L_return
    .ltorg
.L_skip_2:
    movs	r0, #1
.L_return:
    pop	{r4, r5, r6, r7}
    pop	{r1}
    bx	r1
