.file "writeSramEx.S"
.thumb
WriteSramEx:
    push	{r4, r5, r6, r7, lr}
    add	r6, r0, #0
    add	r5, r1, #0
    add	r4, r2, #0
    movs	r7, #0
    b	.L_skip
.L_loop:
    add	r0, r7, #1
F_080F23A6:
    lsl	r0, r0, #24
    lsr	r7, r0, #24
.L_skip:
    cmp	r7, #2
    bhi	.L_skip_2
    add	r0, r6, #0
F_080F23B0:
    add	r1, r5, #0
    add	r2, r4, #0
    bl	F_080F22C4
    add	r0, r6, #0
    add	r1, r5, #0
    add	r2, r4, #0
    bl	F_080F2334
    add	r3, r0, #0
    cmp	r3, #0
    bne	.L_loop
.L_skip_2:
    add	r0, r3, #0
    pop	{r4, r5, r6, r7}
    pop	{r1}
    bx	r1
