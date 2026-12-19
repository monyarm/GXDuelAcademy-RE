.file "effectGadgetSearch.S"
.thumb
EffectGadgetSearch:
    push	{r4, r5, r6, r7, lr}
    mov	r7, sl
    mov	r6, r9
    mov	r5, r8
    push	{r5, r6, r7}
    sub	sp, #256
    add	r6, r0, #0
    movs	r7, #0
    movs	r0, #8
    ldrb	r1, [r6, #2]
    and	r0, r1
    cmp	r0, #0
    beq	.L_skip
    movs	r0, #0
    b	.L_skip_2
.L_skip:
    ldr	r3, =card_number_to_id
    ldr	r4, =PlayerDuelData
    ldrh	r5, [r6, #0]
    lsl	r2, r5, #23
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
    ldr	r2, =PLAYER_DUEL_DATA_SIZE
    mul	r0, r2
    add	r1, r1, r0
    add	r1, r1, r4
    ldrh	r1, [r1, #36]
    lsl	r0, r1, #17
    lsr	r0, r0, #16
    add	r0, r0, r3
    ldrh	r1, [r0, #0]
    ldr	r2, =CARD_RED_GADGET
    mov	r8, r3
    mov	ip, r4
    mov	sl, r5
    cmp	r1, r2
    beq	.L_skip_3
    cmp	r1, r2
    bgt	.L_skip_4
    ldr	r0, =CARD_GREEN_GADGET
    cmp	r1, r0
    beq	.L_skip_5
    b	.L_skip_6
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_4:
    ldr	r0, =CARD_YELLOW_GADGET
    cmp	r1, r0
    beq	.L_skip_7
    b	.L_skip_6
    .ltorg
.L_skip_5:
    add	r7, r2, #0
    b	.L_skip_6
.L_skip_3:
    ldr	r7, =0x0000180C
    b	.L_skip_6
    .ltorg
.L_skip_7:
    ldr	r7, =0x00001807
.L_skip_6:
    ldr	r0, =EffectContext
    ldr	r2, =0x000007C6
    add	r0, r0, r2
    ldrb	r4, [r0, #0]
    cmp	r4, #127
    beq	.L_skip_8
    cmp	r4, #127
    bgt	.L_skip_9
    cmp	r4, #10
    bne	.L_skip_10
    b	.L_skip_11
.L_skip_10:
    b	.L_skip_2
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_9:
    cmp	r4, #128
    beq	.L_skip_12
    b	.L_skip_2
.L_skip_12:
    ldrb	r1, [r6, #0]
    lsl	r0, r1, #31
    lsr	r0, r0, #31
    mov	r2, sl
    lsl	r3, r2, #23
    lsr	r2, r3, #24
    movs	r1, #127
    and	r1, r2
    lsl	r2, r1, #2
    add	r2, r2, r1
    lsl	r2, r2, #4
    lsr	r3, r3, #24
    and	r4, r3
    lsr	r3, r4, #7
    ldr	r1, =PLAYER_DUEL_DATA_SIZE
    mul	r1, r3
    add	r2, r2, r1
    add	r2, ip
    ldrh	r2, [r2, #36]
    lsl	r1, r2, #17
    lsr	r1, r1, #16
    add	r1, r8
    ldrh	r1, [r1, #0]
    add	r2, r7, #0
    bl	F_0805AEB0
    cmp	r0, #0
    beq	.L_skip_13
    movs	r1, #1
    add	r0, r1, #0
    ldrb	r6, [r6, #0]
    and	r0, r6
    cmp	r0, #0
    beq	.L_skip_14
    ldr	r0, =PromptState
    ldr	r2, =PromptState_unk_816_0
    add	r0, r0, r2
    strh	r1, [r0, #0]
    movs	r0, #127
    b	.L_skip_2
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_14:
    ldr	r4, =str_will_you_add_5_s_7_to_your_hand_from_the
    add	r0, r7, #0
    bl	F_080DD72C
    lsl	r0, r0, #16
    lsr	r0, r0, #16
    bl	GetCardNameFromOrdId
    add	r2, r0, #0
    mov	r0, sp
    add	r1, r4, #0
    bl	ReplaceStringInTemplate2
    mov	r0, sp
    bl	AskYesOrNoQuestion
    movs	r0, #127
    b	.L_skip_2
    .ltorg
.L_skip_13:
    ldr	r0, =str_there_are_no_cards_in_your_deck_that_you
    bl	AskQuestion
.L_loop:
    movs	r0, #10
    b	.L_skip_2
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_8:
    ldr	r0, =PromptState
    ldr	r1, =PromptState_unk_816_0
    add	r0, r0, r1
    ldrh	r0, [r0, #0]
    cmp	r0, #0
    beq	.L_loop
    movs	r2, #0
    ldrb	r6, [r6, #0]
    lsl	r5, r6, #31
    lsr	r0, r5, #31
    ldr	r1, =PLAYER_DUEL_DATA_SIZE
    mul	r0, r1
    add	r0, ip
    ldrh	r0, [r0, #28]
    lsl	r0, r0, #19
    lsr	r0, r0, #25
    cmp	r2, r0
    bge	.L_loop
    mov	r9, ip
    add	r4, r1, #0
    ldr	r0, =UnkRam_02024AF4 - PlayerDuelData
    add	r0, ip
    mov	r8, r0
    ldr	r6, =card_number_to_id
.L_loop_2:
    lsr	r0, r5, #31
    mul	r0, r4
    add	r0, r2, r0
    add	r0, r8
    ldrb	r3, [r0, #0]
    movs	r1, #127
    and	r1, r3
    lsl	r0, r1, #2
    add	r0, r0, r1
    lsl	r0, r0, #4
    lsr	r1, r3, #7
    mul	r1, r4
    add	r0, r0, r1
    add	r0, r9
    ldrh	r0, [r0, #36]
    lsl	r0, r0, #17
    lsr	r0, r0, #16
    add	r0, r0, r6
    ldrh	r0, [r0, #0]
    cmp	r0, r7
    beq	.L_skip_15
    add	r2, #1
    lsr	r0, r5, #31
    mul	r0, r4
    add	r0, ip
    ldrh	r0, [r0, #28]
    lsl	r0, r0, #19
    lsr	r0, r0, #25
    cmp	r2, r0
    blt	.L_loop_2
    b	.L_loop
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_15:
    lsr	r0, r5, #31
    mov	r1, sl
    lsl	r2, r1, #23
    lsr	r2, r2, #24
    add	r1, r3, #0
    bl	F_08018570
    b	.L_loop
.L_skip_11:
    movs	r0, #1
    ldrb	r6, [r6, #0]
    and	r0, r6
    movs	r1, #36
    cmp	r0, #0
    beq	.L_skip_16
    ldr	r1, =0x00008024
.L_skip_16:
    add	r0, r1, #0
    bl	F_080220D4
    movs	r0, #0
.L_skip_2:
    add	sp, #256
    pop	{r3, r4, r5}
    mov	r8, r3
    mov	r9, r4
    mov	sl, r5
    pop	{r4, r5, r6, r7}
    pop	{r1}
    bx	r1
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
