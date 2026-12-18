.file "effectFusionFromGraveyard.S"
.thumb
EffectFusionFromGraveyard:
    push	{r4, r5, r6, r7, lr}
    mov	r7, r8
    push	{r7}
    sub	sp, #256
    add	r6, r0, #0
    add	r2, r1, #0
    movs	r0, #8
    ldrb	r1, [r6, #2]
    and	r0, r1
    cmp	r0, #0
    beq	.L_skip
    b	.L_case_3
.L_skip:
    ldr	r1, =EffectContext
    ldr	r3, =0x000007C6
    add	r0, r1, r3
    ldrb	r0, [r0, #0]
    sub	r0, #98
    add	r5, r1, #0
    cmp	r0, #30
    bls	.L_skip_2
    b	.L_case_3
.L_skip_2:
    lsl	r0, r0, #2
    ldr	r1, =effect_dispatch_table_condition
    add	r0, r0, r1
    ldr	r0, [r0, #0]
    mov	pc, r0
    .ltorg
effect_dispatch_table_condition:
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
    add	r0, r6, #0
    add	r1, r2, #0
    bl	ConditionFusionFromGraveyard
    lsl	r0, r0, #16
    cmp	r0, #0
    bne	.L_skip_3
    b	.L_case_3
.L_skip_3:
    movs	r0, #1
    ldrb	r6, [r6, #0]
    and	r0, r6
    cmp	r0, #0
    beq	.L_skip_4
    ldr	r3, =DuelState
    ldr	r0, =UnkRam_0201A550
    add	r0, #229
    ldrb	r0, [r0, #0]
    lsl	r2, r0, #11
    ldr	r0, [r3, #36]
    ldr	r1, =0xFFF807FF
    and	r0, r1
    orr	r0, r2
    str	r0, [r3, #36]
    movs	r0, #126
    b	.L_skip_5
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_4:
    ldr	r0, [pc, #8]
    bl	AskQuestion
    movs	r0, #127
    b	.L_skip_5
    .hword 0x0000
    ldrh	r4, [r7, #44]
    lsr	r6, r0, #5
.L_case_7:
    ldrb	r7, [r6, #0]
    lsl	r0, r7, #31
    lsr	r0, r0, #31
    ldr	r5, =card_number_to_id
    ldr	r4, =PlayerDuelData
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
    ldr	r3, =PLAYER_DUEL_DATA_SIZE
    mul	r1, r3
    add	r2, r2, r1
    add	r2, r2, r4
    ldrh	r2, [r2, #36]
    lsl	r1, r2, #17
    lsr	r1, r1, #16
    add	r1, r1, r5
    ldrh	r2, [r1, #0]
    movs	r1, #18
    bl	FusionSummonDialogue
    movs	r0, #126
    b	.L_skip_5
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
    bl	CardTypeClassifier
    cmp	r0, #0
    bge	.L_skip_6
    b	.L_case_3
.L_skip_6:
    ldr	r2, =0x00000809
    add	r7, r5, r2
    strb	r0, [r7, #0]
    ldrb	r3, [r6, #0]
    lsl	r0, r3, #31
    lsr	r0, r0, #31
    ldrb	r1, [r4, #0]
    ldr	r3, =0x00000812
    add	r2, r5, r3
    bl	BuildTargetListCondition
    ldr	r2, =0x0000080A
    add	r1, r5, r2
    strb	r0, [r1, #0]
    lsl	r0, r0, #24
    cmp	r0, #0
    bne	.L_skip_7
    b	.L_case_3
.L_skip_7:
    movs	r0, #1
    ldrb	r6, [r6, #0]
    and	r0, r6
    cmp	r0, #0
    beq	.L_skip_8
    ldr	r5, =card_type_category_lut
    ldrb	r3, [r7, #0]
    lsl	r0, r3, #4
    add	r0, r0, r5
    ldrb	r0, [r0, #2]
    lsl	r0, r0, #29
    movs	r4, #0
    cmp	r0, #0
    beq	.L_skip_9
    ldr	r0, =UnkRam_0201A550
    mov	ip, r7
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
    add	r4, #1
    mov	r1, ip
    ldrb	r1, [r1, #0]
    lsl	r0, r1, #4
    add	r0, r0, r5
    ldrb	r0, [r0, #2]
    lsl	r0, r0, #29
    lsr	r0, r0, #29
    cmp	r4, r0
    blt	.L_loop
    b	.L_skip_9
    .ltorg
.L_skip_8:
    ldr	r1, [pc, #28]
    ldr	r2, =card_type_category_lut
    ldrb	r7, [r7, #0]
    lsl	r0, r7, #4
    add	r0, r0, r2
    ldrb	r0, [r0, #2]
    lsl	r2, r0, #29
    lsr	r2, r2, #29
    mov	r0, sp
    bl	F_080E1FF0
    mov	r0, sp
    bl	AskQuestion
    movs	r0, #125
    b	.L_skip_5
    ldrh	r2, [r6, #46]
    lsr	r6, r0, #5
    .ltorg
.L_case_5:
    movs	r0, #6
    movs	r1, #0
    bl	ClearZoneEffects
    movs	r4, #0
    ldr	r1, =EffectContext
    ldr	r2, =0x0000080A
    add	r0, r1, r2
    ldrb	r3, [r0, #0]
    cmp	r4, r3
    bge	.L_skip_10
    add	r6, r0, #0
    ldr	r7, =0x00000812
    add	r5, r1, r7
.L_loop_2:
    add	r0, r4, r5
    ldrb	r0, [r0, #0]
    bl	RemoveCardFromEffectRegister
    add	r4, #1
    ldrb	r0, [r6, #0]
    cmp	r4, r0
    blt	.L_loop_2
.L_skip_10:
    ldr	r1, =card_type_category_lut
    ldr	r0, =EffectContext
    ldr	r2, =0x00000809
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
    bl	InitEffectDialogue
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
.L_skip_9:
    movs	r0, #124
    b	.L_skip_5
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
    movs	r4, #0
    cmp	r0, #0
    beq	.L_skip_11
    add	r2, r1, #0
    ldr	r3, =DuelState
.L_loop_3:
    mov	r7, sp
    add	r0, r7, r4
    ldr	r1, [r3, #36]
    lsr	r1, r1, #11
    strb	r1, [r0, #0]
    add	r3, #4
    add	r4, #1
    ldrb	r1, [r2, #2]
    lsl	r0, r1, #29
    lsr	r0, r0, #29
    cmp	r4, r0
    blt	.L_loop_3
.L_skip_11:
    bl	CleanupCardActions
    ldr	r2, =card_type_category_lut
    ldr	r0, =EffectContext
    ldr	r3, =0x00000809
    add	r1, r0, r3
    ldrb	r7, [r1, #0]
    lsl	r0, r7, #4
    add	r0, r0, r2
    ldrb	r0, [r0, #2]
    lsl	r0, r0, #29
    movs	r4, #0
    cmp	r0, #0
    beq	.L_skip_12
    add	r7, r2, #0
    add	r5, r1, #0
.L_loop_4:
    mov	r1, sp
    add	r0, r1, r4
    ldrb	r0, [r0, #0]
    ldrh	r3, [r6, #0]
    lsl	r2, r3, #23
    lsr	r2, r2, #24
    movs	r1, #129
    lsl	r1, r1, #1
    bl	SendCardToGraveyard
    add	r4, #1
    ldrb	r1, [r5, #0]
    lsl	r0, r1, #4
    add	r0, r0, r7
    ldrb	r0, [r0, #2]
    lsl	r0, r0, #29
    lsr	r0, r0, #29
    cmp	r4, r0
    blt	.L_loop_4
.L_skip_12:
    bl	ProcessCardActions
    movs	r0, #99
    b	.L_skip_5
    .ltorg
.L_case_2:
    ldrb	r2, [r6, #0]
    lsl	r0, r2, #31
    lsr	r0, r0, #31
    ldr	r3, =0x00000808
    add	r7, r5, r3
    ldrb	r1, [r7, #0]
    movs	r2, #1
    movs	r3, #1
    bl	RecordMonsterSet
    ldr	r4, =card_number_to_id
    ldr	r3, =PlayerDuelData
    ldrb	r2, [r7, #0]
    movs	r0, #127
    and	r0, r2
    lsl	r1, r0, #2
    add	r1, r1, r0
    lsl	r1, r1, #4
    movs	r0, #128
    and	r0, r2
    lsl	r0, r0, #24
    lsr	r0, r0, #31
    ldr	r2, =PLAYER_DUEL_DATA_SIZE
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
    bne	.L_skip_13
    movs	r0, #1
    ldrb	r1, [r6, #0]
    and	r0, r1
    movs	r4, #62
    cmp	r0, #0
    beq	.L_skip_14
    ldr	r4, =0x0000803E
.L_skip_14:
    ldrb	r1, [r7, #0]
    ldr	r2, =0x00000812
    add	r0, r5, r2
    ldrb	r2, [r0, #0]
    ldr	r3, =0x00000813
    add	r0, r5, r3
    ldrb	r3, [r0, #0]
    add	r0, r4, #0
    bl	DrawDialogueText
.L_skip_13:
    movs	r0, #1
    ldrb	r6, [r6, #0]
    and	r0, r6
    cmp	r0, #0
    beq	.L_skip_15
    ldr	r0, =SysState
    movs	r7, #130
    lsl	r7, r7, #2
    add	r0, r0, r7
    ldrh	r0, [r0, #0]
    lsl	r4, r0, #22
    lsr	r4, r4, #26
    ldr	r0, =EffectContext
    ldr	r1, =0x00000808
    add	r0, r0, r1
    ldrb	r0, [r0, #0]
    bl	GetCardName
    add	r2, r0, #0
    add	r0, r4, #0
    movs	r1, #4
    movs	r3, #0
    bl	ShowEffectActivationDialogue
.L_skip_15:
    movs	r0, #98
    b	.L_skip_5
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_case:
    ldr	r3, =PlayerDuelData
    ldrh	r2, [r3, #22]
    lsl	r1, r2, #20
    lsr	r0, r1, #25
    cmp	r0, #126
    bhi	.L_skip_16
    add	r0, #1
    movs	r1, #127
    and	r0, r1
    lsl	r0, r0, #5
    ldr	r1, =0xFFFFF01F
    and	r1, r2
    orr	r1, r0
    strh	r1, [r3, #22]
.L_skip_16:
    ldr	r2, =SysState
    movs	r7, #130
    lsl	r7, r7, #2
    add	r1, r2, r7
    movs	r0, #7
    ldrb	r1, [r1, #0]
    and	r0, r1
    cmp	r0, #5
    bne	.L_skip_17
    ldr	r1, =0x0000020A
    add	r0, r2, r1
    ldrh	r0, [r0, #0]
    cmp	r0, #4
    bne	.L_skip_17
    ldr	r2, =0x0000562E
    add	r1, r3, r2
    movs	r0, #2
    ldrb	r1, [r1, #0]
    and	r0, r1
    cmp	r0, #0
    bne	.L_skip_17
    movs	r0, #1
    ldrb	r6, [r6, #0]
    and	r0, r6
    cmp	r0, #0
    bne	.L_skip_17
    ldr	r0, =str_special_summon_a_monster_via_fusion_good
    bl	ExamDialogueShow
.L_skip_17:
    movs	r0, #97
    b	.L_skip_5
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_case_3:
    movs	r0, #0
.L_skip_5:
    add	sp, #256
    pop	{r3}
    mov	r8, r3
    pop	{r4, r5, r6, r7}
    pop	{r1}
    bx	r1
    .hword 0x0000   @ pad to 4-byte boundary
