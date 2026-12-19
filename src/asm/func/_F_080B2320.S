.file "_F_080B2320.S"
.thumb
F_080B2320:
    push	{r4, r5, r6, lr}
    ldr	r5, =CardListScreen
    ldr	r0, =CardListScreen_unk_1901
    add	r6, r5, r0
    ldrb	r0, [r6, #0]
    cmp	r0, #0
    beq	.L_skip
    cmp	r0, #1
    beq	.L_skip_2
    b	.L_skip_3
    .ltorg
.L_skip:
    ldr	r1, =UnkRam_0203B520
    movs	r0, #1
    ldrb	r2, [r1, #0]
    orr	r0, r2
    strb	r0, [r1, #0]
    ldr	r0, =CardListScreen_unk_1804_0
    add	r1, r5, r0
    movs	r2, #1
    add	r0, r2, #0
    ldrb	r1, [r1, #0]
    and	r0, r1
    cmp	r0, #0
    bne	.L_skip_3
    ldr	r1, =CardListScreen_unk_1808_0
    add	r0, r5, r1
    add	r4, r2, #0
    ldrb	r0, [r0, #0]
    and	r4, r0
    cmp	r4, #0
    bne	.L_skip_3
    bl	F_080B0AB8
    ldr	r2, =CardListScreen_unk_1902_0
    add	r0, r5, r2
    strb	r4, [r0, #0]
    ldrb	r0, [r6, #0]
    add	r0, #1
    strb	r0, [r6, #0]
    movs	r0, #0
    bl	F_080B0EB4
    b	.L_skip_3
    .ltorg
.L_skip_2:
    ldr	r0, =CardListScreen_unk_1902_0
    add	r3, r5, r0
    ldrb	r0, [r3, #0]
    add	r1, r0, #0
    cmp	r1, #8
    bls	.L_skip_4
    ldr	r1, =CardListScreen_unk_1818_0
    add	r2, r5, r1
    movs	r0, #63
    neg	r0, r0
    ldrb	r1, [r2, #0]
    and	r0, r1
    movs	r1, #4
    orr	r0, r1
    strb	r0, [r2, #0]
    ldr	r1, =UnkRam_0203B520
    movs	r0, #2
    neg	r0, r0
    ldrb	r2, [r1, #0]
    and	r0, r2
    strb	r0, [r1, #0]
    movs	r0, #0
    strb	r0, [r6, #0]
    strb	r0, [r3, #0]
    movs	r0, #1
    b	.L_return
    .ltorg
.L_skip_4:
    add	r0, #1
    strb	r0, [r3, #0]
    add	r0, r1, #0
    bl	F_080B0EB4
.L_skip_3:
    movs	r0, #0
.L_return:
    pop	{r4, r5, r6}
    pop	{r1}
    bx	r1
    .hword 0x0000   @ pad to 4-byte boundary
