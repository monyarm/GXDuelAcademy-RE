.file "_F_0809C840.S"
.thumb
    push	{lr}
    ldr	r0, =UnkRam_03002EB8
    movs	r1, #8
    bl	CallsFastClearMemory
    pop	{r0}
    bx	r0
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
