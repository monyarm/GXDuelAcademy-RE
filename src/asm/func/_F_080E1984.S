.file "_F_080E1984.S"
.thumb
    push	{lr}
    bl	F_080E1934
    bl	KeyHandling
    bl	F_080F0BEC
    bl	F_080E5740
    pop	{r0}
    bx	r0
    .hword 0x0000   @ pad to 4-byte boundary
