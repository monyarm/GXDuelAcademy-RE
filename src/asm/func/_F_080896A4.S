.file "_F_080896A4.S"
.thumb
F_080896A4:
    push	{r4, r5, r6, r7, lr}
    add	r7, r2, #0
    lsl	r0, r0, #16
    lsr	r0, r0, #16
    add	r4, r0, #0
    lsl	r1, r1, #16
    lsr	r6, r1, #16
    lsl	r3, r3, #16
    lsr	r5, r3, #16
    cmp	r4, #0
    bne	.L_skip
    ldr	r0, =UnkRam_02028250
    movs	r1, #20
    bl	FastClearMemory
.L_skip:
    add	r0, r4, #0
    add	r1, r6, #0
    add	r2, r7, #0
    add	r3, r5, #0
    bl	InitEffectDialogue
    pop	{r4, r5, r6, r7}
    pop	{r1}
    bx	r1
    .ltorg
    push	{r4, r5, lr}
    movs	r5, #0
    ldr	r1, =UnkRam_0203B520
    movs	r0, #2
    ldrb	r1, [r1, #0]
    and	r0, r1
    cmp	r0, #0
    beq	.L_skip_2
    bl	F_080B5AA0
    movs	r0, #0
    b	.L_return
    .ltorg
.L_skip_2:
    ldr	r4, =UnkRam_02028250
    movs	r0, #1
    ldrb	r1, [r4, #0]
    and	r0, r1
    cmp	r0, #0
    beq	.L_skip_3
    bl	F_080BACC0
    cmp	r0, #0
    beq	.L_skip_4
    movs	r0, #2
    neg	r0, r0
    ldrb	r1, [r4, #0]
    and	r0, r1
    strb	r0, [r4, #0]
    b	.L_skip_4
    .ltorg
.L_skip_3:
    bl	F_080BB228
    bl	F_08087E6C
    lsl	r0, r0, #16
    lsr	r5, r0, #16
.L_skip_4:
    bl	F_080B3884
    bl	F_080B002C
    bl	F_080B9598
    bl	F_080861A8
    add	r0, r5, #0
.L_return:
    pop	{r4, r5}
    pop	{r1}
    bx	r1
