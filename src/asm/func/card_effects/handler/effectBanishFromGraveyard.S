.file "effectBanishFromGraveyard.S"
.thumb
EffectBanishFromGraveyard:
    push	{r4, r5, r6, r7, lr}
    mov	r7, r9
    mov	r6, r8
    push	{r6, r7}
    sub	sp, #256
    add	r5, r0, #0
    ldr	r3, =card_number_to_id
    ldr	r4, =Duelist
    ldrh	r0, [r5, #0]
    lsl	r2, r0, #23
    lsr	r1, r2, #24
    movs	r0, #127
    and	r0, r1
    lsl	r1, r0, #2
    add	r1, r1, r0
    lsl	r1, r1, #4
    lsr	r2, r2, #24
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
    add	r0, r0, r3
    ldrh	r1, [r0, #0]
    ldr	r0, =CARD_SOUL_RELEASE
    mov	ip, r3
    mov	r9, r4
    cmp	r1, r0
    beq	.L_skip
    cmp	r1, r0
    bgt	.L_skip_2
    sub	r0, #12
    cmp	r1, r0
    beq	.L_skip_3
    b	.L_skip_4
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_2:
    movs	r0, #164
    lsl	r0, r0, #5
    cmp	r1, r0
    beq	.L_skip_3
    add	r0, #149
    cmp	r1, r0
    beq	.L_skip_5
    b	.L_skip_4
.L_skip:
    movs	r6, #5
    b	.L_skip_6
.L_skip_3:
    movs	r6, #2
    b	.L_skip_6
.L_skip_5:
    movs	r6, #1
.L_skip_6:
    movs	r0, #8
    ldrb	r1, [r5, #2]
    and	r0, r1
    cmp	r0, #0
    beq	.L_skip_7
    b	.L_skip_4
.L_skip_7:
    ldr	r0, =EffectContext
    ldr	r1, =EffectContext_handler_step
    add	r0, r0, r1
    ldrb	r4, [r0, #0]
    cmp	r4, #126
    bne	.L_skip_8
    b	.L_skip_9
.L_skip_8:
    cmp	r4, #126
    bgt	.L_skip_10
    cmp	r4, #125
    bne	.L_skip_11
    b	.L_skip_12
.L_skip_11:
    b	.L_skip_4
    .ltorg
.L_skip_10:
    cmp	r4, #127
    beq	.L_skip_13
    cmp	r4, #128
    beq	.L_skip_14
    b	.L_skip_4
.L_skip_14:
    ldrb	r1, [r5, #0]
    lsl	r0, r1, #31
    lsr	r0, r0, #31
    ldrh	r1, [r5, #0]
    lsl	r3, r1, #23
    lsr	r2, r3, #24
    movs	r1, #127
    mov	r8, r1
    and	r1, r2
    lsl	r2, r1, #2
    add	r2, r2, r1
    lsl	r2, r2, #4
    lsr	r3, r3, #24
    add	r1, r4, #0
    and	r1, r3
    lsr	r1, r1, #7
    ldr	r7, =DUELIST_SIZE
    mul	r1, r7
    add	r2, r2, r1
    add	r2, r9
    ldrh	r2, [r2, #36]
    lsl	r1, r2, #17
    lsr	r1, r1, #16
    add	r1, ip
    ldrh	r1, [r1, #0]
    movs	r2, #0
    bl	CountEffectCandidates
    cmp	r0, #0
    bgt	.L_skip_15
    b	.L_skip_4
.L_skip_15:
    movs	r0, #1
    ldrb	r1, [r5, #0]
    and	r0, r1
    cmp	r0, #0
    beq	.L_skip_16
    ldrh	r5, [r5, #0]
    lsl	r2, r5, #23
    lsr	r1, r2, #24
    mov	r0, r8
    and	r0, r1
    lsl	r1, r0, #2
    add	r1, r1, r0
    lsl	r1, r1, #4
    lsr	r2, r2, #24
    and	r4, r2
    lsr	r0, r4, #7
    mul	r0, r7
    add	r1, r1, r0
    add	r1, r9
    ldrh	r1, [r1, #36]
    lsl	r0, r1, #17
    lsr	r0, r0, #17
    movs	r1, #0
    bl	PickListCardForAi
    cmp	r0, #0
    bne	.L_skip_17
    b	.L_skip_4
.L_skip_17:
    bl	CleanupCardActions
    movs	r4, #0
    b	.L_skip_18
    .ltorg
.L_loop:
    ldr	r0, =DuelState
    ldr	r0, [r0, #36]
    lsl	r0, r0, #13
    lsr	r0, r0, #24
    movs	r1, #2
    movs	r2, #255
    bl	SendCardToGraveyard
    add	r4, #1
.L_skip_18:
    ldr	r0, =CardListParams
    ldrh	r0, [r0, #0]
    lsl	r0, r0, #21
    lsr	r0, r0, #22
    cmp	r4, r0
    blt	.L_loop
    bl	ProcessCardActions
    b	.L_skip_4
    .ltorg
.L_skip_16:
    cmp	r6, #1
    ble	.L_skip_19
    ldr	r1, =str_select_up_to_6_d_7_cards_in_the_list_to
    mov	r0, sp
    add	r2, r6, #0
    bl	ReplaceNumberInTemplate
    mov	r0, sp
    bl	AskQuestion
    b	.L_skip_20
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_19:
    ldr	r0, =str_select_card_in_the_list_to_remove_from_t
    bl	AskQuestion
.L_skip_20:
    movs	r0, #127
    b	.L_skip_21
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_13:
    cmp	r6, #1
    ble	.L_skip_22
    ldrb	r1, [r5, #0]
    lsl	r0, r1, #31
    lsr	r0, r0, #31
    ldrh	r5, [r5, #0]
    lsl	r3, r5, #23
    lsr	r1, r3, #24
    and	r1, r4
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
    add	r2, r9
    ldrh	r2, [r2, #36]
    lsl	r1, r2, #17
    lsr	r1, r1, #16
    add	r1, ip
    ldrh	r1, [r1, #0]
    movs	r2, #0
    bl	CountEffectCandidates
    ldr	r4, =DuelState + 0x24
    movs	r0, #0
    add	r1, r6, #0
    add	r2, r4, #0
    movs	r3, #3
    bl	InitCardListScreen
    add	r2, r4, #0
    sub	r2, #36
    movs	r0, #63
    ldrb	r1, [r2, #31]
    and	r0, r1
    strb	r0, [r2, #31]
    sub	r4, #4
    movs	r0, #4
    neg	r0, r0
    ldrb	r1, [r4, #0]
    and	r0, r1
    strb	r0, [r4, #0]
    movs	r0, #16
    neg	r0, r0
    ldrb	r1, [r2, #0]
    and	r0, r1
    movs	r1, #2
    orr	r0, r1
    strb	r0, [r2, #0]
    movs	r0, #125
    b	.L_skip_21
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_22:
    ldrb	r1, [r5, #0]
    lsl	r0, r1, #31
    lsr	r0, r0, #31
    ldrh	r5, [r5, #0]
    lsl	r3, r5, #23
    lsr	r1, r3, #24
    and	r1, r4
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
    add	r2, r9
    ldrh	r2, [r2, #36]
    lsl	r1, r2, #17
    lsr	r1, r1, #16
    add	r1, ip
    ldrh	r2, [r1, #0]
    movs	r1, #18
    movs	r3, #0
    bl	FusionSummonDialogue
    movs	r0, #126
    b	.L_skip_21
    .ltorg
.L_skip_9:
    ldrb	r1, [r5, #0]
    lsl	r0, r1, #31
    lsr	r0, r0, #31
    ldr	r1, =DuelState
    ldr	r1, [r1, #36]
    lsl	r1, r1, #13
    lsr	r1, r1, #24
    ldrh	r5, [r5, #0]
    lsl	r4, r5, #23
    lsr	r3, r4, #24
    movs	r2, #127
    and	r2, r3
    lsl	r3, r2, #2
    add	r3, r3, r2
    lsl	r3, r3, #4
    lsr	r4, r4, #24
    movs	r2, #128
    and	r2, r4
    lsl	r2, r2, #16
    lsr	r2, r2, #23
    ldr	r4, =DUELIST_SIZE
    mul	r2, r4
    add	r3, r3, r2
    add	r3, r9
    ldrh	r3, [r3, #36]
    lsl	r2, r3, #17
    lsr	r2, r2, #17
    bl	BanishCard
    b	.L_skip_4
    .ltorg
.L_skip_12:
    bl	CleanupCardActions
    movs	r4, #0
    ldr	r0, =CardListParams
    ldrh	r0, [r0, #0]
    lsl	r0, r0, #21
    lsr	r0, r0, #22
    cmp	r4, r0
    bge	.L_skip_23
    ldr	r5, =DuelState
.L_loop_2:
    ldr	r0, [r5, #36]
    lsl	r0, r0, #13
    lsr	r0, r0, #24
    movs	r1, #2
    movs	r2, #255
    bl	SendCardToGraveyard
    add	r5, #4
    add	r4, #1
    ldr	r0, =CardListParams
    ldrh	r0, [r0, #0]
    lsl	r0, r0, #21
    lsr	r0, r0, #22
    cmp	r4, r0
    blt	.L_loop_2
.L_skip_23:
    bl	ProcessCardActions
.L_skip_4:
    movs	r0, #0
.L_skip_21:
    add	sp, #256
    pop	{r3, r4}
    mov	r8, r3
    mov	r9, r4
    pop	{r4, r5, r6, r7}
    pop	{r1}
    bx	r1
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
