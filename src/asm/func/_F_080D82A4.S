.file "_F_080D82A4.S"
.thumb
F_080D82A4:
    push	{r4, r5, r6, lr}
    ldr	r3, =REG_IME
    movs	r0, #0
    strh	r0, [r3, #0]
    ldr	r2, =REG_IE
    ldrh	r1, [r2, #0]
    ldr	r0, =0x0000FFFD
    and	r0, r1
    strh	r0, [r2, #0]
    ldr	r0, =IrqHandlerTable
    movs	r6, #0
    str	r6, [r0, #4]
    movs	r0, #1
    strh	r0, [r3, #0]
    movs	r0, #128
    lsl	r0, r0, #19
    strh	r6, [r0, #0]
    ldr	r5, =ShopState
    add	r0, r5, #0
    add	r0, #225
    ldrb	r4, [r0, #0]
    cmp	r4, #6
    beq	.L_skip
    cmp	r4, #8
    beq	.L_skip_2
    add	r1, r5, #0
    add	r1, #216
    movs	r0, #1
    ldrb	r1, [r1, #0]
    and	r0, r1
    cmp	r0, #0
    beq	.L_skip_3
    bl	F_080E6E10
    b	.L_skip_3
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip:
    ldr	r0, =BaseMemoryAddr
    ldr	r1, =DuelPoints - BaseMemoryAddr
    add	r2, r0, r1
    ldr	r1, [r2, #0]
    ldr	r0, [r5, #0]
    cmp	r1, r0
    bcs	.L_skip_4
    str	r6, [r2, #0]
    b	.L_skip_5
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_4:
    sub	r0, r1, r0
    str	r0, [r2, #0]
.L_skip_5:
    bl	F_080D16F0
    ldr	r0, =ShopState
    add	r0, #223
    movs	r1, #6
    strb	r1, [r0, #0]
    b	.L_skip_6
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_2:
    bl	F_080D57A8
    add	r0, r5, #0
    add	r0, #223
    strb	r4, [r0, #0]
    b	.L_skip_6
.L_skip_3:
    movs	r0, #1
    b	.L_return
.L_skip_6:
    movs	r0, #0
.L_return:
    pop	{r4, r5, r6}
    pop	{r1}
    bx	r1
