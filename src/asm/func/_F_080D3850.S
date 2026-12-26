.file "_F_080D3850.S"
.thumb
F_080D3850:
    push	{r4, r5, r6, r7, lr}
    ldr	r7, =CardListData
    ldr	r5, =PackOpening
    ldr	r0, =0x000017AC
    add	r6, r5, r0
    ldrb	r4, [r6, #0]
    cmp	r4, #2
    beq	.L_skip
    cmp	r4, #2
    bgt	.L_skip_2
    cmp	r4, #0
    beq	.L_skip_3
    .hword 0xE0A0   @ b.n	0x80d39ac
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_2:
    cmp	r4, #3
    beq	.L_skip_5
    .hword 0xE096   @ b.n	0x80d39ac
.L_skip_3:
    ldr	r1, =CardListScreen
    ldr	r2, =CardListScreen_card_motion
    add	r0, r1, r2
    ldrh	r0, [r0, #0]
    cmp	r0, #1
    bls	.L_skip_6
    .hword 0xE08F   @ b.n	0x80d39ac
.L_skip_6:
    sub	r2, #198
    add	r0, r1, r2
    movs	r1, #2
    neg	r1, r1
    ldrb	r2, [r0, #0]
    and	r1, r2
    strb	r1, [r0, #0]
    bl	F_080D1958
    cmp	r0, #0
    bne	.L_skip_7
    .hword 0xE083   @ b.n	0x80d39ac
.L_skip_7:
    ldr	r3, =REG_IME
    strh	r4, [r3, #0]
    ldr	r2, =REG_IE
    ldrh	r1, [r2, #0]
    ldr	r0, =0x0000FFFD
    and	r0, r1
    strh	r0, [r2, #0]
    movs	r0, #1
    strh	r0, [r3, #0]
    ldr	r1, =CardListHalf_chosen
    add	r0, r7, r1
    ldrh	r0, [r0, #0]
    lsl	r1, r0, #20
    lsr	r1, r1, #20
    movs	r0, #0
    bl	GetCardListCard
    lsl	r0, r0, #16
    lsr	r0, r0, #16
    ldr	r2, =ScreenTextCanvas
    ldr	r3, =PasswordTextCanvas
    movs	r1, #0
    bl	OpenCardDetailScreen
    movs	r0, #0
    bl	SetCardMotion
    ldr	r2, =0x000017A5
    add	r1, r5, r2
    movs	r0, #1
    ldrb	r2, [r1, #0]
    orr	r0, r2
    strb	r0, [r1, #0]
    movs	r0, #2
    strb	r0, [r6, #0]
    .hword 0xE05F   @ b.n	0x80d39ac
    .ltorg
.L_skip:
    bl	RunCardDetailScreen
    lsl	r0, r0, #16
    cmp	r0, #0
    .hword 0xD048   @ beq.n	0x80d39ac
    ldr	r2, =CardListScreen
    ldr	r0, =CardListScreen_name_scrolls
    add	r1, r2, r0
    movs	r0, #1
    ldrb	r1, [r1, #0]
    and	r0, r1
    cmp	r0, #0
    beq	.L_skip_8
    ldr	r1, =CardListScreen_name_width
    add	r0, r2, r1
    ldrb	r1, [r0, #0]
    movs	r0, #1
    bl	SetListRowHBlank
.L_skip_8:
    bl	F_080D55B8
    movs	r0, #0
    bl	SetCardMotion
    movs	r0, #3
    strb	r0, [r6, #0]
    .hword 0xE032   @ b.n	0x80d39ac
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_5:
    bl	FadeInOpenedPack
    cmp	r0, #0
    beq	.L_skip_9
    bl	DarkenOtherRows
    ldr	r1, =CardListScreen
    ldr	r2, =CardListScreen_rows_blended
    add	r1, r1, r2
    movs	r0, #1
    ldrb	r2, [r1, #0]
    orr	r0, r2
    strb	r0, [r1, #0]
    movs	r0, #5
    bl	SetCardMotion
    movs	r0, #0
    strb	r0, [r6, #0]
    ldr	r0, =0x000017A5
    add	r1, r5, r0
    movs	r0, #2
    neg	r0, r0
    ldrb	r2, [r1, #0]
    and	r0, r2
    strb	r0, [r1, #0]
    ldr	r0, =0x000017A4
    add	r2, r5, r0
    ldr	r0, [r2, #0]
    ldr	r1, =0xFFFE01FF
    and	r0, r1
    str	r0, [r2, #0]
    .hword 0xE00B   @ b.n	0x80d39ac
    .ltorg
.L_skip_9:
    .hword 0xF001
    .hword 0xFD56, 0xBCF0   @ ldc2l	12, cr11, [r6, #-960]	@ 0xfffffc40
    pop	{r0}
    bx	r0
    .hword 0x0000   @ pad to 4-byte boundary
