.file "moveCardToOtherList.S"
.thumb
MoveCardToOtherList:
    push	{r4, r5, r6, r7, lr}
    mov	r7, sl
    mov	r6, r9
    mov	r5, r8
    push	{r5, r6, r7}
    sub	sp, #28
    lsl	r0, r0, #16
    lsr	r7, r0, #16
    lsl	r1, r1, #16
    lsr	r1, r1, #16
    str	r1, [sp, #4]
    lsl	r2, r2, #16
    lsr	r6, r2, #16
    movs	r0, #0
    str	r0, [sp, #8]
    ldr	r1, =CardListScreen
    mov	r8, r1
    movs	r2, #1
    neg	r2, r2
    str	r2, [sp, #20]
    str	r2, [sp, #16]
    ldr	r0, [sp, #4]
    add	r1, r7, #0
    add	r2, r6, #0
    bl	CanMoveCardToOtherList
    cmp	r0, #0
    bne	.L_skip
    movs	r0, #0
    b	.L_skip_2
    .ltorg
.L_skip:
    ldr	r0, =CARD_LIST_HALF_SIZE
    ldr	r3, [sp, #4]
    add	r1, r3, #0
    mul	r1, r0
    ldr	r0, =CardListData
    add	r1, r1, r0
    str	r1, [sp, #12]
    movs	r0, #150
    lsl	r0, r0, #5
    add	r4, r1, r0
    ldrh	r5, [r4, #0]
    str	r6, [sp, #0]
    movs	r0, #1
    movs	r1, #0
    add	r2, r7, #0
    bl	F_080AAD88
    ldr	r1, [sp, #4]
    lsl	r0, r1, #2
    add	r0, r8
    ldr	r2, =0x00001804
    add	r7, r0, r2
    ldrb	r3, [r7, #0]
    lsl	r0, r3, #26
    cmp	r0, #0
    blt	.L_skip_3
    ldrh	r4, [r4, #0]
    cmp	r5, r4
    beq	.L_skip_3
    ldr	r4, [sp, #12]
    ldr	r1, =0x000070C0
    add	r0, r4, r1
    ldr	r1, [r0, #0]
    lsl	r1, r1, #12
    lsr	r1, r1, #24
    ldr	r0, [sp, #4]
    add	r2, r6, #0
    bl	FindRowOfCard
    add	r5, r0, #0
    ldr	r0, [r7, #0]
    lsl	r1, r0, #14
    lsr	r0, r1, #20
    sub	r5, r5, r0
    cmp	r5, #4
    bhi	.L_skip_3
    add	r5, r5, r0
    str	r5, [sp, #16]
.L_skip_3:
    ldr	r4, [sp, #4]
    add	r4, #1
    movs	r2, #1
    mov	r9, r2
    mov	r3, r9
    and	r3, r4
    mov	r9, r3
    mov	r0, r9
    add	r1, r6, #0
    bl	StartCardFlight
    ldr	r0, =CARD_LIST_HALF_SIZE
    mov	r7, r9
    mul	r7, r0
    add	r0, r7, #0
    ldr	r1, =CardListData
    add	r0, r0, r1
    str	r0, [sp, #12]
    mov	r0, r9
    add	r1, r6, #0
    bl	FindCardInList
    add	r7, r0, #0
    ldr	r2, [sp, #12]
    ldr	r3, =0x000070C0
    add	r2, r2, r3
    mov	r8, r2
    ldr	r1, [r2, #0]
    lsl	r1, r1, #12
    lsr	r1, r1, #24
    mov	r0, r9
    add	r2, r6, #0
    bl	FindRowOfCard
    add	r5, r0, #0
    movs	r1, #0
.L_F_080B1574:
    ldr	r0, =CardListScreen
    mov	sl, r0
    movs	r0, #240
    lsl	r0, r0, #1
    ldr	r2, =CardListScreen + 0x180C
    ldrh	r2, [r2, #0]
    and	r0, r2
    str	r4, [sp, #24]
    cmp	r0, #32
    bne	.L_skip_4
    movs	r1, #1
.L_skip_4:
    add	r0, r1, #0
    mov	r1, r9
    add	r2, r7, #0
    bl	F_080AAAE0
    cmp	r0, #0
    bne	.L_skip_5
    b	.L_skip_6
.L_skip_5:
    mov	r3, r8
    ldr	r0, [r3, #0]
    lsl	r0, r0, #12
    lsr	r0, r0, #24
    lsl	r0, r0, #1
    ldr	r4, [sp, #12]
    movs	r7, #150
    lsl	r7, r7, #5
    add	r1, r4, r7
    add	r1, r1, r0
    ldrh	r1, [r1, #0]
    mov	r8, r1
    mov	r0, r9
    lsl	r1, r0, #2
    add	r1, sl
    ldr	r2, =0x00001804
    add	r0, r1, r2
    ldr	r0, [r0, #0]
    lsl	r0, r0, #14
    lsr	r4, r0, #20
    ldr	r3, =0x00001806
    add	r1, r1, r3
    ldrh	r1, [r1, #0]
    lsl	r0, r1, #22
    lsr	r6, r0, #24
    add	r7, r4, r6
    mov	r0, r8
    cmp	r0, #0
    bne	.L_skip_7
    movs	r6, #2
    movs	r4, #0
    ldr	r1, =CardListData
    ldr	r2, =2 * CARD_LIST_HALF_SIZE
    add	r0, r1, r2
    ldr	r0, [r0, #0]
    lsl	r0, r0, #13
    lsr	r0, r0, #28
    cmp	r9, r0
    bne	.L_skip_8
    movs	r3, #9
    str	r3, [sp, #8]
.L_skip_8:
    movs	r7, #0
    str	r7, [sp, #20]
    b	.L_skip_9
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_7:
    ldr	r1, =CardListData
    ldr	r2, =2 * CARD_LIST_HALF_SIZE
    add	r0, r1, r2
    ldr	r0, [r0, #0]
    lsl	r0, r0, #13
    lsr	r0, r0, #28
    lsl	r0, r0, #2
    add	r0, sl
    ldr	r3, =0x00001804
    add	r0, r0, r3
    ldrb	r0, [r0, #0]
    lsl	r0, r0, #26
    cmp	r0, #0
    blt	.L_skip_11
    b	.L_skip_12
.L_skip_11:
    mov	r0, r8
    sub	r0, #1
    cmp	r7, r0
    blt	.L_skip_13
    add	r7, r0, #0
    movs	r0, #30
    ldr	r4, =CardListScreen + 0x180C
    ldrb	r4, [r4, #0]
    and	r0, r4
    cmp	r0, #2
    beq	.L_skip_14
    cmp	r0, #6
    bne	.L_skip_15
    mov	r0, r8
    cmp	r0, #44
    ble	.L_skip_16
    b	.L_skip_17
    .ltorg
.L_skip_15:
    mov	r1, r8
    cmp	r1, #69
    ble	.L_skip_16
    b	.L_skip_17
.L_skip_14:
    mov	r2, r8
    cmp	r2, #34
    ble	.L_skip_16
.L_skip_17:
    ldr	r1, =CardListScreen
    ldr	r3, =CardListScreen_no_groups
    add	r0, r1, r3
    movs	r2, #30
    ldrb	r0, [r0, #0]
    and	r2, r0
    add	r6, r1, #0
    cmp	r2, #2
    beq	.L_skip_18
    movs	r5, #56
    cmp	r2, #6
    bne	.L_skip_19
    movs	r5, #36
    b	.L_skip_19
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_18:
    movs	r5, #28
.L_skip_19:
    ldr	r4, =0x0000180C
    add	r0, r6, r4
    movs	r2, #30
    ldrb	r0, [r0, #0]
    and	r2, r0
    cmp	r2, #2
    beq	.L_skip_20
    cmp	r2, #6
    bne	.L_skip_21
    add	r0, r7, #0
    movs	r1, #9
    b	.L_skip_22
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_21:
    add	r0, r7, #0
    movs	r1, #14
    b	.L_skip_22
.L_skip_20:
    add	r0, r7, #0
    movs	r1, #7
.L_skip_22:
    bl	__modsi3
    add	r0, r5, r0
    lsl	r0, r0, #16
    lsr	r0, r0, #16
    add	r6, r0, #0
    sub	r0, r7, r6
    lsl	r0, r0, #16
    lsr	r4, r0, #16
    b	.L_skip_9
.L_skip_13:
    sub	r1, r7, r6
    movs	r0, #30
    ldr	r2, =CardListScreen + 0x180C
    ldrb	r2, [r2, #0]
    and	r0, r2
    cmp	r0, #2
    beq	.L_skip_23
    cmp	r0, #6
    bne	.L_skip_24
    mov	r0, r8
    sub	r0, #45
    b	.L_skip_25
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_24:
    mov	r0, r8
    sub	r0, #70
.L_skip_25:
    cmp	r1, r0
    bgt	.L_skip_26
    b	.L_skip_9
.L_skip_23:
    mov	r0, r8
    sub	r0, #35
    cmp	r1, r0
    bgt	.L_skip_26
    b	.L_skip_9
.L_skip_26:
    ldr	r1, =CardListScreen
    ldr	r3, =CardListScreen_no_groups
    add	r0, r1, r3
    movs	r2, #30
    ldrb	r0, [r0, #0]
    and	r2, r0
    add	r6, r1, #0
    cmp	r2, #2
    beq	.L_skip_27
    cmp	r2, #6
    bne	.L_skip_28
    mov	r4, r8
    cmp	r4, #44
    ble	.L_skip_16
    b	.L_skip_29
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_28:
    mov	r0, r8
    cmp	r0, #69
    ble	.L_skip_16
    b	.L_skip_29
.L_skip_27:
    mov	r1, r8
    cmp	r1, #34
    bgt	.L_skip_29
.L_skip_16:
    movs	r4, #0
    lsl	r0, r7, #16
    lsr	r6, r0, #16
    b	.L_skip_9
.L_skip_29:
    mov	r5, r8
    ldr	r2, =0x0000180C
    add	r0, r6, r2
    movs	r1, #30
    ldrb	r0, [r0, #0]
    and	r1, r0
    cmp	r1, #2
    beq	.L_skip_30
    cmp	r1, #6
    bne	.L_skip_31
    add	r0, r5, #0
    movs	r1, #9
    b	.L_skip_32
    .ltorg
.L_skip_31:
    add	r0, r5, #0
    movs	r1, #14
    b	.L_skip_32
.L_skip_30:
    add	r0, r5, #0
    movs	r1, #7
.L_skip_32:
    bl	__modsi3
    sub	r5, r5, r0
    cmp	r5, r8
    bne	.L_skip_33
    ldr	r3, =0x0000180C
    add	r0, r6, r3
    movs	r2, #30
    ldrb	r0, [r0, #0]
    and	r2, r0
    cmp	r2, #2
    beq	.L_skip_34
    cmp	r2, #6
    bne	.L_skip_35
    add	r0, r5, #0
    sub	r0, #45
    b	.L_skip_36
    .ltorg
.L_skip_35:
    add	r0, r5, #0
    sub	r0, #70
    b	.L_skip_36
.L_skip_34:
    add	r0, r5, #0
    sub	r0, #35
    b	.L_skip_36
.L_skip_33:
    ldr	r4, =0x0000180C
    add	r0, r6, r4
    movs	r2, #30
    ldrb	r0, [r0, #0]
    and	r2, r0
    cmp	r2, #2
    beq	.L_skip_37
    cmp	r2, #6
    bne	.L_skip_38
    add	r0, r5, #0
    sub	r0, #36
    b	.L_skip_36
    .ltorg
.L_skip_38:
    add	r0, r5, #0
    sub	r0, #56
    b	.L_skip_36
.L_skip_37:
    add	r0, r5, #0
    sub	r0, #28
.L_skip_36:
    lsl	r0, r0, #16
    lsr	r1, r0, #16
    add	r4, r1, #0
    sub	r0, r7, r4
    lsl	r0, r0, #16
    lsr	r6, r0, #16
    b	.L_skip_9
.L_skip_12:
    cmp	r7, r8
    blt	.L_skip_39
    mov	r7, r8
    sub	r7, #1
    mov	r0, r8
    cmp	r0, #4
    ble	.L_skip_40
    movs	r6, #4
    mov	r0, r8
    sub	r0, #5
    b	.L_skip_41
.L_skip_39:
    mov	r0, r8
    sub	r0, #5
    cmp	r4, r0
    ble	.L_skip_42
    mov	r1, r8
    cmp	r1, #4
    bgt	.L_skip_41
.L_skip_40:
    movs	r4, #0
    lsl	r0, r7, #16
    lsr	r6, r0, #16
    b	.L_skip_42
.L_skip_41:
    lsl	r0, r0, #16
    lsr	r4, r0, #16
.L_skip_42:
    ldr	r1, =CardListScreen
    movs	r0, #1
    ldr	r2, [sp, #24]
    and	r0, r2
    lsl	r0, r0, #2
    add	r0, r0, r1
    ldr	r3, =0x00001804
    add	r0, r0, r3
    ldr	r0, [r0, #0]
    lsl	r1, r0, #14
    lsr	r0, r1, #20
    sub	r5, r5, r0
    cmp	r5, #4
    bhi	.L_skip_9
    add	r5, r5, r0
    str	r5, [sp, #20]
.L_skip_9:
    ldr	r0, =CardListScreen
    movs	r1, #1
    ldr	r7, [sp, #24]
    and	r1, r7
    lsl	r1, r1, #2
    add	r1, r1, r0
    ldr	r0, =0x00001804
    add	r3, r1, r0
    ldr	r0, [r3, #0]
    lsl	r0, r0, #14
    lsr	r5, r0, #20
    ldr	r2, =0x00001806
    add	r1, r1, r2
    movs	r2, #255
    and	r2, r6
    lsl	r2, r2, #2
    ldr	r0, =0xFFFFFC03
    ldrh	r7, [r1, #0]
    and	r0, r7
    orr	r0, r2
    strh	r0, [r1, #0]
    ldr	r7, =0x00000FFF
    add	r1, r4, #0
    and	r1, r7
    lsl	r1, r1, #6
    ldr	r0, [r3, #0]
    ldr	r2, =0xFFFC003F
    and	r0, r2
    orr	r0, r1
    str	r0, [r3, #0]
    mov	r0, r8
    cmp	r0, #0
    bne	.L_skip_43
    ldr	r2, [sp, #12]
    ldr	r3, =0x000070C0
    add	r1, r2, r3
    add	r0, r7, #0
    ldrh	r4, [r1, #0]
    orr	r0, r4
    strh	r0, [r1, #0]
    b	.L_skip_6
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_43:
    add	r2, r4, r6
    lsl	r2, r2, #1
    ldr	r0, [sp, #12]
    ldr	r1, =0x000070C0
    add	r3, r0, r1
    ldr	r0, [r3, #0]
    lsl	r0, r0, #12
    lsr	r0, r0, #24
    lsl	r1, r0, #2
    add	r1, r1, r0
    lsl	r0, r1, #4
    sub	r0, r0, r1
    lsl	r0, r0, #5
    add	r2, r2, r0
    ldr	r4, [sp, #12]
    ldr	r1, =0x000012E8
    add	r0, r4, r1
    add	r0, r0, r2
    add	r1, r7, #0
    ldrh	r0, [r0, #0]
    and	r1, r0
    ldr	r0, =0xFFFFF000
    ldrh	r2, [r3, #0]
    and	r0, r2
    orr	r0, r1
    strh	r0, [r3, #0]
.L_skip_6:
    ldr	r7, =CardListScreen
    ldr	r3, =CardListScreen_scroll
    add	r1, r7, r3
    movs	r6, #32
    add	r0, r6, #0
    ldrb	r1, [r1, #0]
    and	r0, r1
    cmp	r0, #0
    beq	.L_skip_44
    bl	DrawFirstListPictures
.L_skip_44:
    ldr	r4, =CardListScreen_scroll + 0x4
    add	r1, r7, r4
    add	r0, r6, #0
    ldrb	r1, [r1, #0]
    and	r0, r1
    cmp	r0, #0
    beq	.L_skip_45
    bl	DrawSecondListPictures
.L_skip_45:
    ldr	r0, [sp, #16]
    cmp	r0, #0
    blt	.L_skip_46
    ldr	r0, [sp, #4]
    ldr	r1, [sp, #16]
    bl	DrawListRow
.L_skip_46:
    ldr	r1, [sp, #20]
    cmp	r1, #0
    blt	.L_skip_47
    movs	r0, #1
    ldr	r2, [sp, #24]
    and	r0, r2
    add	r2, r5, #0
    bl	F_080B3480
.L_skip_47:
    bl	F_080B986C
    bl	F_080ABE58
    ldr	r3, =CardListScreen_rows_blended
    add	r2, r7, r3
    ldr	r4, [sp, #8]
    lsl	r1, r4, #1
    movs	r0, #63
    neg	r0, r0
.L_skip_10:
    ldrb	r7, [r2, #0]
    and	r0, r7
    orr	r0, r1
    strb	r0, [r2, #0]
    movs	r0, #1
.L_skip_2:
    add	sp, #28
    pop	{r3, r4, r5}
    mov	r8, r3
    mov	r9, r4
    mov	sl, r5
    pop	{r4, r5, r6, r7}
    pop	{r1}
    bx	r1
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
