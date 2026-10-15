.file "_F_08074A4C.S"
.thumb
    push	{r4, lr}
    ldr	r1, =ai_group_handler_ptrs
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
    bl	F_080734AC
    lsl	r0, r0, #16
    cmp	r0, #0
    bne	.L_skip_3
    ldrb	r0, [r4, #0]
    add	r0, #2
    strb	r0, [r4, #0]
.L_skip_3:
    movs	r0, #1
.L_return:
    pop	{r4}
    pop	{r1}
    bx	r1
    .hword 0x0000   @ pad to 4-byte boundary
