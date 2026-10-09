.file "_F_080AA26C.S"
.thumb
    push	{lr}
    bl	F_080AA0C8
    bl	F_080AA098
    bl	F_080AA198
    pop	{r0}
    bx	r0
    .hword 0x0000   @ pad to 4-byte boundary
