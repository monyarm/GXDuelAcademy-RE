.file "_F_08006150.S"
.thumb
    push	{lr}
    bl	F_08009EA0
    lsl	r0, r0, #16
    lsr	r0, r0, #16
    pop	{r1}
    bx	r1
    .hword 0x0000   @ pad to 4-byte boundary
