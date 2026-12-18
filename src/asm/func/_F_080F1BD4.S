.file "_F_080F1BD4.S"
.thumb
F_080F1BD4:
    push	{r4, lr}
    add	r4, r0, #0
    add	r3, r1, #0
    lsl	r0, r4, #2
    add	r0, r0, r4
    lsl	r0, r0, #2
    ldr	r1, =UnkRam_03001054
    add	r1, r0, r1
F_080F1BE4:
    ldr	r0, [r1, #0]
    cmp	r0, #0
    bne	F_080F1BF4
    strb	r0, [r1, #11]
    strb	r0, [r1, #16]
    b	.L_return
    .ltorg
F_080F1BF4:
    ldrb	r0, [r1, #16]
    cmp	r0, r3
    beq	.L_skip
    strb	r3, [r1, #16]
.L_skip:
    cmp	r2, #0
    beq	.L_return
    ldrb	r2, [r1, #16]
    strb	r2, [r1, #11]
    cmp	r4, #2
    bne	.L_return
    add	r0, r1, #0
    sub	r0, #20
    strb	r2, [r0, #11]
.L_return:
    pop	{r4}
    pop	{r0}
    bx	r0
