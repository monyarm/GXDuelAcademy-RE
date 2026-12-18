.file "_F_080D197C.S"
.thumb
F_080D197C:
    push	{lr}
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
    movs	r0, #1
    strh	r0, [r3, #0]
    movs	r0, #128
    lsl	r0, r0, #19
    strh	r1, [r0, #0]
    bl	F_080D2678
    ldr	r1, =SysState
    movs	r0, #242
    lsl	r0, r0, #1
    add	r1, r1, r0
    ldr	r0, =CardListScreen
    movs	r2, #192
    lsl	r2, r2, #5
    add	r0, r0, r2
    ldr	r0, [r0, #0]
    str	r0, [r1, #0]
    movs	r0, #1
    pop	{r1}
    bx	r1
    .ltorg
