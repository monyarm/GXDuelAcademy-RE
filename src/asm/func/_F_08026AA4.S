.file "_F_08026AA4.S"
.thumb
    push	{r4, lr}
    sub	sp, #4
    lsl	r2, r2, #16
    lsr	r2, r2, #16
    lsl	r3, r3, #16
    lsr	r3, r3, #16
    movs	r4, #255
    str	r4, [sp, #0]
    bl	F_08026A70
    add	sp, #4
    pop	{r4}
    pop	{r0}
    bx	r0
