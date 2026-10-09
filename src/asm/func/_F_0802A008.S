.file "_F_0802A008.S"
.thumb
    push	{lr}
    add	r2, r0, #0
    lsl	r1, r1, #16
    lsr	r3, r1, #16
    ldr	r0, [r2, #0]
    ldr	r1, =0x0007FE00
    and	r0, r1
    movs	r1, #228
    lsl	r1, r1, #9
    cmp	r0, r1
    beq	.L_skip
    add	r0, r2, #0
    add	r1, r3, #0
    bl	F_080296D0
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
