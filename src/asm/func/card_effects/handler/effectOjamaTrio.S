.file "effectOjamaTrio.S"
.thumb
EffectOjamaTrio:
    push	{r4, lr}
    add	r2, r0, #0
    movs	r0, #8
    ldrb	r1, [r2, #2]
    and	r0, r1
    cmp	r0, #0
    bne	.L_skip
    ldr	r0, =EffectContext
    ldr	r1, =EffectContext_handler_step
    add	r3, r0, r1
    ldrb	r1, [r3, #0]
    add	r4, r0, #0
    cmp	r1, #127
    beq	.L_skip_2
    cmp	r1, #127
    bgt	.L_skip_3
    cmp	r1, #126
    beq	.L_skip_4
    b	.L_skip
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_3:
    cmp	r1, #128
    bne	.L_skip
    ldr	r1, =0x000007C7
    add	r0, r0, r1
    movs	r1, #3
    strb	r1, [r0, #0]
    ldrb	r0, [r3, #0]
    sub	r0, #1
    strb	r0, [r3, #0]
.L_skip_2:
    ldr	r0, =0x000007C7
    add	r4, r4, r0
    ldrb	r0, [r4, #0]
    cmp	r0, #0
    beq	.L_skip
    ldrb	r2, [r2, #0]
    lsl	r2, r2, #31
    lsr	r0, r2, #31
    add	r2, r0, #0
    movs	r1, #1
    sub	r1, r1, r2
    movs	r2, #11
    movs	r3, #1
    bl	SummonTokenInPosition
    cmp	r0, #0
    bne	.L_skip_5
    b	.L_skip
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_4:
    ldr	r1, =0x000007C7
    add	r0, r0, r1
    ldrb	r0, [r0, #0]
    cmp	r0, #0
    beq	.L_skip
    movs	r0, #127
    b	.L_return
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_5:
    ldrb	r0, [r4, #0]
    sub	r0, #1
    strb	r0, [r4, #0]
    movs	r0, #126
    b	.L_return
.L_skip:
    movs	r0, #0
.L_return:
    pop	{r4}
    pop	{r1}
    bx	r1
    .hword 0x0000
