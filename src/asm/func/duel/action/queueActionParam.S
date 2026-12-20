.file "queueActionParam.S"
.thumb
QueueActionParam:
    push	{r4, r5, lr}
    ldr	r3, =UnkRam_020214E0
    ldr	r2, =0x0000090C
    add	r4, r3, r2
    ldrb	r5, [r4, #0]
    lsl	r2, r5, #3
    add	r2, r2, r3
    movs	r5, #0
    strh	r0, [r2, #12]
    ldrb	r2, [r4, #0]
    lsl	r0, r2, #3
    add	r0, r0, r3
    strh	r1, [r0, #14]
    ldrb	r1, [r4, #0]
    lsl	r0, r1, #3
    add	r0, r0, r3
    strh	r5, [r0, #16]
    ldrb	r2, [r4, #0]
    lsl	r0, r2, #3
    add	r0, r0, r3
    strh	r5, [r0, #18]
    ldr	r5, =0x0000080C
    add	r3, r3, r5
    ldrb	r0, [r4, #0]
    add	r3, r0, r3
    movs	r0, #2
    strb	r0, [r3, #0]
    ldrb	r0, [r4, #0]
    add	r0, #1
    strb	r0, [r4, #0]
    pop	{r4, r5}
    pop	{r0}
    bx	r0
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
