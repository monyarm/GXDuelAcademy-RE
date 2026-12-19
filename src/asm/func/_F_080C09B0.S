.file "_F_080C09B0.S"
.thumb
F_080C09B0:
    push	{r4, r5, lr}
    movs	r5, #0
    ldr	r4, =UnkRam_02019DA8
    movs	r0, #2
    ldrb	r1, [r4, #0]
    and	r0, r1
    cmp	r0, #0
    beq	.L_skip
    bl	F_080C0698
    cmp	r0, #0
    beq	.L_skip_2
    movs	r0, #3
    neg	r0, r0
    ldrb	r2, [r4, #0]
    and	r0, r2
    strb	r0, [r4, #0]
    b	.L_skip_2
    .ltorg
.L_skip:
    bl	F_080C05E0
    lsl	r0, r0, #16
    lsr	r5, r0, #16
    cmp	r5, #0
    beq	.L_skip_2
    ldr	r1, =CardListScreen
    ldr	r0, =CardListScreen_unk_1818_0
    add	r1, r1, r0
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
.L_skip_2:
    ldr	r1, =UnkRam_02019DA8
    movs	r0, #1
    ldrb	r1, [r1, #0]
    and	r0, r1
    cmp	r0, #0
    bne	.L_skip_3
    bl	F_080B3884
    bl	F_080B002C
    bl	F_080C1860
.L_skip_3:
    add	r0, r5, #0
    pop	{r4, r5}
    pop	{r1}
    bx	r1
    .ltorg
