.file "_F_080F2260.S"
.thumb
    push	{r4, r5, r6, lr}
    sub	sp, #128
    add	r4, r0, #0
    add	r5, r1, #0
    add	r6, r2, #0
    ldr	r2, =0x04000204
    ldrh	r0, [r2, #0]
    ldr	r1, =0x0000FFFC
    and	r0, r1
    movs	r1, #3
    orr	r0, r1
    strh	r0, [r2, #0]
    ldr	r3, =F_080F223C+1
    movs	r0, #1
    bic	r3, r0
    mov	r2, sp
    ldr	r0, =F_080F2260+1
    ldr	r1, =F_080F223C+1
    sub	r0, r0, r1
    lsl	r0, r0, #15
    b	.L_skip
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_loop:
    ldrh	r0, [r3, #0]
    strh	r0, [r2, #0]
    add	r3, #2
    add	r2, #2
    sub	r0, r1, #1
    lsl	r0, r0, #16
.L_skip:
    lsr	r1, r0, #16
    cmp	r1, #0
    bne	.L_loop
    mov	r3, sp
    add	r3, #1
    add	r0, r4, #0
    add	r1, r5, #0
    add	r2, r6, #0
    bl	CallFunctionBxR3
    add	sp, #128
    pop	{r4, r5, r6}
    pop	{r0}
    bx	r0
