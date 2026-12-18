.file "_F_080CF514.S"
.thumb
F_080CF514:
    push	{r4, r5, r6, r7, lr}
    add	r7, r0, #0
    add	r5, r1, #0
    add	r4, r2, #0
    cmp	r5, #0
    bne	.L_skip
    movs	r0, #0
    b	.L_return
.L_skip:
    bl	F_080E5740
    add	r1, r0, #0
    ldr	r0, =0x0000FFFF
    and	r0, r1
    add	r1, r5, #0
    bl	BiosMod
    add	r6, r0, #0
    lsl	r0, r6, #1
    add	r0, r0, r7
    ldrh	r2, [r0, #0]
    lsr	r1, r2, #8
    ldrb	r0, [r0, #0]
    add	r0, #64
    strh	r0, [r4, #0]
    movs	r0, #3
    and	r1, r0
    movs	r0, #4
    neg	r0, r0
    ldrb	r2, [r4, #2]
    and	r0, r2
    orr	r0, r1
    strb	r0, [r4, #2]
    add	r0, r4, #0
    bl	F_080E63BC
    lsl	r0, r0, #16
    lsr	r0, r0, #16
    cmp	r0, #1
    beq	.L_skip_2
    add	r0, r5, #0
    b	.L_return
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_2:
    add	r0, r7, #0
    add	r1, r6, #0
    bl	F_080CF4D8
.L_return:
    pop	{r4, r5, r6, r7}
    pop	{r1}
    bx	r1
    .hword 0x0000   @ pad to 4-byte boundary
