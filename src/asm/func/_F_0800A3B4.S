.file "_F_0800A3B4.S"
.thumb
    push	{r4, r5, lr}
    ldr	r5, =0x02019F00
    ldr	r3, [r5, #0]
    ldr	r4, =0xFFF01FFF
    and	r3, r4
    movs	r4, #128
    lsl	r4, r4, #8
    orr	r3, r4
    str	r3, [r5, #0]
    strh	r0, [r5, #12]
    add	r0, r1, #0
    add	r1, r2, #0
    bl	F_0800A334
    pop	{r4, r5}
    pop	{r0}
    bx	r0
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
