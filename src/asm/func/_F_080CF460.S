.file "_F_080CF460.S"
.thumb
F_080CF460:
    push	{r4, r5, r6, r7, lr}
    mov	r7, r9
    mov	r6, r8
    push	{r6, r7}
    sub	sp, #4
    add	r5, r0, #0
    movs	r2, #0
    movs	r6, #0
    ldr	r0, =WeekDay
    mov	r9, r0
.L_loop_2:
    movs	r4, #0
    add	r1, r6, #1
    mov	r8, r1
    lsl	r0, r6, #24
    lsr	r7, r0, #24
.L_loop:
    mov	r1, r9
    ldr	r0, [r1, #0]
    add	r0, r0, r6
    add	r1, r4, #0
    str	r2, [sp, #0]
    bl	FindSaveDay
    ldr	r2, [sp, #0]
    cmp	r0, #0
    bne	.L_skip
    lsl	r0, r4, #24
    lsr	r0, r0, #16
    orr	r0, r7
    strh	r0, [r5, #0]
    add	r5, #2
    add	r2, #1
.L_skip:
    add	r4, #1
    cmp	r4, #2
    bls	.L_loop
    mov	r6, r8
    cmp	r6, #4
    bls	.L_loop_2
    add	r0, r2, #0
    add	sp, #4
    pop	{r3, r4}
    mov	r8, r3
    mov	r9, r4
    pop	{r4, r5, r6, r7}
    pop	{r1}
    bx	r1
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
