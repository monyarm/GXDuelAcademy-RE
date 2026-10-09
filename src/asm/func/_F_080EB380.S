.file "_F_080EB380.S"
.thumb
    push	{lr}
    ldr	r1, =0x03000040
    movs	r2, #226
    lsl	r2, r2, #1
    add	r1, r1, r2
    str	r0, [r1, #0]
    movs	r1, #132
    bl	CallsFastClearMemory
    pop	{r0}
    bx	r0
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
