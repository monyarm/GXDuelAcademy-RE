.file "_F_080ACDBC.S"
.thumb
F_080ACDBC:
    push	{r4, r5, r6, lr}
    lsl	r0, r0, #16
    lsr	r5, r0, #16
    cmp	r5, #7
    bls	.L_skip
    movs	r0, #1
    b	.L_return
.L_skip:
    ldr	r0, =CardListScreen
    ldr	r1, =CardListScreen_unk_1902_0
    add	r6, r0, r1
    ldrb	r4, [r6, #0]
    cmp	r4, #0
    beq	.L_skip_2
    cmp	r4, #1
    beq	.L_skip_3
    b	.L_skip_4
    .ltorg
.L_skip_2:
    ldr	r2, =CardListScreen_unk_1822_0
    add	r3, r0, r2
    ldrb	r2, [r3, #0]
    lsl	r0, r2, #26
    lsr	r0, r0, #28
    cmp	r0, r5
    beq	.L_skip_4
    ldr	r1, =UnkRam_0203B520
    movs	r0, #1
    ldrb	r4, [r1, #0]
    orr	r0, r4
    strb	r0, [r1, #0]
    movs	r0, #15
    add	r1, r5, #0
    and	r1, r0
    lsl	r1, r1, #2
    movs	r0, #61
    neg	r0, r0
    and	r0, r2
    orr	r0, r1
    strb	r0, [r3, #0]
    movs	r0, #0
    bl	F_080AC14C
    ldrb	r0, [r6, #0]
    add	r0, #1
    strb	r0, [r6, #0]
    movs	r0, #0
    bl	F_080E6D88
    b	.L_skip_4
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_3:
    bl	F_080AC288
    ldr	r0, =CardListData
    ldr	r1, =2 * CARD_LIST_HALF_SIZE
    add	r0, r0, r1
    ldrb	r0, [r0, #0]
    and	r4, r0
    cmp	r4, #0
    beq	.L_skip_5
    movs	r0, #1
    add	r1, r5, #0
    bl	F_080BB140
    b	.L_skip_6
    .ltorg
.L_skip_5:
    movs	r0, #1
    add	r1, r5, #0
    bl	F_080AB268
.L_skip_6:
    bl	F_080ABE58
    ldr	r1, =CardListScreen
    ldr	r2, =CardListScreen_unk_1808_0
    add	r1, r1, r2
    movs	r0, #32
    ldrb	r1, [r1, #0]
    and	r0, r1
    cmp	r0, #0
    beq	.L_skip_7
    bl	F_080AE8F4
    b	.L_skip_8
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_7:
    bl	F_080B31B4
.L_skip_8:
    ldr	r1, =UnkRam_0203B520
    movs	r0, #2
    neg	r0, r0
    ldrb	r4, [r1, #0]
    and	r0, r4
    strb	r0, [r1, #0]
    ldr	r0, =CardListScreen
    ldr	r1, =CardListScreen_unk_1902_0
    add	r0, r0, r1
    movs	r1, #0
    strb	r1, [r0, #0]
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
