.file "_F_080B6898.S"
.thumb
F_080B6898:
    push	{r4, r5, r6, lr}
    ldr	r2, =CardListScreen
    ldr	r0, =CardListScreen_box_step
    add	r5, r2, r0
    ldrb	r1, [r5, #0]
    cmp	r1, #2
    bne	.L_skip
    b	.L_skip_2
.L_skip:
    cmp	r1, #2
    bgt	.L_skip_3
    cmp	r1, #1
    beq	.L_skip_4
    b	.L_return
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_3:
    cmp	r1, #3
    bne	.L_skip_5
    b	.L_skip_6
.L_skip_5:
    b	.L_return
.L_skip_4:
    ldr	r4, =CardListScreen_box_frame
    add	r1, r2, r4
    ldrb	r0, [r1, #0]
    add	r4, r0, #0
    cmp	r4, #9
    bhi	.L_skip_7
    add	r0, #1
    strb	r0, [r1, #0]
    ldr	r3, =CardListData
    ldr	r1, =2 * CARD_LIST_HALF_SIZE
    add	r0, r3, r1
    ldr	r0, [r0, #0]
    lsl	r0, r0, #13
    lsr	r1, r0, #28
    ldr	r2, =CARD_LIST_HALF_SIZE
    mul	r1, r2
    lsr	r0, r0, #28
    mul	r0, r2
    add	r0, r0, r3
    sub	r2, #4
    add	r0, r0, r2
    ldrh	r0, [r0, #0]
    lsl	r0, r0, #20
    lsr	r0, r0, #18
    add	r0, r0, r3
    add	r1, r1, r0
    add	r0, r4, #0
    bl	F_080B65C0
    b	.L_return
    .ltorg
.L_skip_7:
    ldr	r4, =0x000018DE
    add	r0, r2, r4
    ldrh	r0, [r0, #0]
    cmp	r0, #1
    bls	.L_skip_8
    b	.L_return
.L_skip_8:
    ldr	r3, =CardListData
    ldr	r0, =0x0000E189
    add	r1, r3, r0
    movs	r0, #120
    ldrb	r1, [r1, #0]
    and	r0, r1
    cmp	r0, #40
    bne	.L_skip_9
    ldr	r1, =2 * CARD_LIST_HALF_SIZE
    add	r0, r3, r1
    ldr	r1, [r0, #0]
    lsl	r1, r1, #13
    lsr	r0, r1, #28
    ldr	r2, =CARD_LIST_HALF_SIZE
    mul	r0, r2
    lsr	r1, r1, #28
    mul	r1, r2
    add	r1, r1, r3
    sub	r2, #4
    add	r1, r1, r2
    ldrh	r1, [r1, #0]
    lsl	r1, r1, #20
    lsr	r1, r1, #18
    add	r1, r1, r3
    add	r0, r0, r1
    bl	RenderCardFieldSprite
    add	r1, r0, #0
    b	.L_skip_10
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_9:
    ldr	r4, =CardListData_unk_E188_0
    add	r0, r3, r4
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
    lsl	r0, r0, #7
    ldr	r1, =card_palettes
    add	r1, r0, r1
.L_skip_10:
    ldr	r0, =OBJ_PLTT + 0x140
    movs	r2, #128
    bl	LoadDataInWordChuncks
    ldr	r2, =CardListScreen
    ldr	r4, =CardListScreen_text_line
    add	r1, r2, r4
    movs	r3, #0
    movs	r0, #0
    strh	r0, [r1, #0]
    ldr	r0, =CardListScreen_unk_18E4_0
    add	r1, r2, r0
    movs	r0, #2
    ldrb	r4, [r1, #0]
    orr	r0, r4
    strb	r0, [r1, #0]
    ldr	r0, =CardListScreen_box_step
    add	r1, r2, r0
    ldrb	r0, [r1, #0]
    add	r0, #1
    strb	r0, [r1, #0]
    ldr	r1, =CardListScreen_box_frame
    add	r2, r2, r1
    strb	r3, [r2, #0]
    b	.L_return
    .ltorg
.L_skip_2:
    ldr	r4, =0x00001902
    add	r1, r2, r4
    ldrb	r0, [r1, #0]
    add	r0, #1
    strb	r0, [r1, #0]
    lsl	r0, r0, #24
    lsr	r0, r0, #24
    cmp	r0, #4
    bhi	.L_skip_11
    ldrb	r0, [r1, #0]
    bl	SetPopupBlend
    b	.L_return
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_11:
    movs	r0, #0
    strb	r0, [r1, #0]
    ldrb	r0, [r5, #0]
    add	r0, #1
    strb	r0, [r5, #0]
    b	.L_return
.L_skip_6:
    ldr	r0, =0x00001902
    add	r4, r2, r0
    ldrb	r0, [r4, #0]
    add	r0, #1
    movs	r6, #0
    strb	r0, [r4, #0]
    lsl	r0, r0, #24
    lsr	r0, r0, #24
    cmp	r0, #3
    bhi	.L_skip_12
    ldrb	r0, [r4, #0]
    bl	SetPopupDarkness
    b	.L_return
    .ltorg
.L_skip_12:
    movs	r0, #3
    bl	SetPopupDarkness
    strb	r6, [r4, #0]
    ldrb	r0, [r5, #0]
    add	r0, #1
    strb	r0, [r5, #0]
    ldr	r0, =SysState
    movs	r1, #242
    lsl	r1, r1, #1
    add	r0, r0, r1
    str	r6, [r0, #0]
.L_return:
    pop	{r4, r5, r6}
    pop	{r0}
    bx	r0
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
