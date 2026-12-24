.file "banishToSummon.S"
.thumb
BanishToSummon:
    push	{r4, r5, r6, r7, lr}
    mov	r7, sl
    mov	r6, r9
    mov	r5, r8
    push	{r5, r6, r7}
    ldr	r4, =0xFFFFFD00
    add	sp, r4
    add	r4, r0, #0
    add	r5, r1, #0
    ldr	r0, =Duelist
    mov	r9, r0
    movs	r0, #127
    and	r0, r5
    lsl	r1, r0, #2
    add	r1, r1, r0
    lsl	r1, r1, #4
    movs	r0, #128
    and	r0, r5
    asr	r0, r0, #7
    ldr	r2, =DUELIST_SIZE
    mov	r8, r2
    mov	r3, r8
    mul	r3, r0
    add	r0, r3, #0
    add	r1, r1, r0
    add	r1, r9
    ldrh	r1, [r1, #36]
    lsl	r0, r1, #17
    lsr	r7, r0, #17
    ldr	r0, =0x0000566A
    add	r0, r9
    mov	sl, r0
    ldrb	r1, [r0, #0]
    lsl	r0, r1, #27
    lsr	r0, r0, #28
    cmp	r0, #1
    beq	.L_skip
    cmp	r0, #1
    bgt	.L_skip_2
    cmp	r0, #0
    beq	.L_skip_3
    b	.L_skip_4
    .ltorg
.L_skip_2:
    cmp	r0, #2
    bne	.L_skip_5
    b	.L_skip_6
.L_skip_5:
    cmp	r0, #3
    bne	.L_skip_7
    b	.L_skip_8
.L_skip_7:
    b	.L_skip_4
.L_skip_3:
    add	r0, r4, #0
    add	r1, r7, #0
    bl	CanAiSummonByBanishing
    lsl	r0, r0, #16
    cmp	r0, #0
    bne	.L_skip_9
    ldr	r1, =0x00005669
    add	r1, r9
    movs	r0, #2
    neg	r0, r0
    ldrb	r2, [r1, #0]
    and	r0, r2
    b	.L_skip_10
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_9:
    add	r0, r7, #0
    bl	FindBanishRow
    add	r6, r0, #0
    movs	r0, #1
    neg	r0, r0
    cmp	r6, r0
    bne	.L_skip_11
    ldr	r1, =0x00005669
    add	r1, r9
    sub	r0, #1
    ldrb	r3, [r1, #0]
    and	r0, r3
    b	.L_skip_10
    .ltorg
.L_skip_11:
    mov	r0, sl
    ldrb	r2, [r0, #0]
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
    mov	r1, sl
    strb	r0, [r1, #0]
.L_skip:
    add	r0, r7, #0
    bl	FindBanishRow
    add	r6, r0, #0
    ldr	r1, =Duelist
    ldr	r2, =ai_special_bank
    lsl	r0, r6, #3
    add	r5, r0, r2
    ldrb	r2, [r5, #3]
    lsl	r0, r2, #8
    ldrb	r3, [r5, #2]
    orr	r0, r3
    ldr	r2, =0x0000566C
    add	r1, r1, r2
    strh	r0, [r1, #0]
    ldrb	r0, [r5, #4]
    cmp	r0, #1
    beq	.L_skip_12
    cmp	r0, #2
    beq	.L_skip_13
    b	.L_skip_14
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_12:
    ldr	r1, =str_select_6_d_7_5_s_7_monsters_to_remove_fr
    ldr	r2, =type_ptr_table_main + 0x64
    ldrb	r5, [r5, #2]
    lsl	r0, r5, #2
    add	r0, r0, r2
    ldr	r2, [r0, #0]
    mov	r0, sp
    bl	ReplaceStringInTemplate2
    add	r0, sp, #256
    mov	r1, sp
    movs	r2, #1
    bl	ReplaceNumberInTemplate
    b	.L_skip_14
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_13:
    ldrb	r3, [r5, #2]
    ldrb	r0, [r5, #3]
    cmp	r3, r0
    bne	.L_skip_15
    ldr	r1, =str_select_6_d_7_5_s_7_monsters_to_remove_fr
    ldr	r2, =type_ptr_table_main + 0x64
    lsl	r0, r3, #2
    add	r0, r0, r2
    ldr	r2, [r0, #0]
    mov	r0, sp
    bl	ReplaceStringInTemplate2
    add	r0, sp, #256
    mov	r1, sp
    movs	r2, #2
    bl	ReplaceNumberInTemplate
    b	.L_skip_14
    .ltorg
.L_skip_15:
    ldr	r1, =str_select_5_s_7_monster_and_5_s_7_monster_t
    ldr	r4, =type_ptr_table_main + 0x64
    ldrb	r2, [r5, #2]
    lsl	r0, r2, #2
    add	r0, r0, r4
    ldr	r2, [r0, #0]
    mov	r0, sp
    bl	ReplaceStringInTemplate2
    add	r0, sp, #256
    ldrb	r5, [r5, #3]
    lsl	r1, r5, #2
    add	r1, r1, r4
    ldr	r2, [r1, #0]
    mov	r1, sp
    bl	ReplaceStringInTemplate2
.L_skip_14:
    add	r0, sp, #256
    bl	AskQuestion
    ldr	r2, =Duelist
    ldr	r3, =0x0000566A
    add	r2, r2, r3
    ldrb	r3, [r2, #0]
    lsl	r1, r3, #27
    lsr	r1, r1, #28
    add	r1, #1
    movs	r0, #15
    and	r1, r0
    lsl	r1, r1, #1
    movs	r0, #31
    neg	r0, r0
    and	r0, r3
    b	.L_skip_16
    .ltorg
.L_skip_6:
    add	r0, r7, #0
    bl	FindBanishRow
    add	r6, r0, #0
    movs	r0, #6
    movs	r1, #0
    bl	StartEffectCardList
    movs	r7, #0
    mov	r1, r8
    mul	r1, r4
    mov	r0, r9
    add	r2, r1, r0
    ldr	r0, [r2, #28]
    lsl	r0, r0, #12
    lsr	r0, r0, #25
    cmp	r7, r0
    bge	.L_skip_17
    mov	sl, r1
    mov	r8, r2
.L_loop:
    mov	r1, sl
    add	r0, r7, r1
    ldr	r1, =Duelist_graveyard
    add	r1, r9
    add	r0, r0, r1
    ldrb	r4, [r0, #0]
    movs	r1, #127
    and	r1, r4
    lsl	r0, r1, #2
    add	r0, r0, r1
    lsl	r0, r0, #4
    lsr	r1, r4, #7
    ldr	r2, =DUELIST_SIZE
    mul	r1, r2
    add	r0, r0, r1
    add	r0, r9
    ldrh	r0, [r0, #36]
    lsl	r0, r0, #17
    lsr	r0, r0, #15
    ldr	r3, =card_stats
    add	r0, r0, r3
    ldr	r0, [r0, #0]
    movs	r1, #248
    lsl	r1, r1, #17
    and	r0, r1
    lsr	r0, r0, #20
    cmp	r0, #20
    bhi	.L_skip_18
    ldr	r5, =0x0000566C
    add	r5, r9
    ldrb	r1, [r5, #0]
    add	r0, r4, #0
    bl	CardHasAttribute
    lsl	r0, r0, #16
    cmp	r0, #0
    bne	.L_skip_19
    ldrh	r5, [r5, #0]
    lsr	r1, r5, #8
    add	r0, r4, #0
    bl	CardHasAttribute
    lsl	r0, r0, #16
    cmp	r0, #0
    beq	.L_skip_18
.L_skip_19:
    add	r0, r4, #0
    bl	AddLocationToCardList
.L_skip_18:
    add	r7, #1
    mov	r1, r8
    ldr	r0, [r1, #28]
    lsl	r0, r0, #12
    lsr	r0, r0, #25
    cmp	r7, r0
    blt	.L_loop
.L_skip_17:
    ldr	r1, =ai_special_bank
    lsl	r0, r6, #3
    add	r0, r0, r1
    ldrb	r1, [r0, #4]
    ldr	r4, =DuelState + 0x24
    movs	r0, #0
    add	r2, r4, #0
    movs	r3, #1
    bl	InitCardListScreen
    add	r2, r4, #0
    sub	r2, #36
    movs	r0, #63
    ldrb	r3, [r2, #31]
    and	r0, r3
    strb	r0, [r2, #31]
    sub	r4, #4
    movs	r0, #4
    neg	r0, r0
    ldrb	r1, [r4, #0]
    and	r0, r1
    strb	r0, [r4, #0]
    movs	r0, #16
    neg	r0, r0
    ldrb	r3, [r2, #0]
    and	r0, r3
    movs	r1, #2
    orr	r0, r1
    strb	r0, [r2, #0]
    ldr	r2, =Duelist
    ldr	r0, =0x0000566A
    add	r2, r2, r0
    ldrb	r3, [r2, #0]
    lsl	r1, r3, #27
    lsr	r1, r1, #28
    add	r1, #1
    movs	r0, #15
    and	r1, r0
    lsl	r1, r1, #1
    movs	r0, #31
    neg	r0, r0
    and	r0, r3
    b	.L_skip_16
    .ltorg
.L_skip_8:
    add	r0, r7, #0
    bl	FindBanishRow
    add	r6, r0, #0
    ldr	r1, =ai_special_bank
    lsl	r0, r6, #3
    add	r4, r0, r1
    ldrb	r0, [r4, #4]
    cmp	r0, #1
    beq	.L_skip_20
    cmp	r0, #2
    beq	.L_skip_21
    b	.L_skip_22
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_20:
    ldr	r5, =DuelState
    ldr	r0, [r5, #36]
    lsl	r0, r0, #13
    lsr	r0, r0, #24
    ldrb	r1, [r4, #2]
    bl	CardHasAttribute
    lsl	r0, r0, #16
    cmp	r0, #0
    bne	.L_skip_23
    b	.L_skip_22
.L_skip_23:
    ldr	r0, [r5, #36]
    lsl	r0, r0, #13
    lsr	r0, r0, #24
    movs	r2, #255
    lsl	r2, r2, #8
    add	r1, r2, #0
    ldr	r2, =0x0000566C
    add	r2, r9
    orr	r0, r1
    strh	r0, [r2, #0]
    b	.L_skip_24
    .ltorg
.L_skip_21:
    ldrb	r0, [r4, #2]
    ldrb	r1, [r4, #3]
    cmp	r0, r1
    bne	.L_skip_25
    ldr	r5, =DuelState
    ldr	r0, [r5, #36]
    lsl	r0, r0, #13
    lsr	r0, r0, #24
    ldrb	r1, [r4, #2]
    bl	CardHasAttribute
    lsl	r0, r0, #16
    cmp	r0, #0
    bne	.L_skip_26
    b	.L_skip_22
.L_skip_26:
    ldr	r0, [r5, #40]
    lsl	r0, r0, #13
    lsr	r0, r0, #24
    ldrb	r1, [r4, #3]
    bl	CardHasAttribute
    lsl	r0, r0, #16
    cmp	r0, #0
    bne	.L_skip_27
    b	.L_skip_22
.L_skip_27:
    ldr	r1, [r5, #36]
    lsl	r1, r1, #13
    lsr	r1, r1, #24
    ldr	r0, [r5, #40]
    lsl	r0, r0, #13
    lsr	r0, r0, #24
    lsl	r0, r0, #8
    orr	r1, r0
    ldr	r0, =0x0000566C
    add	r0, r9
    strh	r1, [r0, #0]
.L_skip_24:
    mov	r3, sl
    ldrb	r2, [r3, #0]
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
    strb	r0, [r3, #0]
    movs	r0, #0
    b	.L_skip_28
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_25:
    ldr	r5, =DuelState
    ldr	r0, [r5, #36]
    lsl	r0, r0, #13
    lsr	r0, r0, #24
    ldrb	r1, [r4, #2]
    bl	CardHasAttribute
    lsl	r0, r0, #16
    cmp	r0, #0
    beq	.L_skip_29
    ldr	r0, [r5, #40]
    lsl	r0, r0, #13
    lsr	r0, r0, #24
    ldrb	r1, [r4, #3]
    bl	CardHasAttribute
    lsl	r0, r0, #16
    cmp	r0, #0
    beq	.L_skip_29
    ldr	r1, [r5, #36]
    lsl	r1, r1, #13
    lsr	r1, r1, #24
    ldr	r0, [r5, #40]
    lsl	r0, r0, #13
    lsr	r0, r0, #24
    lsl	r0, r0, #8
    orr	r1, r0
    ldr	r0, =0x0000566C
    add	r0, r9
    strh	r1, [r0, #0]
    mov	r0, sl
    ldrb	r2, [r0, #0]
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
    mov	r1, sl
.L_skip_10:
    strb	r0, [r1, #0]
    movs	r0, #0
    b	.L_skip_28
    .ltorg
.L_skip_29:
    ldr	r5, =DuelState
    ldr	r0, [r5, #36]
    lsl	r0, r0, #13
    lsr	r0, r0, #24
    ldr	r2, =ai_special_bank
    lsl	r1, r6, #3
    add	r4, r1, r2
    ldrb	r1, [r4, #3]
    bl	CardHasAttribute
    lsl	r0, r0, #16
    cmp	r0, #0
    beq	.L_skip_22
    ldr	r0, [r5, #40]
    lsl	r0, r0, #13
    lsr	r0, r0, #24
    ldrb	r1, [r4, #2]
    bl	CardHasAttribute
    lsl	r0, r0, #16
    cmp	r0, #0
    beq	.L_skip_22
    ldr	r2, =Duelist
    ldr	r1, [r5, #36]
    lsl	r1, r1, #13
    lsr	r1, r1, #24
    ldr	r0, [r5, #40]
    lsl	r0, r0, #13
    lsr	r0, r0, #24
    lsl	r0, r0, #8
    orr	r1, r0
    ldr	r3, =0x0000566C
    add	r0, r2, r3
    strh	r1, [r0, #0]
    ldr	r0, =0x0000566A
    add	r2, r2, r0
    ldrb	r3, [r2, #0]
    lsl	r1, r3, #27
    lsr	r1, r1, #28
    add	r1, #1
    movs	r0, #15
    and	r1, r0
    lsl	r1, r1, #1
    movs	r0, #31
    neg	r0, r0
    and	r0, r3
    b	.L_skip_16
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_22:
    add	r5, sp, #512
    ldr	r4, =str_that_monster_is_not_required_to_special
    add	r0, r7, #0
    bl	GetCardNameFromOrdId
    add	r2, r0, #0
    add	r0, r5, #0
    add	r1, r4, #0
    bl	ReplaceStringInTemplate2
    add	r0, r5, #0
    bl	AskQuestion
    ldr	r2, =Duelist
    ldr	r1, =0x0000566A
    add	r2, r2, r1
    movs	r0, #31
    neg	r0, r0
    ldrb	r3, [r2, #0]
    and	r0, r3
    movs	r1, #2
.L_skip_16:
    orr	r0, r1
    strb	r0, [r2, #0]
    movs	r0, #0
    b	.L_skip_28
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_4:
    bl	CleanupCardActions
    ldr	r0, =Duelist
    ldr	r1, =0x0000566C
    add	r6, r0, r1
    ldrb	r3, [r6, #0]
    cmp	r3, #255
    beq	.L_skip_30
    movs	r0, #1
    add	r1, r4, #0
    and	r1, r0
    lsl	r1, r1, #15
    movs	r0, #2
    orr	r1, r0
    lsl	r2, r5, #16
    lsr	r2, r2, #16
    add	r0, r3, #0
    bl	SendCardToGraveyard
.L_skip_30:
    ldrh	r6, [r6, #0]
    lsr	r3, r6, #8
    cmp	r3, #255
    beq	.L_skip_31
    movs	r0, #1
    and	r4, r0
    lsl	r1, r4, #15
    movs	r0, #2
    orr	r1, r0
    lsl	r2, r5, #16
    lsr	r2, r2, #16
    add	r0, r3, #0
    bl	SendCardToGraveyard
.L_skip_31:
    bl	ProcessCardActions
    movs	r0, #1
.L_skip_28:
    movs	r3, #192
    lsl	r3, r3, #2
    add	sp, r3
    pop	{r3, r4, r5}
    mov	r8, r3
    mov	r9, r4
    mov	sl, r5
    pop	{r4, r5, r6, r7}
    pop	{r1}
    bx	r1
    .ltorg
