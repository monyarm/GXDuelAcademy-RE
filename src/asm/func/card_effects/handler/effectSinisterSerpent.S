.file "effectSinisterSerpent.S"
.thumb
EffectSinisterSerpent:
    push	{r4, r5, r6, lr}
    sub	sp, #128
    add	r6, r0, #0
    ldr	r0, =EffectContext
    ldr	r1, =EffectContext_handler_step
    add	r2, r0, r1
    ldrb	r1, [r2, #0]
    add	r5, r1, #0
    cmp	r5, #127
    beq	.L_skip
    cmp	r5, #127
    bgt	.L_skip_2
    cmp	r5, #126
    beq	.L_skip_3
    b	.L_skip_4
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_2:
    cmp	r5, #128
    bne	.L_skip_4
    ldr	r4, =Duelist
    ldrh	r3, [r6, #0]
    lsl	r2, r3, #23
    lsr	r1, r2, #24
    movs	r3, #127
    add	r0, r3, #0
    and	r0, r1
    lsl	r1, r0, #2
    add	r1, r1, r0
    lsl	r1, r1, #4
    lsr	r2, r2, #24
    and	r5, r2
    lsr	r2, r5, #7
    ldr	r0, =DUELIST_SIZE
    mul	r0, r2
    add	r1, r1, r0
    add	r1, r1, r4
    ldr	r0, [r1, #48]
    lsl	r0, r0, #12
    lsr	r0, r0, #24
    and	r3, r0
    cmp	r3, #13
    bne	.L_skip_4
    movs	r1, #1
    add	r0, r1, #0
    ldrb	r6, [r6, #0]
    and	r0, r6
    cmp	r0, #0
    beq	.L_skip_5
    ldr	r0, =PromptState
    ldr	r2, =PromptState_unk_816_0
    add	r0, r0, r2
    strh	r1, [r0, #0]
    movs	r0, #126
    b	.L_skip_6
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_5:
    ldr	r4, =str_return_5_s_7_in_the_graveyard_to_the_han
    ldr	r0, =CARD_SINISTER_SERPENT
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
    movs	r0, #127
    b	.L_skip_6
    .ltorg
.L_skip:
    ldr	r0, =PromptState
    ldr	r3, =PromptState_unk_816_0
    add	r0, r0, r3
    ldrh	r0, [r0, #0]
    cmp	r0, #0
    beq	.L_skip_4
    sub	r0, r1, #1
    strb	r0, [r2, #0]
.L_skip_3:
    ldrb	r1, [r6, #0]
    lsl	r0, r1, #31
    lsr	r0, r0, #31
    ldrh	r6, [r6, #0]
    lsl	r2, r6, #23
    lsr	r1, r2, #24
    add	r2, r1, #0
    bl	F_08018570
.L_skip_4:
    movs	r0, #0
.L_skip_6:
    add	sp, #128
    pop	{r4, r5, r6}
    pop	{r1}
    bx	r1
    .ltorg
