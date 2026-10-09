.file "replaceStringInTemplate2.S"
.thumb
ReplaceStringInTemplate2:
    push	{r4, r5, lr}
    add	r5, r0, #0
    add	r4, r1, #0
    add	r1, r2, #0
    b	.L_skip
.L_loop:
    cmp	r0, #37
    bne	.L_skip_2
    ldrb	r0, [r4, #1]
    cmp	r0, #115
    bne	.L_skip_2
    movs	r0, #0
    strb	r0, [r5, #0]
    add	r4, #2
    add	r0, r5, #0
    bl	F_080E1E20
    add	r0, r5, #0
    add	r1, r4, #0
    bl	F_080E1E20
    b	.L_return
.L_skip_2:
    ldrb	r0, [r4, #0]
    strb	r0, [r5, #0]
    add	r4, #1
    add	r5, #1
.L_skip:
    ldrb	r0, [r4, #0]
    cmp	r0, #0
    bne	.L_loop
.L_return:
    pop	{r4, r5}
    pop	{r0}
    bx	r0
    .hword 0x0000   @ pad to 4-byte boundary
