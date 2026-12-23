.file "_F_080C89AC.S"
.thumb
F_080C89AC:
    push	{r4, r5, r6, lr}
    lsl	r0, r0, #16
    lsr	r0, r0, #16
    ldr	r6, =IrqHandlerTable
    ldr	r4, =RunCardTrade + 0x3D
    ldr	r2, =ScreenWork
    movs	r3, #239
    lsl	r3, r3, #1
    add	r1, r2, r3
.L_loop:
    strh	r0, [r1, #0]
    sub	r1, #2
    cmp	r1, r2
    bge	.L_loop
    movs	r5, #0
    ldr	r3, =REG_IME
    strh	r5, [r3, #0]
    ldr	r2, =REG_IE
    ldrh	r1, [r2, #0]
    ldr	r0, =0x0000FFFD
    and	r0, r1
    strh	r0, [r2, #0]
    str	r4, [r6, #4]
    movs	r4, #1
    strh	r4, [r3, #0]
    strh	r5, [r3, #0]
    ldrh	r0, [r2, #0]
    movs	r1, #2
    orr	r0, r1
    strh	r0, [r2, #0]
    strh	r4, [r3, #0]
    pop	{r4, r5, r6}
    pop	{r0}
    bx	r0
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
