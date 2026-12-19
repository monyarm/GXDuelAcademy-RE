.file "getCardListCard.S"
.thumb
GetCardListCard:
    add	r2, r1, #0
    lsl	r0, r0, #16
    lsr	r1, r0, #16
    cmp	r1, #1
    bhi	.L_skip
    ldr	r0, =CARD_LIST_HALF_SIZE
    mul	r1, r0
    ldr	r0, =CardListData
    add	r1, r1, r0
    cmp	r2, #0
    blt	.L_skip
    ldr	r3, =0x000070BE
    add	r0, r1, r3
    ldrh	r0, [r0, #0]
    cmp	r2, r0
    blt	.L_skip_2
.L_skip:
    movs	r0, #0
    b	.L_return
    .ltorg
.L_skip_2:
    lsl	r0, r2, #2
    add	r0, r1, r0
    ldrh	r0, [r0, #0]
    lsl	r0, r0, #21
    lsr	r0, r0, #21
.L_return:
    bx	lr
