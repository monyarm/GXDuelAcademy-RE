.file "_F_080E2B98.S"
.thumb
F_080E2B98:
    push	{r4, r5, r6, r7, lr}
    mov	r7, r9
    mov	r6, r8
    push	{r6, r7}
    add	r4, r1, #0
    add	r3, r0, #0
    cmp	r3, r4
    bge	.L_return
    ldr	r6, =SysState + SysState_obj_affine
    movs	r5, #0
    movs	r0, #4
    neg	r0, r0
    mov	r8, r0
    movs	r2, #12
    mov	ip, r2
    movs	r7, #2
    mov	r9, r7
.L_loop:
    lsl	r2, r3, #3
    ldr	r1, [r6, #0]
    add	r0, r1, r2
    stmia	r0!, {r5}
    str	r5, [r0, #0]
    add	r1, r1, r2
    mov	r0, ip
    ldrb	r7, [r1, #5]
    orr	r0, r7
    strb	r0, [r1, #5]
    ldr	r1, [r6, #0]
    add	r1, r1, r2
    mov	r0, r8
    ldrb	r2, [r1, #1]
    and	r0, r2
    mov	r7, r9
    orr	r0, r7
    strb	r0, [r1, #1]
    add	r3, #1
    cmp	r3, r4
    blt	.L_loop
.L_return:
    pop	{r3, r4}
    mov	r8, r3
    mov	r9, r4
    pop	{r4, r5, r6, r7}
    pop	{r0}
    bx	r0
    .ltorg
