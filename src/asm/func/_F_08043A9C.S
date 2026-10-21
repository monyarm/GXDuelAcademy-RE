.file "_F_08043A9C.S"
.thumb
    push	{r4, r5, r6, r7, lr}
    mov	r7, sl
    mov	r6, r9
    mov	r5, r8
    push	{r5, r6, r7}
    sub	sp, #256
    add	r6, r0, #0
    movs	r0, #8
    ldrb	r1, [r6, #2]
    and	r0, r1
    cmp	r0, #0
    beq	.L_skip
    b	.L_skip_2
.L_skip:
    movs	r0, #30
    ldrb	r2, [r6, #1]
    and	r0, r2
    cmp	r0, #12
    beq	.L_skip_3
    b	.L_skip_4
.L_skip_3:
    ldrh	r3, [r6, #0]
    lsl	r4, r3, #23
    lsr	r2, r4, #24
    ldr	r0, =PlayerDuelData
    mov	sl, r0
    add	r0, r2, #0
    movs	r1, #127
    and	r0, r1
    lsl	r1, r0, #2
    add	r1, r1, r0
    lsl	r1, r1, #4
    movs	r5, #128
    lsr	r2, r2, #7
    ldr	r3, =0x00002B08
    mov	r9, r3
    mov	r0, r9
    mul	r0, r2
    add	r1, r1, r0
    add	r1, sl
    add	r1, #58
    mov	r8, r1
    ldrb	r0, [r1, #0]
    ldr	r1, =0x00001497
    add	r7, r0, r1
    ldr	r0, =EffectContext
    ldr	r2, =0x000007C6
    add	r0, r0, r2
    ldrb	r2, [r0, #0]
    cmp	r2, #127
    beq	.L_skip_5
    cmp	r2, #127
    bgt	.L_skip_6
    cmp	r2, #126
    bne	.L_skip_7
    b	.L_skip_8
.L_skip_7:
    b	.L_skip_2
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_6:
    cmp	r2, #128
    beq	.L_skip_9
    b	.L_skip_2
.L_skip_9:
    ldrb	r3, [r6, #0]
    lsl	r4, r3, #31
    lsr	r4, r4, #31
    mov	r8, r7
    mov	r0, r8
    bl	F_080DD72C
    add	r1, r0, #0
    lsl	r1, r1, #16
    lsr	r1, r1, #16
    add	r0, r4, #0
    bl	F_0801112C
    lsl	r0, r0, #16
    cmp	r0, #0
    bne	.L_skip_10
    b	.L_skip_2
.L_skip_10:
    ldrb	r4, [r6, #0]
    lsl	r0, r4, #31
    lsr	r0, r0, #31
    ldr	r4, =card_number_to_id
    ldrh	r1, [r6, #0]
    lsl	r3, r1, #23
    lsr	r2, r3, #24
    movs	r1, #127
    and	r1, r2
    lsl	r2, r1, #2
    add	r2, r2, r1
    lsl	r2, r2, #4
    lsr	r3, r3, #24
    and	r5, r3
    lsr	r1, r5, #7
    mov	r3, r9
    mul	r3, r1
    add	r1, r3, #0
    add	r2, r2, r1
    add	r2, sl
    ldrh	r2, [r2, #36]
    lsl	r1, r2, #17
    lsr	r1, r1, #16
    add	r1, r1, r4
    ldrh	r1, [r1, #0]
    add	r2, r7, #0
    bl	F_0805AEB0
    cmp	r0, #0
    bne	.L_skip_11
    b	.L_skip_2
.L_skip_11:
    cmp	r0, #1
    beq	.L_skip_12
    movs	r0, #1
    ldrb	r6, [r6, #0]
    and	r0, r6
    cmp	r0, #0
    beq	.L_skip_13
.L_skip_12:
    movs	r0, #0
    bl	F_0800B86C
    ldr	r3, =DuelState
    movs	r1, #255
    and	r1, r0
    lsl	r1, r1, #11
    ldr	r0, [r3, #36]
    ldr	r2, =0xFFF807FF
    and	r0, r2
    orr	r0, r1
    str	r0, [r3, #36]
    movs	r0, #126
    b	.L_skip_14
    .ltorg
.L_skip_13:
    ldr	r4, [pc, #32]
    mov	r0, r8
    bl	F_080DD72C
    lsl	r0, r0, #16
    lsr	r0, r0, #16
    bl	GetCardNameFromOrdId
    add	r2, r0, #0
    mov	r0, sp
    add	r1, r4, #0
    bl	ReplaceStringInTemplate2
    mov	r0, sp
    bl	AskQuestion
    movs	r0, #127
    b	.L_skip_14
    add	r1, sp, #968
    lsr	r6, r0, #5
.L_skip_5:
    ldrb	r6, [r6, #0]
    lsl	r0, r6, #31
    lsr	r0, r0, #31
    ldr	r3, =card_number_to_id
    lsr	r1, r4, #24
    and	r1, r2
    lsl	r2, r1, #2
    add	r2, r2, r1
    lsl	r2, r2, #4
    lsr	r1, r4, #24
    and	r5, r1
    lsr	r1, r5, #7
    mov	r4, r9
    mul	r4, r1
    add	r1, r4, #0
    add	r2, r2, r1
    add	r2, sl
    ldrh	r2, [r2, #36]
    lsl	r1, r2, #17
    lsr	r1, r1, #16
    add	r1, r1, r3
    ldrh	r2, [r1, #0]
    movs	r1, #18
    add	r3, r7, #0
    bl	FusionSummonDialogue
    movs	r0, #126
    b	.L_skip_14
    .ltorg
.L_skip_8:
    ldr	r0, =DuelState
    ldr	r4, [r0, #36]
    lsl	r4, r4, #13
    lsr	r4, r4, #24
    ldrb	r1, [r6, #0]
    lsl	r0, r1, #31
    lsr	r0, r0, #31
    bl	F_08011120
    ldrb	r2, [r6, #0]
    lsl	r1, r2, #31
    movs	r5, #1
    lsr	r1, r1, #31
    lsl	r1, r1, #15
    movs	r2, #63
    and	r2, r0
    lsl	r2, r2, #4
    movs	r0, #160
    lsl	r0, r0, #5
    orr	r2, r0
    orr	r1, r2
    movs	r3, #8
    orr	r1, r3
    add	r0, r4, #0
    bl	F_080188AC
    mov	r4, r8
    ldrb	r1, [r4, #0]
    add	r1, #2
    movs	r0, #18
    bl	F_08022084
    ldrb	r0, [r6, #0]
    and	r5, r0
    movs	r0, #64
    cmp	r5, #0
    beq	.L_skip_15
    ldr	r0, =0x00008040
.L_skip_15:
    ldrh	r6, [r6, #0]
    lsl	r1, r6, #23
    lsr	r1, r1, #24
    bl	F_08022084
    movs	r0, #10
    b	.L_skip_14
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_4:
    ldrh	r6, [r6, #0]
    lsl	r1, r6, #23
    lsr	r1, r1, #24
    movs	r0, #66
    bl	F_08022084
    movs	r0, #18
    movs	r1, #1
    bl	F_08022084
.L_skip_2:
    movs	r0, #0
.L_skip_14:
    add	sp, #256
    pop	{r3, r4, r5}
    mov	r8, r3
    mov	r9, r4
    mov	sl, r5
    pop	{r4, r5, r6, r7}
    pop	{r1}
    bx	r1
    .hword 0x0000
    push	{r4, r5, r6, lr}
    add	r6, r0, #0
    ldr	r0, =EffectContext
    ldr	r1, =0x000007C6
    add	r0, r0, r1
    ldrb	r2, [r0, #0]
    cmp	r2, #126
    beq	.L_skip_16
    cmp	r2, #126
    bgt	.L_skip_17
    cmp	r2, #50
    bne	.L_skip_18
    b	.L_skip_19
.L_skip_18:
    cmp	r2, #125
    beq	.L_skip_20
    b	.L_skip_21
    .ltorg
.L_skip_17:
    cmp	r2, #127
    beq	.L_skip_22
    cmp	r2, #128
    beq	.L_skip_23
    b	.L_skip_21
.L_skip_23:
    ldr	r0, =str_will_you_add_a_spell_card_from_your_deck
    bl	AskYesOrNoQuestion
    movs	r0, #127
    b	.L_return
    .ltorg
.L_skip_22:
    ldr	r0, =PromptState
    ldr	r3, =0x00000816
    add	r0, r0, r3
    ldrh	r0, [r0, #0]
    cmp	r0, #0
    bne	.L_skip_24
    b	.L_skip_21
.L_skip_24:
    ldrb	r1, [r6, #0]
    lsl	r0, r1, #31
    lsr	r0, r0, #31
    ldr	r5, =card_number_to_id
    ldr	r4, =PlayerDuelData
    ldrh	r6, [r6, #0]
    lsl	r3, r6, #23
    lsr	r1, r3, #24
    and	r1, r2
    lsl	r2, r1, #2
    add	r2, r2, r1
    lsl	r2, r2, #4
    lsr	r3, r3, #24
    movs	r1, #128
    and	r1, r3
    lsl	r1, r1, #16
    lsr	r1, r1, #23
    ldr	r3, =0x00002B08
    mul	r1, r3
    add	r2, r2, r1
    add	r2, r2, r4
    ldrh	r2, [r2, #36]
    lsl	r1, r2, #17
    lsr	r1, r1, #16
    add	r1, r1, r5
    ldrh	r1, [r1, #0]
    movs	r2, #0
    bl	F_0805AEB0
    cmp	r0, #0
    bne	.L_skip_25
    movs	r0, #50
    b	.L_return
    .ltorg
.L_skip_25:
    ldr	r0, =str_select_card_in_the_list_to_add_to_your_h
    bl	AskQuestion
    movs	r0, #126
    b	.L_return
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_16:
    ldrb	r3, [r6, #0]
    lsl	r0, r3, #31
    lsr	r0, r0, #31
    ldr	r5, =card_number_to_id
    ldr	r4, =PlayerDuelData
    ldrh	r6, [r6, #0]
    lsl	r3, r6, #23
    lsr	r2, r3, #24
    movs	r1, #127
    and	r1, r2
    lsl	r2, r1, #2
    add	r2, r2, r1
    lsl	r2, r2, #4
    lsr	r3, r3, #24
    movs	r1, #128
    and	r1, r3
    lsl	r1, r1, #16
    lsr	r1, r1, #23
    ldr	r3, =0x00002B08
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
    movs	r0, #125
    b	.L_return
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_20:
    ldrb	r1, [r6, #0]
    lsl	r0, r1, #31
    lsr	r0, r0, #31
    ldr	r1, =DuelState
    ldr	r1, [r1, #36]
    lsl	r1, r1, #13
    lsr	r1, r1, #24
    ldrh	r3, [r6, #0]
    lsl	r2, r3, #23
    lsr	r2, r2, #24
    bl	F_08018570
    b	.L_skip_26
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_19:
    ldr	r2, =str_there_are_no_cards_in_your_deck_that_you
    lsl	r1, r2, #16
    lsr	r1, r1, #16
    lsr	r2, r2, #16
    movs	r0, #4
    bl	DrawDialogueNumber
.L_skip_26:
    movs	r0, #1
    ldrb	r6, [r6, #0]
    and	r0, r6
    movs	r1, #36
    cmp	r0, #0
    beq	.L_skip_27
    ldr	r1, =0x00008024
.L_skip_27:
    add	r0, r1, #0
    bl	F_080220D4
    movs	r0, #10
    b	.L_return
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_21:
    movs	r0, #0
.L_return:
    pop	{r4, r5, r6}
    pop	{r1}
    bx	r1
