.file "runAiSpellActivation.S"
.thumb
RunAiSpellActivation:
    push	{r4, r5, r6, r7, lr}
    mov	r7, sl
    mov	r6, r9
    mov	r5, r8
    push	{r5, r6, r7}
    lsl	r0, r0, #16
    lsr	r0, r0, #16
    movs	r7, #59
    cmp	r0, #0
    beq	.L_skip
    movs	r7, #56
.L_skip:
    ldr	r1, =ai_group_spell_priority_a
    mov	r8, r1
    cmp	r0, #0
    beq	.L_skip_2
    ldr	r2, =ai_group_spell_priority_b
    mov	r8, r2
.L_skip_2:
    ldr	r0, =AiState
    ldrb	r1, [r0, #3]
    add	r2, r0, #0
    cmp	r1, #13
    bls	.L_skip_3
    b	.L_case_3
.L_skip_3:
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
    .word .L_case_5
    .word .L_case_6
    .word .L_case_7
.L_case:
    movs	r6, #0
    cmp	r6, r7
    bge	.L_skip_4
    mov	r5, r8
.L_loop:
    ldrh	r1, [r5, #0]
    movs	r0, #1
    bl	FindHandCardForAi
    lsl	r0, r0, #16
    lsr	r4, r0, #16
    cmp	r4, #255
    beq	.L_skip_5
    movs	r0, #1
    add	r1, r4, #0
    bl	AiWantsToActivate
    lsl	r0, r0, #16
    cmp	r0, #0
    beq	.L_skip_5
    movs	r0, #1
    add	r1, r4, #0
    movs	r2, #0
    bl	CanPayLifePoints
    cmp	r0, #0
    beq	.L_skip_5
    b	.L_skip_6
.L_skip_5:
    add	r5, #2
    add	r6, #1
    cmp	r6, r7
    blt	.L_loop
.L_skip_4:
    ldr	r1, =AiState
    ldrb	r0, [r1, #3]
    add	r0, #1
    strb	r0, [r1, #3]
.L_case_2:
    movs	r6, #0
    cmp	r6, r7
    bge	.L_skip_7
    ldr	r0, =card_number_to_id
    mov	sl, r0
    ldr	r1, =Duelist
    mov	r9, r1
.L_loop_3:
    lsl	r0, r6, #1
    add	r0, r8
    ldrh	r1, [r0, #0]
    movs	r0, #1
    bl	FindAiActivatableFieldCard
    lsl	r0, r0, #16
    lsr	r4, r0, #16
    cmp	r4, #255
    beq	.L_skip_8
    movs	r3, #1
    movs	r0, #127
    and	r0, r4
    lsl	r1, r0, #2
    add	r1, r1, r0
    lsl	r1, r1, #4
    movs	r0, #128
    and	r0, r4
    asr	r0, r0, #7
    ldr	r2, =DUELIST_SIZE
    mul	r0, r2
    add	r1, r1, r0
    add	r1, r9
    ldrh	r1, [r1, #36]
    lsl	r0, r1, #17
    lsr	r0, r0, #16
    add	r0, sl
    ldr	r1, =CARD_MYSTICAL_SPACE_TYPHOON
    ldr	r5, =Duelist
    ldrh	r0, [r0, #0]
    cmp	r0, r1
    bne	.L_skip_9
    movs	r3, #0
    movs	r1, #5
    ldr	r0, =TargetSelect - Duelist
    add	r2, r5, r0
.L_loop_2:
    add	r0, r1, r2
    ldrb	r0, [r0, #0]
    cmp	r0, #255
    beq	.L_skip_10
    movs	r3, #1
.L_skip_10:
    add	r1, #1
    cmp	r3, #0
    bne	.L_skip_11
    cmp	r1, #9
    ble	.L_loop_2
.L_skip_9:
    cmp	r3, #0
    beq	.L_skip_8
.L_skip_11:
    movs	r0, #127
    and	r0, r4
    lsl	r1, r0, #2
    add	r1, r1, r0
    lsl	r1, r1, #4
    movs	r0, #128
    and	r0, r4
    asr	r0, r0, #7
    ldr	r2, =DUELIST_SIZE
    mul	r0, r2
    add	r1, r1, r0
    add	r1, r1, r5
    add	r1, #51
    ldrb	r1, [r1, #0]
    lsl	r0, r1, #27
    cmp	r0, #0
    blt	.L_skip_12
    add	r1, r4, #0
    ldr	r0, =ACTION_PLAYER_1 | ACTION_UNK_58
    bl	QueueActionParam
.L_skip_12:
    movs	r0, #255
    and	r0, r4
    ldr	r1, =0x80400000
    orr	r0, r1
    movs	r1, #0
    bl	TriggerCardEffectEventAtLocation
.L_case_7:
    movs	r0, #1
    b	.L_return
    .ltorg
.L_skip_8:
    add	r6, #1
    cmp	r6, r7
    blt	.L_loop_3
.L_skip_7:
    ldr	r1, =AiState
    ldrb	r0, [r1, #3]
    add	r0, #1
    strb	r0, [r1, #3]
    b	.L_skip_13
    .ltorg
.L_case_4:
    ldr	r0, =SysState
    movs	r1, #130
    lsl	r1, r1, #2
    add	r0, r0, r1
    ldrh	r0, [r0, #0]
    lsl	r4, r0, #22
    lsr	r4, r4, #26
    ldr	r5, =AiWork
    ldr	r2, =AiWork_activation_location
    add	r6, r5, r2
    ldrh	r0, [r6, #0]
    bl	GetCardName
    add	r2, r0, #0
    add	r0, r4, #0
    movs	r1, #5
    movs	r3, #0
    bl	ShowEffectActivationDialogue
    movs	r0, #1
    bl	FindEmptySpellTrapZone
    movs	r1, #132
    lsl	r1, r1, #1
    add	r5, r5, r1
    movs	r1, #31
    and	r0, r1
    lsl	r0, r0, #5
    ldr	r7, =0xFFFFFC1F
    add	r1, r7, #0
    ldrh	r2, [r5, #0]
    and	r1, r2
    orr	r1, r0
    strh	r1, [r5, #0]
    ldr	r3, =card_stats
    ldr	r4, =Duelist
    ldrh	r2, [r6, #0]
    movs	r0, #127
    and	r0, r2
    lsl	r1, r0, #2
    add	r1, r1, r0
    lsl	r1, r1, #4
    movs	r0, #128
    and	r0, r2
    lsl	r0, r0, #16
    lsr	r0, r0, #23
    ldr	r2, =DUELIST_SIZE
    mul	r0, r2
    add	r1, r1, r0
    add	r1, r1, r4
    ldrh	r1, [r1, #36]
    lsl	r2, r1, #17
    lsr	r0, r2, #15
    add	r0, r0, r3
    ldr	r0, [r0, #0]
    movs	r1, #248
    lsl	r1, r1, #17
    and	r0, r1
    lsr	r0, r0, #20
    cmp	r0, #22
    bne	.L_skip_14
    lsr	r0, r2, #15
    add	r0, r0, r3
    ldr	r0, [r0, #0]
    movs	r1, #224
    lsl	r1, r1, #12
    and	r0, r1
    lsr	r0, r0, #17
    cmp	r0, #2
    bne	.L_skip_14
    bl	CleanupCardActions
    ldr	r0, =TargetSelect - Duelist + TargetSelect_field + 0x15
    add	r1, r4, r0
    ldrb	r0, [r1, #0]
    cmp	r0, #255
    beq	.L_skip_15
    ldrh	r2, [r6, #0]
    movs	r1, #65
    bl	SendCardToGraveyard
.L_skip_15:
    bl	ProcessCardActions
    add	r0, r7, #0
    ldrh	r1, [r5, #0]
    and	r0, r1
    movs	r2, #160
    lsl	r2, r2, #1
    add	r1, r2, #0
    orr	r0, r1
    strh	r0, [r5, #0]
    ldrh	r0, [r6, #0]
    ldr	r1, =0x0000A808
    bl	ActionMoveCard
    b	.L_skip_16
    .ltorg
.L_skip_14:
    ldr	r1, =AiWork
    ldr	r2, =AiWork_activation_location
    add	r0, r1, r2
    ldrh	r0, [r0, #0]
    movs	r2, #132
    lsl	r2, r2, #1
    add	r1, r1, r2
    ldrh	r1, [r1, #0]
    lsl	r1, r1, #22
    lsr	r1, r1, #27
    lsl	r1, r1, #4
    ldr	r2, =0x00009408
    orr	r1, r2
    bl	ActionMoveCard
.L_skip_16:
    movs	r0, #1
    bl	PayForChainEnergy
    ldr	r1, =AiState
    ldrb	r0, [r1, #3]
    add	r0, #1
    strb	r0, [r1, #3]
    b	.L_skip_13
    .ltorg
.L_case_5:
    ldrb	r0, [r2, #3]
    add	r0, #1
    strb	r0, [r2, #3]
    b	.L_skip_13
.L_loop_4:
    movs	r0, #1
    add	r1, r3, #0
    bl	QueueHighlightCard
    b	.L_skip_17
.L_case_6:
    ldr	r0, =AiWork
    ldr	r1, =AiWork_activation_location
    add	r4, r0, r1
    ldrh	r0, [r4, #0]
    movs	r1, #29
    bl	TestCardFlagAt
    lsl	r0, r0, #16
    cmp	r0, #0
    beq	.L_skip_18
    movs	r0, #128
    ldrh	r4, [r4, #0]
    and	r0, r4
    cmp	r0, #0
    beq	.L_skip_18
    movs	r6, #0
    ldr	r7, =card_number_to_id
    ldr	r5, =Duelist
    ldr	r4, =CARD_ORD_4985
.L_loop_5:
    movs	r0, #1
    movs	r1, #5
    add	r2, r6, #0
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
    add	r1, r1, r5
    ldrh	r1, [r1, #36]
    lsl	r0, r1, #17
    lsr	r0, r0, #16
    add	r0, r0, r7
    ldrh	r0, [r0, #0]
    cmp	r0, r4
    beq	.L_loop_4
.L_skip_19:
    add	r6, #1
    cmp	r6, #4
    ble	.L_loop_5
.L_skip_17:
    movs	r1, #250
    lsl	r1, r1, #3
    movs	r0, #1
    bl	InflictDamage
.L_skip_18:
    ldr	r1, =AiWork
    ldr	r2, =AiWork_activation_location
    add	r1, r1, r2
    ldr	r0, =0x80200000
    ldrb	r1, [r1, #0]
    orr	r0, r1
    movs	r1, #0
    bl	TriggerCardEffectEventAtLocation
    ldr	r1, =AiState
    ldrb	r0, [r1, #3]
    add	r0, #1
    strb	r0, [r1, #3]
    b	.L_skip_13
    .ltorg
.L_skip_6:
    ldr	r0, =AiWork
    ldr	r1, =AiWork_activation_location
    add	r0, r0, r1
    strh	r4, [r0, #0]
    ldr	r1, =AiState
    movs	r0, #10
    strb	r0, [r1, #3]
    b	.L_skip_13
    .ltorg
.L_case_3:
    ldrb	r0, [r2, #2]
    add	r0, #1
    strb	r0, [r2, #2]
.L_skip_13:
    movs	r0, #0
.L_return:
    pop	{r3, r4, r5}
    mov	r8, r3
    mov	r9, r4
    mov	sl, r5
    pop	{r4, r5, r6, r7}
    pop	{r1}
    bx	r1
    .hword 0x0000   @ pad to 4-byte boundary
