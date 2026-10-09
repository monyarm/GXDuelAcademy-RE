.file "_F_08019870.S"
.thumb
    push	{lr}
    add	r1, r0, #0
    lsl	r1, r1, #16
    lsr	r1, r1, #16
    movs	r0, #77
    bl	F_08022084
    pop	{r0}
    bx	r0
    .hword 0x0000   @ pad to 4-byte boundary
