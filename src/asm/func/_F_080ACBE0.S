.file "_F_080ACBE0.S"
.thumb
F_080ACBE0:
    push	{r4, r5, r6, r7, lr}
    mov	r7, r9
    mov	r6, r8
    push	{r6, r7}
    lsl	r0, r0, #16
    lsr	r7, r0, #16
    ldr	r5, =CardListScreen
    ldr	r0, =CardListScreen_box_frame
    add	r4, r5, r0
    ldrb	r0, [r4, #0]
    cmp	r0, #1
    bne	.L_skip
    b	.L_skip_2
.L_skip:
    cmp	r0, #1
    bgt	.L_skip_3
    cmp	r0, #0
    beq	.L_skip_4
    b	.L_skip_5
    .ltorg
.L_skip_3:
    cmp	r0, #2
    bne	.L_skip_6
    b	.L_skip_7
.L_skip_6:
    b	.L_skip_5
.L_skip_4:
    ldr	r1, =CardListData
    mov	r9, r1
    ldr	r4, =2 * CARD_LIST_HALF_SIZE
    add	r4, r9
    ldr	r0, [r4, #0]
    ldr	r1, =0xFFF87FFF
    and	r0, r1
    movs	r1, #128
    lsl	r1, r1, #8
    orr	r0, r1
    str	r0, [r4, #0]
    ldr	r2, =0x00001804
    mov	r8, r2
    add	r2, r5, r2
    movs	r1, #2
    neg	r1, r1
    add	r0, r1, #0
    ldrb	r3, [r2, #0]
    and	r0, r3
    strb	r0, [r2, #0]
    ldr	r2, =CardListScreen_scroll + 0x4
    add	r0, r5, r2
    ldrb	r3, [r0, #0]
    and	r1, r3
    strb	r1, [r0, #0]
    movs	r0, #0
    bl	DrawChosenCardInfo
    movs	r1, #144
    lsl	r1, r1, #4
    add	r0, r5, r1
    movs	r1, #160
    lsl	r1, r1, #2
    bl	FastClearMemory
    ldr	r2, =CardListScreen_related_shown
    add	r6, r5, r2
    ldrb	r2, [r6, #0]
    movs	r0, #64
    and	r0, r2
    cmp	r0, #0
    bne	.L_skip_8
    movs	r0, #15
    add	r1, r7, #0
    and	r1, r0
    lsl	r1, r1, #2
    movs	r0, #61
    neg	r0, r0
    and	r0, r2
    orr	r0, r1
    strb	r0, [r6, #0]
    movs	r0, #1
    ldrb	r3, [r4, #0]
    and	r0, r3
    cmp	r0, #0
    bne	.L_skip_9
    bl	SaveEditedDeck
.L_skip_9:
    ldr	r0, [r4, #0]
    lsl	r0, r0, #13
    lsr	r0, r0, #28
    lsl	r0, r0, #2
    add	r0, r0, r5
    add	r0, r8
    ldr	r1, [r0, #0]
    ldr	r2, =0xFFFC003F
    and	r1, r2
    str	r1, [r0, #0]
    ldr	r0, [r4, #0]
    lsl	r0, r0, #13
    lsr	r0, r0, #28
    lsl	r0, r0, #2
    add	r0, r0, r5
    ldr	r1, =0x00001806
    add	r0, r0, r1
    ldr	r1, =0xFFFFFC03
    ldrh	r2, [r0, #0]
    and	r1, r2
    strh	r1, [r0, #0]
    ldr	r0, [r4, #0]
    lsl	r0, r0, #13
    lsr	r0, r0, #28
    ldr	r1, =CARD_LIST_HALF_SIZE
    mul	r1, r0
    add	r1, r9
    ldr	r3, =0x000070C0
    add	r1, r1, r3
    ldr	r0, [r1, #0]
    ldr	r2, =0xFFF00FFF
    and	r0, r2
    str	r0, [r1, #0]
    ldr	r0, =CardListScreen_no_groups
    add	r1, r5, r0
    ldr	r0, =0xFFFFFE1F
    ldrh	r2, [r1, #0]
    and	r0, r2
    strh	r0, [r1, #0]
    movs	r1, #0
    movs	r0, #1
    bl	GroupCardListEntries
    movs	r0, #64
    ldrb	r3, [r6, #0]
    orr	r0, r3
    strb	r0, [r6, #0]
.L_skip_8:
    movs	r0, #4
    bl	CopyDeckEditMap
    movs	r0, #1
    bl	F_080AC14C
    ldr	r0, =CardListScreen
    ldr	r1, =CardListScreen_box_frame
    add	r0, r0, r1
    ldrb	r1, [r0, #0]
    add	r1, #1
    strb	r1, [r0, #0]
    b	.L_skip_5
    .ltorg
.L_skip_2:
    ldr	r3, =CardListScreen_no_groups
    add	r2, r5, r3
    movs	r0, #31
    neg	r0, r0
    ldrb	r1, [r2, #0]
    and	r0, r1
    movs	r1, #6
    orr	r0, r1
    strb	r0, [r2, #0]
    bl	DrawDeckListRows
    bl	F_080AC288
    ldrb	r0, [r4, #0]
    add	r0, #1
    strb	r0, [r4, #0]
    b	.L_skip_5
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_7:
    ldr	r2, =CardListScreen_scroll + 0x4
    add	r1, r5, r2
    movs	r0, #32
    ldrb	r1, [r1, #0]
    and	r0, r1
    cmp	r0, #0
    beq	.L_skip_10
    bl	DrawSecondListPictures
    b	.L_skip_11
    .ltorg
.L_skip_10:
    bl	ShowSecondListNames
.L_skip_11:
    ldr	r0, =CardListScreen
    ldr	r3, =CardListScreen_box_frame
    add	r0, r0, r3
    movs	r1, #0
    strb	r1, [r0, #0]
    ldr	r1, =CardListQueue
    movs	r0, #2
    neg	r0, r0
    ldrb	r2, [r1, #0]
    and	r0, r2
    strb	r0, [r1, #0]
    movs	r0, #1
    b	.L_return
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_5:
    movs	r0, #0
.L_return:
    pop	{r3, r4}
    mov	r8, r3
    mov	r9, r4
    pop	{r4, r5, r6, r7}
    pop	{r1}
    bx	r1
    .hword 0x0000   @ pad to 4-byte boundary
