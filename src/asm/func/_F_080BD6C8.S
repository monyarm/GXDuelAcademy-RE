.file "_F_080BD6C8.S"
.thumb
F_080BD6C8:
    push	{r4, lr}
    add	r4, r0, #0
    ldr	r0, =SysState
    movs	r1, #228
    lsl	r1, r1, #1
    add	r0, r0, r1
    ldr	r3, [r0, #0]
    cmp	r3, #0
    beq	.L_return
    lsl	r1, r4, #2
    movs	r2, #170
    lsl	r2, r2, #1
    add	r0, r3, r2
    add	r0, r0, r1
    movs	r2, #0
    str	r2, [r0, #0]
    lsl	r1, r4, #1
    movs	r4, #190
    lsl	r4, r4, #1
    add	r0, r3, r4
    add	r0, r0, r1
    strh	r2, [r0, #0]
.L_return:
    pop	{r4}
    pop	{r0}
    bx	r0
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
