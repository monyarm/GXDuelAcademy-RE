.file "_F_08010FA4.S"
.thumb
F_08010FA4:
    push	{r4, r5, r6, r7, lr}
    mov	r7, r9
    mov	r6, r8
    push	{r6, r7}
    add	r4, r0, #0
    mov	r9, r1
    mov	r8, r2
    lsl	r3, r3, #16
    lsr	r7, r3, #16
    movs	r6, #0
    bl	F_0802D130
    cmp	r0, #0
    bne	.L_skip
    movs	r0, #0
    b	.L_return
.L_skip:
    ldr	r0, =PlayerDuelData
    movs	r1, #11
    mul	r1, r4
    ldr	r2, =TargetSelect - PlayerDuelData
    add	r0, r0, r2
    add	r4, r1, r0
    movs	r5, #4
.L_loop:
    ldrb	r0, [r4, #0]
    cmp	r0, #255
    beq	.L_skip_2
    cmp	r0, r9
    beq	.L_skip_2
    mov	r1, r8
    add	r2, r7, #0
    bl	F_08010814
    lsl	r0, r0, #16
    cmp	r0, #0
    beq	.L_skip_2
    add	r6, #1
.L_skip_2:
    add	r4, #1
    sub	r5, #1
    cmp	r5, #0
    bge	.L_loop
    add	r0, r6, #0
.L_return:
    pop	{r3, r4}
    mov	r8, r3
    mov	r9, r4
    pop	{r4, r5, r6, r7}
    pop	{r1}
    bx	r1
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
