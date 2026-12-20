.file "advanceCardEffectPipeline.S"
.thumb
AdvanceCardEffectPipeline:
    push	{r4, r5, lr}
    ldr	r0, =UnkRam_02020630
    movs	r1, #179
    lsl	r1, r1, #3
    add	r5, r0, r1
    ldrb	r2, [r5, #0]
    lsl	r1, r2, #31
    add	r4, r0, #0
    cmp	r1, #0
    beq	.L_skip
    ldr	r3, =0x0000034F
    add	r0, r4, r3
    ldrb	r0, [r0, #0]
    lsl	r0, r0, #27
    cmp	r0, #0
    blt	.L_skip
    bl	PromptEffectQuestion
    lsl	r0, r0, #16
    cmp	r0, #0
    bne	.L_skip_2
    b	.L_skip_3
.L_skip_2:
    movs	r0, #2
    neg	r0, r0
    ldrb	r1, [r5, #0]
    and	r0, r1
    strb	r0, [r5, #0]
    ldr	r0, =0x0000F058
    ldr	r2, =0x000005A2
    add	r1, r4, r2
    ldrh	r1, [r1, #0]
    ldr	r3, =0x0000059E
    add	r2, r4, r3
    ldrh	r2, [r2, #0]
    movs	r5, #180
    lsl	r5, r5, #3
    add	r3, r4, r5
    ldrh	r3, [r3, #0]
    bl	QueueDuelCommandThreeArgs
    b	.L_skip_3
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip:
    ldr	r0, =0x00000351
    add	r5, r4, r0
    ldrb	r1, [r5, #0]
    lsl	r0, r1, #28
    cmp	r0, #0
    bge	.L_skip_4
    bl	InvokeCardEffectCost
    lsl	r0, r0, #16
    cmp	r0, #0
    beq	.L_skip_3
    movs	r0, #9
    neg	r0, r0
    ldrb	r1, [r5, #0]
    and	r0, r1
    strb	r0, [r5, #0]
    ldr	r2, =0x000005A4
    add	r1, r4, r2
    movs	r0, #1
    ldrb	r3, [r1, #0]
    orr	r0, r3
    strb	r0, [r1, #0]
    ldr	r0, =0x0000F092
    movs	r2, #24
    bl	QueueDuelCommand
    b	.L_skip_3
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_4:
    lsl	r0, r1, #30
    cmp	r0, #0
    bge	.L_skip_5
    bl	InvokeCardEffectSelectTarget
    lsl	r0, r0, #16
    cmp	r0, #0
    beq	.L_skip_3
    movs	r0, #3
    neg	r0, r0
    ldrb	r1, [r5, #0]
    and	r0, r1
    strb	r0, [r5, #0]
    ldr	r0, =0x0000F082
    ldr	r2, =0x000005A4
    add	r1, r4, r2
    movs	r2, #24
    bl	QueueDuelCommand
    b	.L_skip_3
    .ltorg
.L_skip_5:
    movs	r3, #212
    lsl	r3, r3, #2
    add	r5, r4, r3
    ldrb	r1, [r5, #0]
    lsl	r0, r1, #28
    cmp	r0, #0
    bge	.L_skip_6
    ldr	r2, =0x0000034F
    add	r0, r4, r2
    ldrb	r0, [r0, #0]
    lsl	r0, r0, #27
    cmp	r0, #0
    blt	.L_skip_6
    bl	PromptChainResponse
    cmp	r0, #0
    beq	.L_skip_3
    movs	r0, #9
    neg	r0, r0
    ldrb	r3, [r5, #0]
    and	r0, r3
    strb	r0, [r5, #0]
    b	.L_skip_3
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_6:
    ldr	r5, =0x00000351
    add	r4, r4, r5
    ldrb	r1, [r4, #0]
    lsl	r0, r1, #26
    cmp	r0, #0
    bge	.L_skip_7
    bl	InvokeCardEffectHandler
    lsl	r0, r0, #16
    cmp	r0, #0
    beq	.L_skip_3
    movs	r0, #33
    neg	r0, r0
    ldrb	r1, [r4, #0]
    and	r0, r1
    strb	r0, [r4, #0]
    ldr	r0, =0x0000F073
    b	.L_skip_8
    .ltorg
.L_skip_7:
    lsl	r0, r1, #24
    cmp	r0, #0
    bge	.L_skip_9
    bl	F_080084A4
    cmp	r0, #0
    bne	.L_skip_3
    movs	r0, #127
    ldrb	r2, [r4, #0]
    and	r0, r2
    strb	r0, [r4, #0]
    ldr	r0, =0x0000F065
.L_skip_8:
    bl	QueueDuelCommandNoArgs
.L_skip_3:
    movs	r0, #1
    b	.L_return
    .ltorg
.L_skip_9:
    movs	r0, #0
.L_return:
    pop	{r4, r5}
    pop	{r1}
    bx	r1
