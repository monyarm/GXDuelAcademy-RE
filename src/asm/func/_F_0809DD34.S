.file "_F_0809DD34.S"
.thumb
    push	{r4, r5, lr}
    ldr	r4, =BaseMemoryAddr
    ldrh	r2, [r0, #0]
    lsl	r1, r2, #1
    add	r1, r1, r2
    lsl	r1, r1, #2
    add	r1, r1, r4
    ldr	r3, =0x00004CEC
    add	r1, r1, r3
    movs	r2, #1
    ldrb	r5, [r1, #0]
    orr	r2, r5
    strb	r2, [r1, #0]
    ldrh	r2, [r0, #0]
    lsl	r1, r2, #1
    add	r1, r1, r2
    lsl	r1, r1, #2
    add	r1, r1, r4
    add	r1, r1, r3
    movs	r0, #4
    ldrb	r5, [r1, #0]
    orr	r0, r5
    strb	r0, [r1, #0]
    bl	F_080E6EF8
    movs	r0, #1
    pop	{r4, r5}
    pop	{r1}
    bx	r1
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
