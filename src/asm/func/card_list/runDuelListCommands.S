.file "runDuelListCommands.S"
.thumb
RunDuelListCommands:
    push	{r4, r5, r6, r7, lr}
    mov	r7, sl
    mov	r6, r9
    mov	r5, r8
    push	{r5, r6, r7}
    sub	sp, #8
    movs	r0, #0
    mov	sl, r0
    ldr	r0, =CardListQueue
    ldrh	r1, [r0, #0]
    lsl	r3, r1, #21
    ldr	r1, [r0, #0]
    lsl	r1, r1, #13
    lsr	r2, r3, #24
    lsr	r1, r1, #24
    add	r4, r0, #0
    cmp	r2, r1
    bne	.L_skip
    b	.L_skip_2
.L_skip:
    ldr	r0, =CardListScreen
    ldr	r2, =CardListScreen_card_motion
    add	r1, r0, r2
    mov	r8, r0
    ldrh	r1, [r1, #0]
    cmp	r1, #1
    bls	.L_skip_3
    b	.L_skip_2
.L_skip_3:
    ldr	r1, =CardListScreen_text_box_shown
    add	r1, r8
    movs	r0, #1
    ldrb	r1, [r1, #0]
    and	r0, r1
    cmp	r0, #0
    beq	.L_skip_4
    b	.L_skip_2
.L_skip_4:
    movs	r0, #2
    ldrb	r7, [r4, #0]
    and	r0, r7
    cmp	r0, #0
    beq	.L_skip_5
    b	.L_skip_2
.L_skip_5:
    lsr	r0, r3, #24
    lsl	r0, r0, #3
    add	r0, r0, r4
    ldrb	r6, [r0, #4]
    lsr	r0, r3, #24
    lsl	r0, r0, #3
    add	r0, r0, r4
    ldrh	r5, [r0, #6]
    lsr	r0, r3, #24
    lsl	r0, r0, #3
    add	r0, r0, r4
    ldrh	r7, [r0, #8]
    lsr	r1, r3, #24
    lsl	r1, r1, #3
    add	r1, r1, r4
    lsr	r0, r3, #24
    lsl	r0, r0, #3
    add	r0, r0, r4
    ldrh	r0, [r0, #8]
    lsl	r2, r0, #16
    ldrh	r1, [r1, #6]
    orr	r2, r1
    cmp	r6, #43
    bls	.L_skip_6
    b	.L_case_5
.L_skip_6:
    lsl	r0, r6, #2
    ldr	r1, =.L_jumptable
    add	r0, r0, r1
    ldr	r0, [r0, #0]
    mov	pc, r0
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_jumptable:
    .word .L_case
    .word .L_case_2
    .word .L_case_3
    .word .L_case_4
    .word .L_case_5
    .word .L_case_6
    .word .L_case_7
    .word .L_case_5
    .word .L_case_5
    .word .L_case_5
    .word .L_case_5
    .word .L_case_5
    .word .L_case_8
    .word .L_case_9
    .word .L_case_10
    .word .L_case_11
    .word .L_case_12
    .word .L_case_13
    .word .L_case_14
    .word .L_case_15
    .word .L_case_16
    .word .L_case_17
    .word .L_case_18
    .word .L_case_5
    .word .L_case_5
    .word .L_case_5
    .word .L_case_5
    .word .L_case_19
    .word .L_case_20
    .word .L_case_21
    .word .L_case_5
    .word .L_case_5
    .word .L_case_5
    .word .L_case_5
    .word .L_case_5
    .word .L_case_22
    .word .L_case_23
    .word .L_case_24
    .word .L_case_25
    .word .L_case_26
    .word .L_case_27
    .word .L_case_28
    .word .L_case_29
    .word .L_case_30
.L_case:
    movs	r0, #130
    lsl	r0, r0, #1
    add	r4, r4, r0
    ldrb	r0, [r4, #0]
    cmp	r0, #0
    beq	.L_skip_7
    cmp	r0, #1
    beq	.L_skip_8
    b	.L_case_5
.L_skip_7:
    bl	LoadCardListScreen
    ldr	r0, =CardListParams
    movs	r1, #1
    ldrb	r2, [r0, #0]
    orr	r1, r2
    strb	r1, [r0, #0]
    ldrb	r0, [r4, #0]
    add	r0, #1
    strb	r0, [r4, #0]
.L_skip_2:
    movs	r0, #0
    b	.L_skip_9
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_8:
    bl	FadeInCardList
    b	.L_skip_10
.L_case_2:
    bl	StartChoosingGroup
    movs	r0, #1
    bl	DrawListPrompt
    b	.L_case_5
.L_case_6:
    bl	StartChoosingCard
    movs	r0, #0
    bl	DrawListPrompt
    b	.L_case_5
.L_case_7:
    ldr	r3, =0x00001804
    mov	r4, r8
    add	r6, r4, r3
    ldr	r2, [r6, #0]
    lsl	r2, r2, #14
    lsr	r1, r2, #20
    ldr	r0, =0x00001806
    add	r0, r8
    ldrh	r7, [r0, #0]
    lsr	r0, r7, #2
    lsl	r0, r0, #24
    lsr	r0, r0, #24
    add	r4, r1, r0
    ldr	r1, =CardListData
    ldr	r7, =CardListHalf_chosen
    add	r0, r1, r7
    ldrh	r0, [r0, #0]
    lsl	r0, r0, #20
    lsr	r0, r0, #20
    str	r0, [sp, #0]
    lsr	r2, r2, #20
    str	r2, [sp, #4]
    ldr	r0, =2 * CARD_LIST_HALF_SIZE
    add	r1, r1, r0
    ldr	r0, [r1, #0]
    lsl	r0, r0, #13
    lsr	r0, r0, #28
    lsl	r0, r0, #2
    add	r0, r8
    add	r0, r0, r3
    ldrb	r0, [r0, #0]
    lsl	r0, r0, #26
    cmp	r0, #0
    blt	.L_skip_11
    b	.L_skip_12
.L_skip_11:
    ldr	r0, =CardListScreen_no_groups
    add	r0, r8
    movs	r1, #30
    ldrb	r0, [r0, #0]
    and	r1, r0
    cmp	r1, #2
    beq	.L_skip_13
    cmp	r1, #6
    bne	.L_skip_14
    add	r0, r4, #0
    movs	r1, #9
    b	.L_skip_15
    .ltorg
.L_skip_14:
    add	r0, r4, #0
    movs	r1, #14
    b	.L_skip_15
.L_skip_13:
    add	r0, r4, #0
    movs	r1, #7
.L_skip_15:
    bl	__divsi3
    lsl	r0, r0, #16
    lsr	r0, r0, #16
    mov	r9, r0
    ldr	r0, =CardListScreen_no_groups
    add	r0, r8
    movs	r1, #30
    ldrb	r0, [r0, #0]
    and	r1, r0
    cmp	r1, #2
    beq	.L_skip_17
    cmp	r1, #6
    bne	.L_skip_18
    add	r0, r5, #0
    movs	r1, #9
    b	.L_skip_19
    .ltorg
.L_skip_18:
    add	r0, r5, #0
    movs	r1, #14
    b	.L_skip_19
.L_skip_17:
    add	r0, r5, #0
    movs	r1, #7
.L_skip_19:
    bl	__divsi3
    lsl	r0, r0, #16
    lsr	r0, r0, #16
    add	r7, r0, #0
    ldr	r0, =CardListScreen_no_groups
    add	r0, r8
    movs	r3, #30
    ldrb	r0, [r0, #0]
    and	r3, r0
    cmp	r3, #2
    beq	.L_skip_20
    cmp	r3, #6
    bne	.L_skip_21
    add	r0, r4, #0
    movs	r1, #9
    b	.L_skip_22
    .ltorg
.L_skip_21:
    add	r0, r4, #0
    movs	r1, #14
    b	.L_skip_22
.L_skip_20:
    add	r0, r4, #0
    movs	r1, #7
.L_skip_22:
    bl	__modsi3
    lsl	r0, r0, #16
    lsr	r0, r0, #16
    add	r6, r0, #0
    ldr	r0, =CardListScreen
    ldr	r1, =CardListScreen_no_groups
    add	r0, r0, r1
    movs	r1, #30
    ldrb	r0, [r0, #0]
    and	r1, r0
    cmp	r1, #2
    beq	.L_skip_23
    cmp	r1, #6
    bne	.L_skip_24
    add	r0, r5, #0
    movs	r1, #9
    b	.L_skip_25
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_24:
    add	r0, r5, #0
    movs	r1, #14
    b	.L_skip_25
.L_skip_23:
    add	r0, r5, #0
    movs	r1, #7
.L_skip_25:
    bl	__modsi3
    lsl	r0, r0, #16
    lsr	r4, r0, #16
    cmp	r9, r7
    bls	.L_skip_26
    bl	F_080AEC28
    cmp	r0, #0
    beq	.L_skip_27
    mov	r0, r9
    sub	r0, #1
    cmp	r7, r0
    blt	.L_skip_28
    cmp	r6, r4
    beq	.L_skip_27
    b	.L_skip_29
.L_skip_26:
    cmp	r9, r7
    bcs	.L_skip_30
    bl	F_080AEE08
    cmp	r0, #0
    beq	.L_skip_27
    mov	r0, r9
    add	r0, #1
    cmp	r7, r0
    bgt	.L_skip_31
    cmp	r6, r4
    beq	.L_skip_27
    movs	r0, #1
    mov	sl, r0
    b	.L_skip_27
.L_skip_30:
    cmp	r6, r4
    bls	.L_skip_32
    bl	MoveCardListCursorLeft
    cmp	r0, #0
    beq	.L_skip_27
    sub	r0, r6, #1
    cmp	r4, r0
    bge	.L_skip_27
    movs	r1, #1
    mov	sl, r1
    b	.L_skip_27
.L_skip_32:
    cmp	r6, r4
    bcs	.L_skip_27
    bl	MoveCardListCursorRight
    cmp	r0, #0
    beq	.L_skip_27
    add	r0, r6, #1
    cmp	r4, r0
    ble	.L_skip_27
.L_skip_28:
    movs	r2, #1
    mov	sl, r2
    b	.L_skip_27
.L_skip_12:
    movs	r0, #1
    ldrb	r6, [r6, #0]
    and	r0, r6
    cmp	r0, #0
    beq	.L_skip_33
    b	.L_skip_2
.L_skip_33:
    cmp	r5, r4
    bcs	.L_skip_34
    bl	MoveCardListCursorUp
    cmp	r0, #0
    beq	.L_skip_27
    sub	r0, r4, #1
    cmp	r5, r0
    bge	.L_skip_27
.L_skip_29:
    movs	r4, #1
    mov	sl, r4
    b	.L_skip_27
.L_skip_34:
    cmp	r5, r4
    bls	.L_skip_27
    bl	MoveCardListCursorDown
    cmp	r0, #0
    beq	.L_skip_27
    add	r0, r4, #1
    cmp	r5, r0
    ble	.L_skip_27
.L_skip_31:
    movs	r7, #1
    mov	sl, r7
.L_skip_27:
    ldr	r0, =CardListScreen
    ldr	r1, =CardListScreen_scroll
    add	r0, r0, r1
    ldr	r0, [r0, #0]
    lsl	r0, r0, #14
    lsr	r0, r0, #20
    ldr	r2, [sp, #4]
    cmp	r2, r0
    beq	.L_skip_35
    ldr	r1, =CardListParams
    movs	r0, #1
    ldrb	r4, [r1, #0]
    orr	r0, r4
    strb	r0, [r1, #0]
.L_skip_35:
    ldr	r0, [sp, #0]
    bl	F_08085D34
    mov	r7, sl
    cmp	r7, #0
    bne	.L_skip_36
    b	.L_case_5
.L_skip_36:
    b	.L_skip_2
    .ltorg
.L_case_3:
    ldr	r1, =CardListParams
    movs	r0, #1
    ldrb	r2, [r1, #0]
    orr	r0, r2
    strb	r0, [r1, #0]
    add	r0, r5, #0
    bl	ShowCardListGroup
    b	.L_case_5
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_case_4:
    ldr	r1, =CardListParams
    movs	r0, #1
    ldrb	r4, [r1, #0]
    orr	r0, r4
    strb	r0, [r1, #0]
    ldr	r0, =0x00007FFF
    and	r0, r5
    lsr	r1, r5, #15
    bl	SortShownList
    b	.L_case_5
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_case_15:
    bl	OpenDuelListMenu
    b	.L_skip_10
.L_case_16:
    add	r0, r5, #0
    bl	ChooseListMenuEntry
    b	.L_case_5
.L_case_17:
    add	r0, r5, #0
    bl	RunDuelListMenuEntry
    b	.L_case_5
.L_case_18:
    bl	CloseListMenu
    b	.L_skip_10
.L_case_8:
    ldr	r2, =CardListScreen_rows_blended
    add	r2, r8
    movs	r0, #63
    neg	r0, r0
    ldrb	r7, [r2, #0]
    and	r0, r7
    movs	r1, #6
    orr	r0, r1
    strb	r0, [r2, #0]
    movs	r0, #4
    bl	SetCardMotion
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
    ldrh	r4, [r2, #0]
    and	r0, r4
    strh	r0, [r2, #0]
    b	.L_skip_37
    .ltorg
.L_case_9:
    bl	OpenCardDescriptionPopup
    b	.L_skip_10
.L_case_10:
    ldr	r0, =CardListScreen_text_line
    add	r0, r8
    ldrh	r4, [r0, #0]
    cmp	r5, r4
    bcs	.L_skip_38
    bl	ScrollCardTextUp
    b	.L_skip_39
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_38:
    cmp	r5, r4
    bhi	.L_skip_40
    b	.L_case_5
.L_skip_40:
    bl	ScrollCardTextDown
    b	.L_skip_41
.L_case_11:
    bl	CloseCardDescriptionPopup
    b	.L_skip_10
.L_case_12:
    bl	OpenListScrollBar
    b	.L_case_5
.L_case_13:
    add	r0, r5, #0
    bl	MoveListScrollBar
    b	.L_case_5
.L_case_14:
    ldr	r0, =CardListData
    ldr	r7, =CardListHalf_chosen
    add	r0, r0, r7
    ldrh	r0, [r0, #0]
    lsl	r0, r0, #20
    lsr	r0, r0, #20
    str	r0, [sp, #0]
    ldr	r1, =CardListParams
    movs	r0, #1
    ldrb	r2, [r1, #0]
    orr	r0, r2
    strb	r0, [r1, #0]
    add	r0, r5, #0
    bl	CloseListScrollBar
    ldr	r0, [sp, #0]
    bl	F_08085D34
.L_skip_37:
    movs	r0, #1
    bl	PlaySfx
    b	.L_case_5
    .ltorg
.L_case_19:
    bl	OpenSortBox
    b	.L_skip_10
.L_case_20:
    add	r0, r5, #0
    bl	SortListInChosenOrder
    b	.L_case_5
.L_case_21:
    bl	CloseSortBox
    b	.L_skip_10
.L_case_26:
    ldr	r1, =CardListParams
    movs	r0, #1
    ldrb	r4, [r1, #0]
    orr	r0, r4
    strb	r0, [r1, #0]
    lsl	r0, r5, #2
    ldr	r1, =CardListData
    add	r0, r0, r1
    bl	ToggleCardListChoice
    b	.L_case_5
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_case_27:
    ldr	r1, =CardListParams
    movs	r0, #1
    ldrb	r7, [r1, #0]
    orr	r0, r7
    strb	r0, [r1, #0]
    ldr	r0, =CardListScreen_scroll
    add	r0, r8
    ldr	r1, [r0, #0]
    lsl	r1, r1, #14
    lsr	r1, r1, #20
    ldr	r0, =0x00001806
    add	r0, r8
    ldrh	r2, [r0, #0]
    lsr	r0, r2, #2
    lsl	r0, r0, #24
    lsr	r0, r0, #24
    add	r4, r1, r0
    cmp	r5, r4
    bcs	.L_skip_42
    movs	r0, #0
    bl	MoveChosenEntry
.L_skip_39:
    cmp	r0, #0
    beq	.L_case_5
    sub	r0, r4, #1
    cmp	r5, r0
    bge	.L_case_5
    b	.L_skip_2
    .ltorg
.L_skip_42:
    cmp	r5, r4
    bls	.L_case_5
.L_skip_16:
    movs	r0, #1
    bl	MoveChosenEntry
.L_skip_41:
    cmp	r0, #0
    beq	.L_case_5
    add	r0, r4, #1
    cmp	r5, r0
    ble	.L_case_5
    b	.L_skip_2
.L_case_28:
    add	r0, r5, #0
    movs	r1, #1
    bl	ChangeEntryCounters
    b	.L_case_5
.L_case_29:
    add	r0, r5, #0
    movs	r1, #0
    bl	ChangeEntryCounters
    b	.L_case_5
.L_case_22:
    ldr	r1, =CardListParams
    ldrh	r4, [r1, #8]
    lsl	r0, r4, #20
    lsr	r0, r0, #20
    cmp	r0, #2
    beq	.L_skip_43
    cmp	r0, #2
    bgt	.L_skip_44
    cmp	r0, #0
    beq	.L_skip_43
    b	.L_skip_45
    .ltorg
.L_skip_44:
    cmp	r0, #4
    bne	.L_skip_45
.L_skip_43:
    ldr	r0, =0xFFFFF801
    ldrh	r7, [r1, #0]
    and	r0, r7
    strh	r0, [r1, #0]
    movs	r0, #2
    bl	PlaySfx
.L_case_23:
    movs	r0, #1
    b	.L_skip_9
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_45:
    movs	r0, #1
    bl	DrawListPrompt
    movs	r0, #3
    bl	PlaySfx
    b	.L_case_5
.L_case_30:
    ldr	r0, =DuelState
    movs	r1, #32
    ldrb	r2, [r0, #31]
    orr	r1, r2
    strb	r1, [r0, #31]
    ldrh	r3, [r4, #0]
    lsl	r0, r3, #21
    lsr	r0, r0, #24
    add	r2, r0, #1
    add	r1, r2, #0
    asr	r1, r1, #5
    lsl	r1, r1, #5
    sub	r1, r2, r1
    movs	r0, #255
    and	r1, r0
    lsl	r1, r1, #3
    ldr	r0, =0xFFFFF807
    and	r0, r3
    orr	r0, r1
    strh	r0, [r4, #0]
    movs	r7, #130
    lsl	r7, r7, #1
    add	r1, r4, r7
    movs	r0, #0
    strb	r0, [r1, #0]
    b	.L_case_23
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_case_24:
    movs	r0, #2
    add	r1, r2, #0
    bl	StartTutorial
    b	.L_case_5
.L_case_25:
    add	r0, r5, #0
    add	r1, r7, #0
    bl	ShowTutorialHand
.L_skip_10:
    cmp	r0, #0
    bne	.L_case_5
    b	.L_skip_2
.L_case_5:
    ldr	r3, =CardListQueue
    ldrh	r4, [r3, #0]
    lsl	r0, r4, #21
    lsr	r0, r0, #24
    add	r2, r0, #1
    add	r1, r2, #0
    asr	r1, r1, #5
    lsl	r1, r1, #5
    sub	r1, r2, r1
    movs	r0, #255
    and	r1, r0
    lsl	r1, r1, #3
    ldr	r0, =0xFFFFF807
    and	r0, r4
    orr	r0, r1
    strh	r0, [r3, #0]
    movs	r0, #130
    lsl	r0, r0, #1
    add	r1, r3, r0
    movs	r0, #0
    strb	r0, [r1, #0]
.L_skip_9:
    add	sp, #8
    pop	{r3, r4, r5}
    mov	r8, r3
    mov	r9, r4
    mov	sl, r5
    pop	{r4, r5, r6, r7}
    pop	{r1}
    bx	r1
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
