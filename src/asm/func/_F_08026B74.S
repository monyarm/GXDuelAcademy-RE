.file "_F_08026B74.S"
.thumb
    push	{r4, lr}
    add	r4, r1, #0
    lsl	r4, r4, #24
    lsl	r2, r2, #24
    lsr	r4, r4, #8
    orr	r4, r2
    lsr	r4, r4, #16
    lsl	r3, r3, #16
    lsr	r3, r3, #16
    movs	r1, #8
    add	r2, r4, #0
    bl	F_08026970
    pop	{r4}
    pop	{r0}
    bx	r0
