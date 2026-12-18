.file "_F_08066668.S"
.thumb
F_08066668:
    push	{lr}
    bl	F_08061D10
    cmp	r0, #0
    bne	.L_skip
    movs	r0, #0
    b	.L_return
.L_skip:
    ldr	r2, =PlayerDuelData
    ldr	r0, =0x00005630
    add	r3, r2, r0
    ldr	r0, [r3, #0]
    ldr	r1, =0xFF807FFF
    and	r0, r1
    movs	r1, #128
    lsl	r1, r1, #8
    orr	r0, r1
    str	r0, [r3, #0]
    ldr	r1, =0x00005632
    add	r2, r2, r1
    ldr	r0, =0xFFFF807F
    ldrh	r3, [r2, #0]
    and	r0, r3
    movs	r3, #160
    lsl	r3, r3, #4
    add	r1, r3, #0
    orr	r0, r1
    strh	r0, [r2, #0]
    movs	r0, #1
.L_return:
    pop	{r1}
    bx	r1
    .ltorg
