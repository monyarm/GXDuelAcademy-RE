.file "_F_0802D9AC.S"
.thumb
    push	{lr}
    ldrh	r0, [r0, #0]
    lsl	r0, r0, #23
    lsr	r0, r0, #24
    movs	r1, #1
    bl	F_08019718
    movs	r0, #1
    pop	{r1}
    bx	r1
