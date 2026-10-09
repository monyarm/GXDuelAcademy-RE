.file "_F_080A8360.S"
.thumb
    push	{r4, r5, r6, r7, lr}
    mov	r7, r9
    mov	r6, r8
    push	{r6, r7}
    add	r6, r0, #0
    add	r5, r1, #0
    mov	ip, r2
    ldr	r0, [r6, #0]
    ldrh	r0, [r0, #8]
    lsl	r0, r0, #20
    lsr	r7, r0, #20
    movs	r4, #0
    cmp	r4, r5
    bcs	.L_return
    ldr	r0, =0x00000FFF
    mov	r8, r0
    ldr	r0, =0xFFFFF000
    mov	r9, r0
.L_loop:
    ldmia	r6!, {r3}
    ldrh	r2, [r3, #8]
    lsl	r1, r2, #20
    lsr	r1, r1, #20
    add	r1, ip
    sub	r1, r1, r7
    mov	r0, r8
    and	r1, r0
    mov	r0, r9
    and	r0, r2
    orr	r0, r1
    strh	r0, [r3, #8]
    add	r4, #1
    cmp	r4, r5
    bcc	.L_loop
.L_return:
    pop	{r3, r4}
    mov	r8, r3
    mov	r9, r4
    pop	{r4, r5, r6, r7}
    pop	{r0}
    bx	r0
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
