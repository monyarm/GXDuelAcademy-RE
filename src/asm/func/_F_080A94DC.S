.file "_F_080A94DC.S"
.thumb
F_080A94DC:
    push	{r4, lr}
    ldr	r1, =ScreenWork
    movs	r4, #1
    add	r0, r4, #0
    ldrb	r1, [r1, #0]
    and	r0, r1
    cmp	r0, #0
    bne	.L_skip
    ldr	r0, =UnkRam_02004CC8
    bl	F_080A94A0
    bl	F_080E6EF8
.L_skip:
    ldr	r3, =REG_IME
    movs	r0, #0
    strh	r0, [r3, #0]
    ldr	r2, =REG_IE
    ldrh	r1, [r2, #0]
    ldr	r0, =0x0000FFFD
    and	r0, r1
    strh	r0, [r2, #0]
    ldr	r0, =IrqHandlerTable
    movs	r1, #0
    str	r1, [r0, #4]
    strh	r4, [r3, #0]
    movs	r0, #128
    lsl	r0, r0, #19
    strh	r1, [r0, #0]
    movs	r0, #1
    pop	{r4}
    pop	{r1}
    bx	r1
    .ltorg
