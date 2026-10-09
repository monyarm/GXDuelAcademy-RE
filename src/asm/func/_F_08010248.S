.file "_F_08010248.S"
.thumb
    push	{r4, lr}
    sub	sp, #4
    add	r4, r0, #0
    movs	r1, #0
    mov	r2, sp
    bl	F_08010010
    lsl	r0, r0, #16
    cmp	r0, #0
    beq	.L_skip
    mov	r0, sp
    ldrb	r1, [r0, #0]
    add	r0, r4, #0
    bl	F_080117A0
.L_skip:
    add	sp, #4
    pop	{r4}
    pop	{r0}
    bx	r0
    .hword 0x0000   @ pad to 4-byte boundary
