.file "effectCut5040.S"
.thumb
EffectCut5040:
@ used only by cut card 5040 (Electromagnetic Bagworm); names from the Konami card id (YGOPRODeck)
    push	{r4, r5, r6, r7, lr}
    add	r6, r0, #0
    movs	r0, #8
    ldrb	r1, [r6, #2]
    and	r0, r1
    cmp	r0, #0
    bne	.L_skip
    movs	r0, #15
    ldrb	r1, [r6, #8]
    and	r0, r1
    cmp	r0, #1
    bne	.L_skip
    ldrb	r4, [r6, #9]
    movs	r5, #0
    ldrb	r1, [r6, #0]
    lsl	r0, r1, #31
    lsr	r0, r0, #31
    movs	r1, #0
    bl	FindFreeMonsterZone
    add	r7, r0, #0
    ldrb	r1, [r6, #0]
    lsl	r0, r1, #31
    lsr	r0, r0, #31
    cmp	r4, r0
    beq	.L_skip
    add	r0, r4, #0
    add	r1, r5, #0
    bl	GetMonsterCardNumber
    cmp	r0, #0
    beq	.L_skip
    add	r0, r4, #0
    add	r1, r5, #0
    bl	IsMonsterFaceUp
    cmp	r0, #0
    beq	.L_skip
    movs	r0, #1
    neg	r0, r0
    cmp	r7, r0
    beq	.L_skip
    add	r0, r4, #0
    add	r1, r5, #0
    bl	F_08015A08
    lsl	r0, r0, #16
    lsr	r0, r0, #16
    cmp	r0, #7
    bne	.L_skip
    ldrb	r0, [r6, #0]
    lsl	r4, r0, #31
    lsr	r0, r4, #31
    ldr	r5, =Duelist
    ldrh	r6, [r6, #0]
    lsl	r3, r6, #23
    lsr	r2, r3, #24
    movs	r1, #127
    and	r1, r2
    lsl	r2, r1, #2
    add	r2, r2, r1
    lsl	r2, r2, #4
    lsr	r3, r3, #24
    movs	r1, #128
    and	r1, r3
    lsl	r1, r1, #16
    lsr	r1, r1, #23
    ldr	r3, =DUELIST_SIZE
    mul	r1, r3
    add	r2, r2, r1
    add	r2, r2, r5
    ldrh	r2, [r2, #36]
    lsl	r1, r2, #17
    lsr	r1, r1, #17
    add	r4, r0, #0
    lsl	r2, r7, #24
    lsr	r2, r2, #16
    orr	r2, r4
    movs	r3, #4
    bl	QueueLinkCardOrZone
.L_skip:
    movs	r0, #0
    pop	{r4, r5, r6, r7}
    pop	{r1}
    bx	r1
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
