.file "_F_080C4898.S"
.thumb
F_080C4898:
    push	{r4, r5, r6, r7, lr}
    mov	r7, r9
    mov	r6, r8
    push	{r6, r7}
    add	r4, r0, #0
    add	r6, r3, #0
    ldr	r0, [sp, #28]
    ldr	r3, [sp, #32]
    lsl	r4, r4, #16
    lsr	r4, r4, #16
    lsl	r1, r1, #16
    lsr	r7, r1, #16
    lsl	r2, r2, #16
    lsr	r5, r2, #16
    lsl	r0, r0, #16
    lsr	r0, r0, #16
    mov	r8, r0
    lsl	r3, r3, #16
    lsr	r3, r3, #16
    mov	r9, r3
    add	r0, r6, #0
    bl	GetTextWidth
    lsl	r0, r0, #16
    cmp	r4, #0
    beq	.L_skip
    lsr	r4, r0, #17
    sub	r4, r7, r4
    mov	r0, r8
    lsl	r2, r0, #24
    lsr	r2, r2, #24
    movs	r1, #128
    lsl	r1, r1, #6
    add	r0, r1, #0
    orr	r2, r0
    add	r0, r4, #0
    add	r1, r5, #0
    add	r3, r6, #0
    bl	F_080E03B8
    add	r0, r4, #0
    add	r1, r5, #0
    mov	r2, r9
    add	r3, r6, #0
    bl	F_080E03B8
    b	.L_return
.L_skip:
    lsr	r0, r0, #17
    sub	r0, r7, r0
    add	r1, r5, #0
    mov	r2, r8
    add	r3, r6, #0
    bl	F_080E03B8
.L_return:
    pop	{r3, r4}
    mov	r8, r3
    mov	r9, r4
    pop	{r4, r5, r6, r7}
    pop	{r0}
    bx	r0
    bx	lr
    .hword 0x0000   @ pad to 4-byte boundary
