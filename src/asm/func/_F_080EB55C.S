.file "_F_080EB55C.S"
.thumb
    push	{r4, lr}
    ldr	r0, =0x03000040
    movs	r1, #226
    lsl	r1, r1, #1
    add	r4, r0, r1
    ldr	r0, [r4, #0]
    cmp	r0, #0
    beq	.L_return
    movs	r1, #132
    bl	CallsFastClearMemory
    movs	r0, #0
    str	r0, [r4, #0]
.L_return:
    pop	{r4}
    pop	{r0}
    bx	r0
    .ltorg
