.file "_F_080A44A0.S"
.thumb
F_080A44A0:
    push	{r4, lr}
    ldr	r0, =SysState
    movs	r1, #238
    lsl	r1, r1, #1
    add	r0, r0, r1
    ldr	r3, [r0, #0]
    ldr	r2, =0x000004C4
    add	r0, r3, r2
    movs	r4, #0
    movs	r1, #10
    strh	r1, [r0, #0]
    add	r2, #2
    add	r0, r3, r2
    strh	r1, [r0, #0]
    ldr	r0, =REG_MOSAIC
    strh	r4, [r0, #0]
    ldr	r2, =REG_BG2CNT
    ldrh	r0, [r2, #0]
    movs	r1, #64
    orr	r0, r1
    strh	r0, [r2, #0]
    ldr	r0, =0x00000544
    add	r1, r3, r0
    movs	r0, #4
    ldrb	r2, [r1, #0]
    orr	r0, r2
    strb	r0, [r1, #0]
    ldr	r0, =0x0000053E
    add	r3, r3, r0
    strh	r4, [r3, #0]
    pop	{r4}
    pop	{r0}
    bx	r0
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
