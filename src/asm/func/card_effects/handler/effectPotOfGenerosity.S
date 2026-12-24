.file "effectPotOfGenerosity.S"
.thumb
EffectPotOfGenerosity:
    push	{r4, r5, lr}
    sub	sp, #256
    add	r4, r0, #0
    movs	r0, #8
    ldrb	r2, [r4, #2]
    and	r0, r2
    cmp	r0, #0
    bne	.L_skip
    ldr	r0, =EffectContext
    ldr	r3, =EffectContext_handler_step
    add	r0, r0, r3
    ldrb	r0, [r0, #0]
    cmp	r0, #127
    beq	.L_skip_2
    cmp	r0, #127
    bgt	.L_skip_3
    cmp	r0, #126
    beq	.L_skip_4
    b	.L_skip_5
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_3:
    cmp	r0, #128
    bne	.L_skip_5
    add	r0, r4, #0
    bl	ConditionPotOfGenerosity
    lsl	r0, r0, #16
    cmp	r0, #0
    beq	.L_skip
    ldr	r1, =str_select_6_d_7_cards_in_your_hand_to_retur
    mov	r0, sp
    movs	r2, #2
    bl	ReplaceNumberInTemplate
    mov	r0, sp
    bl	AskQuestion
    movs	r0, #127
    b	.L_skip_6
    .ltorg
.L_skip_2:
    movs	r0, #5
    movs	r1, #0
    bl	StartEffectCardList
    ldr	r4, =DuelState + 0x24
    movs	r0, #0
    movs	r1, #2
    add	r2, r4, #0
    movs	r3, #1
    bl	InitCardListScreen
    add	r2, r4, #0
    sub	r2, #36
    movs	r0, #63
    ldrb	r1, [r2, #31]
    and	r0, r1
    strb	r0, [r2, #31]
    sub	r4, #4
    movs	r0, #4
    neg	r0, r0
    ldrb	r3, [r4, #0]
    and	r0, r3
    strb	r0, [r4, #0]
    movs	r0, #16
    neg	r0, r0
    ldrb	r1, [r2, #0]
    and	r0, r1
    movs	r1, #2
    orr	r0, r1
    strb	r0, [r2, #0]
    movs	r0, #126
    b	.L_skip_6
    .ltorg
.L_skip_4:
    bl	CleanupCardActions
    movs	r5, #0
    b	.L_skip_7
.L_loop:
    ldr	r1, =DuelState
    lsl	r0, r5, #2
    add	r0, r0, r1
    ldr	r0, [r0, #36]
    lsl	r0, r0, #13
    lsr	r0, r0, #24
    ldrb	r2, [r4, #0]
    lsl	r1, r2, #31
    lsr	r1, r1, #31
    lsl	r1, r1, #15
    movs	r2, #16
    orr	r1, r2
    ldrh	r3, [r4, #0]
    lsl	r2, r3, #23
    lsr	r2, r2, #24
    bl	SendCardToGraveyard
    add	r5, #1
.L_skip_7:
    ldr	r0, =CardListParams
    ldrh	r0, [r0, #0]
    lsl	r0, r0, #21
    lsr	r0, r0, #22
    cmp	r5, r0
    blt	.L_loop
    bl	ProcessCardActions
    movs	r0, #125
    b	.L_skip_6
    .ltorg
.L_skip_5:
    movs	r0, #1
    ldrb	r4, [r4, #0]
    and	r0, r4
    movs	r1, #36
    cmp	r0, #0
    beq	.L_skip_8
    ldr	r1, =0x00008024
.L_skip_8:
    add	r0, r1, #0
    bl	QueueAction
.L_skip:
    movs	r0, #0
.L_skip_6:
    add	sp, #256
    pop	{r4, r5}
    pop	{r1}
    bx	r1
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
