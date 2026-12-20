.file "effectCut6135.S"
.thumb
EffectCut6135:
@ used only by cut card 6135 (The Graveyard in the Fourth Dimension); names from the Konami card id (YGOPRODeck)
    push	{r4, r5, r6, lr}
    add	r5, r0, #0
    movs	r0, #8
    ldrb	r1, [r5, #2]
    and	r0, r1
    cmp	r0, #0
    bne	.L_skip
    movs	r0, #15
    ldrb	r1, [r5, #8]
    and	r0, r1
    cmp	r0, #2
    bne	.L_skip
    bl	CleanupCardActions
    movs	r4, #0
    add	r6, r5, #0
    add	r6, #9
.L_loop:
    add	r0, r6, r4
    ldrb	r0, [r0, #0]
    ldrh	r1, [r5, #0]
    lsl	r2, r1, #23
    lsr	r2, r2, #24
    movs	r1, #16
    bl	SendCardToGraveyard
    add	r4, #1
    cmp	r4, #1
    ble	.L_loop
    bl	ProcessCardActions
    movs	r0, #1
    ldrb	r5, [r5, #0]
    and	r0, r5
    movs	r1, #36
    cmp	r0, #0
    beq	.L_skip_2
    ldr	r1, =0x00008024
.L_skip_2:
    add	r0, r1, #0
    bl	QueueAction
.L_skip:
    movs	r0, #0
    pop	{r4, r5, r6}
    pop	{r1}
    bx	r1
    .ltorg
