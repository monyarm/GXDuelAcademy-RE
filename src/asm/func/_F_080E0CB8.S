.file "_F_080E0CB8.S"
.thumb
F_080E0CB8:
    push	{r4, r5, r6, r7, lr}
    mov	r7, sl
    mov	r6, r9
    mov	r5, r8
    push	{r5, r6, r7}
    add	r2, r0, #0
    lsl	r1, r1, #16
    lsr	r4, r1, #16
    movs	r3, #0
    ldr	r7, =TextState
    ldrh	r0, [r7, #8]
    lsl	r1, r0, #22
    lsr	r1, r1, #24
    ldr	r0, [r7, #8]
    lsl	r0, r0, #14
    lsr	r0, r0, #24
    mul	r0, r1
    cmp	r3, r0
    bge	.L_return
    ldr	r1, [r7, #0]
    mov	r9, r1
    movs	r0, #255
    lsl	r0, r0, #8
    mov	r8, r0
    movs	r1, #255
    mov	ip, r1
    add	r6, r4, #0
    and	r6, r1
    add	r5, r4, #0
    and	r5, r0
.L_loop_2:
    lsl	r0, r3, #6
    mov	r4, r9
    add	r1, r4, r0
    add	r3, #1
    mov	sl, r3
    movs	r3, #31
.L_loop:
    ldrb	r0, [r1, #0]
    cmp	r0, #0
    beq	.L_skip
    mov	r0, r8
    ldrh	r4, [r2, #0]
    and	r0, r4
    orr	r0, r6
    strh	r0, [r2, #0]
.L_skip:
    add	r1, #1
    ldrb	r0, [r1, #0]
    cmp	r0, #0
    beq	.L_skip_2
    mov	r0, ip
    ldrh	r4, [r2, #0]
    and	r0, r4
    orr	r0, r5
    strh	r0, [r2, #0]
.L_skip_2:
    add	r2, #2
    add	r1, #1
    sub	r3, #1
    cmp	r3, #0
    bge	.L_loop
    mov	r3, sl
    ldrh	r1, [r7, #8]
    lsl	r0, r1, #22
    lsr	r0, r0, #24
    ldr	r1, [r7, #8]
    lsl	r1, r1, #14
    lsr	r1, r1, #24
    mul	r0, r1
    cmp	r3, r0
    blt	.L_loop_2
.L_return:
    pop	{r3, r4, r5}
    mov	r8, r3
    mov	r9, r4
    mov	sl, r5
    pop	{r4, r5, r6, r7}
    pop	{r0}
    bx	r0
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
