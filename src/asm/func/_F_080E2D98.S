.file "_F_080E2D98.S"
.thumb
    push	{r4, lr}
    lsl	r0, r0, #16
    lsl	r1, r1, #16
    lsr	r1, r1, #16
    lsl	r2, r2, #16
    lsr	r2, r2, #16
    ldr	r3, =0x03000040
    movs	r4, #222
    lsl	r4, r4, #1
    add	r3, r3, r4
    ldr	r3, [r3, #0]
    lsr	r0, r0, #11
    add	r3, r3, r0
    strh	r1, [r3, #6]
    strh	r2, [r3, #14]
    lsl	r2, r2, #16
    asr	r2, r2, #16
    neg	r2, r2
    strh	r2, [r3, #22]
    strh	r1, [r3, #30]
    pop	{r4}
    pop	{r0}
    bx	r0
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
