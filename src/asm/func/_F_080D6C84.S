.file "_F_080D6C84.S"
.thumb
F_080D6C84:
    push	{r4, lr}
    ldr	r0, =SysState
    movs	r1, #254
    lsl	r1, r1, #1
    add	r0, r0, r1
    ldrh	r0, [r0, #0]
    lsr	r2, r0, #3
    movs	r0, #3
    and	r2, r0
    ldr	r0, =0x003300C3
    movs	r1, #128
    lsl	r1, r1, #7
    lsl	r2, r2, #1
    add	r2, #200
    movs	r4, #208
    lsl	r4, r4, #6
    add	r3, r4, #0
    orr	r2, r3
    movs	r3, #128
    lsl	r3, r3, #5
    bl	AddFlippedOamEntry
    pop	{r4}
    pop	{r0}
    bx	r0
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
