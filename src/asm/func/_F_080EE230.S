.file "_F_080EE230.S"
.thumb
    bl	F_080EC48C
    bl	F_080EC850
    bl	F_080ED030
    ldr	r0, [sp, #0]
    add	sp, #12
    pop	{r3, r4, r5}
    mov	r8, r3
    mov	r9, r4
    mov	sl, r5
    pop	{r4, r5, r6, r7}
    pop	{r1}
    bx	r1
    .hword 0x0000
    lsl	r3, r6, #7
    .hword 0x0000   @ pad to 4-byte boundary
