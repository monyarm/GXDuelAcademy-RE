.file "_F_080B93F4.S"
.thumb
F_080B93F4:
    push	{r4, lr}
    ldr	r4, =SysState
    movs	r0, #254
    lsl	r0, r0, #1
    add	r4, r4, r0
    ldrh	r1, [r4, #0]
    lsr	r0, r1, #4
    bl	F_080AE0F8
    ldrh	r4, [r4, #0]
    lsr	r2, r4, #2
    movs	r0, #1
    movs	r1, #10
    bl	PulsePaletteColor
    ldr	r3, =CardListScreen
    ldr	r2, =CardListScreen_unk_180C_0
    add	r1, r3, r2
    movs	r0, #1
    ldrb	r1, [r1, #0]
    and	r0, r1
    cmp	r0, #0
    bne	.L_skip
    movs	r2, #0
    ldr	r0, =CardListScreen_unk_1818_0
    add	r1, r3, r0
    movs	r0, #62
    ldrb	r1, [r1, #0]
    and	r0, r1
    cmp	r0, #2
    bne	.L_skip_2
    movs	r2, #1
.L_skip_2:
    add	r0, r2, #0
    bl	F_080B86A8
.L_skip:
    bl	F_080B8578
    bl	F_080B8634
    bl	F_080B8548
    bl	F_080B8BA8
    bl	F_080ADC6C
    ldr	r0, =CardListScreen
    ldr	r1, =CardListScreen_unk_1818_0
    add	r0, r0, r1
    ldrb	r0, [r0, #0]
    lsl	r0, r0, #26
    lsr	r0, r0, #27
    cmp	r0, #9
    bhi	.L_case_2
    lsl	r0, r0, #2
    ldr	r1, =.L_jumptable
    add	r0, r0, r1
    ldr	r0, [r0, #0]
    mov	pc, r0
    .ltorg
.L_jumptable:
    .word .L_case
    .word .L_case_2
    .word .L_case
    .word .L_case_2
    .word .L_case
    .word .L_case
    .word .L_case_2
    .word .L_case_2
    .word .L_case_2
    .word .L_case_3
.L_case:
    ldr	r4, =CardListScreen
    ldr	r2, =CardListScreen_related_shown
    add	r0, r4, r2
    ldrb	r1, [r0, #0]
    movs	r0, #64
    and	r0, r1
    cmp	r0, #0
    beq	.L_skip_3
    lsl	r0, r1, #26
    lsr	r0, r0, #28
    bl	F_080AC0F4
    b	.L_case_2
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_3:
    ldr	r3, =CardListData
    ldr	r1, =2 * CARD_LIST_HALF_SIZE
    add	r0, r3, r1
    ldr	r1, [r0, #0]
    lsl	r1, r1, #13
    lsr	r0, r1, #28
    add	r1, r0, #0
    ldr	r2, =CARD_LIST_HALF_SIZE
    mul	r1, r2
    add	r1, r1, r3
    sub	r2, #4
    add	r1, r1, r2
    ldrh	r1, [r1, #0]
    lsl	r1, r1, #20
    lsr	r1, r1, #20
    bl	GetCardListCard
    cmp	r0, #0
    bne	.L_skip_4
    movs	r0, #2
    bl	F_080B3850
    b	.L_case_2
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_4:
    ldr	r3, =CardListScreen_text_box_shown
    add	r1, r4, r3
    movs	r0, #1
    ldrb	r1, [r1, #0]
    and	r0, r1
    cmp	r0, #0
    bne	.L_case_2
    b	.L_skip_5
    .ltorg
.L_case_3:
    movs	r0, #2
    bl	F_080B3850
.L_case_2:
    movs	r0, #0
    cmp	r0, #0
    beq	.L_return
.L_skip_5:
    ldr	r2, =CardListScreen
    ldr	r0, =CardListData
    ldr	r1, =2 * CARD_LIST_HALF_SIZE
    add	r0, r0, r1
    ldr	r0, [r0, #0]
    lsl	r1, r0, #13
    lsr	r0, r1, #28
    lsl	r0, r0, #2
    add	r0, r0, r2
    ldr	r3, =0x00001804
    add	r0, r0, r3
    ldrb	r0, [r0, #0]
    lsl	r0, r0, #26
    lsr	r0, r0, #31
    cmp	r0, #0
    beq	.L_skip_6
    cmp	r0, #1
    beq	.L_skip_7
    b	.L_return
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_6:
    lsr	r0, r1, #28
    lsl	r0, r0, #2
    add	r0, r0, r2
    ldr	r1, =0x00001806
    add	r0, r0, r1
    ldrh	r0, [r0, #0]
    lsl	r0, r0, #22
    lsr	r0, r0, #24
    bl	F_080B3850
    b	.L_return
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_7:
    lsr	r0, r1, #28
    lsl	r0, r0, #2
    add	r0, r0, r2
    ldr	r2, =0x00001806
    add	r0, r0, r2
    ldrh	r0, [r0, #0]
    lsl	r0, r0, #22
    lsr	r0, r0, #24
    bl	F_080AEB80
.L_return:
    pop	{r4}
    pop	{r0}
    bx	r0
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
