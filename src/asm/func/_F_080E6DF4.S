.file "_F_080E6DF4.S"
.thumb
    push	{lr}
    ldr	r1, =UnkRam_0200A1C0
    ldr	r2, =0x0000FFFF
    add	r0, r2, #0
    strh	r0, [r1, #0]
    bl	F_080F1D08
    pop	{r0}
    bx	r0
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
