.file "effectLightOfJudgment.S"
.thumb
EffectLightOfJudgment:
    push	{r4, r5, r6, r7, lr}
    sub	sp, #256
    add	r7, r0, #0
    movs	r0, #8
    ldrb	r1, [r7, #2]
    and	r0, r1
    cmp	r0, #0
    beq	.L_skip
    b	.L_skip_2
.L_skip:
    ldr	r0, =EffectContext
    ldr	r1, =EffectContext_handler_step
    add	r0, r0, r1
    ldrb	r6, [r0, #0]
    cmp	r6, #127
    beq	.L_skip_3
    cmp	r6, #127
    bgt	.L_skip_4
    cmp	r6, #126
    beq	.L_skip_5
    b	.L_skip_2
    .ltorg
.L_skip_4:
    cmp	r6, #128
    bne	.L_skip_2
    ldrb	r1, [r7, #0]
    lsl	r0, r1, #31
    lsr	r0, r0, #31
    ldr	r5, =card_number_to_id
    ldr	r4, =Duelist
    ldrh	r1, [r7, #0]
    lsl	r3, r1, #23
    lsr	r2, r3, #24
    movs	r1, #127
    and	r1, r2
    lsl	r2, r1, #2
    add	r2, r2, r1
    lsl	r2, r2, #4
    lsr	r3, r3, #24
    and	r6, r3
    lsr	r3, r6, #7
    ldr	r1, =DUELIST_SIZE
    mul	r1, r3
    add	r2, r2, r1
    add	r2, r2, r4
    ldrh	r2, [r2, #36]
    lsl	r1, r2, #17
    lsr	r1, r1, #16
    add	r1, r1, r5
    ldrh	r1, [r1, #0]
    ldrb	r2, [r7, #9]
    bl	CountEffectCandidates
    cmp	r0, #0
    bne	.L_skip_6
    ldr	r0, =str_there_is_no_card_that_can_be_the_target
    bl	AskQuestion
    movs	r0, #10
    b	.L_skip_7
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_6:
    ldr	r1, =str_select_6_d_7_of_your_opponents_cards_in
    mov	r0, sp
    movs	r2, #1
    bl	ReplaceNumberInTemplate
    mov	r0, sp
    bl	AskQuestion
    movs	r0, #127
    b	.L_skip_7
    .ltorg
.L_skip_3:
    ldrb	r1, [r7, #0]
    lsl	r0, r1, #31
    lsr	r0, r0, #31
    ldr	r5, =card_number_to_id
    ldr	r4, =Duelist
    ldrh	r7, [r7, #0]
    lsl	r3, r7, #23
    lsr	r1, r3, #24
    and	r1, r6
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
    b	.L_skip_7
    .ltorg
.L_skip_5:
    ldrb	r1, [r7, #0]
    lsl	r0, r1, #31
    lsr	r0, r0, #31
    ldr	r1, =DuelState
    ldr	r1, [r1, #36]
    lsl	r1, r1, #13
    lsr	r1, r1, #24
    ldrh	r7, [r7, #0]
    lsl	r2, r7, #23
    lsr	r2, r2, #24
    bl	MoveCardToGraveyard
    movs	r0, #10
    b	.L_skip_7
    .ltorg
.L_skip_2:
    movs	r0, #0
.L_skip_7:
    add	sp, #256
    pop	{r4, r5, r6, r7}
    pop	{r1}
    bx	r1
    .hword 0x0000
