.file "_F_080E0D54.S"
.thumb
F_080E0D54:
    push	{r4, r5, r6, r7, lr}
    mov	r7, r8
    push	{r7}
    add	r3, r0, #0
    movs	r4, #0
    ldr	r6, =TextState
    ldrh	r1, [r6, #8]
    lsl	r0, r1, #22
    lsr	r0, r0, #24
    ldr	r1, [r6, #8]
    lsl	r1, r1, #14
    lsr	r1, r1, #24
    mul	r0, r1
    cmp	r4, r0
    bge	.L_return
    ldr	r7, [r6, #0]
    mov	ip, r7
    movs	r0, #255
    lsl	r0, r0, #8
    mov	r8, r0
.L_loop_2:
    lsl	r0, r4, #6
    mov	r1, ip
    add	r2, r1, r0
    add	r5, r4, #1
    movs	r4, #31
.L_loop:
    ldrb	r0, [r2, #0]
    cmp	r0, #0
    beq	.L_skip
    mov	r0, r8
    ldrh	r7, [r3, #0]
    and	r0, r7
    strh	r0, [r3, #0]
    ldrb	r1, [r2, #0]
    orr	r0, r1
    strh	r0, [r3, #0]
.L_skip:
    add	r2, #1
    ldrb	r0, [r2, #0]
    cmp	r0, #0
    beq	.L_skip_2
    ldrb	r1, [r3, #0]
    strh	r1, [r3, #0]
    ldrb	r7, [r2, #0]
    lsl	r0, r7, #8
    orr	r1, r0
    strh	r1, [r3, #0]
.L_skip_2:
    add	r3, #2
    add	r2, #1
    sub	r4, #1
    cmp	r4, #0
    bge	.L_loop
    add	r4, r5, #0
    ldrh	r1, [r6, #8]
    lsl	r0, r1, #22
    lsr	r0, r0, #24
    ldr	r1, [r6, #8]
    lsl	r1, r1, #14
    lsr	r1, r1, #24
    mul	r0, r1
    cmp	r4, r0
    blt	.L_loop_2
.L_return:
    pop	{r3}
    mov	r8, r3
    pop	{r4, r5, r6, r7}
    pop	{r0}
    bx	r0
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
