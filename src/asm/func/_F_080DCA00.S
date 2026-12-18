.file "_F_080DCA00.S"
.thumb
F_080DCA00:
    push	{r4, lr}
    sub	sp, #12
    add	r4, r1, #0
    add	r2, sp, #4
    add	r3, sp, #8
    mov	r1, sp
    bl	F_080DC970
    movs	r0, #63
    ldr	r1, [sp, #0]
    and	r1, r0
    movs	r0, #64
    neg	r0, r0
    ldrb	r2, [r4, #0]
    and	r0, r2
    orr	r0, r1
    strb	r0, [r4, #0]
    ldr	r1, [sp, #4]
    movs	r0, #15
    and	r1, r0
    lsl	r1, r1, #6
    ldr	r0, =0xFFFFFC3F
    ldrh	r2, [r4, #0]
    and	r0, r2
    orr	r0, r1
    strh	r0, [r4, #0]
    ldr	r1, [sp, #8]
    lsl	r1, r1, #2
    movs	r0, #3
    ldrb	r2, [r4, #1]
    and	r0, r2
    orr	r0, r1
    strb	r0, [r4, #1]
    add	sp, #12
    pop	{r4}
    pop	{r0}
    bx	r0
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
