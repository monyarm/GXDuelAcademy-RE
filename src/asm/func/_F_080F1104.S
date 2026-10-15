.file "_F_080F1104.S"
.thumb
    push	{r4, r5, lr}
    add	r4, r1, #0
    add	r5, r2, #0
    bl	F_080F0F94
    ldr	r0, =SoundDriver
    ldr	r2, =0x00000387
    add	r1, r0, r2
    strb	r4, [r1, #0]
    ldr	r1, =0x0000036E
    add	r0, r0, r1
    strh	r5, [r0, #0]
    pop	{r4, r5}
    pop	{r0}
    bx	r0
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
