.file "_F_08022A88.S"
.thumb
F_08022A88:
    push	{r4, r5, r6, lr}
    ldr	r1, =UnkRam_02020630
    ldr	r0, =0x000005DC
    add	r5, r1, r0
    ldrb	r0, [r5, #0]
    cmp	r0, #0
    beq	.L_skip
    cmp	r0, #1
    beq	.L_skip_2
    ldr	r0, =UnkRam_020214E0
    ldr	r1, =0x00000FFF
    ldrh	r0, [r0, #0]
    and	r1, r0
    cmp	r1, #12
    beq	.L_skip_3
    cmp	r1, #12
    blt	.L_skip_4
    b	.L_skip_5
    .ltorg
.L_skip:
    ldr	r4, =UnkRam_020214E0
    ldr	r2, =0x000005D4
    add	r1, r1, r2
    add	r0, r4, #0
    movs	r2, #8
    bl	LoadDataInWordChuncks
    movs	r6, #145
    lsl	r6, r6, #4
    add	r3, r4, r6
    movs	r1, #32
    ldrb	r0, [r3, #0]
    orr	r1, r0
    sub	r6, #3
    add	r2, r4, r6
    movs	r0, #128
    neg	r0, r0
    ldrb	r6, [r2, #0]
    and	r0, r6
    strb	r0, [r2, #0]
    ldr	r0, =0x0000090F
    add	r4, r4, r0
    movs	r0, #31
    ldrb	r2, [r4, #0]
    and	r0, r2
    strb	r0, [r4, #0]
    movs	r0, #16
    neg	r0, r0
    and	r1, r0
    strb	r1, [r3, #0]
    b	.L_skip_6
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_2:
    bl	RunAction
    ldr	r0, =UnkRam_020214E0
    movs	r6, #145
    lsl	r6, r6, #4
    add	r0, r0, r6
    ldrb	r0, [r0, #0]
    lsl	r0, r0, #26
    cmp	r0, #0
    bge	.L_skip_6
    movs	r0, #1
    b	.L_return
    .ltorg
.L_skip_6:
    ldrb	r0, [r5, #0]
    add	r0, #1
    strb	r0, [r5, #0]
    movs	r0, #1
    b	.L_return
.L_skip_5:
    cmp	r1, #43
    bgt	.L_skip_4
    cmp	r1, #41
    blt	.L_skip_4
.L_skip_3:
    bl	F_0801F4C0
.L_skip_4:
    ldr	r0, =0x0000F043
    ldr	r4, =UnkRam_02020630
    ldr	r2, =0x000005D4
    add	r1, r4, r2
    ldrh	r1, [r1, #0]
    bl	QueueDuelCommandOneArg
    movs	r6, #212
    lsl	r6, r6, #2
    add	r4, r4, r6
    movs	r0, #3
    neg	r0, r0
    ldrb	r1, [r4, #0]
    and	r0, r1
    strb	r0, [r4, #0]
    movs	r0, #0
.L_return:
    pop	{r4, r5, r6}
    pop	{r1}
    bx	r1
    .ltorg
