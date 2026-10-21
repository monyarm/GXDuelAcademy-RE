.file "_F_0800BB04.S"
.thumb
    push	{lr}
    bl	F_080B056C
    lsl	r0, r0, #16
    lsr	r0, r0, #16
    pop	{r1}
    bx	r1
    .hword 0x0000
