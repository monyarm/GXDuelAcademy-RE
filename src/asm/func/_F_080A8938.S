.file "_F_080A8938.S"
.thumb
F_080A8938:
    push	{r4, r5, r6, r7, lr}
    mov	r7, r8
    push	{r7}
    ldr	r6, =ScreenWork
    ldrb	r1, [r6, #2]
    movs	r0, #240
    and	r0, r1
    cmp	r0, #0
    bne	.L_skip
    movs	r0, #3
    bl	F_080E6D88
    movs	r0, #0
    b	.L_return
    .ltorg
.L_skip:
    cmp	r0, #16
    bne	.L_skip_2
    movs	r0, #0
    strb	r0, [r6, #4]
    movs	r0, #15
    and	r0, r1
    strb	r0, [r6, #2]
    b	.L_skip_3
.L_skip_2:
    lsl	r0, r1, #24
    lsr	r0, r0, #28
    sub	r0, #2
    lsl	r0, r0, #16
    lsr	r5, r0, #16
    add	r7, r6, #4
    add	r0, r5, r7
    mov	r8, r0
    add	r4, r5, #1
    lsl	r0, r4, #16
    lsr	r0, r0, #16
    bl	F_080A8574
    lsl	r0, r0, #16
    lsr	r0, r0, #16
    cmp	r0, #2
    beq	.L_skip_4
    cmp	r0, #2
    bgt	.L_skip_5
    cmp	r0, #1
    beq	.L_skip_6
    b	.L_skip_3
.L_skip_5:
    cmp	r0, #3
    bne	.L_skip_3
    movs	r1, #0
    mov	r2, r8
    strb	r1, [r2, #0]
    add	r0, r4, r7
    strb	r1, [r0, #0]
    lsl	r1, r5, #4
    movs	r0, #15
    ldrb	r3, [r6, #2]
    and	r0, r3
    b	.L_skip_7
.L_skip_6:
    add	r1, r4, r7
    movs	r0, #0
    strb	r0, [r1, #0]
    lsl	r1, r4, #4
    movs	r0, #15
    ldrb	r2, [r6, #2]
    and	r0, r2
.L_skip_7:
    orr	r0, r1
    strb	r0, [r6, #2]
    b	.L_skip_3
.L_skip_4:
    add	r0, r4, r7
    movs	r2, #0
    strb	r2, [r0, #0]
    lsl	r1, r4, #4
    movs	r0, #15
    ldrb	r3, [r6, #2]
    and	r0, r3
    orr	r0, r1
    strb	r0, [r6, #2]
    add	r0, r5, #2
    cmp	r0, #7
    bgt	.L_skip_3
    add	r0, r0, r7
    strb	r2, [r0, #0]
.L_skip_3:
    bl	F_080AA048
    bl	F_080A9CCC
    movs	r0, #2
    bl	F_080E6D88
    movs	r0, #1
.L_return:
    pop	{r3}
    mov	r8, r3
    pop	{r4, r5, r6, r7}
    pop	{r1}
    bx	r1
    .hword 0x0000   @ pad to 4-byte boundary
