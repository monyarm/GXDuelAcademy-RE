.file "effectBurningLand.S"
.thumb
EffectBurningLand:
    push	{r4, r5, r6, lr}
    add	r5, r0, #0
    movs	r0, #8
    ldrb	r1, [r5, #2]
    and	r0, r1
    cmp	r0, #0
    bne	.L_skip
    ldr	r6, =PlayerDuelData
    ldr	r1, =UnkRam_0202787E - PlayerDuelData
    add	r0, r6, r1
    ldrb	r1, [r0, #0]
    movs	r0, #28
    and	r0, r1
    cmp	r0, #4
    bne	.L_skip_2
    lsl	r0, r1, #30
    lsr	r0, r0, #31
    movs	r1, #250
    lsl	r1, r1, #1
    bl	F_0801ABF0
    b	.L_skip
    .ltorg
.L_skip_2:
    bl	CleanupCardActions
    movs	r4, #0
    ldr	r0, =UnkRam_0202786A - PlayerDuelData
    add	r6, r6, r0
.L_loop:
    movs	r0, #11
    mul	r0, r4
    add	r0, r0, r6
    ldrb	r3, [r0, #0]
    cmp	r3, #255
    beq	.L_skip_3
    ldrb	r0, [r5, #0]
    lsl	r1, r0, #31
    lsr	r1, r1, #31
    lsl	r1, r1, #15
    movs	r0, #65
    orr	r1, r0
    ldrh	r0, [r5, #0]
    lsl	r2, r0, #23
    lsr	r2, r2, #24
    add	r0, r3, #0
    bl	SendCardToGraveyard
.L_skip_3:
    add	r4, #1
    cmp	r4, #1
    ble	.L_loop
    bl	ProcessCardActions
.L_skip:
    movs	r0, #0
    pop	{r4, r5, r6}
    pop	{r1}
    bx	r1
    .ltorg
