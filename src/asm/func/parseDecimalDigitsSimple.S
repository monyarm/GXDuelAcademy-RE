.file "parseDecimalDigitsSimple.S"
.thumb
ParseDecimalDigitsSimple:
    push	{r4, r5, r6, lr}
    add	r5, r0, #0
    add	r4, r1, #0
    movs	r3, #0
    movs	r1, #0
    ldrh	r0, [r4, #0]
    cmp	r3, r0
    bge	.L_skip
    ldrb	r2, [r5, #0]
    add	r0, r2, #0
    sub	r0, #48
    lsl	r0, r0, #24
    lsr	r0, r0, #24
    cmp	r0, #9
    bls	.L_skip_2
    strh	r3, [r4, #0]
    b	.L_skip
.L_skip_2:
    lsl	r0, r3, #2
    add	r0, r0, r3
    lsl	r0, r0, #17
    lsr	r3, r0, #16
    ldr	r6, =0x0000FFD0
    add	r0, r2, r6
    add	r0, r3, r0
    lsl	r0, r0, #16
    lsr	r3, r0, #16
    add	r1, #1
    ldrh	r0, [r4, #0]
    cmp	r1, r0
    bge	.L_skip
    add	r0, r5, r1
    ldrb	r2, [r0, #0]
    add	r0, r2, #0
    sub	r0, #48
    lsl	r0, r0, #24
    lsr	r0, r0, #24
    cmp	r0, #9
    bls	.L_skip_2
    strh	r1, [r4, #0]
.L_skip:
    add	r0, r3, #0
    pop	{r4, r5, r6}
    pop	{r1}
    bx	r1
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
