.file "_F_080EB4F8.S"
.thumb
F_080EB4F8:
    push	{r4, r5, r6, r7, lr}
    mov	r7, r9
    mov	r6, r8
    push	{r6, r7}
    add	r6, r0, #0
    add	r7, r1, #0
    mov	r8, r2
    mov	r9, r3
    ldr	r0, =SysState
    movs	r1, #226
    lsl	r1, r1, #1
    add	r0, r0, r1
    ldr	r5, [r0, #0]
    cmp	r5, #0
    beq	.L_return
    ldrh	r0, [r5, #0]
    add	r4, r0, #1
    b	.L_skip
    .ltorg
.L_loop:
    add	r0, r4, #0
    movs	r1, #8
    bl	BiosMod
    lsl	r0, r0, #4
    add	r0, #4
    add	r1, r5, r0
    ldr	r0, [r1, #8]
    cmp	r0, #0
    bne	.L_skip_2
    str	r6, [r1, #0]
    str	r7, [r1, #4]
    mov	r0, r8
    str	r0, [r1, #8]
    mov	r0, r9
    str	r0, [r1, #12]
    movs	r0, #1
    b	.L_return
.L_skip_2:
    add	r4, #1
    ldrh	r0, [r5, #0]
.L_skip:
    add	r0, #8
    cmp	r4, r0
    blt	.L_loop
    movs	r0, #0
.L_return:
    pop	{r3, r4}
    mov	r8, r3
    mov	r9, r4
    pop	{r4, r5, r6, r7}
    pop	{r1}
    bx	r1
