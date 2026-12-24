.file "offerMagnetWarriors.S"
.thumb
OfferMagnetWarriors:
    push	{r4, r5, r6, r7, lr}
    mov	r7, sl
    mov	r6, r9
    mov	r5, r8
    push	{r5, r6, r7}
    sub	sp, #260
    ldr	r4, =Duelist
    ldr	r0, =0x0000566A
    add	r5, r4, r0
    ldrb	r1, [r5, #0]
    lsl	r0, r1, #27
    lsr	r2, r0, #28
    add	r3, r4, #0
    cmp	r2, #1
    beq	.L_skip
    cmp	r2, #1
    bgt	.L_skip_2
    cmp	r2, #0
    beq	.L_skip_3
    b	.L_skip_4
    .ltorg
.L_skip_2:
    cmp	r2, #2
    beq	.L_skip_5
    cmp	r2, #3
    bne	.L_skip_6
    b	.L_skip_7
.L_skip_6:
    b	.L_skip_4
.L_skip_3:
    ldr	r1, =0x0000566C
    add	r0, r4, r1
    strh	r2, [r0, #0]
    ldr	r0, =0xFFFFFE1F
    ldrh	r2, [r5, #0]
    and	r0, r2
    strh	r0, [r5, #0]
    ldrb	r2, [r5, #0]
    lsl	r1, r2, #27
    lsr	r1, r1, #28
    add	r1, #1
    movs	r0, #15
    and	r1, r0
    lsl	r1, r1, #1
    movs	r0, #31
    neg	r0, r0
    and	r0, r2
    orr	r0, r1
    strb	r0, [r5, #0]
.L_skip:
    ldr	r5, =str_select_5_s_7_to_offer
    ldr	r1, =ai_group_magnet_warriors
    ldr	r0, =0x0000566A
    add	r4, r3, r0
    ldrh	r2, [r4, #0]
    lsl	r0, r2, #23
    lsr	r0, r0, #28
    lsl	r0, r0, #1
    add	r0, r0, r1
    ldrh	r0, [r0, #0]
    bl	CardIdToNumber
    lsl	r0, r0, #16
    lsr	r0, r0, #16
    bl	GetCardNameFromOrdId
    add	r2, r0, #0
    mov	r0, sp
    add	r1, r5, #0
    bl	ReplaceStringInTemplate2
    mov	r0, sp
    bl	AskQuestion
    ldrb	r2, [r4, #0]
    lsl	r1, r2, #27
    lsr	r1, r1, #28
    add	r1, #1
    movs	r0, #15
    and	r1, r0
    lsl	r1, r1, #1
    movs	r0, #31
    neg	r0, r0
    and	r0, r2
    orr	r0, r1
    strb	r0, [r4, #0]
.L_loop:
    movs	r0, #0
    b	.L_skip_8
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_5:
    movs	r0, #241
    bl	PickFieldLocation
    cmp	r0, #0
    beq	.L_loop
    ldr	r3, =0x00005668
    add	r0, r4, r3
    ldrb	r6, [r0, #0]
    cmp	r6, #255
    beq	.L_loop
    ldr	r2, =card_number_to_id
    movs	r0, #127
    mov	r8, r0
    add	r0, r6, #0
    mov	r1, r8
    and	r0, r1
    lsl	r1, r0, #2
    add	r1, r1, r0
    lsl	r1, r1, #4
    movs	r3, #128
    mov	sl, r3
    lsr	r0, r6, #7
    ldr	r3, =DUELIST_SIZE
    mov	r9, r3
    mov	r3, r9
    mul	r3, r0
    add	r0, r3, #0
    add	r1, r1, r0
    add	r1, r1, r4
    str	r1, [sp, #256]
    ldrh	r0, [r1, #36]
    lsl	r1, r0, #17
    lsr	r1, r1, #16
    add	r1, r1, r2
    ldr	r2, =ai_group_magnet_warriors
    ldrh	r3, [r5, #0]
    lsl	r0, r3, #23
    lsr	r0, r0, #28
    lsl	r0, r0, #1
    add	r0, r0, r2
    ldrh	r1, [r1, #0]
    ldrh	r0, [r0, #0]
    cmp	r1, r0
    bne	.L_loop
    add	r1, r6, #0
    movs	r0, #1
    bl	QueueActionParam
    ldrh	r1, [r5, #0]
    lsl	r0, r1, #23
    lsr	r0, r0, #28
    cmp	r0, #1
    beq	.L_skip_9
    cmp	r0, #1
    bgt	.L_skip_10
    cmp	r0, #0
    beq	.L_skip_11
    b	.L_loop
    .ltorg
.L_skip_10:
    cmp	r0, #2
    beq	.L_skip_12
    b	.L_loop
.L_skip_11:
    movs	r2, #255
    lsl	r2, r2, #8
    add	r0, r2, #0
    ldr	r3, =0x0000566C
    add	r1, r4, r3
    orr	r6, r0
    strh	r6, [r1, #0]
    movs	r0, #31
    neg	r0, r0
    ldrb	r1, [r5, #0]
    and	r0, r1
    movs	r1, #2
    orr	r0, r1
    strb	r0, [r5, #0]
    ldrh	r2, [r5, #0]
    lsl	r1, r2, #23
    lsr	r1, r1, #28
    add	r1, #1
    movs	r0, #15
    and	r1, r0
    lsl	r1, r1, #5
    ldr	r0, =0xFFFFFE1F
    and	r0, r2
    orr	r0, r1
    b	.L_skip_13
    .ltorg
.L_skip_9:
    ldr	r2, =0x0000566C
    add	r1, r4, r2
    lsl	r0, r6, #8
    ldrb	r3, [r1, #0]
    orr	r0, r3
    strh	r0, [r1, #0]
    movs	r0, #31
    neg	r0, r0
    ldrb	r1, [r5, #0]
    and	r0, r1
    movs	r1, #2
    orr	r0, r1
    strb	r0, [r5, #0]
    ldrh	r2, [r5, #0]
    lsl	r1, r2, #23
    lsr	r1, r1, #28
    add	r1, #1
    movs	r0, #15
    and	r1, r0
    lsl	r1, r1, #5
    ldr	r0, =0xFFFFFE1F
    and	r0, r2
    orr	r0, r1
    b	.L_skip_13
    .ltorg
.L_skip_12:
    movs	r0, #0
    bl	CountEmptyFieldSlots
    cmp	r0, #0
    bne	.L_skip_14
    movs	r7, #0
    ldr	r2, =0x0000566C
    add	r0, r4, r2
    ldrh	r3, [r0, #0]
    add	r2, r3, #0
    mov	r0, r8
    and	r0, r2
    lsl	r1, r0, #2
    add	r1, r1, r0
    lsl	r1, r1, #4
    mov	r0, sl
    and	r0, r2
    lsr	r0, r0, #7
    mov	r2, r9
    mul	r2, r0
    add	r0, r2, #0
    add	r1, r1, r0
    add	r1, r1, r4
    ldr	r1, [r1, #48]
    lsl	r1, r1, #12
    lsr	r1, r1, #24
    mov	r0, r8
    and	r0, r1
    cmp	r0, #0
    bne	.L_skip_15
    movs	r7, #1
.L_skip_15:
    lsr	r2, r3, #8
    add	r1, r2, #0
    mov	r3, r8
    and	r1, r3
    lsl	r0, r1, #2
    add	r0, r0, r1
    lsl	r0, r0, #4
    mov	r1, sl
    and	r2, r1
    lsr	r2, r2, #7
    mov	r1, r9
    mul	r1, r2
    add	r0, r0, r1
    add	r0, r0, r4
    ldr	r1, [r0, #48]
    lsl	r1, r1, #12
    lsr	r1, r1, #24
    mov	r0, r8
    and	r0, r1
    cmp	r0, #0
    bne	.L_skip_16
    movs	r7, #1
.L_skip_16:
    ldr	r2, [sp, #256]
    ldr	r1, [r2, #48]
    lsl	r1, r1, #12
    lsr	r1, r1, #24
    mov	r0, r8
    and	r0, r1
    cmp	r0, #0
    bne	.L_skip_17
    movs	r7, #1
.L_skip_17:
    cmp	r7, #0
    bne	.L_skip_14
    ldr	r4, =str_you_cannot_special_summon_5_s_7_because
    ldr	r0, =CARD_VALKYRION_THE_MAGNA_WARRIOR
    bl	CardIdToNumber
    lsl	r0, r0, #16
    lsr	r0, r0, #16
    bl	GetCardNameFromOrdId
    add	r2, r0, #0
    mov	r0, sp
    add	r1, r4, #0
    bl	ReplaceStringInTemplate2
    mov	r0, sp
    bl	AskQuestion
    movs	r0, #31
    neg	r0, r0
    ldrb	r3, [r5, #0]
    and	r0, r3
    strb	r0, [r5, #0]
    ldr	r0, =0xFFFFFE1F
    ldrh	r1, [r5, #0]
    and	r0, r1
.L_skip_13:
    strh	r0, [r5, #0]
    b	.L_loop
    .ltorg
.L_skip_14:
    bl	CleanupCardActions
    ldr	r5, =Duelist
    ldr	r2, =0x0000566C
    add	r4, r5, r2
    ldrb	r0, [r4, #0]
    movs	r1, #1
    movs	r2, #255
    bl	SendCardToGraveyard
    ldrh	r4, [r4, #0]
    lsr	r0, r4, #8
    movs	r1, #1
    movs	r2, #255
    bl	SendCardToGraveyard
    add	r0, r6, #0
    movs	r1, #1
    movs	r2, #255
    bl	SendCardToGraveyard
    bl	ProcessCardActions
    ldr	r3, =0x0000566A
    add	r5, r5, r3
    b	.L_skip_18
    .ltorg
.L_skip_7:
    ldr	r0, =DuelState
    ldr	r1, [r0, #28]
    lsl	r1, r1, #15
    lsr	r1, r1, #24
    movs	r0, #0
    movs	r2, #1
    movs	r3, #1
    bl	RecordSpecialSummonAskPosition
.L_skip_18:
    ldrb	r2, [r5, #0]
    lsl	r1, r2, #27
    lsr	r1, r1, #28
    add	r1, #1
    movs	r0, #15
    and	r1, r0
    lsl	r1, r1, #1
    movs	r0, #31
    neg	r0, r0
    and	r0, r2
    orr	r0, r1
    strb	r0, [r5, #0]
    b	.L_loop
    .ltorg
.L_skip_4:
    movs	r0, #1
.L_skip_8:
    add	sp, #260
    pop	{r3, r4, r5}
    mov	r8, r3
    mov	r9, r4
    mov	sl, r5
    pop	{r4, r5, r6, r7}
    pop	{r1}
    bx	r1
    .hword 0x0000   @ pad to 4-byte boundary
