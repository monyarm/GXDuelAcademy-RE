.file "_F_08082308.S"
.thumb
    push	{lr}
    add	r2, r0, #0
    movs	r0, #56
    neg	r0, r0
    add	r2, #1
    movs	r1, #0
    bl	F_08082288
    pop	{r1}
    bx	r1
