.file "_F_080D9960.S"
.thumb
    push	{lr}
    movs	r0, #83
    movs	r1, #11
    bl	F_080D9938
    movs	r0, #151
    movs	r1, #7
    bl	F_080D9938
    movs	r0, #196
    lsl	r0, r0, #1
    movs	r1, #8
    bl	F_080D9938
    pop	{r0}
    bx	r0
