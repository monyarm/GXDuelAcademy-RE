.file "checkConsistencyYUGIOHGX.S"
.thumb
CheckConsistencyYUGIOHGX:
    push	{lr}
    ldr	r0, =str_yugiohgx
    ldr	r1, =UnkRam_0200384E
    movs	r2, #8
    bl	StringIsDifferent
    cmp	r0, #0
    bne	.L_skip
    bl	F_080E6EA8
    lsl	r0, r0, #16
    cmp	r0, #0
    beq	.L_skip
    movs	r0, #1
    b	.L_return
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip:
    movs	r0, #0
.L_return:
    pop	{r1}
    bx	r1
    .hword 0x0000   @ pad to 4-byte boundary
