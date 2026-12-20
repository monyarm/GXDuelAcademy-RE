.file "effectCut5264.S"
.thumb
EffectCut5264:
@ used only by cut card 5264 (Skull Lair); names from the Konami card id (YGOPRODeck)
    push	{r4, r5, r6, lr}
    add	r1, r0, #0
    movs	r0, #8
    ldrb	r2, [r1, #2]
    and	r0, r2
    cmp	r0, #0
    bne	.L_skip
    movs	r0, #15
    ldrb	r2, [r1, #8]
    and	r0, r2
    cmp	r0, #2
    bne	.L_skip
    ldrb	r5, [r1, #9]
    movs	r4, #0
    add	r0, r5, #0
    add	r1, r4, #0
    bl	GetMonsterCardNumber
    lsl	r0, r0, #16
    lsr	r6, r0, #16
    add	r0, r5, #0
    add	r1, r4, #0
    bl	IsMonsterFaceUp
    cmp	r0, #0
    beq	.L_skip
    cmp	r6, #0
    beq	.L_skip
    add	r0, r5, #0
    add	r1, r4, #0
    bl	F_08015A24
.L_skip:
    movs	r0, #0
    pop	{r4, r5, r6}
    pop	{r1}
    bx	r1
