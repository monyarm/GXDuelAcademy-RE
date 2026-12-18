.file "_F_08085940.S"
.thumb
F_08085940:
    push	{lr}
    ldr	r0, =CardListScreen + 0x800
    movs	r1, #128
    bl	FastClearMemory
    ldr	r0, =SysState
    movs	r2, #242
    lsl	r2, r2, #1
    add	r1, r0, r2
    ldr	r0, [r1, #0]
    cmp	r0, #0
    bne	.L_return
    ldr	r0, =F_080AD820+1
    str	r0, [r1, #0]
.L_return:
    pop	{r0}
    bx	r0
    .ltorg
