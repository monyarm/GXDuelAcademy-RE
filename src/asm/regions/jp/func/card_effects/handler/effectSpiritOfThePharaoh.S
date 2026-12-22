.file "effectSpiritOfThePharaoh.S"
.thumb
.balign 4
EffectSpiritOfThePharaoh:
    push	{r4, r5, r6, lr}
    sub	sp, #256
    add	r6, r0, #0
    add	r3, r1, #0
    movs	r0, #8
    ldrb	r1, [r6, #2]
    and	r0, r1
    cmp	r0, #0
    beq	.L_loc_2
    b	.L_loc_14
.L_loc_2:
    ldr	r1, .L_data_1
    ldr	r2, .L_data_2
    add	r0, r1, r2
    ldrb	r0, [r0, #0]
    sub	r0, #123
    add	r2, r1, #0
    cmp	r0, #5
    bls	.L_loc_3
    b	.L_loc_14
.L_loc_3:
    lsl	r0, r0, #2
    ldr	r1, .L_data_3
    add	r0, r0, r1
    ldr	r0, [r0, #0]
    mov	pc, r0
.L_data_1:
    .word EffectContext
.L_data_2:
    .word EffectContext_handler_step
.L_data_3:
    .word .L_data_4
.L_data_4:
    .word .L_loc_12
    .word .L_loc_11
    .word .L_loc_10
    .word .L_loc_9
    .word .L_loc_5
    .word .L_loc_4
.L_loc_4:
    ldr	r0, .L_data_5
    add	r1, r2, r0
    movs	r0, #0
    strb	r0, [r1, #0]
    ldr	r0, .L_data_6
    add	r1, r2, r0
    ldrb	r0, [r1, #0]
    sub	r0, #1
    strb	r0, [r1, #0]
.L_loc_5:
    add	r0, r6, #0
    add	r1, r3, #0
    bl	ConditionCanActivate
    cmp	r0, #0
    bne	.L_loc_6
    b	.L_loc_14
.L_loc_6:
    ldrb	r1, [r6, #0]
    lsl	r0, r1, #31
    lsr	r0, r0, #31
    bl	CountEmptyFieldSlots
    cmp	r0, #0
    bne	.L_loc_7
    b	.L_loc_14
.L_loc_7:
    ldrb	r2, [r6, #0]
    lsl	r0, r2, #31
    lsr	r0, r0, #31
    ldr	r5, .L_data_7
    ldr	r4, .L_data_8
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
    ldr	r3, .L_data_9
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
    bne	.L_loc_8
    b	.L_loc_14
.L_loc_8:
    ldr	r1, .L_data_10
    movs	r0, #236
    lsl	r0, r0, #6
    add	r2, r1, r0
    mov	r0, sp
    bl	ReplaceStringInTemplate2
    mov	r0, sp
    bl	AskYesOrNoQuestion
    movs	r0, #126
    b	.L_loc_15
    .hword 0x0000
.L_data_5:
    .word EffectContext_unk_7C7
.L_data_6:
    .word EffectContext_handler_step
.L_data_7:
    .word card_number_to_id
.L_data_8:
    .word Duelist
.L_data_9:
    .word DUELIST_SIZE
.L_data_10:
    .word str_will_you_special_summon_5_s_7_monster_to
.L_loc_9:
    ldr	r0, .L_data_11
    ldr	r1, .L_data_12
    add	r0, r0, r1
    ldrh	r0, [r0, #0]
    cmp	r0, #0
    beq	.L_loc_14
    ldr	r0, .L_data_13
    bl	AskQuestion
    movs	r0, #125
    b	.L_loc_15
    .hword 0x0000
.L_data_11:
    .word PromptState
.L_data_12:
    .word PromptState_answer
.L_data_13:
    .word str_select_monster_in_the_list_to_special_su
.L_loc_10:
    ldrb	r2, [r6, #0]
    lsl	r0, r2, #31
    lsr	r0, r0, #31
    ldr	r5, .L_data_14
    ldr	r4, .L_data_15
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
    ldr	r3, .L_data_16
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
    movs	r0, #124
    b	.L_loc_15
    .hword 0x0000
.L_data_14:
    .word card_number_to_id
.L_data_15:
    .word Duelist
.L_data_16:
    .word DUELIST_SIZE
.L_loc_11:
    ldrb	r6, [r6, #0]
    lsl	r0, r6, #31
    lsr	r0, r0, #31
    ldr	r1, .L_data_17
    ldr	r1, [r1, #36]
    lsl	r1, r1, #13
    lsr	r1, r1, #24
    movs	r2, #1
    movs	r3, #0
    bl	RecordMonsterSet
    movs	r0, #123
    b	.L_loc_15
    .hword 0x0000   @ pad
.L_data_17:
    .word DuelState
.L_loc_12:
    movs	r0, #1
    ldrb	r6, [r6, #0]
    and	r0, r6
    movs	r1, #36
    cmp	r0, #0
    beq	.L_loc_13
    ldr	r1, .L_data_18
.L_loc_13:
    add	r0, r1, #0
    bl	QueueAction
    ldr	r1, .L_data_19
    ldr	r0, .L_data_20
    add	r1, r1, r0
    ldrb	r0, [r1, #0]
    add	r0, #1
    strb	r0, [r1, #0]
    lsl	r0, r0, #24
    lsr	r0, r0, #24
    cmp	r0, #3
    bhi	.L_loc_14
    movs	r0, #127
    b	.L_loc_15
.L_data_18:
    .word 0x00008024
.L_data_19:
    .word EffectContext
.L_data_20:
    .word EffectContext_unk_7C7
.L_loc_14:
    movs	r0, #0
.L_loc_15:
    add	sp, #256
    pop	{r4, r5, r6}
    pop	{r1}
    bx	r1
    .hword 0x0000
