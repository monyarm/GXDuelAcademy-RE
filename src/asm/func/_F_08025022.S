.file "_F_08025022.S"
.thumb
    add	sp, #308
    pop	{r3, r4, r5}
    mov	r8, r3
    mov	r9, r4
    mov	sl, r5
    pop	{r4, r5, r6, r7}
    pop	{r1}
    bx	r1
    .hword 0x0000
    .hword 0xFD00, 0x0201   @ stc2	2, cr0, [r0, #-4]
    lsl	r5, r0, #21
    .hword 0x0000   @ pad to 4-byte boundary
