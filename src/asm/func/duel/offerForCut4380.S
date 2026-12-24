.file "offerForCut4380.S"
.thumb
OfferForCut4380:
    push	{r4, r5, r6, r7, lr}
    mov	r7, sl
    mov	r6, r9
    mov	r5, r8
    push	{r5, r6, r7}
    sub	sp, #260
    ldr	r0, =Duelist
    ldr	r1, =0x0000566A
    add	r5, r0, r1
    ldrb	r3, [r5, #0]
    lsl	r1, r3, #27
    lsr	r2, r1, #28
    add	r4, r0, #0
    cmp	r2, #0
    beq	.L_skip
    cmp	r2, #1
    beq	.L_skip_2
    movs	r0, #240
    bl	PickFieldLocation
    cmp	r0, #0
    bne	.L_skip_3
    b	.L_skip_4
.L_skip_3:
    add	r5, r4, #0
    ldr	r2, =0x00005668
    add	r0, r5, r2
    ldrb	r4, [r0, #0]
    movs	r3, #127
    mov	r8, r3
    add	r0, r4, #0
    and	r0, r3
    lsl	r1, r0, #2
    add	r1, r1, r0
    lsl	r1, r1, #4
    movs	r6, #128
    str	r6, [sp, #256]
    lsr	r0, r4, #7
    ldr	r2, =DUELIST_SIZE
    mov	sl, r2
    mov	r3, sl
    mul	r3, r0
    add	r0, r3, #0
    add	r1, r1, r0
    add	r7, r1, r5
    ldrh	r6, [r7, #36]
    lsl	r0, r6, #17
    lsr	r1, r0, #17
    add	r0, r7, #0
    add	r0, #51
    ldrb	r0, [r0, #0]
    lsl	r0, r0, #27
    cmp	r0, #0
    blt	.L_skip_5
    b	.L_skip_4
.L_skip_5:
    b	.L_skip_6
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip:
    ldr	r6, =0x0000566C
    add	r0, r4, r6
    strh	r2, [r0, #0]
    lsr	r1, r1, #28
    add	r1, #1
    movs	r0, #15
    and	r1, r0
    lsl	r1, r1, #1
    movs	r0, #31
    neg	r0, r0
    and	r0, r3
    orr	r0, r1
    strb	r0, [r5, #0]
.L_skip_2:
    ldr	r5, =str_select_5_s_7_to_offer
    ldr	r0, =0x0000566A
    add	r4, r4, r0
    ldrh	r1, [r4, #0]
    lsl	r0, r1, #23
    lsr	r0, r0, #28
    ldr	r2, =0x00001119
    add	r0, r0, r2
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
    b	.L_skip_4
    .ltorg
.L_skip_6:
    ldr	r0, =card_number_to_id
    lsl	r1, r1, #1
    add	r1, r1, r0
    ldr	r3, =0x0000566A
    add	r3, r3, r5
    mov	r9, r3
    ldrh	r6, [r3, #0]
    lsl	r0, r6, #23
    lsr	r0, r0, #28
    ldr	r2, =0x00001119
    add	r0, r0, r2
    ldrh	r1, [r1, #0]
    cmp	r1, r0
    beq	.L_skip_7
    b	.L_skip_8
.L_skip_7:
    add	r1, r4, #0
    movs	r0, #1
    bl	QueueActionParam
    mov	r3, r9
    ldrh	r3, [r3, #0]
    lsl	r0, r3, #23
    lsr	r0, r0, #28
    cmp	r0, #1
    beq	.L_skip_9
    cmp	r0, #1
    bgt	.L_skip_10
    cmp	r0, #0
    beq	.L_skip_11
    b	.L_skip_12
    .ltorg
.L_skip_10:
    cmp	r0, #2
    beq	.L_skip_13
    b	.L_skip_12
.L_skip_11:
    movs	r6, #255
    lsl	r6, r6, #8
    add	r0, r6, #0
    ldr	r2, =0x0000566C
    add	r1, r5, r2
    orr	r4, r0
    strh	r4, [r1, #0]
    b	.L_skip_12
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_9:
    ldr	r3, =0x0000566C
    add	r1, r5, r3
    lsl	r0, r4, #8
    ldrb	r4, [r1, #0]
    orr	r0, r4
    strh	r0, [r1, #0]
    b	.L_skip_12
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_13:
    movs	r0, #0
    bl	CountEmptyFieldSlots
    cmp	r0, #0
    bne	.L_skip_14
    movs	r6, #0
    ldr	r1, =0x0000566C
    add	r0, r5, r1
    ldrh	r3, [r0, #0]
    add	r2, r3, #0
    mov	r0, r8
    and	r0, r2
    lsl	r1, r0, #2
    add	r1, r1, r0
    lsl	r1, r1, #4
    ldr	r0, [sp, #256]
    and	r0, r2
    lsr	r0, r0, #7
    mov	r2, sl
    mul	r2, r0
    add	r0, r2, #0
    add	r1, r1, r0
    add	r1, r1, r5
    ldr	r1, [r1, #48]
    lsl	r1, r1, #12
    lsr	r1, r1, #24
    mov	r0, r8
    and	r0, r1
    cmp	r0, #0
    bne	.L_skip_15
    movs	r6, #1
.L_skip_15:
    lsr	r2, r3, #8
    add	r1, r2, #0
    mov	r3, r8
    and	r1, r3
    lsl	r0, r1, #2
    add	r0, r0, r1
    lsl	r0, r0, #4
    ldr	r1, [sp, #256]
    and	r2, r1
    lsr	r2, r2, #7
    mov	r1, sl
    mul	r1, r2
    add	r0, r0, r1
    add	r0, r0, r5
    ldr	r1, [r0, #48]
    lsl	r1, r1, #12
    lsr	r1, r1, #24
    mov	r0, r8
    and	r0, r1
    cmp	r0, #0
    bne	.L_skip_16
    movs	r6, #1
.L_skip_16:
    ldr	r1, [r7, #48]
    lsl	r1, r1, #12
    lsr	r1, r1, #24
    mov	r0, r8
    and	r0, r1
    cmp	r0, #0
    bne	.L_skip_17
    movs	r6, #1
.L_skip_17:
    cmp	r6, #0
    bne	.L_skip_14
    movs	r0, #3
    bl	PlaySfx
    movs	r0, #31
    neg	r0, r0
    mov	r2, r9
    ldrb	r2, [r2, #0]
    and	r0, r2
    mov	r3, r9
    strb	r0, [r3, #0]
    b	.L_skip_4
    .ltorg
.L_skip_14:
    ldr	r0, =DuelState
    ldr	r1, [r0, #28]
    lsl	r1, r1, #15
    lsr	r1, r1, #24
    movs	r0, #0
    movs	r2, #1
    movs	r3, #1
    bl	RecordSpecialSummonAskPosition
    ldr	r3, =MonsterRecord
    ldr	r5, =Duelist
    ldr	r6, =0x0000566C
    add	r0, r5, r6
    lsl	r2, r4, #16
    ldrh	r0, [r0, #0]
    orr	r2, r0
    lsl	r4, r2, #11
    ldr	r0, [r3, #4]
    ldr	r1, =0x7FF @ all but MonsterRecord.tributes
    and	r0, r1
    orr	r0, r4
    str	r0, [r3, #4]
    movs	r1, #15
    lsr	r2, r2, #21
    movs	r0, #16
    neg	r0, r0
    ldrb	r4, [r3, #8]
    and	r0, r4
    orr	r0, r2
    strb	r0, [r3, #8]
    sub	r6, #2
    add	r5, r5, r6
    ldrb	r2, [r5, #0]
    lsl	r0, r2, #27
    lsr	r0, r0, #28
    add	r0, #1
    and	r0, r1
    lsl	r0, r0, #1
    movs	r1, #31
    neg	r1, r1
    and	r1, r2
    orr	r1, r0
    strb	r1, [r5, #0]
    movs	r0, #1
    b	.L_skip_18
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_12:
    ldr	r2, =Duelist
    ldr	r0, =0x0000566A
    add	r2, r2, r0
    movs	r0, #31
    neg	r0, r0
    ldrb	r1, [r2, #0]
    and	r0, r1
    movs	r1, #2
    orr	r0, r1
    strb	r0, [r2, #0]
    ldrh	r3, [r2, #0]
    lsl	r1, r3, #23
    lsr	r1, r1, #28
    add	r1, #1
    movs	r0, #15
    and	r1, r0
    lsl	r1, r1, #5
    ldr	r0, =0xFFFFFE1F
    and	r0, r3
    orr	r0, r1
    strh	r0, [r2, #0]
    b	.L_skip_4
    .ltorg
.L_skip_8:
    movs	r0, #3
    bl	PlaySfx
.L_skip_4:
    movs	r0, #0
.L_skip_18:
    add	sp, #260
    pop	{r3, r4, r5}
    mov	r8, r3
    mov	r9, r4
    mov	sl, r5
    pop	{r4, r5, r6, r7}
    pop	{r1}
    bx	r1
