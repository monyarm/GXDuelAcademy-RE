.file "_F_080F18F4.S"
.thumb
F_080F18F4:
    push	{r4, r5, lr}
    add	r5, r2, #0
    ldr	r4, =SoundDriver
    bl	F_080F1820
    movs	r1, #224
    lsl	r1, r1, #2
    add	r0, r4, r1
    movs	r2, #0
    strb	r5, [r0, #0]
    ldr	r0, =0x00000381
    add	r1, r4, r0
    movs	r0, #16
    strb	r0, [r1, #0]
    ldr	r1, =0x0000037F
    add	r0, r4, r1
F_080F1914:
    strb	r2, [r0, #0]
    ldr	r0, =0x0000037E
F_080F1918:
    add	r4, r4, r0
    strb	r2, [r4, #0]
    pop	{r4, r5}
    pop	{r0}
    bx	r0
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
