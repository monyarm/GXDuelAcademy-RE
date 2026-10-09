.file "_F_0800DAFE.S"
.thumb
    movs	r0, #1
    add	sp, #32
    pop	{r3}
    mov	r8, r3
    pop	{r4, r5, r6, r7}
    pop	{r1}
    bx	r1
    lsl	r0, r6, #24
    lsl	r2, r0, #8
