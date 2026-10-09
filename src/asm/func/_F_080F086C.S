.file "_F_080F086C.S"
.thumb
    add	sp, #224
    pop	{r3, r4, r5}
    mov	r8, r3
    mov	r9, r4
    mov	sl, r5
    pop	{r4, r5, r6, r7}
    pop	{r0}
    bx	r0
    .hword 0xE230   @ b.n	0x80f0ce0
    lsr	r6, r3, #32
    ldmia	r4!, {r2, r3, r6, r7}
    lsr	r6, r3, #1
