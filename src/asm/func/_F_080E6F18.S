.file "_F_080E6F18.S"
.thumb
    push	{lr}
    bl	F_080E1484
    bl	F_080E6E70
    ldr	r1, =BaseMemoryAddr
    ldr	r2, =0x00006184
    add	r1, r1, r2
    strh	r0, [r1, #0]
    pop	{r0}
    bx	r0
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
