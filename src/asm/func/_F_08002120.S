.file "_F_08002120.S"
.thumb
    push	{lr}
    lsl	r0, r0, #16
    lsr	r0, r0, #20
    lsl	r0, r0, #5
    movs	r2, #160
    lsl	r2, r2, #19
    add	r0, r0, r2
    movs	r2, #32
    bl	F_080E1CBC
    pop	{r0}
    bx	r0
