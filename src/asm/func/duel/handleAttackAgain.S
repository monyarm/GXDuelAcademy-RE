.file "handleAttackAgain.S"
.thumb
HandleAttackAgain:
    push	{r4, r5, r6, r7, lr}
    mov	r7, sl
    mov	r6, r9
    mov	r5, r8
    push	{r5, r6, r7}
    sub	sp, #8
    mov	r9, r0
    ldr	r1, =Duelist
    ldr	r0, =TargetSelect - Duelist + TargetSelect_phase_substep
    add	r0, r0, r1
    mov	r8, r0
    ldrh	r2, [r0, #0]
    lsl	r0, r2, #17
    lsr	r0, r0, #24
    cmp	r0, #1
    bne	.L_skip
    b	.L_skip_2
.L_skip:
    cmp	r0, #1
    bgt	.L_skip_3
    cmp	r0, #0
    beq	.L_skip_4
    b	.L_skip_5
    .ltorg
.L_skip_3:
    cmp	r0, #3
    bne	.L_skip_6
    b	.L_skip_7
.L_skip_6:
    cmp	r0, #4
    bne	.L_skip_8
    b	.L_skip_9
.L_skip_8:
    b	.L_skip_5
.L_skip_4:
    ldr	r3, =card_number_to_id
    ldr	r0, =BattleState
    ldr	r0, [r0, #0]
    lsl	r4, r0, #11
    lsr	r1, r4, #24
    movs	r6, #127
    add	r0, r6, #0
    and	r0, r1
    lsl	r1, r0, #2
    add	r1, r1, r0
    lsl	r1, r1, #4
    lsr	r2, r4, #24
    movs	r5, #128
    add	r0, r5, #0
    and	r0, r2
    lsl	r0, r0, #16
    lsr	r0, r0, #23
    ldr	r7, =DUELIST_SIZE
    mul	r0, r7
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
    beq	.L_skip_10
    ldr	r0, =CARD_ELEMENT_DRAGON
    cmp	r1, r0
    beq	.L_skip_11
    b	.L_skip_12
    .ltorg
.L_skip_10:
    lsr	r1, r4, #24
    add	r0, r6, #0
    and	r0, r1
    lsl	r1, r0, #2
    add	r1, r1, r0
    lsl	r1, r1, #4
    lsr	r2, r4, #24
    add	r0, r5, #0
    and	r0, r2
    lsl	r0, r0, #16
    lsr	r0, r0, #23
    mul	r0, r7
    add	r1, r1, r0
    ldr	r2, =Duelist
    add	r1, r1, r2
    ldr	r1, [r1, #48]
    lsl	r1, r1, #12
    lsr	r1, r1, #24
    movs	r0, #1
    mov	r3, r9
    and	r0, r3
    lsl	r0, r0, #7
    and	r0, r5
    cmp	r1, r0
    beq	.L_skip_13
    b	.L_skip_12
.L_skip_13:
    lsr	r1, r4, #24
    add	r0, r6, #0
    and	r0, r1
    lsl	r1, r0, #2
    add	r1, r1, r0
    lsl	r1, r1, #4
    lsr	r2, r4, #24
    add	r0, r5, #0
    and	r0, r2
    lsl	r0, r0, #16
    lsr	r0, r0, #23
    mul	r0, r7
    add	r1, r1, r0
    ldr	r0, =Duelist
    add	r1, r1, r0
    add	r1, #51
    ldrb	r1, [r1, #0]
    lsl	r0, r1, #26
    cmp	r0, #0
    bge	.L_skip_14
    b	.L_skip_12
.L_skip_14:
    add	r1, r2, #0
    add	r0, r6, #0
    and	r0, r1
    lsl	r1, r0, #2
    add	r1, r1, r0
    lsl	r1, r1, #4
    add	r0, r5, #0
    and	r0, r2
    lsl	r0, r0, #16
    lsr	r0, r0, #23
    mul	r0, r7
    add	r1, r1, r0
    ldr	r2, =Duelist
    add	r1, r1, r2
    add	r1, #51
    ldrb	r1, [r1, #0]
    lsl	r0, r1, #27
    cmp	r0, #0
    blt	.L_skip_15
    b	.L_skip_12
.L_skip_15:
    lsr	r0, r4, #24
    movs	r1, #19
    bl	TestCardFlagAt
    lsl	r0, r0, #16
    cmp	r0, #0
    bne	.L_skip_16
    b	.L_skip_12
.L_skip_16:
    ldr	r0, =~TargetSelect_phase_substep_MASK
    mov	r3, r8
    ldrh	r3, [r3, #0]
    and	r0, r3
    movs	r6, #192
    lsl	r6, r6, #1
    add	r1, r6, #0
    orr	r0, r1
    mov	r1, r8
    b	.L_skip_17
    .ltorg
.L_skip_11:
    lsr	r1, r4, #24
    add	r0, r6, #0
    and	r0, r1
    lsl	r1, r0, #2
    add	r1, r1, r0
    lsl	r1, r1, #4
    lsr	r2, r4, #24
    add	r0, r5, #0
    and	r0, r2
    lsl	r0, r0, #16
    lsr	r0, r0, #23
    mul	r0, r7
    add	r1, r1, r0
    ldr	r2, =Duelist
    add	r1, r1, r2
    ldr	r1, [r1, #48]
    lsl	r1, r1, #12
    lsr	r1, r1, #24
    movs	r0, #1
    mov	r3, r9
    and	r0, r3
    lsl	r0, r0, #7
    and	r0, r5
    cmp	r1, r0
    bne	.L_skip_12
    lsr	r1, r4, #24
    add	r0, r6, #0
    and	r0, r1
    lsl	r1, r0, #2
    add	r1, r1, r0
    lsl	r1, r1, #4
    lsr	r2, r4, #24
    add	r0, r5, #0
    and	r0, r2
    lsl	r0, r0, #16
    lsr	r0, r0, #23
    mul	r0, r7
    add	r1, r1, r0
    ldr	r0, =Duelist
    add	r1, r1, r0
    add	r1, #51
    ldrb	r1, [r1, #0]
    lsl	r0, r1, #26
    cmp	r0, #0
    blt	.L_skip_12
    add	r1, r2, #0
    add	r0, r6, #0
    and	r0, r1
    lsl	r1, r0, #2
    add	r1, r1, r0
    lsl	r1, r1, #4
    add	r0, r5, #0
    and	r0, r2
    lsl	r0, r0, #16
    lsr	r0, r0, #23
    mul	r0, r7
    add	r1, r1, r0
    ldr	r2, =Duelist
    add	r1, r1, r2
    add	r1, #51
    ldrb	r1, [r1, #0]
    lsl	r0, r1, #27
    cmp	r0, #0
    bge	.L_skip_12
    lsr	r0, r4, #24
    movs	r1, #19
    bl	TestCardFlagAt
    lsl	r0, r0, #16
    cmp	r0, #0
    beq	.L_skip_12
    movs	r4, #0
    movs	r5, #0
.L_loop_2:
    movs	r6, #0
    add	r3, r5, #1
    mov	r8, r3
    cmp	r4, #0
    bne	.L_skip_18
    ldr	r7, =Duelist
    movs	r0, #11
    mul	r5, r0
.L_loop:
    add	r0, r6, r5
    ldr	r2, =TargetSelect - Duelist
    add	r1, r7, r2
    add	r0, r0, r1
    ldrb	r3, [r0, #0]
    cmp	r3, #255
    beq	.L_skip_19
    movs	r1, #127
    and	r1, r3
    lsl	r0, r1, #2
    add	r0, r0, r1
    lsl	r0, r0, #4
    lsr	r2, r3, #7
    ldr	r1, =DUELIST_SIZE
    mul	r1, r2
    add	r0, r0, r1
    add	r0, r0, r7
    add	r0, #51
    ldrb	r0, [r0, #0]
    lsl	r0, r0, #27
    cmp	r0, #0
    bge	.L_skip_19
    add	r0, r3, #0
    movs	r1, #6
    bl	CardHasAttribute
    lsl	r0, r0, #16
    cmp	r0, #0
    beq	.L_skip_19
    add	r4, #1
.L_skip_19:
    add	r6, #1
    cmp	r6, #4
    bgt	.L_skip_18
    cmp	r4, #0
    beq	.L_loop
.L_skip_18:
    mov	r5, r8
    cmp	r5, #1
    bgt	.L_skip_20
    cmp	r4, #0
    beq	.L_loop_2
.L_skip_20:
    cmp	r4, #0
    ble	.L_skip_12
    ldr	r3, =Duelist
    ldr	r6, =TargetSelect - Duelist + TargetSelect_phase_substep
    add	r0, r3, r6
    ldr	r1, =~TargetSelect_phase_substep_MASK
    ldrh	r2, [r0, #0]
    and	r1, r2
    movs	r3, #192
    lsl	r3, r3, #1
    add	r2, r3, #0
    orr	r1, r2
    strh	r1, [r0, #0]
    b	.L_skip_21
    .ltorg
.L_skip_12:
    ldr	r2, =Duelist
    ldr	r6, =TargetSelect - Duelist + TargetSelect_phase_substep
    add	r2, r2, r6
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
    b	.L_skip_21
    .ltorg
.L_skip_2:
    movs	r5, #0
    movs	r0, #11
    mov	r1, r9
    mul	r1, r0
    mov	sl, r1
.L_loop_4:
    movs	r6, #0
    add	r2, r5, #1
    mov	r8, r2
    mov	r3, sl
    add	r0, r5, r3
    ldr	r1, =TargetSelect
    add	r7, r0, r1
.L_loop_3:
    ldrb	r4, [r7, #0]
    cmp	r4, #255
    beq	.L_skip_22
    add	r0, r5, #0
    add	r1, r6, #0
    movs	r2, #10
    bl	TestCardFlag
    lsl	r0, r0, #16
    cmp	r0, #0
    beq	.L_skip_22
    add	r0, r4, #0
    bl	CanMonsterAttack
    cmp	r0, #0
    bne	.L_skip_22
    movs	r0, #ACTION_FORBID_ATTACK
    mov	r2, r9
    cmp	r2, #0
    beq	.L_skip_23
    ldr	r0, =ACTION_PLAYER_1 | ACTION_FORBID_ATTACK
.L_skip_23:
    add	r1, r4, #0
    bl	QueueActionParam
.L_skip_22:
    add	r6, #1
    cmp	r6, #4
    ble	.L_loop_3
    mov	r5, r8
    cmp	r5, #1
    ble	.L_loop_4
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
    orr	r0, r1
    strh	r0, [r2, #0]
    b	.L_skip_21
    .ltorg
.L_skip_7:
    mov	r6, r9
    cmp	r6, #0
    beq	.L_skip_24
    ldr	r0, =PromptState
    ldr	r1, =PromptState_answer
    add	r0, r0, r1
    movs	r1, #1
    strh	r1, [r0, #0]
    b	.L_skip_25
    .ltorg
.L_skip_24:
    ldr	r0, =str_this_card_destroyed_your_opponents_mons
    bl	AskYesOrNoQuestion
.L_skip_25:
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
    orr	r0, r1
    strh	r0, [r2, #0]
    b	.L_skip_21
    .ltorg
.L_skip_9:
    ldr	r0, =PromptState
    ldr	r6, =PromptState_answer
    add	r0, r0, r6
    ldrh	r0, [r0, #0]
    cmp	r0, #0
    bne	.L_skip_26
    b	.L_skip_27
.L_skip_26:
    ldr	r4, =BattleState
    ldr	r1, [r4, #0]
    lsl	r1, r1, #11
    lsr	r1, r1, #24
    mov	r0, r9
    bl	QueueShowSummonFromHand
    movs	r0, #59
    mov	r1, r9
    cmp	r1, #0
    beq	.L_skip_28
    ldr	r0, =ACTION_PLAYER_1 | ACTION_SET_CARD_FLAG
.L_skip_28:
    ldr	r1, [r4, #0]
    lsl	r1, r1, #11
    lsr	r1, r1, #24
    movs	r2, #10
    bl	QueueActionParams
    movs	r0, #60
    mov	r2, r9
    cmp	r2, #0
    beq	.L_skip_29
    ldr	r0, =ACTION_PLAYER_1 | ACTION_CLEAR_CARD_FLAG
.L_skip_29:
    ldr	r1, [r4, #0]
    lsl	r1, r1, #11
    lsr	r1, r1, #24
    movs	r2, #12
    bl	QueueActionParams
    movs	r0, #60
    mov	r3, r9
    cmp	r3, #0
    beq	.L_skip_30
    ldr	r0, =ACTION_PLAYER_1 | ACTION_CLEAR_CARD_FLAG
.L_skip_30:
    ldr	r1, [r4, #0]
    lsl	r1, r1, #11
    lsr	r1, r1, #24
    movs	r2, #19
    bl	QueueActionParams
    movs	r0, #9
    neg	r0, r0
    ldrb	r6, [r4, #0]
    and	r0, r6
    strb	r0, [r4, #0]
    movs	r1, #255
    lsl	r1, r1, #5
    add	r0, r1, #0
    ldrh	r2, [r4, #2]
    orr	r0, r2
    strh	r0, [r4, #2]
    movs	r5, #0
    add	r3, r4, #0
    add	r3, #92
    movs	r0, #1
    mov	r6, r9
    sub	r0, r0, r6
    movs	r1, #11
    mul	r1, r0
    ldr	r2, =Duelist
    ldr	r6, =TargetSelect - Duelist
    add	r0, r2, r6
    add	r2, r1, r0
.L_loop_5:
    add	r1, r5, r3
    ldrb	r0, [r2, #0]
    strb	r0, [r1, #0]
    add	r2, #1
    add	r5, #1
    cmp	r5, #4
    ble	.L_loop_5
    ldr	r0, =Duelist
    ldr	r1, =TargetSelect - Duelist + TargetSelect_link_lost
    add	r2, r0, r1
    ldr	r0, [r2, #0]
    ldr	r1, =~TargetSelect_phase_step_MASK
    and	r0, r1
    movs	r1, #128
    lsl	r1, r1, #9
    orr	r0, r1
    str	r0, [r2, #0]
    ldr	r2, =Duelist
    ldr	r3, =TargetSelect - Duelist + TargetSelect_phase_substep
    add	r1, r2, r3
    ldr	r0, =~TargetSelect_phase_substep_MASK
    ldrh	r6, [r1, #0]
    and	r0, r6
    strh	r0, [r1, #0]
    movs	r0, #4
    ldrb	r1, [r4, #0]
    orr	r0, r1
    strb	r0, [r4, #0]
    mov	r2, r9
    cmp	r2, #0
    beq	.L_skip_21
    bl	SaveDuelistsForAi
    mov	r0, sp
    ldrb	r1, [r0, #0]
    bl	FindBestAttack
    bl	RestoreDuelistsForAi
    mov	r0, sp
    ldrb	r1, [r0, #1]
    lsl	r1, r1, #5
    ldr	r0, =~BattleState_target_MASK
    ldrh	r3, [r4, #2]
    and	r0, r3
    orr	r0, r1
    strh	r0, [r4, #2]
    mov	r0, sp
    ldrb	r1, [r0, #2]
    lsl	r1, r1, #31
    lsr	r1, r1, #31
    movs	r0, #2
    neg	r0, r0
    ldrb	r6, [r4, #0]
    and	r0, r6
    orr	r0, r1
    strb	r0, [r4, #0]
    b	.L_skip_21
    .ltorg
.L_skip_27:
    movs	r0, #60
    mov	r1, r9
    cmp	r1, #0
    beq	.L_skip_31
    ldr	r0, =ACTION_PLAYER_1 | ACTION_CLEAR_CARD_FLAG
.L_skip_31:
    ldr	r4, =BattleState
    ldr	r1, [r4, #0]
    lsl	r1, r1, #11
    lsr	r1, r1, #24
    movs	r2, #10
    bl	QueueActionParams
    movs	r0, #59
    mov	r2, r9
    cmp	r2, #0
    beq	.L_skip_32
    ldr	r0, =ACTION_PLAYER_1 | ACTION_SET_CARD_FLAG
.L_skip_32:
    ldr	r1, [r4, #0]
    lsl	r1, r1, #11
    lsr	r1, r1, #24
    movs	r2, #12
    bl	QueueActionParams
    ldr	r0, =~TargetSelect_phase_substep_MASK
    mov	r3, r8
    ldrh	r3, [r3, #0]
    and	r0, r3
    movs	r1, #128
    orr	r0, r1
    mov	r6, r8
    strh	r0, [r6, #0]
    b	.L_skip_21
    .ltorg
.L_skip_5:
    ldr	r0, =Duelist
    ldr	r1, =TargetSelect - Duelist + TargetSelect_link_lost
    add	r2, r0, r1
    ldr	r0, [r2, #0]
    ldr	r1, =~TargetSelect_phase_step_MASK
    and	r0, r1
    movs	r1, #128
    lsl	r1, r1, #8
    orr	r0, r1
    str	r0, [r2, #0]
    ldr	r2, =Duelist
    ldr	r3, =TargetSelect - Duelist + TargetSelect_phase_substep
    add	r1, r2, r3
    ldr	r0, =~TargetSelect_phase_substep_MASK
    ldrh	r6, [r1, #0]
    and	r0, r6
.L_skip_17:
    strh	r0, [r1, #0]
.L_skip_21:
    movs	r0, #0
    add	sp, #8
    pop	{r3, r4, r5}
    mov	r8, r3
    mov	r9, r4
    mov	sl, r5
    pop	{r4, r5, r6, r7}
    pop	{r1}
    bx	r1
    .ltorg
