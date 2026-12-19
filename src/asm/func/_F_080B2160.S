.file "_F_080B2160.S"
.thumb
F_080B2160:
    push	{r4, r5, r6, lr}
    lsl	r0, r0, #16
    lsl	r1, r0, #8
    lsr	r3, r1, #24
    lsr	r5, r0, #24
    ldr	r2, =CardListScreen
    ldr	r1, =CardListScreen_unk_181C_0
    add	r0, r2, r1
    ldr	r0, [r0, #0]
    lsr	r0, r3
    movs	r1, #1
    and	r0, r1
    add	r4, r2, #0
    cmp	r0, #0
    beq	.L_skip
    movs	r6, #193
    lsl	r6, r6, #5
    add	r2, r4, r6
    movs	r0, #31
    add	r1, r3, #0
    and	r1, r0
    movs	r0, #32
    neg	r0, r0
    ldrb	r6, [r2, #0]
    and	r0, r6
    orr	r0, r1
    strb	r0, [r2, #0]
    cmp	r3, #0
    bne	.L_skip_2
    cmp	r5, #0
    beq	.L_skip_3
    ldr	r0, =0x00001821
    add	r1, r4, r0
    movs	r0, #128
    ldrb	r2, [r1, #0]
    orr	r0, r2
    b	.L_skip_4
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_3:
    ldr	r6, =0x00001821
    add	r1, r4, r6
    movs	r0, #127
    ldrb	r2, [r1, #0]
    and	r0, r2
.L_skip_4:
    strb	r0, [r1, #0]
.L_skip_2:
    movs	r6, #193
    lsl	r6, r6, #5
    add	r0, r4, r6
    ldrb	r0, [r0, #0]
    lsl	r1, r0, #27
    lsr	r1, r1, #27
    movs	r0, #1
    bl	F_080AE458
    movs	r0, #0
    bl	F_080E6D88
    movs	r0, #1
    b	.L_return
    .ltorg
.L_skip:
    movs	r0, #3
    bl	F_080E6D88
    movs	r0, #0
.L_return:
    pop	{r4, r5, r6}
    pop	{r1}
    bx	r1
    .hword 0x0000   @ pad to 4-byte boundary
