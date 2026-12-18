.file "_F_080C6950.S"
.thumb
F_080C6950:
    push	{r4, r5, r6, r7, lr}
    mov	r7, r8
    push	{r7}
    lsl	r0, r0, #16
    lsr	r7, r0, #16
    lsl	r1, r1, #16
    lsr	r6, r1, #16
    lsl	r2, r2, #16
    lsr	r2, r2, #16
    mov	r8, r2
    lsl	r3, r3, #16
    cmp	r3, #0
    beq	.L_skip
    add	r0, r7, #0
    movs	r1, #10
    bl	FastModulo
    lsl	r0, r0, #16
    lsr	r2, r0, #16
    add	r0, r6, #0
    sub	r0, #8
    lsl	r0, r0, #16
    lsr	r6, r0, #16
    mov	r0, r8
    lsl	r4, r0, #16
    add	r0, r6, #0
    orr	r0, r4
    movs	r5, #128
    lsl	r5, r5, #8
    ldr	r1, =0x0000030E
    add	r2, r2, r1
    ldr	r3, =0xFFFF8000
    add	r1, r3, #0
    orr	r2, r1
    lsl	r2, r2, #16
    lsr	r2, r2, #16
    add	r1, r5, #0
    bl	F_080E2DF4
    add	r0, r6, #0
    sub	r0, #8
    lsl	r0, r0, #16
    lsr	r6, r0, #16
    orr	r4, r6
    ldr	r2, =0x00008318
    add	r0, r4, #0
    add	r1, r5, #0
    bl	F_080E2DF4
    add	r0, r7, #0
    movs	r1, #10
    bl	F_080F2574
    lsl	r0, r0, #16
    lsr	r7, r0, #16
.L_skip:
    mov	r0, r8
    lsl	r4, r0, #16
.L_loop:
    add	r0, r7, #0
    movs	r1, #10
    bl	FastModulo
    lsl	r0, r0, #16
    lsr	r2, r0, #16
    add	r0, r6, #0
    sub	r0, #8
    lsl	r0, r0, #16
    lsr	r6, r0, #16
    add	r0, r6, #0
    orr	r0, r4
    ldr	r1, =0x0000030E
    add	r2, r2, r1
    ldr	r3, =0xFFFF8000
    add	r1, r3, #0
    orr	r2, r1
    lsl	r2, r2, #16
    lsr	r2, r2, #16
    movs	r1, #128
    lsl	r1, r1, #8
    bl	F_080E2DF4
    add	r0, r7, #0
    movs	r1, #10
    bl	F_080F2574
    lsl	r0, r0, #16
    lsr	r7, r0, #16
    cmp	r7, #0
    bne	.L_loop
    pop	{r3}
    mov	r8, r3
    pop	{r4, r5, r6, r7}
    pop	{r0}
    bx	r0
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
