.file "_F_080F1130.S"
.thumb
F_080F1130:
    push	{r4, r5, lr}
    ldr	r4, =SoundDriver
    movs	r5, #220
    lsl	r5, r5, #2
    add	r3, r4, r5
    strh	r1, [r3, #0]
    sub	r1, r1, r0
    add	r0, r1, #0
    add	r1, r2, #0
    bl	Div
    ldr	r1, =SoundDriver_unk_372
    add	r4, r4, r1
    strh	r0, [r4, #0]
    pop	{r4, r5}
    pop	{r0}
    bx	r0
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
