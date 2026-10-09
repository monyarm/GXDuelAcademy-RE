.file "_F_080D57A8.S"
.thumb
    push	{r4, lr}
    ldr	r4, =0x0202B0C0
    add	r0, r4, #0
    movs	r1, #24
    bl	FastClearMemory
    bl	F_080D6EDC
    ldr	r0, [r4, #16]
    ldr	r1, =0xFFF00FFF
    and	r0, r1
    movs	r1, #128
    lsl	r1, r1, #5
    orr	r0, r1
    str	r0, [r4, #16]
    movs	r0, #1
    pop	{r4}
    pop	{r1}
    bx	r1
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
