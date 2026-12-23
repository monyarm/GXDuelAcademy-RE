.file "_F_080D5458.S"
.thumb
F_080D5458:
    push	{r4, r5, lr}
    movs	r4, #0
    movs	r5, #0
    ldr	r0, =SysState
    movs	r1, #254
    lsl	r1, r1, #1
    add	r0, r0, r1
    ldrh	r0, [r0, #0]
    lsr	r2, r0, #2
    movs	r0, #1
    movs	r1, #10
    bl	PulsePaletteColor
    bl	F_080D4788
    ldr	r0, =PackOpening
    ldr	r2, =0x000017A4
    add	r0, r0, r2
    ldr	r0, [r0, #0]
    lsl	r0, r0, #15
    lsr	r0, r0, #24
    cmp	r0, #9
    bhi	.L_case_4
    lsl	r0, r0, #2
    ldr	r1, =.L_jumptable
    add	r0, r0, r1
    ldr	r0, [r0, #0]
    mov	pc, r0
    .ltorg
.L_jumptable:
    .word .L_case
    .word .L_case_2
    .word .L_case_3
    .word .L_case_4
    .word .L_case_4
    .word .L_case_4
    .word .L_case_4
    .word .L_case_5
    .word .L_case_6
    .word .L_case
.L_case_2:
    bl	F_080B8AA4
    b	.L_case_4
.L_case:
    ldr	r0, =PackOpening
    ldr	r3, =0x000017A4
    add	r0, r0, r3
    movs	r4, #1
    ldrb	r0, [r0, #0]
    bic	r4, r0
.L_case_3:
    movs	r5, #1
    b	.L_case_4
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_case_6:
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
    b	.L_case_4
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_case_5:
    ldr	r1, =CardListScreen
    ldr	r0, =CardListScreen_unk_18E4_0
    add	r1, r1, r0
    movs	r0, #2
    ldrb	r1, [r1, #0]
    and	r0, r1
    cmp	r0, #0
    beq	.L_case_4
    bl	F_080B6710
.L_case_4:
    movs	r2, #0
    ldr	r0, =PackOpening
    ldr	r1, =0x000017A4
    add	r0, r0, r1
    ldr	r0, [r0, #0]
    movs	r1, #255
    lsl	r1, r1, #9
    and	r0, r1
    movs	r1, #128
    lsl	r1, r1, #2
    cmp	r0, r1
    bne	.L_skip
    movs	r2, #1
.L_skip:
    add	r0, r2, #0
    bl	F_080B86A8
    bl	F_080B8578
    bl	F_080B8548
    bl	F_080D51D8
    bl	F_080B8BA8
    bl	F_080ADC6C
    cmp	r5, #0
    beq	.L_skip_2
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
    bl	F_080D5180
.L_skip_2:
    cmp	r4, #0
    beq	.L_return
    bl	F_080D53B8
.L_return:
    pop	{r4, r5}
    pop	{r0}
    bx	r0
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
