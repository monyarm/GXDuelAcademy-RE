.file "closeCardDescriptionPopup.S"
.thumb
CloseCardDescriptionPopup:
    push	{r4, r5, r6, r7, lr}
    ldr	r5, =CardListScreen
    ldr	r0, =CardListScreen_box_step
    add	r7, r5, r0
    ldrb	r4, [r7, #0]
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
    bne	.L_skip_6
    b	.L_skip_7
.L_skip_6:
    b	.L_skip_4
.L_skip_3:
    ldr	r0, =CardListQueue
    movs	r1, #1
    ldrb	r2, [r0, #0]
    orr	r1, r2
    strb	r1, [r0, #0]
    ldr	r3, =CardListScreen_box_frame
    add	r5, r5, r3
    ldrb	r0, [r5, #0]
    add	r0, #1
    strb	r0, [r5, #0]
    lsl	r0, r0, #24
    lsr	r0, r0, #24
    cmp	r0, #3
    bhi	.L_skip_8
    movs	r0, #3
    ldrb	r5, [r5, #0]
    sub	r0, r0, r5
    lsl	r0, r0, #16
    lsr	r0, r0, #16
    bl	F_080B6854
    b	.L_skip_4
    .ltorg
.L_skip_8:
    movs	r0, #0
    bl	F_080B6854
    strb	r4, [r5, #0]
    b	.L_skip_9
.L_skip:
    ldr	r0, =0x00001902
    add	r2, r5, r0
    ldrb	r0, [r2, #0]
    add	r0, #1
    strb	r0, [r2, #0]
    lsl	r0, r0, #24
    lsr	r0, r0, #24
    cmp	r0, #4
    bhi	.L_skip_10
    movs	r0, #4
    ldrb	r2, [r2, #0]
    sub	r0, r0, r2
    lsl	r0, r0, #16
    lsr	r0, r0, #16
    bl	F_080B6828
    b	.L_skip_4
    .ltorg
.L_skip_10:
    ldr	r3, =0x000018E4
    add	r1, r5, r3
    movs	r0, #3
    neg	r0, r0
    ldrb	r3, [r1, #0]
    and	r0, r3
    strb	r0, [r1, #0]
    movs	r0, #0
    strb	r0, [r2, #0]
    b	.L_skip_9
    .ltorg
.L_skip_5:
    ldr	r0, =REG_BLDCNT
    movs	r6, #0
    strh	r6, [r0, #0]
    add	r0, #2
    strh	r6, [r0, #0]
    add	r0, #2
    strh	r6, [r0, #0]
    bl	LoadDuelUiGraphics080ad728
    ldr	r4, =CardListData
    ldr	r0, =0x0000E189
    add	r1, r4, r0
    movs	r0, #120
    ldrb	r1, [r1, #0]
    and	r0, r1
    cmp	r0, #40
    bne	.L_skip_11
    bl	LoadCardInfoSprites
.L_skip_11:
    ldr	r1, =2 * CARD_LIST_HALF_SIZE
    add	r0, r4, r1
    ldr	r1, [r0, #0]
    lsl	r1, r1, #13
    lsr	r0, r1, #28
    ldr	r2, =CARD_LIST_HALF_SIZE
    mul	r0, r2
    lsr	r1, r1, #28
    mul	r1, r2
    add	r1, r1, r4
    sub	r2, #4
    add	r1, r1, r2
    ldrh	r1, [r1, #0]
    lsl	r1, r1, #20
    lsr	r1, r1, #18
    add	r1, r1, r4
    add	r0, r0, r1
    bl	CardDisplayRenderer
    ldr	r3, =0x00001902
    add	r0, r5, r3
    strb	r6, [r0, #0]
.L_skip_9:
    ldrb	r0, [r7, #0]
    add	r0, #1
    strb	r0, [r7, #0]
    b	.L_skip_4
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_7:
    movs	r0, #5
    bl	SetCardMotion
    ldr	r0, =0x00001818
    add	r4, r5, r0
    movs	r0, #63
    neg	r0, r0
    ldrb	r1, [r4, #0]
    and	r0, r1
    strb	r0, [r4, #0]
    bl	F_080B986C
    movs	r0, #1
    ldrb	r2, [r4, #0]
    orr	r0, r2
    strb	r0, [r4, #0]
    movs	r2, #128
    lsl	r2, r2, #19
    ldrh	r1, [r2, #0]
    ldr	r0, =0x0000DFFF
    and	r0, r1
    strh	r0, [r2, #0]
    ldr	r1, =CardListQueue
    movs	r0, #2
    neg	r0, r0
    ldrb	r3, [r1, #0]
    and	r0, r3
    strb	r0, [r1, #0]
    ldr	r0, =0x00001902
    add	r1, r5, r0
    movs	r0, #0
    strb	r0, [r1, #0]
    strb	r0, [r7, #0]
    movs	r0, #1
    b	.L_return
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_4:
    movs	r0, #0
.L_return:
    pop	{r4, r5, r6, r7}
    pop	{r1}
    bx	r1
    bx	lr
    .hword 0x0000   @ pad to 4-byte boundary
