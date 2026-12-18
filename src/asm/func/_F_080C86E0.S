.file "_F_080C86E0.S"
.thumb
F_080C86E0:
    push	{r4, lr}
    ldr	r1, =D_097F3528
    ldr	r4, =UnkRam_02019D70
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
    strb	r1, [r4, #1]
.L_skip_2:
    movs	r0, #0
    b	.L_return
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip:
    movs	r0, #1
.L_return:
    pop	{r4}
    pop	{r1}
    bx	r1
    ldr	r2, =REG_BG1HOFS
    ldr	r1, =ScreenWork
    ldr	r0, =REG_VCOUNT
    ldrh	r0, [r0, #0]
    lsl	r0, r0, #1
    add	r0, r0, r1
    ldrh	r0, [r0, #0]
    strh	r0, [r2, #0]
    bx	lr
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
