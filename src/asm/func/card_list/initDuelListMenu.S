.file "initDuelListMenu.S"
.thumb
InitDuelListMenu:
    push	{r4, r5, lr}
    ldr	r4, =CardListData
    ldr	r1, =2 * CARD_LIST_HALF_SIZE
    add	r0, r4, r1
    ldr	r1, [r0, #0]
    lsl	r1, r1, #13
    lsr	r0, r1, #28
    add	r1, r0, #0
    ldr	r2, =CARD_LIST_HALF_SIZE
    mul	r1, r2
    add	r1, r1, r4
    sub	r2, #4
    add	r1, r1, r2
    ldrh	r1, [r1, #0]
    lsl	r1, r1, #20
    lsr	r1, r1, #20
    bl	GetCardListCard
    lsl	r0, r0, #16
    lsr	r5, r0, #16
    ldr	r2, =CardListScreen
    ldr	r3, =CardListScreen_scroll
    add	r0, r2, r3
    ldr	r1, [r0, #0]
    lsl	r1, r1, #14
    lsr	r1, r1, #20
    add	r3, #2
    add	r0, r2, r3
    ldrh	r3, [r0, #0]
    lsr	r0, r3, #2
    lsl	r0, r0, #24
    lsr	r0, r0, #24
    add	r3, r1, r0
    ldr	r0, =CardListHalf_count
    add	r4, r4, r0
    ldrh	r4, [r4, #0]
    ldr	r1, =CardListScreen_menu_entries
    add	r2, r2, r1
    ldr	r0, =0x0000407C
    str	r0, [r2, #0]
    ldr	r0, =CardListParams
    ldrh	r0, [r0, #8]
    lsl	r0, r0, #20
    lsr	r0, r0, #20
    cmp	r0, #9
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
    .word .L_case_3
    .word .L_case_2
    .word .L_case_2
    .word .L_case_5
    .word .L_case_6
    .word .L_case_6
.L_case:
    ldr	r2, =CardListScreen
    ldr	r3, =CardListScreen_menu_entries
    add	r2, r2, r3
    ldr	r0, [r2, #0]
    movs	r1, #5
    neg	r1, r1
    and	r0, r1
    sub	r1, #60
    and	r0, r1
    ldr	r1, =0xFFFFBFFF
    and	r0, r1
    movs	r1, #128
    lsl	r1, r1, #6
    b	.L_skip_2
    .ltorg
.L_case_5:
    .hword 0x480B
    .hword 0x490C   @ ldr<und>	r1, [pc, #48]	@ (0x8087a74)
    .hword 0x1842   @ add<und>	r2, r0, r1
    .hword 0x6811   @ ldr<und>	r1, [r2, #0]
    movs	r0, #61
    neg	r0, r0
    and	r1, r0
    movs	r0, #128
    lsl	r0, r0, #8
    orr	r1, r0
    str	r1, [r2, #0]
    cmp	r3, #0
    beq	.L_skip_3
    movs	r0, #1
    orr	r1, r0
    str	r1, [r2, #0]
.L_skip_3:
    sub	r0, r4, #1
    cmp	r3, r0
    bge	.L_case_3
    ldr	r0, [r2, #0]
    movs	r1, #2
.L_skip_2:
    orr	r0, r1
    str	r0, [r2, #0]
    b	.L_case_3
    add	r2, pc, #640
    lsl	r0, r0, #8
    add	r4, r3, r0
    .hword 0x0000
.L_case_6:
    ldr	r0, =CardListScreen
    ldr	r2, =CardListScreen_menu_entries
    add	r3, r0, r2
    ldr	r2, [r3, #0]
    movs	r0, #5
    neg	r0, r0
    and	r2, r0
    str	r2, [r3, #0]
    ldr	r0, =CardListParams
    ldr	r1, [r0, #0]
    lsl	r1, r1, #11
    ldrh	r0, [r0, #0]
    lsl	r0, r0, #21
    lsr	r1, r1, #22
    lsr	r0, r0, #22
    cmp	r1, r0
    bls	.L_case_3
    movs	r0, #65
    neg	r0, r0
    and	r2, r0
    str	r2, [r3, #0]
    b	.L_case_3
    .ltorg
.L_case_2:
    ldr	r0, =CardListParams
    ldr	r1, [r0, #0]
    lsl	r1, r1, #11
    ldrh	r0, [r0, #0]
    lsl	r0, r0, #21
    lsr	r1, r1, #22
    lsr	r0, r0, #22
    cmp	r1, r0
    bls	.L_case_3
    b	.L_skip_4
    .ltorg
.L_loop:
    movs	r0, #193
    lsl	r0, r0, #5
    add	r1, r4, r0
    movs	r0, #31
    and	r3, r0
    movs	r0, #32
    neg	r0, r0
    ldrb	r2, [r1, #0]
    and	r0, r2
    orr	r0, r3
    strb	r0, [r1, #0]
    b	.L_skip_5
.L_case_4:
    ldr	r1, =CardListParams
    ldr	r0, =0x000007FE
    ldrh	r1, [r1, #0]
    and	r0, r1
    cmp	r0, #0
    bne	.L_case_3
.L_skip_4:
    ldr	r0, =CardListScreen
    ldr	r3, =CardListScreen_menu_entries
    add	r0, r0, r3
    ldr	r1, [r0, #0]
    movs	r2, #65
    neg	r2, r2
    and	r1, r2
    str	r1, [r0, #0]
.L_case_3:
    ldr	r1, =CardListParams
    ldr	r0, =0x00000FFF
    ldrh	r2, [r1, #8]
    and	r0, r2
    ldr	r4, =CardListScreen
    cmp	r0, #5
    beq	.L_skip_6
    ldr	r0, [r1, #0]
    ldr	r1, =CardListParams_required_count_MASK
    and	r0, r1
    movs	r1, #128
    lsl	r1, r1, #4
    cmp	r0, r1
    bne	.L_skip_6
    ldr	r3, =CardListScreen_menu_entries
    add	r2, r4, r3
    ldr	r1, [r2, #0]
    movs	r0, #5
    neg	r0, r0
    and	r1, r0
    str	r1, [r2, #0]
    cmp	r5, #0
    beq	.L_skip_7
    movs	r0, #64
    orr	r1, r0
    str	r1, [r2, #0]
.L_skip_6:
    cmp	r5, #0
    bne	.L_skip_8
.L_skip_7:
    ldr	r1, =CardListScreen_menu_entries
    add	r0, r4, r1
    ldr	r1, [r0, #0]
    movs	r2, #53
    neg	r2, r2
    and	r1, r2
    str	r1, [r0, #0]
.L_skip_8:
    ldr	r3, =CardListScreen_menu_entries
    add	r2, r4, r3
    movs	r1, #193
    lsl	r1, r1, #5
    add	r0, r4, r1
    ldrb	r0, [r0, #0]
    lsl	r1, r0, #27
    lsr	r1, r1, #27
    ldr	r2, [r2, #0]
    add	r0, r2, #0
    lsr	r0, r1
    movs	r1, #1
    and	r0, r1
    cmp	r0, #0
    bne	.L_skip_5
    movs	r3, #0
.L_loop_2:
    add	r0, r2, #0
    lsr	r0, r3
    and	r0, r1
    cmp	r0, #0
    bne	.L_loop
    add	r3, #1
    cmp	r3, #15
    ble	.L_loop_2
.L_skip_5:
    bl	LoadListMenuPictures
    ldr	r0, =CardListScreen
    movs	r2, #193
    lsl	r2, r2, #5
    add	r0, r0, r2
    ldrb	r0, [r0, #0]
    lsl	r1, r0, #27
    lsr	r1, r1, #27
    movs	r0, #1
    bl	LoadListButton
    pop	{r4, r5}
    pop	{r0}
    bx	r0
    .ltorg
