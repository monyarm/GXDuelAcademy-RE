.file "_F_080DC3C4.S"
.thumb
F_080DC3C4:
    push	{r4, r5, r6, r7, lr}
    mov	r7, r8
    push	{r7}
    add	r3, r0, #0
    add	r7, r1, #0
    mov	r8, r2
    cmp	r3, #0
    beq	.L_skip
    ldr	r0, =SysState
    movs	r1, #224
    lsl	r1, r1, #1
    add	r0, r0, r1
    str	r3, [r0, #0]
.L_skip:
    bl	F_080DDD10
    ldr	r6, =SysState
    movs	r0, #224
    lsl	r0, r0, #1
    add	r4, r6, r0
    ldr	r0, [r4, #0]
    ldr	r1, =0x0000084C
    bl	FastClearMemory
    ldr	r5, =IrqHandlerTable
    add	r1, r5, #0
    add	r1, #28
    add	r0, r5, #0
    bl	F_080DDBAC
    ldr	r0, [r4, #0]
    movs	r1, #148
    lsl	r1, r1, #3
    add	r0, r0, r1
    movs	r2, #0
    movs	r1, #15
    strh	r1, [r0, #0]
    ldr	r0, [r4, #0]
    movs	r1, #131
    lsl	r1, r1, #4
    add	r0, r0, r1
    str	r7, [r0, #0]
    movs	r1, #246
    lsl	r1, r1, #1
    add	r0, r6, r1
    mov	r1, r8
    str	r1, [r0, #0]
    movs	r1, #244
    lsl	r1, r1, #1
    add	r0, r6, r1
    str	r2, [r0, #0]
    ldr	r0, =F_080DC38C+1
    str	r0, [r5, #24]
    ldr	r3, =REG_IME
    strh	r2, [r3, #0]
    ldr	r2, =REG_IE
    ldrh	r0, [r2, #0]
    movs	r1, #32
    orr	r0, r1
    strh	r0, [r2, #0]
    movs	r0, #1
    strh	r0, [r3, #0]
    ldr	r1, =REG_TM2CNT_L
    ldr	r0, =0x00C3FE94
    str	r0, [r1, #0]
    pop	{r3}
    mov	r8, r3
    pop	{r4, r5, r6, r7}
    pop	{r0}
    bx	r0
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
