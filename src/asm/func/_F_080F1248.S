.file "_F_080F1248.S"
.thumb
    push	{r4, lr}
    add	r4, r1, #0
    bl	F_080F0F94
    add	r0, r4, #0
    bl	F_080F1200
    pop	{r4}
    pop	{r0}
    bx	r0
