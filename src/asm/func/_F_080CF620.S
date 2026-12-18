.file "_F_080CF620.S"
.thumb
F_080CF620:
    push	{r4, r5, r6, r7, lr}
    mov	r7, r8
    push	{r7}
    mov	r8, r0
    add	r6, r1, #0
    add	r4, r2, #0
    mov	ip, r3
    ldr	r3, [sp, #24]
    cmp	r6, #0
    bne	.L_skip
    movs	r0, #0
    b	.L_return
.L_skip:
    movs	r5, #0
    mov	r1, r8
.L_loop:
    ldrb	r0, [r1, #0]
    ldrh	r7, [r1, #0]
    lsr	r2, r7, #8
    cmp	r0, r4
    bhi	.L_skip_2
    cmp	r0, r4
    bne	.L_skip_3
    cmp	r2, ip
    bhi	.L_skip_2
.L_skip_3:
    add	r1, #2
    add	r5, #1
    cmp	r5, r6
    bcc	.L_loop
.L_skip_2:
    cmp	r5, r6
    bne	.L_skip_4
    add	r0, r5, #0
    b	.L_return
.L_skip_4:
    add	r0, #64
    strh	r0, [r3, #0]
    movs	r0, #3
    and	r2, r0
    movs	r0, #4
    neg	r0, r0
    ldrb	r1, [r3, #2]
    and	r0, r1
    orr	r0, r2
    strb	r0, [r3, #2]
    add	r0, r3, #0
    bl	F_080E63BC
    lsl	r0, r0, #16
    lsr	r0, r0, #16
    cmp	r0, #1
    beq	.L_skip_5
    add	r0, r6, #0
    b	.L_return
.L_skip_5:
    mov	r0, r8
    add	r1, r5, #0
    bl	F_080CF4D8
.L_return:
    pop	{r3}
    mov	r8, r3
    pop	{r4, r5, r6, r7}
    pop	{r1}
    bx	r1
    .hword 0x0000   @ pad to 4-byte boundary
