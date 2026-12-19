.file "effectTrapToDeckTop.S"
.thumb
EffectTrapToDeckTop:
    push	{r4, r5, r6, lr}
    sub	sp, #256
    add	r6, r0, #0
    movs	r0, #8
    ldrb	r2, [r6, #2]
    and	r0, r2
    cmp	r0, #0
    beq	.L_skip_9
    b	.L_skip_10
.L_skip_9:
    ldr	r0, =EffectContext
    ldr	r2, =0x000007C6
    add	r0, r0, r2
    ldrb	r5, [r0, #0]
    cmp	r5, #127
    beq	.L_skip_11
    cmp	r5, #127
    bgt	.L_skip_12
    cmp	r5, #126
    beq	.L_skip_13
    b	.L_skip_14
    .ltorg
.L_skip_12:
    cmp	r5, #128
    beq	.L_skip_15
    b	.L_skip_14
.L_skip_15:
    movs	r0, #1
    ldrb	r2, [r6, #0]
    and	r0, r2
    cmp	r0, #0
    beq	.L_skip_16
    b	.L_skip_10
.L_skip_16:
    add	r0, r6, #0
    bl	ConditionDeckHasMatch
    cmp	r0, #0
    bne	.L_skip_17
    b	.L_skip_10
.L_skip_17:
    ldr	r4, =card_number_to_id
    ldr	r3, =PlayerDuelData
    ldrh	r6, [r6, #0]
    lsl	r2, r6, #23
    lsr	r1, r2, #24
    movs	r0, #127
    and	r0, r1
    lsl	r1, r0, #2
    add	r1, r1, r0
    lsl	r1, r1, #4
    lsr	r2, r2, #24
    and	r5, r2
    lsr	r2, r5, #7
    ldr	r0, =PLAYER_DUEL_DATA_SIZE
    mul	r0, r2
    add	r1, r1, r0
    add	r1, r1, r3
    ldrh	r1, [r1, #36]
    lsl	r0, r1, #17
    lsr	r0, r0, #16
    add	r0, r0, r4
    ldrh	r2, [r0, #0]
    ldr	r0, =CARD_ASWAN_APPARITION
    cmp	r2, r0
    beq	.L_skip_18
    add	r0, #2
    cmp	r2, r0
    beq	.L_skip_19
    b	.L_skip_10
    .ltorg
.L_skip_18:
    ldr	r0, =str_will_you_place_a_trap_card_in_your_grave
    bl	AskYesOrNoQuestion
    b	.L_skip_20
    .ltorg
.L_skip_19:
    ldr	r0, =str_will_you_place_a_continuous_spell_card_i
    bl	AskYesOrNoQuestion
.L_skip_20:
    movs	r0, #127
    b	.L_skip_21
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_11:
    ldr	r0, =PromptState
    ldr	r1, =PromptState_unk_816_0
    add	r0, r0, r1
    ldrh	r0, [r0, #0]
    cmp	r0, #0
    beq	.L_skip_10
    ldr	r1, =str_select_6_d_7_cards_in_the_list_to_return
    mov	r0, sp
    movs	r2, #1
    bl	F_080E1FF0
    mov	r0, sp
    bl	AskQuestion
    movs	r0, #126
    b	.L_skip_21
    .ltorg
.L_skip_13:
    ldrb	r2, [r6, #0]
    lsl	r0, r2, #31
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
    b	.L_skip_21
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_14:
    ldrb	r1, [r6, #0]
    lsl	r0, r1, #31
    lsr	r0, r0, #31
    ldr	r1, =DuelState
    ldr	r1, [r1, #36]
    lsl	r1, r1, #13
    lsr	r1, r1, #24
    ldrh	r6, [r6, #0]
    lsl	r3, r6, #23
    lsr	r3, r3, #24
    movs	r2, #1
    bl	F_0801859C
.L_skip_10:
    movs	r0, #0
.L_skip_21:
    add	sp, #256
    pop	{r4, r5, r6}
    pop	{r1}
    bx	r1
    .ltorg
