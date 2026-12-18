.file "_F_08079FDC.S"
.thumb
F_08079FDC:
    push	{r4, lr}
    add	r4, r0, #0
    movs	r3, #0
    ldr	r0, =deck_pool_table
    add	r2, r0, #0
    add	r2, #12
    add	r1, r0, #0
    add	r1, #16
.L_loop:
    ldr	r0, [r1, #0]
    sub	r0, #1
    cmp	r0, r4
    bne	.L_skip
    ldr	r0, [r2, #0]
    b	.L_return
    .ltorg
.L_skip:
    add	r2, #20
    add	r1, #20
    add	r3, #1
    cmp	r3, #99
    bls	.L_loop
    movs	r0, #1
    neg	r0, r0
.L_return:
    pop	{r4}
    pop	{r1}
    bx	r1
    ldr	r2, =deck_pool_table
    lsl	r1, r0, #2
    add	r1, r1, r0
    lsl	r1, r1, #2
    add	r1, r1, r2
    ldr	r1, [r1, #0]
    cmp	r0, #99
    bhi	.L_skip_2
    cmp	r1, #0
    beq	.L_skip_2
    movs	r0, #1
    b	.L_return_2
    .ltorg
.L_skip_2:
    movs	r0, #0
.L_return_2:
    bx	lr
