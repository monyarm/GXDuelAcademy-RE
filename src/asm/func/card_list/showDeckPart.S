.file "showDeckPart.S"
.thumb
ShowDeckPart:
    push	{r4, r5, r6, r7, lr}
    lsl	r0, r0, #16
    lsr	r4, r0, #16
    ldr	r7, =CardListData + 0x70C4
    ldr	r1, =CardListScreen
    ldr	r2, =0x0000180C
    add	r0, r1, r2
    ldrh	r3, [r0, #0]
    lsl	r0, r3, #23
    lsr	r0, r0, #28
    add	r5, r1, #0
    cmp	r0, r4
    bne	.L_skip
    b	.L_return
.L_skip:
    movs	r0, #240
    lsl	r0, r0, #1
    and	r0, r3
    cmp	r0, #96
    beq	.L_skip_2
    cmp	r4, #3
    bne	.L_skip_3
.L_skip_2:
    ldr	r3, =0x000070C0
    add	r2, r7, r3
    ldr	r1, [r2, #0]
    lsl	r0, r1, #12
    lsr	r0, r0, #24
    cmp	r0, #3
    bls	.L_skip_3
    ldr	r0, =0xFFF00FFF
    and	r1, r0
    str	r1, [r2, #0]
    ldr	r0, =CARD_LIST_HALF_SIZE
    add	r3, r7, r0
    ldr	r0, [r3, #0]
    lsl	r0, r0, #13
    lsr	r0, r0, #28
    lsl	r0, r0, #2
    add	r0, r0, r5
    ldr	r1, =0x00001804
    add	r0, r0, r1
    ldr	r1, [r0, #0]
    ldr	r2, =0xFFFC003F
    and	r1, r2
    str	r1, [r0, #0]
    ldr	r0, [r3, #0]
    lsl	r0, r0, #13
    lsr	r0, r0, #28
    lsl	r0, r0, #2
    add	r0, r0, r5
    ldr	r2, =0x00001806
    add	r0, r0, r2
    ldr	r1, =0xFFFFFC03
    ldrh	r3, [r0, #0]
    and	r1, r3
    strh	r1, [r0, #0]
.L_skip_3:
    ldr	r0, =0x0000180C
    add	r2, r5, r0
    movs	r0, #15
    and	r0, r4
    lsl	r0, r0, #5
    ldr	r1, =0xFFFFFE1F
    ldrh	r3, [r2, #0]
    and	r1, r3
    orr	r1, r0
    strh	r1, [r2, #0]
    lsl	r1, r1, #23
    lsr	r1, r1, #28
    movs	r0, #1
    bl	GroupCardListEntries
    bl	CountListedCards
    ldr	r0, =0x00001808
    add	r6, r5, r0
    ldr	r0, [r6, #0]
    ldr	r1, =0xFFFC003F
    and	r0, r1
    str	r0, [r6, #0]
    ldr	r2, =0x0000180A
    add	r1, r5, r2
    ldr	r3, =0xFFFFFC03
    mov	ip, r3
    mov	r0, ip
    ldrh	r2, [r1, #0]
    and	r0, r2
    strh	r0, [r1, #0]
    ldr	r0, =0x000070C0
    add	r3, r7, r0
    ldr	r0, [r3, #0]
    lsl	r0, r0, #12
    lsr	r0, r0, #24
    lsl	r1, r0, #2
    add	r1, r1, r0
    lsl	r0, r1, #4
    sub	r0, r0, r1
    lsl	r0, r0, #5
    ldr	r2, =0x000012E8
    add	r1, r7, r2
    add	r1, r1, r0
    ldr	r4, =0x00000FFF
    add	r2, r4, #0
    ldrh	r1, [r1, #0]
    and	r2, r1
    ldr	r0, =0xFFFFF000
    ldrh	r1, [r3, #0]
    and	r0, r1
    orr	r0, r2
    strh	r0, [r3, #0]
    ldr	r0, [r3, #0]
    lsl	r0, r0, #12
    lsr	r0, r0, #24
    lsl	r0, r0, #1
    movs	r2, #150
    lsl	r2, r2, #5
    add	r1, r7, r2
    add	r1, r1, r0
    ldrh	r0, [r1, #0]
    cmp	r0, #0
    bne	.L_skip_4
    ldr	r0, =0x00001818
    add	r2, r5, r0
    movs	r0, #63
    neg	r0, r0
    ldrb	r1, [r2, #0]
    and	r0, r1
    movs	r1, #18
    orr	r0, r1
    strb	r0, [r2, #0]
    add	r0, r4, #0
    ldrh	r2, [r3, #0]
    orr	r0, r2
    strh	r0, [r3, #0]
    ldr	r0, =CardListData
    ldr	r3, =2 * CARD_LIST_HALF_SIZE
    add	r0, r0, r3
    ldr	r0, [r0, #0]
    lsl	r0, r0, #13
    lsr	r0, r0, #28
    lsl	r0, r0, #2
    add	r0, r0, r5
    ldr	r1, =0x00001806
    add	r0, r0, r1
    mov	r1, ip
    ldrh	r2, [r0, #0]
    and	r1, r2
    movs	r2, #8
    orr	r1, r2
    strh	r1, [r0, #0]
    movs	r0, #32
    ldrb	r6, [r6, #0]
    and	r0, r6
    cmp	r0, #0
    beq	.L_skip_5
    bl	DrawSecondListPictures
    b	.L_skip_6
    .ltorg
.L_skip_5:
    bl	ShowSecondListNames
.L_skip_6:
    movs	r0, #0
    bl	DrawChosenCardInfo
    movs	r0, #4
    bl	SetCardMotion
    b	.L_skip_7
.L_skip_4:
    ldr	r0, =0x00001818
    add	r1, r5, r0
    movs	r0, #63
    neg	r0, r0
    ldrb	r2, [r1, #0]
    and	r0, r2
    strb	r0, [r1, #0]
    ldrh	r3, [r3, #0]
    lsl	r0, r3, #20
    lsr	r0, r0, #18
    ldr	r1, =CardListData + 0x70C4
    add	r4, r0, r1
    movs	r0, #32
    ldrb	r6, [r6, #0]
    and	r0, r6
    cmp	r0, #0
    beq	.L_skip_8
    bl	DrawSecondListPictures
    b	.L_skip_9
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_8:
    bl	ShowSecondListNames
.L_skip_9:
    add	r0, r4, #0
    bl	DrawChosenCardInfo
    ldr	r3, =0x000070C0
    add	r0, r7, r3
    ldrh	r0, [r0, #0]
    lsl	r1, r0, #20
    lsr	r1, r1, #20
    movs	r0, #1
    bl	DrawChosenCardCounts
    add	r0, r4, #0
    bl	LoadChosenCardPicture
    movs	r0, #2
    bl	SetCardMotion
.L_skip_7:
    bl	LoadDeckEditBackground
    bl	DrawCardListCursor
.L_return:
    pop	{r4, r5, r6, r7}
    pop	{r0}
    bx	r0
    .ltorg
