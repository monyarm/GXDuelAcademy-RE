.file "_F_0808277C.S"
.thumb
F_0808277C:
    push	{r4, r5, r6, lr}
    add	r5, r0, #0
    add	r6, r1, #0
    bl	F_080E5740
    add	r4, r0, #0
    bl	F_080E5740
    lsr	r1, r4, #31
    add	r1, r4, r1
    asr	r1, r1, #1
    lsl	r1, r1, #1
    sub	r4, r4, r1
    lsl	r4, r4, #1
    lsr	r1, r0, #31
    add	r1, r0, r1
    asr	r1, r1, #1
    lsl	r1, r1, #1
    sub	r0, r0, r1
    orr	r4, r0
    cmp	r4, #1
    beq	.L_skip
    cmp	r4, #1
    bgt	.L_skip_2
    cmp	r4, #0
    beq	.L_skip_3
    b	.L_skip_4
.L_skip_2:
    cmp	r4, #2
    beq	.L_skip_5
    cmp	r4, #3
    beq	.L_skip
    b	.L_skip_4
.L_skip_3:
    bl	F_080E5740
    add	r1, r0, #0
    cmp	r1, #0
    bge	.L_skip_6
    add	r0, r1, #3
.L_skip_6:
    asr	r0, r0, #2
    lsl	r0, r0, #2
    sub	r0, r1, r0
    add	r5, r5, r0
    b	.L_skip_7
.L_skip_5:
    bl	F_080E5740
    add	r1, r0, #0
    cmp	r1, #0
    bge	.L_skip_8
    add	r0, r1, #3
.L_skip_8:
    asr	r0, r0, #2
    lsl	r0, r0, #2
    sub	r0, r1, r0
    add	r5, r5, r0
    b	.L_skip_7
.L_skip:
    bl	F_080E5740
    add	r1, r0, #0
    cmp	r1, #0
    bge	.L_skip_9
    add	r0, r1, #3
.L_skip_9:
    asr	r0, r0, #2
    lsl	r0, r0, #2
    sub	r0, r1, r0
    sub	r5, r5, r0
.L_skip_7:
    bl	F_080E5740
    add	r1, r0, #0
    cmp	r1, #0
    bge	.L_skip_10
    add	r0, r1, #3
.L_skip_10:
    asr	r0, r0, #2
    lsl	r0, r0, #2
    sub	r0, r1, r0
    sub	r6, r6, r0
.L_skip_4:
    ldr	r0, =REG_BG2HOFS
    strh	r5, [r0, #0]
    add	r0, #2
    strh	r6, [r0, #0]
    pop	{r4, r5, r6}
    pop	{r0}
    bx	r0
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
