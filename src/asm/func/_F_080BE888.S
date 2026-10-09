.file "_F_080BE888.S"
.thumb
    push	{lr}
    bl	F_080BE450
    bl	F_080BE7F4
    bl	F_080BE848
    pop	{r0}
    bx	r0
    .hword 0x0000   @ pad to 4-byte boundary
