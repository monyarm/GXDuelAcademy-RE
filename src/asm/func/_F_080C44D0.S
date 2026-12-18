.file "_F_080C44D0.S"
.thumb
F_080C44D0:
    push	{r4, r5, lr}
    add	r5, r0, #0
    ldrh	r4, [r5, #0]
    cmp	r4, #1
    beq	.L_skip
    cmp	r4, #1
    bgt	.L_skip_2
    cmp	r4, #0
    beq	.L_skip_3
    b	.L_skip_4
.L_skip_2:
    cmp	r4, #2
    beq	.L_skip_5
    b	.L_skip_4
.L_skip_3:
    movs	r0, #224
    lsl	r0, r0, #19
    movs	r1, #128
    lsl	r1, r1, #3
    bl	FastClearMemory
    movs	r2, #128
    lsl	r2, r2, #19
    ldrh	r1, [r2, #0]
    ldr	r0, =0x0000FDFF
    and	r0, r1
    strh	r0, [r2, #0]
    ldr	r0, =VRAM + 0x1000
    movs	r1, #128
    lsl	r1, r1, #4
    bl	FastClearMemory
    ldr	r0, =REG_BLDCNT
    strh	r4, [r0, #0]
    add	r0, #2
    strh	r4, [r0, #0]
    bl	F_080C46A4
    b	.L_skip_6
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip:
    bl	ShowPdaScreen
.L_skip_6:
    ldrh	r0, [r5, #0]
    add	r0, #1
    strh	r0, [r5, #0]
    b	.L_skip_4
.L_skip_5:
    movs	r2, #128
    lsl	r2, r2, #19
    ldrh	r0, [r2, #0]
    movs	r3, #128
    lsl	r3, r3, #2
    add	r1, r3, #0
    orr	r0, r1
    strh	r0, [r2, #0]
    bl	F_080C4BDC
    movs	r0, #0
    strh	r0, [r5, #0]
    movs	r0, #1
    b	.L_return
.L_skip_4:
    movs	r0, #0
.L_return:
    pop	{r4, r5}
    pop	{r1}
    bx	r1
