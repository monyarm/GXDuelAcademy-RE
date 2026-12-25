.file "_F_080BB444.S"
.thumb
F_080BB444:
    push	{r4, r5, lr}
    add	r4, r0, #0
    lsl	r4, r4, #16
    lsr	r4, r4, #16
    bl	ClearCardList
    ldr	r5, =Tutorial
    add	r0, r5, #0
    movs	r1, #20
    bl	FastClearMemory
    movs	r0, #255
    and	r4, r0
    lsl	r4, r4, #1
    ldr	r0, =0xFFFFFE01
    ldrh	r1, [r5, #0]
    and	r0, r1
    orr	r0, r4
    strh	r0, [r5, #0]
    ldr	r4, =CardListData
    ldr	r0, =2 * CARD_LIST_HALF_SIZE
    add	r5, r4, r0
    movs	r0, #1
    ldrb	r1, [r5, #0]
    orr	r0, r1
    strb	r0, [r5, #0]
    ldr	r0, =0x0000E189
    add	r2, r4, r0
    movs	r0, #121
    neg	r0, r0
    ldrb	r1, [r2, #0]
    and	r0, r1
    movs	r1, #8
    orr	r0, r1
    strb	r0, [r2, #0]
    movs	r0, #0
    movs	r1, #0
    bl	FillListWithTutorialCards
    ldr	r0, =0x0000E18A
    add	r4, r4, r0
    ldrb	r4, [r4, #0]
    lsl	r1, r4, #25
    lsr	r1, r1, #28
    movs	r0, #1
    bl	FillListWithTutorialCards
    ldr	r0, [r5, #0]
    ldr	r1, =0xFFF87FFF
    and	r0, r1
    str	r0, [r5, #0]
    ldr	r2, =CardListScreen
    ldr	r1, =CardListScreen_no_groups
    add	r2, r2, r1
    movs	r0, #31
    neg	r0, r0
    ldrb	r1, [r2, #0]
    and	r0, r1
    movs	r1, #2
    orr	r0, r1
    strb	r0, [r2, #0]
    bl	CountListedCards
    bl	LoadCardListScreen
    movs	r0, #1
    pop	{r4, r5}
    pop	{r1}
    bx	r1
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
