.file "_F_08074AA4.S"
.thumb
F_08074AA4:
    push	{r4, lr}
    ldr	r1, =ai_group_handler_ptrs + 12
    ldr	r4, =UnkRam_02019EF0
    ldrb	r2, [r4, #1]
    lsl	r0, r2, #2
    add	r0, r0, r1
    ldr	r0, [r0, #0]
    cmp	r0, #0
    beq	.L_skip
    bl	CallFunctionBxR0
    lsl	r0, r0, #16
    cmp	r0, #0
    beq	.L_skip_2
    movs	r0, #0
    strb	r0, [r4, #2]
    strb	r0, [r4, #3]
    strb	r0, [r4, #4]
    strb	r0, [r4, #5]
    strb	r0, [r4, #10]
    strb	r0, [r4, #6]
    ldrb	r0, [r4, #1]
    add	r0, #1
    strb	r0, [r4, #1]
.L_skip_2:
    movs	r0, #0
    b	.L_return
    .ltorg
.L_skip:
    movs	r0, #1
.L_return:
    pop	{r4}
    pop	{r1}
    bx	r1
