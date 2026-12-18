.file "_F_08003BDC.S"
.thumb
F_08003BDC:
    push	{r4, r5, lr}
    movs	r5, #0
    ldr	r0, =UnkRam_0200A240
    ldrh	r1, [r0, #4]
    add	r4, r0, #0
    cmp	r1, #1
    beq	.L_skip
    cmp	r1, #1
    bgt	.L_skip_2
    cmp	r1, #0
    beq	.L_skip_3
    b	.L_skip_4
    .ltorg
.L_skip_2:
    cmp	r1, #2
    beq	.L_skip_5
    cmp	r1, #3
    beq	.L_skip_6
    b	.L_skip_4
.L_skip_3:
    movs	r0, #128
    lsl	r0, r0, #19
    ldrh	r0, [r0, #0]
    strh	r0, [r4, #8]
    bl	F_08003AD8
    b	.L_skip_7
.L_skip:
    movs	r0, #4
    ldrb	r4, [r4, #0]
    and	r0, r4
    cmp	r0, #0
    beq	.L_skip_8
    bl	CheckDuelPhaseValid
    cmp	r0, #0
    beq	.L_skip_8
    ldr	r0, =PlayerDuelData
    ldr	r0, [r0, #4]
    bl	F_0800250C
.L_skip_8:
    ldr	r4, =UnkRam_0200A240
    ldr	r0, [r4, #0]
    lsl	r0, r0, #15
    lsr	r0, r0, #18
    bl	F_08003004
    ldr	r0, [r4, #28]
    bl	F_080034FC
    bl	F_080034C4
    bl	F_08003988
    b	.L_skip_9
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_5:
    movs	r0, #4
    ldrb	r4, [r4, #0]
    and	r0, r4
    cmp	r0, #0
    beq	.L_skip_10
    bl	CheckDuelPhaseValid
    cmp	r0, #0
    beq	.L_skip_10
    ldr	r4, =PlayerDuelData
    ldr	r0, [r4, #4]
    bl	F_0800250C
    ldr	r0, [r4, #4]
    cmp	r0, #0
    bne	.L_skip_10
    movs	r5, #1
.L_skip_10:
    ldr	r4, =UnkRam_0200A240
    ldr	r0, [r4, #0]
    lsl	r0, r0, #15
    lsr	r0, r0, #18
    bl	F_08003004
    ldr	r0, [r4, #28]
    bl	F_080034FC
    bl	F_080034C4
    bl	F_080039E8
    lsl	r0, r0, #16
    cmp	r0, #0
    bne	.L_skip_7
    cmp	r5, #0
    beq	.L_skip_11
    b	.L_skip_7
    .ltorg
.L_skip_6:
    movs	r0, #4
    ldrb	r4, [r4, #0]
    and	r0, r4
    cmp	r0, #0
    beq	.L_skip_12
    bl	CheckDuelPhaseValid
    cmp	r0, #0
    beq	.L_skip_12
    ldr	r0, =PlayerDuelData
    ldr	r0, [r0, #4]
    bl	F_0800250C
.L_skip_12:
    ldr	r4, =UnkRam_0200A240
    ldr	r0, [r4, #0]
    lsl	r0, r0, #15
    lsr	r0, r0, #18
    bl	F_08003004
    ldr	r0, [r4, #28]
    bl	F_080034FC
    bl	F_080034C4
    bl	F_080039B4
.L_skip_9:
    lsl	r0, r0, #16
    cmp	r0, #0
    beq	.L_skip_11
.L_skip_7:
    ldrh	r0, [r4, #4]
    add	r0, #1
    strh	r0, [r4, #4]
.L_skip_11:
    movs	r0, #0
    b	.L_return
    .ltorg
.L_skip_4:
    movs	r1, #128
    lsl	r1, r1, #19
    ldrh	r0, [r4, #8]
    strh	r0, [r1, #0]
    movs	r0, #1
.L_return:
    pop	{r4, r5}
    pop	{r1}
    bx	r1
