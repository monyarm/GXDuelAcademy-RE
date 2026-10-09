.file "_F_08008490.S"
.thumb
    push	{lr}
    bl	F_080083A4
    bl	F_080821E4
    lsl	r0, r0, #16
    lsr	r0, r0, #16
    pop	{r1}
    bx	r1
    .hword 0x0000   @ pad to 4-byte boundary
