.file "runDuelListMenuEntry.S"
.thumb
RunDuelListMenuEntry:
    push	{r4, r5, lr}
    lsl	r0, r0, #16
    lsr	r3, r0, #16
    ldr	r1, =CardListData
    ldr	r2, =CardListHalf_chosen
    add	r0, r1, r2
    ldrh	r0, [r0, #0]
    lsl	r0, r0, #20
    lsr	r0, r0, #18
    add	r4, r0, r1
    ldr	r2, =CardListScreen
    ldr	r1, =CardListScreen_scroll
    add	r0, r2, r1
    ldr	r1, [r0, #0]
    lsl	r1, r1, #14
    lsr	r1, r1, #20
    ldr	r0, =0x00001806
    add	r2, r2, r0
    ldrh	r2, [r2, #0]
    lsr	r0, r2, #2
    lsl	r0, r0, #24
    lsr	r0, r0, #24
    add	r2, r1, r0
    movs	r5, #1
    cmp	r3, #15
    bls	.L_skip
    b	.L_case_8
.L_skip:
    lsl	r0, r3, #2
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
    .word .L_case_8
    .word .L_case_8
    .word .L_case_8
    .word .L_case_8
    .word .L_case_8
    .word .L_case_9
    .word .L_case_10
    .word .L_case_11
.L_case_5:
    movs	r0, #27
    movs	r1, #0
    b	.L_skip_2
.L_case_6:
    ldr	r1, =CardListParams
    movs	r0, #1
    ldrb	r2, [r1, #0]
    orr	r0, r2
    strb	r0, [r1, #0]
    bl	F_080B1134
    b	.L_case_8
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_case_3:
    ldr	r1, =CardListParams
    movs	r0, #1
    ldrb	r2, [r1, #0]
    orr	r0, r2
    strb	r0, [r1, #0]
    add	r0, r4, #0
    bl	ToggleCardListChoice
    b	.L_return
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_case_7:
    bl	F_08087BA8
    lsl	r0, r0, #16
    cmp	r0, #0
    beq	.L_skip_3
    movs	r0, #36
    movs	r1, #0
    b	.L_skip_2
.L_skip_3:
    movs	r5, #3
    b	.L_case_8
.L_case_4:
    movs	r0, #1
    movs	r1, #0
    b	.L_skip_2
.L_case_9:
    movs	r0, #35
    movs	r1, #0
    movs	r2, #0
    movs	r3, #0
    bl	PushCardListCommand
    b	.L_return
.L_case_11:
    ldr	r1, =CardListParams
    movs	r0, #1
    ldrb	r2, [r1, #0]
    orr	r0, r2
    strb	r0, [r1, #0]
    movs	r0, #0
    bl	RegroupCardList
    ldr	r4, =CardListScreen
    ldr	r3, =CardListData
    ldr	r0, =2 * CARD_LIST_HALF_SIZE
    add	r3, r3, r0
    ldr	r0, [r3, #0]
    lsl	r0, r0, #13
    lsr	r0, r0, #28
    lsl	r0, r0, #2
    add	r0, r0, r4
    ldr	r1, =0x00001804
    add	r0, r0, r1
    ldr	r1, [r0, #0]
    ldr	r2, =0xFFFC003F
    and	r1, r2
    str	r1, [r0, #0]
    ldr	r0, [r3, #0]
    lsl	r0, r0, #13
    lsr	r0, r0, #28
    lsl	r0, r0, #2
    add	r0, r0, r4
    ldr	r2, =0x00001806
    add	r0, r0, r2
    ldr	r1, =0xFFFFFC03
    ldrh	r2, [r0, #0]
    and	r1, r2
    strh	r1, [r0, #0]
    ldr	r0, [r3, #0]
    movs	r1, #240
    lsl	r1, r1, #11
    and	r0, r1
    movs	r1, #128
    lsl	r1, r1, #8
    cmp	r0, r1
    bne	.L_skip_4
    ldr	r0, =CardListScreen_scroll + 0x4
    add	r1, r4, r0
    movs	r0, #32
    ldrb	r1, [r1, #0]
    and	r0, r1
    cmp	r0, #0
    beq	.L_skip_5
    bl	DrawSecondListPictures
    b	.L_skip_6
    .ltorg
.L_skip_5:
    bl	ShowSecondListNames
    b	.L_skip_6
.L_skip_4:
    ldr	r2, =CardListScreen_scroll
    add	r1, r4, r2
    movs	r0, #32
    ldrb	r1, [r1, #0]
    and	r0, r1
    cmp	r0, #0
    beq	.L_skip_7
    bl	DrawFirstListPictures
    b	.L_skip_6
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_7:
    bl	ShowFirstListNames
.L_skip_6:
    ldr	r1, =CardListScreen
    ldr	r0, =CardListScreen_rows_blended
    add	r1, r1, r0
    movs	r0, #63
    neg	r0, r0
    ldrb	r2, [r1, #0]
    and	r0, r2
    strb	r0, [r1, #0]
    movs	r0, #2
    bl	SetCardMotion
    bl	ShowCardAtCursor
    b	.L_case_8
    .ltorg
.L_case_10:
    movs	r0, #43
    movs	r1, #0
    b	.L_skip_2
.L_case:
    sub	r1, r2, #1
    movs	r0, #40
.L_skip_2:
    movs	r2, #0
    movs	r3, #0
    bl	PushCardListCommand
    b	.L_case_8
.L_case_2:
    add	r1, r2, #1
    movs	r0, #40
    movs	r2, #0
    movs	r3, #0
    bl	PushCardListCommand
.L_case_8:
    add	r0, r5, #0
    bl	PlaySfx
.L_return:
    pop	{r4, r5}
    pop	{r0}
    bx	r0
