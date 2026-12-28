.file "runOpenedCardListNavigation.S"
.thumb
RunOpenedCardListNavigation:
    push	{r4, r5, r6, r7, lr}
    mov	r7, sl
    mov	r6, r9
    mov	r5, r8
    push	{r5, r6, r7}
    movs	r0, #0
    mov	sl, r0
    ldr	r1, =SysState
    movs	r2, #164
    lsl	r2, r2, #1
    add	r5, r1, r2
    movs	r4, #2
    add	r0, r4, #0
    ldrh	r3, [r5, #0]
    and	r0, r3
    mov	r9, r1
    ldr	r7, =CardListScreen
    mov	r8, r7
    cmp	r0, #0
    beq	.L_skip
    ldr	r3, =CardListScreen_b_pressed
    add	r3, r8
    movs	r0, #5
    neg	r0, r0
    ldrb	r1, [r3, #0]
    and	r0, r1
    movs	r1, #3
    neg	r1, r1
    and	r0, r1
    strb	r0, [r3, #0]
    ldr	r1, =CardListScreen_r_held_frames
    add	r1, r8
    ldr	r0, =~CardListScreen_r_held_frames_MASK
    ldrh	r2, [r1, #0]
    and	r0, r2
    strh	r0, [r1, #0]
    ldr	r2, =CardListScreen_no_groups
    add	r2, r8
    ldr	r0, [r2, #0]
    ldr	r1, =~CardListScreen_b_held_frames_MASK
    and	r0, r1
    str	r0, [r2, #0]
    movs	r0, #2
    ldrb	r7, [r3, #0]
    orr	r0, r7
    strb	r0, [r3, #0]
.L_skip:
    movs	r0, #128
    lsl	r0, r0, #1
    ldrh	r5, [r5, #0]
    and	r0, r5
    cmp	r0, #0
    beq	.L_skip_2
    ldr	r3, =CardListScreen_b_pressed
    add	r3, r8
    movs	r0, #5
    neg	r0, r0
    ldrb	r1, [r3, #0]
    and	r0, r1
    movs	r1, #3
    neg	r1, r1
    and	r0, r1
    strb	r0, [r3, #0]
    ldr	r1, =CardListScreen_r_held_frames
    add	r1, r8
    ldr	r0, =~CardListScreen_r_held_frames_MASK
    ldrh	r2, [r1, #0]
    and	r0, r2
    strh	r0, [r1, #0]
    ldr	r2, =CardListScreen_no_groups
    add	r2, r8
    ldr	r0, [r2, #0]
    ldr	r1, =~CardListScreen_b_held_frames_MASK
    and	r0, r1
    str	r0, [r2, #0]
    movs	r0, #4
    ldrb	r7, [r3, #0]
    orr	r0, r7
    strb	r0, [r3, #0]
.L_skip_2:
    ldr	r5, =CardListScreen_b_pressed
    add	r5, r8
    add	r0, r4, #0
    ldrb	r1, [r5, #0]
    and	r0, r1
    cmp	r0, #0
    beq	.L_skip_3
    movs	r1, #163
    lsl	r1, r1, #1
    add	r1, r9
    add	r0, r4, #0
    ldrh	r1, [r1, #0]
    and	r0, r1
    cmp	r0, #0
    beq	.L_skip_3
    ldr	r4, =CardListScreen_no_groups
    add	r4, r8
    ldr	r3, [r4, #0]
    lsl	r2, r3, #14
    lsr	r1, r2, #25
    add	r1, #1
    movs	r0, #127
    and	r1, r0
    lsl	r1, r1, #11
    ldr	r6, =~CardListScreen_b_held_frames_MASK
    add	r0, r6, #0
    and	r0, r3
    orr	r0, r1
    str	r0, [r4, #0]
    lsr	r2, r2, #25
    cmp	r2, #16
    bls	.L_skip_3
    movs	r0, #5
    neg	r0, r0
    ldrb	r2, [r5, #0]
    and	r0, r2
    movs	r1, #3
    neg	r1, r1
    and	r0, r1
    strb	r0, [r5, #0]
    ldr	r1, =CardListScreen_r_held_frames
    add	r1, r8
    ldr	r0, =~CardListScreen_r_held_frames_MASK
    ldrh	r3, [r1, #0]
    and	r0, r3
    strh	r0, [r1, #0]
    ldr	r0, [r4, #0]
    and	r0, r6
    str	r0, [r4, #0]
    bl	OpenListScrollBar
    ldr	r2, =PackOpening
    ldr	r7, =PackOpening_single_pack
    add	r2, r2, r7
    ldr	r0, [r2, #0]
    ldr	r1, =~PackOpening_list_step_MASK
    and	r0, r1
    movs	r1, #128
    lsl	r1, r1, #5
    b	.L_skip_4
    .ltorg
.L_skip_3:
    ldr	r0, =CardListScreen_b_pressed
    add	r0, r8
    mov	ip, r0
    ldrb	r7, [r0, #0]
    movs	r0, #4
    and	r0, r7
    cmp	r0, #0
    beq	.L_skip_5
    movs	r1, #163
    lsl	r1, r1, #1
    add	r1, r9
    movs	r0, #128
    lsl	r0, r0, #1
    ldrh	r1, [r1, #0]
    and	r0, r1
    cmp	r0, #0
    beq	.L_skip_5
    ldr	r5, =CardListScreen_r_held_frames
    add	r5, r8
    ldrh	r3, [r5, #0]
    lsl	r2, r3, #23
    lsr	r0, r2, #25
    add	r0, #1
    movs	r1, #127
    and	r0, r1
    lsl	r0, r0, #2
    ldr	r6, =0xFFFFFE03
    add	r4, r6, #0
    and	r4, r3
    orr	r4, r0
    strh	r4, [r5, #0]
    lsr	r2, r2, #25
    cmp	r2, #16
    bls	.L_skip_5
    movs	r0, #5
    neg	r0, r0
    and	r0, r7
    movs	r1, #3
    neg	r1, r1
    and	r0, r1
    mov	r1, ip
    strb	r0, [r1, #0]
    and	r4, r6
    strh	r4, [r5, #0]
    ldr	r2, =CardListScreen_no_groups
    add	r2, r8
    ldr	r0, [r2, #0]
    ldr	r1, =~CardListScreen_b_held_frames_MASK
    and	r0, r1
    str	r0, [r2, #0]
    ldr	r2, =PackOpening
    ldr	r3, =PackOpening_single_pack
    add	r2, r2, r3
    ldr	r0, [r2, #0]
    ldr	r1, =~PackOpening_list_step_MASK
    and	r0, r1
    movs	r1, #224
    lsl	r1, r1, #4
.L_skip_4:
    orr	r0, r1
    str	r0, [r2, #0]
    b	.L_return
    .ltorg
.L_skip_5:
    mov	r5, r8
    ldr	r7, =CardListScreen_card_motion
    add	r0, r5, r7
    ldrh	r0, [r0, #0]
    cmp	r0, #1
    bls	.L_skip_6
    b	.L_return
.L_skip_6:
    ldr	r6, =PackOpening
    ldr	r1, =PackOpening_animation_state + 0x1
    add	r0, r6, r1
    ldrb	r0, [r0, #0]
    lsr	r2, r0, #1
    ldr	r3, =PackOpening_unused_17A8_1
    add	r1, r6, r3
    movs	r4, #1
    add	r0, r4, #0
    ldrb	r1, [r1, #0]
    and	r0, r1
    lsl	r0, r0, #7
    orr	r0, r2
    cmp	r0, #0
    beq	.L_skip_7
    b	.L_return
.L_skip_7:
    bl	SwitchOpenedPack
    lsl	r0, r0, #16
    cmp	r0, #0
    beq	.L_skip_8
    b	.L_return
.L_skip_8:
    ldr	r2, =CardListScreen_scroll
    add	r1, r5, r2
    add	r0, r4, #0
    ldrb	r1, [r1, #0]
    and	r0, r1
    cmp	r0, #0
    beq	.L_skip_9
    b	.L_return
.L_skip_9:
    ldr	r1, =SysState
    movs	r7, #164
    lsl	r7, r7, #1
    add	r1, r1, r7
    movs	r0, #64
    ldrh	r1, [r1, #0]
    and	r0, r1
    cmp	r0, #0
    bne	.L_skip_10
    b	.L_skip_11
.L_skip_10:
    ldr	r0, =CardListData
    ldr	r1, =2 * CardListHalf_SIZE
    add	r0, r0, r1
    ldr	r0, [r0, #0]
    lsl	r4, r0, #13
    lsr	r0, r4, #28
    lsl	r0, r0, #2
    add	r0, r0, r5
    add	r0, r0, r2
    ldr	r1, [r0, #0]
    lsl	r1, r1, #14
    lsr	r1, r1, #20
    lsr	r0, r4, #28
    lsl	r0, r0, #2
    add	r0, r0, r5
    ldr	r3, =CardListScreen_scroll + CardListScroll_cursor
    add	r0, r0, r3
    ldrh	r0, [r0, #0]
    lsl	r0, r0, #22
    lsr	r0, r0, #24
    cmn	r1, r0
    bne	.L_skip_12
    add	r3, #7
    add	r2, r5, r3
    movs	r0, #5
    neg	r0, r0
    ldrb	r7, [r2, #0]
    and	r0, r7
    movs	r1, #3
    neg	r1, r1
    and	r0, r1
    strb	r0, [r2, #0]
    ldr	r0, =CardListScreen_r_held_frames
    add	r1, r5, r0
    ldr	r0, =~CardListScreen_r_held_frames_MASK
    ldrh	r2, [r1, #0]
    and	r0, r2
    strh	r0, [r1, #0]
    sub	r3, #1
    add	r2, r5, r3
    ldr	r0, [r2, #0]
    ldr	r1, =~CardListScreen_b_held_frames_MASK
    and	r0, r1
    str	r0, [r2, #0]
    bl	StartChoosingGroup
    ldr	r7, =PackOpening_single_pack
    add	r2, r6, r7
    ldr	r0, [r2, #0]
    ldr	r1, =~PackOpening_list_step_MASK
    and	r0, r1
    movs	r1, #128
    lsl	r1, r1, #2
    orr	r0, r1
    str	r0, [r2, #0]
    movs	r0, #2
    bl	PlaySfx
    movs	r0, #0
    b	.L_return
    .ltorg
.L_skip_12:
    lsr	r0, r4, #28
    lsl	r0, r0, #2
    add	r0, r0, r5
    ldr	r1, =CardListScreen_scroll + CardListScroll_cursor
    add	r0, r0, r1
    ldrh	r0, [r0, #0]
    lsl	r0, r0, #22
    lsr	r0, r0, #24
    cmp	r0, #0
    beq	.L_skip_13
    lsr	r2, r4, #28
    lsl	r2, r2, #2
    add	r2, r2, r5
    lsr	r0, r4, #28
    lsl	r0, r0, #2
    add	r0, r0, r5
    add	r0, r0, r3
    ldrh	r0, [r0, #0]
    lsl	r1, r0, #22
    lsr	r1, r1, #24
    sub	r1, #1
    add	r2, r2, r3
    movs	r0, #255
    and	r1, r0
    lsl	r1, r1, #2
    ldr	r0, =~CardListScroll_cursor_MASK
    ldrh	r3, [r2, #0]
    and	r0, r3
    orr	r0, r1
    strh	r0, [r2, #0]
    b	.L_skip_14
    .ltorg
.L_skip_13:
    lsr	r3, r4, #28
    lsl	r3, r3, #2
    add	r3, r8
    lsr	r0, r4, #28
    lsl	r0, r0, #2
    add	r0, r8
    add	r0, r0, r2
    ldr	r0, [r0, #0]
    lsl	r0, r0, #14
    lsr	r0, r0, #20
    sub	r0, #1
    add	r3, r3, r2
    lsl	r0, r0, #20
    lsr	r0, r0, #14
    ldr	r1, [r3, #0]
    ldr	r2, =~CardListScroll_top_MASK
    and	r1, r2
    orr	r1, r0
    str	r1, [r3, #0]
    bl	DrawNameAtListTop
.L_skip_14:
    movs	r0, #2
    bl	SetCardMotion
    movs	r7, #1
    mov	sl, r7
.L_skip_11:
    ldr	r1, =SysState
    movs	r0, #164
    lsl	r0, r0, #1
    add	r1, r1, r0
    movs	r0, #128
    ldrh	r1, [r1, #0]
    and	r0, r1
    cmp	r0, #0
    beq	.L_skip_15
    ldr	r5, =CardListScreen
    ldr	r2, =CardListData
    ldr	r1, =2 * CardListHalf_SIZE
    add	r0, r2, r1
    ldr	r0, [r0, #0]
    lsl	r4, r0, #13
    lsr	r0, r4, #28
    lsl	r0, r0, #2
    add	r0, r0, r5
    ldr	r6, =CardListScreen_scroll
    add	r0, r0, r6
    ldr	r1, [r0, #0]
    lsl	r1, r1, #14
    lsr	r1, r1, #20
    lsr	r0, r4, #28
    lsl	r0, r0, #2
    add	r0, r0, r5
    ldr	r3, =CardListScreen_scroll + CardListScroll_cursor
    add	r0, r0, r3
    ldrh	r0, [r0, #0]
    lsl	r0, r0, #22
    lsr	r0, r0, #24
    add	r1, r1, r0
    ldr	r7, =CardListHalf_chosen
    add	r0, r2, r7
    ldr	r0, [r0, #0]
    lsl	r0, r0, #12
    lsr	r0, r0, #24
    lsl	r0, r0, #1
    movs	r7, #150
    lsl	r7, r7, #5
    add	r2, r2, r7
    add	r0, r0, r2
    ldrh	r0, [r0, #0]
    sub	r0, #1
    cmp	r1, r0
    bge	.L_skip_15
    lsr	r0, r4, #28
    lsl	r0, r0, #2
    add	r0, r0, r5
    add	r0, r0, r3
    ldrh	r0, [r0, #0]
    lsl	r0, r0, #22
    lsr	r0, r0, #24
    cmp	r0, #3
    bhi	.L_skip_16
    lsr	r2, r4, #28
    lsl	r2, r2, #2
    add	r2, r2, r5
    lsr	r0, r4, #28
    lsl	r0, r0, #2
    add	r0, r0, r5
    add	r0, r0, r3
    ldrh	r0, [r0, #0]
    lsl	r1, r0, #22
    lsr	r1, r1, #24
    add	r1, #1
    add	r2, r2, r3
    movs	r0, #255
    and	r1, r0
    lsl	r1, r1, #2
    ldr	r0, =~CardListScroll_cursor_MASK
    ldrh	r3, [r2, #0]
    and	r0, r3
    orr	r0, r1
    strh	r0, [r2, #0]
    b	.L_skip_17
    .ltorg
.L_skip_16:
    lsr	r3, r4, #28
    lsl	r3, r3, #2
    add	r3, r3, r5
    lsr	r0, r4, #28
    lsl	r0, r0, #2
    add	r0, r0, r5
    add	r0, r0, r6
    ldr	r0, [r0, #0]
    lsl	r0, r0, #14
    lsr	r0, r0, #20
    add	r3, r3, r6
    add	r0, #1
    ldr	r1, =0x00000FFF
    and	r0, r1
    lsl	r0, r0, #6
    ldr	r1, [r3, #0]
    ldr	r2, =~CardListScroll_top_MASK
    and	r1, r2
    orr	r1, r0
    str	r1, [r3, #0]
    bl	DrawNameAtListBottom
.L_skip_17:
    movs	r0, #3
    bl	SetCardMotion
    movs	r7, #1
    mov	sl, r7
.L_skip_15:
    mov	r0, sl
    cmp	r0, #0
    beq	.L_skip_18
    bl	ShowOpenedCardAtCursor
    movs	r0, #0
    bl	PlaySfx
.L_skip_18:
    ldr	r2, =SysState
    movs	r1, #164
    lsl	r1, r1, #1
    add	r0, r2, r1
    ldrh	r1, [r0, #0]
    movs	r0, #8
    and	r0, r1
    cmp	r0, #0
    beq	.L_skip_19
    ldr	r2, =PackOpening
    ldr	r7, =PackOpening_single_pack
    add	r3, r2, r7
    ldr	r0, [r3, #0]
    ldr	r1, =~PackOpening_list_step_MASK
    and	r0, r1
    movs	r1, #192
    lsl	r1, r1, #3
    orr	r0, r1
    str	r0, [r3, #0]
    ldr	r0, =PackOpening_card_action_step
    add	r2, r2, r0
    movs	r0, #0
    strb	r0, [r2, #0]
    movs	r0, #4
    bl	SetCardMotion
    b	.L_skip_20
    .ltorg
.L_skip_19:
    movs	r0, #1
    and	r0, r1
    cmp	r0, #0
    beq	.L_skip_21
    ldr	r2, =PackOpening
    ldr	r1, =PackOpening_single_pack
    add	r2, r2, r1
    ldr	r0, [r2, #0]
    ldr	r1, =~PackOpening_list_step_MASK
    and	r0, r1
    movs	r1, #128
    lsl	r1, r1, #3
    orr	r0, r1
    str	r0, [r2, #0]
.L_skip_20:
    movs	r0, #1
    bl	PlaySfx
    b	.L_return
    .ltorg
.L_skip_21:
    movs	r3, #165
    lsl	r3, r3, #1
    add	r1, r2, r3
    movs	r3, #2
    add	r0, r3, #0
    ldrh	r1, [r1, #0]
    and	r0, r1
    cmp	r0, #0
    beq	.L_return
    ldr	r2, =CardListScreen
    ldr	r7, =CardListScreen_b_pressed
    add	r4, r2, r7
    ldrb	r1, [r4, #0]
    add	r0, r3, #0
    and	r0, r1
    cmp	r0, #0
    beq	.L_return
    movs	r0, #5
    neg	r0, r0
    and	r0, r1
    movs	r1, #3
    neg	r1, r1
    and	r0, r1
    strb	r0, [r4, #0]
    ldr	r0, =CardListScreen_r_held_frames
    add	r1, r2, r0
    ldr	r0, =~CardListScreen_r_held_frames_MASK
    ldrh	r3, [r1, #0]
    and	r0, r3
    strh	r0, [r1, #0]
    sub	r7, #1
    add	r2, r2, r7
    ldr	r0, [r2, #0]
    ldr	r1, =~CardListScreen_b_held_frames_MASK
    and	r0, r1
    str	r0, [r2, #0]
    bl	StartChoosingGroup
    ldr	r2, =PackOpening
    ldr	r0, =PackOpening_single_pack
    add	r2, r2, r0
    ldr	r0, [r2, #0]
    ldr	r1, =~PackOpening_list_step_MASK
    and	r0, r1
    movs	r1, #128
    lsl	r1, r1, #2
    orr	r0, r1
    str	r0, [r2, #0]
    movs	r0, #2
    bl	PlaySfx
.L_return:
    pop	{r3, r4, r5}
    mov	r8, r3
    mov	r9, r4
    mov	sl, r5
    pop	{r4, r5, r6, r7}
    pop	{r1}
    bx	r1
    .ltorg
