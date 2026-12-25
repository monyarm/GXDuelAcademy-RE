.file "_F_080B7C4C.S"
.thumb
F_080B7C4C:
    push	{r4, r5, r6, r7, lr}
    mov	r7, sl
    mov	r6, r9
    mov	r5, r8
    push	{r5, r6, r7}
    sub	sp, #4
    add	r5, r0, #0
    add	r3, r1, #0
    lsl	r5, r5, #16
    lsr	r5, r5, #16
    lsl	r3, r3, #16
    lsr	r3, r3, #16
    ldr	r0, =CardListData
    mov	r8, r0
    ldr	r6, =2 * CARD_LIST_HALF_SIZE
    add	r6, r8
    ldr	r0, [r6, #0]
    lsl	r0, r0, #13
    lsr	r1, r0, #28
    ldr	r2, =CARD_LIST_HALF_SIZE
    mov	r9, r2
    mov	r4, r9
    mul	r4, r1
    add	r1, r4, #0
    mov	r2, r8
    add	r7, r1, r2
    lsr	r0, r0, #28
    ldr	r4, =0x000070C0
    mov	sl, r4
    add	r4, r7, r4
    ldr	r1, [r4, #0]
    lsl	r1, r1, #12
    lsr	r1, r1, #24
    add	r2, r5, #0
    bl	SortCardListByKey
    ldr	r3, =CardListScreen
    ldr	r0, [r6, #0]
    lsl	r0, r0, #13
    lsr	r0, r0, #28
    lsl	r0, r0, #2
    add	r0, r0, r3
    ldr	r1, =0x00001804
    add	r0, r0, r1
    ldr	r1, [r0, #0]
    ldr	r2, =0xFFFC003F
    and	r1, r2
    str	r1, [r0, #0]
    ldr	r0, [r6, #0]
    lsl	r0, r0, #13
    lsr	r0, r0, #28
    lsl	r0, r0, #2
    add	r0, r0, r3
    ldr	r2, =0x00001806
    add	r0, r0, r2
    ldr	r1, =0xFFFFFC03
    ldrh	r2, [r0, #0]
    and	r1, r2
    strh	r1, [r0, #0]
    ldr	r0, [r4, #0]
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
    ldr	r2, =0x00000FFF
    ldrh	r1, [r1, #0]
    and	r2, r1
    ldr	r0, =0xFFFFF000
    ldrh	r1, [r4, #0]
    and	r0, r1
    orr	r0, r2
    strh	r0, [r4, #0]
    ldr	r0, [r4, #0]
    lsl	r0, r0, #12
    lsr	r0, r0, #24
    lsl	r0, r0, #1
    ldr	r2, =0x000070A8
    add	r1, r7, r2
    add	r1, r1, r0
    strh	r5, [r1, #0]
    str	r3, [sp, #0]
    bl	F_080B84CC
    ldr	r2, [r6, #0]
    lsl	r0, r2, #13
    lsr	r1, r0, #28
    mov	r4, r9
    mul	r4, r1
    add	r1, r4, #0
    lsr	r0, r0, #28
    mov	r4, r9
    mul	r4, r0
    add	r0, r4, #0
    add	r0, r8
    add	r0, sl
    ldrh	r0, [r0, #0]
    lsl	r0, r0, #20
    lsr	r0, r0, #18
    add	r0, r8
    add	r4, r1, r0
    movs	r0, #240
    lsl	r0, r0, #11
    and	r2, r0
    movs	r0, #128
    lsl	r0, r0, #8
    ldr	r3, [sp, #0]
    cmp	r2, r0
    bne	.L_skip
    ldr	r0, =0x00001808
    add	r1, r3, r0
    movs	r0, #32
    ldrb	r1, [r1, #0]
    and	r0, r1
    cmp	r0, #0
    beq	.L_skip_2
    bl	DrawSecondListPictures
    b	.L_skip_3
    .ltorg
.L_skip_2:
    bl	ShowSecondListNames
    b	.L_skip_3
.L_skip:
    ldr	r2, =0x00001804
    add	r1, r3, r2
    movs	r0, #32
    ldrb	r1, [r1, #0]
    and	r0, r1
    cmp	r0, #0
    beq	.L_skip_4
    bl	DrawFirstListPictures
    b	.L_skip_3
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_4:
    bl	ShowFirstListNames
.L_skip_3:
    add	r0, r4, #0
    bl	DrawChosenCardInfo
    ldr	r0, =CardListData
    ldr	r1, =2 * CARD_LIST_HALF_SIZE
    add	r0, r0, r1
    ldr	r0, [r0, #0]
    lsl	r0, r0, #13
    lsr	r0, r0, #28
    ldr	r2, =0x000070C0
    add	r1, r7, r2
    ldrh	r1, [r1, #0]
    lsl	r1, r1, #20
    lsr	r1, r1, #20
    bl	DrawChosenCardCounts
    add	r0, r4, #0
    bl	LoadChosenCardPicture
    movs	r0, #2
    bl	SetCardMotion
    bl	DrawCardListCursor
    add	sp, #4
    pop	{r3, r4, r5}
    mov	r8, r3
    mov	r9, r4
    mov	sl, r5
    pop	{r4, r5, r6, r7}
    pop	{r0}
    bx	r0
    .ltorg
