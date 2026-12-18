.file "_F_080A8310.S"
.thumb
F_080A8310:
    push	{r4, r5, r6, r7, lr}
    mov	r7, r9
    mov	r6, r8
    push	{r6, r7}
    add	r4, r0, #0
    add	r5, r1, #0
    ldr	r0, [r4, #0]
    movs	r3, #0
    ldrsh	r1, [r0, r3]
    mov	ip, r1
    movs	r7, #2
    ldrsh	r6, [r0, r7]
    mov	r8, r6
    movs	r3, #0
    cmp	r3, r5
    bcs	.L_return
    lsr	r0, r2, #16
    mov	r9, r0
.L_loop:
    ldr	r1, [r4, #0]
    ldrh	r6, [r1, #0]
    mov	r7, ip
    sub	r0, r6, r7
    add	r0, r2, r0
    strh	r0, [r1, #0]
    ldmia	r4!, {r0}
    ldrh	r0, [r0, #2]
    mov	r6, r8
    sub	r0, r0, r6
    add	r0, r9
    strh	r0, [r1, #2]
    add	r3, #1
    cmp	r3, r5
    bcc	.L_loop
.L_return:
    pop	{r3, r4}
    mov	r8, r3
    mov	r9, r4
    pop	{r4, r5, r6, r7}
    pop	{r0}
    bx	r0
    .hword 0x0000   @ pad to 4-byte boundary
