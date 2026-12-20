.file "effectCut5218.S"
.thumb
EffectCut5218:
@ used only by cut card 5218 (Exchange); names from the Konami card id (YGOPRODeck)
    push	{lr}
    add	r1, r0, #0
    movs	r0, #8
    ldrb	r2, [r1, #2]
    and	r0, r2
    cmp	r0, #0
    bne	.L_skip
    ldr	r0, =EffectContext
    ldr	r2, =EffectContext_handler_step
    add	r0, r0, r2
    ldrb	r0, [r0, #0]
    cmp	r0, #127
    beq	.L_skip_2
    cmp	r0, #127
    bgt	.L_skip_3
    cmp	r0, #126
    beq	.L_skip_4
    b	.L_skip
    .ltorg
.L_skip_3:
    cmp	r0, #128
    bne	.L_skip
    ldrb	r1, [r1, #0]
    lsl	r0, r1, #31
    lsr	r0, r0, #31
    movs	r1, #6
    movs	r2, #0
    movs	r3, #0
    bl	SetTargetSelectRequest
    movs	r0, #127
    b	.L_return
.L_skip_2:
    ldr	r0, =Duelist
    ldr	r2, =UnkRam_020278A6 - Duelist
    add	r0, r0, r2
    ldrh	r0, [r0, #0]
    strb	r0, [r1, #9]
    ldrb	r1, [r1, #0]
    lsl	r1, r1, #31
    lsr	r1, r1, #31
    movs	r0, #1
    sub	r0, r0, r1
    movs	r1, #6
    movs	r2, #0
    movs	r3, #0
    bl	SetTargetSelectRequest
    movs	r0, #126
    b	.L_return
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_4:
    ldr	r0, =Duelist
    ldr	r2, =UnkRam_020278A6 - Duelist
    add	r0, r0, r2
    ldrh	r0, [r0, #0]
    strb	r0, [r1, #10]
    movs	r0, #100
    b	.L_return
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip:
    movs	r0, #0
.L_return:
    pop	{r1}
    bx	r1
    .hword 0x0000
