.file "parseDecimalDigits.S"
.thumb
ParseDecimalDigits:
    push	{r4, lr}
    add	r2, r1, #0
    sub	r1, r2, #1
    add	r3, r0, r1
    movs	r4, #0
    movs	r1, #1
    cmp	r2, #0
    beq	.L_skip
.L_loop:
    ldrb	r0, [r3, #0]
    sub	r0, #48
    mul	r0, r1
    add	r4, r4, r0
    lsl	r0, r1, #2
    add	r0, r0, r1
    lsl	r1, r0, #1
    sub	r2, #1
    sub	r3, #1
    cmp	r2, #0
    bne	.L_loop
.L_skip:
    add	r0, r4, #0
    pop	{r4}
    pop	{r1}
    bx	r1
    .hword 0x0000   @ pad to 4-byte boundary
