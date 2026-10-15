.file "_F_080F11D4.S"
.thumb
    push	{r4, r5, lr}
    add	r4, r1, #0
    add	r5, r2, #0
    bl	F_080F0F94
    ldr	r1, =SoundDriver
    ldr	r2, =0x00000387
    add	r0, r1, r2
    strb	r5, [r0, #0]
    movs	r0, #3
    and	r4, r0
    movs	r0, #226
    lsl	r0, r0, #2
    add	r1, r1, r0
    strb	r4, [r1, #0]
    pop	{r4, r5}
    pop	{r0}
    bx	r0
    .ltorg
