.file "_F_080C6BC0.S"
.thumb
    push	{lr}
    bl	F_080C4BDC
    ldr	r1, =0x0200A1D0
    movs	r0, #0
    strh	r0, [r1, #18]
    movs	r0, #1
    pop	{r1}
    bx	r1
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
