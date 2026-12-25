.file "runListMenuEntry.S"
.thumb
RunListMenuEntry:
    push	{r4, r5, r6, lr}
    lsl	r0, r0, #16
    lsr	r0, r0, #16
    movs	r4, #1
    cmp	r0, #13
    bls	.L_skip
    b	.L_case_3
.L_skip:
    lsl	r0, r0, #2
    ldr	r1, =.L_jumptable
    add	r0, r0, r1
    ldr	r0, [r0, #0]
    mov	pc, r0
    .ltorg
.L_jumptable:
    .word .L_case
    .word .L_case_2
    .word .L_case_3
    .word .L_case_4
    .word .L_case_5
    .word .L_case_6
    .word .L_case_7
    .word .L_case_8
    .word .L_case_9
    .word .L_case_10
    .word .L_case_11
    .word .L_case_12
    .word .L_case_13
    .word .L_case_14
.L_case:
    ldr	r2, =CardListScreen
    ldr	r0, =CardListScreen_related_shown
    add	r1, r2, r0
    movs	r6, #1
    add	r0, r6, #0
    ldrb	r1, [r1, #0]
    and	r0, r1
    cmp	r0, #0
    beq	.L_skip_2
    ldr	r1, =0x00001821
    add	r0, r2, r1
    ldrb	r0, [r0, #0]
    lsr	r5, r0, #7
    ldr	r3, =CardListData
    ldr	r2, =2 * CARD_LIST_HALF_SIZE
    add	r0, r3, r2
    ldr	r1, [r0, #0]
    lsl	r1, r1, #13
    lsr	r4, r1, #28
    add	r4, #1
    and	r4, r6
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
    add	r2, r0, #0
    add	r0, r5, #0
    add	r1, r4, #0
    bl	OpenRelatedCards
    cmp	r0, #0
    bne	.L_skip_2
    movs	r4, #3
    b	.L_case_3
    .ltorg
.L_skip_2:
    ldr	r6, =CardListScreen
    ldr	r4, =CardListScreen_rows_blended
    add	r1, r6, r4
    movs	r0, #62
    ldrb	r1, [r1, #0]
    and	r0, r1
    cmp	r0, #32
    bne	.L_skip_3
    b	.L_return
.L_skip_3:
    ldr	r1, =0x00001821
    add	r0, r6, r1
    ldrb	r0, [r0, #0]
    lsr	r5, r0, #7
    ldr	r3, =CardListData
    ldr	r2, =2 * CARD_LIST_HALF_SIZE
    add	r0, r3, r2
    ldr	r1, [r0, #0]
    lsl	r1, r1, #13
    lsr	r4, r1, #28
    add	r4, #1
    movs	r0, #1
    and	r4, r0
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
    add	r2, r0, #0
    lsl	r2, r2, #16
    lsr	r2, r2, #16
    add	r0, r5, #0
    add	r1, r4, #0
    bl	MoveCardToOtherList
    lsl	r0, r0, #16
    cmp	r0, #0
    bne	.L_skip_4
    ldr	r4, =CardListScreen_text_box_shown
    add	r1, r6, r4
    movs	r0, #9
    neg	r0, r0
    ldrb	r2, [r1, #0]
    and	r0, r2
    strb	r0, [r1, #0]
    movs	r4, #3
    b	.L_case_3
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_4:
    movs	r4, #5
    b	.L_case_3
.L_case_5:
    movs	r0, #27
    movs	r1, #0
    b	.L_skip_5
.L_case_6:
    bl	ToggleListPictures
    b	.L_case_3
.L_case_7:
    ldr	r3, =CardListData
    ldr	r1, =2 * CARD_LIST_HALF_SIZE
    add	r0, r3, r1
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
    add	r2, r0, #0
    lsl	r2, r2, #16
    lsr	r2, r2, #16
    movs	r0, #0
    movs	r1, #1
    bl	MoveCardToOtherList
    ldr	r0, =CardListScreen
    ldr	r1, =CardListScreen_card_motion
    add	r0, r0, r1
    movs	r1, #0
    strh	r1, [r0, #0]
    movs	r0, #36
    b	.L_skip_5
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_case_4:
    movs	r0, #1
    movs	r1, #0
    b	.L_skip_5
.L_case_8:
    movs	r0, #30
    movs	r1, #0
    b	.L_skip_5
.L_case_2:
    ldr	r3, =CardListQueue
    ldrh	r2, [r3, #0]
    lsl	r0, r2, #21
    lsr	r1, r0, #24
    add	r2, r1, #1
    add	r0, r2, #0
    asr	r0, r0, #5
    lsl	r0, r0, #5
    sub	r0, r2, r0
    lsl	r0, r0, #16
    lsr	r0, r0, #16
    movs	r1, #255
    and	r0, r1
    lsl	r0, r0, #11
    ldr	r1, [r3, #0]
    ldr	r2, =0xFFF807FF
    and	r1, r2
    orr	r1, r0
    str	r1, [r3, #0]
    movs	r0, #1
    ldrb	r1, [r3, #0]
    orr	r0, r1
    strb	r0, [r3, #0]
    ldr	r0, =CardListScreen
    ldr	r2, =CardListScreen_related_shown
    add	r0, r0, r2
    ldrb	r0, [r0, #0]
    lsl	r1, r0, #26
    lsr	r1, r1, #28
    movs	r0, #34
    b	.L_skip_5
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_case_9:
    movs	r0, #4
    bl	SetCardMotion
    ldr	r3, =CardListQueue
    ldrh	r1, [r3, #0]
    lsl	r0, r1, #21
    lsr	r1, r0, #24
    add	r2, r1, #1
    add	r0, r2, #0
    asr	r0, r0, #5
    lsl	r0, r0, #5
    sub	r0, r2, r0
    lsl	r0, r0, #16
    lsr	r0, r0, #16
    movs	r1, #255
    and	r0, r1
    lsl	r0, r0, #11
    ldr	r1, [r3, #0]
    ldr	r2, =0xFFF807FF
    and	r1, r2
    orr	r1, r0
    str	r1, [r3, #0]
    movs	r0, #1
    ldrb	r2, [r3, #0]
    orr	r0, r2
    strb	r0, [r3, #0]
    ldr	r0, =CardListData
    ldr	r1, =0x0000E18A
    add	r0, r0, r1
    ldrb	r0, [r0, #0]
    lsl	r1, r0, #25
    lsr	r1, r1, #28
    movs	r0, #11
.L_skip_5:
    movs	r2, #0
    movs	r3, #0
    bl	PushCardListCommand
    b	.L_case_3
    .ltorg
.L_case_10:
    ldr	r2, =CardListScreen
    ldr	r0, =CardListScreen_rows_blended
    add	r2, r2, r0
    movs	r0, #63
    neg	r0, r0
    ldrb	r1, [r2, #0]
    and	r0, r1
    movs	r1, #28
    orr	r0, r1
    strb	r0, [r2, #0]
    b	.L_skip_6
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_case_11:
    ldr	r2, =CardListScreen
    ldr	r0, =CardListScreen_rows_blended
    add	r2, r2, r0
    movs	r0, #63
    neg	r0, r0
    ldrb	r1, [r2, #0]
    and	r0, r1
    movs	r1, #26
    orr	r0, r1
    strb	r0, [r2, #0]
    b	.L_skip_6
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_case_12:
    ldr	r2, =CardListScreen
    ldr	r0, =CardListScreen_rows_blended
    add	r2, r2, r0
    movs	r0, #63
    neg	r0, r0
    ldrb	r1, [r2, #0]
    and	r0, r1
    movs	r1, #30
    orr	r0, r1
    strb	r0, [r2, #0]
    b	.L_skip_6
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_case_13:
    ldr	r2, =CardListScreen
    ldr	r0, =CardListScreen_rows_blended
    add	r2, r2, r0
    movs	r0, #63
    neg	r0, r0
    ldrb	r1, [r2, #0]
    and	r0, r1
    movs	r1, #20
    orr	r0, r1
    strb	r0, [r2, #0]
    movs	r0, #4
    bl	SetCardMotion
.L_skip_6:
    ldr	r2, =CardListQueue
    movs	r0, #2
    ldrb	r1, [r2, #0]
    orr	r0, r1
    strb	r0, [r2, #0]
    ldr	r0, [r2, #0]
    ldr	r1, =0xFFF807FF
    and	r0, r1
    str	r0, [r2, #0]
    ldr	r0, =0xFFFFF807
    ldrh	r1, [r2, #0]
    and	r0, r1
    strh	r0, [r2, #0]
    b	.L_case_3
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_case_14:
    .hword 0x4811
    ldr	r2, =0x00001822
    add	r0, r0, r2
    ldrb	r3, [r0, #0]
    movs	r0, #64
    and	r0, r3
    cmp	r0, #0
    beq	.L_skip_7
    ldr	r2, =CardListData
    lsl	r3, r3, #26
    ldr	r4, =0x0000E18A
    add	r2, r2, r4
    lsr	r1, r3, #28
    lsl	r1, r1, #3
    movs	r0, #121
    neg	r0, r0
    ldrb	r4, [r2, #0]
    and	r0, r4
    orr	r0, r1
    strb	r0, [r2, #0]
    ldr	r1, =SaveData
    lsr	r3, r3, #28
    lsl	r3, r3, #1
    movs	r0, #63
    neg	r0, r0
    ldrb	r2, [r1, #1]
    and	r0, r2
    orr	r0, r3
    strb	r0, [r1, #1]
.L_skip_7:
    movs	r0, #35
    movs	r1, #0
    movs	r2, #0
    movs	r3, #0
    bl	PushCardListCommand
    b	.L_return
    add	r2, pc, #640
    lsl	r0, r0, #8
    .ltorg
.L_case_3:
    add	r0, r4, #0
    bl	PlaySfx
.L_return:
    pop	{r4, r5, r6}
    pop	{r0}
    bx	r0
