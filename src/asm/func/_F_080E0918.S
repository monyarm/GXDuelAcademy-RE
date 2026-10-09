.file "_F_080E0918.S"
.thumb
    push	{r4, r5, r6, r7, lr}
    mov	r7, r8
    push	{r7}
    add	r6, r0, #0
    mov	r8, r1
    add	r5, r3, #0
    ldr	r4, [sp, #24]
    lsl	r2, r2, #16
    lsr	r7, r2, #16
    cmp	r4, #0
    beq	.L_return
.L_loop:
    add	r0, r5, #0
    movs	r1, #10
    bl	F_080F24A4
    add	r0, #48
    lsl	r0, r0, #24
    lsr	r0, r0, #24
    add	r1, r6, #0
    mov	r2, r8
    add	r3, r7, #0
    bl	F_080DFB58
    sub	r6, r6, r0
    add	r0, r5, #0
    movs	r1, #10
    bl	F_080F240C
    add	r5, r0, #0
    sub	r4, #1
    cmp	r4, #0
    bne	.L_loop
.L_return:
    pop	{r3}
    mov	r8, r3
    pop	{r4, r5, r6, r7}
    pop	{r0}
    bx	r0
    .hword 0x0000   @ pad to 4-byte boundary
