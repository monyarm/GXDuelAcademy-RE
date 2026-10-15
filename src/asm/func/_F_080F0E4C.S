.file "_F_080F0E4C.S"
.thumb
    push	{r4, lr}
    add	r4, r1, #0
    bl	F_080F0DA0
    ldr	r0, =SoundDriver
    str	r4, [r0, #16]
    pop	{r4}
    pop	{r0}
    bx	r0
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
