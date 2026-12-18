.file "effectTheLastWarriorFromAnotherPlanet.S"
.thumb
EffectTheLastWarriorFromAnotherPlanet:
    push	{r4, r5, r6, r7, lr}
    add	r6, r0, #0
    bl	CleanupCardActions
    movs	r5, #0
    ldr	r7, =TargetSelect
.L_loop:
    ldrb	r0, [r6, #0]
    lsl	r4, r0, #31
    lsr	r1, r4, #31
    movs	r0, #11
    mul	r0, r1
    add	r0, r5, r0
    add	r0, r0, r7
    ldrb	r3, [r0, #0]
    cmp	r3, #255
    beq	.L_skip
    ldrh	r0, [r6, #0]
    lsl	r2, r0, #23
    lsr	r0, r2, #24
    cmp	r3, r0
    beq	.L_skip
    lsl	r1, r1, #15
    movs	r0, #65
    orr	r1, r0
    lsr	r2, r2, #24
    add	r0, r3, #0
    bl	SendCardToGraveyard
.L_skip:
    add	r5, #1
    cmp	r5, #4
    ble	.L_loop
    bl	ProcessCardActions
    movs	r0, #0
    pop	{r4, r5, r6, r7}
    pop	{r1}
    bx	r1
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
