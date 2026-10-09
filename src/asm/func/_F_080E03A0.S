.file "_F_080E03A0.S"
.thumb
    push	{r4, lr}
    sub	sp, #4
    lsl	r2, r2, #16
    lsr	r2, r2, #16
    movs	r4, #0
    str	r4, [sp, #0]
    bl	F_080E00C4
    add	sp, #4
    pop	{r4}
    pop	{r1}
    bx	r1
