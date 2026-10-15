.file "_F_080F10E4.S"
.thumb
    push	{r4, lr}
    add	r4, r1, #0
    bl	F_080F0F94
    ldr	r0, =SoundDriver
    ldr	r1, =0x00000387
    add	r0, r0, r1
    strb	r4, [r0, #0]
    pop	{r4}
    pop	{r0}
    bx	r0
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
