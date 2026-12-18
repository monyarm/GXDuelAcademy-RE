.file "_F_080C873C.S"
.thumb
F_080C873C:
    push	{r4, r5, r6, r7, lr}
    add	r7, r2, #0
    lsl	r0, r0, #16
    lsr	r6, r0, #16
    lsl	r1, r1, #16
    lsr	r4, r1, #16
    movs	r2, #0
.L_loop_2:
    lsl	r0, r2, #1
    add	r0, r0, r2
    add	r0, #3
    lsl	r0, r0, #19
    lsr	r5, r0, #16
    cmp	r6, r2
    beq	.L_skip
    lsl	r1, r2, #3
    cmp	r4, r1
    bge	.L_skip_2
    movs	r3, #136
    lsl	r3, r3, #1
    b	.L_skip_3
.L_skip_2:
    add	r0, r1, #0
    add	r0, #20
    cmp	r4, r0
    ble	.L_skip_4
.L_skip:
    movs	r3, #0
    b	.L_skip_3
.L_skip_4:
    sub	r1, r4, r1
    lsl	r0, r1, #1
    add	r0, r0, r1
    lsl	r0, r0, #18
    movs	r1, #136
    lsl	r1, r1, #17
    add	r0, r0, r1
    lsr	r3, r0, #16
.L_skip_3:
    add	r2, #1
    movs	r1, #23
    lsl	r0, r5, #1
    add	r0, r0, r7
    add	r0, #46
.L_loop:
    strh	r3, [r0, #0]
    sub	r0, #2
    sub	r1, #1
    cmp	r1, #0
    bge	.L_loop
    cmp	r2, #4
    ble	.L_loop_2
    pop	{r4, r5, r6, r7}
    pop	{r0}
    bx	r0
    .hword 0x0000   @ pad to 4-byte boundary
