.file "_F_0806DCA4.S"
.thumb
    add	sp, #32
    pop	{r3, r4, r5}
    mov	r8, r3
    mov	r9, r4
    mov	sl, r5
    pop	{r4, r5, r6, r7}
    pop	{r1}
    bx	r1
    add	r5, r4, r1
    .hword 0x0000
    strh	r3, [r7, #0]
    .hword 0x0000
    .hword 0xFD00, 0x0201   @ stc2	2, cr0, [r0, #-4]
