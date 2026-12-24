.file "switchCardList.S"
.thumb
SwitchCardList:
    push	{r4, r5, r6, r7, lr}
    lsl	r0, r0, #16
    lsr	r5, r0, #16
    ldr	r1, =CardListData
    ldr	r2, =2 * CARD_LIST_HALF_SIZE
    add	r0, r1, r2
    ldr	r0, [r0, #0]
    lsl	r3, r0, #13
    lsr	r0, r3, #28
    add	r7, r1, #0
    cmp	r0, r5
    bne	.L_skip
    b	.L_return
.L_skip:
    ldr	r6, =0x0000E189
    add	r0, r7, r6
    movs	r1, #120
    ldrb	r0, [r0, #0]
    and	r1, r0
    cmp	r1, #8
    beq	.L_skip_2
    cmp	r1, #24
    beq	.L_skip_2
    b	.L_return
.L_skip_2:
    add	r0, r5, #1
    movs	r1, #1
    and	r0, r1
    ldr	r1, =CARD_LIST_HALF_SIZE
    mul	r1, r0
    add	r0, r1, r7
    ldr	r2, =0x000070C0
    add	r0, r0, r2
    ldr	r0, [r0, #0]
    lsl	r0, r0, #12
    lsr	r0, r0, #24
    lsl	r0, r0, #1
    add	r0, r0, r1
    movs	r6, #150
    lsl	r6, r6, #5
    add	r1, r7, r6
    add	r0, r0, r1
    ldrh	r0, [r0, #0]
    cmp	r0, #0
    bne	.L_skip_3
    movs	r4, #2
    b	.L_skip_4
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_3:
    ldr	r1, =CardListScreen
    lsr	r0, r3, #28
    lsl	r0, r0, #2
    add	r0, r0, r1
    ldr	r2, =0x00001804
    add	r0, r0, r2
    ldrb	r0, [r0, #0]
    lsl	r0, r0, #26
    cmp	r0, #0
    bge	.L_skip_5
    lsr	r0, r3, #28
    lsl	r0, r0, #2
    add	r0, r0, r1
    ldr	r3, =0x00001806
    add	r0, r0, r3
    ldrh	r0, [r0, #0]
    lsl	r0, r0, #22
    lsr	r2, r0, #24
    ldr	r6, =CardListScreen_no_groups
    add	r0, r1, r6
    movs	r1, #30
    ldrb	r0, [r0, #0]
    and	r1, r0
    cmp	r1, #2
    beq	.L_skip_6
    cmp	r1, #6
    bne	.L_skip_7
    add	r0, r2, #0
    movs	r1, #9
    b	.L_skip_8
    .ltorg
.L_skip_7:
    add	r0, r2, #0
    movs	r1, #14
    b	.L_skip_8
.L_skip_6:
    add	r0, r2, #0
    movs	r1, #7
.L_skip_8:
    bl	__divsi3
    lsl	r0, r0, #16
    lsr	r0, r0, #16
    add	r4, r0, #0
    b	.L_skip_4
.L_skip_5:
    lsr	r0, r3, #28
    lsl	r0, r0, #2
    add	r0, r0, r1
    ldr	r1, =0x00001806
    add	r0, r0, r1
    ldrh	r0, [r0, #0]
    lsl	r0, r0, #22
    lsr	r4, r0, #24
.L_skip_4:
    ldr	r3, =0x0000E188
    add	r2, r7, r3
    movs	r0, #15
    and	r0, r5
    lsl	r0, r0, #15
    ldr	r3, [r2, #0]
    ldr	r1, =0xFFF87FFF
    and	r3, r1
    orr	r3, r0
    str	r3, [r2, #0]
    lsl	r2, r3, #13
    lsr	r0, r2, #28
    ldr	r5, =CARD_LIST_HALF_SIZE
    add	r1, r0, #0
    mul	r1, r5
    add	r1, r1, r7
    ldr	r6, =0x000070C0
    add	r0, r1, r6
    ldr	r0, [r0, #0]
    lsl	r0, r0, #12
    lsr	r0, r0, #24
    lsl	r0, r0, #1
    movs	r6, #150
    lsl	r6, r6, #5
    add	r1, r1, r6
    add	r1, r1, r0
    ldrh	r0, [r1, #0]
    cmp	r0, #0
    bne	.L_skip_9
    bl	ShowEmptyCardList
    b	.L_skip_10
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_9:
    lsr	r0, r2, #28
    mul	r0, r5
    add	r0, r0, r7
    ldr	r1, =0x000070C0
    add	r0, r0, r1
    ldr	r0, [r0, #0]
    lsl	r0, r0, #12
    lsr	r0, r0, #24
    lsl	r0, r0, #1
    lsr	r1, r2, #28
    mul	r1, r5
    add	r0, r0, r1
    movs	r5, #150
    lsl	r5, r5, #5
    add	r1, r7, r5
    add	r0, r0, r1
    ldrh	r0, [r0, #0]
    sub	r0, #1
    lsl	r0, r0, #16
    lsr	r6, r0, #16
    ldr	r1, =CardListScreen
    lsr	r0, r2, #28
    lsl	r0, r0, #2
    add	r0, r0, r1
    ldr	r5, =0x00001804
    add	r0, r0, r5
    ldrb	r0, [r0, #0]
    lsl	r0, r0, #26
    add	r5, r1, #0
    cmp	r0, #0
    blt	.L_skip_11
    b	.L_skip_12
.L_skip_11:
    movs	r0, #240
    lsl	r0, r0, #11
    and	r3, r0
    movs	r0, #128
    lsl	r0, r0, #8
    cmp	r3, r0
    bne	.L_skip_13
    ldr	r1, =0x0000180C
    add	r0, r5, r1
    movs	r1, #30
    ldrb	r0, [r0, #0]
    and	r1, r0
    cmp	r1, #2
    beq	.L_skip_14
    cmp	r1, #6
    bne	.L_skip_15
    lsl	r0, r4, #3
    add	r0, r0, r4
    b	.L_skip_16
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_15:
    lsl	r0, r4, #3
    sub	r0, r0, r4
    lsl	r0, r0, #17
    b	.L_skip_17
.L_skip_14:
    lsl	r0, r4, #3
    sub	r0, r0, r4
.L_skip_16:
    lsl	r0, r0, #16
.L_skip_17:
    lsr	r0, r0, #16
    add	r3, r0, #0
    ldr	r2, =0x0000E188
    add	r0, r7, r2
    ldr	r0, [r0, #0]
    lsl	r0, r0, #13
    lsr	r0, r0, #28
    lsl	r0, r0, #2
    add	r0, r0, r5
    ldr	r1, =0x00001804
    add	r0, r0, r1
    ldr	r0, [r0, #0]
    lsl	r0, r0, #14
    lsr	r0, r0, #20
    add	r0, r0, r3
    cmp	r0, r6
    ble	.L_skip_18
    ldr	r2, =0x0000180C
    add	r0, r5, r2
    movs	r1, #30
    ldrb	r0, [r0, #0]
    and	r1, r0
    cmp	r1, #2
    beq	.L_skip_19
    cmp	r1, #6
    bne	.L_skip_20
    add	r0, r6, #0
    movs	r1, #9
    b	.L_skip_21
    .ltorg
.L_skip_20:
    add	r0, r6, #0
    movs	r1, #14
    b	.L_skip_21
.L_skip_19:
    add	r0, r6, #0
    movs	r1, #7
.L_skip_21:
    bl	__divsi3
    add	r1, r0, #0
    ldr	r3, =0x0000180C
    add	r0, r5, r3
    movs	r2, #30
    ldrb	r0, [r0, #0]
    and	r2, r0
    cmp	r2, #2
    beq	.L_skip_22
    cmp	r2, #6
    bne	.L_skip_23
    lsl	r0, r1, #3
    add	r0, r0, r1
    b	.L_skip_24
    .ltorg
.L_skip_23:
    lsl	r0, r1, #3
    sub	r0, r0, r1
    lsl	r0, r0, #17
    b	.L_skip_25
.L_skip_22:
    lsl	r0, r1, #3
    sub	r0, r0, r1
.L_skip_24:
    lsl	r0, r0, #16
.L_skip_25:
    lsr	r0, r0, #16
    add	r3, r0, #0
.L_skip_18:
    ldr	r1, =0x0000E188
    add	r0, r7, r1
    ldr	r1, [r0, #0]
    lsl	r1, r1, #13
    lsr	r1, r1, #28
    lsl	r1, r1, #2
    add	r1, r1, r5
    ldr	r2, =0x00001806
    add	r1, r1, r2
    movs	r2, #255
    and	r2, r3
    lsl	r2, r2, #2
    ldr	r0, =0xFFFFFC03
    ldrh	r3, [r1, #0]
    and	r0, r3
    orr	r0, r2
    strh	r0, [r1, #0]
    b	.L_skip_26
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_13:
    lsr	r0, r2, #28
    lsl	r0, r0, #2
    add	r1, r0, r5
    add	r2, r4, #1
    ldr	r3, =0x0000180C
    add	r0, r5, r3
    movs	r3, #30
    ldrb	r0, [r0, #0]
    and	r3, r0
    cmp	r3, #2
    beq	.L_skip_27
    cmp	r3, #6
    bne	.L_skip_28
    lsl	r0, r2, #3
    add	r0, r0, r2
    b	.L_skip_29
    .ltorg
.L_skip_28:
    lsl	r0, r2, #3
    sub	r0, r0, r2
    lsl	r0, r0, #1
    b	.L_skip_29
.L_skip_27:
    lsl	r0, r2, #3
    sub	r0, r0, r2
.L_skip_29:
    sub	r0, #1
    ldr	r3, =0x00001806
    add	r2, r1, r3
    movs	r1, #255
    and	r1, r0
    lsl	r1, r1, #2
    ldr	r0, =0xFFFFFC03
    ldrh	r3, [r2, #0]
    and	r0, r3
    orr	r0, r1
    strh	r0, [r2, #0]
    b	.L_skip_26
    .ltorg
.L_skip_12:
    lsr	r0, r2, #28
    lsl	r0, r0, #2
    add	r0, r0, r5
    ldr	r1, =0x00001806
    add	r0, r0, r1
    movs	r2, #255
    and	r2, r4
    lsl	r2, r2, #2
    ldr	r1, =0xFFFFFC03
    ldrh	r3, [r0, #0]
    and	r1, r3
    orr	r1, r2
    strh	r1, [r0, #0]
.L_skip_26:
    add	r4, r5, #0
    ldr	r0, =CardListData
    ldr	r1, =2 * CARD_LIST_HALF_SIZE
    add	r0, r0, r1
    ldr	r0, [r0, #0]
    lsl	r3, r0, #13
    lsr	r0, r3, #28
    lsl	r0, r0, #2
    add	r0, r0, r4
    ldr	r2, =0x00001804
    add	r0, r0, r2
    ldr	r1, [r0, #0]
    lsl	r1, r1, #14
    lsr	r1, r1, #20
    lsr	r0, r3, #28
    lsl	r0, r0, #2
    add	r0, r0, r4
    add	r2, #2
    add	r0, r0, r2
    ldrh	r0, [r0, #0]
    lsl	r0, r0, #22
    lsr	r0, r0, #24
    add	r1, r1, r0
    cmp	r1, r6
    blt	.L_skip_30
    lsr	r2, r3, #28
    lsl	r2, r2, #2
    add	r2, r2, r4
    lsr	r0, r3, #28
    lsl	r0, r0, #2
    add	r0, r0, r4
    ldr	r3, =0x00001804
    add	r0, r0, r3
    ldr	r1, [r0, #0]
    lsl	r1, r1, #14
    lsr	r1, r1, #20
    sub	r1, r6, r1
    ldr	r6, =0x00001806
    add	r2, r2, r6
    movs	r0, #255
    and	r1, r0
    lsl	r1, r1, #2
    ldr	r0, =0xFFFFFC03
    ldrh	r3, [r2, #0]
    and	r0, r3
    orr	r0, r1
    strh	r0, [r2, #0]
.L_skip_30:
    ldr	r6, =0x00001818
    add	r1, r5, r6
    movs	r0, #63
    neg	r0, r0
    ldrb	r2, [r1, #0]
    and	r0, r2
    strb	r0, [r1, #0]
    movs	r0, #2
    bl	SetCardMotion
    bl	ShowCardAtCursor
.L_skip_10:
    ldr	r0, =CardListData
    ldr	r3, =2 * CARD_LIST_HALF_SIZE
    add	r0, r0, r3
    ldr	r0, [r0, #0]
    movs	r1, #240
    lsl	r1, r1, #11
    and	r0, r1
    movs	r1, #128
    lsl	r1, r1, #8
    cmp	r0, r1
    bne	.L_skip_31
    movs	r0, #2
    bl	CopyDeckEditMap
    b	.L_skip_32
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_31:
    movs	r0, #1
    bl	CopyDeckEditMap
.L_skip_32:
    movs	r0, #0
    bl	PlaySfx
.L_return:
    pop	{r4, r5, r6, r7}
    pop	{r0}
    bx	r0
    .hword 0x0000   @ pad to 4-byte boundary
