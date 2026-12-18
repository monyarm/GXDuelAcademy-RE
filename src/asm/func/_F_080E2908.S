.file "_F_080E2908.S"
.thumb
F_080E2908:
    push	{r4, r5, r6, r7, lr}
    mov	r7, sl
    mov	r6, r9
    mov	r5, r8
    push	{r5, r6, r7}
    sub	sp, #24
    mov	r7, sp
    str	r0, [r7, #0]
    str	r3, [r7, #4]
    lsl	r1, r1, #16
    lsr	r1, r1, #16
    lsl	r2, r2, #16
    lsr	r6, r2, #16
    mov	r2, sp
    add	r0, r2, #0
    str	r0, [r7, #12]
    sub	r1, #1
    mov	sl, r1
    add	r0, r6, #3
    lsr	r0, r0, #2
    str	r0, [r7, #8]
.L_loop_2:
    movs	r2, #0
    movs	r1, #0
    cmp	r2, sl
    bge	.L_skip
    ldr	r3, [r7, #8]
    lsl	r3, r3, #2
    mov	r9, r3
.L_loop:
    add	r0, r6, #0
    mul	r0, r1
    ldr	r3, [r7, #0]
    add	r4, r3, r0
    add	r1, #1
    str	r1, [r7, #16]
    add	r0, r6, #0
    mul	r0, r1
    add	r5, r3, r0
    add	r0, r4, #0
    add	r1, r5, #0
    str	r2, [r7, #20]
    ldr	r3, [r7, #4]
    bl	CallFunctionBxR3
    ldr	r2, [r7, #20]
    cmp	r0, #0
    bge	.L_skip_2
    mov	r8, sp
    mov	r0, sp
    mov	r1, r9
    sub	r0, r0, r1
    mov	sp, r0
    add	r1, r4, #0
    add	r2, r6, #0
    bl	LoadDataInWordChuncks
    add	r0, r4, #0
    add	r1, r5, #0
    add	r2, r6, #0
    bl	LoadDataInWordChuncks
    add	r0, r5, #0
    mov	r1, sp
    add	r2, r6, #0
    bl	LoadDataInWordChuncks
    movs	r2, #1
    mov	sp, r8
.L_skip_2:
    ldr	r1, [r7, #16]
    cmp	r1, sl
    blt	.L_loop
.L_skip:
    cmp	r2, #0
    bne	.L_loop_2
    ldr	r2, [r7, #12]
    mov	sp, r2
    add	sp, #24
    pop	{r3, r4, r5}
    mov	r8, r3
    mov	r9, r4
    mov	sl, r5
    pop	{r4, r5, r6, r7}
    pop	{r0}
    bx	r0
