.file "_F_0809364E.S"
.thumb
    add	sp, #52
    pop	{r3, r4, r5}
    mov	r8, r3
    mov	r9, r4
    mov	sl, r5
    pop	{r4, r5, r6, r7}
    pop	{r0}
    bx	r0
    .hword 0x0000
    .hword 0xFFFD, 0x0000   @ vcgt.s<illegal	width 64>	d16, d0, #0
    strh	r4, [r6, #16]
    lsl	r2, r0, #8
    strh	r0, [r0, #18]
    lsl	r2, r0, #8
