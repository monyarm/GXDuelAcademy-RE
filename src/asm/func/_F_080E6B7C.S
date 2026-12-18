.file "_F_080E6B7C.S"
.thumb
F_080E6B7C:
    push	{r4, r5, r6, r7, lr}
    mov	r7, r8
    push	{r7}
    sub	sp, #4
    movs	r2, #1
    ldr	r0, =BaseMemoryAddr
    mov	r8, r0
    b	.L_skip
    .ltorg
.L_loop_2:
    add	r2, #1
    cmp	r2, #4
    bhi	.L_skip_2
.L_skip:
    movs	r6, #0
    movs	r7, #0
    movs	r5, #0
    ldr	r4, =0x00005E44
    add	r4, r8
.L_loop:
    add	r0, r5, #0
    str	r2, [sp, #0]
    bl	F_0807A050
    ldr	r2, [sp, #0]
    cmp	r0, r2
    bne	.L_skip_3
    add	r6, #1
    ldrb	r1, [r4, #0]
    lsl	r0, r1, #30
    cmp	r0, #0
    bge	.L_skip_3
    add	r7, #1
.L_skip_3:
    add	r4, #4
    add	r5, #1
    cmp	r5, #99
    bls	.L_loop
    cmp	r6, #0
    beq	.L_loop_2
    movs	r0, #100
    mul	r0, r7
    add	r1, r6, #0
    str	r2, [sp, #0]
    bl	BiosDiv
    ldr	r2, [sp, #0]
    cmp	r0, #69
    bgt	.L_loop_2
.L_skip_2:
    add	r0, r2, #0
    add	sp, #4
    pop	{r3}
    mov	r8, r3
    pop	{r4, r5, r6, r7}
    pop	{r1}
    bx	r1
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
