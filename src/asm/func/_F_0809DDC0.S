.file "_F_0809DDC0.S"
.thumb
    push	{lr}
    ldr	r2, =BaseMemoryAddr
    ldrh	r0, [r0, #0]
    lsl	r1, r0, #2
    add	r1, r1, r2
    ldr	r0, =0x00004E9C
    add	r1, r1, r0
    movs	r0, #1
    ldrb	r2, [r1, #0]
    orr	r0, r2
    strb	r0, [r1, #0]
    bl	F_080E6EF8
    movs	r0, #1
    pop	{r1}
    bx	r1
    .ltorg
