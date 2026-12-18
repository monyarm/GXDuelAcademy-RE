.file "effectGuardianSphinx.S"
.thumb
EffectGuardianSphinx:
    push	{r4, r5, r6, r7, lr}
    add	r4, r0, #0
    add	r2, r1, #0
    movs	r0, #8
    ldrb	r1, [r4, #2]
    and	r0, r1
    cmp	r0, #0
    bne	.L_skip_4
    ldr	r0, [r4, #0]
    movs	r1, #252
    lsl	r1, r1, #11
    and	r0, r1
    movs	r1, #224
    lsl	r1, r1, #8
    cmp	r0, r1
    beq	.L_skip_5
    add	r0, r4, #0
    add	r1, r2, #0
    bl	EffectTurnFaceDown
    lsl	r0, r0, #16
    lsr	r0, r0, #16
    b	.L_return_2
.L_skip_5:
    bl	CleanupCardActions
    movs	r5, #0
    movs	r6, #1
    ldr	r7, =TargetSelect
.L_loop:
    ldrb	r0, [r4, #0]
    lsl	r2, r0, #31
    lsr	r0, r2, #31
    sub	r0, r6, r0
    movs	r1, #11
    mul	r0, r1
    add	r0, r5, r0
    add	r0, r0, r7
    ldrb	r3, [r0, #0]
    cmp	r3, #255
    beq	.L_skip_6
    movs	r0, #127
    and	r0, r3
    sub	r0, #100
    cmp	r0, #26
    bhi	.L_skip_7
    lsr	r0, r2, #31
    add	r1, r6, #0
    and	r1, r0
    lsl	r1, r1, #15
    orr	r1, r6
    ldrh	r0, [r4, #0]
    lsl	r2, r0, #23
    lsr	r2, r2, #24
    add	r0, r3, #0
    bl	SendCardToGraveyard
    b	.L_skip_6
    .ltorg
.L_skip_7:
    lsr	r0, r2, #31
    add	r1, r6, #0
    and	r1, r0
    lsl	r1, r1, #15
    movs	r0, #4
    orr	r1, r0
    ldrh	r0, [r4, #0]
    lsl	r2, r0, #23
    lsr	r2, r2, #24
    add	r0, r3, #0
    bl	SendCardToGraveyard
.L_skip_6:
    add	r5, #1
    cmp	r5, #4
    ble	.L_loop
    bl	ProcessCardActions
.L_skip_4:
    movs	r0, #0
.L_return_2:
    pop	{r4, r5, r6, r7}
    pop	{r1}
    bx	r1
    .hword 0x0000
