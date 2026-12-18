.file "_F_080A5684.S"
.thumb
F_080A5684:
    push	{lr}
    add	r1, r0, #0
    ldr	r0, =SysState
    movs	r2, #238
    lsl	r2, r2, #1
    add	r0, r0, r2
    ldr	r2, [r0, #0]
    ldrh	r0, [r2, #28]
    cmp	r0, #0
    beq	.L_return
    lsl	r1, r1, #16
    lsr	r1, r1, #16
    movs	r3, #168
    lsl	r3, r3, #3
    add	r0, r2, r3
    ldr	r2, [r0, #0]
    movs	r0, #0
    bl	F_0800169C
.L_return:
    pop	{r0}
    bx	r0
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
