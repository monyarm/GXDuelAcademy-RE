.file "_F_080BEA00.S"
.thumb
F_080BEA00:
    push	{r4, r5, r6, r7, lr}
    mov	r7, r9
    mov	r6, r8
    push	{r6, r7}
    add	r6, r0, #0
    add	r5, r1, #0
    ldr	r0, [sp, #28]
    lsl	r2, r2, #16
    lsl	r3, r3, #16
    lsr	r3, r3, #16
    mov	r8, r3
    lsl	r0, r0, #16
    lsr	r0, r0, #16
    mov	r9, r0
    movs	r7, #32
    lsr	r4, r2, #16
    cmp	r4, r8
    bgt	.L_return
.L_loop_3:
    cmp	r4, #19
    ble	.L_skip
    movs	r7, #64
.L_skip:
    mov	r0, r9
    sub	r0, #1
    add	r0, r4, r0
    movs	r1, #7
    bl	F_080F24A4
    cmp	r0, #6
    bne	.L_skip_2
    add	r2, r4, #1
    cmp	r7, #0
    beq	.L_skip_3
    movs	r4, #15
    add	r3, r7, #0
.L_loop:
    ldrb	r0, [r5, #0]
    add	r5, #1
    add	r1, r0, #0
    and	r1, r4
    lsr	r0, r0, #4
    cmp	r1, #0
    bne	.L_skip_4
    movs	r1, #2
.L_skip_4:
    cmp	r0, #0
    bne	.L_skip_5
    movs	r0, #2
.L_skip_5:
    and	r1, r4
    and	r0, r4
    lsl	r0, r0, #4
    orr	r1, r0
    strb	r1, [r6, #0]
    add	r6, #1
    sub	r3, #1
    cmp	r3, #0
    bne	.L_loop
    b	.L_skip_3
.L_skip_2:
    cmp	r0, #0
    bne	.L_skip_6
    add	r2, r4, #1
    cmp	r7, #0
    beq	.L_skip_3
    movs	r4, #15
    add	r3, r7, #0
.L_loop_2:
    ldrb	r0, [r5, #0]
    add	r5, #1
    add	r1, r0, #0
    and	r1, r4
    lsr	r0, r0, #4
    cmp	r1, #0
    bne	.L_skip_7
    movs	r1, #1
.L_skip_7:
    cmp	r0, #0
    bne	.L_skip_8
    movs	r0, #1
.L_skip_8:
    and	r1, r4
    and	r0, r4
    lsl	r0, r0, #4
    orr	r1, r0
    strb	r1, [r6, #0]
    add	r6, #1
    sub	r3, #1
    cmp	r3, #0
    bne	.L_loop_2
    b	.L_skip_3
.L_skip_6:
    add	r0, r6, #0
    add	r1, r5, #0
    add	r2, r7, #0
    bl	LoadDataInWordChuncks
    add	r6, r6, r7
    add	r5, r5, r7
    add	r2, r4, #1
.L_skip_3:
    add	r4, r2, #0
    cmp	r4, r8
    ble	.L_loop_3
.L_return:
    pop	{r3, r4}
    mov	r8, r3
    mov	r9, r4
    pop	{r4, r5, r6, r7}
    pop	{r0}
    bx	r0
