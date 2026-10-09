.file "_F_08084430.S"
.thumb
    push	{lr}
    movs	r0, #1
    bl	F_080E25BC
    lsl	r0, r0, #16
    lsr	r0, r0, #16
    pop	{r1}
    bx	r1
