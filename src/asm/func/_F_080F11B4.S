.file "_F_080F11B4.S"
.thumb
    push	{r4, lr}
    add	r4, r1, #0
    bl	F_080F0F94
    ldr	r0, =SoundDriver
    movs	r1, #3
    and	r4, r1
    movs	r1, #226
    lsl	r1, r1, #2
    add	r0, r0, r1
    strb	r4, [r0, #0]
    pop	{r4}
    pop	{r0}
    bx	r0
    .ltorg
