.file "effectSearchOnSummon.S"
.thumb
EffectSearchOnSummon:
@ name: low confidence, shared by Berfomet; Birdface; Senju of the Thousand Hands; Sonic Bird
    push	{r4, r5, r6, r7, lr}
    mov	r7, r9
    mov	r6, r8
    push	{r6, r7}
    sub	sp, #128
    add	r6, r0, #0
    ldr	r0, =EffectContext
    ldr	r1, =EffectContext_handler_step
    add	r0, r0, r1
    ldrb	r0, [r0, #0]
    sub	r0, #123
    cmp	r0, #5
    bls	.L_skip
    b	.L_skip_2
.L_skip:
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
.L_case_6:
    ldrb	r1, [r6, #0]
    lsl	r0, r1, #31
    lsr	r0, r0, #31
    ldr	r1, =card_number_to_id
    mov	r9, r1
    ldr	r1, =Duelist
    mov	r8, r1
    ldrh	r1, [r6, #0]
    lsl	r3, r1, #23
    lsr	r2, r3, #24
    movs	r4, #127
    add	r1, r4, #0
    and	r1, r2
    lsl	r2, r1, #2
    add	r2, r2, r1
    lsl	r2, r2, #4
    lsr	r3, r3, #24
    movs	r5, #128
    add	r1, r5, #0
    and	r1, r3
    lsl	r1, r1, #16
    lsr	r1, r1, #23
    ldr	r7, =DUELIST_SIZE
    mul	r1, r7
    add	r2, r2, r1
    add	r2, r8
    ldrh	r2, [r2, #36]
    lsl	r1, r2, #17
    lsr	r1, r1, #16
    add	r1, r9
    ldrh	r1, [r1, #0]
    movs	r2, #0
    bl	CountEffectCandidates
    cmp	r0, #0
    bne	.L_skip_3
    b	.L_skip_2
.L_skip_3:
    movs	r0, #1
    ldrb	r1, [r6, #0]
    and	r0, r1
    cmp	r0, #0
    beq	.L_skip_4
    ldrh	r6, [r6, #0]
    lsl	r2, r6, #23
    lsr	r1, r2, #24
    add	r0, r4, #0
    and	r0, r1
    lsl	r1, r0, #2
    add	r1, r1, r0
    lsl	r1, r1, #4
    lsr	r2, r2, #24
    add	r0, r5, #0
    and	r0, r2
    lsl	r0, r0, #16
    lsr	r0, r0, #23
    mul	r0, r7
    add	r1, r1, r0
    add	r1, r8
    ldrh	r1, [r1, #36]
    lsl	r0, r1, #17
    lsr	r0, r0, #17
    movs	r1, #0
    bl	F_08072ECC
    cmp	r0, #0
    bne	.L_skip_5
    b	.L_skip_6
.L_skip_5:
    movs	r0, #125
    b	.L_skip_7
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_4:
    ldrh	r6, [r6, #0]
    lsl	r2, r6, #23
    lsr	r1, r2, #24
    add	r0, r4, #0
    and	r0, r1
    lsl	r1, r0, #2
    add	r1, r1, r0
    lsl	r1, r1, #4
    lsr	r2, r2, #24
    add	r0, r5, #0
    and	r0, r2
    lsl	r0, r0, #16
    lsr	r0, r0, #23
    mul	r0, r7
    add	r1, r1, r0
    add	r1, r8
    ldrh	r1, [r1, #36]
    lsl	r0, r1, #17
    lsr	r0, r0, #16
    add	r0, r9
    ldrh	r1, [r0, #0]
    ldr	r0, =CARD_SENJU_OF_THE_THOUSAND_HANDS
    cmp	r1, r0
    beq	.L_skip_8
    cmp	r1, r0
    bgt	.L_skip_9
    sub	r0, #161
    cmp	r1, r0
    beq	.L_skip_10
    b	.L_skip_11
    .ltorg
.L_skip_9:
    ldr	r0, =CARD_SONIC_BIRD
    cmp	r1, r0
    beq	.L_skip_12
    add	r0, #92
    cmp	r1, r0
    beq	.L_skip_13
    b	.L_skip_11
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_10:
    ldr	r4, =str_will_you_add_1_5_s_7_from_your_deck_to_y
    ldr	r0, =CARD_GAZELLE_THE_KING_OF_MYTHICAL_BEASTS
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
    b	.L_skip_11
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_8:
    ldr	r0, =str_will_you_add_a_ritual_monster_card_from
    bl	AskYesOrNoQuestion
    b	.L_skip_11
    .ltorg
.L_skip_12:
    ldr	r0, =str_will_you_add_a_ritual_spell_card_from_yo
    bl	AskYesOrNoQuestion
    b	.L_skip_11
    .ltorg
.L_skip_13:
    ldr	r4, =str_will_you_add_1_5_s_7_from_your_deck_to_y
    ldr	r0, =CARD_HARPIE_LADY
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
.L_skip_11:
    movs	r0, #127
    b	.L_skip_7
    .ltorg
.L_case_5:
    ldr	r0, =PromptState
    ldr	r1, =PromptState_answer
    add	r0, r0, r1
    ldrh	r0, [r0, #0]
    cmp	r0, #0
    beq	.L_skip_2
    ldr	r0, =str_select_card_in_the_list_to_add_to_your_h
    bl	AskQuestion
    movs	r0, #126
    b	.L_skip_7
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_case_4:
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
    movs	r0, #125
    b	.L_skip_7
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_case_3:
    ldr	r0, =DuelState
    ldr	r1, [r0, #36]
    lsl	r1, r1, #13
    lsr	r1, r1, #24
    movs	r0, #2
    bl	QueueActionParam
    movs	r0, #124
    b	.L_skip_7
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_case_2:
    ldrb	r1, [r6, #0]
    lsl	r0, r1, #31
    lsr	r0, r0, #31
    ldr	r1, =DuelState
    ldr	r1, [r1, #36]
    lsl	r1, r1, #13
    lsr	r1, r1, #24
    ldrh	r6, [r6, #0]
    lsl	r2, r6, #23
    lsr	r2, r2, #24
    bl	MoveCardToHand
.L_skip_6:
    movs	r0, #123
    b	.L_skip_7
    .ltorg
.L_case:
    movs	r0, #1
    ldrb	r6, [r6, #0]
    and	r0, r6
    movs	r1, #36
    cmp	r0, #0
    beq	.L_skip_14
    ldr	r1, =0x00008024
.L_skip_14:
    add	r0, r1, #0
    bl	QueueAction
    movs	r0, #100
    b	.L_skip_7
    .ltorg
.L_skip_2:
    movs	r0, #0
.L_skip_7:
    add	sp, #128
    pop	{r3, r4}
    mov	r8, r3
    mov	r9, r4
    pop	{r4, r5, r6, r7}
    pop	{r1}
    bx	r1
