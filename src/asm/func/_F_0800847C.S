.file "_F_0800847C.S"
.thumb
    push	{lr}
    bl	F_080083A4
    bl	F_08082198
    lsl	r0, r0, #16
    lsr	r0, r0, #16
    pop	{r1}
    bx	r1
    .hword 0x0000   @ pad to 4-byte boundary
