.file "_F_080D40A8.S"
.thumb
F_080D40A8:
    push	{r4, r5, lr}
    ldr	r1, .L_pool
    ldr	r2, .L_pool_2
    add	r0, r1, r2
    ldrb	r0, [r0, #0]
    add	r2, r1, #0
    cmp	r0, #4
    bls	.L_skip
    b	.L_return
.L_skip:
    lsl	r0, r0, #2
    ldr	r1, .L_pool_3
    add	r0, r0, r1
    ldr	r0, [r0, #0]
    mov	pc, r0
.L_pool:
    .word CardListScreen
.L_pool_2:
    .word 0x00001901
.L_pool_3:
    .word .L_jumptable
.L_jumptable:
    .word .L_case
    .word .L_case_2
    .word .L_case_3
    .word .L_case_4
    .word .L_case_5
.L_case:
    bl	F_080D4038
    ldr	r1, .L_pool_4
    ldr	r3, .L_pool_5
    add	r2, r1, r3
    movs	r0, #0
    strb	r0, [r2, #0]
    ldr	r4, .L_pool_6
    add	r1, r1, r4
    movs	r0, #1
    strb	r0, [r1, #0]
    movs	r0, #0
    bl	DrawSortOrderBox
    b	.L_return
    .hword 0x0000   @ pad to 4-byte boundary before the pool
.L_pool_4:
    .word CardListScreen
.L_pool_5:
    .word 0x00001902
.L_pool_6:
    .word 0x00001901
.L_case_2:
    ldr	r5, .L_pool_7
    add	r3, r2, r5
    ldrb	r0, [r3, #0]
    add	r1, r0, #0
    cmp	r1, #8
    bls	.L_skip_2
    ldr	r1, .L_pool_8
    add	r0, r2, r1
    movs	r2, #0
    movs	r1, #2
    strb	r1, [r0, #0]
    strb	r2, [r3, #0]
.L_loop:
    bl	DrawOpenSortBox
    b	.L_return
    .hword 0x0000   @ pad to 4-byte boundary before the pool
.L_pool_7:
    .word 0x00001902
.L_pool_8:
    .word 0x00001901
.L_skip_2:
    add	r0, #1
    strb	r0, [r3, #0]
    add	r0, r1, #0
    bl	DrawSortOrderBox
    b	.L_return
.L_case_3:
    ldr	r0, .L_pool_9
    movs	r2, #164
    lsl	r2, r2, #1
    add	r4, r0, r2
    movs	r0, #32
    ldrh	r3, [r4, #0]
    and	r0, r3
    cmp	r0, #0
    beq	.L_skip_3
    bl	GetPreviousSortOrder
    ldr	r2, .L_pool_10
    ldr	r5, .L_pool_11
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
    ldr	r2, .L_pool_10
    ldr	r1, .L_pool_11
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
    ldr	r4, .L_pool_12
    and	r4, r1
    cmp	r4, #0
    beq	.L_skip_5
    ldr	r2, .L_pool_13
    ldr	r3, .L_pool_10
    ldr	r4, .L_pool_11
    add	r0, r3, r4
    ldr	r5, .L_pool_14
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
    ldr	r5, .L_pool_15
    add	r1, r3, r5
    movs	r0, #0
    strb	r0, [r1, #0]
    ldr	r0, .L_pool_16
    add	r3, r3, r0
    b	.L_skip_6
    .hword 0x0000   @ pad to 4-byte boundary before the pool
.L_pool_9:
    .word SysState
.L_pool_10:
    .word CardListScreen
.L_pool_11:
    .word 0x00001821
.L_pool_12:
    .word 0x00000101
.L_pool_13:
    .word PackOpening
.L_pool_14:
    .word 0x000017A4
.L_pool_15:
    .word 0x00001902
.L_pool_16:
    .word 0x00001901
.L_skip_5:
    movs	r0, #128
    lsl	r0, r0, #2
    and	r0, r1
    lsl	r0, r0, #16
    lsr	r3, r0, #16
    cmp	r3, #0
    beq	.L_skip_7
    ldr	r2, .L_pool_17
    ldr	r3, .L_pool_18
    ldr	r1, .L_pool_19
    add	r0, r3, r1
    ldr	r5, .L_pool_20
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
    ldr	r1, .L_pool_21
    add	r0, r3, r1
    strb	r4, [r0, #0]
    ldr	r2, .L_pool_22
    add	r3, r3, r2
.L_skip_6:
    movs	r0, #3
    strb	r0, [r3, #0]
    b	.L_loop
.L_pool_17:
    .word PackOpening
.L_pool_18:
    .word CardListScreen
.L_pool_19:
    .word 0x00001821
.L_pool_20:
    .word 0x000017A4
.L_pool_21:
    .word 0x00001902
.L_pool_22:
    .word 0x00001901
.L_skip_7:
    movs	r0, #2
    and	r0, r1
    cmp	r0, #0
    bne	.L_skip_8
    b	.L_loop
.L_skip_8:
    ldr	r2, .L_pool_23
    ldr	r4, .L_pool_24
    add	r2, r2, r4
    movs	r0, #125
    neg	r0, r0
    ldrb	r5, [r2, #0]
    and	r0, r5
    movs	r1, #48
    orr	r0, r1
    strb	r0, [r2, #0]
    ldr	r0, .L_pool_25
    ldr	r2, .L_pool_26
    add	r1, r0, r2
    strb	r3, [r1, #0]
    ldr	r3, .L_pool_27
    add	r0, r0, r3
    movs	r1, #3
    strb	r1, [r0, #0]
    b	.L_loop
.L_pool_23:
    .word PackOpening
.L_pool_24:
    .word 0x000017A4
.L_pool_25:
    .word CardListScreen
.L_pool_26:
    .word 0x00001902
.L_pool_27:
    .word 0x00001901
.L_case_4:
    ldr	r5, .L_pool_28
    add	r4, r2, r5
    ldrb	r0, [r4, #0]
    cmp	r0, #8
    bls	.L_skip_9
    movs	r0, #0
    strb	r0, [r4, #0]
    ldr	r3, .L_pool_29
    add	r1, r2, r3
    movs	r0, #4
    strb	r0, [r1, #0]
    b	.L_return
.L_pool_28:
    .word 0x00001902
.L_pool_29:
    .word 0x00001901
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
    ldr	r0, .L_pool_30
    ldr	r1, .L_pool_31
    add	r4, r0, r1
    ldrb	r1, [r4, #0]
    lsl	r0, r1, #25
    lsr	r0, r0, #27
    cmp	r0, #11
    bls	.L_skip_10
    ldr	r0, [r4, #0]
    ldr	r1, .L_pool_32
    and	r0, r1
    movs	r1, #128
    lsl	r1, r1, #3
    orr	r0, r1
    str	r0, [r4, #0]
    movs	r0, #2
    bl	PlaySfx
    b	.L_skip_11
.L_pool_30:
    .word PackOpening
.L_pool_31:
    .word 0x000017A4
.L_pool_32:
    .word 0xFFFE01FF
.L_skip_10:
    ldr	r0, .L_pool_1
    ldr	r2, .L_pool_34
    add	r0, r0, r2
    ldrb	r0, [r0, #0]
    lsl	r0, r0, #26
    lsr	r0, r0, #28
    lsl	r1, r1, #24
    lsr	r1, r1, #31
    bl	SortShownList
    ldr	r0, .L_pool_35
    ldr	r3, .L_pool_36
    add	r0, r0, r3
    ldrh	r0, [r0, #0]
    lsl	r0, r0, #20
    lsr	r0, r0, #20
    bl	DrawCountOfRow
    bl	DarkenOtherRows
    ldr	r0, [r4, #0]
    ldr	r1, .L_pool_37
    and	r0, r1
    str	r0, [r4, #0]
    movs	r0, #1
    bl	PlaySfx
.L_skip_11:
    ldr	r0, .L_pool_33
    ldr	r4, .L_pool_38
    add	r0, r0, r4
    movs	r1, #0
    strb	r1, [r0, #0]
.L_return:
    pop	{r4, r5}
    pop	{r0}
    bx	r0
    .hword 0x0000   @ pad to 4-byte boundary before the pool
.L_pool_33:
.L_pool_1:
    .word CardListScreen
.L_pool_34:
    .word 0x00001821
.L_pool_35:
    .word CardListData
.L_pool_36:
    .word 0x000070C0
.L_pool_37:
    .word 0xFFFE01FF
.L_pool_38:
    .word 0x00001901
