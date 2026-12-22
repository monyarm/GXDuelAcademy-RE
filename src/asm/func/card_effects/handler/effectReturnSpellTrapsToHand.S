.file "effectReturnSpellTrapsToHand.S"
.thumb
EffectReturnSpellTrapsToHand:
    push	{r4, r5, r6, r7, lr}
    mov	r7, r9
    mov	r6, r8
    push	{r6, r7}
    add	r7, r0, #0
    movs	r0, #8
    ldrb	r1, [r7, #2]
    and	r0, r1
    cmp	r0, #0
    bne	.L_skip
    bl	CleanupCardActions
    movs	r1, #0
    ldr	r0, =Duelist
    mov	r9, r0
.L_loop_2:
    add	r0, r1, #1
    mov	r8, r0
    movs	r0, #11
    mul	r1, r0
    ldr	r0, =TargetSelect - Duelist
    add	r0, r9
    add	r5, r1, r0
    movs	r6, #10
.L_loop:
    ldrb	r4, [r5, #0]
    cmp	r4, #255
    beq	.L_skip_2
    add	r0, r7, #0
    add	r1, r4, #0
    bl	CallCanTarget
    cmp	r0, #0
    beq	.L_skip_2
.ifndef REGION_JP
    add	r0, r4, #0
    movs	r1, #33
    bl	TestCardFlagAt
    lsl	r0, r0, #16
    cmp	r0, #0
    bne	.L_skip_2
.endif
    ldrh	r1, [r7, #0]
    lsl	r2, r1, #23
    lsr	r2, r2, #24
    add	r0, r4, #0
    movs	r1, #4
    bl	SendCardToGraveyard
.L_skip_2:
    add	r5, #1
    sub	r6, #1
    cmp	r6, #0
    bge	.L_loop
    mov	r1, r8
    cmp	r1, #1
    ble	.L_loop_2
    bl	ProcessCardActions
.L_skip:
    movs	r0, #0
    pop	{r3, r4}
    mov	r8, r3
    mov	r9, r4
    pop	{r4, r5, r6, r7}
    pop	{r1}
    bx	r1
    .ltorg
