.file "_F_08006138.S"
.thumb
    push	{r4, lr}
    bl	F_0807A3F0
    add	r4, r0, #0
    lsl	r4, r4, #16
    lsr	r4, r4, #16
    bl	F_0800624C
    add	r0, r4, #0
    pop	{r4}
    pop	{r1}
    bx	r1
