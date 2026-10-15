.file "_F_080EAF8C.S"
.thumb
    push	{lr}
    ldr	r0, =VRAM + 0xC00
    movs	r3, #128
    lsl	r3, r3, #19
    ldrh	r2, [r3, #0]
    ldr	r1, =0x0000F7FF
    and	r1, r2
    strh	r1, [r3, #0]
    movs	r1, #128
    bl	FastClearMemory
    pop	{r0}
    bx	r0
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
