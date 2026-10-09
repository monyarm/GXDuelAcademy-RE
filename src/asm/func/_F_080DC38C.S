.file "_F_080DC38C.S"
.thumb
    push	{lr}
    bl	F_080DC120
    ldr	r0, =0x03000040
    movs	r1, #224
    lsl	r1, r1, #1
    add	r0, r0, r1
    ldr	r0, [r0, #0]
    movs	r1, #131
    lsl	r1, r1, #4
    add	r0, r0, r1
    ldr	r0, [r0, #0]
    cmp	r0, #0
    beq	.L_skip
    bl	CallFunctionBxR0
.L_skip:
    ldr	r1, =0x04000108
    ldr	r0, =0x00C3FE94
    str	r0, [r1, #0]
    pop	{r0}
    bx	r0
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
