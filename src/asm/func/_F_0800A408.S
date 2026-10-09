.file "_F_0800A408.S"
.thumb
    push	{r4, lr}
    ldr	r4, =0x02019F00
    ldr	r2, [r4, #0]
    ldr	r3, =0xFFF01FFF
    and	r2, r3
    movs	r3, #224
    lsl	r3, r3, #8
    orr	r2, r3
    str	r2, [r4, #0]
    strh	r0, [r4, #12]
    movs	r0, #0
    bl	F_0800A334
    pop	{r4}
    pop	{r0}
    bx	r0
    .ltorg
