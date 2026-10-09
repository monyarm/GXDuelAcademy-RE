.file "_F_080F125C.S"
.thumb
    push	{r4, lr}
    add	r4, r2, #0
    bl	F_080F10E4
    add	r0, r4, #0
    bl	F_080F1200
    pop	{r4}
    pop	{r0}
    bx	r0
