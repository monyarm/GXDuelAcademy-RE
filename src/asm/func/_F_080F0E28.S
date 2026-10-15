.file "_F_080F0E28.S"
.thumb
    push	{r4, r5, lr}
    add	r5, r1, #0
    add	r4, r2, #0
    bl	F_080F0DA0
    ldr	r1, =SoundDriver
    add	r4, #1
    ldr	r2, =0x0000038B
    add	r0, r1, r2
    strb	r4, [r0, #0]
    str	r5, [r1, #8]
    pop	{r4, r5}
    pop	{r0}
    bx	r0
    .ltorg
