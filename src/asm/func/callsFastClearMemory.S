.file "callsFastClearMemory.S"
.thumb
CallsFastClearMemory:
    push	{lr}
    bl	FastClearMemory
    pop	{r0}
    bx	r0
    .hword 0x0000   @ pad to 4-byte boundary
