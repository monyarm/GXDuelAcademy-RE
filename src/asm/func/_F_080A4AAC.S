.file "_F_080A4AAC.S"
.thumb
F_080A4AAC:
    push	{r4, lr}
    ldr	r1, =SysState
    movs	r2, #238
    lsl	r2, r2, #1
    add	r1, r1, r2
    ldr	r4, [r1, #0]
    ldr	r3, =0x000004C4
    add	r1, r4, r3
    ldrh	r2, [r1, #0]
    add	r3, #4
    add	r1, r4, r3
    strh	r2, [r1, #0]
    ldr	r2, =0x000004C6
    add	r1, r4, r2
    ldrh	r2, [r1, #0]
    add	r3, #2
    add	r1, r4, r3
    strh	r2, [r1, #0]
    bl	F_080A4B48
    ldr	r2, =0x000004CC
    add	r1, r4, r2
    strh	r0, [r1, #0]
    ldr	r3, =0x000004CE
    add	r1, r4, r3
    movs	r0, #90
    strh	r0, [r1, #0]
    ldr	r1, =0x000004D2
    add	r0, r4, r1
    movs	r1, #10
    strh	r1, [r0, #0]
    add	r2, #4
    add	r0, r4, r2
    strh	r1, [r0, #0]
    add	r3, #118
    add	r4, r4, r3
    movs	r0, #4
    ldrb	r1, [r4, #0]
    orr	r0, r1
    strb	r0, [r4, #0]
    pop	{r4}
    pop	{r0}
    bx	r0
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
