.file "runDeckListCommands.S"
.thumb
RunDeckListCommands:
    push	{r4, r5, r6, r7, lr}
    mov	r7, r8
    push	{r7}
    ldr	r0, =CardListQueue
    ldrh	r1, [r0, #0]
    lsl	r3, r1, #21
    ldr	r1, [r0, #0]
    lsl	r1, r1, #13
    lsr	r2, r3, #24
    lsr	r1, r1, #24
    add	r5, r0, #0
    cmp	r2, r1
    bne	.L_skip
    b	.L_skip_2
.L_skip:
    ldr	r0, =CardListScreen
    ldr	r2, =CardListScreen_card_motion
    add	r1, r0, r2
    add	r7, r0, #0
    ldrh	r1, [r1, #0]
    cmp	r1, #1
    bls	.L_skip_3
    b	.L_skip_2
.L_skip_3:
    ldr	r0, =0x000018EE
    add	r1, r7, r0
    movs	r0, #1
    ldrb	r1, [r1, #0]
    and	r0, r1
    cmp	r0, #0
    beq	.L_skip_4
    b	.L_skip_2
.L_skip_4:
    movs	r0, #2
    ldrb	r1, [r5, #0]
    and	r0, r1
    cmp	r0, #0
    beq	.L_skip_5
    b	.L_skip_2
.L_skip_5:
    lsr	r0, r3, #24
    lsl	r0, r0, #3
    add	r0, r0, r5
    ldrb	r0, [r0, #4]
    mov	r8, r0
    lsr	r0, r3, #24
    lsl	r0, r0, #3
    add	r0, r0, r5
    ldrh	r4, [r0, #6]
    lsr	r0, r3, #24
    lsl	r0, r0, #3
    add	r0, r0, r5
    ldrh	r0, [r0, #8]
    mov	ip, r0
    lsr	r0, r3, #24
    lsl	r0, r0, #3
    add	r0, r0, r5
    ldrh	r6, [r0, #10]
    lsr	r1, r3, #24
    lsl	r1, r1, #3
    add	r1, r1, r5
    lsr	r0, r3, #24
    lsl	r0, r0, #3
    add	r0, r0, r5
    ldrh	r0, [r0, #8]
    lsl	r2, r0, #16
    ldrh	r1, [r1, #6]
    orr	r2, r1
    mov	r3, r8
    cmp	r3, #38
    bls	.L_skip_6
    b	.L_skip_7
.L_skip_6:
    lsl	r0, r3, #2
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
    .word .L_case_19
    .word .L_case_20
    .word .L_case_21
    .word .L_case_22
    .word .L_case_23
    .word .L_case_24
    .word .L_case_25
    .word .L_case_26
    .word .L_case_27
    .word .L_case_28
    .word .L_case_29
    .word .L_case_30
    .word .L_case_31
    .word .L_case_32
    .word .L_case_33
    .word .L_case_34
    .word .L_case_35
    .word .L_case_36
    .word .L_case_37
    .word .L_case_38
    .word .L_case_39
.L_case:
    movs	r0, #130
    lsl	r0, r0, #1
    add	r4, r5, r0
    ldrb	r0, [r4, #0]
    cmp	r0, #0
    beq	.L_skip_8
    cmp	r0, #1
    beq	.L_skip_9
    b	.L_skip_7
.L_skip_8:
    bl	LoadCardListScreen
    ldrb	r0, [r4, #0]
    add	r0, #1
    strb	r0, [r4, #0]
.L_skip_2:
    movs	r0, #0
    b	.L_return
.L_skip_9:
    bl	FadeInCardList
    b	.L_skip_10
.L_case_2:
    bl	StartChoosingGroup
    b	.L_skip_7
.L_case_6:
    bl	StartChoosingCard
    b	.L_skip_7
.L_case_7:
    ldr	r0, =CardListData
    ldr	r1, =2 * CARD_LIST_HALF_SIZE
    add	r0, r0, r1
    ldr	r0, [r0, #0]
    lsl	r3, r0, #13
    lsr	r0, r3, #28
    lsl	r0, r0, #2
    add	r0, r0, r7
    ldr	r2, =0x00001804
    add	r0, r0, r2
    ldr	r1, [r0, #0]
    lsl	r1, r1, #14
    lsr	r1, r1, #20
    lsr	r0, r3, #28
    lsl	r0, r0, #2
    add	r0, r0, r7
    ldr	r5, =0x00001806
    add	r0, r0, r5
    ldrh	r5, [r0, #0]
    lsr	r0, r5, #2
    lsl	r0, r0, #24
    lsr	r0, r0, #24
    add	r5, r1, r0
    lsr	r0, r3, #28
    lsl	r0, r0, #2
    add	r0, r0, r7
    add	r0, r0, r2
    ldrb	r0, [r0, #0]
    lsl	r0, r0, #26
    cmp	r0, #0
    blt	.L_skip_11
    b	.L_skip_12
.L_skip_11:
    ldr	r1, =0x0000180C
    add	r0, r7, r1
    movs	r1, #30
    ldrb	r0, [r0, #0]
    and	r1, r0
    cmp	r1, #2
    beq	.L_skip_13
    cmp	r1, #6
    bne	.L_skip_14
    add	r0, r5, #0
    movs	r1, #9
    b	.L_skip_15
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_14:
    add	r0, r5, #0
    movs	r1, #14
    b	.L_skip_15
.L_skip_13:
    add	r0, r5, #0
    movs	r1, #7
.L_skip_15:
    bl	__divsi3
    lsl	r0, r0, #16
    lsr	r0, r0, #16
    mov	r8, r0
    ldr	r2, =0x0000180C
    add	r0, r7, r2
    movs	r1, #30
    ldrb	r0, [r0, #0]
    and	r1, r0
    cmp	r1, #2
    beq	.L_skip_17
    cmp	r1, #6
    bne	.L_skip_18
    add	r0, r4, #0
    movs	r1, #9
    b	.L_skip_19
    .ltorg
.L_skip_18:
    add	r0, r4, #0
    movs	r1, #14
    b	.L_skip_19
.L_skip_17:
    add	r0, r4, #0
    movs	r1, #7
.L_skip_19:
    bl	__divsi3
    lsl	r0, r0, #16
    lsr	r0, r0, #16
    add	r6, r0, #0
    ldr	r3, =0x0000180C
    add	r0, r7, r3
    movs	r1, #30
    ldrb	r0, [r0, #0]
    and	r1, r0
    cmp	r1, #2
    beq	.L_skip_20
    cmp	r1, #6
    bne	.L_skip_21
    add	r0, r5, #0
    movs	r1, #9
    b	.L_skip_22
    .ltorg
.L_skip_21:
    add	r0, r5, #0
    movs	r1, #14
    b	.L_skip_22
.L_skip_20:
    add	r0, r5, #0
    movs	r1, #7
.L_skip_22:
    bl	__modsi3
    lsl	r0, r0, #16
    lsr	r0, r0, #16
    add	r5, r0, #0
    ldr	r1, =0x0000180C
    add	r0, r7, r1
    movs	r3, #30
    ldrb	r0, [r0, #0]
    and	r3, r0
    cmp	r3, #2
    beq	.L_skip_23
    cmp	r3, #6
    bne	.L_skip_24
    add	r0, r4, #0
    movs	r1, #9
    b	.L_skip_25
    .ltorg
.L_skip_24:
    add	r0, r4, #0
    movs	r1, #14
    b	.L_skip_25
.L_skip_23:
    add	r0, r4, #0
    movs	r1, #7
.L_skip_25:
    bl	__modsi3
    lsl	r0, r0, #16
    lsr	r4, r0, #16
    cmp	r8, r6
    bls	.L_skip_26
    bl	F_080AEC28
    cmp	r0, #0
    bne	.L_skip_27
    b	.L_skip_7
.L_skip_27:
    mov	r0, r8
    sub	r0, #1
    cmp	r6, r0
    bge	.L_skip_28
    b	.L_skip_2
.L_skip_28:
    b	.L_skip_29
.L_skip_26:
    cmp	r8, r6
    bcs	.L_skip_30
    bl	F_080AEE08
    cmp	r0, #0
    bne	.L_skip_31
    b	.L_skip_7
.L_skip_31:
    mov	r0, r8
    add	r0, #1
    cmp	r6, r0
    ble	.L_skip_29
    b	.L_skip_2
.L_skip_29:
    cmp	r5, r4
    bne	.L_skip_32
    b	.L_skip_7
.L_skip_32:
    b	.L_skip_2
.L_skip_30:
    cmp	r5, r4
    bls	.L_skip_33
    bl	MoveCardListCursorLeft
    b	.L_skip_34
.L_skip_33:
    cmp	r5, r4
    bcc	.L_skip_35
    b	.L_skip_7
.L_skip_35:
    bl	MoveCardListCursorRight
    b	.L_skip_36
.L_skip_12:
    lsr	r0, r3, #28
    lsl	r0, r0, #2
    add	r0, r0, r7
    ldr	r2, =0x00001804
    add	r0, r0, r2
    ldrb	r0, [r0, #0]
    lsl	r0, r0, #31
    cmp	r0, #0
    beq	.L_skip_37
    b	.L_skip_2
.L_skip_37:
    cmp	r4, r5
    bcs	.L_skip_38
    bl	MoveCardListCursorUp
    b	.L_skip_34
    .ltorg
.L_skip_38:
    cmp	r4, r5
    bhi	.L_skip_39
    b	.L_skip_7
.L_skip_39:
    bl	MoveCardListCursorDown
    b	.L_skip_36
.L_case_3:
    add	r0, r4, #0
    bl	ShowCardListGroup
    b	.L_skip_7
.L_case_4:
    ldr	r0, =0x00007FFF
    and	r0, r4
    lsr	r1, r4, #15
    bl	SortShownList
    b	.L_skip_7
    .ltorg
.L_case_5:
    add	r0, r4, #0
    bl	ShowDeckPart
    b	.L_skip_7
.L_case_20:
    bl	OpenListMenu
    b	.L_skip_10
.L_case_21:
    add	r0, r4, #0
    bl	ChooseListMenuEntry
    b	.L_skip_7
.L_case_22:
    add	r0, r4, #0
    bl	RunListMenuEntry
    b	.L_skip_7
.L_case_23:
    bl	CloseListMenu
    b	.L_skip_10
.L_case_13:
    ldr	r3, =0x00001818
    add	r2, r7, r3
    movs	r0, #63
    neg	r0, r0
    ldrb	r5, [r2, #0]
    and	r0, r5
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
    ldrh	r3, [r2, #0]
    and	r0, r3
    strh	r0, [r2, #0]
    b	.L_skip_40
    .ltorg
.L_case_14:
    .hword 0xF004
    .hword 0xF87E, 0xE10F   @ ldr??.w	lr, [lr, <undefined>]
.L_case_15:
    ldr	r5, =0x000018E8
    add	r0, r7, r5
    ldrh	r5, [r0, #0]
    cmp	r4, r5
    bcs	.L_skip_41
    bl	ScrollCardTextUp
.L_skip_34:
    cmp	r0, #0
    bne	.L_skip_42
    b	.L_skip_7
.L_skip_42:
    sub	r0, r5, #1
    cmp	r4, r0
    blt	.L_skip_43
    b	.L_skip_7
.L_skip_43:
    b	.L_skip_2
    .ltorg
.L_skip_41:
    cmp	r4, r5
    bhi	.L_skip_44
    b	.L_skip_7
.L_skip_44:
    bl	ScrollCardTextDown
.L_skip_36:
    cmp	r0, #0
    bne	.L_skip_45
    b	.L_skip_7
.L_skip_45:
    add	r0, r5, #1
    cmp	r4, r0
    bgt	.L_skip_46
    b	.L_skip_7
.L_skip_46:
    b	.L_skip_2
.L_case_16:
    bl	CloseCardDescriptionPopup
    b	.L_skip_10
.L_case_17:
    bl	OpenListScrollBar
    b	.L_skip_7
.L_case_18:
    add	r0, r4, #0
    bl	MoveListScrollBar
    b	.L_skip_7
.L_case_19:
    add	r0, r4, #0
    bl	CloseListScrollBar
    ldr	r1, =CardListQueue
    movs	r0, #2
    neg	r0, r0
    ldrb	r2, [r1, #0]
    and	r0, r2
    strb	r0, [r1, #0]
.L_skip_40:
    movs	r0, #1
    bl	PlaySfx
    b	.L_skip_7
    .ltorg
.L_case_26:
    movs	r0, #1
    bl	ShowRelatedCardsEntry
    b	.L_skip_7
.L_case_27:
    movs	r0, #0
    bl	ShowRelatedCardsEntry
    b	.L_skip_7
.L_case_24:
    movs	r2, #0
    ldr	r3, =0x0000180C
    add	r1, r7, r3
    movs	r0, #240
    lsl	r0, r0, #1
    ldrh	r1, [r1, #0]
    and	r0, r1
    cmp	r0, #64
    bne	.L_skip_47
    movs	r2, #1
.L_skip_47:
    add	r0, r2, #0
    movs	r1, #0
    b	.L_skip_48
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_case_25:
    movs	r2, #0
    ldr	r5, =0x0000180C
    add	r1, r7, r5
    movs	r0, #240
    lsl	r0, r0, #1
    ldrh	r1, [r1, #0]
    and	r0, r1
    cmp	r0, #64
    bne	.L_skip_49
    movs	r2, #1
.L_skip_49:
    add	r0, r2, #0
    movs	r1, #1
.L_skip_48:
    add	r2, r4, #0
    bl	MoveCardToOtherList
    cmp	r0, #0
    bne	.L_skip_50
    b	.L_skip_51
.L_skip_50:
    movs	r0, #5
    bl	PlaySfx
    b	.L_skip_7
    .ltorg
.L_case_8:
    add	r0, r4, #0
    bl	SwitchCardList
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
    b	.L_skip_7
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_case_9:
    .hword 0x2000
    bl	ChangeListView
    b	.L_skip_7
.L_case_10:
    movs	r0, #1
    bl	ChangeListView
    b	.L_skip_7
.L_case_11:
    movs	r0, #2
    bl	ChangeListView
    b	.L_skip_7
.L_case_12:
    ldr	r3, =0x00001818
    add	r2, r7, r3
    movs	r0, #63
    neg	r0, r0
    ldrb	r5, [r2, #0]
    and	r0, r5
    movs	r1, #22
    orr	r0, r1
    strb	r0, [r2, #0]
    add	r0, r4, #0
    bl	ShowDeckList
    b	.L_skip_10
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_case_28:
    bl	OpenSortBox
    b	.L_skip_10
.L_case_29:
    add	r0, r4, #0
    bl	SortListInChosenOrder
    b	.L_skip_7
.L_case_30:
    bl	CloseSortBox
    b	.L_skip_10
.L_case_31:
    bl	OpenDeckPartBox
    b	.L_skip_10
.L_case_32:
    add	r0, r4, #0
    bl	ChooseDeckPart
.L_skip_16:
    b	.L_skip_7
.L_case_33:
    bl	CloseDeckPartBox
    b	.L_skip_10
.L_case_34:
    add	r0, r4, #0
    bl	ChangeEditedDeck
    b	.L_skip_10
.L_case_35:
    add	r0, r4, #0
    bl	CardSelectionOrDisplayHandler
    b	.L_skip_7
.L_case_36:
    ldr	r2, =CardListData
    ldr	r1, =2 * CARD_LIST_HALF_SIZE
    add	r0, r2, r1
    ldrb	r1, [r0, #0]
    movs	r0, #1
    and	r0, r1
    cmp	r0, #0
    beq	.L_skip_52
.L_case_37:
    movs	r0, #1
    b	.L_return
    .ltorg
.L_skip_52:
    ldr	r3, =0x0000E189
    add	r0, r2, r3
    ldrb	r0, [r0, #0]
    lsl	r0, r0, #25
    lsr	r0, r0, #28
    cmp	r0, #1
    beq	.L_skip_53
    cmp	r0, #3
    beq	.L_skip_54
    movs	r0, #4
    and	r0, r1
    cmp	r0, #0
    beq	.L_skip_55
    movs	r0, #6
    b	.L_skip_56
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_53:
    ldr	r5, =CardListData_main_count
    add	r0, r2, r5
    ldrb	r0, [r0, #0]
    cmp	r0, #39
    bhi	.L_skip_57
    movs	r0, #3
    b	.L_skip_56
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_57:
    movs	r0, #2
    and	r0, r1
    cmp	r0, #0
    beq	.L_skip_55
    bl	HasMoreCopiesThanAllowed
    cmp	r0, #0
    beq	.L_skip_55
    movs	r0, #5
    b	.L_skip_56
.L_skip_54:
    ldr	r0, =CardListData_main_count_before
    add	r1, r2, r0
    ldr	r3, =CardListData_main_count
    add	r0, r2, r3
    ldrh	r1, [r1, #0]
    ldrb	r0, [r0, #0]
    cmp	r1, r0
    beq	.L_skip_55
    movs	r0, #4
.L_skip_56:
    bl	ShowCardListMessage
.L_skip_51:
    movs	r0, #3
    bl	PlaySfx
    b	.L_skip_7
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_55:
    movs	r0, #2
    bl	PlaySfx
    b	.L_case_37
.L_case_38:
    add	r0, r6, #0
    add	r1, r2, #0
    bl	StartTutorial
    b	.L_skip_7
.L_case_39:
    add	r0, r4, #0
    mov	r1, ip
    bl	ShowTutorialHand
.L_skip_10:
    cmp	r0, #0
    bne	.L_skip_7
    b	.L_skip_2
.L_skip_7:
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
    movs	r5, #130
    lsl	r5, r5, #1
    add	r1, r3, r5
    movs	r0, #0
    strb	r0, [r1, #0]
.L_return:
    pop	{r3}
    mov	r8, r3
    pop	{r4, r5, r6, r7}
    pop	{r1}
    bx	r1
    .ltorg
