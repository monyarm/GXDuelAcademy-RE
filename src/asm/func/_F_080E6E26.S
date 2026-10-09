.file "_F_080E6E26.S"
.thumb
    .hword 0x0000
    push	{lr}
    bl	F_080F1D08
    bl	F_080F1CF0
    pop	{r0}
    bx	r0
    .hword 0x0000   @ pad to 4-byte boundary
