.file "effectDiscardFromOpponentHand.S"
.thumb
EffectDiscardFromOpponentHand:
    push	{r4, r5, r6, r7, lr}
    mov	r7, r9
    mov	r6, r8
    push	{r6, r7}
    add	r7, r0, #0
    movs	r0, #8
    ldrb	r1, [r7, #2]
    and	r0, r1
    cmp	r0, #0
    beq	.L_skip
    b	.L_skip_2
.L_skip:
    ldr	r0, =EffectContext
    ldr	r1, =EffectContext_handler_step
    add	r0, r0, r1
    ldrb	r6, [r0, #0]
    cmp	r6, #126
    bne	.L_skip_3
    b	.L_skip_4
.L_skip_3:
    cmp	r6, #126
    bgt	.L_skip_5
    cmp	r6, #125
    bne	.L_skip_6
    b	.L_skip_7
.L_skip_6:
    b	.L_skip_2
    .ltorg
.L_skip_5:
    cmp	r6, #127
    bne	.L_skip_8
    b	.L_skip_9
.L_skip_8:
    cmp	r6, #128
    beq	.L_skip_10
    b	.L_skip_2
.L_skip_10:
    ldrb	r1, [r7, #0]
    lsl	r0, r1, #31
    lsr	r0, r0, #31
    ldr	r1, =card_number_to_id
    mov	r9, r1
    ldr	r1, =Duelist
    mov	r8, r1
    ldrh	r1, [r7, #0]
    lsl	r3, r1, #23
    lsr	r2, r3, #24
    movs	r4, #127
    add	r1, r4, #0
    and	r1, r2
    lsl	r2, r1, #2
    add	r2, r2, r1
    lsl	r2, r2, #4
    lsr	r3, r3, #24
    add	r1, r6, #0
    and	r1, r3
    lsr	r1, r1, #7
    ldr	r5, =DUELIST_SIZE
    mul	r1, r5
    add	r2, r2, r1
    add	r2, r8
    ldrh	r2, [r2, #36]
    lsl	r1, r2, #17
    lsr	r1, r1, #16
    add	r1, r9
    ldrh	r1, [r1, #0]
    movs	r2, #0
    bl	CountEffectCandidates
    cmp	r0, #0
    bne	.L_skip_11
    b	.L_skip_2
.L_skip_11:
    movs	r0, #1
    ldrb	r1, [r7, #0]
    and	r0, r1
    cmp	r0, #0
    beq	.L_skip_12
    ldrh	r7, [r7, #0]
    lsl	r2, r7, #23
    lsr	r1, r2, #24
    add	r0, r4, #0
    and	r0, r1
    lsl	r1, r0, #2
    add	r1, r1, r0
    lsl	r1, r1, #4
    lsr	r2, r2, #24
    and	r6, r2
    lsr	r0, r6, #7
    mul	r0, r5
    add	r1, r1, r0
    add	r1, r8
    ldrh	r1, [r1, #36]
    lsl	r0, r1, #17
    lsr	r0, r0, #17
    movs	r1, #0
    bl	F_08072ECC
    cmp	r0, #0
    bne	.L_skip_13
    b	.L_skip_2
.L_skip_13:
    movs	r0, #126
    b	.L_return
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_12:
    ldrh	r7, [r7, #0]
    lsl	r2, r7, #23
    lsr	r1, r2, #24
    add	r0, r4, #0
    and	r0, r1
    lsl	r1, r0, #2
    add	r1, r1, r0
    lsl	r1, r1, #4
    lsr	r2, r2, #24
    and	r6, r2
    lsr	r0, r6, #7
    mul	r0, r5
    add	r1, r1, r0
    add	r1, r8
    ldrh	r1, [r1, #36]
    lsl	r0, r1, #17
    lsr	r0, r0, #16
    add	r0, r9
    ldrh	r1, [r0, #0]
    ldr	r0, =CARD_THE_FORCEFUL_SENTRY
    cmp	r1, r0
    beq	.L_skip_14
    cmp	r1, r0
    bgt	.L_skip_15
    sub	r0, #7
    cmp	r1, r0
    beq	.L_skip_16
    b	.L_skip_2
    .ltorg
.L_skip_15:
    ldr	r0, =CARD_SPIRITUAL_WATER_ART_AOI
    cmp	r1, r0
    beq	.L_skip_16
    b	.L_skip_2
.L_skip_16:
    ldr	r0, =str_select_card_in_the_list_to_discard_from
    b	.L_skip_17
    .ltorg
.L_skip_14:
    ldr	r0, =str_select_card_in_the_list_to_return_from_y
.L_skip_17:
    bl	AskQuestion
    movs	r0, #127
    b	.L_return
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_9:
    ldrb	r1, [r7, #0]
    lsl	r0, r1, #31
    lsr	r0, r0, #31
    ldr	r5, =card_number_to_id
    ldr	r4, =Duelist
    ldrh	r7, [r7, #0]
    lsl	r3, r7, #23
    lsr	r1, r3, #24
    and	r1, r6
    lsl	r2, r1, #2
    add	r2, r2, r1
    lsl	r2, r2, #4
    lsr	r3, r3, #24
    movs	r1, #128
    and	r1, r3
    lsl	r1, r1, #16
    lsr	r1, r1, #23
    ldr	r3, =DUELIST_SIZE
    mul	r1, r3
    add	r2, r2, r1
    add	r2, r2, r4
    ldrh	r2, [r2, #36]
    lsl	r1, r2, #17
    lsr	r1, r1, #16
    add	r1, r1, r5
    ldrh	r2, [r1, #0]
    movs	r1, #18
    movs	r3, #0
    bl	FusionSummonDialogue
    movs	r0, #126
    b	.L_return
    .ltorg
.L_skip_4:
    ldr	r0, =DuelState
    ldr	r1, [r0, #36]
    lsl	r1, r1, #13
    lsr	r1, r1, #24
    movs	r0, #2
    bl	QueueActionParam
    movs	r0, #125
    b	.L_return
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_7:
    ldr	r5, =card_number_to_id
    ldr	r4, =Duelist
    ldrh	r3, [r7, #0]
    lsl	r6, r3, #23
    lsr	r1, r6, #24
    movs	r0, #127
    and	r0, r1
    lsl	r1, r0, #2
    add	r1, r1, r0
    lsl	r1, r1, #4
    lsr	r2, r6, #24
    movs	r0, #128
    and	r0, r2
    lsl	r0, r0, #16
    lsr	r0, r0, #23
    ldr	r2, =DUELIST_SIZE
    mul	r0, r2
    add	r1, r1, r0
    add	r1, r1, r4
    ldrh	r1, [r1, #36]
    lsl	r0, r1, #17
    lsr	r0, r0, #16
    add	r0, r0, r5
    ldrh	r1, [r0, #0]
    ldr	r0, =CARD_THE_FORCEFUL_SENTRY
    cmp	r1, r0
    beq	.L_skip_18
    cmp	r1, r0
    bgt	.L_skip_19
    sub	r0, #7
    cmp	r1, r0
    beq	.L_skip_20
    b	.L_skip_2
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_19:
    ldr	r0, =CARD_SPIRITUAL_WATER_ART_AOI
    cmp	r1, r0
    bne	.L_skip_2
.L_skip_20:
    ldrb	r7, [r7, #0]
    lsl	r0, r7, #31
    lsr	r0, r0, #31
    ldr	r1, =DuelState
    ldr	r1, [r1, #36]
    lsl	r1, r1, #13
    lsr	r1, r1, #24
    lsl	r2, r3, #23
    lsr	r2, r2, #24
    bl	MoveCardToGraveyard
    b	.L_skip_2
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_18:
    ldrb	r1, [r7, #0]
    lsl	r0, r1, #31
    lsr	r0, r0, #31
    ldr	r1, =DuelState
    ldr	r1, [r1, #36]
    lsl	r1, r1, #13
    lsr	r1, r1, #24
    lsr	r3, r6, #24
    movs	r2, #1
    bl	ReturnCardToDeck
    movs	r0, #1
    ldrb	r7, [r7, #0]
    and	r0, r7
    movs	r1, #36
    cmp	r0, #0
    bne	.L_skip_21
    ldr	r1, =0x00008024
.L_skip_21:
    add	r0, r1, #0
    bl	QueueAction
.L_skip_2:
    movs	r0, #0
.L_return:
    pop	{r3, r4}
    mov	r8, r3
    mov	r9, r4
    pop	{r4, r5, r6, r7}
    pop	{r1}
    bx	r1
    .ltorg
