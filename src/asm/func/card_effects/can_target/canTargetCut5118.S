.file "canTargetCut5118.S"
.thumb
CanTargetCut5118:
@ used only by cut card 5118 (De-Fusion); names from the Konami card id (YGOPRODeck)
    push	{r4, r5, r6, lr}
    lsl	r1, r1, #16
    lsl	r0, r1, #8
    lsr	r6, r0, #24
    lsr	r4, r1, #24
    add	r0, r6, #0
    add	r1, r4, #0
    bl	GetMonsterCardNumber
    lsl	r0, r0, #16
    lsr	r5, r0, #16
    cmp	r4, #4
    bgt	.L_skip
    cmp	r5, #0
    beq	.L_skip
    add	r0, r6, #0
    add	r1, r4, #0
    bl	IsMonsterFaceUp
    cmp	r0, #0
    beq	.L_skip
    ldr	r0, =card_stats
    lsl	r1, r5, #2
    add	r1, r1, r0
    ldr	r1, [r1, #0]
    movs	r0, #248
    lsl	r0, r0, #17
    and	r0, r1
    lsr	r0, r0, #20
    cmp	r0, #20
    bhi	.L_skip
    movs	r0, #192
    lsl	r0, r0, #12
    and	r1, r0
    lsr	r0, r1, #18
    cmp	r0, #2
    bne	.L_skip
    movs	r0, #1
    b	.L_return
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip:
    movs	r0, #0
.L_return:
    pop	{r4, r5, r6}
    pop	{r1}
    bx	r1
