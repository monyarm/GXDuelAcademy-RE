.file "effectCobraJar.S"
.thumb
EffectCobraJar:
    push	{r4, r5, r6, r7, lr}
    add	r4, r0, #0
    movs	r0, #8
    ldrb	r2, [r4, #2]
    and	r0, r2
    cmp	r0, #0
    bne	.L_skip
    ldr	r6, =EffectContext
    ldr	r0, =EffectContext_handler_step
    add	r7, r6, r0
    ldrb	r0, [r7, #0]
    add	r2, r6, #0
    cmp	r0, #127
    beq	.L_skip_2
    cmp	r0, #127
    bgt	.L_skip_3
    cmp	r0, #126
    beq	.L_skip_4
    b	.L_skip
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_3:
    cmp	r0, #128
    bne	.L_skip
    add	r0, r4, #0
    bl	ConditionCanActivate
    cmp	r0, #0
    beq	.L_skip
    ldrb	r1, [r4, #0]
    lsl	r0, r1, #31
    lsr	r0, r0, #31
    movs	r5, #1
    sub	r0, r5, r0
    bl	CountEmptyFieldSlots
    cmp	r0, #0
    ble	.L_skip
    ldr	r2, =0x000007C7
    add	r0, r6, r2
    strb	r5, [r0, #0]
    ldrb	r0, [r7, #0]
    sub	r0, #1
    strb	r0, [r7, #0]
    add	r2, r6, #0
.L_skip_2:
    ldr	r0, =0x000007C7
    add	r5, r2, r0
    ldrb	r0, [r5, #0]
    cmp	r0, #0
    beq	.L_skip
    ldrb	r4, [r4, #0]
    lsl	r1, r4, #31
    lsr	r0, r1, #31
    add	r1, r0, #0
    movs	r2, #7
    bl	F_0806CB30
    cmp	r0, #0
    bne	.L_skip_5
    b	.L_skip
    .ltorg
.L_skip_4:
    ldr	r1, =EffectContext_unk_7C7
    add	r0, r6, r1
    ldrb	r0, [r0, #0]
    cmp	r0, #0
    beq	.L_skip
    movs	r0, #127
    b	.L_return
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_5:
    ldrb	r0, [r5, #0]
    sub	r0, #1
    strb	r0, [r5, #0]
    movs	r0, #126
    b	.L_return
.L_skip:
    movs	r0, #0
.L_return:
    pop	{r4, r5, r6, r7}
    pop	{r1}
    bx	r1
    .hword 0x0000
