.file "duelUiWithCardDisplay.S"
.thumb
DuelUiWithCardDisplay:
    push	{r4, r5, r6, r7, lr}
    mov	r7, sl
    mov	r6, r9
    mov	r5, r8
    push	{r5, r6, r7}
    movs	r5, #0
    movs	r6, #0
    ldr	r2, =CardListScreen
    ldr	r0, =CardListScreen_card_motion
    add	r1, r2, r0
    movs	r0, #240
    ldrh	r1, [r1, #0]
    and	r0, r1
    mov	r8, r2
    cmp	r0, #0
    bne	.L_skip
    b	.L_return
.L_skip:
    ldr	r3, =CardListScreen_unk_18DA + 0x2
    add	r3, r8
    ldrh	r2, [r3, #0]
    lsl	r0, r2, #20
    lsr	r0, r0, #24
    add	r0, #1
    movs	r1, #255
    and	r0, r1
    lsl	r0, r0, #4
    ldr	r4, =~CardListScreen_unk_18DC_4_MASK
    and	r4, r2
    orr	r4, r0
    strh	r4, [r3, #0]
    ldr	r0, =CardListData
    ldr	r1, =2 * CARD_LIST_HALF_SIZE
    add	r0, r0, r1
    ldr	r0, [r0, #0]
    lsl	r0, r0, #13
    lsr	r0, r0, #28
    lsl	r0, r0, #2
    add	r0, r8
    ldr	r2, =0x00001804
    add	r0, r0, r2
    ldrb	r0, [r0, #0]
    lsl	r0, r0, #26
    cmp	r0, #0
    blt	.L_skip_2
    ldr	r5, =0x000001FD
    movs	r6, #255
.L_skip_2:
    movs	r0, #199
    lsl	r0, r0, #5
    add	r0, r8
    ldrh	r2, [r0, #0]
    ldr	r1, =0x00007FFF
    and	r1, r2
    lsl	r0, r4, #20
    lsr	r0, r0, #24
    mul	r0, r1
    lsl	r0, r0, #13
    lsr	r1, r0, #16
    lsr	r0, r2, #15
    cmp	r0, #0
    beq	.L_skip_3
    ldr	r0, =REG_BG1HOFS
    add	r1, r1, r5
    b	.L_skip_4
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_3:
    ldr	r0, =REG_BG1HOFS
    ldr	r4, =0xFFFFFE00
    add	r1, r1, r4
    sub	r1, r5, r1
.L_skip_4:
    ldr	r3, =0x000001FF
    add	r2, r3, #0
    and	r1, r2
    strh	r1, [r0, #0]
    ldr	r0, =CardListScreen_unk_18E2_0
    add	r0, r8
    ldrh	r2, [r0, #0]
    ldr	r1, =CardListScreen_unk_18E2_0_MASK
    and	r1, r2
    ldr	r0, =CardListScreen_unk_18DA + 0x2
    add	r0, r8
    ldrh	r0, [r0, #0]
    lsl	r0, r0, #20
    lsr	r0, r0, #24
    mul	r0, r1
    lsl	r0, r0, #13
    lsr	r1, r0, #16
    lsr	r0, r2, #15
    cmp	r0, #0
    beq	.L_skip_5
    ldr	r0, =REG_BG1VOFS
    add	r1, r1, r6
    b	.L_skip_6
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_5:
    ldr	r0, =REG_BG1VOFS
    ldr	r4, =0xFFFFFF00
    add	r1, r1, r4
    sub	r1, r6, r1
.L_skip_6:
    movs	r2, #255
    and	r1, r2
    strh	r1, [r0, #0]
    mov	r5, r8
    ldr	r0, =CardListScreen_unk_18DA + 0x2
    add	r0, r0, r5
    mov	r9, r0
    ldrh	r2, [r0, #0]
    lsl	r0, r2, #20
    lsr	r0, r0, #24
    cmp	r0, #7
    bhi	.L_skip_7
    b	.L_return
.L_skip_7:
    ldr	r3, =CardListScreen_card_motion
    add	r1, r5, r3
    ldr	r0, =0x0000FF0F
    ldrh	r4, [r1, #0]
    and	r0, r4
    strh	r0, [r1, #0]
    ldr	r0, =~CardListScreen_unk_18DC_4_MASK
    and	r0, r2
    mov	r1, r9
    strh	r0, [r1, #0]
    ldr	r0, =VRAM + 0x1800
    movs	r1, #128
    lsl	r1, r1, #5
    bl	FastClearMemory
    movs	r2, #128
    lsl	r2, r2, #19
    ldrh	r1, [r2, #0]
    ldr	r0, =0x0000FDFF
    and	r0, r1
    strh	r0, [r2, #0]
    ldr	r2, =CardListScreen_text_box_shown
    add	r4, r5, r2
    movs	r0, #8
    ldrb	r3, [r4, #0]
    and	r0, r3
    cmp	r0, #0
    beq	.L_skip_8
    bl	DuelCardIterationOrSelection
    cmp	r0, #0
    bne	.L_return
    movs	r0, #9
    neg	r0, r0
    ldrb	r1, [r4, #0]
    and	r0, r1
    strb	r0, [r4, #0]
.L_skip_8:
    ldr	r2, =CardListScreen_rows_blended
    add	r1, r5, r2
    movs	r0, #62
    ldrb	r1, [r1, #0]
    and	r0, r1
    cmp	r0, #18
    bne	.L_skip_9
    movs	r0, #0
    movs	r1, #0
    bl	F_080AF904
    movs	r0, #4
    bl	SetCardMotion
    b	.L_return
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_9:
    ldr	r5, =CardListData
    ldr	r3, =2 * CARD_LIST_HALF_SIZE
    add	r7, r5, r3
    ldr	r1, [r7, #0]
    lsl	r1, r1, #13
    lsr	r0, r1, #28
    add	r1, r0, #0
    ldr	r6, =CARD_LIST_HALF_SIZE
    mul	r1, r6
    add	r1, r1, r5
    ldr	r4, =0x000070C0
    mov	sl, r4
    add	r1, sl
    ldrh	r1, [r1, #0]
    lsl	r1, r1, #20
    lsr	r1, r1, #20
    bl	GetCardListCard
    lsl	r0, r0, #16
    lsr	r0, r0, #16
    ldr	r2, =CardListScreen_unk_18DA + 0x1
    add	r2, r8
    movs	r1, #15
    mov	r3, r9
    ldrb	r3, [r3, #0]
    and	r1, r3
    lsl	r1, r1, #8
    ldrb	r2, [r2, #0]
    orr	r1, r2
    cmp	r0, r1
    beq	.L_skip_10
    ldr	r0, [r7, #0]
    lsl	r0, r0, #13
    lsr	r1, r0, #28
    add	r4, r1, #0
    mul	r4, r6
    add	r0, r1, #0
    mul	r0, r6
    add	r0, r0, r5
    ldr	r1, =0x000070C0
    add	r0, r0, r1
    ldrh	r0, [r0, #0]
    lsl	r0, r0, #20
    lsr	r0, r0, #18
    add	r0, r0, r5
    add	r4, r4, r0
    add	r0, r4, #0
    bl	CardDisplayRenderer
    add	r0, r4, #0
    bl	F_080AF904
    movs	r0, #3
    bl	SetCardMotion
.L_skip_10:
    ldr	r1, [r7, #0]
    lsl	r1, r1, #13
    lsr	r0, r1, #28
    add	r1, r0, #0
    mul	r1, r6
    add	r1, r1, r5
    add	r1, sl
    ldrh	r1, [r1, #0]
    lsl	r1, r1, #20
    lsr	r1, r1, #20
    bl	F_080AFE70
.L_return:
    pop	{r3, r4, r5}
    mov	r8, r3
    mov	r9, r4
    mov	sl, r5
    pop	{r4, r5, r6, r7}
    pop	{r0}
    bx	r0
    .ltorg
