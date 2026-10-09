.file "_F_080E1C9C.S"
.thumb
    push	{r4, lr}
    add	r4, r1, #0
    add	r3, r0, #0
    add	r0, r2, #7
    lsr	r2, r0, #3
    cmp	r2, #0
    beq	.L_return
.L_loop:
    ldmia	r4!, {r0, r1}
    stmia	r3!, {r0, r1}
    sub	r2, #1
    cmp	r2, #0
    bne	.L_loop
.L_return:
    pop	{r4}
    pop	{r0}
    bx	r0
    .hword 0x0000   @ pad to 4-byte boundary
