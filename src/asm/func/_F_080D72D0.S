.file "_F_080D72D0.S"
.thumb
F_080D72D0:
    push	{r4, r5, r6, r7, lr}
    mov	r7, sl
    mov	r6, r9
    mov	r5, r8
    push	{r5, r6, r7}
    add	r5, r0, #0
    ldr	r0, [sp, #32]
    ldr	r4, [sp, #36]
    lsl	r1, r1, #16
    lsr	r6, r1, #16
    lsl	r2, r2, #16
    lsr	r2, r2, #16
    mov	sl, r2
    lsl	r3, r3, #16
    lsr	r7, r3, #16
    lsl	r0, r0, #16
    lsr	r0, r0, #16
    mov	r9, r0
    lsl	r4, r4, #16
    lsr	r4, r4, #16
    mov	r8, r4
    movs	r4, #0
    cmp	r4, r7
    bge	.L_return
.L_loop:
    add	r0, r5, #0
    movs	r1, #10
    bl	FastModulo
    lsl	r0, r0, #16
    lsr	r0, r0, #16
    sub	r1, r6, #7
    lsl	r1, r1, #16
    lsr	r6, r1, #16
    mov	r2, sl
    lsl	r1, r2, #16
    orr	r1, r6
    mov	r3, r8
    lsl	r2, r3, #12
    add	r0, #16
    orr	r2, r0
    lsl	r2, r2, #16
    lsr	r2, r2, #16
    add	r0, r1, #0
    movs	r1, #0
    bl	F_080E2DF4
    add	r0, r5, #0
    movs	r1, #10
    bl	F_080F2574
    add	r5, r0, #0
    cmp	r5, #0
    bne	.L_skip
    mov	r0, r9
    cmp	r0, #0
    beq	.L_return
.L_skip:
    add	r4, #1
    cmp	r4, r7
    blt	.L_loop
.L_return:
    pop	{r3, r4, r5}
    mov	r8, r3
    mov	r9, r4
    mov	sl, r5
    pop	{r4, r5, r6, r7}
    pop	{r0}
    bx	r0
