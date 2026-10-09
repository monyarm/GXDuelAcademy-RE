.file "_F_08091D28.S"
.thumb
    push	{lr}
    ldr	r1, =BaseMemoryAddr
    movs	r0, #64
    ldrb	r1, [r1, #0]
    and	r0, r1
    cmp	r0, #0
    bne	.L_skip
    bl	F_08009EA0
    lsl	r0, r0, #16
    lsr	r0, r0, #16
    b	.L_return
    .ltorg
.L_skip:
    movs	r0, #1
.L_return:
    pop	{r1}
    bx	r1
    .hword 0x0000   @ pad to 4-byte boundary
