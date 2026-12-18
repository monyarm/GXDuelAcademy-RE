.file "_F_08000BFC.S"
.thumb
F_08000BFC:
    push	{r4, r5, r6, lr}
    add	r6, r0, #0
    add	r5, r1, #0
    ldr	r0, =SysState
    movs	r1, #236
    lsl	r1, r1, #1
    add	r0, r0, r1
    ldr	r4, [r0, #0]
    cmp	r4, #0
    beq	.L_return
    strb	r6, [r4, #6]
    strb	r5, [r4, #7]
    str	r2, [r4, #16]
    str	r3, [r4, #20]
    ldr	r0, [sp, #16]
    strb	r0, [r4, #8]
    ldr	r0, [sp, #20]
    strb	r0, [r4, #9]
    bl	F_08000328
    add	r0, r5, #0
    bl	F_0800040C
    movs	r0, #16
    neg	r0, r0
    ldrb	r1, [r4, #24]
    and	r0, r1
    strb	r0, [r4, #24]
    ldr	r0, =0xFFFFFC0F
    ldrh	r1, [r4, #24]
    and	r0, r1
    strh	r0, [r4, #24]
.L_return:
    pop	{r4, r5, r6}
    pop	{r0}
    bx	r0
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
