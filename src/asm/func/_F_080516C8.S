.file "_F_080516C8.S"
.thumb
    push	{r4, r5, lr}
    add	r5, r0, #0
    lsl	r4, r1, #16
    lsl	r1, r4, #8
    lsr	r1, r1, #24
    bl	F_08051650
    lsr	r4, r4, #24
    add	r0, r5, #0
    add	r1, r4, #0
    bl	F_08051650
    pop	{r4, r5}
    pop	{r0}
    bx	r0
    .hword 0x0000   @ pad to 4-byte boundary
