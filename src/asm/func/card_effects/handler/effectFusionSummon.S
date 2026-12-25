.file "effectFusionSummon.S"
.thumb
EffectFusionSummon:
    push	{r4, r5, r6, r7, lr}
    mov	r7, r9
    mov	r6, r8
    push	{r6, r7}
    sub	sp, #260
    add	r7, r0, #0
    add	r4, r1, #0
    movs	r0, #8
    ldrb	r1, [r7, #2]
    and	r0, r1
    cmp	r0, #0
    beq	.L_skip
    b	.L_case_3
.L_skip:
    add	r0, r7, #0
    add	r1, r4, #0
    bl	ConditionCanActivate
    cmp	r0, #0
    bne	.L_skip_2
    b	.L_case_3
.L_skip_2:
    ldr	r1, =EffectContext
    ldr	r2, =EffectContext_handler_step
    add	r0, r1, r2
    ldrb	r0, [r0, #0]
    sub	r0, #98
    add	r5, r1, #0
    cmp	r0, #30
    bls	.L_skip_3
    b	.L_case_3
.L_skip_3:
    lsl	r0, r0, #2
    ldr	r1, =.L_effect_dispatch_table_execute
    add	r0, r0, r1
    ldr	r0, [r0, #0]
    mov	pc, r0
    .ltorg
.L_effect_dispatch_table_execute:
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
    .word .L_case_3
    .word .L_case_3
    .word .L_case_3
    .word .L_case_3
    .word .L_case_3
    .word .L_case_3
    .word .L_case_3
    .word .L_case_3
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
    .word .L_case_8
.L_case_8:
    add	r0, r7, #0
    add	r1, r4, #0
    bl	ConditionFusion
    lsl	r0, r0, #16
    cmp	r0, #0
    bne	.L_skip_4
    b	.L_case_3
.L_skip_4:
    movs	r0, #1
    ldrb	r7, [r7, #0]
    and	r0, r7
    cmp	r0, #0
    beq	.L_skip_5
    ldr	r3, =DuelState
    ldr	r0, =AiWork
    add	r0, #229
    ldrb	r0, [r0, #0]
    lsl	r2, r0, #11
    ldr	r0, [r3, #36]
    ldr	r1, =0xFFF807FF
    and	r0, r1
    orr	r0, r2
    str	r0, [r3, #36]
    movs	r0, #126
    b	.L_skip_6
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_5:
    ldr	r0, .L_pool_1
    bl	AskQuestion
    movs	r0, #127
    b	.L_skip_6
    .hword 0x0000
.L_pool_1:
    .word str_select_fusion_monster_in_the_list_to_spe
.L_case_7:
    ldrb	r3, [r7, #0]
    lsl	r0, r3, #31
    lsr	r0, r0, #31
    ldr	r5, =card_number_to_id
    ldr	r4, =Duelist
    ldrh	r7, [r7, #0]
    lsl	r3, r7, #23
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
    movs	r0, #126
    b	.L_skip_6
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_case_6:
    ldr	r0, =DuelState
    mov	r8, r0
    ldr	r0, [r0, #36]
    lsr	r0, r0, #11
    ldr	r1, =0x00000808
    add	r4, r5, r1
    strb	r0, [r4, #0]
    ldrb	r0, [r4, #0]
    bl	FusionRecordIndex
    cmp	r0, #0
    bge	.L_skip_7
    b	.L_case_3
.L_skip_7:
    ldr	r2, =0x00000809
    add	r6, r5, r2
    strb	r0, [r6, #0]
    ldrb	r3, [r7, #0]
    lsl	r0, r3, #31
    lsr	r0, r0, #31
    ldrb	r1, [r4, #0]
    ldr	r3, =0x00000812
    add	r2, r5, r3
    bl	BuildTargetListExec
    ldr	r2, =0x0000080A
    add	r1, r5, r2
    strb	r0, [r1, #0]
    lsl	r0, r0, #24
    cmp	r0, #0
    bne	.L_skip_8
    b	.L_case_3
.L_skip_8:
    movs	r0, #1
    ldrb	r7, [r7, #0]
    and	r0, r7
    cmp	r0, #0
    beq	.L_skip_9
    ldr	r4, =card_type_category_lut
    ldrb	r3, [r6, #0]
    lsl	r0, r3, #4
    add	r0, r0, r4
    ldrb	r0, [r0, #2]
    lsl	r0, r0, #29
    movs	r5, #0
    cmp	r0, #0
    beq	.L_skip_10
    ldr	r0, =AiWork
    mov	ip, r6
    mov	r3, r8
    add	r3, #36
    add	r2, r0, #0
    add	r2, #232
    movs	r7, #255
    mov	r8, r7
    ldr	r6, =0xFFF807FF
.L_loop:
    mov	r1, r8
    ldrh	r0, [r2, #0]
    and	r1, r0
    lsl	r1, r1, #11
    ldr	r0, [r3, #0]
    and	r0, r6
    orr	r0, r1
    stmia	r3!, {r0}
    add	r2, #2
    add	r5, #1
    mov	r1, ip
    ldrb	r1, [r1, #0]
    lsl	r0, r1, #4
    add	r0, r0, r4
    ldrb	r0, [r0, #2]
    lsl	r0, r0, #29
    lsr	r0, r0, #29
    cmp	r5, r0
    blt	.L_loop
    b	.L_skip_10
    .ltorg
.L_skip_9:
    ldr	r1, .L_pool_2
    ldr	r2, =card_type_category_lut
    ldrb	r6, [r6, #0]
    lsl	r0, r6, #4
    add	r0, r0, r2
    ldrb	r0, [r0, #2]
    lsl	r2, r0, #29
    lsr	r2, r2, #29
    add	r0, sp, #4
    bl	ReplaceNumberInTemplate
    add	r0, sp, #4
    bl	AskQuestion
    movs	r0, #125
    b	.L_skip_6
.L_pool_2:
    .word str_select_6_d_7_monsters_in_the_list_to_use
    .ltorg
.L_case_5:
    movs	r0, #6
    movs	r1, #0
    bl	StartEffectCardList
    movs	r5, #0
    ldr	r1, =EffectContext
    ldr	r2, =EffectContext_unk_80A
    add	r0, r1, r2
    ldrb	r3, [r0, #0]
    cmp	r5, r3
    bge	.L_skip_11
    add	r6, r0, #0
    ldr	r7, =EffectContext_unk_812
    add	r4, r1, r7
.L_loop_2:
    add	r0, r5, r4
    ldrb	r0, [r0, #0]
    bl	AddLocationToCardList
    add	r5, #1
    ldrb	r0, [r6, #0]
    cmp	r5, r0
    blt	.L_loop_2
.L_skip_11:
    ldr	r1, =card_type_category_lut
    ldr	r0, =EffectContext
    ldr	r2, =EffectContext_unk_809
    add	r0, r0, r2
    ldrb	r0, [r0, #0]
    lsl	r0, r0, #4
    add	r0, r0, r1
    ldrb	r0, [r0, #2]
    lsl	r1, r0, #29
    lsr	r1, r1, #29
    ldr	r4, =DuelState + 0x24
    movs	r0, #0
    add	r2, r4, #0
    movs	r3, #6
    bl	InitCardListScreen
    add	r2, r4, #0
    sub	r2, #36
    movs	r0, #63
    ldrb	r3, [r2, #31]
    and	r0, r3
    strb	r0, [r2, #31]
    sub	r4, #4
    movs	r0, #4
    neg	r0, r0
    ldrb	r7, [r4, #0]
    and	r0, r7
    strb	r0, [r4, #0]
    movs	r0, #16
    neg	r0, r0
    ldrb	r1, [r2, #0]
    and	r0, r1
    movs	r1, #2
    orr	r0, r1
    strb	r0, [r2, #0]
.L_skip_10:
    movs	r0, #124
    b	.L_skip_6
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_case_4:
    ldr	r1, =card_type_category_lut
    ldr	r2, =0x00000809
    add	r0, r5, r2
    ldrb	r0, [r0, #0]
    lsl	r0, r0, #4
    add	r1, r0, r1
    ldrb	r3, [r1, #2]
    lsl	r0, r3, #29
    movs	r5, #0
    cmp	r0, #0
    beq	.L_skip_12
    add	r2, r1, #0
    ldr	r3, =DuelState
.L_loop_3:
    mov	r0, sp
    add	r0, r0, r5
    add	r0, #4
    ldr	r1, [r3, #36]
    lsr	r1, r1, #11
    strb	r1, [r0, #0]
    add	r3, #4
    add	r5, #1
    ldrb	r1, [r2, #2]
    lsl	r0, r1, #29
    lsr	r0, r0, #29
    cmp	r5, r0
    blt	.L_loop_3
.L_skip_12:
    bl	CleanupCardActions
    ldr	r1, =card_type_category_lut
    ldr	r0, =EffectContext
    ldr	r2, =0x00000809
    add	r0, r0, r2
    ldrb	r0, [r0, #0]
    lsl	r0, r0, #4
    add	r0, r0, r1
    ldrb	r0, [r0, #2]
    lsl	r0, r0, #29
    movs	r5, #0
    cmp	r0, #0
    beq	.L_skip_13
    ldr	r3, =card_number_to_id
    mov	r9, r3
    ldr	r0, =Duelist
    mov	r8, r0
.L_loop_4:
    movs	r6, #0
    ldrh	r4, [r7, #0]
    lsl	r3, r4, #23
    lsr	r1, r3, #24
    movs	r0, #127
    and	r0, r1
    lsl	r2, r0, #2
    add	r2, r2, r0
    lsl	r2, r2, #4
    add	r3, r1, #0
    movs	r0, #128
    and	r0, r3
    lsl	r0, r0, #16
    lsr	r0, r0, #23
    ldr	r1, =DUELIST_SIZE
    mul	r0, r1
    add	r2, r2, r0
    add	r2, r8
    ldrh	r2, [r2, #36]
    lsl	r0, r2, #17
    lsr	r0, r0, #16
    add	r0, r9
    ldrh	r1, [r0, #0]
    ldr	r0, =CARD_ORD_4867
    cmp	r1, r0
    beq	.L_skip_14
    cmp	r1, r0
    bgt	.L_skip_15
    sub	r0, #30
    cmp	r1, r0
    beq	.L_skip_14
    b	.L_skip_16
    .ltorg
.L_skip_15:
    ldr	r0, =CARD_FUSION_GATE
    cmp	r1, r0
    beq	.L_skip_17
    ldr	r0, =CARD_POWER_BOND
    cmp	r1, r0
    bne	.L_skip_16
.L_skip_14:
    movs	r6, #1
    b	.L_skip_16
    .ltorg
.L_skip_17:
    movs	r6, #2
.L_skip_16:
    mov	r0, sp
    add	r0, r0, r5
    add	r0, #4
    ldrb	r0, [r0, #0]
    ldrb	r2, [r7, #0]
    lsl	r1, r2, #31
    lsr	r1, r1, #31
    lsl	r1, r1, #15
    movs	r3, #128
    lsl	r3, r3, #1
    add	r2, r3, #0
    orr	r1, r2
    orr	r6, r1
    lsl	r2, r4, #23
    lsr	r2, r2, #24
    add	r1, r6, #0
    bl	SendCardToGraveyard
    add	r5, #1
    ldr	r1, =card_type_category_lut
    ldr	r0, =EffectContext
    ldr	r2, =EffectContext_unk_809
    add	r0, r0, r2
    ldrb	r0, [r0, #0]
    lsl	r0, r0, #4
    add	r0, r0, r1
    ldrb	r0, [r0, #2]
    lsl	r0, r0, #29
    lsr	r0, r0, #29
    cmp	r5, r0
    blt	.L_loop_4
.L_skip_13:
    bl	ProcessCardActions
    ldr	r4, =card_number_to_id
    ldr	r3, =Duelist
    ldr	r0, =EffectContext
    ldr	r1, =EffectContext_monster_to_summon
    add	r5, r0, r1
    ldrb	r2, [r5, #0]
    movs	r0, #127
    and	r0, r2
    lsl	r1, r0, #2
    add	r1, r1, r0
    lsl	r1, r1, #4
    movs	r0, #128
    and	r0, r2
    lsl	r0, r0, #24
    lsr	r0, r0, #31
    ldr	r2, =DUELIST_SIZE
    mul	r0, r2
    add	r1, r1, r0
    add	r1, r1, r3
    ldrh	r1, [r1, #36]
    lsl	r0, r1, #17
    lsr	r0, r0, #16
    add	r0, r0, r4
    ldr	r1, =CARD_UFOROID_FIGHTER
    ldrh	r0, [r0, #0]
    cmp	r0, r1
    bne	.L_skip_18
    movs	r0, #1
    ldrb	r7, [r7, #0]
    and	r0, r7
    movs	r4, #62
    cmp	r0, #0
    beq	.L_skip_19
    ldr	r4, =0x0000803E
.L_skip_19:
    ldrb	r1, [r5, #0]
    add	r0, sp, #4
    ldrb	r2, [r0, #0]
    ldrb	r3, [r0, #1]
    add	r0, r4, #0
    bl	QueueActionParams3
.L_skip_18:
    movs	r0, #99
    b	.L_skip_6
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_case_2:
    ldr	r1, =DuelProgress
    movs	r2, #1
    add	r0, r2, #0
    ldrb	r1, [r1, #0]
    and	r0, r1
    cmp	r0, #0
    beq	.L_skip_20
    ldrb	r3, [r7, #0]
    lsl	r0, r3, #31
    lsr	r0, r0, #31
    ldr	r3, =0x00000808
    add	r1, r5, r3
    ldrb	r1, [r1, #0]
    str	r2, [sp, #0]
    movs	r2, #0
    movs	r3, #1
    bl	RecordSpecialSummon
    b	.L_skip_21
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_20:
    ldrb	r1, [r7, #0]
    lsl	r0, r1, #31
    lsr	r0, r0, #31
    ldr	r2, =0x00000808
    add	r1, r5, r2
    ldrb	r1, [r1, #0]
    movs	r2, #1
    movs	r3, #1
    bl	RecordSpecialSummonAskPosition
.L_skip_21:
    movs	r0, #1
    ldrb	r7, [r7, #0]
    and	r0, r7
    cmp	r0, #0
    beq	.L_skip_22
    ldr	r0, =SysState
    movs	r3, #130
    lsl	r3, r3, #2
    add	r0, r0, r3
    ldrh	r0, [r0, #0]
    lsl	r4, r0, #22
    lsr	r4, r4, #26
    ldr	r0, =EffectContext
    ldr	r7, =0x00000808
    add	r0, r0, r7
    ldrb	r0, [r0, #0]
    bl	GetCardName
    add	r2, r0, #0
    add	r0, r4, #0
    movs	r1, #4
    movs	r3, #0
    bl	ShowEffectActivationDialogue
.L_skip_22:
    movs	r0, #98
    b	.L_skip_6
    .ltorg
.L_case:
    ldr	r3, =Duelist
    ldrh	r2, [r3, #22]
    lsl	r1, r2, #20
    lsr	r0, r1, #25
    cmp	r0, #126
    bhi	.L_skip_23
    add	r0, #1
    movs	r1, #127
    and	r0, r1
    lsl	r0, r0, #5
    ldr	r1, =0xFFFFF01F
    and	r1, r2
    orr	r1, r0
    strh	r1, [r3, #22]
.L_skip_23:
    ldr	r2, =SysState
    movs	r0, #130
    lsl	r0, r0, #2
    add	r1, r2, r0
    movs	r0, #7
    ldrb	r1, [r1, #0]
    and	r0, r1
    cmp	r0, #5
    bne	.L_skip_24
    ldr	r1, =SysState_duel
    add	r0, r2, r1
    ldrh	r0, [r0, #0]
    cmp	r0, #4
    bne	.L_skip_24
    ldr	r2, =TargetSelect - Duelist + TargetSelect_unk_1E_0
    add	r1, r3, r2
    movs	r0, #2
    ldrb	r1, [r1, #0]
    and	r0, r1
    cmp	r0, #0
    bne	.L_skip_24
    movs	r0, #1
    ldrb	r7, [r7, #0]
    and	r0, r7
    cmp	r0, #0
    bne	.L_skip_24
    ldr	r0, =str_special_summon_a_monster_via_fusion_good
    bl	ExamDialogueShow
.L_skip_24:
    movs	r0, #97
    b	.L_skip_6
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_case_3:
    movs	r0, #0
.L_skip_6:
    add	sp, #260
    pop	{r3, r4}
    mov	r8, r3
    mov	r9, r4
    pop	{r4, r5, r6, r7}
    pop	{r1}
    bx	r1
