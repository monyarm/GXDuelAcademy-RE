.file "_F_08010D70.S"
.thumb
    push	{r4, r5, r6, r7, lr}
    mov	r7, r9
    mov	r6, r8
    push	{r6, r7}
    mov	r9, r1
    mov	r8, r2
    movs	r7, #0
    ldr	r1, =PlayerDuelData
    movs	r2, #11
    mul	r0, r2
    ldr	r2, =0x00005610
    add	r1, r1, r2
    add	r5, r0, r1
    movs	r6, #4
.L_loop:
    ldrb	r4, [r5, #0]
    cmp	r4, #255
    beq	.L_skip
    cmp	r4, r8
    beq	.L_skip
    add	r0, r4, #0
    movs	r1, #0
    movs	r2, #1
    movs	r3, #14
    bl	F_08010724
    lsl	r0, r0, #16
    cmp	r0, #0
    beq	.L_skip
    add	r0, r4, #0
    mov	r1, r9
    bl	F_0800DDC0
    lsl	r0, r0, #16
    cmp	r0, #0
    beq	.L_skip
    add	r7, #1
.L_skip:
    add	r5, #1
    sub	r6, #1
    cmp	r6, #0
    bge	.L_loop
    add	r0, r7, #0
    pop	{r3, r4}
    mov	r8, r3
    mov	r9, r4
    pop	{r4, r5, r6, r7}
    pop	{r1}
    bx	r1
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
    push	{lr}
    movs	r2, #255
    bl	F_08010D70
    pop	{r1}
    bx	r1
