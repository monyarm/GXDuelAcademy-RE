.file "_F_080E795C.S"
.thumb
    push	{r4, r5, r6, r7, lr}
    add	r6, r0, #0
    add	r7, r1, #0
    add	r5, r2, #0
.L_loop:
    lsl	r4, r7, #16
    orr	r4, r6
    add	r0, r5, #0
    movs	r1, #10
    bl	F_080F24A4
    add	r2, r0, #0
    add	r2, #48
    lsl	r2, r2, #16
    lsr	r2, r2, #16
    add	r0, r4, #0
    movs	r1, #0
    bl	F_080E2DF4
    add	r0, r5, #0
    movs	r1, #10
    bl	F_080F240C
    add	r5, r0, #0
    sub	r6, #8
    cmp	r5, #0
    bne	.L_loop
    pop	{r4, r5, r6, r7}
    pop	{r0}
    bx	r0
    .hword 0x0000   @ pad to 4-byte boundary
