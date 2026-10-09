.file "_F_08019598.S"
.thumb
    push	{lr}
    movs	r2, #255
    bl	F_08018518
    movs	r0, #1
    pop	{r1}
    bx	r1
    .hword 0x0000   @ pad to 4-byte boundary
