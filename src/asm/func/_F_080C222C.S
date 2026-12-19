.file "_F_080C222C.S"
.thumb
F_080C222C:
    push	{r4, r5, r6, r7, lr}
    mov	r7, r8
    push	{r7}
    add	r2, r0, #0
    lsl	r2, r2, #16
    lsr	r2, r2, #16
    lsl	r1, r1, #16
    lsr	r1, r1, #16
    lsl	r0, r2, #3
    add	r0, r0, r2
    lsl	r0, r0, #3
    bl	__divsi3
    lsl	r0, r0, #16
    lsr	r1, r0, #16
    mov	r8, r1
    movs	r4, #0
    lsr	r0, r0, #19
    cmp	r4, r0
    bge	.L_skip
    add	r6, r0, #0
    movs	r5, #24
    movs	r7, #224
    lsl	r7, r7, #15
    add	r4, r6, #0
.L_loop:
    add	r0, r5, #0
    orr	r0, r7
    movs	r1, #0
    ldr	r2, =0x0000931F
    bl	AddOamEntry
    add	r5, #8
    sub	r4, #1
    cmp	r4, #0
    bne	.L_loop
    add	r4, r6, #0
.L_skip:
    movs	r2, #7
    mov	r0, r8
    and	r2, r0
    cmp	r2, #0
    beq	.L_return
    lsl	r0, r4, #3
    add	r0, #24
    movs	r1, #224
    lsl	r1, r1, #15
    orr	r0, r1
    ldr	r1, =0x0000931F
    add	r2, r2, r1
    lsl	r2, r2, #16
    lsr	r2, r2, #16
    movs	r1, #0
    bl	AddOamEntry
.L_return:
    pop	{r3}
    mov	r8, r3
    pop	{r4, r5, r6, r7}
    pop	{r0}
    bx	r0
    .ltorg
    push	{lr}
    bl	F_08001E28
    movs	r0, #0
    movs	r1, #6
    movs	r2, #1
    bl	F_08001438
    pop	{r0}
    bx	r0
