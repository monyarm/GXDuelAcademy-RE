.file "_F_080B729C.S"
.thumb
    push	{r4, r5, r6, lr}
    add	r4, r0, #0
    add	r6, r1, #0
    add	r1, r2, #0
    lsl	r4, r4, #16
    lsr	r4, r4, #16
    add	r0, r4, #0
    bl	F_080AA4F4
    lsl	r0, r0, #16
    lsr	r0, r0, #16
    bl	F_080B7064
    add	r5, r0, #0
    add	r0, r4, #0
    add	r1, r6, #0
    bl	F_080AA4F4
    lsl	r0, r0, #16
    lsr	r0, r0, #16
    bl	F_080B7064
    sub	r5, r5, r0
    add	r0, r5, #0
    pop	{r4, r5, r6}
    pop	{r1}
    bx	r1
    .hword 0x0000   @ pad to 4-byte boundary
