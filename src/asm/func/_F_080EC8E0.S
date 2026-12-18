.file "_F_080EC8E0.S"
.thumb
F_080EC8E0:
    push	{r4, r5, r6, r7, lr}
    ldr	r1, =UnkRam_03001860
    movs	r0, #0
.L_loop_2:
    movs	r4, #0
    add	r7, r1, #0
    add	r7, #28
    add	r6, r0, #1
    add	r5, r1, #0
.L_loop:
    ldmia	r5!, {r0}
    bl	F_080A8164
    add	r4, #1
    cmp	r4, #3
    bls	.L_loop
    add	r1, r7, #0
    add	r0, r6, #0
    cmp	r0, #6
    bls	.L_loop_2
    pop	{r4, r5, r6, r7}
    pop	{r0}
    bx	r0
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
