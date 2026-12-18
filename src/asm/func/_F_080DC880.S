.file "_F_080DC880.S"
.thumb
F_080DC880:
    push	{r4, r5, r6, r7, lr}
    mov	r7, r8
    push	{r7}
    add	r5, r0, #0
    add	r7, r1, #0
    mov	r8, r2
    add	r4, r5, #0
    cmp	r5, #0
    bge	.L_skip
    add	r4, r5, #3
.L_skip:
    asr	r4, r4, #2
    add	r0, r5, #0
    movs	r1, #100
    bl	F_080F240C
    sub	r4, r4, r0
    movs	r1, #200
    lsl	r1, r1, #1
    add	r0, r5, #0
    bl	F_080F240C
    add	r6, r4, r0
    cmp	r7, #2
    bgt	.L_skip_2
    add	r7, #12
    lsl	r0, r5, #16
    lsr	r0, r0, #16
    bl	CheckLeapYear
    lsl	r0, r0, #16
    cmp	r0, #0
    beq	.L_skip_3
    sub	r6, #1
.L_skip_3:
    sub	r5, #1
.L_skip_2:
    ldr	r0, =0x0000016D
    add	r4, r5, #0
    mul	r4, r0
    add	r4, r4, r6
    lsl	r0, r7, #3
    sub	r0, r0, r7
    lsl	r0, r0, #2
    add	r4, r4, r0
    movs	r0, #13
    mul	r0, r7
    add	r0, #8
    movs	r1, #5
    bl	F_080F240C
    add	r4, r4, r0
    add	r4, r8
    ldr	r0, =0xFFFFFECC
    add	r4, r4, r0
    add	r0, r4, #0
    pop	{r3}
    mov	r8, r3
    pop	{r4, r5, r6, r7}
    pop	{r1}
    bx	r1
    .ltorg
