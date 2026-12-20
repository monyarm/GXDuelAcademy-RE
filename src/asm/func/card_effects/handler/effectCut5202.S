.file "effectCut5202.S"
.thumb
EffectCut5202:
@ used only by cut card 5202 (Fairy Guardian); names from the Konami card id (YGOPRODeck)
    push	{lr}
    add	r1, r0, #0
    ldr	r0, =EffectContext
    ldr	r2, =EffectContext_handler_step
    add	r0, r0, r2
    ldrb	r0, [r0, #0]
    cmp	r0, #127
    beq	.L_skip
    cmp	r0, #127
    bgt	.L_skip_2
    cmp	r0, #126
    beq	.L_skip_3
    b	.L_skip_4
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_2:
    cmp	r0, #128
    bne	.L_skip_4
    ldrb	r1, [r1, #0]
    lsl	r0, r1, #31
    lsr	r0, r0, #31
    ldr	r1, =0x00001452
    movs	r2, #0
    bl	CountEffectCandidates
    cmp	r0, #0
    beq	.L_skip_4
    ldr	r0, =str_select_spell_card_to_return_to_the_deck
    bl	AskQuestion
    movs	r0, #127
    b	.L_return
    .ltorg
.L_skip:
    ldrb	r1, [r1, #0]
    lsl	r0, r1, #31
    lsr	r0, r0, #31
    ldr	r2, =0x00001452
    movs	r1, #18
    movs	r3, #0
    bl	FusionSummonDialogue
    movs	r0, #126
    b	.L_return
    .ltorg
.L_skip_3:
    movs	r0, #120
    b	.L_return
.L_skip_4:
    movs	r0, #0
.L_return:
    pop	{r1}
    bx	r1
    .hword 0x0000
