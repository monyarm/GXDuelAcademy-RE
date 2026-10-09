.file "_F_0801846E.S"
.thumb
    add	sp, #160
    pop	{r3, r4, r5}
    mov	r8, r3
    mov	r9, r4
    mov	sl, r5
    pop	{r4, r5, r6, r7}
    pop	{r0}
    bx	r0
    .hword 0x0000
    movs	r2, #80
    lsl	r2, r0, #8
    ldrsb	r6, [r5, r0]
    .hword 0x0000
    cmp	r3, #8
    .hword 0x0000   @ pad to 4-byte boundary
