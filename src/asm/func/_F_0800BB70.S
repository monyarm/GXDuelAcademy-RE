.file "_F_0800BB70.S"
.thumb
F_0800BB70:
    push	{r4, r5, lr}
    add	r4, r0, #0
    lsl	r1, r1, #16
    lsr	r1, r1, #16
    ldr	r3, =DuelState
    movs	r0, #1
    add	r2, r1, #0
    and	r2, r0
    movs	r0, #2
    neg	r0, r0
    ldrb	r5, [r3, #24]
    and	r0, r5
    orr	r0, r2
    strb	r0, [r3, #24]
    cmp	r1, #0
    bne	.L_skip
    ldr	r1, =DuelFieldState
    movs	r0, #255
    strb	r0, [r1, #20]
    ldr	r0, =0x0000FFED
    ldrh	r2, [r1, #4]
    and	r0, r2
    strh	r0, [r1, #4]
    b	.L_skip_2
    .ltorg
.L_skip:
    ldr	r0, =DuelFieldState
    strb	r4, [r0, #20]
    ldr	r1, =0x0000FFF9
    ldrh	r5, [r0, #4]
    and	r1, r5
    movs	r2, #16
    orr	r1, r2
    strh	r1, [r0, #4]
    add	r1, r0, #0
.L_skip_2:
    movs	r0, #2
    neg	r0, r0
    ldrb	r2, [r1, #24]
    and	r0, r2
    strb	r0, [r1, #24]
    pop	{r4, r5}
    pop	{r0}
    bx	r0
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
