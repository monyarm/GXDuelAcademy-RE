.file "_F_080C95EC.S"
.thumb
    push	{r4, r5, r6, r7, lr}
    add	r7, r1, #0
    lsl	r0, r0, #16
    lsr	r5, r0, #16
    movs	r4, #0
    movs	r6, #192
    lsl	r6, r6, #13
.L_loop:
    movs	r3, #0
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
    lsr	r3, r0, #16
.L_skip:
    cmp	r3, #239
    bhi	.L_skip_2
    lsr	r1, r6, #16
    lsl	r2, r4, #16
    lsr	r2, r2, #16
    add	r0, r3, #0
    bl	F_080C95B4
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
    .hword 0x0000   @ pad to 4-byte boundary
