.file "_F_080DC914.S"
.thumb
    push	{lr}
    bl	F_080DC880
    movs	r1, #7
    bl	F_080F24A4
    pop	{r1}
    bx	r1
