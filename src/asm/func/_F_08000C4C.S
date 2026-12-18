.file "_F_08000C4C.S"
.thumb
F_08000C4C:
    push	{r4, lr}
    sub	sp, #8
    add	r3, r2, #0
    lsl	r0, r0, #16
    lsr	r0, r0, #16
    movs	r4, #0
    cmp	r0, #1
    bne	.L_skip
    movs	r4, #1
.L_skip:
    ldr	r2, =D_097D7B18
    str	r1, [sp, #0]
    str	r3, [sp, #4]
    movs	r0, #2
    add	r1, r4, #0
    movs	r3, #0
    bl	F_08000BFC
    add	sp, #8
    pop	{r4}
    pop	{r0}
    bx	r0
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
