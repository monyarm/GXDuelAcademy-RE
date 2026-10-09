.file "_F_0800E874.S"
.thumb
    push	{lr}
    add	r2, r1, #0
    movs	r1, #0
    bl	F_0800E830
    lsl	r0, r0, #16
    lsr	r0, r0, #16
    pop	{r1}
    bx	r1
    .hword 0x0000   @ pad to 4-byte boundary
