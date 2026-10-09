.file "_F_080E7998.S"
.thumb
    push	{r4, r5, r6, lr}
    add	r5, r0, #0
    add	r6, r1, #0
    add	r4, r2, #0
    b	.L_skip
.L_loop:
    lsl	r0, r6, #16
    orr	r0, r5
    ldrb	r2, [r4, #0]
    add	r4, #1
    movs	r1, #0
    bl	F_080E2DF4
    add	r5, #8
.L_skip:
    ldrb	r0, [r4, #0]
    cmp	r0, #0
    bne	.L_loop
    pop	{r4, r5, r6}
    pop	{r0}
    bx	r0
    .hword 0x0000   @ pad to 4-byte boundary
