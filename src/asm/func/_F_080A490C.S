.file "_F_080A490C.S"
.thumb
F_080A490C:
    push	{r4, r5, r6, r7, lr}
    mov	r7, r8
    push	{r7}
    sub	sp, #8
    ldr	r0, =SysState
    movs	r1, #238
    lsl	r1, r1, #1
    add	r0, r0, r1
    ldr	r0, [r0, #0]
    mov	r8, r0
    ldr	r2, =0x00050005
    movs	r0, #128
    lsl	r0, r0, #6
    str	r0, [sp, #0]
    movs	r0, #0
    movs	r1, #0
    movs	r3, #0
    bl	F_080A8194
    add	r2, r0, #0
    movs	r1, #0
    b	.L_skip
    .ltorg
.L_loop_2:
    movs	r5, #0
    add	r7, r1, #1
    cmp	r5, r2
    bcs	.L_skip_2
    lsl	r4, r1, #4
    ldr	r6, =0x00000484
    add	r6, r8
.L_loop:
    add	r0, r6, r4
    ldr	r0, [r0, #0]
    str	r2, [sp, #4]
    bl	F_080A8164
    add	r4, #4
    add	r5, #1
    ldr	r2, [sp, #4]
    cmp	r5, r2
    bcc	.L_loop
.L_skip_2:
    add	r1, r7, #0
.L_skip:
    movs	r0, #152
    lsl	r0, r0, #2
    add	r0, r8
    ldrh	r0, [r0, #0]
    cmp	r1, r0
    bcc	.L_loop_2
    add	sp, #8
    pop	{r3}
    mov	r8, r3
    pop	{r4, r5, r6, r7}
    pop	{r0}
    bx	r0
    .ltorg
