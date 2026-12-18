.file "effectCut5261.S"
.thumb
EffectCut5261:
@ used only by cut card 5261 (Collected Power); names from the Konami card id (YGOPRODeck)
    movs	r1, #8
    ldrb	r0, [r0, #2]
    and	r1, r0
    movs	r0, #0
    bx	lr
    .hword 0x0000   @ pad to 4-byte boundary
