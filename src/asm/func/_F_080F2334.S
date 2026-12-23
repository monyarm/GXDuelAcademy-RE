.file "_F_080F2334.S"
.thumb
F_080F2334:
    push	{r4, r5, r6, lr}
    sub	sp, #192
    add	r4, r0, #0
    add	r5, r1, #0
    add	r6, r2, #0
.L_F_080F233E:
    ldr	r2, =REG_WAITCNT
.L_F_080F2340:
    ldrh	r0, [r2, #0]
.L_F_080F2342:
    ldr	r1, =0x0000FFFC
    and	r0, r1
.L_F_080F2346:
    movs	r1, #3
    orr	r0, r1
    strh	r0, [r2, #0]
    ldr	r3, =F_080F2304+1
    movs	r0, #1
.L_F_080F2350:
    bic	r3, r0
    mov	r2, sp
    ldr	r0, =F_080F2334+1
    ldr	r1, =F_080F2304+1
    sub	r0, r0, r1
.L_F_080F235A:
    lsl	r0, r0, #15
    b	.L_F_080F237C
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_loop:
    ldrh	r0, [r3, #0]
.L_F_080F2372:
    strh	r0, [r2, #0]
    add	r3, #2
    add	r2, #2
    sub	r0, r1, #1
    lsl	r0, r0, #16
.L_F_080F237C:
    lsr	r1, r0, #16
    cmp	r1, #0
    bne	.L_loop
    mov	r3, sp
    add	r3, #1
    add	r0, r4, #0
.L_F_080F2388:
    add	r1, r5, #0
    add	r2, r6, #0
    bl	CallFunctionBxR3
    add	sp, #192
    pop	{r4, r5, r6}
    pop	{r1}
    bx	r1
