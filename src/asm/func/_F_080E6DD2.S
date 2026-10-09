.file "_F_080E6DD2.S"
.thumb
    .hword 0x0000
    push	{lr}
    bl	F_080E6DAC
    pop	{r0}
    bx	r0
    .hword 0x0000   @ pad to 4-byte boundary
