.file "_F_080A4BE0.S"
.thumb
F_080A4BE0:
    push	{r4, r5, r6, r7, lr}
    mov	r7, r8
    push	{r7}
    add	r6, r0, #0
    add	r5, r1, #0
    lsl	r2, r2, #16
    lsr	r2, r2, #16
    movs	r4, #0
    lsr	r7, r3, #1
    cmp	r4, r7
    bcs	.L_return
    movs	r0, #15
    mov	r8, r0
    lsl	r3, r2, #4
    movs	r0, #240
    mov	ip, r0
.L_loop:
    ldrb	r2, [r5, #0]
    mov	r1, r8
    and	r1, r2
    orr	r1, r3
    lsl	r1, r1, #24
    lsr	r1, r1, #24
    mov	r0, ip
    and	r0, r2
    lsr	r0, r0, #4
    orr	r0, r3
    lsl	r0, r0, #24
    lsr	r0, r0, #16
    orr	r1, r0
    strh	r1, [r6, #0]
    add	r5, #1
    add	r6, #2
    add	r4, #1
    cmp	r4, r7
    bcc	.L_loop
.L_return:
    pop	{r3}
    mov	r8, r3
    pop	{r4, r5, r6, r7}
    pop	{r0}
    bx	r0
