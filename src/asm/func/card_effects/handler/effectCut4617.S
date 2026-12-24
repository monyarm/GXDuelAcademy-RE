.file "effectCut4617.S"
.thumb
EffectCut4617:
@ used only by cut card 4617 (Hiro's Shadow Scout); names from the Konami card id (YGOPRODeck)
    push	{r4, r5, r6, r7, lr}
    add	r5, r0, #0
    ldr	r6, =Duelist
    movs	r4, #1
    ldr	r3, =DUELIST_SIZE
    movs	r0, #8
    ldrb	r1, [r5, #2]
    and	r0, r1
    cmp	r0, #0
    bne	.L_skip
    ldr	r0, =EffectContext
    ldr	r1, =EffectContext_handler_step
    add	r2, r0, r1
    ldrb	r1, [r2, #0]
    cmp	r1, #127
    beq	.L_skip_2
    cmp	r1, #128
    bne	.L_skip
    ldr	r1, =EffectContext_handler_counter
    add	r0, r0, r1
    movs	r1, #3
    strb	r1, [r0, #0]
    ldrb	r0, [r2, #0]
    sub	r0, #1
    strb	r0, [r2, #0]
.L_skip_2:
    ldrb	r0, [r5, #0]
    lsl	r2, r0, #31
    lsr	r0, r2, #31
    sub	r0, r4, r0
    mul	r0, r3
    add	r0, r0, r6
    ldrh	r0, [r0, #28]
    lsl	r0, r0, #19
    lsr	r0, r0, #25
    cmp	r0, #0
    beq	.L_skip
    lsr	r0, r2, #31
    sub	r0, r4, r0
    mul	r0, r3
    add	r0, r7, r0
    ldr	r4, =Duelist_deck
    add	r1, r6, r4
    add	r0, r0, r1
    ldrb	r4, [r0, #0]
    movs	r1, #127
    and	r1, r4
    lsl	r0, r1, #2
    add	r0, r0, r1
    lsl	r0, r0, #4
    lsr	r1, r4, #7
    mul	r1, r3
    add	r0, r0, r1
    add	r0, r0, r6
    ldrh	r0, [r0, #36]
    lsl	r0, r0, #17
    ldr	r1, =card_stats
    lsr	r0, r0, #15
    add	r0, r0, r1
    ldr	r0, [r0, #0]
    movs	r1, #248
    lsl	r1, r1, #17
    and	r0, r1
    lsr	r0, r0, #20
    cmp	r0, #22
    bne	.L_skip_3
    lsr	r0, r2, #31
    add	r1, r4, #0
    bl	QueueShowCardToGraveyard
    ldrb	r1, [r5, #0]
    lsl	r0, r1, #31
    lsr	r0, r0, #31
    ldrh	r5, [r5, #0]
    lsl	r2, r5, #23
    lsr	r2, r2, #24
    add	r1, r4, #0
    bl	MoveCardToGraveyard
    b	.L_skip
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_3:
    lsr	r0, r2, #31
    add	r1, r4, #0
    bl	QueueShowDeckTopCard
    ldrb	r1, [r5, #0]
    lsl	r0, r1, #31
    lsr	r0, r0, #31
    ldrh	r5, [r5, #0]
    lsl	r2, r5, #23
    lsr	r2, r2, #24
    add	r1, r4, #0
    bl	MoveCardToHand
.L_skip:
    movs	r0, #0
    pop	{r4, r5, r6, r7}
    pop	{r1}
    bx	r1
    .hword 0x0000   @ pad to 4-byte boundary
