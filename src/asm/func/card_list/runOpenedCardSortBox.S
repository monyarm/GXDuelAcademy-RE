.file "runOpenedCardSortBox.S"
.thumb
RunOpenedCardSortBox:
    push	{r4, r5, lr}
    ldr	r1, =CardListScreen
    ldr	r2, =CardListScreen_box_step
    add	r0, r1, r2
    ldrb	r0, [r0, #0]
    add	r2, r1, #0
    cmp	r0, #4
    bls	.L_skip
    b	.L_return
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
.L_case:
    bl	OpenCardListSortBox
    ldr	r1, =CardListScreen
    ldr	r3, =CardListScreen_box_frame
    add	r2, r1, r3
    movs	r0, #0
    strb	r0, [r2, #0]
    ldr	r4, =CardListScreen_box_step
    add	r1, r1, r4
    movs	r0, #1
    strb	r0, [r1, #0]
    movs	r0, #0
    bl	DrawSortOrderBox
    b	.L_return
    .ltorg
.L_case_2:
    ldr	r5, =CardListScreen_box_frame
    add	r3, r2, r5
    ldrb	r0, [r3, #0]
    add	r1, r0, #0
    cmp	r1, #8
    bls	.L_skip_2
    ldr	r1, =CardListScreen_box_step
    add	r0, r2, r1
    movs	r2, #0
    movs	r1, #2
    strb	r1, [r0, #0]
    strb	r2, [r3, #0]
.L_loop:
    bl	DrawOpenSortBox
    b	.L_return
    .ltorg
.L_skip_2:
    add	r0, #1
    strb	r0, [r3, #0]
    add	r0, r1, #0
    bl	DrawSortOrderBox
    b	.L_return
.L_case_3:
    ldr	r0, =SysState
    movs	r2, #164
    lsl	r2, r2, #1
    add	r4, r0, r2
    movs	r0, #32
    ldrh	r3, [r4, #0]
    and	r0, r3
    cmp	r0, #0
    beq	.L_skip_3
    bl	GetPreviousSortOrder
    ldr	r2, =CardListScreen
    ldr	r5, =CardListScreen_lower_menu_half
    add	r2, r2, r5
    movs	r1, #15
    and	r0, r1
    lsl	r0, r0, #2
    movs	r1, #61
    neg	r1, r1
    ldrb	r3, [r2, #0]
    and	r1, r3
    orr	r1, r0
    strb	r1, [r2, #0]
    lsl	r1, r1, #26
    lsr	r1, r1, #28
    movs	r0, #3
    bl	LoadListButton
    movs	r0, #0
    bl	PlaySfx
.L_skip_3:
    movs	r0, #16
    ldrh	r5, [r4, #0]
    and	r0, r5
    cmp	r0, #0
    beq	.L_skip_4
    bl	GetNextSortOrder
    ldr	r2, =CardListScreen
    ldr	r1, =CardListScreen_lower_menu_half
    add	r2, r2, r1
    movs	r1, #15
    and	r0, r1
    lsl	r0, r0, #2
    movs	r1, #61
    neg	r1, r1
    ldrb	r3, [r2, #0]
    and	r1, r3
    orr	r1, r0
    strb	r1, [r2, #0]
    lsl	r1, r1, #26
    lsr	r1, r1, #28
    movs	r0, #3
    bl	LoadListButton
    movs	r0, #0
    bl	PlaySfx
.L_skip_4:
    ldrh	r1, [r4, #0]
    ldr	r4, =0x00000101
    and	r4, r1
    cmp	r4, #0
    beq	.L_skip_5
    ldr	r2, =PackOpening
    ldr	r3, =CardListScreen
    ldr	r4, =CardListScreen_lower_menu_half
    add	r0, r3, r4
    ldr	r5, =PackOpening_single_pack
    add	r2, r2, r5
    movs	r1, #60
    ldrb	r0, [r0, #0]
    and	r1, r0
    movs	r0, #125
    neg	r0, r0
    ldrb	r4, [r2, #0]
    and	r0, r4
    orr	r0, r1
    movs	r1, #127
    and	r0, r1
    strb	r0, [r2, #0]
    ldr	r5, =CardListScreen_box_frame
    add	r1, r3, r5
    movs	r0, #0
    strb	r0, [r1, #0]
    ldr	r0, =CardListScreen_box_step
    add	r3, r3, r0
    b	.L_skip_6
    .ltorg
.L_skip_5:
    movs	r0, #128
    lsl	r0, r0, #2
    and	r0, r1
    lsl	r0, r0, #16
    lsr	r3, r0, #16
    cmp	r3, #0
    beq	.L_skip_7
    ldr	r2, =PackOpening
    ldr	r3, =CardListScreen
    ldr	r1, =CardListScreen_lower_menu_half
    add	r0, r3, r1
    ldr	r5, =PackOpening_single_pack
    add	r2, r2, r5
    movs	r1, #60
    ldrb	r0, [r0, #0]
    and	r1, r0
    movs	r0, #125
    neg	r0, r0
    ldrb	r5, [r2, #0]
    and	r0, r5
    orr	r0, r1
    movs	r1, #128
    orr	r0, r1
    strb	r0, [r2, #0]
    ldr	r1, =CardListScreen_box_frame
    add	r0, r3, r1
    strb	r4, [r0, #0]
    ldr	r2, =CardListScreen_box_step
    add	r3, r3, r2
.L_skip_6:
    movs	r0, #3
    strb	r0, [r3, #0]
    b	.L_loop
    .ltorg
.L_skip_7:
    movs	r0, #2
    and	r0, r1
    cmp	r0, #0
    bne	.L_skip_8
    b	.L_loop
.L_skip_8:
    ldr	r2, =PackOpening
    ldr	r4, =PackOpening_single_pack
    add	r2, r2, r4
    movs	r0, #125
    neg	r0, r0
    ldrb	r5, [r2, #0]
    and	r0, r5
    movs	r1, #48
    orr	r0, r1
    strb	r0, [r2, #0]
    ldr	r0, =CardListScreen
    ldr	r2, =CardListScreen_box_frame
    add	r1, r0, r2
    strb	r3, [r1, #0]
    ldr	r3, =CardListScreen_box_step
    add	r0, r0, r3
    movs	r1, #3
    strb	r1, [r0, #0]
    b	.L_loop
    .ltorg
.L_case_4:
    ldr	r5, =CardListScreen_box_frame
    add	r4, r2, r5
    ldrb	r0, [r4, #0]
    cmp	r0, #8
    bls	.L_skip_9
    movs	r0, #0
    strb	r0, [r4, #0]
    ldr	r3, =CardListScreen_box_step
    add	r1, r2, r3
    movs	r0, #4
    strb	r0, [r1, #0]
    b	.L_return
    .ltorg
.L_skip_9:
    movs	r0, #8
    ldrb	r5, [r4, #0]
    sub	r0, r0, r5
    bl	DrawSortOrderBox
    ldrb	r0, [r4, #0]
    add	r0, #1
    strb	r0, [r4, #0]
    b	.L_return
.L_case_5:
    ldr	r0, =PackOpening
    ldr	r1, =PackOpening_single_pack
    add	r4, r0, r1
    ldrb	r1, [r4, #0]
    lsl	r0, r1, #25
    lsr	r0, r0, #27
    cmp	r0, #11
    bls	.L_skip_10
    ldr	r0, [r4, #0]
    ldr	r1, =~PackOpening_list_step_MASK
    and	r0, r1
    movs	r1, #128
    lsl	r1, r1, #3
    orr	r0, r1
    str	r0, [r4, #0]
    movs	r0, #2
    bl	PlaySfx
    b	.L_skip_11
    .ltorg
.L_skip_10:
    ldr	r0, =CardListScreen
    ldr	r2, =CardListScreen_lower_menu_half
    add	r0, r0, r2
    ldrb	r0, [r0, #0]
    lsl	r0, r0, #26
    lsr	r0, r0, #28
    lsl	r1, r1, #24
    lsr	r1, r1, #31
    bl	SortShownList
    ldr	r0, =CardListData
    ldr	r3, =CardListData_lists + CardListHalf_chosen
    add	r0, r0, r3
    ldrh	r0, [r0, #0]
    lsl	r0, r0, #20
    lsr	r0, r0, #20
    bl	DrawCountOfRow
    bl	DarkenOtherRows
    ldr	r0, [r4, #0]
    ldr	r1, =~PackOpening_list_step_MASK
    and	r0, r1
    str	r0, [r4, #0]
    movs	r0, #1
    bl	PlaySfx
.L_skip_11:
    ldr	r0, =CardListScreen
    ldr	r4, =CardListScreen_box_step
    add	r0, r0, r4
    movs	r1, #0
    strb	r1, [r0, #0]
.L_return:
    pop	{r4, r5}
    pop	{r0}
    bx	r0
    .ltorg
