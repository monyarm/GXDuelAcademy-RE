.file "_F_08054610.S"
.thumb
F_08054610:
    push	{lr}
    add	r2, r0, #0
    add	r3, r1, #0
    ldr	r0, [r2, #0]
    ldr	r1, =0x0007FE00
    and	r0, r1
    movs	r1, #148
    lsl	r1, r1, #7
    cmp	r0, r1
    beq	.L_skip
    add	r0, r2, #0
    add	r1, r3, #0
    bl	SelectTargetEquip
    lsl	r0, r0, #16
    lsr	r0, r0, #16
    b	.L_return
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip:
    movs	r0, #1
.L_return:
    pop	{r1}
    bx	r1
    .hword 0x0000
