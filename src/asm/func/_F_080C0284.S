.file "_F_080C0284.S"
.thumb
F_080C0284:
    push	{r4, r5, r6, lr}
    ldr	r6, =CardListData
    ldr	r5, =UnkRam_02019DA8
    ldrh	r1, [r5, #4]
    lsl	r0, r1, #20
    lsr	r4, r0, #24
    cmp	r4, #2
    beq	.L_skip
    cmp	r4, #2
    bgt	.L_skip_2
    cmp	r4, #0
    beq	.L_skip_3
    b	.L_return
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_2:
    cmp	r4, #3
    beq	.L_skip_4
    b	.L_return
.L_skip_3:
    ldr	r1, =CardListScreen
    ldr	r2, =CardListScreen_unk_18DE
    add	r0, r1, r2
    ldrh	r0, [r0, #0]
    cmp	r0, #1
    bls	.L_skip_5
    b	.L_return
.L_skip_5:
    sub	r2, #198
    add	r0, r1, r2
    movs	r1, #2
    neg	r1, r1
    ldrb	r2, [r0, #0]
    and	r1, r2
    strb	r1, [r0, #0]
    bl	F_080C0A30
    cmp	r0, #0
    bne	.L_skip_6
    b	.L_return
.L_skip_6:
    ldr	r3, =REG_IME
    strh	r4, [r3, #0]
    ldr	r2, =REG_IE
    ldrh	r1, [r2, #0]
    ldr	r0, =0x0000FFFD
    and	r0, r1
    strh	r0, [r2, #0]
    movs	r0, #1
    strh	r0, [r3, #0]
    ldr	r1, =CardListHalf_unk_70C0_0
    add	r0, r6, r1
    ldrh	r0, [r0, #0]
    lsl	r1, r0, #20
    lsr	r1, r1, #20
    movs	r0, #0
    bl	GetCardListCard
    lsl	r0, r0, #16
    lsr	r0, r0, #16
    ldr	r2, =UnkRam_0203B0C0
    ldr	r3, =ScreenWork
    movs	r1, #0
    bl	OpenCardDetailScreen
    movs	r0, #0
    bl	F_080B8B58
    movs	r0, #1
    ldrb	r2, [r5, #0]
    orr	r0, r2
    strb	r0, [r5, #0]
    ldr	r0, =0xFFFFF00F
    ldrh	r1, [r5, #4]
    and	r0, r1
    movs	r1, #32
    b	.L_skip_7
    .ltorg
.L_skip:
    bl	RunCardDetailScreen
    lsl	r0, r0, #16
    cmp	r0, #0
    beq	.L_return
    ldr	r2, =CardListScreen
    ldr	r0, =CardListScreen_unk_18D8_0
    add	r1, r2, r0
    movs	r0, #1
    ldrb	r1, [r1, #0]
    and	r0, r1
    cmp	r0, #0
    beq	.L_skip_8
    ldr	r1, =CardListScreen_unk_18DA
    add	r0, r2, r1
    ldrb	r1, [r0, #0]
    movs	r0, #1
    bl	F_080AF4E8
.L_skip_8:
    bl	F_080C1A1C
    movs	r0, #0
    bl	F_080B8B58
    ldr	r0, =0xFFFFF00F
    ldrh	r2, [r5, #4]
    and	r0, r2
    movs	r1, #48
.L_skip_7:
    orr	r0, r1
    strh	r0, [r5, #4]
    b	.L_return
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_4:
    bl	F_080C0974
    cmp	r0, #0
    beq	.L_skip_9
    movs	r0, #5
    bl	F_080B8B58
    ldr	r0, =0xFFFFF00F
    ldrh	r1, [r5, #4]
    and	r0, r1
    strh	r0, [r5, #4]
    movs	r0, #2
    neg	r0, r0
    ldrb	r2, [r5, #0]
    and	r0, r2
    strb	r0, [r5, #0]
    movs	r0, #15
    ldrb	r1, [r5, #3]
    and	r0, r1
    strb	r0, [r5, #3]
    movs	r0, #16
    neg	r0, r0
    ldrb	r2, [r5, #4]
    and	r0, r2
    strb	r0, [r5, #4]
    b	.L_return
    .ltorg
.L_skip_9:
    bl	DrawTrunkSprites
.L_return:
    pop	{r4, r5, r6}
    pop	{r0}
    bx	r0
    .hword 0x0000   @ pad to 4-byte boundary
