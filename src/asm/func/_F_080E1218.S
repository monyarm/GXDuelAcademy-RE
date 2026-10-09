.file "_F_080E1218.S"
.thumb
    push	{r4, r5, lr}
    lsl	r2, r2, #16
    lsr	r2, r2, #16
    ldr	r4, =0x02006190
    movs	r5, #0
    movs	r3, #15
    and	r2, r3
    lsl	r3, r2, #4
    orr	r3, r2
    lsl	r2, r3, #8
    orr	r3, r2
    strh	r3, [r4, #32]
    strh	r1, [r4, #34]
    str	r0, [r4, #20]
    strh	r5, [r4, #36]
    strh	r5, [r4, #38]
    strh	r5, [r4, #40]
    strh	r5, [r4, #42]
    movs	r0, #4
    ldrb	r1, [r4, #16]
    orr	r0, r1
    strb	r0, [r4, #16]
    pop	{r4, r5}
    pop	{r0}
    bx	r0
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
