.file "effectCut5246.S"
.thumb
EffectCut5246:
@ used only by cut card 5246 (Spiritualism); names from the Konami card id (YGOPRODeck)
    push	{lr}
    add	r1, r0, #0
    movs	r0, #15
    ldrb	r2, [r1, #8]
    and	r0, r2
    cmp	r0, #1
    bne	.L_skip
    ldrb	r0, [r1, #9]
    movs	r1, #0
    bl	GetMonsterCardNumber
    lsl	r0, r0, #16
.L_skip:
    movs	r0, #0
    pop	{r1}
    bx	r1
    .hword 0x0000
