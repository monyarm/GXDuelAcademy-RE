.file "_F_08010D64.S"
.thumb
    push	{lr}
    movs	r2, #255
    bl	F_08010CDC
    pop	{r1}
    bx	r1
