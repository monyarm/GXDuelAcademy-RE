.file "_F_080CE7A0.S"
.thumb
    push	{r4, r5, lr}
    add	r5, r0, #0
    add	r4, r1, #0
    cmp	r4, #8
    bne	.L_skip
    movs	r4, #9
    b	.L_skip_2
.L_skip:
    cmp	r4, #12
    bne	.L_skip_2
    movs	r4, #1
    add	r5, #1
.L_skip_2:
    add	r0, r5, #0
    add	r1, r4, #0
    movs	r2, #1
    bl	F_080DC914
    add	r0, r5, #0
    add	r1, r4, #0
    movs	r2, #1
    bl	F_080DC880
    add	r0, r5, #0
    add	r1, r4, #0
    movs	r2, #4
    movs	r3, #5
    bl	F_080CE754
    pop	{r4, r5}
    pop	{r1}
    bx	r1
