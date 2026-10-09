.file "_F_080ED3C0.S"
.thumb
    push	{lr}
    bl	F_080A7E04
    pop	{r0}
    bx	r0
    .hword 0x0000   @ pad to 4-byte boundary
