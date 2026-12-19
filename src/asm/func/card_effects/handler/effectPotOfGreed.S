.file "effectPotOfGreed.S"
.thumb
EffectPotOfGreed:
    push	{r4, r5, r6, lr}
    sub	sp, #8
    add	r4, r0, #0
    movs	r0, #8
    ldrb	r1, [r4, #2]
    and	r0, r1
    lsl	r0, r0, #24
    lsr	r6, r0, #24
    cmp	r6, #0
    bne	.L_skip
    ldr	r0, =EffectContext
    ldr	r1, =EffectContext_unk_7C6
    add	r0, r0, r1
    ldrb	r0, [r0, #0]
    cmp	r0, #127
    beq	.L_skip_2
    cmp	r0, #127
    bgt	.L_skip_3
    cmp	r0, #126
    beq	.L_skip_4
    b	.L_skip
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_3:
    cmp	r0, #128
    bne	.L_skip
    ldrb	r4, [r4, #0]
    lsl	r0, r4, #31
    lsr	r0, r0, #31
    movs	r1, #2
    bl	F_0801B28C
    movs	r0, #127
    b	.L_skip_5
.L_skip_2:
    ldr	r0, =CARD_SPIRIT_OF_THE_POT_OF_GREED
    movs	r1, #6
    str	r1, [sp, #0]
    movs	r5, #1
    str	r5, [sp, #4]
    movs	r1, #255
    movs	r2, #3
    movs	r3, #1
    bl	ShowConfirmationPrompt
    cmp	r0, #0
    beq	.L_skip
    add	r0, r5, #0
    ldrb	r4, [r4, #0]
    and	r0, r4
    cmp	r0, #0
    beq	.L_skip_6
    ldr	r0, =Duelist
    ldr	r1, =DUELIST_SIZE + Duelist_hand_count_hi
    add	r0, r0, r1
    ldrh	r0, [r0, #0]
    lsl	r0, r0, #19
    lsr	r0, r0, #25
    cmp	r0, #3
    bls	.L_skip_7
    ldr	r0, =PromptState
    ldr	r1, =PromptState_unk_816_0
    add	r0, r0, r1
    strh	r5, [r0, #0]
    b	.L_skip_8
    .ltorg
.L_skip_7:
    ldr	r0, =PromptState
    ldr	r1, =PromptState_unk_816_0
    add	r0, r0, r1
    strh	r6, [r0, #0]
    b	.L_skip_8
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_6:
    ldr	r0, =str_will_you_draw_again
    bl	AskYesOrNoQuestion
.L_skip_8:
    movs	r0, #126
    b	.L_skip_5
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_4:
    ldr	r0, =PromptState
    ldr	r1, =PromptState_unk_816_0
    add	r0, r0, r1
    ldrh	r0, [r0, #0]
    cmp	r0, #0
    beq	.L_skip
    ldrb	r4, [r4, #0]
    lsl	r0, r4, #31
    lsr	r0, r0, #31
    movs	r1, #1
    bl	F_0801B28C
.L_skip:
    movs	r0, #0
.L_skip_5:
    add	sp, #8
    pop	{r4, r5, r6}
    pop	{r1}
    bx	r1
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
