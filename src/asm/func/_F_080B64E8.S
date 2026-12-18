.file "_F_080B64E8.S"
.thumb
F_080B64E8:
    push	{r4, r5, r6, r7, lr}
    mov	r7, r8
    push	{r7}
    add	r5, r0, #0
    lsl	r1, r1, #16
    lsr	r1, r1, #16
    mov	r8, r1
    lsl	r2, r2, #24
    lsr	r7, r2, #24
    movs	r4, #0
    ldr	r1, =TextState
    ldrh	r2, [r1, #8]
    lsl	r0, r2, #22
    lsr	r0, r0, #24
    mul	r0, r7
    cmp	r4, r0
    bge	.L_return
    add	r6, r1, #0
.L_loop:
    ldrh	r1, [r6, #8]
    lsl	r0, r1, #22
    lsr	r0, r0, #24
    mov	r2, r8
    mul	r2, r0
    add	r0, r2, #0
    add	r0, r4, r0
    lsl	r0, r0, #6
    ldr	r1, [r6, #0]
    add	r1, r1, r0
    add	r0, r5, #0
    movs	r2, #32
    bl	F_080E1C9C
    add	r5, #32
    add	r4, #1
    ldrh	r1, [r6, #8]
    lsl	r0, r1, #22
    lsr	r0, r0, #24
    mul	r0, r7
    cmp	r4, r0
    blt	.L_loop
.L_return:
    pop	{r3}
    mov	r8, r3
    pop	{r4, r5, r6, r7}
    pop	{r0}
    bx	r0
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
