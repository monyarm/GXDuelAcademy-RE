.file "effectCut4503.S"
.thumb
EffectCut4503:
@ used only by cut card 4503 (Yado Karu); names from the Konami card id (YGOPRODeck)
    push	{r4, lr}
    sub	sp, #256
    add	r4, r0, #0
    movs	r0, #8
    ldrb	r1, [r4, #2]
    and	r0, r1
    cmp	r0, #0
    bne	.L_skip
    ldrb	r1, [r4, #0]
    movs	r0, #1
    and	r0, r1
    cmp	r0, #0
    bne	.L_skip
    ldr	r0, =EffectContext
    ldr	r2, =EffectContext_handler_step
    add	r0, r0, r2
    ldrb	r0, [r0, #0]
    cmp	r0, #127
    beq	.L_skip_2
    cmp	r0, #127
    bgt	.L_skip_3
    cmp	r0, #126
    beq	.L_skip_4
    b	.L_skip
    .ltorg
.L_skip_3:
    cmp	r0, #128
    bne	.L_skip
    ldr	r2, =Duelist
    lsl	r0, r1, #31
    lsr	r0, r0, #31
    ldr	r1, =DUELIST_SIZE
    mul	r1, r0
    add	r1, r1, r2
    ldrb	r0, [r1, #27]
    lsr	r2, r0, #7
    movs	r0, #63
    ldrb	r1, [r1, #28]
    and	r0, r1
    lsl	r0, r0, #1
    orr	r0, r2
    cmp	r0, #0
    beq	.L_skip
    ldr	r0, =str_will_you_place_a_card_in_your_hand_at_th
    bl	AskYesOrNoQuestion
    movs	r0, #127
    b	.L_skip_5
    .ltorg
.L_skip_2:
    ldr	r0, =PromptState
    ldr	r1, =PromptState_answer
    add	r0, r0, r1
    ldrh	r0, [r0, #0]
    cmp	r0, #0
    beq	.L_skip
    ldr	r0, =str_select_6_d_7_cards_in_your_hand_to_retur
    bl	AskQuestion
.L_loop:
    movs	r0, #126
    b	.L_skip_5
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_4:
    movs	r0, #1
    bl	PickFieldLocation
    cmp	r0, #0
    beq	.L_loop
    ldr	r0, =Duelist
    ldr	r2, =0x00005668
    add	r0, r0, r2
    ldrb	r1, [r0, #0]
    ldrb	r2, [r4, #0]
    lsl	r0, r2, #31
    lsr	r0, r0, #31
    ldrh	r4, [r4, #0]
    lsl	r3, r4, #23
    lsr	r3, r3, #24
    movs	r2, #0
    bl	ReturnCardToDeck
    movs	r0, #128
    b	.L_skip_5
    .ltorg
.L_skip:
    movs	r0, #0
.L_skip_5:
    add	sp, #256
    pop	{r4}
    pop	{r1}
    bx	r1
    .hword 0x0000   @ pad to 4-byte boundary
