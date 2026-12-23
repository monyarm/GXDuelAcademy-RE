.file "effectBanishOnBattleDamage.S"
.thumb
EffectBanishOnBattleDamage:
    push	{r4, r5, r6, r7, lr}
    mov	r7, r8
    push	{r7}
    sub	sp, #256
    add	r6, r0, #0
    movs	r0, #8
    ldrb	r1, [r6, #2]
    and	r0, r1
    cmp	r0, #0
    beq	.L_skip
    b	.L_skip_2
.L_skip:
    ldr	r3, =card_number_to_id
    ldr	r4, =Duelist
    ldrh	r5, [r6, #0]
    lsl	r2, r5, #23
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
    add	r1, r1, r4
    ldrh	r1, [r1, #36]
    lsl	r0, r1, #17
    lsr	r0, r0, #16
    add	r0, r0, r3
    ldrh	r1, [r0, #0]
    movs	r0, #164
    lsl	r0, r0, #5
    mov	r8, r3
    mov	ip, r4
    cmp	r1, r0
    beq	.L_skip_3
    ldr	r0, =CARD_DARK_BLADE_THE_DRAGON_KNIGHT
    cmp	r1, r0
    beq	.L_skip_4
    b	.L_skip_5
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_3:
    movs	r7, #2
    b	.L_skip_5
.L_skip_4:
    movs	r7, #3
.L_skip_5:
    ldr	r0, =EffectContext
    ldr	r1, =EffectContext_handler_step
    add	r0, r0, r1
    ldrb	r4, [r0, #0]
    cmp	r4, #126
    beq	.L_skip_6
    cmp	r4, #126
    bgt	.L_skip_7
    cmp	r4, #125
    bne	.L_skip_8
    b	.L_skip_9
.L_skip_8:
    b	.L_skip_2
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_7:
    cmp	r4, #127
    beq	.L_skip_10
    cmp	r4, #128
    beq	.L_skip_11
    b	.L_skip_2
.L_skip_11:
    ldrb	r1, [r6, #0]
    lsl	r0, r1, #31
    lsr	r0, r0, #31
    lsl	r3, r5, #23
    lsr	r2, r3, #24
    movs	r1, #127
    and	r1, r2
    lsl	r2, r1, #2
    add	r2, r2, r1
    lsl	r2, r2, #4
    lsr	r3, r3, #24
    and	r4, r3
    lsr	r3, r4, #7
    ldr	r1, =DUELIST_SIZE
    mul	r1, r3
    add	r2, r2, r1
    add	r2, ip
    ldrh	r2, [r2, #36]
    lsl	r1, r2, #17
    lsr	r1, r1, #16
    add	r1, r8
    ldrh	r1, [r1, #0]
    movs	r2, #0
    bl	CountEffectCandidates
    cmp	r0, #0
    bgt	.L_skip_12
    b	.L_skip_2
.L_skip_12:
    movs	r0, #1
    ldrb	r6, [r6, #0]
    and	r0, r6
    cmp	r0, #0
    beq	.L_skip_13
    bl	CleanupCardActions
    movs	r4, #0
    b	.L_skip_14
    .ltorg
.L_loop:
    add	r0, r4, #0
    bl	GetCardListLocation
    movs	r1, #2
    movs	r2, #255
    bl	SendCardToGraveyard
    add	r4, #1
.L_skip_14:
    cmp	r4, r7
    bge	.L_skip_15
    bl	F_0800B858
    cmp	r4, r0
    blt	.L_loop
    b	.L_skip_15
.L_skip_13:
    ldr	r0, =str_will_you_remove_a_monster_from_your_oppo
    bl	AskYesOrNoQuestion
    movs	r0, #127
    b	.L_skip_16
    .ltorg
.L_skip_10:
    ldr	r0, =PromptState
    ldr	r1, =PromptState_answer
    add	r0, r0, r1
    ldrh	r0, [r0, #0]
    cmp	r0, #0
    beq	.L_skip_2
    ldr	r1, =str_select_up_to_6_d_7_cards_in_the_list_to
    mov	r0, sp
    add	r2, r7, #0
    bl	ReplaceNumberInTemplate
    mov	r0, sp
    bl	AskQuestion
    movs	r0, #126
    b	.L_skip_16
    .ltorg
.L_skip_6:
    ldrb	r6, [r6, #0]
    lsl	r0, r6, #31
    lsr	r0, r0, #31
    lsl	r3, r5, #23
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
    add	r2, ip
    ldrh	r2, [r2, #36]
    lsl	r1, r2, #17
    lsr	r1, r1, #16
    add	r1, r8
    ldrh	r1, [r1, #0]
    movs	r2, #0
    bl	CountEffectCandidates
    ldr	r4, =DuelState + 0x24
    movs	r0, #0
    add	r1, r7, #0
    add	r2, r4, #0
    movs	r3, #4
    bl	InitEffectDialogue
    add	r2, r4, #0
    sub	r2, #36
    movs	r0, #63
    ldrb	r1, [r2, #31]
    and	r0, r1
    strb	r0, [r2, #31]
    sub	r4, #4
    movs	r0, #4
    neg	r0, r0
    ldrb	r1, [r4, #0]
    and	r0, r1
    strb	r0, [r4, #0]
    movs	r0, #16
    neg	r0, r0
    ldrb	r1, [r2, #0]
    and	r0, r1
    movs	r1, #2
    orr	r0, r1
    strb	r0, [r2, #0]
    movs	r0, #125
    b	.L_skip_16
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_9:
    bl	CleanupCardActions
    movs	r4, #0
    ldr	r0, =CardListParams
    ldrh	r0, [r0, #0]
    lsl	r0, r0, #21
    lsr	r0, r0, #22
    cmp	r4, r0
    bge	.L_skip_15
    ldr	r5, =DuelState
.L_loop_2:
    ldr	r0, [r5, #36]
    lsl	r0, r0, #13
    lsr	r0, r0, #24
    movs	r1, #2
    movs	r2, #255
    bl	SendCardToGraveyard
    add	r5, #4
    add	r4, #1
    ldr	r0, =CardListParams
    ldrh	r0, [r0, #0]
    lsl	r0, r0, #21
    lsr	r0, r0, #22
    cmp	r4, r0
    blt	.L_loop_2
.L_skip_15:
    bl	ProcessCardActions
.L_skip_2:
    movs	r0, #0
.L_skip_16:
    add	sp, #256
    pop	{r3}
    mov	r8, r3
    pop	{r4, r5, r6, r7}
    pop	{r1}
    bx	r1
    .ltorg
