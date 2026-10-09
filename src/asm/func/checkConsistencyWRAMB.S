.file "checkConsistencyWRAMB.S"
.thumb
CheckConsistencyWRAMB:
    push	{lr}
    bl	F_080E6E70
    lsl	r0, r0, #16
    lsr	r0, r0, #16
    ldr	r1, =BaseMemoryAddr
    ldr	r2, =0x00006184
    add	r1, r1, r2
    movs	r2, #0
    ldrh	r1, [r1, #0]
    cmp	r0, r1
    bne	.L_skip
    movs	r2, #1
.L_skip:
    add	r0, r2, #0
    pop	{r1}
    bx	r1
    .ltorg
