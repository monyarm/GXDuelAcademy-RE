.file "_F_080F12A4.S"
.thumb
    push	{lr}
    ldr	r1, =SoundDriver
    movs	r2, #3
    and	r0, r2
    movs	r2, #226
    lsl	r2, r2, #2
    add	r1, r1, r2
    strb	r0, [r1, #0]
    bl	F_080F091C
    pop	{r0}
    bx	r0
    .ltorg
