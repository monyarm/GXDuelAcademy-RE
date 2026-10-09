.file "_F_080DFB34.S"
.thumb
    push	{r4, r5, r6, lr}
    add	r5, r1, #0
    add	r6, r2, #0
    add	r4, r3, #0
    lsl	r0, r0, #16
    lsr	r0, r0, #16
    lsl	r4, r4, #16
    lsr	r4, r4, #16
    bl	F_080DE640
    add	r1, r5, #0
    add	r2, r6, #0
    add	r3, r4, #0
    bl	F_080DF9C8
    pop	{r4, r5, r6}
    pop	{r1}
    bx	r1
