.file "_F_08002628.S"
.thumb
    push	{lr}
    ldr	r0, =UnkRam_0200A240
    movs	r1, #44
    bl	FastClearMemory
    pop	{r0}
    bx	r0
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
