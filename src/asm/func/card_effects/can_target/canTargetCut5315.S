.file "canTargetCut5315.S"
.thumb
CanTargetCut5315:
@ used only by cut card 5315 (Double Snare); names from the Konami card id (YGOPRODeck)
    push	{r4, r5, r6, lr}
    lsl	r1, r1, #16
    lsl	r0, r1, #8
    lsr	r6, r0, #24
    lsr	r5, r1, #24
    add	r0, r6, #0
    add	r1, r5, #0
    bl	GetMonsterCardNumber
    lsl	r0, r0, #16
    lsr	r4, r0, #16
    ldr	r0, =card_total_number
    ldrh	r0, [r0, #0]
    cmp	r4, r0
    bhi	.L_skip_3
    cmp	r4, #0
    beq	.L_skip_3
    add	r0, r6, #0
    add	r1, r5, #0
    bl	IsMonsterFaceUp
    cmp	r0, #0
    beq	.L_skip_3
    ldr	r1, =card_number_to_id
    lsl	r0, r4, #1
    add	r0, r0, r1
    ldrh	r1, [r0, #0]
    ldr	r0, =CARD_ROYAL_DECREE
    cmp	r1, r0
    beq	.L_skip_4
    cmp	r1, r0
    bgt	.L_skip_5
    sub	r0, #108
    cmp	r1, r0
    beq	.L_skip_4
    b	.L_skip_3
    .ltorg
.L_skip_5:
    ldr	r0, =CARD_ORD_5338
    cmp	r1, r0
    beq	.L_skip_4
    add	r0, #4
    cmp	r1, r0
    bne	.L_skip_3
.L_skip_4:
    movs	r0, #1
    b	.L_return_2
    .ltorg
.L_skip_3:
    movs	r0, #0
.L_return_2:
    pop	{r4, r5, r6}
    pop	{r1}
    bx	r1
