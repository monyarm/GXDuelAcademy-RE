.file "effectThunderCrash.S"
.thumb
EffectThunderCrash:
    push	{r4, r5, r6, r7, lr}
    add	r5, r0, #0
    movs	r6, #0
    movs	r0, #8
    ldrb	r1, [r5, #2]
    and	r0, r1
    cmp	r0, #0
    bne	.L_skip
    bl	CleanupCardActions
    movs	r4, #0
    ldr	r7, =TargetSelect
.L_loop:
    ldrb	r0, [r5, #0]
    lsl	r2, r0, #31
    lsr	r1, r2, #31
    movs	r0, #11
    mul	r0, r1
    add	r0, r4, r0
    add	r0, r0, r7
    ldrb	r3, [r0, #0]
    cmp	r3, #255
    beq	.L_skip_2
    lsl	r1, r1, #15
    movs	r0, #65
    orr	r1, r0
    ldrh	r0, [r5, #0]
    lsl	r2, r0, #23
    lsr	r2, r2, #24
    add	r0, r3, #0
    bl	SendCardToGraveyard
    add	r6, #1
.L_skip_2:
    add	r4, #1
    cmp	r4, #4
    ble	.L_loop
    bl	ProcessCardActions
    ldrb	r5, [r5, #0]
    lsl	r1, r5, #31
    lsr	r1, r1, #31
    movs	r0, #1
    sub	r0, r0, r1
    lsl	r2, r6, #2
    add	r2, r2, r6
    lsl	r1, r2, #4
    sub	r1, r1, r2
    lsl	r1, r1, #2
    bl	InflictDamage
.L_skip:
    movs	r0, #0
    pop	{r4, r5, r6, r7}
    pop	{r1}
    bx	r1
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
