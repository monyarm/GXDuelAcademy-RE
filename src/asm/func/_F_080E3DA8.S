.file "_F_080E3DA8.S"
.thumb
F_080E3DA8:
    push	{r4, r5, r6, r7, lr}
    mov	r7, r8
    push	{r7}
    add	r6, r0, #0
    add	r5, r1, #0
    ldr	r0, [sp, #24]
    lsl	r2, r2, #16
    lsl	r3, r3, #16
    lsr	r4, r3, #16
    lsl	r0, r0, #16
    lsr	r0, r0, #16
    lsr	r2, r2, #11
    mov	r8, r2
    cmp	r4, #0
    beq	.L_return
    lsl	r7, r0, #5
.L_loop:
    add	r0, r6, #0
    add	r1, r5, #0
    mov	r2, r8
    bl	LoadDataInWordChuncks
    movs	r0, #128
    lsl	r0, r0, #3
    add	r6, r6, r0
    add	r5, r5, r7
    sub	r0, r4, #1
    lsl	r0, r0, #16
    lsr	r4, r0, #16
    cmp	r4, #0
    bne	.L_loop
.L_return:
    pop	{r3}
    mov	r8, r3
    pop	{r4, r5, r6, r7}
    pop	{r0}
    bx	r0
    .hword 0x0000   @ pad to 4-byte boundary
