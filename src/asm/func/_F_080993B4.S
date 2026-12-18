.file "_F_080993B4.S"
.thumb
F_080993B4:
    push	{r4, r5, r6, r7, lr}
    mov	r7, r9
    mov	r6, r8
    push	{r6, r7}
    ldr	r5, [sp, #28]
    ldr	r4, [sp, #32]
    lsl	r1, r1, #16
    lsr	r6, r1, #16
    lsl	r2, r2, #24
    lsr	r2, r2, #24
    mov	ip, r2
    lsl	r3, r3, #16
    lsr	r2, r3, #16
    lsl	r5, r5, #16
    lsl	r4, r4, #24
    lsr	r4, r4, #24
    lsl	r1, r0, #16
    lsr	r7, r1, #16
    lsr	r0, r0, #16
    mov	r9, r0
    cmp	r5, #0
    beq	.L_skip
    mov	r0, ip
    cmp	r0, #0
    beq	.L_return
    lsl	r2, r2, #12
    mov	r8, r2
    lsl	r0, r4, #10
    mov	r1, r8
    orr	r1, r0
    mov	r8, r1
    add	r5, r7, #0
    mov	r7, ip
.L_loop:
    mov	r0, r9
    lsl	r4, r0, #16
    orr	r4, r5
    add	r0, r6, #0
    movs	r1, #10
    bl	FastModulo
    add	r2, r0, #0
    add	r2, #18
    mov	r1, r8
    orr	r2, r1
    lsl	r2, r2, #16
    lsr	r2, r2, #16
    add	r0, r4, #0
    movs	r1, #0
    bl	F_080E2DF4
    add	r0, r6, #0
    movs	r1, #10
    bl	F_080F2574
    lsl	r0, r0, #16
    lsr	r6, r0, #16
    sub	r5, #5
    sub	r7, #1
    cmp	r7, #0
    bne	.L_loop
    b	.L_return
.L_skip:
    mov	r0, r9
    lsl	r0, r0, #16
    mov	r8, r0
    lsl	r5, r2, #12
    lsl	r0, r4, #10
    orr	r5, r0
.L_loop_2:
    add	r4, r7, #0
    mov	r1, r8
    orr	r4, r1
    add	r0, r6, #0
    movs	r1, #10
    bl	FastModulo
    add	r2, r0, #0
    add	r2, #18
    orr	r2, r5
    lsl	r2, r2, #16
    lsr	r2, r2, #16
    add	r0, r4, #0
    movs	r1, #0
    bl	F_080E2DF4
    sub	r0, r7, #5
    lsl	r0, r0, #16
    lsr	r7, r0, #16
    add	r0, r6, #0
    movs	r1, #10
    bl	F_080F2574
    lsl	r0, r0, #16
    lsr	r6, r0, #16
    cmp	r6, #0
    bne	.L_loop_2
.L_return:
    pop	{r3, r4}
    mov	r8, r3
    mov	r9, r4
    pop	{r4, r5, r6, r7}
    pop	{r0}
    bx	r0
