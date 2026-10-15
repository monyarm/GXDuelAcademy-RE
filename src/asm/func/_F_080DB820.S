.file "_F_080DB820.S"
.thumb
    push	{lr}
    ldr	r0, =UnkRam_02019E60
    movs	r1, #128
    bl	FastClearMemory
    pop	{r0}
    bx	r0
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
