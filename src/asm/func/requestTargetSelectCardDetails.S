.file "requestTargetSelectCardDetails.S"
.thumb
RequestTargetSelectCardDetails:
    push	{r4, r5, r6, lr}
    ldr	r4, =Duelist
    ldr	r3, =0x00005641
    add	r5, r4, r3
    movs	r3, #1
    and	r0, r3
    lsl	r0, r0, #2
    movs	r3, #5
    neg	r3, r3
    ldrb	r6, [r5, #0]
    and	r3, r6
    orr	r3, r0
    strb	r3, [r5, #0]
    ldr	r0, =0x00005640
    add	r5, r4, r0
    ldr	r0, [r5, #0]
    ldr	r3, =0xFFFC0FFF
    and	r0, r3
    movs	r3, #152
    lsl	r3, r3, #9
    orr	r0, r3
    str	r0, [r5, #0]
    lsl	r1, r1, #24
    lsr	r1, r1, #24
    lsl	r2, r2, #24
    lsr	r2, r2, #16
    orr	r1, r2
    ldr	r3, =0x00005644
    add	r4, r4, r3
    strh	r1, [r4, #0]
    bl	FlushTargetSelectRequest
    pop	{r4, r5, r6}
    pop	{r0}
    bx	r0
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
