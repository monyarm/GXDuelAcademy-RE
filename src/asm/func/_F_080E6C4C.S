.file "_F_080E6C4C.S"
.thumb
F_080E6C4C:
    push	{r4, r5, r6, r7, lr}
    add	r4, r1, #0
    cmp	r0, #40
    bls	.L_skip
    movs	r0, #40
.L_skip:
    ldr	r1, =BaseMemoryAddr
    lsl	r2, r0, #2
    add	r0, r2, r1
    ldr	r3, =0x000060E4
    add	r5, r0, r3
    ldrh	r6, [r5, #0]
    lsl	r3, r6, #16
    lsr	r0, r3, #19
    add	r7, r1, #0
    cmp	r0, r4
    bcs	.L_skip_2
    add	r4, r0, #0
.L_skip_2:
    lsr	r1, r3, #19
    sub	r1, r1, r4
    lsl	r1, r1, #3
    movs	r0, #7
    and	r0, r6
    orr	r0, r1
    strh	r0, [r5, #0]
    lsl	r0, r0, #16
    lsr	r0, r0, #19
    cmp	r0, #0
    bne	.L_skip_3
    ldrb	r1, [r5, #0]
    lsl	r0, r1, #29
    cmp	r0, #0
    blt	.L_skip_3
    movs	r0, #2
    neg	r0, r0
    and	r0, r1
    strb	r0, [r5, #0]
.L_skip_3:
    add	r0, r2, r7
    ldr	r1, =0x000060E4
    add	r0, r0, r1
    ldrh	r0, [r0, #0]
    lsr	r0, r0, #3
    pop	{r4, r5, r6, r7}
    pop	{r1}
    bx	r1
    .ltorg
