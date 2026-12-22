.file "effectAgido.S"
.thumb
EffectAgido:
    push	{r4, r5, r6, lr}
    add	r6, r0, #0
    add	r2, r1, #0
    movs	r0, #8
    ldrb	r1, [r6, #2]
    and	r0, r1
    cmp	r0, #0
    beq	.L_skip
    b	.L_skip_2
.L_skip:
    ldr	r0, =EffectContext
    ldr	r1, =EffectContext_handler_step
    add	r0, r0, r1
    ldrb	r0, [r0, #0]
    sub	r0, #124
    cmp	r0, #4
    bls	.L_skip_3
    b	.L_skip_2
.L_skip_3:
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
.L_case_5:
    add	r0, r6, #0
    add	r1, r2, #0
    bl	ConditionAgido
    cmp	r0, #0
    bne	.L_skip_4
    b	.L_skip_2
.L_skip_4:
    bl	Random
    movs	r1, #6
    bl	__modsi3
    add	r0, #1
    strb	r0, [r6, #9]
    movs	r0, #1
    ldrb	r1, [r6, #0]
    and	r0, r1
    movs	r2, #11
    cmp	r0, #0
    beq	.L_skip_5
    ldr	r2, =0x0000800B
.L_skip_5:
    ldrb	r1, [r6, #9]
    add	r0, r2, #0
    bl	QueueActionParam
    ldrb	r1, [r6, #0]
    lsl	r0, r1, #31
    lsr	r0, r0, #31
    ldr	r1, =0x000014F6
    ldrb	r2, [r6, #9]
    bl	CountEffectCandidates
    cmp	r0, #0
    ble	.L_skip_6
    movs	r0, #127
    b	.L_return
    .ltorg
.L_skip_6:
    ldr	r2, =str_there_is_no_card_you_can_special_summon
    lsl	r1, r2, #16
    lsr	r1, r1, #16
    lsr	r2, r2, #16
    movs	r0, #4
    bl	QueueActionParams
    b	.L_skip_2
    .ltorg
.L_case_4:
    movs	r0, #1
    ldrb	r1, [r6, #0]
    and	r0, r1
    cmp	r0, #0
    beq	.L_skip_7
    ldr	r3, =Duelist
    ldrh	r0, [r6, #0]
    lsl	r2, r0, #23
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
    ldrh	r1, [r1, #36]
    lsl	r0, r1, #17
    lsr	r0, r0, #17
    ldrb	r1, [r6, #9]
    bl	F_08072ECC
    cmp	r0, #0
    beq	.L_skip_2
    movs	r0, #124
    b	.L_return
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_7:
    ldr	r0, =str_will_you_special_summon_a_monster_to_the
    bl	AskYesOrNoQuestion
    movs	r0, #126
    b	.L_return
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_case_3:
    ldr	r0, =PromptState
    ldr	r1, =PromptState_answer
    add	r0, r0, r1
    ldrh	r0, [r0, #0]
    cmp	r0, #0
    beq	.L_skip_2
    ldr	r0, =str_select_monster_in_the_list_to_special_su_3
    .ifdef REGION_JP
    bl	AskYesOrNoQuestion
    .else
    bl	AskQuestion
    .endif
    movs	r0, #125
    b	.L_return
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_case_2:
    ldrb	r1, [r6, #0]
    lsl	r0, r1, #31
    lsr	r0, r0, #31
    ldr	r5, =card_number_to_id
    ldr	r4, =Duelist
    ldrh	r1, [r6, #0]
    lsl	r3, r1, #23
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
    ldrb	r3, [r6, #9]
    movs	r1, #18
    bl	FusionSummonDialogue
    movs	r0, #124
    b	.L_return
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
    movs	r0, #123
    b	.L_return
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_2:
    movs	r0, #0
.L_return:
    pop	{r4, r5, r6}
    pop	{r1}
    bx	r1
