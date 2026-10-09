.file "handleHashFormatCodes.S"
.thumb
HandleHashFormatCodes:
    push	{r4, lr}
    add	r1, r0, #0
    ldr	r0, =0x03000040
    movs	r2, #228
    lsl	r2, r2, #1
    add	r0, r0, r2
    ldr	r4, [r0, #0]
    ldrb	r0, [r1, #1]
    add	r2, r0, #0
    cmp	r4, #0
    beq	.L_skip
    ldrb	r3, [r1, #0]
    cmp	r3, #35
    beq	.L_skip_2
.L_skip:
    movs	r0, #0
    b	.L_return
    .ltorg
.L_skip_2:
    cmp	r0, #107
    beq	.L_skip_3
    cmp	r0, #107
    bgt	.L_skip_4
    cmp	r0, #62
    beq	.L_skip_5
    cmp	r0, #62
    bgt	.L_skip_6
    cmp	r0, #35
    beq	.L_skip_3
    b	.L_skip_7
.L_skip_6:
    cmp	r0, #101
    beq	.L_skip_3
    b	.L_skip_7
.L_skip_4:
    cmp	r2, #110
    beq	.L_skip_3
    cmp	r2, #114
    bne	.L_skip_7
.L_skip_3:
    movs	r0, #2
    b	.L_return
.L_skip_5:
    add	r0, r1, #2
    movs	r1, #1
    bl	ParseDecimalDigits
    lsl	r0, r0, #1
    movs	r2, #190
    lsl	r2, r2, #1
    add	r1, r4, r2
    add	r1, r1, r0
    ldrh	r0, [r1, #0]
    add	r0, #3
    b	.L_return
.L_skip_7:
    movs	r0, #1
.L_return:
    pop	{r4}
    pop	{r1}
    bx	r1
