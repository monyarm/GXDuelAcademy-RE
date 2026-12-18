.file "_F_080C7214.S"
.thumb
F_080C7214:
    push	{r4, r5, r6, lr}
    add	r6, r0, #0
    lsl	r1, r1, #16
    lsr	r5, r1, #16
    lsl	r2, r2, #16
    lsr	r2, r2, #16
    lsl	r3, r3, #16
    cmp	r3, #0
    beq	.L_skip
    cmp	r2, #0
    beq	.L_return
    add	r4, r2, #0
.L_loop:
    add	r0, r5, #0
    movs	r1, #10
    bl	FastModulo
    add	r0, #170
    movs	r2, #192
    lsl	r2, r2, #6
    add	r1, r2, #0
    orr	r0, r1
    strh	r0, [r6, #0]
    add	r0, r5, #0
    movs	r1, #10
    bl	F_080F2574
    lsl	r0, r0, #16
    lsr	r5, r0, #16
    sub	r6, #2
    sub	r4, #1
    cmp	r4, #0
    bne	.L_loop
    b	.L_return
.L_skip:
    cmp	r2, #0
    beq	.L_skip_2
    movs	r1, #0
    add	r0, r6, #0
    add	r4, r2, #0
.L_loop_2:
    strh	r1, [r0, #0]
    sub	r0, #2
    sub	r4, #1
    cmp	r4, #0
    bne	.L_loop_2
.L_skip_2:
    add	r0, r5, #0
    movs	r1, #10
    bl	FastModulo
    add	r0, #170
    movs	r2, #192
    lsl	r2, r2, #6
    add	r1, r2, #0
    orr	r0, r1
    strh	r0, [r6, #0]
    sub	r6, #2
    add	r0, r5, #0
    movs	r1, #10
    bl	F_080F2574
    lsl	r0, r0, #16
    lsr	r5, r0, #16
    cmp	r5, #0
    bne	.L_skip_2
.L_return:
    pop	{r4, r5, r6}
    pop	{r0}
    bx	r0
    .hword 0x0000   @ pad to 4-byte boundary
