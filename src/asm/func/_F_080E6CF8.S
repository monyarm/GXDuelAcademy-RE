.file "_F_080E6CF8.S"
.thumb
F_080E6CF8:
    push	{r4, r5, r6, lr}
    add	r5, r1, #0
    lsl	r2, r2, #16
    lsr	r2, r2, #16
    lsl	r3, r3, #16
    lsr	r4, r3, #16
    cmp	r2, #1
    bne	.L_skip
    ldr	r2, =BaseMemoryAddr
    lsl	r3, r0, #2
    add	r1, r3, r2
    ldr	r0, =0x000060E4
    add	r1, r1, r0
    movs	r0, #2
    ldrb	r6, [r1, #0]
    orr	r0, r6
    b	.L_skip_2
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip:
    ldr	r2, =BaseMemoryAddr
    lsl	r3, r0, #2
    add	r1, r3, r2
    ldr	r0, =0x000060E4
    add	r1, r1, r0
    movs	r0, #3
    neg	r0, r0
    ldrb	r6, [r1, #0]
    and	r0, r6
.L_skip_2:
    strb	r0, [r1, #0]
    cmp	r4, #1
    bne	.L_skip_3
    add	r1, r3, r2
    ldr	r0, =0x000060E4
    add	r1, r1, r0
    movs	r0, #4
    ldrb	r4, [r1, #0]
    orr	r0, r4
    b	.L_skip_4
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_3:
    add	r1, r3, r2
    ldr	r6, =0x000060E4
    add	r1, r1, r6
    movs	r0, #5
    neg	r0, r0
    ldrb	r4, [r1, #0]
    and	r0, r4
.L_skip_4:
    strb	r0, [r1, #0]
    add	r1, r3, r2
    ldr	r6, =0x000060E4
    add	r1, r1, r6
    lsl	r2, r5, #3
    movs	r0, #7
    ldrh	r3, [r1, #0]
    and	r0, r3
    orr	r0, r2
    strh	r0, [r1, #0]
    movs	r0, #1
    ldrb	r4, [r1, #0]
    orr	r0, r4
    strb	r0, [r1, #0]
    pop	{r4, r5, r6}
    pop	{r0}
    bx	r0
    .ltorg
