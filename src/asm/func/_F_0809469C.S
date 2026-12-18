.file "_F_0809469C.S"
.thumb
F_0809469C:
    push	{r4, r5, r6, r7, lr}
    add	r5, r0, #0
    add	r4, r1, #0
    ldr	r0, [sp, #20]
    lsl	r2, r2, #16
    lsr	r2, r2, #16
    lsl	r3, r3, #16
    lsr	r3, r3, #16
    lsl	r0, r0, #16
    lsr	r1, r0, #16
    movs	r0, #0
    mul	r2, r3
    cmp	r0, r2
    bge	.L_return
    mov	ip, r2
    lsl	r2, r1, #4
.L_loop_2:
    add	r6, r5, #0
    add	r6, #64
    add	r7, r0, #1
    add	r3, r5, #0
    movs	r5, #31
.L_loop:
    ldrb	r0, [r4, #0]
    cmp	r0, #0
    beq	.L_skip
    add	r0, r0, r2
    lsl	r0, r0, #24
    lsr	r0, r0, #24
    b	.L_skip_2
.L_skip:
    movs	r0, #0
.L_skip_2:
    add	r1, r0, #0
    ldrb	r0, [r4, #1]
    cmp	r0, #0
    beq	.L_skip_3
    add	r0, r0, r2
    lsl	r0, r0, #24
    lsr	r0, r0, #24
    b	.L_skip_4
.L_skip_3:
    movs	r0, #0
.L_skip_4:
    lsl	r0, r0, #8
    orr	r0, r1
    strh	r0, [r3, #0]
    add	r4, #2
    add	r3, #2
    sub	r5, #1
    cmp	r5, #0
    bge	.L_loop
    add	r5, r6, #0
    add	r0, r7, #0
    cmp	r0, ip
    blt	.L_loop_2
.L_return:
    pop	{r4, r5, r6, r7}
    pop	{r0}
    bx	r0
    .hword 0x0000   @ pad to 4-byte boundary
