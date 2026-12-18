.file "_F_08099BD0.S"
.thumb
F_08099BD0:
    push	{r4, r5, r6, lr}
    add	r4, r1, #0
    lsl	r0, r0, #24
    lsr	r0, r0, #24
    movs	r1, #192
    lsl	r1, r1, #19
    ldr	r2, =0x0001869F
    cmp	r4, r2
    bls	.L_skip
    add	r4, r2, #0
.L_skip:
    cmp	r0, #1
    bne	.L_skip_2
    add	r1, #10
    b	.L_skip_3
    .ltorg
.L_skip_2:
    ldr	r0, =0x0000040A
    add	r1, r1, r0
.L_skip_3:
    add	r5, r1, #0
    movs	r6, #4
.L_loop:
    add	r0, r4, #0
    movs	r1, #10
    bl	FastModulo
    add	r0, #2
    strh	r0, [r5, #0]
    add	r0, r4, #0
    movs	r1, #10
    bl	F_080F2574
    add	r4, r0, #0
    sub	r5, #2
    sub	r6, #1
    cmp	r6, #0
    bge	.L_loop
    pop	{r4, r5, r6}
    pop	{r0}
    bx	r0
    .ltorg
