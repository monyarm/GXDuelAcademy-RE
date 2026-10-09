.file "_F_080E2DCC.S"
.thumb
    push	{r4, lr}
    lsl	r0, r0, #16
    ldr	r3, =0x03000040
    movs	r4, #222
    lsl	r4, r4, #1
    add	r3, r3, r4
    ldr	r3, [r3, #0]
    lsr	r0, r0, #11
    add	r3, r3, r0
    lsr	r0, r1, #16
    strh	r0, [r3, #6]
    strh	r1, [r3, #14]
    lsr	r0, r2, #16
    strh	r0, [r3, #22]
    strh	r2, [r3, #30]
    pop	{r4}
    pop	{r0}
    bx	r0
    .ltorg
