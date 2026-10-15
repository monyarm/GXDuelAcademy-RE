.file "_F_080734F8.S"
.thumb
    push	{lr}
    ldr	r0, =UnkRam_0201A550
    ldr	r1, =0x000057B0
    bl	FastClearMemory
    ldr	r0, =0x00008017
    bl	F_080220D4
    movs	r0, #1
    pop	{r1}
    bx	r1
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
