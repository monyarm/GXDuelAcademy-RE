.file "_F_080DBB84.S"
.thumb
F_080DBB84:
    push	{r4, lr}
    ldr	r1, =D_097F3AF0
    ldr	r4, =UnkRam_02019E60
    ldrb	r2, [r4, #0]
    lsl	r0, r2, #2
    add	r0, r0, r1
    ldr	r0, [r0, #0]
    cmp	r0, #0
    beq	.L_skip
    bl	CallFunctionBxR0
    lsl	r0, r0, #16
    cmp	r0, #0
    beq	.L_skip_2
    ldrb	r0, [r4, #0]
    add	r0, #1
    movs	r1, #0
    strb	r0, [r4, #0]
    strb	r1, [r4, #2]
    strb	r1, [r4, #3]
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
