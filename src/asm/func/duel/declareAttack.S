.file "declareAttack.S"
.thumb
DeclareAttack:
    push	{r4, r5, r6, r7, lr}
    mov	r7, sl
    mov	r6, r9
    mov	r5, r8
    push	{r5, r6, r7}
    add	r7, r0, #0
    movs	r1, #1
    sub	r0, r1, r7
    bl	CountMonsters
    cmp	r0, #0
    bne	.L_skip
    ldr	r0, =BattleState
    movs	r1, #1
    ldrb	r2, [r0, #0]
    orr	r1, r2
    strb	r1, [r0, #0]
    movs	r3, #255
    lsl	r3, r3, #5
    add	r1, r3, #0
    ldrh	r4, [r0, #2]
    orr	r1, r4
    strh	r1, [r0, #2]
.L_skip:
    ldr	r5, =card_number_to_id
    ldr	r4, =Duelist
    ldr	r3, =BattleState
    ldr	r2, [r3, #0]
    lsl	r2, r2, #11
    lsr	r1, r2, #24
    movs	r0, #127
    mov	sl, r0
    and	r0, r1
    lsl	r1, r0, #2
    add	r1, r1, r0
    lsl	r1, r1, #4
    lsr	r2, r2, #24
    movs	r0, #128
    mov	r9, r0
    and	r0, r2
    lsl	r0, r0, #16
    lsr	r0, r0, #23
    ldr	r2, =DUELIST_SIZE
    mov	r8, r2
    mov	r2, r8
    mul	r2, r0
    add	r0, r2, #0
    add	r1, r1, r0
    add	r1, r1, r4
    ldrh	r1, [r1, #36]
    lsl	r0, r1, #17
    lsr	r0, r0, #16
    add	r0, r0, r5
    ldr	r1, =CARD_INABA_WHITE_RABBIT
    add	r6, r3, #0
    ldrh	r0, [r0, #0]
    cmp	r0, r1
    bne	.L_skip_2
    movs	r0, #1
    ldrb	r3, [r6, #0]
    orr	r0, r3
    strb	r0, [r6, #0]
    movs	r1, #255
    lsl	r1, r1, #5
    add	r0, r1, #0
    ldrh	r2, [r6, #2]
    orr	r0, r2
    strh	r0, [r6, #2]
.L_skip_2:
    movs	r0, #1
    ldrb	r3, [r6, #0]
    and	r0, r3
    cmp	r0, #0
    beq	.L_skip_3
    cmp	r7, #0
    beq	.L_skip_4
    movs	r3, #0
    ldr	r0, =DuelState
    ldr	r1, =DuelState_quote_cards + 0x8
    add	r0, r0, r1
    ldr	r1, [r6, #0]
    lsl	r5, r1, #11
    lsr	r1, r5, #24
    ldrb	r0, [r0, #0]
    cmp	r0, r1
    bne	.L_skip_5
    movs	r3, #1
.L_skip_5:
    lsr	r1, r5, #24
    mov	r0, sl
    and	r0, r1
    lsl	r1, r0, #2
    add	r1, r1, r0
    lsl	r1, r1, #4
    lsr	r2, r5, #24
    mov	r0, r9
    and	r0, r2
    lsl	r0, r0, #16
    lsr	r0, r0, #23
    mov	r2, r8
    mul	r2, r0
    add	r0, r2, #0
    add	r1, r1, r0
    movs	r0, #40
    add	r0, r0, r4
    mov	ip, r0
    add	r1, ip
    ldr	r1, [r1, #0]
    movs	r0, #250
    lsl	r0, r0, #3
    cmp	r1, r0
    bls	.L_skip_6
    movs	r3, #1
.L_skip_6:
    lsr	r1, r5, #24
    mov	r0, sl
    and	r0, r1
    lsl	r1, r0, #2
    add	r1, r1, r0
    lsl	r1, r1, #4
    lsr	r2, r5, #24
    mov	r0, r9
    and	r0, r2
    lsl	r0, r0, #16
    lsr	r0, r0, #23
    mov	r2, r8
    mul	r2, r0
    add	r0, r2, #0
    add	r1, r1, r0
    add	r1, ip
    ldr	r2, [r4, #0]
    ldr	r0, [r1, #0]
    cmp	r2, r0
    bcs	.L_skip_7
    movs	r0, #8
    bl	ClearShownQuote
    movs	r3, #1
.L_skip_7:
    cmp	r3, #0
    beq	.L_skip_4
    ldr	r0, =SysState
    movs	r3, #130
    lsl	r3, r3, #2
    add	r0, r0, r3
    ldrh	r0, [r0, #0]
    lsl	r4, r0, #22
    lsr	r4, r4, #26
    ldr	r0, [r6, #0]
    lsl	r0, r0, #11
    lsr	r0, r0, #24
    bl	GetCardName
    add	r2, r0, #0
    add	r0, r4, #0
    movs	r1, #8
    movs	r3, #0
    bl	SayDuelQuote
.L_skip_4:
    movs	r2, #97
    cmp	r7, #0
    beq	.L_skip_8
    ldr	r2, =ACTION_PLAYER_1 | ACTION_ATTACK_DIRECTLY
.L_skip_8:
    ldr	r0, =BattleState
    ldr	r1, [r0, #0]
    lsl	r1, r1, #11
    lsr	r1, r1, #24
    add	r0, r2, #0
.L_loop_3:
    movs	r2, #1
    bl	QueueActionParams
    b	.L_case_6
    .ltorg
.L_skip_3:
    ldr	r1, =TargetSelect - Duelist + TargetSelect_phase_substep
    add	r0, r4, r1
    ldrh	r0, [r0, #0]
    lsl	r0, r0, #17
    lsr	r0, r0, #24
    cmp	r0, #21
    bls	.L_skip_9
    b	.L_case_6
.L_skip_9:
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
    .word .L_case_6
    .word .L_case_6
    .word .L_case_6
    .word .L_case_6
    .word .L_case_7
    .word .L_case_8
    .word .L_case_6
    .word .L_case_6
    .word .L_case_6
    .word .L_case_6
    .word .L_case_6
    .word .L_case_6
    .word .L_case_6
    .word .L_case_6
    .word .L_case_9
    .word .L_case_10
.L_case:
    ldr	r1, [r6, #0]
    lsl	r1, r1, #11
    lsr	r1, r1, #24
    add	r0, r7, #0
    bl	CanAttackDirectly
    cmp	r0, #0
    beq	.L_skip_10
    ldr	r0, =Duelist
    ldr	r2, =TargetSelect - Duelist + TargetSelect_phase_substep
    add	r0, r0, r2
    ldr	r1, =~TargetSelect_phase_substep_MASK
    ldrh	r3, [r0, #0]
    and	r1, r3
    movs	r4, #160
    lsl	r4, r4, #3
    add	r2, r4, #0
    b	.L_skip_11
    .ltorg
.L_loop:
    add	r0, r5, #0
    add	r1, r3, #0
    bl	QueueHighlightCard
    b	.L_skip_12
.L_skip_10:
    movs	r0, #1
    sub	r5, r0, r7
    ldr	r6, =CARD_ORD_4888
    add	r0, r5, #0
    add	r1, r6, #0
    bl	CountMonstersLinkedTo
    cmp	r0, #0
    bgt	.L_skip_13
    b	.L_skip_14
.L_skip_13:
    movs	r4, #0
    ldr	r0, =card_number_to_id
    mov	r9, r0
    ldr	r1, =Duelist
    mov	r8, r1
.L_loop_2:
    add	r0, r5, #0
    movs	r1, #5
    add	r2, r4, #0
    bl	GetCardLocationAtSlot
    add	r3, r0, #0
    cmp	r3, #255
    beq	.L_skip_15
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
.L_skip_15:
    add	r4, #1
    cmp	r4, #4
    ble	.L_loop_2
.L_skip_12:
    movs	r0, #1
    sub	r4, r0, r7
    ldr	r5, =CARD_ORD_4888
    add	r0, r4, #0
    add	r1, r5, #0
    bl	CountMonstersLinkedTo
    cmp	r0, #1
    bne	.L_skip_16
    add	r0, r4, #0
    add	r1, r5, #0
    bl	FindMonsterLinkedTo
    ldr	r2, =BattleState
    movs	r1, #255
    and	r0, r1
    lsl	r0, r0, #5
    ldr	r1, =~BattleState_target_MASK
    ldrh	r3, [r2, #2]
    and	r1, r3
    orr	r1, r0
    strh	r1, [r2, #2]
    ldr	r2, =Duelist
    ldr	r4, =TargetSelect - Duelist + TargetSelect_phase_substep
    add	r2, r2, r4
    b	.L_skip_17
    .ltorg
.L_skip_16:
    cmp	r7, #0
    beq	.L_skip_18
    add	r0, r4, #0
    add	r1, r5, #0
    bl	FindMonsterLinkedTo
    ldr	r2, =BattleState
    movs	r1, #255
    and	r0, r1
    lsl	r0, r0, #5
    ldr	r1, =~BattleState_target_MASK
    ldrh	r4, [r2, #2]
    and	r1, r4
    orr	r1, r0
    strh	r1, [r2, #2]
    ldr	r2, =Duelist
    ldr	r0, =TargetSelect - Duelist + TargetSelect_phase_substep
    add	r2, r2, r0
.L_skip_17:
    ldr	r0, =~TargetSelect_phase_substep_MASK
    ldrh	r1, [r2, #0]
    and	r0, r1
    movs	r3, #128
    lsl	r3, r3, #2
    add	r1, r3, #0
    orr	r0, r1
    strh	r0, [r2, #0]
    b	.L_skip_19
    .ltorg
.L_skip_18:
    ldr	r0, =Duelist
    ldr	r4, =TargetSelect - Duelist + TargetSelect_phase_substep
    add	r0, r0, r4
    ldr	r1, =~TargetSelect_phase_substep_MASK
    ldrh	r2, [r0, #0]
    and	r1, r2
    movs	r3, #160
    lsl	r3, r3, #4
    b	.L_skip_21
    .ltorg
.L_skip_14:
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
    strh	r0, [r2, #0]
.L_case_2:
    cmp	r7, #0
    beq	.L_skip_22
    ldr	r3, =BattleState
    ldrh	r2, [r3, #2]
    movs	r1, #255
    lsl	r1, r1, #5
    add	r0, r1, #0
    and	r0, r2
    cmp	r0, r1
    beq	.L_skip_23
    ldr	r0, [r3, #0]
    lsl	r0, r0, #11
    lsr	r0, r0, #24
    lsl	r1, r2, #19
    lsr	r1, r1, #24
    bl	CanAttackMonster
    cmp	r0, #0
    beq	.L_skip_23
    ldr	r0, =Duelist
    ldr	r1, =TargetSelect - Duelist + TargetSelect_phase_substep
    add	r0, r0, r1
    ldr	r1, =~TargetSelect_phase_substep_MASK
    ldrh	r2, [r0, #0]
    and	r1, r2
    movs	r3, #192
    lsl	r3, r3, #1
    b	.L_skip_21
    .ltorg
.L_skip_23:
    movs	r2, #ACTION_FORBID_ATTACK
    cmp	r7, #0
    beq	.L_skip_24
    ldr	r2, =ACTION_PLAYER_1 | ACTION_FORBID_ATTACK
.L_skip_24:
    ldr	r0, =BattleState
    ldr	r1, [r0, #0]
    lsl	r1, r1, #11
    lsr	r1, r1, #24
    add	r0, r2, #0
    bl	QueueActionParam
    ldr	r2, =Duelist
    ldr	r4, =TargetSelect - Duelist + TargetSelect_link_lost
    add	r3, r2, r4
    ldr	r0, [r3, #0]
    ldr	r1, =~TargetSelect_phase_step_MASK
    and	r0, r1
    movs	r1, #128
    lsl	r1, r1, #8
    orr	r0, r1
    str	r0, [r3, #0]
    ldr	r0, =TargetSelect - Duelist + TargetSelect_phase_substep
    add	r2, r2, r0
    ldr	r0, =~TargetSelect_phase_substep_MASK
    ldrh	r1, [r2, #0]
    and	r0, r1
    b	.L_skip_25
    .ltorg
.L_skip_22:
.ifdef REGION_JP
    ldr	r0, =str_its_the_damage_step + 0x18
.else
    ldr	r0, =str_select_opponents_monster_to_attack
.endif
    bl	AskQuestion
    ldr	r2, =Duelist
    ldr	r3, =TargetSelect - Duelist + TargetSelect_phase_substep
    add	r2, r2, r3
    ldrh	r3, [r2, #0]
    lsl	r1, r3, #17
    lsr	r1, r1, #24
    add	r1, #1
    movs	r0, #255
    and	r1, r0
    lsl	r1, r1, #7
    ldr	r0, =~TargetSelect_phase_substep_MASK
    and	r0, r3
    b	.L_skip_26
    .ltorg
.L_case_3:
    movs	r0, #240
    lsl	r0, r0, #16
    bl	PickFieldLocation
    cmp	r0, #0
    beq	.L_skip_27
    ldr	r4, =Duelist
    mov	r8, r4
    ldr	r0, =TargetSelect - Duelist + TargetSelect_picked_location
    add	r0, r8
    ldrb	r5, [r0, #0]
    ldr	r6, =BattleState
    ldr	r0, [r6, #0]
    lsl	r0, r0, #11
    lsr	r0, r0, #24
    add	r1, r5, #0
    bl	CanAttackMonster
    cmp	r0, #0
    beq	.L_skip_28
    movs	r0, #1
    bl	PlaySfx
    movs	r4, #255
    lsl	r1, r5, #5
    ldr	r0, =~BattleState_target_MASK
    ldrh	r2, [r6, #2]
    and	r0, r2
    orr	r0, r1
    strh	r0, [r6, #2]
    ldr	r3, =TargetSelect - Duelist + TargetSelect_phase_substep
    add	r3, r8
    ldrh	r2, [r3, #0]
    lsl	r0, r2, #17
    lsr	r0, r0, #24
    add	r0, #1
    and	r0, r4
    lsl	r0, r0, #7
    ldr	r1, =~TargetSelect_phase_substep_MASK
    and	r1, r2
    orr	r1, r0
    strh	r1, [r3, #0]
.L_skip_19:
    movs	r0, #0
    b	.L_return
    .ltorg
.L_skip_28:
    movs	r0, #3
    bl	PlaySfx
.L_skip_27:
    ldr	r1, =SysState
    movs	r3, #164
    lsl	r3, r3, #1
    add	r1, r1, r3
    movs	r0, #2
    ldrh	r1, [r1, #0]
    and	r0, r1
    cmp	r0, #0
    beq	.L_skip_19
    ldr	r1, =BattleState
    movs	r0, #4
    ldrb	r4, [r1, #0]
    and	r0, r4
    cmp	r0, #0
    beq	.L_skip_30
    movs	r0, #2
    bl	PlaySfx
    ldr	r2, =Duelist
    ldr	r0, =TargetSelect - Duelist + TargetSelect_phase_substep
    add	r3, r2, r0
    ldr	r0, =~TargetSelect_phase_substep_MASK
    ldrh	r1, [r3, #0]
    and	r0, r1
    movs	r4, #192
    lsl	r4, r4, #1
    add	r1, r4, #0
    orr	r0, r1
    strh	r0, [r3, #0]
    ldr	r0, =TargetSelect - Duelist + TargetSelect_link_lost
    add	r2, r2, r0
    ldr	r0, [r2, #0]
    ldr	r1, =~TargetSelect_phase_step_MASK
    and	r0, r1
    movs	r1, #192
    lsl	r1, r1, #10
    b	.L_skip_31
    .ltorg
.L_skip_30:
    movs	r0, #3
    cmp	r7, #0
    beq	.L_skip_32
    ldr	r0, =ACTION_PLAYER_1 | ACTION_REFRESH_CARD_STATS
.L_skip_32:
    ldr	r1, [r1, #0]
    lsl	r1, r1, #11
    lsr	r1, r1, #24
    bl	QueueActionParam
    movs	r0, #2
    bl	PlaySfx
    ldr	r2, =Duelist
    ldr	r3, =TargetSelect - Duelist + TargetSelect_phase_substep
    add	r1, r2, r3
    ldr	r0, =~TargetSelect_phase_substep_MASK
    ldrh	r4, [r1, #0]
    and	r0, r4
    strh	r0, [r1, #0]
    ldr	r0, =TargetSelect - Duelist + TargetSelect_link_lost
    add	r2, r2, r0
    ldr	r0, [r2, #0]
    ldr	r1, =~TargetSelect_phase_step_MASK
    and	r0, r1
    movs	r1, #128
    lsl	r1, r1, #8
.L_skip_31:
    orr	r0, r1
    str	r0, [r2, #0]
    b	.L_skip_19
    .ltorg
.L_case_4:
    movs	r0, #1
    ldrb	r1, [r6, #0]
    and	r0, r1
    cmp	r0, #0
    bne	.L_skip_33
    movs	r0, #1
    cmp	r7, #0
    beq	.L_skip_34
    ldr	r0, =ACTION_PLAYER_1 | ACTION_REFRESH_SELECTED_CARD
.L_skip_34:
    ldrh	r2, [r6, #2]
    lsl	r1, r2, #19
    lsr	r1, r1, #24
    movs	r2, #1
    bl	QueueActionParams
    cmp	r7, #0
    beq	.L_skip_33
    ldr	r3, =Duelist
    ldrh	r4, [r6, #2]
    lsl	r2, r4, #19
    lsr	r1, r2, #24
    movs	r0, #127
    and	r0, r1
    lsl	r1, r0, #2
    add	r1, r1, r0
    lsl	r1, r1, #4
    lsr	r2, r2, #24
    movs	r0, #128
    and	r0, r2
    lsl	r0, r0, #16
    lsr	r0, r0, #23
    ldr	r2, =DUELIST_SIZE
    mul	r0, r2
    add	r1, r1, r0
    add	r1, r1, r3
    add	r1, #51
    ldrb	r1, [r1, #0]
    lsl	r0, r1, #27
    cmp	r0, #0
    bge	.L_skip_33
    ldr	r0, =SysState
    movs	r1, #130
    lsl	r1, r1, #2
    add	r0, r0, r1
    ldrh	r0, [r0, #0]
    lsl	r4, r0, #22
    lsr	r4, r4, #26
    ldr	r0, [r6, #0]
    lsl	r0, r0, #11
    lsr	r0, r0, #24
    bl	GetCardName
    add	r5, r0, #0
    ldrh	r6, [r6, #2]
    lsl	r0, r6, #19
    lsr	r0, r0, #24
    bl	GetCardName
    add	r3, r0, #0
    add	r0, r4, #0
    movs	r1, #10
    add	r2, r5, #0
    bl	SayDuelQuote
.L_skip_33:
    ldr	r2, =Duelist
    ldr	r3, =TargetSelect - Duelist + TargetSelect_phase_substep
    add	r2, r2, r3
    ldrh	r3, [r2, #0]
    lsl	r1, r3, #17
    lsr	r1, r1, #24
    add	r1, #1
    movs	r0, #255
    and	r1, r0
    lsl	r1, r1, #7
    ldr	r0, =~TargetSelect_phase_substep_MASK
    and	r0, r3
    b	.L_skip_26
    .ltorg
.L_case_5:
    movs	r0, #96
    cmp	r7, #0
    beq	.L_skip_35
    ldr	r0, =ACTION_PLAYER_1 | ACTION_ATTACK_MONSTER
.L_skip_35:
    ldr	r1, [r6, #0]
    lsl	r1, r1, #11
    lsr	r1, r1, #24
    ldrh	r6, [r6, #2]
    lsl	r2, r6, #19
    lsr	r2, r2, #24
    bl	QueueActionParams
    b	.L_case_6
    .ltorg
.L_case_7:
    cmp	r7, #0
    beq	.L_skip_36
    ldr	r0, =PromptState
    ldr	r1, =PromptState_answer
    add	r0, r0, r1
    movs	r1, #1
    strh	r1, [r0, #0]
    b	.L_skip_37
    .ltorg
.L_skip_36:
    ldr	r1, =DuelProgress
    movs	r2, #1
    add	r0, r2, #0
    ldrb	r1, [r1, #0]
    and	r0, r1
    cmp	r0, #0
    beq	.L_skip_38
    ldr	r0, =SysState
    ldr	r3, =SysState_duel
    add	r0, r0, r3
    ldrh	r0, [r0, #0]
    cmp	r0, #80
    bne	.L_skip_38
    ldr	r0, =PromptState
    ldr	r1, =PromptState_answer
    add	r0, r0, r1
    strh	r2, [r0, #0]
.L_skip_37:
    ldr	r2, =TargetSelect - Duelist + TargetSelect_phase_substep
    add	r3, r4, r2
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
    b	.L_skip_19
    .ltorg
.L_skip_38:
.ifdef REGION_JP
    ldr	r0, =str_this_monster_can_attack_opponents_lp_directly
.else
    ldr	r0, =str_this_monster_can_attack_opponents_lp_directly
.endif
    bl	AskYesOrNoQuestion
    ldr	r2, =Duelist
    ldr	r3, =TargetSelect - Duelist + TargetSelect_phase_substep
    add	r2, r2, r3
    ldrh	r3, [r2, #0]
    lsl	r1, r3, #17
    lsr	r1, r1, #24
    add	r1, #1
    movs	r0, #255
    and	r1, r0
    lsl	r1, r1, #7
    ldr	r0, =~TargetSelect_phase_substep_MASK
    and	r0, r3
    b	.L_skip_26
    .ltorg
.L_case_8:
    ldr	r0, =PromptState
    ldr	r1, =PromptState_answer
    add	r0, r0, r1
    ldrh	r0, [r0, #0]
    cmp	r0, #0
    beq	.L_skip_39
    movs	r0, #1
    ldrb	r2, [r6, #0]
    orr	r0, r2
    strb	r0, [r6, #0]
    movs	r0, #97
    cmp	r7, #0
    beq	.L_skip_40
    ldr	r0, =ACTION_PLAYER_1 | ACTION_ATTACK_DIRECTLY
.L_skip_40:
    ldr	r1, [r6, #0]
    lsl	r1, r1, #11
    lsr	r1, r1, #24
    b	.L_loop_3
    .ltorg
.L_skip_39:
    ldr	r3, =TargetSelect - Duelist + TargetSelect_phase_substep
    add	r0, r4, r3
    ldr	r1, =~TargetSelect_phase_substep_MASK
    ldrh	r4, [r0, #0]
    and	r1, r4
    movs	r3, #128
    lsl	r3, r3, #1
.L_skip_21:
    add	r2, r3, #0
.L_skip_11:
    orr	r1, r2
    strh	r1, [r0, #0]
    b	.L_skip_19
    .ltorg
.L_case_9:
    movs	r0, #1
    sub	r0, r0, r7
    movs	r1, #24
    movs	r2, #0
    movs	r3, #0
    bl	SetTargetSelectRequest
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
    b	.L_skip_26
    .ltorg
.L_case_10:
    ldr	r1, =TargetSelect - Duelist + TargetSelect_answers
    add	r0, r4, r1
    ldrb	r0, [r0, #0]
    lsl	r1, r0, #5
    ldr	r0, =~BattleState_target_MASK
    ldrh	r2, [r6, #2]
    and	r0, r2
    orr	r0, r1
    strh	r0, [r6, #2]
    ldr	r3, =TargetSelect - Duelist + TargetSelect_phase_substep
    add	r2, r4, r3
    ldr	r0, =~TargetSelect_phase_substep_MASK
    ldrh	r4, [r2, #0]
    and	r0, r4
    movs	r3, #192
    lsl	r3, r3, #1
    add	r1, r3, #0
.L_skip_26:
    orr	r0, r1
.L_skip_25:
    strh	r0, [r2, #0]
    b	.L_skip_19
    .ltorg
.L_case_6:
    movs	r0, #1
.L_return:
    pop	{r3, r4, r5}
    mov	r8, r3
    mov	r9, r4
    mov	sl, r5
    pop	{r4, r5, r6, r7}
    pop	{r1}
    bx	r1
