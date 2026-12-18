.file "_F_080C9D34.S"
.thumb
F_080C9D34:
    push	{r4, r5, r6, r7, lr}
    mov	r7, sl
    mov	r6, r9
    mov	r5, r8
    push	{r5, r6, r7}
    mov	sl, r2
    lsl	r0, r0, #16
    lsr	r0, r0, #16
    mov	r9, r0
    lsl	r1, r1, #16
    lsl	r3, r3, #16
    lsr	r5, r3, #16
    lsl	r0, r1, #8
    lsr	r6, r0, #24
    lsr	r1, r1, #24
    mov	ip, r1
    movs	r4, #0
    cmp	r4, ip
    bge	.L_return
.L_loop_2:
    movs	r3, #0
    add	r7, r4, #1
    cmp	r3, r6
    bge	.L_skip
    movs	r0, #128
    lsl	r0, r0, #5
    mov	r8, r0
.L_loop:
    mov	r1, r9
    add	r0, r4, r1
    mov	r1, sl
    cmp	r0, #31
    ble	.L_skip_2
    add	r1, r8
    sub	r0, #32
.L_skip_2:
    lsl	r0, r0, #5
    orr	r0, r3
    lsl	r0, r0, #16
    lsr	r0, r0, #15
    add	r0, r0, r1
    add	r2, r5, #0
    add	r1, r2, #1
    lsl	r1, r1, #16
    lsr	r5, r1, #16
    strh	r2, [r0, #0]
    add	r3, #1
    cmp	r3, r6
    blt	.L_loop
.L_skip:
    add	r4, r7, #0
    cmp	r4, ip
    blt	.L_loop_2
.L_return:
    pop	{r3, r4, r5}
    mov	r8, r3
    mov	r9, r4
    mov	sl, r5
    pop	{r4, r5, r6, r7}
    pop	{r0}
    bx	r0
