.file "effectCut4691.S"
.thumb
EffectCut4691:
@ used only by cut card 4691 (Acid Trap Hole); names from the Konami card id (YGOPRODeck)
    push	{r4, lr}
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
    ldrb	r1, [r4, #9]
    add	r0, r4, #0
    bl	CanTargetCut4691
    cmp	r0, #0
    beq	.L_skip
    ldrb	r1, [r4, #0]
    lsl	r0, r1, #31
    lsr	r0, r0, #31
    ldrb	r1, [r4, #9]
    movs	r2, #1
    bl	F_0801A2BC
.L_skip_2:
    ldr	r3, =Duelist
    ldrb	r2, [r4, #9]
    movs	r0, #127
    and	r0, r2
    lsl	r1, r0, #2
    add	r1, r1, r0
    lsl	r1, r1, #4
    movs	r0, #128
    and	r0, r2
    lsl	r0, r0, #24
    lsr	r0, r0, #31
    ldr	r2, =DUELIST_SIZE
    mul	r0, r2
    add	r1, r1, r0
    add	r3, #44
    add	r1, r1, r3
    ldr	r1, [r1, #0]
    movs	r0, #250
    lsl	r0, r0, #3
    cmp	r1, r0
    bls	.L_skip_3
    ldrb	r1, [r4, #0]
    lsl	r0, r1, #31
    lsr	r0, r0, #31
    ldrb	r1, [r4, #9]
    movs	r2, #0
    bl	F_0801A2BC
    b	.L_skip
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_3:
    ldrb	r1, [r4, #0]
    lsl	r0, r1, #31
    lsr	r0, r0, #31
    ldrb	r1, [r4, #9]
    bl	F_0801AAD4
    ldrb	r1, [r4, #0]
    lsl	r0, r1, #31
    lsr	r0, r0, #31
    ldrb	r1, [r4, #9]
    ldrh	r4, [r4, #0]
    lsl	r2, r4, #23
    lsr	r2, r2, #24
    bl	DestroyCard
.L_skip:
    movs	r0, #0
    pop	{r4}
    pop	{r1}
    bx	r1
    .hword 0x0000   @ pad to 4-byte boundary
