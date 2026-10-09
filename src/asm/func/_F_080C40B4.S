.file "_F_080C40B4.S"
.thumb
    push	{lr}
    bl	F_080C3C2C
    bl	F_080C3CF4
    bl	F_080C3FFC
    pop	{r0}
    bx	r0
    .hword 0x0000   @ pad to 4-byte boundary
