.file "effectEnchantedArrow.S"
.thumb
EffectEnchantedArrow:
    push	{r4, r5, r6, r7, lr}
    mov	r7, r9
    mov	r6, r8
    push	{r6, r7}
    add	r5, r0, #0
    movs	r0, #8
    ldrb	r1, [r5, #2]
    and	r0, r1
    cmp	r0, #0
    bne	.L_skip
    bl	CleanupCardActions
    movs	r7, #0
    movs	r6, #5
    movs	r0, #1
    mov	r8, r0
    ldr	r1, =TargetSelect
    mov	r9, r1
.L_loop:
    ldrb	r1, [r5, #0]
    lsl	r0, r1, #31
    lsr	r0, r0, #31
    mov	r1, r8
    sub	r0, r1, r0
    movs	r1, #11
    mul	r0, r1
    add	r0, r6, r0
    add	r0, r9
    ldrb	r4, [r0, #0]
    cmp	r4, #255
    beq	.L_skip_2
    add	r0, r5, #0
    add	r1, r4, #0
    bl	CanTargetEnchantedArrow
    cmp	r0, #0
    beq	.L_skip_2
    ldrb	r1, [r5, #0]
    lsl	r0, r1, #31
    lsr	r0, r0, #31
    mov	r1, r8
    and	r1, r0
    lsl	r1, r1, #15
    movs	r0, #65
    orr	r1, r0
    ldrh	r0, [r5, #0]
    lsl	r2, r0, #23
    lsr	r2, r2, #24
    add	r0, r4, #0
    bl	SendCardToGraveyard
    add	r7, #1
.L_skip_2:
    add	r6, #1
    cmp	r6, #10
    ble	.L_loop
    bl	ProcessCardActions
    ldrb	r5, [r5, #0]
    lsl	r1, r5, #31
    lsr	r1, r1, #31
    movs	r0, #1
    sub	r0, r0, r1
    lsl	r1, r7, #5
    sub	r1, r1, r7
    lsl	r1, r1, #2
    add	r1, r1, r7
    lsl	r1, r1, #2
    bl	InflictDamage
.L_skip:
    movs	r0, #0
    pop	{r3, r4}
    mov	r8, r3
    mov	r9, r4
    pop	{r4, r5, r6, r7}
    pop	{r1}
    bx	r1
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
