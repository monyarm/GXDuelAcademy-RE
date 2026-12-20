.file "queueAction.S"
.thumb
QueueAction:
    push	{r4, lr}
    ldr	r2, =UnkRam_020214E0
    ldr	r1, =0x0000090C
    add	r3, r2, r1
    ldrb	r4, [r3, #0]
    lsl	r1, r4, #3
    add	r1, r1, r2
    movs	r4, #0
    strh	r0, [r1, #12]
    ldrb	r1, [r3, #0]
    lsl	r0, r1, #3
    add	r0, r0, r2
    strh	r4, [r0, #14]
    ldrb	r1, [r3, #0]
    lsl	r0, r1, #3
    add	r0, r0, r2
    strh	r4, [r0, #16]
    ldrb	r1, [r3, #0]
    lsl	r0, r1, #3
    add	r0, r0, r2
    strh	r4, [r0, #18]
    ldr	r4, =0x0000080C
    add	r2, r2, r4
    ldrb	r0, [r3, #0]
    add	r2, r0, r2
    movs	r0, #1
    strb	r0, [r2, #0]
    ldrb	r0, [r3, #0]
    add	r0, #1
    strb	r0, [r3, #0]
    pop	{r4}
    pop	{r0}
    bx	r0
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
