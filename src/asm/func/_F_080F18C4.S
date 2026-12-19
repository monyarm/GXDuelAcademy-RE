.file "_F_080F18C4.S"
.thumb
F_080F18C4:
    push	{r4, r5, lr}
    add	r4, r0, #0
    cmp	r4, #0
    bge	.L_skip
    movs	r0, #1
F_080F18CE:
    neg	r0, r0
    neg	r1, r4
    bl	F_080F1820
    b	.L_return
.L_skip:
    ldr	r5, =SoundDriver
    b	.L_skip_2
    .ltorg
F_080F18E0:
    add	r0, r5, #0
    bl	UpdateTracks
.L_skip_2:
    sub	r4, #1
F_080F18E8:
    cmp	r4, #0
    bge	F_080F18E0
.L_return:
    pop	{r4, r5}
    pop	{r0}
F_080F18F0:
    bx	r0
    .hword 0x0000   @ pad to 4-byte boundary
