.file "_F_080E088C.S"
.thumb
    push	{lr}
    lsl	r2, r2, #16
    lsr	r2, r2, #16
    bl	F_080E03B8
    pop	{r1}
    bx	r1
    .hword 0x0000   @ pad to 4-byte boundary
