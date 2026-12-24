.file "openListScrollBar.S"
.thumb
OpenListScrollBar:
    push	{r4, lr}
    ldr	r3, =CardListData
    ldr	r0, =2 * CARD_LIST_HALF_SIZE
    add	r4, r3, r0
    ldr	r1, [r4, #0]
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
    lsl	r0, r0, #16
    lsr	r0, r0, #16
    bl	F_080ADF30
    movs	r0, #4
    bl	SetCardMotion
    ldr	r3, =CardListScreen
    ldr	r0, =CardListScreen_unk_18D8_0
    add	r1, r3, r0
    movs	r0, #2
    neg	r0, r0
    ldrb	r2, [r1, #0]
    and	r0, r2
    strb	r0, [r1, #0]
    ldr	r1, [r4, #0]
    lsl	r1, r1, #13
    lsr	r0, r1, #28
    lsl	r0, r0, #2
    add	r0, r0, r3
    ldr	r2, =0x00001804
    add	r0, r0, r2
    ldr	r2, [r0, #0]
    lsl	r2, r2, #14
    lsr	r2, r2, #20
    lsr	r1, r1, #28
    lsl	r1, r1, #2
    add	r1, r1, r3
    ldr	r0, =0x00001806
    add	r1, r1, r0
    ldrh	r1, [r1, #0]
    lsr	r0, r1, #2
    lsl	r0, r0, #24
    lsr	r0, r0, #24
    add	r2, r2, r0
    ldr	r1, =CardListScreen_scroll_bar_entry
    add	r0, r3, r1
    strh	r2, [r0, #0]
    ldr	r2, =CardListScreen_unk_1818_0
    add	r3, r3, r2
    movs	r0, #63
    neg	r0, r0
    ldrb	r1, [r3, #0]
    and	r0, r1
    movs	r1, #16
    orr	r0, r1
    strb	r0, [r3, #0]
    pop	{r4}
    pop	{r0}
    bx	r0
    .ltorg
