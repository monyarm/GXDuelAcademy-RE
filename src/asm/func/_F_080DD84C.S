.file "_F_080DD84C.S"
.thumb
    push	{r4, lr}
    add	r4, r0, #0
    add	r0, r1, #0
    bl	F_080DD830
    eor	r4, r0
    add	r0, r4, #0
    pop	{r4}
    pop	{r1}
    bx	r1
