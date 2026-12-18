.file "_F_080A6604.S"
.thumb
F_080A6604:
    push	{lr}
    ldr	r0, =SysState
    movs	r1, #238
    lsl	r1, r1, #1
    add	r0, r0, r1
    ldr	r1, [r0, #0]
    ldr	r0, =0x00000544
    add	r1, r1, r0
    movs	r0, #1
    ldrb	r1, [r1, #0]
    and	r0, r1
    cmp	r0, #0
    beq	.L_return
    bl	F_08001E28
    bl	F_080A7E04
.L_return:
    pop	{r0}
    bx	r0
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
