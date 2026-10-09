.file "_F_080293C8.S"
.thumb
    add	sp, #48
    pop	{r3, r4, r5}
    mov	r8, r3
    mov	r9, r4
    mov	sl, r5
    pop	{r4, r5, r6, r7}
    pop	{r1}
    bx	r1
    lsl	r0, r6, #24
    lsl	r2, r0, #8
