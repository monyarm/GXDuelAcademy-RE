.file "queueActionParams3.S"
.thumb
QueueActionParams3:
    push	{r4, r5, r6, r7, lr}
    ldr	r5, =UnkRam_020214E0
    ldr	r4, =0x0000090C
    add	r6, r5, r4
    ldrb	r7, [r6, #0]
    lsl	r4, r7, #3
    add	r4, r4, r5
    strh	r0, [r4, #12]
    ldrb	r4, [r6, #0]
    lsl	r0, r4, #3
    add	r0, r0, r5
    strh	r1, [r0, #14]
    ldrb	r7, [r6, #0]
    lsl	r0, r7, #3
    add	r0, r0, r5
    strh	r2, [r0, #16]
    ldrb	r1, [r6, #0]
    lsl	r0, r1, #3
    add	r0, r0, r5
    strh	r3, [r0, #18]
    ldr	r4, =0x0000080C
    add	r5, r5, r4
    ldrb	r7, [r6, #0]
    add	r5, r7, r5
    movs	r0, #4
    strb	r0, [r5, #0]
    ldrb	r0, [r6, #0]
    add	r0, #1
    strb	r0, [r6, #0]
    pop	{r4, r5, r6, r7}
    pop	{r0}
    bx	r0
    .ltorg
