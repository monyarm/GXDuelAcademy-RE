.file "_F_0800BB14.S"
.thumb
    push	{lr}
    bl	F_08087780
    lsl	r0, r0, #16
    lsr	r0, r0, #16
    pop	{r1}
    bx	r1
    .hword 0x0000
