.file "effectCut4775.S"
.thumb
EffectCut4775:
@ used only by cut card 4775 (Drill Bug); names from the Konami card id (YGOPRODeck)
    push	{r4, lr}
    sub	sp, #128
    add	r1, r0, #0
    movs	r0, #8
    ldrb	r2, [r1, #2]
    and	r0, r2
    cmp	r0, #0
    bne	.L_skip
    ldr	r0, =EffectContext
    ldr	r2, =EffectContext_handler_step
    add	r0, r0, r2
    ldrb	r0, [r0, #0]
    cmp	r0, #128
    bne	.L_skip
    movs	r2, #1
    add	r0, r2, #0
    ldrb	r1, [r1, #0]
    and	r0, r1
    cmp	r0, #0
    beq	.L_skip_2
    ldr	r0, =PromptState
    ldr	r1, =PromptState_unk_816_0
    add	r0, r0, r1
    strh	r2, [r0, #0]
    movs	r0, #127
    b	.L_skip_3
    .ltorg
.L_skip_2:
    ldr	r4, =str_will_you_place_5_s_7_on_top_of_your_deck
    ldr	r0, =CARD_ORD_4769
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
    b	.L_skip_3
    .ltorg
.L_skip:
    movs	r0, #0
.L_skip_3:
    add	sp, #128
    pop	{r4}
    pop	{r1}
    bx	r1
    .hword 0x0000   @ pad to 4-byte boundary
