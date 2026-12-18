.file "_F_080F1990.S"
.thumb
F_080F1990:
    push	{r4, r5, r6, lr}
    add	r5, r0, #0
    add	r3, r1, #0
    cmp	r3, #0
    bge	.L_skip
    movs	r3, #15
.L_skip:
    cmp	r3, #16
    ble	.L_skip_2
    movs	r3, #16
.L_skip_2:
    ldr	r2, =UnkRam_03000D6C
    movs	r6, #128
    movs	r4, #15
.L_loop:
    ldrb	r1, [r2, #31]
    add	r0, r6, #0
    and	r0, r1
    cmp	r0, #0
    beq	.L_skip_3
F_080F19B2:
    movs	r1, #14
    ldrsh	r0, [r2, r1]
    cmp	r0, r5
    bne	.L_skip_3
    add	r0, r2, #0
    add	r0, #32
    strb	r3, [r0, #0]
.L_skip_3:
    add	r2, #40
    sub	r4, #1
    cmp	r4, #0
    bge	.L_loop
    pop	{r4, r5, r6}
    pop	{r0}
    bx	r0
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
