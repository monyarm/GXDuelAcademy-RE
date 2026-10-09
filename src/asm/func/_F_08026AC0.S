.file "_F_08026AC0.S"
.thumb
    push	{lr}
    add	r3, r1, #0
    lsl	r3, r3, #24
    lsl	r2, r2, #24
    lsr	r3, r3, #8
    orr	r3, r2
    lsr	r3, r3, #16
    movs	r1, #2
    add	r2, r3, #0
    movs	r3, #0
    bl	F_08026970
    pop	{r0}
    bx	r0
