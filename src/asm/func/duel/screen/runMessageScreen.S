.file "runMessageScreen.S"
.thumb
RunMessageScreen:
    push	{r4, lr}
    ldr	r0, =DuelState
    ldrb	r1, [r0, #14]
    add	r4, r0, #0
    cmp	r1, #1
    beq	.L_skip
    cmp	r1, #1
    bgt	.L_skip_2
    cmp	r1, #0
    beq	.L_skip_3
    b	.L_skip_4
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_2:
    cmp	r1, #2
    beq	.L_skip_5
    cmp	r1, #3
    beq	.L_skip_6
    b	.L_skip_4
.L_skip_3:
    ldr	r0, [r4, #8]
    bl	AskQuestion
    ldrb	r0, [r4, #14]
    add	r0, #1
    strb	r0, [r4, #14]
    ldr	r1, =PromptState
    movs	r0, #2
    neg	r0, r0
    ldrb	r2, [r1, #0]
    and	r0, r2
    strb	r0, [r1, #0]
    b	.L_return
    .ltorg
.L_skip:
    bl	F_08009814
    b	.L_skip_7
.L_skip_5:
    bl	F_08009C94
    cmp	r0, #0
    bne	.L_skip_8
    ldrb	r0, [r4, #15]
    add	r0, #1
    strb	r0, [r4, #15]
    lsl	r0, r0, #24
    lsr	r0, r0, #24
    cmp	r0, #120
    bls	.L_return
    b	.L_skip_8
.L_skip_6:
    bl	F_08009824
.L_skip_7:
    cmp	r0, #0
    beq	.L_return
.L_skip_8:
    ldrb	r0, [r4, #14]
    add	r0, #1
    strb	r0, [r4, #14]
    b	.L_return
.L_skip_4:
    movs	r0, #17
    neg	r0, r0
    ldrb	r1, [r4, #1]
    and	r0, r1
    strb	r0, [r4, #1]
.L_return:
    pop	{r4}
    pop	{r0}
    bx	r0
    .hword 0x0000   @ pad to 4-byte boundary
