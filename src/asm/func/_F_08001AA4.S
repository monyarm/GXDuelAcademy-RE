.file "_F_08001AA4.S"
.thumb
F_08001AA4:
    push	{r4, r5, r6, r7, lr}
    add	r5, r0, #0
    add	r4, r1, #0
    lsl	r2, r2, #16
    lsr	r7, r2, #16
    lsl	r6, r3, #16
    lsr	r2, r6, #16
    add	r0, r4, #0
    add	r1, r5, #0
    bl	F_080E1CBC
    cmp	r7, #0
    beq	.L_return
    movs	r1, #0
    lsr	r2, r6, #17
    cmp	r1, r2
    bcs	.L_return
    movs	r0, #255
    lsl	r0, r0, #8
    mov	ip, r0
    lsl	r3, r7, #8
.L_loop:
    ldrb	r0, [r5, #0]
    add	r5, #1
    cmp	r0, #0
    beq	.L_skip
    ldrh	r6, [r4, #0]
    add	r0, r6, r7
    b	.L_skip_2
.L_skip:
    mov	r0, ip
    ldrh	r6, [r4, #0]
    and	r0, r6
.L_skip_2:
    strh	r0, [r4, #0]
    ldrb	r0, [r5, #0]
    add	r5, #1
    cmp	r0, #0
    beq	.L_skip_3
    ldrh	r6, [r4, #0]
    add	r0, r6, r3
    b	.L_skip_4
.L_skip_3:
    ldrb	r0, [r4, #0]
.L_skip_4:
    strh	r0, [r4, #0]
    add	r4, #2
    add	r1, #1
    cmp	r1, r2
    bcc	.L_loop
.L_return:
    pop	{r4, r5, r6, r7}
    pop	{r0}
    bx	r0
