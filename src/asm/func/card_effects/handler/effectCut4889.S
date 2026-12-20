.file "effectCut4889.S"
.thumb
EffectCut4889:
@ used only by cut card 4889 (Share the Pain); names from the Konami card id (YGOPRODeck)
    push	{r4, r5, lr}
    add	r4, r0, #0
    movs	r0, #8
    ldrb	r1, [r4, #2]
    and	r0, r1
    cmp	r0, #0
    bne	.L_skip
    ldr	r0, =EffectContext
    ldr	r1, =EffectContext_handler_step
    add	r0, r0, r1
    ldrb	r0, [r0, #0]
    cmp	r0, #127
    beq	.L_skip_2
    cmp	r0, #128
    bne	.L_skip
    ldrb	r1, [r4, #0]
    lsl	r0, r1, #31
    lsr	r0, r0, #31
    movs	r5, #1
    sub	r0, r5, r0
    ldrh	r1, [r4, #0]
    lsl	r3, r1, #23
    lsr	r3, r3, #24
    movs	r1, #255
    movs	r2, #3
    bl	F_08010FA4
    cmp	r0, #0
    bne	.L_skip
    ldrb	r1, [r4, #0]
    lsl	r0, r1, #31
    lsr	r0, r0, #31
    sub	r0, r5, r0
    ldrh	r4, [r4, #0]
    lsl	r3, r4, #23
    lsr	r3, r3, #24
    movs	r1, #255
    movs	r2, #3
    bl	F_08026B74
    movs	r0, #127
    b	.L_return
    .ltorg
.L_skip_2:
    movs	r0, #120
    b	.L_return
.L_skip:
    movs	r0, #0
.L_return:
    pop	{r4, r5}
    pop	{r1}
    bx	r1
