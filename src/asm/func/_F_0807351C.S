.file "_F_0807351C.S"
.thumb
    push	{lr}
    ldr	r0, =UnkRam_0201A550
    ldr	r1, =0x000057B0
    bl	FastClearMemory
    movs	r0, #1
    pop	{r1}
    bx	r1
    .ltorg
