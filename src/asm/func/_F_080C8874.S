.file "_F_080C8874.S"
.thumb
F_080C8874:
    push	{r4, r5, r6, r7, lr}
    mov	ip, r3
    lsl	r0, r0, #16
    lsr	r7, r0, #16
    lsl	r1, r1, #16
    lsr	r6, r1, #16
    lsl	r2, r2, #16
    lsr	r5, r2, #16
    movs	r3, #0
    cmp	r3, r6
    bge	.L_return
.L_loop_2:
    lsl	r0, r3, #1
    add	r0, r0, r3
    add	r0, r7, r0
    lsl	r0, r0, #19
    lsr	r4, r0, #16
    lsl	r1, r3, #3
    cmp	r5, r1
    bge	.L_skip
    movs	r2, #136
    lsl	r2, r2, #1
    b	.L_skip_2
.L_skip:
    add	r0, r1, #0
    add	r0, #20
    cmp	r5, r0
    ble	.L_skip_3
    movs	r2, #0
    b	.L_skip_2
.L_skip_3:
    sub	r1, r5, r1
    lsl	r0, r1, #1
    add	r0, r0, r1
    lsl	r0, r0, #18
    movs	r1, #136
    lsl	r1, r1, #17
    add	r0, r0, r1
    lsr	r2, r0, #16
.L_skip_2:
    add	r3, #1
    movs	r1, #23
    lsl	r0, r4, #1
    add	r0, ip
    add	r0, #46
.L_loop:
    strh	r2, [r0, #0]
    sub	r0, #2
    sub	r1, #1
    cmp	r1, #0
    bge	.L_loop
    cmp	r3, r6
    blt	.L_loop_2
.L_return:
    pop	{r4, r5, r6, r7}
    pop	{r0}
    bx	r0
    .hword 0x0000   @ pad to 4-byte boundary
