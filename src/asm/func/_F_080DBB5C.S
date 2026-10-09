.file "_F_080DBB5C.S"
.thumb
    push	{lr}
    movs	r0, #1
    bl	F_080E26A4
    lsl	r0, r0, #16
    lsr	r0, r0, #16
    pop	{r1}
    bx	r1
