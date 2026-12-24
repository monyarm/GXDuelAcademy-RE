.file "effectMultiplicationOfAnts.S"
.thumb
EffectMultiplicationOfAnts:
.ifdef REGION_JP
    push	{r4, lr}
.else
    push	{r4, r5, lr}
.endif
    add	r2, r0, #0
    movs	r0, #8
    ldrb	r1, [r2, #2]
    and	r0, r1
    cmp	r0, #0
    bne	.L_skip
.ifdef REGION_JP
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
.else
    ldr	r1, =EffectContext
    ldr	r5, =EffectContext_handler_step
    add	r3, r1, r5
    ldrb	r0, [r3, #0]
    add	r4, r1, #0
    cmp	r0, #127
    beq	.L_skip_2
    cmp	r0, #127
    bgt	.L_skip_3
    cmp	r0, #126
.endif
    beq	.L_skip_4
    b	.L_skip
    .ltorg
.L_skip_3:
.ifdef REGION_JP
    cmp	r1, #128
    bne	.L_skip
    ldr	r1, =0x000007C7
    add	r0, r0, r1
.else
    cmp	r0, #128
    bne	.L_skip
    movs	r0, #15
    ldrb	r5, [r2, #8]
    and	r0, r5
    cmp	r0, #1
    bne	.L_skip
    ldr	r5, =0x000007C7
    add	r0, r1, r5
.endif
    movs	r1, #2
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
    lsl	r1, r2, #31
    lsr	r0, r1, #31
    add	r1, r0, #0
    movs	r2, #4
    bl	SummonTokenAskPosition
    cmp	r0, #0
    bne	.L_skip_5
    b	.L_skip
    .ltorg
.L_skip_4:
.ifdef REGION_JP
    ldr	r1, =0x000007C7
    add	r0, r0, r1
.else
    ldr	r2, =0x000007C7
    add	r0, r1, r2
.endif
    ldrb	r0, [r0, #0]
    cmp	r0, #0
    beq	.L_skip
    movs	r0, #127
    b	.L_return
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
.ifdef REGION_JP
    pop	{r4}
.else
    pop	{r4, r5}
.endif
    pop	{r1}
    bx	r1
    .hword 0x0000
