.file "_F_080F1C14.S"
.thumb
F_080F1C14:
    push	{r4, r5, lr}
    add	r3, r0, #0
    add	r4, r1, #0
    add	r5, r2, #0
    cmp	r3, #2
    bgt	.L_return
F_080F1C20:
    cmp	r4, #11
    bgt	.L_return
    lsl	r0, r3, #2
    add	r0, r0, r3
    lsl	r0, r0, #2
F_080F1C2A:
    ldr	r1, =UnkRam_03001054
F_080F1C2C:
    add	r2, r0, r1
    ldr	r0, [r2, #0]
    cmp	r0, #0
    beq	.L_skip
    cmp	r4, #0
    bge	.L_skip_2
.L_skip:
    movs	r0, #0
    str	r0, [r2, #4]
    str	r0, [r2, #12]
    b	.L_return
    .ltorg
.L_skip_2:
    movs	r0, #11
    sub	r0, r0, r4
    lsl	r0, r0, #1
    movs	r3, #1
    lsl	r3, r0
    ldr	r0, [r2, #12]
    lsl	r1, r0, #2
    asr	r1, r1, #2
F_080F1C54:
    orr	r1, r3
    cmp	r5, #0
F_080F1C58:
    bne	.L_skip_3
    bic	r1, r3
.L_skip_3:
    cmp	r1, #0
    beq	.L_skip_4
    movs	r0, #128
    lsl	r0, r0, #23
    orr	r1, r0
.L_skip_4:
    str	r1, [r2, #12]
.L_return:
    pop	{r4, r5}
    pop	{r0}
    bx	r0
    .hword 0x0000   @ pad to 4-byte boundary
