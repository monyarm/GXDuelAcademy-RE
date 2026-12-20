.file "setTargetSelectRequest.S"
.thumb
SetTargetSelectRequest:
    push	{r4, r5, r6, r7, lr}
    ldr	r5, =Duelist
    ldr	r4, =0x00005641
    add	r6, r5, r4
    movs	r4, #1
    and	r0, r4
    lsl	r0, r0, #2
    movs	r4, #5
    neg	r4, r4
    ldrb	r7, [r6, #0]
    and	r4, r7
    orr	r4, r0
    strb	r4, [r6, #0]
    ldr	r0, =0x00005640
    add	r6, r5, r0
    lsl	r1, r1, #16
    lsr	r1, r1, #16
    movs	r0, #63
    and	r1, r0
    lsl	r1, r1, #12
    ldr	r0, [r6, #0]
    ldr	r4, =0xFFFC0FFF
    and	r0, r4
    orr	r0, r1
    str	r0, [r6, #0]
    ldr	r1, =0x00005644
    add	r0, r5, r1
    strh	r2, [r0, #0]
    ldr	r4, =0x00005646
    add	r5, r5, r4
    strh	r3, [r5, #0]
    bl	FlushTargetSelectRequest
    pop	{r4, r5, r6, r7}
    pop	{r0}
    bx	r0
    .ltorg
