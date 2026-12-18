.file "_F_080CF57C.S"
.thumb
F_080CF57C:
    push	{r4, r5, r6, r7, lr}
    mov	r7, r9
    mov	r6, r8
    push	{r6, r7}
    sub	sp, #16
    mov	r8, r0
    add	r6, r1, #0
    mov	r9, r2
    add	r5, r3, #0
    cmp	r6, #0
    bne	.L_skip
    movs	r0, #0
    b	.L_skip_2
.L_skip:
    movs	r4, #0
    movs	r3, #0
    cmp	r4, r6
    bcs	.L_skip_3
    mov	r2, r8
    mov	r1, sp
.L_loop:
    ldrh	r7, [r2, #0]
    lsr	r0, r7, #8
    cmp	r0, r5
    bne	.L_skip_4
    strh	r3, [r1, #0]
    add	r1, #2
    add	r4, #1
.L_skip_4:
    add	r2, #2
    add	r3, #1
    cmp	r3, r6
    bcc	.L_loop
.L_skip_3:
    cmp	r4, #0
    beq	.L_skip_5
    bl	F_080E5740
    add	r1, r0, #0
    ldr	r0, =0x0000FFFF
    and	r0, r1
    add	r1, r4, #0
    bl	BiosMod
    lsl	r0, r0, #1
    mov	r1, sp
    add	r4, r1, r0
    ldrh	r2, [r4, #0]
    lsl	r0, r2, #1
    add	r0, r8
    ldrb	r0, [r0, #0]
    add	r0, #64
    mov	r7, r9
    strh	r0, [r7, #0]
    movs	r0, #3
    and	r5, r0
    movs	r0, #4
    neg	r0, r0
    ldrb	r1, [r7, #2]
    and	r0, r1
    orr	r0, r5
    strb	r0, [r7, #2]
    mov	r0, r9
    bl	F_080E63BC
    lsl	r0, r0, #16
    lsr	r0, r0, #16
    cmp	r0, #1
    beq	.L_skip_6
.L_skip_5:
    add	r0, r6, #0
    b	.L_skip_2
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_6:
    ldrh	r1, [r4, #0]
    mov	r0, r8
    bl	F_080CF4D8
.L_skip_2:
    add	sp, #16
    pop	{r3, r4}
    mov	r8, r3
    mov	r9, r4
    pop	{r4, r5, r6, r7}
    pop	{r1}
    bx	r1
    .hword 0x0000   @ pad to 4-byte boundary
