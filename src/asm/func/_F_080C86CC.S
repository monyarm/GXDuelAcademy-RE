.file "_F_080C86CC.S"
.thumb
    push	{lr}
    ldr	r0, =UnkRam_02019D70
    movs	r1, #56
    bl	FastClearMemory
    pop	{r0}
    bx	r0
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
