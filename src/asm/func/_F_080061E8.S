.file "_F_080061E8.S"
.thumb
F_080061E8:
    push	{r4, lr}
    ldr	r4, =DuelState
    movs	r1, #202
    lsl	r1, r1, #3
    add	r0, r4, #0
    bl	FastClearMemory
    movs	r0, #16
    neg	r0, r0
    ldrb	r1, [r4, #0]
    and	r0, r1
    strb	r0, [r4, #0]
    bl	F_0809A4B4
    pop	{r4}
    pop	{r0}
    bx	r0
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
