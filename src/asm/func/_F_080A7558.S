.file "_F_080A7558.S"
.thumb
F_080A7558:
    push	{lr}
    ldr	r0, =SysState
    movs	r1, #238
    lsl	r1, r1, #1
    add	r0, r0, r1
    ldr	r0, [r0, #0]
    movs	r1, #0
    ldrb	r0, [r0, #16]
    lsl	r0, r0, #28
    lsr	r0, r0, #28
    cmp	r0, #1
    beq	.L_skip
    cmp	r0, #2
    bne	.L_skip_2
.L_skip:
    bl	F_080A521C
    lsl	r0, r0, #16
    lsr	r1, r0, #16
.L_skip_2:
    add	r0, r1, #0
    pop	{r1}
    bx	r1
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
