.file "_F_08001F60.S"
.thumb
F_08001F60:
    push	{r4, r5, r6, r7, lr}
    mov	r7, r9
    mov	r6, r8
    push	{r6, r7}
    ldr	r0, =SysState
    movs	r1, #230
    lsl	r1, r1, #1
    add	r0, r0, r1
    ldr	r5, [r0, #0]
    cmp	r5, #0
    beq	.L_return
    movs	r2, #0
    mov	r9, r2
    movs	r0, #178
    lsl	r0, r0, #1
    add	r7, r5, r0
    movs	r6, #0
    movs	r1, #3
    mov	r8, r1
.L_loop:
    movs	r2, #180
    lsl	r2, r2, #1
    add	r0, r5, r2
    add	r4, r0, r6
    ldr	r1, [r4, #0]
    cmp	r1, #0
    beq	.L_skip
    add	r2, #8
    add	r0, r5, r2
    add	r0, r0, r6
    ldr	r0, [r0, #0]
    ldrh	r2, [r7, #0]
    bl	F_080E1D84
    mov	r0, r9
    str	r0, [r4, #0]
.L_skip:
    movs	r1, #182
    lsl	r1, r1, #1
    add	r0, r5, r1
    add	r4, r0, r6
    ldr	r1, [r4, #0]
    cmp	r1, #0
    beq	.L_skip_2
    movs	r2, #186
    lsl	r2, r2, #1
    add	r0, r5, r2
    add	r0, r0, r6
    ldr	r0, [r0, #0]
    movs	r2, #224
    bl	F_080E1D84
    mov	r0, r9
    str	r0, [r4, #0]
.L_skip_2:
    add	r7, #20
    add	r6, #20
    movs	r1, #1
    neg	r1, r1
    add	r8, r1
    mov	r2, r8
    cmp	r2, #0
    bge	.L_loop
.L_return:
    pop	{r3, r4}
    mov	r8, r3
    mov	r9, r4
    pop	{r4, r5, r6, r7}
    pop	{r0}
    bx	r0
    .ltorg
    lsl	r0, r0, #16
    lsr	r2, r0, #16
    ldr	r0, =SysState
    movs	r1, #230
    lsl	r1, r1, #1
    add	r0, r0, r1
    ldr	r1, [r0, #0]
    cmp	r1, #0
    beq	.L_return_2
    ldrh	r0, [r1, #4]
    cmp	r2, r0
    bcs	.L_return_2
    movs	r0, #172
    mul	r0, r2
    add	r0, #12
    add	r2, r1, r0
    add	r1, r2, #0
    add	r1, #170
    movs	r0, #1
    ldrb	r1, [r1, #0]
    and	r0, r1
    cmp	r0, #0
    beq	.L_return_2
    ldrh	r1, [r2, #8]
    lsl	r0, r1, #16
    ldrh	r2, [r2, #6]
    orr	r0, r2
.L_return_2:
    bx	lr
    .ltorg
