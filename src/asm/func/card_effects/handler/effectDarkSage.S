.file "effectDarkSage.S"
.thumb
EffectDarkSage:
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
    ldr	r3, =PromptState_unk_816_0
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
    ldr	r3, =PLAYER_DUEL_DATA_SIZE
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
    ldr	r3, =PLAYER_DUEL_DATA_SIZE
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
