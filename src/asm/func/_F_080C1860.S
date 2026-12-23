.file "_F_080C1860.S"
.thumb
F_080C1860:
    push	{r4, lr}
    movs	r4, #0
    ldr	r0, =SysState
    movs	r1, #254
    lsl	r1, r1, #1
    add	r0, r0, r1
    ldrh	r0, [r0, #0]
    lsr	r2, r0, #2
    movs	r0, #1
    movs	r1, #10
    bl	PulsePaletteColor
    ldr	r1, =UnkRam_02019DA8
    ldrb	r3, [r1, #3]
    lsr	r2, r3, #4
    movs	r0, #15
    ldrb	r1, [r1, #4]
    and	r0, r1
    lsl	r0, r0, #4
    orr	r0, r2
    cmp	r0, #2
    beq	.L_skip
    cmp	r0, #2
    bgt	.L_skip_2
    cmp	r0, #0
    beq	.L_skip
    b	.L_skip_3
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_2:
    cmp	r0, #7
    beq	.L_skip_4
    cmp	r0, #8
    beq	.L_skip_5
    b	.L_skip_3
.L_skip:
    ldr	r1, =UnkRam_02019DA8
    movs	r0, #2
    ldrb	r1, [r1, #0]
    and	r0, r1
    cmp	r0, #0
    bne	.L_skip_3
    movs	r4, #1
    b	.L_skip_3
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_5:
    ldr	r0, =CardListScreen
    ldr	r1, =CardListScreen_unk_18EC
    add	r0, r0, r1
    ldrh	r0, [r0, #0]
    ldr	r2, =CardListData
    ldr	r3, =CardListHalf_unk_70C0_0
    add	r1, r2, r3
    ldr	r1, [r1, #0]
    lsl	r1, r1, #12
    lsr	r1, r1, #24
    lsl	r1, r1, #1
    movs	r3, #150
    lsl	r3, r3, #5
    add	r2, r2, r3
    add	r1, r1, r2
    ldrh	r1, [r1, #0]
    bl	DrawListScrollPointer
    b	.L_skip_3
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_4:
    ldr	r1, =CardListScreen
    ldr	r0, =CardListScreen_unk_18E4_0
    add	r1, r1, r0
    movs	r0, #2
    ldrb	r1, [r1, #0]
    and	r0, r1
    cmp	r0, #0
    beq	.L_skip_3
    bl	F_080B6710
.L_skip_3:
    bl	F_080B8BA8
    bl	F_080ADC6C
    bl	F_080C1734
    bl	F_080C1788
    cmp	r4, #0
    beq	.L_return
    ldr	r1, =CardListScreen
    ldr	r0, =CardListData
    ldr	r2, =2 * CARD_LIST_HALF_SIZE
    add	r0, r0, r2
    ldr	r0, [r0, #0]
    lsl	r0, r0, #13
    lsr	r0, r0, #28
    lsl	r0, r0, #2
    add	r0, r0, r1
    ldr	r3, =0x00001806
    add	r0, r0, r3
    ldrh	r0, [r0, #0]
    lsl	r0, r0, #22
    lsr	r0, r0, #24
    bl	F_080B3788
.L_return:
    pop	{r4}
    pop	{r0}
    bx	r0
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
