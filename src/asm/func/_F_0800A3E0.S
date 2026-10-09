.file "_F_0800A3E0.S"
.thumb
    push	{r4, lr}
    ldr	r4, =0x02019F00
    ldr	r2, [r4, #0]
    ldr	r3, =0xFFF01FFF
    and	r2, r3
    movs	r3, #160
    lsl	r3, r3, #8
    orr	r2, r3
    str	r2, [r4, #0]
    str	r1, [r4, #8]
    movs	r1, #0
    bl	F_0800A334
    pop	{r4}
    pop	{r0}
    bx	r0
    .ltorg
