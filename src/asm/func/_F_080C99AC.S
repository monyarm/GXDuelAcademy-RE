.file "_F_080C99AC.S"
.thumb
    push	{r4, r5, r6, r7, lr}
    add	r7, r1, #0
    lsl	r0, r0, #16
    lsr	r5, r0, #16
    movs	r4, #0
    movs	r6, #136
    lsl	r6, r6, #14
.L_loop:
    movs	r1, #0
    cmp	r7, r4
    beq	.L_skip
    movs	r0, #5
    sub	r0, r0, r4
    lsl	r0, r0, #3
    cmp	r5, r0
    ble	.L_skip
    sub	r1, r5, r0
    lsl	r0, r1, #1
    add	r0, r0, r1
    lsl	r0, r0, #18
    lsr	r1, r0, #16
.L_skip:
    cmp	r1, #239
    bhi	.L_skip_2
    add	r0, r1, #0
    add	r0, #184
    lsl	r0, r0, #16
    lsr	r0, r0, #16
    lsr	r1, r6, #16
    lsl	r2, r4, #16
    lsr	r2, r2, #16
    bl	F_080C98CC
.L_skip_2:
    movs	r0, #192
    lsl	r0, r0, #13
    add	r6, r6, r0
    add	r4, #1
    cmp	r4, #4
    ble	.L_loop
    pop	{r4, r5, r6, r7}
    pop	{r0}
    bx	r0
