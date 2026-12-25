.file "chooseRelatedCard.S"
.thumb
ChooseRelatedCard:
    push	{r4, r5, r6, r7, lr}
    mov	r7, sl
    mov	r6, r9
    mov	r5, r8
    push	{r5, r6, r7}
    sub	sp, #12
    ldr	r0, .L_pool
    mov	r9, r0
    ldr	r0, .L_pool_2
    add	r0, r9
    ldr	r4, [r0, #0]
    ldr	r0, .L_pool_3
    add	r0, r9
    ldrh	r0, [r0, #0]
    lsr	r2, r0, #4
    ldr	r1, .L_pool_4
    add	r1, r9
    movs	r0, #3
    ldrb	r1, [r1, #0]
    and	r0, r1
    lsl	r0, r0, #12
    orr	r0, r2
    lsl	r1, r0, #16
    movs	r2, #1
    lsr	r3, r1, #29
    str	r3, [sp, #8]
    lsr	r1, r1, #28
    mov	r8, r1
    mov	r5, r8
    and	r5, r2
    mov	r8, r5
    ldr	r2, .L_pool_5
    add	r1, r2, #0
    add	r7, r1, #0
    and	r7, r0
    movs	r6, #0
    ldr	r3, .L_pool_6
    add	r3, r9
    mov	sl, r3
    ldrb	r0, [r3, #0]
    cmp	r0, #0
    beq	.L_skip
    cmp	r0, #2
    beq	.L_skip_2
    b	.L_skip_3
    .hword 0x0000   @ pad to 4-byte boundary before the pool
.L_pool:
    .word CardListScreen
.L_pool_2:
    .word 0x000018F4
.L_pool_3:
    .word 0x000018EE
.L_pool_4:
    .word 0x000018F0
.L_pool_5:
    .word 0x00000FFF
.L_pool_6:
    .word 0x00001901
.L_skip:
    ldr	r0, .L_pool_7
    ldr	r4, .L_pool_8
    movs	r2, #144
    lsl	r2, r2, #1
    movs	r5, #2
    str	r5, [sp, #0]
    add	r1, r4, #0
    movs	r3, #5
    bl	InitTextBox
    ldr	r0, .L_pool_9
    ldr	r2, .L_pool_10
    movs	r1, #0
    bl	ShowTextBoxFitted
    ldr	r0, .L_pool_11
    movs	r2, #136
    lsl	r2, r2, #2
    movs	r1, #26
    str	r1, [sp, #0]
    str	r6, [sp, #4]
    add	r1, r4, #0
    movs	r3, #6
    bl	InitOptionPicker
    ldr	r4, .L_pool_12
    add	r4, r9
    ldrb	r1, [r4, #0]
    lsr	r0, r1, #4
    movs	r1, #120
    str	r1, [sp, #0]
    movs	r1, #112
    str	r1, [sp, #4]
    movs	r1, #0
    movs	r2, #0
    movs	r3, #0
    bl	SetPickerOptions
    movs	r0, #16
    neg	r0, r0
    ldrb	r2, [r4, #0]
    and	r0, r2
    strb	r0, [r4, #0]
    mov	r3, sl
    strb	r5, [r3, #0]
    b	.L_skip_3
.L_pool_7:
    .word CardListTextBox
.L_pool_8:
    .word ScreenWork
.L_pool_9:
    .word 0x000A0014
.L_pool_10:
    .word str_select_related_cards
.L_pool_11:
    .word UnkRam_0203B4D0
.L_pool_12:
    .word 0x000018F8
.L_skip_2:
    bl	RunOptionPicker
    lsl	r0, r0, #16
    lsr	r6, r0, #16
    neg	r0, r6
    orr	r0, r6
    lsr	r0, r0, #31
    bl	RunTextBox
    lsl	r0, r0, #16
    cmp	r0, #0
    beq	.L_skip_5
    mov	r5, r9
    add	r0, r5, r6
    ldr	r1, .L_pool_13
    add	r0, r0, r1
    add	r2, r1, #0
    add	r2, r9
    movs	r1, #15
    ldrb	r0, [r0, #0]
.L_skip_4:
    and	r1, r0
    movs	r0, #16
    neg	r0, r0
    ldrb	r3, [r2, #0]
    and	r0, r3
    orr	r0, r1
    strb	r0, [r2, #0]
    movs	r4, #1
    mov	r5, r8
    eor	r4, r5
    add	r0, r4, #0
    add	r1, r7, #0
    bl	FindCardInList
    lsl	r0, r0, #16
    lsr	r6, r0, #16
    ldr	r0, .L_pool_14
    add	r1, r4, #0
    mul	r1, r0
    lsl	r0, r6, #2
    ldr	r4, .L_pool_15
    add	r0, r0, r4
    add	r5, r1, r0
    add	r0, r5, #0
    bl	DrawChosenCardInfo
    ldr	r0, .L_pool_16
    add	r4, r4, r0
    ldr	r0, [r4, #0]
    lsl	r0, r0, #13
    lsr	r0, r0, #28
    add	r1, r6, #0
    bl	DrawChosenCardCounts
    add	r0, r5, #0
    bl	LoadChosenCardPicture
    movs	r0, #2
    bl	SetCardMotion
    ldr	r0, [sp, #8]
    mov	r1, r8
    add	r2, r7, #0
    bl	MoveCardToOtherList
    movs	r0, #0
    mov	r1, sl
    strb	r0, [r1, #0]
    ldr	r1, .L_pool_17
    add	r1, r9
    sub	r0, #63
    ldrb	r2, [r1, #0]
    and	r0, r2
    strb	r0, [r1, #0]
    ldr	r2, .L_pool_18
    movs	r0, #3
    neg	r0, r0
    ldrb	r3, [r2, #0]
    and	r0, r3
    strb	r0, [r2, #0]
    ldr	r0, [r2, #0]
    ldr	r1, .L_pool_19
    and	r0, r1
    str	r0, [r2, #0]
    ldr	r0, .L_pool_20
    ldrh	r5, [r2, #0]
    and	r0, r5
    strh	r0, [r2, #0]
    b	.L_skip_3
    .hword 0x0000   @ pad to 4-byte boundary before the pool
.L_pool_13:
    .word 0x000018F8
.L_pool_14:
    .word 0x000070C4
.L_pool_15:
    .word CardListData
.L_pool_16:
    .word 0x0000E188
.L_pool_17:
    .word 0x00001818
.L_pool_18:
    .word CardListQueue
.L_pool_19:
    .word 0xFFF807FF
.L_pool_20:
    .word 0xFFFFF807
.L_skip_5:
    ldr	r0, .L_pool_1
    ldrb	r2, [r0, #7]
    add	r1, r2, #1
    ldr	r3, .L_pool_22
    add	r3, r9
    mov	sl, r3
    ldrb	r5, [r3, #0]
    lsl	r0, r5, #28
    lsr	r0, r0, #28
    cmp	r1, r0
    beq	.L_skip_3
    ldr	r0, .L_pool_23
    add	r0, r9
    add	r0, r2, r0
    ldrb	r0, [r0, #0]
    lsl	r1, r0, #2
    add	r0, r4, #4
    add	r0, r0, r1
    ldrh	r0, [r0, #0]
    bl	CardIdToNumber
    lsl	r0, r0, #16
    lsr	r7, r0, #16
    movs	r4, #1
    mov	r0, r8
    eor	r4, r0
    add	r0, r4, #0
    add	r1, r7, #0
    bl	FindCardInList
    lsl	r0, r0, #16
    lsr	r6, r0, #16
    ldr	r0, .L_pool_24
    add	r1, r4, #0
    mul	r1, r0
    lsl	r0, r6, #2
    ldr	r4, .L_pool_25
    add	r0, r0, r4
    add	r5, r1, r0
    add	r0, r5, #0
    bl	DrawChosenCardInfo
    ldr	r1, .L_pool_26
    add	r4, r4, r1
    ldr	r0, [r4, #0]
    lsl	r0, r0, #13
    lsr	r0, r0, #28
    add	r1, r6, #0
    bl	DrawChosenCardCounts
    add	r0, r5, #0
    bl	LoadChosenCardPicture
    ldr	r2, .L_pool_21
    ldrb	r1, [r2, #7]
    add	r1, #1
    mov	r3, sl
    ldrb	r3, [r3, #0]
    lsl	r0, r3, #28
    lsr	r0, r0, #28
    cmp	r1, r0
    bge	.L_skip_6
    movs	r0, #2
    bl	SetCardMotion
    b	.L_skip_7
.L_pool_21:
.L_pool_1:
    .word UnkRam_0203B4D0
.L_pool_22:
    .word 0x000018F8
.L_pool_23:
    .word 0x000018F9
.L_pool_24:
    .word 0x000070C4
.L_pool_25:
    .word CardListData
.L_pool_26:
    .word 0x0000E188
.L_skip_6:
    movs	r0, #3
    bl	SetCardMotion
.L_skip_7:
    ldr	r2, .L_pool_27
    ldr	r0, .L_pool_28
    ldrb	r1, [r0, #7]
    add	r1, #1
    ldr	r5, .L_pool_29
    add	r2, r2, r5
    movs	r0, #15
    and	r1, r0
    movs	r0, #16
    neg	r0, r0
    ldrb	r3, [r2, #0]
    and	r0, r3
    orr	r0, r1
    strb	r0, [r2, #0]
.L_skip_3:
    add	sp, #12
    pop	{r3, r4, r5}
    mov	r8, r3
    mov	r9, r4
    mov	sl, r5
    pop	{r4, r5, r6, r7}
    pop	{r0}
    bx	r0
    .hword 0x0000   @ pad to 4-byte boundary before the pool
.L_pool_27:
    .word CardListScreen
.L_pool_28:
    .word UnkRam_0203B4D0
.L_pool_29:
    .word 0x000018F8
