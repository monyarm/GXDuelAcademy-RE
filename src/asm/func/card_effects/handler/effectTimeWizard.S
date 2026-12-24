.file "effectTimeWizard.S"
.thumb
EffectTimeWizard:
    push	{r4, r5, r6, r7, lr}
    mov	r7, r9
    mov	r6, r8
    push	{r6, r7}
    sub	sp, #256
    add	r6, r0, #0
    mov	r8, r1
    movs	r0, #8
    ldrb	r1, [r6, #2]
    and	r0, r1
    cmp	r0, #0
    beq	.L_skip
    b	.L_case_2
.L_skip:
    ldr	r0, =EffectContext
    ldr	r2, =EffectContext_handler_step
    add	r0, r0, r2
    ldrb	r0, [r0, #0]
    sub	r0, #50
    cmp	r0, #78
    bls	.L_skip_2
    b	.L_case_2
.L_skip_2:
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
    .word .L_case_2
    .word .L_case_2
    .word .L_case_2
    .word .L_case_2
    .word .L_case_2
    .word .L_case_2
    .word .L_case_2
    .word .L_case_2
    .word .L_case_2
    .word .L_case_2
    .word .L_case_2
    .word .L_case_2
    .word .L_case_2
    .word .L_case_2
    .word .L_case_2
    .word .L_case_2
    .word .L_case_2
    .word .L_case_2
    .word .L_case_2
    .word .L_case_2
    .word .L_case_2
    .word .L_case_2
    .word .L_case_2
    .word .L_case_2
    .word .L_case_2
    .word .L_case_2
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
    .word .L_case_6
    .word .L_case_7
    .word .L_case_8
    .word .L_case_2
    .word .L_case_2
    .word .L_case_2
    .word .L_case_2
    .word .L_case_2
    .word .L_case_2
    .word .L_case_2
    .word .L_case_2
    .word .L_case_2
    .word .L_case_2
    .word .L_case_2
    .word .L_case_2
    .word .L_case_2
    .word .L_case_2
    .word .L_case_2
    .word .L_case_2
    .word .L_case_2
    .word .L_case_2
    .word .L_case_2
    .word .L_case_2
    .word .L_case_2
    .word .L_case_2
    .word .L_case_2
    .word .L_case_2
    .word .L_case_2
    .word .L_case_2
    .word .L_case_9
    .word .L_case_10
.L_case_10:
    ldrh	r1, [r6, #0]
    lsl	r0, r1, #23
    lsr	r0, r0, #24
    bl	QueueUseOncePerTurnEffect
    ldrb	r6, [r6, #0]
    lsl	r0, r6, #31
    lsr	r0, r0, #31
    movs	r1, #21
    movs	r2, #0
    movs	r3, #0
    bl	SetTargetSelectRequest
    movs	r0, #127
    b	.L_skip_3
.L_case_9:
    ldr	r4, =Duelist
    ldr	r2, =TargetSelect - Duelist + TargetSelect_answers
    add	r0, r4, r2
    ldrh	r0, [r0, #0]
    cmp	r0, #0
    beq	.L_skip_4
    bl	CleanupCardActions
    movs	r5, #0
    movs	r7, #1
    ldr	r0, =TargetSelect - Duelist
    add	r4, r4, r0
.L_loop:
    ldrb	r1, [r6, #0]
    lsl	r2, r1, #31
    lsr	r0, r2, #31
    sub	r0, r7, r0
    movs	r1, #11
    mul	r0, r1
    add	r0, r5, r0
    add	r0, r0, r4
    ldrb	r3, [r0, #0]
    cmp	r3, #255
    beq	.L_skip_5
    lsr	r0, r2, #31
    add	r1, r7, #0
    and	r1, r0
    lsl	r1, r1, #15
    movs	r0, #65
    orr	r1, r0
    ldrh	r0, [r6, #0]
    lsl	r2, r0, #23
    lsr	r2, r2, #24
    add	r0, r3, #0
    bl	SendCardToGraveyard
.L_skip_5:
    add	r5, #1
    cmp	r5, #4
    ble	.L_loop
    bl	ProcessCardActions
    ldrb	r1, [r6, #0]
    lsl	r0, r1, #31
    lsr	r0, r0, #31
    bl	CountEmptyFieldSlots
    cmp	r0, #0
    bgt	.L_skip_6
    b	.L_skip_7
.L_skip_6:
    add	r0, r6, #0
    mov	r1, r8
    bl	ConditionCanActivate
    cmp	r0, #0
    bne	.L_skip_8
    b	.L_skip_7
.L_skip_8:
    movs	r5, #0
    ldr	r7, =Duelist
    ldr	r2, =card_number_to_id
    mov	r8, r2
.L_loop_2:
    ldrb	r0, [r6, #0]
    lsl	r4, r0, #31
    lsr	r1, r4, #31
    movs	r0, #11
    mul	r0, r1
    add	r0, r5, r0
    ldr	r2, =TargetSelect - Duelist
    add	r1, r7, r2
    add	r0, r0, r1
    ldrb	r3, [r0, #0]
    cmp	r3, #255
    beq	.L_skip_9
    movs	r1, #127
    and	r1, r3
    add	r0, r1, #0
    sub	r0, #100
    cmp	r0, #26
    bls	.L_skip_9
    lsl	r0, r1, #2
    add	r0, r0, r1
    lsl	r0, r0, #4
    lsr	r2, r3, #7
    ldr	r1, =DUELIST_SIZE
    mul	r1, r2
    add	r0, r0, r1
    add	r0, r0, r7
    ldrh	r0, [r0, #36]
    lsl	r0, r0, #17
    lsr	r0, r0, #16
    add	r0, r8
    ldrh	r1, [r0, #0]
    ldr	r0, =CARD_DARK_MAGICIAN
    cmp	r1, r0
    beq	.L_skip_10
    ldr	r0, =CARD_ORD_5165
    cmp	r1, r0
    bne	.L_skip_9
.L_skip_10:
    lsr	r2, r4, #31
    add	r0, r3, #0
    movs	r1, #2
    bl	CanTributeCard
    lsl	r0, r0, #16
    cmp	r0, #0
    beq	.L_skip_9
    b	.L_skip_11
.L_skip_9:
    add	r5, #1
    cmp	r5, #4
    ble	.L_loop_2
    b	.L_skip_7
    .ltorg
.L_skip_4:
    movs	r7, #0
    bl	CleanupCardActions
    movs	r5, #0
    mov	r8, r4
    movs	r0, #40
    add	r0, r8
    mov	r9, r0
.L_loop_3:
    ldrb	r1, [r6, #0]
    lsl	r2, r1, #31
    lsr	r1, r2, #31
    movs	r0, #11
    mul	r0, r1
    add	r0, r5, r0
    ldr	r1, =0x00005610
    add	r1, r8
    add	r0, r0, r1
    ldrb	r4, [r0, #0]
    cmp	r4, #255
    beq	.L_skip_12
    lsr	r1, r2, #31
    lsl	r1, r1, #15
    movs	r0, #65
    orr	r1, r0
    ldrh	r0, [r6, #0]
    lsl	r2, r0, #23
    lsr	r2, r2, #24
    add	r0, r4, #0
    bl	SendCardToGraveyard
    movs	r0, #127
    and	r0, r4
    lsl	r1, r0, #2
    add	r1, r1, r0
    lsl	r1, r1, #4
    lsr	r2, r4, #7
    ldr	r0, =DUELIST_SIZE
    mul	r0, r2
    add	r1, r1, r0
    add	r1, r9
    ldr	r0, [r1, #0]
    add	r7, r7, r0
.L_skip_12:
    add	r5, #1
    cmp	r5, #4
    ble	.L_loop_3
    bl	ProcessCardActions
    ldrb	r6, [r6, #0]
    lsl	r4, r6, #31
    lsr	r4, r4, #31
    add	r0, r7, #0
    bl	F_080E2304
    add	r1, r0, #0
    add	r0, r4, #0
    bl	InflictDamage
    b	.L_skip_7
    .ltorg
.L_case_8:
    movs	r0, #1
    ldrb	r6, [r6, #0]
    and	r0, r6
    cmp	r0, #0
    beq	.L_skip_13
    b	.L_case_2
.L_skip_13:
    ldr	r4, =str_will_you_special_summon_5_s_7_to_the_fie
    ldr	r0, =CARD_DARK_SAGE
    bl	CardIdToNumber
    lsl	r0, r0, #16
    lsr	r0, r0, #16
    bl	GetCardNameFromOrdId
    add	r2, r0, #0
    mov	r0, sp
    add	r1, r4, #0
    bl	ReplaceStringInTemplate2
    mov	r0, sp
    bl	AskYesOrNoQuestion
    movs	r0, #99
    b	.L_skip_3
    .ltorg
.L_case_7:
    ldr	r0, =PromptState
    ldr	r1, =PromptState_answer
    add	r0, r0, r1
    ldrh	r0, [r0, #0]
    cmp	r0, #0
    bne	.L_skip_14
    b	.L_case_2
.L_skip_14:
    ldrb	r2, [r6, #0]
    lsl	r0, r2, #31
    lsr	r0, r0, #31
    ldr	r5, =card_number_to_id
    ldr	r4, =Duelist
    ldrh	r6, [r6, #0]
    lsl	r3, r6, #23
    lsr	r2, r3, #24
    movs	r1, #127
    and	r1, r2
    lsl	r2, r1, #2
    add	r2, r2, r1
    lsl	r2, r2, #4
    lsr	r3, r3, #24
    movs	r1, #128
    and	r1, r3
    lsl	r1, r1, #16
    lsr	r1, r1, #23
    ldr	r3, =DUELIST_SIZE
    mul	r1, r3
    add	r2, r2, r1
    add	r2, r2, r4
    ldrh	r2, [r2, #36]
    lsl	r1, r2, #17
    lsr	r1, r1, #16
    add	r1, r1, r5
    ldrh	r1, [r1, #0]
    movs	r2, #0
    bl	CountEffectCandidates
    cmp	r0, #0
    bne	.L_skip_15
    movs	r0, #50
    b	.L_skip_3
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_15:
    ldr	r4, =str_select_5_s_7_to_offer
    ldr	r0, =CARD_DARK_MAGICIAN
    bl	CardIdToNumber
    lsl	r0, r0, #16
    lsr	r0, r0, #16
    bl	GetCardNameFromOrdId
    add	r2, r0, #0
    mov	r0, sp
    add	r1, r4, #0
    bl	ReplaceStringInTemplate2
    mov	r0, sp
    bl	AskQuestion
.L_loop_4:
    movs	r0, #98
    b	.L_skip_3
    .ltorg
.L_case_6:
    movs	r0, #240
    bl	PickFieldLocation
    cmp	r0, #0
    beq	.L_loop_4
    ldr	r4, =Duelist
    ldr	r1, =0x00005668
    add	r0, r4, r1
    ldrb	r5, [r0, #0]
    cmp	r5, #255
    beq	.L_skip_16
    ldr	r3, =card_number_to_id
    movs	r1, #127
    and	r1, r5
    lsl	r0, r1, #2
    add	r0, r0, r1
    lsl	r0, r0, #4
    lsr	r2, r5, #7
    ldr	r1, =DUELIST_SIZE
    mul	r1, r2
    add	r0, r0, r1
    add	r0, r0, r4
    ldrh	r0, [r0, #36]
    lsl	r0, r0, #17
    lsr	r0, r0, #16
    add	r0, r0, r3
    ldrh	r1, [r0, #0]
    ldr	r0, =CARD_DARK_MAGICIAN
    cmp	r1, r0
    beq	.L_skip_17
    ldr	r0, =CARD_ORD_5165
    cmp	r1, r0
    bne	.L_skip_16
.L_skip_17:
    ldrb	r6, [r6, #0]
    lsl	r4, r6, #31
    lsr	r4, r4, #31
    ldr	r0, =CARD_DARK_SAGE
    bl	CardIdToNumber
    add	r2, r0, #0
    lsl	r2, r2, #16
    lsr	r2, r2, #16
    add	r0, r4, #0
    add	r1, r5, #0
    bl	TributeCard
    movs	r0, #97
    b	.L_skip_3
    .ltorg
.L_skip_16:
    movs	r0, #3
    bl	PlaySfx
    b	.L_loop_4
.L_case_5:
    ldr	r0, =str_select_monster_in_the_list_to_special_su_3
    bl	AskQuestion
    movs	r0, #96
    b	.L_skip_3
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_case_4:
    ldrb	r2, [r6, #0]
    lsl	r0, r2, #31
    lsr	r0, r0, #31
    ldr	r5, =card_number_to_id
    ldr	r4, =Duelist
    ldrh	r6, [r6, #0]
    lsl	r3, r6, #23
    lsr	r2, r3, #24
    movs	r1, #127
    and	r1, r2
    lsl	r2, r1, #2
    add	r2, r2, r1
    lsl	r2, r2, #4
    lsr	r3, r3, #24
    movs	r1, #128
    and	r1, r3
    lsl	r1, r1, #16
    lsr	r1, r1, #23
    ldr	r3, =DUELIST_SIZE
    mul	r1, r3
    add	r2, r2, r1
    add	r2, r2, r4
    ldrh	r2, [r2, #36]
    lsl	r1, r2, #17
    lsr	r1, r1, #16
    add	r1, r1, r5
    ldrh	r2, [r1, #0]
    movs	r1, #18
    movs	r3, #0
    bl	FusionSummonDialogue
    movs	r0, #95
    b	.L_skip_3
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_case_3:
    ldrb	r6, [r6, #0]
    lsl	r0, r6, #31
    lsr	r0, r0, #31
    ldr	r1, =DuelState
    ldr	r1, [r1, #36]
    lsl	r1, r1, #13
    lsr	r1, r1, #24
    movs	r2, #1
    movs	r3, #1
    bl	RecordSpecialSummonAskPosition
.L_skip_7:
    movs	r0, #10
    b	.L_skip_3
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_case:
    ldr	r2, =str_there_is_no_card_you_can_special_summon
    lsl	r1, r2, #16
    lsr	r1, r1, #16
    lsr	r2, r2, #16
    movs	r0, #4
    bl	QueueActionParams
    b	.L_skip_7
    .ltorg
.L_skip_11:
    movs	r0, #100
    b	.L_skip_3
.L_case_2:
    movs	r0, #0
.L_skip_3:
    add	sp, #256
    pop	{r3, r4}
    mov	r8, r3
    mov	r9, r4
    pop	{r4, r5, r6, r7}
    pop	{r1}
    bx	r1
