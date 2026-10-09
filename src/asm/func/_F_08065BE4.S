.file "_F_08065BE4.S"
.thumb
    pop	{r3, r4, r5}
    mov	r8, r3
    mov	r9, r4
    mov	sl, r5
    pop	{r4, r5, r6, r7}
    pop	{r1}
    bx	r1
    .hword 0x0000
    .hword 0xB7B4   @ @	<UNDEFINED> instruction: 0xb7b4
    lsr	r6, r0, #5
