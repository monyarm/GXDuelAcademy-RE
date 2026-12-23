.file "_F_08087780.S"
.thumb
F_08087780:
    push	{r4, lr}
    ldr	r1, =UnkRam_0203B520
    movs	r0, #2
    ldrb	r1, [r1, #0]
    and	r0, r1
    cmp	r0, #0
    beq	.L_skip
    bl	F_080B5AA0
    movs	r0, #0
    b	.L_return
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip:
    ldr	r0, =CardListScreen
    ldr	r1, =CardListScreen_unk_18EE_0
    add	r4, r0, r1
    movs	r0, #1
    ldrb	r2, [r4, #0]
    and	r0, r2
    cmp	r0, #0
    beq	.L_skip_2
    movs	r0, #0
    bl	RunTextBox
    lsl	r0, r0, #16
    cmp	r0, #0
    beq	.L_skip_2
    movs	r0, #2
    neg	r0, r0
    ldrb	r1, [r4, #0]
    and	r0, r1
    strb	r0, [r4, #0]
    bl	LoadDuelUiGraphics080ad728
    bl	F_08086550
.L_skip_2:
    bl	F_08087454
    bl	F_08087E6C
    lsl	r0, r0, #16
    lsr	r4, r0, #16
    cmp	r4, #0
    beq	.L_skip_3
    ldr	r1, =CardListScreen
    ldr	r2, =CardListScreen_unk_1818_0
    add	r1, r1, r2
    movs	r0, #2
    neg	r0, r0
    ldrb	r2, [r1, #0]
    and	r0, r2
    strb	r0, [r1, #0]
    movs	r2, #128
    lsl	r2, r2, #19
    ldrh	r1, [r2, #0]
    ldr	r0, =0x0000FEFF
    and	r0, r1
    strh	r0, [r2, #0]
.L_skip_3:
    bl	F_080B3884
    bl	F_080B002C
    bl	F_080863F4
    ldr	r2, =CardListParams
    ldrb	r1, [r2, #0]
    movs	r0, #1
    and	r0, r1
    cmp	r0, #0
    beq	.L_skip_4
    movs	r0, #2
    neg	r0, r0
    and	r0, r1
    strb	r0, [r2, #0]
    bl	F_080861A8
.L_skip_4:
    add	r0, r4, #0
.L_return:
    pop	{r4}
    pop	{r1}
    bx	r1
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
