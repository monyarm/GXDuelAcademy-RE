.file "_F_0800A464.S"
.thumb
    push	{r4, lr}
    add	r4, r0, #0
    ldr	r3, =0x02019F00
    ldr	r0, [r3, #0]
    ldr	r2, =0xFFF01FFF
    and	r0, r2
    movs	r2, #216
    lsl	r2, r2, #10
    orr	r0, r2
    str	r0, [r3, #0]
    strh	r4, [r3, #4]
    str	r1, [r3, #8]
    lsl	r0, r0, #12
    lsr	r0, r0, #25
    movs	r1, #0
    movs	r2, #0
    movs	r3, #0
    bl	F_0800A31C
    pop	{r4}
    pop	{r0}
    bx	r0
    .ltorg
