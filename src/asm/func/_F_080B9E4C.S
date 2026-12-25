.file "_F_080B9E4C.S"
.thumb
F_080B9E4C:
    push	{r4, r5, r6, r7, lr}
    mov	r7, r8
    push	{r7}
    lsl	r0, r0, #16
    lsr	r0, r0, #16
    add	r1, r0, #0
    movs	r7, #0
    movs	r0, #0
    mov	r8, r0
    ldr	r5, =CardListScreen
    ldr	r2, =CardListScreen_no_groups
    add	r6, r5, r2
    ldrb	r3, [r6, #0]
    lsl	r0, r3, #27
    lsr	r0, r0, #28
    cmp	r0, r1
    bne	.L_skip
    b	.L_return
.L_skip:
    ldr	r4, =CardListData
    ldr	r2, =0x0000E189
    add	r0, r4, r2
    movs	r2, #120
    ldrb	r0, [r0, #0]
    and	r2, r0
    cmp	r2, #8
    beq	.L_skip_2
    cmp	r2, #24
    beq	.L_skip_2
    b	.L_return
.L_skip_2:
    movs	r0, #15
    and	r1, r0
    lsl	r1, r1, #1
    movs	r0, #31
    neg	r0, r0
    and	r0, r3
    orr	r0, r1
    strb	r0, [r6, #0]
    lsl	r0, r0, #27
    lsr	r0, r0, #28
    cmp	r0, #1
    beq	.L_skip_3
    cmp	r0, #1
    bgt	.L_skip_4
    cmp	r0, #0
    beq	.L_skip_5
    b	.L_skip_6
    .ltorg
.L_skip_4:
    cmp	r0, #2
    beq	.L_skip_7
    b	.L_skip_6
.L_skip_5:
    movs	r7, #1
    movs	r0, #0
    bl	CopyDeckEditMap
    ldr	r3, =CardListData_unk_E188_0
    add	r0, r4, r3
    ldr	r0, [r0, #0]
    lsl	r1, r0, #13
    lsr	r0, r1, #28
    lsl	r0, r0, #2
    add	r0, r0, r5
    ldr	r4, =0x00001804
    add	r0, r0, r4
    ldrb	r0, [r0, #0]
    lsl	r0, r0, #26
    cmp	r0, #0
    blt	.L_skip_8
    b	.L_skip_6
.L_skip_8:
    lsr	r0, r1, #28
    lsl	r0, r0, #2
    add	r0, r0, r5
    add	r0, r0, r4
    ldr	r0, [r0, #0]
    lsl	r0, r0, #14
    lsr	r0, r0, #20
    lsr	r1, r1, #28
    lsl	r1, r1, #2
    add	r1, r1, r5
    ldr	r2, =0x00001806
    add	r1, r1, r2
    b	.L_skip_9
    .ltorg
.L_skip_7:
    movs	r3, #1
    mov	r8, r3
    movs	r0, #3
    bl	CopyDeckEditMap
    ldr	r1, =0x0000E188
    add	r0, r4, r1
    ldr	r0, [r0, #0]
    lsl	r1, r0, #13
    lsr	r0, r1, #28
    lsl	r0, r0, #2
    add	r0, r0, r5
    ldr	r2, =0x00001804
    add	r0, r0, r2
    ldrb	r0, [r0, #0]
    lsl	r0, r0, #26
    cmp	r0, #0
    bge	.L_skip_6
    lsr	r0, r1, #28
    lsl	r0, r0, #2
    add	r0, r0, r5
    add	r0, r0, r2
    ldr	r0, [r0, #0]
    lsl	r0, r0, #14
    lsr	r0, r0, #20
    lsr	r1, r1, #28
    lsl	r1, r1, #2
    add	r1, r1, r5
    ldr	r3, =0x00001806
    add	r1, r1, r3
.L_skip_9:
    ldrh	r1, [r1, #0]
    lsl	r1, r1, #22
    lsr	r1, r1, #24
    bl	F_080AF39C
    b	.L_skip_6
    .ltorg
.L_skip_3:
    movs	r0, #1
    mov	r8, r0
    movs	r7, #1
    ldr	r1, =0x0000E188
    add	r0, r4, r1
    ldr	r0, [r0, #0]
    movs	r1, #240
    lsl	r1, r1, #11
    and	r0, r1
    movs	r1, #128
    lsl	r1, r1, #8
    cmp	r0, r1
    bne	.L_skip_10
    movs	r0, #2
    bl	CopyDeckEditMap
    b	.L_skip_11
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_10:
    movs	r0, #1
    bl	CopyDeckEditMap
.L_skip_11:
    ldr	r1, =CardListScreen
    ldr	r2, =CardListData
    ldr	r3, =2 * CARD_LIST_HALF_SIZE
    add	r0, r2, r3
    ldr	r0, [r0, #0]
    lsl	r3, r0, #13
    lsr	r0, r3, #28
    lsl	r0, r0, #2
    add	r0, r0, r1
    ldr	r4, =0x00001804
    add	r0, r0, r4
    ldrb	r0, [r0, #0]
    lsl	r0, r0, #26
    add	r4, r1, #0
    cmp	r0, #0
    bge	.L_skip_6
    lsr	r0, r3, #28
    lsl	r0, r0, #2
    add	r0, r0, r4
    ldr	r1, =0x00001806
    add	r0, r0, r1
    ldrh	r0, [r0, #0]
    lsl	r0, r0, #22
    lsr	r3, r0, #24
    add	r1, #6
    add	r0, r4, r1
    movs	r1, #30
    ldrb	r0, [r0, #0]
    and	r1, r0
    cmp	r1, #2
    beq	.L_skip_12
    cmp	r1, #6
    bne	.L_skip_13
    cmp	r3, #44
    bgt	.L_skip_14
    b	.L_skip_6
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_13:
    cmp	r3, #69
    bgt	.L_skip_14
    b	.L_skip_6
.L_skip_12:
    cmp	r3, #34
    ble	.L_skip_6
.L_skip_14:
    ldr	r3, =CardListData_unk_E188_0
    add	r0, r2, r3
    ldr	r1, [r0, #0]
    lsl	r1, r1, #13
    lsr	r0, r1, #28
    lsl	r0, r0, #2
    add	r0, r0, r4
    ldr	r2, =0x00001804
    add	r0, r0, r2
    ldr	r0, [r0, #0]
    lsl	r0, r0, #14
    lsr	r0, r0, #20
    lsr	r1, r1, #28
    lsl	r1, r1, #2
    add	r1, r1, r4
    ldr	r3, =0x00001806
    add	r1, r1, r3
    ldrh	r1, [r1, #0]
    lsl	r1, r1, #22
    lsr	r1, r1, #24
    add	r0, r0, r1
    bl	ScrollToListEntry
.L_skip_6:
    bl	DrawCardListCursor
    cmp	r7, #0
    beq	.L_skip_15
    ldr	r1, =CardListData
    ldr	r4, =CardListHalf_chosen
    add	r0, r1, r4
    ldr	r0, [r0, #0]
    lsl	r0, r0, #12
    lsr	r0, r0, #24
    lsl	r0, r0, #1
    movs	r2, #150
    lsl	r2, r2, #5
    add	r1, r1, r2
    add	r0, r0, r1
    ldrh	r0, [r0, #0]
    cmp	r0, #0
    bne	.L_skip_15
    movs	r0, #0
    bl	DrawNoCardsMessage
.L_skip_15:
    mov	r3, r8
    cmp	r3, #0
    beq	.L_skip_16
    ldr	r1, =CardListData
    ldr	r4, =CARD_LIST_HALF_SIZE + CardListHalf_chosen
    add	r0, r1, r4
    ldr	r0, [r0, #0]
    lsl	r0, r0, #12
    lsr	r0, r0, #24
    lsl	r0, r0, #1
    ldr	r2, =CARD_LIST_HALF_SIZE + CardListHalf_group_counts
    add	r1, r1, r2
    add	r0, r0, r1
    ldrh	r0, [r0, #0]
    cmp	r0, #0
    bne	.L_skip_16
    movs	r0, #1
    bl	DrawNoCardsMessage
.L_skip_16:
    bl	DrawBothLists
.L_return:
    pop	{r3}
    mov	r8, r3
    pop	{r4, r5, r6, r7}
    pop	{r0}
    bx	r0
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
