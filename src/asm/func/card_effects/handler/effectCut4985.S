.file "effectCut4985.S"
.thumb
EffectCut4985:
@ used only by cut card 4985 (Graverobber); names from the Konami card id (YGOPRODeck)
    add	r1, r0, #0
    movs	r0, #8
    ldrb	r2, [r1, #2]
    and	r0, r2
    cmp	r0, #0
    bne	.L_skip_3
    movs	r0, #15
    ldrb	r1, [r1, #8]
    and	r0, r1
.L_skip_3:
    movs	r0, #0
    bx	lr
    .hword 0x0000   @ pad to 4-byte boundary
