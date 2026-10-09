.file "_F_08003988.S"
.thumb
    push	{lr}
    movs	r2, #128
    lsl	r2, r2, #19
    ldrh	r0, [r2, #0]
    movs	r3, #248
    lsl	r3, r3, #5
    add	r1, r3, #0
    orr	r0, r1
    strh	r0, [r2, #0]
    ldr	r0, =BaseMemoryAddr
    ldrb	r0, [r0, #0]
    lsl	r0, r0, #27
    lsr	r0, r0, #30
    add	r0, #1
    bl	F_080E2634
    lsl	r0, r0, #16
    lsr	r0, r0, #16
    pop	{r1}
    bx	r1
    .ltorg
