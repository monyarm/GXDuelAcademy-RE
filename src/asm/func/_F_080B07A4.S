.file "_F_080B07A4.S"
.thumb
    push	{r4, lr}
    ldr	r2, =D_097EDDEC
    ldr	r0, =CardListData
    ldr	r1, =0x0000E188
    add	r4, r0, r1
    ldrh	r0, [r4, #0]
    lsl	r1, r0, #21
    lsr	r0, r1, #24
    lsl	r0, r0, #2
    add	r0, r0, r2
    ldr	r0, [r0, #0]
    cmp	r0, #0
    beq	.L_skip
    lsr	r0, r1, #24
    lsl	r0, r0, #2
    add	r0, r0, r2
    ldr	r0, [r0, #0]
    bl	CallFunctionBxR0
    lsl	r0, r0, #16
    cmp	r0, #0
    beq	.L_skip_2
    ldrh	r2, [r4, #0]
    lsl	r1, r2, #21
    lsr	r1, r1, #24
    add	r1, #1
    movs	r0, #255
    and	r1, r0
    lsl	r1, r1, #3
    ldr	r0, =0xFFFFF807
    and	r0, r2
    orr	r0, r1
    strh	r0, [r4, #0]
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
