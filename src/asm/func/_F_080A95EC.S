.file "_F_080A95EC.S"
.thumb
F_080A95EC:
    push	{r4, r5, lr}
    add	r5, r0, #0
    ldrh	r4, [r5, #0]
    ldr	r0, =table_17EDD44
    ldrh	r1, [r0, #0]
    cmp	r4, r1
    bcc	.L_skip
    sub	r0, r4, r1
    b	.L_skip_2
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip:
    ldrh	r1, [r0, #2]
    cmp	r4, r1
    bcc	.L_skip_3
    ldrh	r0, [r0, #2]
    sub	r0, r4, r0
.L_skip_2:
    cmp	r0, #15
    bgt	.L_skip_3
    movs	r1, #3
    bl	F_080F24A4
    cmp	r0, #0
    bne	.L_skip_3
    add	r0, r4, #2
    strh	r0, [r5, #0]
    movs	r0, #1
    b	.L_return
.L_skip_3:
    movs	r0, #0
.L_return:
    pop	{r4, r5}
    pop	{r1}
    bx	r1
