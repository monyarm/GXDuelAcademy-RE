.file "_F_080DB0A4.S"
.thumb
    push	{r4, lr}
    ldr	r1, =D_097F3ABC
    ldr	r4, =UnkRam_02019E60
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
    ldrb	r1, [r4, #1]
    add	r1, #1
    movs	r0, #0
    strb	r1, [r4, #1]
    strb	r0, [r4, #3]
    strb	r0, [r4, #4]
    strb	r0, [r4, #10]
    strb	r0, [r4, #11]
    strh	r0, [r4, #14]
.L_skip_2:
    movs	r0, #0
    b	.L_return
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip:
    strb	r0, [r4, #1]
    strb	r0, [r4, #3]
    strb	r0, [r4, #4]
    movs	r0, #1
.L_return:
    pop	{r4}
    pop	{r1}
    bx	r1
    .hword 0x0000   @ pad to 4-byte boundary
