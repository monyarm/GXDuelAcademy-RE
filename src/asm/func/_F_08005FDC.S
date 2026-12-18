.file "_F_08005FDC.S"
.thumb
F_08005FDC:
    push	{r4, lr}
    bl	F_08026250
    lsl	r0, r0, #16
    lsr	r4, r0, #16
    bl	F_0800624C
    cmp	r4, #0
    beq	.L_skip
    ldr	r1, =SysState
    ldr	r0, =0x00000226
    add	r1, r1, r0
    movs	r0, #128
    ldrb	r1, [r1, #0]
    and	r0, r1
    cmp	r0, #0
    bne	.L_skip
    bl	F_0800BC20
.L_skip:
    add	r0, r4, #0
    pop	{r4}
    pop	{r1}
    bx	r1
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
