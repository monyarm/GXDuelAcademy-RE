.file "_F_080CE754.S"
.thumb
    push	{r4, r5, r6, r7, lr}
    mov	r7, r8
    push	{r7}
    add	r4, r0, #0
    add	r5, r1, #0
    mov	r8, r2
    add	r7, r3, #0
    movs	r2, #1
    bl	F_080DC914
    add	r6, r0, #0
    add	r0, r4, #0
    add	r1, r5, #0
    movs	r2, #1
    bl	F_080DC880
    add	r2, r0, #0
    cmp	r6, r7
    bhi	.L_skip
    sub	r0, r7, r6
    add	r0, r2, r0
    mov	r2, r8
    sub	r2, #1
    lsl	r1, r2, #3
    sub	r1, r1, r2
    add	r0, r0, r1
    b	.L_return
.L_skip:
    sub	r1, r7, r6
    add	r1, r2, r1
    mov	r2, r8
    lsl	r0, r2, #3
    sub	r0, r0, r2
    add	r0, r1, r0
.L_return:
    pop	{r3}
    mov	r8, r3
    pop	{r4, r5, r6, r7}
    pop	{r1}
    bx	r1
