.file "effectCut5530.S"
.thumb
EffectCut5530:
@ used only by cut card 5530 (Reasoning); names from the Konami card id (YGOPRODeck)
    push	{lr}
    add	r1, r0, #0
    movs	r0, #8
    ldrb	r2, [r1, #2]
    and	r0, r2
    cmp	r0, #0
    bne	.L_skip_6
    ldr	r0, =EffectContext
    ldr	r2, =EffectContext_handler_step
    add	r0, r0, r2
    ldrb	r0, [r0, #0]
    cmp	r0, #128
    beq	.L_skip_7
.L_skip_6:
    movs	r0, #0
    b	.L_return_2
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_7:
    ldrb	r1, [r1, #0]
    lsl	r1, r1, #31
    lsr	r1, r1, #31
    movs	r0, #1
    sub	r0, r0, r1
    movs	r1, #9
    movs	r2, #0
    movs	r3, #0
    bl	F_08026970
    movs	r0, #127
.L_return_2:
    pop	{r1}
    bx	r1
    .hword 0x0000
