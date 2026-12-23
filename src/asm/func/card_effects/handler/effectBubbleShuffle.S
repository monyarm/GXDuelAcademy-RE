.file "effectBubbleShuffle.S"
.thumb
EffectBubbleShuffle:
    push	{r4, r5, r6, lr}
    sub	sp, #256
    add	r6, r0, #0
    add	r4, r1, #0
    movs	r0, #8
    ldrb	r1, [r6, #2]
    and	r0, r1
    cmp	r0, #0
    beq	.L_skip_13
    b	.L_skip_14
.L_skip_13:
    ldr	r0, =EffectContext
    ldr	r1, =EffectContext_handler_step
    add	r0, r0, r1
    ldrb	r0, [r0, #0]
    sub	r0, #120
    cmp	r0, #8
    bls	.L_skip_15
    b	.L_skip_14
.L_skip_15:
    lsl	r0, r0, #2
    ldr	r1, =.L_jumptable
    add	r0, r0, r1
    ldr	r0, [r0, #0]
    mov	pc, r0
    .hword 0x0000   @ pad to 4-byte boundary before the pool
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
.L_case_9:
    add	r0, r6, #0
    add	r1, r4, #0
    bl	ConditionBubbleShuffle
    lsl	r0, r0, #16
    cmp	r0, #0
    bne	.L_skip_16
    b	.L_skip_14
.L_skip_16:
    movs	r0, #16
    neg	r0, r0
    ldrb	r1, [r6, #8]
    and	r0, r1
    strb	r0, [r6, #8]
    ldr	r4, =str_select_5_s_7_to_switch_to_defense_positi
    ldr	r0, =CARD_ELEMENTAL_HERO_BUBBLEMAN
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
.L_loop:
    movs	r0, #127
    b	.L_skip_17
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_case_8:
    movs	r0, #224
    bl	PickFieldLocation
    cmp	r0, #0
    beq	.L_loop
    ldr	r3, =Duelist
    ldr	r1, =0x00005668
    add	r0, r3, r1
    ldrb	r4, [r0, #0]
    movs	r1, #127
    and	r1, r4
    lsl	r0, r1, #2
    add	r0, r0, r1
    lsl	r0, r0, #4
    lsr	r2, r4, #7
    ldr	r1, =DUELIST_SIZE
    mul	r1, r2
    add	r0, r0, r1
    add	r2, r0, r3
    add	r0, r2, #0
    add	r0, #51
    ldrb	r1, [r0, #0]
    lsl	r0, r1, #26
    cmp	r0, #0
    blt	.L_skip_18
    lsl	r0, r1, #27
    cmp	r0, #0
    bge	.L_skip_18
    ldr	r0, =card_number_to_id
    ldrh	r2, [r2, #36]
    lsl	r1, r2, #17
    lsr	r1, r1, #16
    add	r1, r1, r0
    ldr	r0, =CARD_ELEMENTAL_HERO_BUBBLEMAN
    ldrh	r1, [r1, #0]
    cmp	r1, r0
    bne	.L_skip_18
    movs	r0, #255
    lsl	r0, r0, #1
    ldrh	r1, [r6, #0]
    and	r0, r1
    movs	r1, #1
    cmp	r0, #0
    beq	.L_skip_19
    ldr	r1, =0x00008001
.L_skip_19:
    add	r0, r1, #0
    add	r1, r4, #0
    bl	QueueActionParam
    add	r0, r6, #0
    add	r1, r4, #0
    bl	SelectEffectTarget
    movs	r0, #126
    b	.L_skip_17
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_18:
    movs	r0, #3
    bl	PlaySfx
    b	.L_loop
.L_case_7:
    ldr	r0, =str_select_opponents_monster_to_switch_to_d
    bl	AskQuestion
.L_loop_2:
    movs	r0, #125
    b	.L_skip_17
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_case_6:
    movs	r1, #224
    lsl	r1, r1, #15
    ldr	r3, =CanTargetBlockAttack+1
    add	r0, r6, #0
    movs	r2, #0
    bl	PickEffectTarget
    cmp	r0, #0
    beq	.L_loop_2
    movs	r0, #255
    lsl	r0, r0, #1
    ldrh	r1, [r6, #0]
    and	r0, r1
    movs	r2, #1
    cmp	r0, #0
    beq	.L_skip_20
    ldr	r2, =0x00008001
.L_skip_20:
    ldrb	r1, [r6, #10]
    add	r0, r2, #0
    bl	QueueActionParam
    movs	r0, #124
    b	.L_skip_17
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_case_5:
    movs	r4, #0
    add	r5, r6, #0
    add	r5, #9
.L_loop_3:
    ldrb	r1, [r6, #0]
    lsl	r0, r1, #31
    lsr	r0, r0, #31
    add	r1, r5, r4
    ldrb	r1, [r1, #0]
    movs	r2, #0
    movs	r3, #0
    bl	ChangeBattlePosition
    add	r4, #1
    cmp	r4, #1
    ble	.L_loop_3
    movs	r0, #123
    b	.L_skip_17
.L_case_4:
    add	r0, r6, #0
    add	r1, r4, #0
    bl	ConditionOnSummon
    lsl	r0, r0, #16
    cmp	r0, #0
    beq	.L_skip_14
    add	r0, r6, #0
    add	r1, r4, #0
    bl	ConditionDeckHasMatch
    lsl	r0, r0, #16
    cmp	r0, #0
    beq	.L_skip_14
    ldrb	r0, [r6, #9]
    ldrh	r1, [r6, #0]
    lsl	r2, r1, #23
    lsr	r2, r2, #24
    movs	r1, #3
    bl	CanTributeCard
    lsl	r0, r0, #16
    cmp	r0, #0
    beq	.L_skip_14
    ldrb	r1, [r6, #0]
    lsl	r0, r1, #31
    lsr	r0, r0, #31
    ldrb	r1, [r6, #9]
    ldrh	r6, [r6, #0]
    lsl	r2, r6, #23
    lsr	r2, r2, #24
    bl	TributeCard
    movs	r0, #122
    b	.L_skip_17
.L_case_3:
    ldr	r0, =str_select_monster_in_the_list_to_special_su_3
    bl	AskQuestion
    movs	r0, #121
    b	.L_skip_17
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_case_2:
    ldrb	r1, [r6, #0]
    lsl	r0, r1, #31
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
    movs	r0, #120
    b	.L_skip_17
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_case:
    ldrb	r6, [r6, #0]
    lsl	r0, r6, #31
    lsr	r0, r0, #31
    ldr	r1, =DuelState
    ldr	r1, [r1, #36]
    lsl	r1, r1, #13
    lsr	r1, r1, #24
    movs	r2, #1
    movs	r3, #0
    bl	RecordMonsterSet
    movs	r0, #10
    b	.L_skip_17
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_14:
    movs	r0, #0
.L_skip_17:
    add	sp, #256
    pop	{r4, r5, r6}
    pop	{r1}
    bx	r1
    .hword 0x0000
