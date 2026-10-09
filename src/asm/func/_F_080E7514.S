.file "_F_080E7514.S"
.thumb
    push	{r4, r5, r6, lr}
    ldr	r2, =0x097F4678
    ldr	r0, =0x03000040
    ldr	r1, =0x000001F3
    add	r6, r0, r1
    ldrb	r3, [r6, #0]
    lsr	r1, r3, #6
    movs	r3, #250
    lsl	r3, r3, #1
    add	r4, r0, r3
    movs	r5, #63
    add	r0, r5, #0
    ldrb	r3, [r4, #0]
    and	r0, r3
    lsl	r0, r0, #2
    orr	r0, r1
    lsl	r0, r0, #2
    add	r0, r0, r2
    ldr	r0, [r0, #0]
    cmp	r0, #0
    beq	.L_skip
    bl	CallFunctionBxR0
    lsl	r0, r0, #16
    cmp	r0, #0
    beq	.L_skip_2
    ldrb	r3, [r6, #0]
    lsr	r0, r3, #6
    add	r1, r5, #0
    ldrb	r2, [r4, #0]
    and	r1, r2
    lsl	r1, r1, #2
    orr	r1, r0
    add	r1, #1
    movs	r2, #3
    and	r2, r1
    lsl	r2, r2, #6
    add	r0, r5, #0
    and	r0, r3
    orr	r0, r2
    strb	r0, [r6, #0]
    lsr	r1, r1, #2
    and	r1, r5
    movs	r0, #64
    neg	r0, r0
    ldrb	r3, [r4, #0]
    and	r0, r3
    orr	r0, r1
    strb	r0, [r4, #0]
    ldr	r0, =0xFFFFC03F
    ldrh	r1, [r4, #0]
    and	r0, r1
    strh	r0, [r4, #0]
    ldr	r0, [r4, #0]
    ldr	r1, =0xFFC03FFF
    and	r0, r1
    str	r0, [r4, #0]
.L_skip_2:
    movs	r0, #0
    b	.L_return
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip:
    .hword 0x2001
.L_return:
    pop	{r4, r5, r6}
    pop	{r1}
    bx	r1
