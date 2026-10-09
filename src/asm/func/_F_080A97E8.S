.file "_F_080A97E8.S"
.thumb
    push	{lr}
    bl	F_080A9780
    bl	F_080A9750
    pop	{r0}
    bx	r0
    .hword 0x0000   @ pad to 4-byte boundary
