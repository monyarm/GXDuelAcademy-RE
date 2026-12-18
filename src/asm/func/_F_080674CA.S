.file "_F_080674CA.S"
.thumb
F_080674CA:
    movs	r0, #1
F_080674CC:
    add	sp, #8
    pop	{r3, r4, r5}
    mov	r8, r3
    mov	r9, r4
    mov	sl, r5
    pop	{r4, r5, r6, r7}
    pop	{r1}
    bx	r1
