.file "_F_080F19D4.S"
.thumb
F_080F19D4:
    push	{r4, r5, lr}
    add	r4, r0, #0
    add	r5, r1, #0
    add	r1, r2, #0
    bl	F_080F1934
    add	r0, r4, #0
    add	r1, r5, #0
    bl	F_080F1990
    pop	{r4, r5}
F_080F19EA:
    pop	{r0}
    bx	r0
    .hword 0x0000   @ pad to 4-byte boundary
