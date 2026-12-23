.file "effectCut5009.S"
.thumb
EffectCut5009:
@ used only by cut card 5009 (Riryoku); names from the Konami card id (YGOPRODeck)
    push	{r4, r5, r6, r7, lr}
    mov	r7, r8
    push	{r7}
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
    ldrb	r7, [r5, #9]
    movs	r6, #0
    ldrb	r0, [r5, #10]
    mov	r8, r0
    movs	r4, #0
    add	r0, r7, #0
    add	r1, r6, #0
    bl	GetMonsterCardNumber
    cmp	r0, #0
    beq	.L_skip
    add	r0, r7, #0
    add	r1, r6, #0
    bl	IsMonsterFaceUp
    cmp	r0, #0
    beq	.L_skip
    mov	r0, r8
    add	r1, r4, #0
    bl	GetMonsterCardNumber
    cmp	r0, #0
    beq	.L_skip
    mov	r0, r8
    add	r1, r4, #0
    bl	IsMonsterFaceUp
    cmp	r0, #0
    beq	.L_skip
    ldrb	r1, [r5, #0]
    lsl	r4, r1, #31
    lsr	r4, r4, #31
    add	r0, r7, #0
    add	r1, r6, #0
    bl	F_080159E0
    bl	HalfRoundedUp
    add	r1, r0, #0
    ldrb	r2, [r5, #10]
    add	r0, r4, #0
    movs	r3, #9
    bl	QueueLinkCardOrZone
.L_skip:
    movs	r0, #0
    pop	{r3}
    mov	r8, r3
    pop	{r4, r5, r6, r7}
    pop	{r1}
    bx	r1
