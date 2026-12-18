.file "_F_080CC324.S"
.thumb
F_080CC324:
    push	{r4, r5, r6, lr}
    add	r3, r0, #0
    movs	r2, #1
    ldr	r0, =BaseMemoryAddr
    movs	r5, #3
    neg	r5, r5
    ldr	r4, =0x00004EA0
    add	r1, r0, r4
    movs	r4, #2
.L_loop:
    cmp	r2, r3
    bne	.L_skip
    add	r0, r5, #0
    ldrb	r6, [r1, #0]
    and	r0, r6
    b	.L_skip_2
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip:
    ldrb	r0, [r1, #0]
    orr	r0, r4
.L_skip_2:
    strb	r0, [r1, #0]
    add	r1, #4
    add	r2, #1
    cmp	r2, #25
    bls	.L_loop
    pop	{r4, r5, r6}
    pop	{r0}
    bx	r0
