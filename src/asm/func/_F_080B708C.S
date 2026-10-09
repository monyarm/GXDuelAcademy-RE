.file "_F_080B708C.S"
.thumb
    push	{r4, r5, r6, lr}
    add	r4, r0, #0
    add	r6, r2, #0
    lsl	r4, r4, #16
    lsr	r4, r4, #16
    add	r0, r4, #0
    bl	F_080AA4F4
    add	r5, r0, #0
    add	r0, r4, #0
    add	r1, r6, #0
    bl	F_080AA4F4
    sub	r5, r5, r0
    add	r0, r5, #0
    pop	{r4, r5, r6}
    pop	{r1}
    bx	r1
