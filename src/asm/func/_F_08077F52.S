.file "_F_08077F52.S"
.thumb
    add	sp, #260
    pop	{r3, r4, r5}
    mov	r8, r3
    mov	r9, r4
    mov	sl, r5
    pop	{r4, r5, r6, r7}
    pop	{r0}
    bx	r0
    .hword 0x0000
    ldrsb	r1, [r5, r1]
    .hword 0x0000   @ pad to 4-byte boundary
