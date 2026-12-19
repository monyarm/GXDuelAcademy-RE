.file "_F_080CE708.S"
.thumb
F_080CE708:
    push	{r4, r5, lr}
    sub	sp, #12
    add	r4, r0, #0
    add	r5, r1, #0
    ldr	r0, =BaseMemoryAddr
    ldr	r1, =WeekDay - BaseMemoryAddr
    add	r0, r0, r1
    ldr	r0, [r0, #0]
    add	r2, sp, #4
    add	r3, sp, #8
    mov	r1, sp
    bl	F_080DC970
    ldr	r0, [sp, #4]
    cmp	r0, r4
    bhi	.L_skip
    cmp	r0, r4
    bne	.L_skip_2
    ldr	r0, [sp, #8]
    cmp	r0, r5
    bcc	.L_skip_2
.L_skip:
    ldr	r0, [sp, #0]
    add	r0, #1
    str	r0, [sp, #0]
.L_skip_2:
    ldr	r0, [sp, #0]
    add	r1, r4, #0
    add	r2, r5, #0
    bl	F_080DC880
    add	sp, #12
    pop	{r4, r5}
    pop	{r1}
    bx	r1
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
