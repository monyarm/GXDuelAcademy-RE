.file "_F_080F0E64.S"
.thumb
F_080F0E64:
    push	{r4, r5, r6, lr}
    add	r6, r1, #0
    add	r4, r2, #0
    add	r5, r3, #0
    bl	F_080F0DA0
    ldr	r2, =SoundDriver
    cmp	r4, #3
    ble	.L_skip
    add	r1, r4, #1
    ldr	r3, =SoundDriver_unk_38B
    add	r0, r2, r3
    strb	r1, [r0, #0]
    str	r6, [r2, #8]
.L_skip:
    str	r5, [r2, #16]
    pop	{r4, r5, r6}
    pop	{r0}
    bx	r0
    .ltorg
