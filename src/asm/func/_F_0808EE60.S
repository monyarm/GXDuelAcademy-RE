.file "_F_0808EE60.S"
.thumb
F_0808EE60:
    push	{r4, r5, r6, r7, lr}
    mov	r7, r9
    mov	r6, r8
    push	{r6, r7}
    add	r5, r1, #0
    lsl	r2, r2, #16
    lsr	r2, r2, #16
    mov	r8, r2
    ldr	r1, =DuelFieldState
    ldrh	r1, [r1, #14]
    lsl	r1, r1, #3
    add	r6, r1, #0
    add	r6, #104
    movs	r1, #0
    cmp	r0, #0
    bne	.L_skip
    movs	r1, #120
.L_skip:
    neg	r0, r5
    orr	r0, r5
    lsr	r0, r0, #31
    mov	r9, r0
    lsl	r7, r1, #16
.L_loop:
    add	r4, r6, #0
    orr	r4, r7
    add	r0, r5, #0
    movs	r1, #10
    bl	FastModulo
    lsl	r0, r0, #1
    movs	r2, #224
    lsl	r2, r2, #1
    add	r1, r0, r2
    mov	r0, r8
    cmp	r0, #0
    beq	.L_skip_2
    movs	r0, #160
    lsl	r0, r0, #7
    b	.L_skip_3
    .ltorg
.L_skip_2:
    movs	r0, #192
    lsl	r0, r0, #7
.L_skip_3:
    orr	r1, r0
    lsl	r0, r1, #16
    lsr	r2, r0, #16
    add	r0, r4, #0
    movs	r1, #64
    bl	F_080E2DF4
    sub	r6, #12
    add	r0, r5, #0
    movs	r1, #10
    bl	F_080F2574
    add	r5, r0, #0
    cmp	r5, #0
    bne	.L_loop
    mov	r2, r9
    cmp	r2, #0
    beq	.L_return
    add	r1, r6, #0
    orr	r1, r7
    mov	r0, r8
    cmp	r0, #0
    beq	.L_skip_4
    ldr	r2, =0x000051D4
    b	.L_skip_5
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_4:
    movs	r2, #235
    lsl	r2, r2, #1
    movs	r0, #192
    lsl	r0, r0, #7
    orr	r2, r0
.L_skip_5:
    add	r0, r1, #0
    movs	r1, #64
    bl	F_080E2DF4
.L_return:
    pop	{r3, r4}
    mov	r8, r3
    mov	r9, r4
    pop	{r4, r5, r6, r7}
    pop	{r0}
    bx	r0
    .hword 0x0000   @ pad to 4-byte boundary
