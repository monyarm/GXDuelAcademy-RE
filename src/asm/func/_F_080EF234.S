.file "_F_080EF234.S"
.thumb
    push	{r4, lr}
    add	r4, r2, #0
    bl	F_080EF164
    add	r0, r4, #0
    bl	F_080F1B80
    pop	{r4}
    pop	{r0}
    bx	r0
