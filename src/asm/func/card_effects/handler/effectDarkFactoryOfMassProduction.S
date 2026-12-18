.file "effectDarkFactoryOfMassProduction.S"
.thumb
EffectDarkFactoryOfMassProduction:
    push	{r4, r5, r6, r7, lr}
    add	r6, r0, #0
    movs	r0, #8
    ldrb	r1, [r6, #2]
    and	r0, r1
    cmp	r0, #0
    bne	.L_skip
    bl	CleanupCardActions
    movs	r5, #0
    add	r7, r6, #0
    add	r7, #9
.L_loop:
    add	r4, r7, r5
    ldrb	r1, [r4, #0]
    add	r0, r6, #0
    bl	CanTargetDarkFactoryOfMassProduction
    cmp	r0, #0
    beq	.L_skip_2
    ldrb	r0, [r4, #0]
    ldrh	r1, [r6, #0]
    lsl	r2, r1, #23
    lsr	r2, r2, #24
    movs	r1, #4
    bl	SendCardToGraveyard
.L_skip_2:
    add	r5, #1
    cmp	r5, #1
    ble	.L_loop
    bl	ProcessCardActions
.L_skip:
    movs	r0, #0
    pop	{r4, r5, r6, r7}
    pop	{r1}
    bx	r1
    .hword 0x0000
