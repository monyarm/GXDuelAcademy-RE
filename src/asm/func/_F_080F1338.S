.file "_F_080F1338.S"
.thumb
    push	{r4, lr}
    ldr	r2, =UnkRam_03000D6C
    movs	r3, #8
    movs	r4, #128
.L_loop:
    ldrb	r1, [r2, #31]
    add	r0, r4, #0
    and	r0, r1
    cmp	r0, #0
    bne	.L_skip
    add	r2, #40
    sub	r3, #1
    cmp	r3, #0
    bne	.L_loop
    movs	r0, #1
    neg	r0, r0
    b	.L_return
    .ltorg
.L_skip:
    movs	r1, #14
    ldrsh	r0, [r2, r1]
.L_return:
    pop	{r4}
    pop	{r1}
    bx	r1
    .hword 0x0000   @ pad to 4-byte boundary
