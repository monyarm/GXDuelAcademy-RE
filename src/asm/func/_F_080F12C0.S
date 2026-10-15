.file "_F_080F12C0.S"
.thumb
    push	{r4, r5, r6, r7, lr}
    add	r4, r0, #0
    ldr	r2, =UnkRam_03000D6C
    movs	r3, #8
    movs	r6, #128
    movs	r5, #8
.L_loop:
    ldrb	r1, [r2, #31]
    add	r0, r6, #0
    and	r0, r1
    cmp	r0, #0
    beq	.L_skip
    movs	r7, #14
    ldrsh	r0, [r2, r7]
    cmp	r0, r4
    bne	.L_skip
    add	r0, r1, #0
    orr	r0, r5
    strb	r0, [r2, #31]
.L_skip:
    add	r2, #40
    sub	r3, #1
    cmp	r3, #0
    bne	.L_loop
    pop	{r4, r5, r6, r7}
    pop	{r0}
    bx	r0
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
