.file "moveListScrollBar.S"
.thumb
MoveListScrollBar:
    push	{r4, r5, r6, lr}
    lsl	r0, r0, #16
    lsr	r3, r0, #16
    ldr	r2, =CardListData
    ldr	r1, =2 * CARD_LIST_HALF_SIZE
    add	r0, r2, r1
    ldr	r0, [r0, #0]
    lsl	r5, r0, #13
    lsr	r1, r5, #28
    ldr	r0, =CARD_LIST_HALF_SIZE
    mul	r0, r1
    add	r4, r0, r2
    ldr	r6, =0x000070C0
    add	r2, r4, r6
    ldr	r0, [r2, #0]
    lsl	r0, r0, #12
    lsr	r0, r0, #24
    lsl	r0, r0, #1
    movs	r6, #150
    lsl	r6, r6, #5
    add	r1, r4, r6
    add	r1, r1, r0
    ldrh	r1, [r1, #0]
    cmp	r3, r1
    bcs	.L_return
    ldr	r0, =CardListScreen
    ldr	r6, =CardListScreen_scroll_bar_entry
    add	r1, r0, r6
    ldrh	r0, [r1, #0]
    cmp	r0, r3
    beq	.L_return
    strh	r3, [r1, #0]
    lsr	r0, r5, #28
    lsl	r3, r3, #1
    ldr	r1, [r2, #0]
    lsl	r1, r1, #12
    lsr	r1, r1, #24
    lsl	r2, r1, #2
    add	r2, r2, r1
    lsl	r1, r2, #4
    sub	r1, r1, r2
    lsl	r1, r1, #5
    add	r3, r3, r1
    ldr	r2, =0x000012E8
    add	r1, r4, r2
    add	r1, r1, r3
    ldrh	r1, [r1, #0]
    bl	GetCardListCard
    lsl	r0, r0, #16
    lsr	r0, r0, #16
    bl	DrawScrollBarCardName
    movs	r0, #0
    bl	PlaySfx
.L_return:
    pop	{r4, r5, r6}
    pop	{r0}
    bx	r0
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
