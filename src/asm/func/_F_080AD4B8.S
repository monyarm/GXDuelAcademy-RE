.file "_F_080AD4B8.S"
.thumb
F_080AD4B8:
    push	{r4, r5, r6, r7, lr}
    mov	r7, r8
    push	{r7}
    lsl	r0, r0, #16
    lsr	r5, r0, #16
    lsl	r1, r1, #16
    lsr	r1, r1, #16
    lsl	r2, r2, #16
    lsr	r4, r2, #16
    movs	r6, #0
    cmp	r4, #99
    bls	.L_skip
    movs	r6, #1
    add	r0, r5, #2
    lsl	r0, r0, #16
    lsr	r5, r0, #16
    add	r0, r1, #1
    lsl	r0, r0, #16
    lsr	r1, r0, #16
.L_skip:
    lsl	r1, r1, #16
    mov	r8, r1
    lsl	r7, r6, #5
.L_loop:
    add	r0, r4, #0
    movs	r1, #10
    bl	FastModulo
    add	r2, r0, #0
    lsl	r2, r2, #16
    lsr	r2, r2, #16
    ldr	r1, =0x0000FFFB
    add	r0, r5, r1
    add	r0, r6, r0
    lsl	r0, r0, #16
    lsr	r5, r0, #16
    add	r0, r5, #0
    mov	r3, r8
    orr	r0, r3
    add	r2, r2, r7
    movs	r1, #179
    lsl	r1, r1, #2
    add	r2, r2, r1
    movs	r3, #224
    lsl	r3, r3, #6
    add	r1, r3, #0
    orr	r2, r1
    lsl	r2, r2, #16
    lsr	r2, r2, #16
    movs	r1, #0
    bl	F_080E2DF4
    add	r0, r4, #0
    movs	r1, #10
    bl	F_080F2574
    lsl	r0, r0, #16
    lsr	r4, r0, #16
    cmp	r4, #0
    bne	.L_loop
    pop	{r3}
    mov	r8, r3
    pop	{r4, r5, r6, r7}
    pop	{r0}
    bx	r0
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
