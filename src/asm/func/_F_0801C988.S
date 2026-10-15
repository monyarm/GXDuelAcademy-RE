.file "_F_0801C988.S"
.thumb
    push	{r4, lr}
    ldr	r4, =UnkRam_020214E0
    ldrh	r0, [r4, #2]
    ldrh	r1, [r4, #4]
    bl	F_0800F050
    movs	r0, #145
    lsl	r0, r0, #4
    add	r4, r4, r0
    movs	r0, #33
    neg	r0, r0
    ldrb	r1, [r4, #0]
    and	r0, r1
    strb	r0, [r4, #0]
    pop	{r4}
    pop	{r0}
    bx	r0
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
