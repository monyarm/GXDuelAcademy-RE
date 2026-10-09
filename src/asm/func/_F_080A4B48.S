.file "_F_080A4B48.S"
.thumb
    push	{r4, lr}
    add	r4, r0, #0
    ldr	r0, =0x03000040
    movs	r1, #238
    lsl	r1, r1, #1
    add	r0, r0, r1
    ldr	r0, [r0, #0]
    add	r1, #132
    add	r0, r0, r1
    ldrh	r1, [r0, #0]
    lsl	r2, r1, #2
    add	r2, r2, r1
    lsl	r2, r2, #3
    movs	r0, #240
    sub	r0, r0, r2
    add	r1, #1
    bl	BiosDiv
    add	r1, r0, #0
    add	r1, #40
    mul	r1, r4
    add	r0, r0, r1
    pop	{r4}
    pop	{r1}
    bx	r1
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
