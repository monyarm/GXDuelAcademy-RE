.file "_F_080A1814.S"
.thumb
    push	{lr}
    bl	F_080BD478
    ldr	r0, =0x0009001E
    movs	r1, #1
    bl	F_0809C9FC
    pop	{r0}
    bx	r0
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
