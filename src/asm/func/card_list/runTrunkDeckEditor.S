.file "runTrunkDeckEditor.S"
.thumb
RunTrunkDeckEditor:
    push	{r4, r5, r6, r7, lr}
    mov	r7, sl
    mov	r6, r9
    mov	r5, r8
    push	{r5, r6, r7}
    ldr	r7, =TrunkScreen
    ldrh	r1, [r7, #4]
    lsl	r0, r1, #20
    lsr	r5, r0, #24
    cmp	r5, #2
    beq	.L_skip
    cmp	r5, #2
    bgt	.L_skip_2
    cmp	r5, #0
    beq	.L_skip_3
    b	.L_return
    .ltorg
.L_skip_2:
    cmp	r5, #4
    bne	.L_skip_4
    b	.L_skip_5
.L_skip_4:
    b	.L_return
.L_skip_3:
    ldr	r4, =CardListScreen
    ldr	r2, =CardListScreen_rows_blended
    add	r0, r4, r2
    movs	r1, #2
    neg	r1, r1
    ldrb	r3, [r0, #0]
    and	r1, r3
    strb	r1, [r0, #0]
    bl	FadeOutDuelCardList
    cmp	r0, #0
    bne	.L_skip_6
    b	.L_return
.L_skip_6:
    ldr	r3, =REG_IME
    strh	r5, [r3, #0]
    ldr	r2, =REG_IE
    ldrh	r1, [r2, #0]
    ldr	r0, =0x0000FFFD
    and	r0, r1
    strh	r0, [r2, #0]
    movs	r0, #1
    strh	r0, [r3, #0]
    ldrb	r1, [r7, #0]
    orr	r0, r1
    strb	r0, [r7, #0]
    ldr	r2, =CardListData
    ldr	r3, =CardListHalf_chosen
    add	r0, r2, r3
    ldr	r1, [r0, #0]
    movs	r0, #3
    lsr	r1, r1, #12
    and	r1, r0
    lsl	r1, r1, #2
    movs	r0, #13
    neg	r0, r0
    ldrb	r2, [r7, #1]
    and	r0, r2
    orr	r0, r1
    strb	r0, [r7, #1]
    ldr	r3, =CardListData
    ldr	r1, =2 * CardListHalf_SIZE
    add	r0, r3, r1
    ldr	r3, [r0, #0]
    lsl	r3, r3, #13
    lsr	r0, r3, #28
    lsl	r0, r0, #2
    add	r0, r0, r4
    ldr	r2, =CardListScreen_scroll
    add	r0, r0, r2
    ldr	r0, [r0, #0]
    lsl	r0, r0, #14
    lsr	r0, r0, #20
    lsl	r0, r0, #12
    ldr	r1, [r7, #0]
    ldr	r2, =0xFF000FFF
    and	r1, r2
    orr	r1, r0
    str	r1, [r7, #0]
    lsr	r3, r3, #28
    lsl	r3, r3, #2
    add	r3, r3, r4
    ldr	r0, =CardListScreen_scroll + CardListScroll_cursor
    add	r3, r3, r0
    movs	r0, #15
    ldrh	r3, [r3, #0]
    lsr	r1, r3, #2
    and	r1, r0
    movs	r0, #16
    neg	r0, r0
    ldrb	r2, [r7, #3]
    and	r0, r2
    orr	r0, r1
    strb	r0, [r7, #3]
    movs	r0, #0
    bl	OpenDeckEditor
    ldr	r0, =~TrunkScreen_box_step_MASK
    ldrh	r3, [r7, #4]
    and	r0, r3
    movs	r1, #32
    orr	r0, r1
    strh	r0, [r7, #4]
    b	.L_return
    .ltorg
.L_skip:
    bl	RunDeckEditorSteps
    cmp	r0, #0
    bne	.L_skip_7
    b	.L_return
.L_skip_7:
    ldr	r5, =~TrunkScreen_box_step_MASK
    add	r0, r5, #0
    ldrh	r1, [r7, #4]
    and	r0, r1
    movs	r2, #64
    orr	r0, r2
    strh	r0, [r7, #4]
    bl	CloseCardList
    ldr	r1, =CardListData_SIZE
    ldr	r0, =CardListData
    bl	FastClearMemory
    ldr	r6, =CardListScreen
    ldr	r1, =CardListScreen_SIZE
    add	r0, r6, #0
    bl	FastClearMemory
    bl	ListBanlistCards
    ldr	r3, =CardListScreen_draw_entry
    add	r1, r6, r3
    ldr	r0, =DrawTrunkCardName+1
    str	r0, [r1, #0]
    ldr	r0, =CardListData
    ldr	r1, =CardListData_tutorial + 0x1
    add	r2, r0, r1
    movs	r0, #121
    neg	r0, r0
    ldrb	r3, [r2, #0]
    and	r0, r3
    movs	r1, #48
    orr	r0, r1
    strb	r0, [r2, #0]
    ldrb	r0, [r7, #1]
    lsl	r2, r0, #28
    ldr	r1, =CardListData
    ldr	r3, =CardListHalf_chosen
    add	r1, r1, r3
    mov	r8, r1
    lsr	r2, r2, #30
    lsl	r2, r2, #12
    ldr	r0, [r1, #0]
    ldr	r1, =~CardListHalf_group_MASK
    and	r0, r1
    orr	r0, r2
    mov	r1, r8
    str	r0, [r1, #0]
    ldr	r2, =CardListData
    ldr	r3, =2 * CardListHalf_SIZE
    add	r4, r2, r3
    ldr	r1, [r4, #0]
    lsl	r1, r1, #13
    lsr	r1, r1, #28
    lsl	r1, r1, #2
    add	r1, r1, r6
    ldr	r2, [r7, #0]
    lsl	r2, r2, #8
    ldr	r0, =CardListScreen_scroll
    mov	sl, r0
    add	r1, sl
    ldr	r3, =0x00000FFF
    mov	r9, r3
    lsr	r2, r2, #20
    lsl	r2, r2, #6
    ldr	r0, [r1, #0]
    ldr	r3, =~CardListScroll_top_MASK
    and	r0, r3
    orr	r0, r2
    str	r0, [r1, #0]
    ldr	r1, [r4, #0]
    lsl	r1, r1, #13
    lsr	r1, r1, #28
    lsl	r1, r1, #2
    add	r1, r1, r6
    ldrb	r0, [r7, #3]
    lsl	r2, r0, #28
    ldr	r3, =CardListScreen_scroll + CardListScroll_cursor
    add	r1, r1, r3
    lsr	r2, r2, #26
    mov	ip, r2
    ldr	r0, =~CardListScroll_cursor_MASK
    ldrh	r2, [r1, #0]
    and	r0, r2
    mov	r2, ip
    orr	r0, r2
    strh	r0, [r1, #0]
    ldr	r1, [r4, #0]
    lsl	r1, r1, #13
    lsr	r0, r1, #28
    lsl	r0, r0, #2
    add	r0, r0, r6
    add	r0, sl
    ldr	r2, [r0, #0]
    lsl	r2, r2, #14
    lsr	r2, r2, #20
    lsr	r1, r1, #28
    lsl	r1, r1, #2
    add	r1, r1, r6
    add	r1, r1, r3
    ldrh	r1, [r1, #0]
    lsl	r0, r1, #22
    lsr	r0, r0, #24
    add	r2, r2, r0
    lsl	r2, r2, #1
    mov	r3, r8
    ldr	r0, [r3, #0]
    lsl	r0, r0, #12
    lsr	r0, r0, #24
    lsl	r1, r0, #2
    add	r1, r1, r0
    lsl	r0, r1, #4
    sub	r0, r0, r1
    lsl	r0, r0, #5
    add	r2, r2, r0
    ldr	r1, =CardListData
    ldr	r3, =CardListHalf_groups
    add	r0, r1, r3
    add	r2, r2, r0
    ldrh	r2, [r2, #0]
    mov	r0, r9
    and	r2, r0
    ldr	r0, =~CardListHalf_chosen_MASK
    mov	r1, r8
    ldrh	r1, [r1, #0]
    and	r0, r1
    orr	r0, r2
    mov	r2, r8
    strh	r0, [r2, #0]
    bl	LoadBanlistScreen
    movs	r0, #0
    bl	SetCardMotion
    ldrh	r3, [r7, #4]
    and	r5, r3
    movs	r0, #64
    orr	r5, r0
    strh	r5, [r7, #4]
    b	.L_return
    .ltorg
.L_skip_5:
    bl	FadeInDuelCardList
    cmp	r0, #0
    beq	.L_skip_8
    movs	r0, #5
    bl	SetCardMotion
    ldr	r0, =~TrunkScreen_box_step_MASK
    ldrh	r1, [r7, #4]
    and	r0, r1
    strh	r0, [r7, #4]
    movs	r0, #2
    neg	r0, r0
    ldrb	r2, [r7, #0]
    and	r0, r2
    strb	r0, [r7, #0]
    movs	r0, #15
    ldrb	r3, [r7, #3]
    and	r0, r3
    strb	r0, [r7, #3]
    movs	r0, #16
    neg	r0, r0
    ldrb	r1, [r7, #4]
    and	r0, r1
    strb	r0, [r7, #4]
    b	.L_return
    .ltorg
.L_skip_8:
    bl	DrawTrunkSprites
.L_return:
    pop	{r3, r4, r5}
    mov	r8, r3
    mov	r9, r4
    mov	sl, r5
    pop	{r4, r5, r6, r7}
    pop	{r0}
    bx	r0
    .hword 0x0000   @ pad to 4-byte boundary
