.file "_F_080D39B4.S"
.thumb
F_080D39B4:
    push	{r4, r5, r6, lr}
    ldr	r5, =CardListScreen
    ldr	r0, =CardListScreen_unk_1901
    add	r6, r5, r0
    ldrb	r4, [r6, #0]
    cmp	r4, #1
    beq	.L_skip
    cmp	r4, #1
    bgt	.L_skip_2
    cmp	r4, #0
    beq	.L_skip_3
    b	.L_skip_4
    .ltorg
.L_skip_2:
    cmp	r4, #2
    beq	.L_skip_5
    cmp	r4, #3
    beq	.L_skip_6
    b	.L_skip_4
.L_skip_3:
    ldr	r1, =CardListScreen_unk_1902_0
    add	r5, r5, r1
    ldrb	r0, [r5, #0]
    add	r0, #1
    strb	r0, [r5, #0]
    lsl	r0, r0, #24
    lsr	r0, r0, #24
    cmp	r0, #2
    bhi	.L_skip_7
    movs	r0, #2
    ldrb	r5, [r5, #0]
    sub	r0, r0, r5
    bl	F_080B6854
    b	.L_skip_4
    .ltorg
.L_skip_7:
    movs	r0, #0
    bl	F_080B6854
    strb	r4, [r5, #0]
    b	.L_skip_8
.L_skip:
    ldr	r3, =0x00001902
    add	r2, r5, r3
    ldrb	r0, [r2, #0]
    add	r0, #1
    strb	r0, [r2, #0]
    lsl	r0, r0, #24
    lsr	r0, r0, #24
    cmp	r0, #4
    bhi	.L_skip_9
    movs	r0, #4
    ldrb	r2, [r2, #0]
    sub	r0, r0, r2
    bl	F_080B6828
    b	.L_skip_4
    .ltorg
.L_skip_9:
    ldr	r0, =0x000018E4
    add	r1, r5, r0
    movs	r0, #3
    neg	r0, r0
    ldrb	r3, [r1, #0]
    and	r0, r3
    strb	r0, [r1, #0]
    movs	r0, #0
    strb	r0, [r2, #0]
    b	.L_skip_8
    .ltorg
.L_skip_5:
    ldr	r0, =REG_BLDCNT
    movs	r4, #0
    strh	r4, [r0, #0]
    add	r0, #2
    strh	r4, [r0, #0]
    add	r0, #2
    strh	r4, [r0, #0]
    bl	F_080D47C8
    ldr	r1, =CardListData
    ldr	r2, =CardListHalf_unk_70C0_0
    add	r0, r1, r2
    ldrh	r0, [r0, #0]
    lsl	r0, r0, #20
    lsr	r0, r0, #18
    add	r0, r0, r1
    bl	CardDisplayRenderer
    ldr	r3, =0x00001902
    add	r0, r5, r3
    strb	r4, [r0, #0]
.L_skip_8:
    ldrb	r0, [r6, #0]
    add	r0, #1
    strb	r0, [r6, #0]
    b	.L_skip_4
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_6:
    movs	r0, #5
    bl	F_080B8B58
    ldr	r1, =UnkRam_0203B630
    ldr	r0, =0x000017A4
    add	r1, r1, r0
    ldr	r0, [r1, #0]
    ldr	r2, =0xFFFE01FF
    and	r0, r2
    str	r0, [r1, #0]
    bl	F_080D4984
    ldr	r2, =0x00001818
    add	r1, r5, r2
    movs	r0, #1
    ldrb	r3, [r1, #0]
    orr	r0, r3
    strb	r0, [r1, #0]
    movs	r2, #128
    lsl	r2, r2, #19
    ldrh	r1, [r2, #0]
    ldr	r0, =0x0000DFFF
    and	r0, r1
    strh	r0, [r2, #0]
    ldrh	r0, [r2, #0]
    movs	r3, #128
    lsl	r3, r3, #1
    add	r1, r3, #0
    orr	r0, r1
    strh	r0, [r2, #0]
    ldr	r0, =0x00001902
    add	r1, r5, r0
    movs	r0, #0
    strb	r0, [r1, #0]
    strb	r0, [r6, #0]
    movs	r0, #1
    b	.L_return
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_4:
    movs	r0, #0
.L_return:
    pop	{r4, r5, r6}
    pop	{r1}
    bx	r1
