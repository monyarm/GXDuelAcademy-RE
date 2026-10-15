.file "_F_080C672C.S"
.thumb
    push	{lr}
    ldr	r0, =VRAM + 0x1000
    movs	r1, #128
    lsl	r1, r1, #3
    bl	FastClearMemory
    bl	F_080C6530
    movs	r0, #1
    pop	{r1}
    bx	r1
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
