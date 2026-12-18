.file "_F_080E2A50.S"
.thumb
F_080E2A50:
    push	{r4, r5, r6, r7, lr}
    mov	r7, sl
    mov	r6, r9
    mov	r5, r8
    push	{r5, r6, r7}
    sub	sp, #8
    mov	r9, r0
    mov	r8, r1
    ldr	r0, [sp, #40]
    mov	sl, r0
    lsl	r2, r2, #16
    lsr	r2, r2, #16
    str	r2, [sp, #0]
    lsl	r3, r3, #16
    lsr	r7, r3, #16
    movs	r2, #0
    ldr	r5, [sp, #0]
    sub	r5, #1
.L_loop_2:
    add	r0, r5, r2
    lsr	r1, r0, #31
    add	r0, r0, r1
    asr	r4, r0, #1
    add	r0, r7, #0
    mul	r0, r4
    mov	r1, r8
    add	r6, r1, r0
    mov	r0, r9
    add	r1, r6, #0
    str	r2, [sp, #4]
    bl	CallFunctionBxR10
    ldr	r2, [sp, #4]
    cmp	r0, #0
    bne	.L_skip
    sub	r5, r4, #1
    add	r0, r5, #0
    mul	r0, r7
    mov	r1, r8
    add	r4, r0, r1
    b	.L_skip_2
.L_loop:
    add	r6, r4, #0
    sub	r4, r4, r7
    sub	r5, #1
.L_skip_2:
    cmp	r6, r8
    bls	.L_skip_3
    mov	r0, r9
    add	r1, r4, #0
    bl	CallFunctionBxR10
    cmp	r0, #0
    beq	.L_loop
.L_skip_3:
    add	r0, r5, #1
    b	.L_skip_4
.L_skip:
    cmp	r0, #0
    bge	.L_skip_5
    sub	r5, r4, #1
    b	.L_skip_6
.L_skip_5:
    add	r2, r4, #1
.L_skip_6:
    cmp	r5, r2
    bge	.L_loop_2
    ldr	r0, [sp, #0]
.L_skip_4:
    add	sp, #8
    pop	{r3, r4, r5}
    mov	r8, r3
    mov	r9, r4
    mov	sl, r5
    pop	{r4, r5, r6, r7}
    pop	{r1}
    bx	r1
    .hword 0x0000   @ pad to 4-byte boundary
