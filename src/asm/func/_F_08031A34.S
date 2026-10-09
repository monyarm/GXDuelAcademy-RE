.file "_F_08031A34.S"
.thumb
    push	{lr}
    add	r2, r0, #0
    ldr	r0, [r2, #0]
    ldr	r1, =0x0007FE00
    and	r0, r1
    movs	r1, #228
    lsl	r1, r1, #9
    cmp	r0, r1
    beq	.L_skip
    movs	r0, #1
    b	.L_return
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip:
    ldrb	r1, [r2, #0]
    lsl	r0, r1, #31
    lsr	r0, r0, #31
    ldrh	r2, [r2, #0]
    lsl	r1, r2, #23
    lsr	r1, r1, #24
    movs	r2, #250
    lsl	r2, r2, #1
    bl	F_08030280
    lsl	r0, r0, #16
    lsr	r0, r0, #16
.L_return:
    pop	{r1}
    bx	r1
