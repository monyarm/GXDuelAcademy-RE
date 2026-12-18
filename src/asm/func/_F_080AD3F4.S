.file "_F_080AD3F4.S"
.thumb
F_080AD3F4:
    push	{r4, r5, r6, r7, lr}
    mov	r7, r9
    mov	r6, r8
    push	{r6, r7}
    add	r5, r0, #0
    lsl	r1, r1, #16
    lsr	r1, r1, #16
    mov	r9, r1
    lsl	r2, r2, #16
    lsr	r6, r2, #16
    lsl	r3, r3, #16
    lsr	r3, r3, #16
    mov	r8, r3
    movs	r7, #1
    ldr	r0, =0x0000270F
    cmp	r9, r0
    bls	.L_skip
    sub	r0, r6, #1
    cmp	r0, #0
    ble	.L_skip_2
    movs	r0, #0
    sub	r4, r6, #1
.L_loop:
    strh	r0, [r5, #0]
    add	r5, #2
    sub	r4, #1
    cmp	r4, #0
    bne	.L_loop
.L_skip_2:
    ldr	r1, =0x000090A4
    add	r0, r1, #0
    strh	r0, [r5, #0]
    b	.L_return
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip:
    cmp	r6, #1
    ble	.L_skip_3
    sub	r4, r6, #1
.L_loop_2:
    lsl	r0, r7, #2
    add	r0, r0, r7
    lsl	r0, r0, #17
    lsr	r7, r0, #16
    sub	r4, #1
    cmp	r4, #0
    bne	.L_loop_2
.L_skip_3:
    movs	r4, #0
    cmp	r4, r6
    bge	.L_return
.L_loop_3:
    mov	r0, r9
    add	r1, r7, #0
    bl	F_080F2574
    lsl	r0, r0, #16
    lsr	r0, r0, #16
    movs	r1, #10
    bl	FastModulo
    lsl	r0, r0, #16
    lsr	r1, r0, #16
    cmp	r1, #0
    beq	.L_skip_4
    movs	r2, #1
    mov	r8, r2
    b	.L_skip_5
.L_skip_4:
    sub	r0, r6, #1
    cmp	r4, r0
    beq	.L_skip_5
    mov	r0, r8
    cmp	r0, #0
    beq	.L_skip_6
.L_skip_5:
    add	r0, r1, #0
    add	r0, #154
    ldr	r2, =0xFFFF9000
    add	r1, r2, #0
    orr	r0, r1
    b	.L_skip_7
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_6:
    mov	r0, r8
.L_skip_7:
    strh	r0, [r5, #0]
    add	r5, #2
    add	r0, r7, #0
    movs	r1, #10
    bl	F_080F2574
    lsl	r0, r0, #16
    lsr	r7, r0, #16
    add	r4, #1
    cmp	r4, r6
    blt	.L_loop_3
.L_return:
    pop	{r3, r4}
    mov	r8, r3
    mov	r9, r4
    pop	{r4, r5, r6, r7}
    pop	{r0}
    bx	r0
