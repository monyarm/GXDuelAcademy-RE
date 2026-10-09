.file "_F_080E08DC.S"
.thumb
    push	{r4, r5, r6, r7, lr}
    add	r5, r0, #0
    add	r7, r1, #0
    add	r4, r3, #0
    lsl	r2, r2, #16
    lsr	r6, r2, #16
.L_loop:
    add	r0, r4, #0
    movs	r1, #10
    bl	F_080F24A4
    add	r0, #48
    lsl	r0, r0, #24
    lsr	r0, r0, #24
    add	r1, r5, #0
    add	r2, r7, #0
    add	r3, r6, #0
    bl	F_080DFB58
    sub	r5, r5, r0
    add	r0, r4, #0
    movs	r1, #10
    bl	F_080F240C
    add	r4, r0, #0
    cmp	r4, #0
    bne	.L_loop
    pop	{r4, r5, r6, r7}
    pop	{r0}
    bx	r0
    .hword 0x0000   @ pad to 4-byte boundary
