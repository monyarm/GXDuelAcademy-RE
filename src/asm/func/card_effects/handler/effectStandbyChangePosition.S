.file "effectStandbyChangePosition.S"
.thumb
EffectStandbyChangePosition:
    push	{r4, r5, r6, r7, lr}
    add	r5, r0, #0
    movs	r0, #8
    ldrb	r1, [r5, #2]
    and	r0, r1
    cmp	r0, #0
    beq	.L_skip
    b	.L_skip_2
.L_skip:
    ldr	r0, =EffectContext
    ldr	r2, =0x000007C6
    add	r0, r0, r2
    ldrb	r1, [r0, #0]
    cmp	r1, #127
    beq	.L_skip_3
    cmp	r1, #127
    bgt	.L_skip_4
    cmp	r1, #126
    beq	.L_skip_5
    b	.L_skip_2
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_4:
    cmp	r1, #128
    beq	.L_skip_6
    b	.L_skip_2
.L_skip_6:
    movs	r0, #1
    ldrb	r5, [r5, #0]
    and	r0, r5
    cmp	r0, #0
    beq	.L_skip_7
    b	.L_skip_2
.L_skip_7:
    ldr	r0, =str_will_you_change_the_position_of_your_opp
    bl	AskYesOrNoQuestion
    movs	r0, #127
    b	.L_return
    .ltorg
.L_skip_3:
    ldr	r0, =PromptState
    ldr	r2, =PromptState_unk_816_0
    add	r0, r0, r2
    ldrh	r0, [r0, #0]
    cmp	r0, #0
    bne	.L_skip_8
    b	.L_skip_2
.L_skip_8:
    ldr	r4, =card_number_to_id
    ldr	r3, =PlayerDuelData
    ldrh	r5, [r5, #0]
    lsl	r2, r5, #23
    lsr	r0, r2, #24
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
    add	r1, r1, r3
    ldrh	r1, [r1, #36]
    lsl	r0, r1, #17
    lsr	r0, r0, #16
    add	r0, r0, r4
    ldrh	r1, [r0, #0]
    ldr	r0, =CARD_GARUDA_THE_WIND_SPIRIT
    cmp	r1, r0
    beq	.L_skip_9
    cmp	r1, r0
    bgt	.L_skip_10
    sub	r0, #2
    cmp	r1, r0
    beq	.L_skip_9
    b	.L_skip_2
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_10:
    ldr	r0, =CARD_INFERNO_HAMMER
    cmp	r1, r0
    beq	.L_skip_11
    b	.L_skip_2
    .ltorg
.L_skip_9:
    ldr	r0, =str_select_opponent_s_face_up_monster_to_cha
    b	.L_skip_12
    .ltorg
.L_skip_11:
    ldr	r0, =str_select_monster_to_switch_to_face_down_de
.L_skip_12:
    bl	AskQuestion
.L_loop:
    movs	r0, #126
    b	.L_return
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_5:
    movs	r0, #224
    lsl	r0, r0, #16
    bl	F_08009094
    cmp	r0, #0
    beq	.L_loop
    ldr	r4, =PlayerDuelData
    ldr	r1, =0x00005668
    add	r0, r4, r1
    ldrb	r6, [r0, #0]
    ldrb	r2, [r5, #0]
    lsl	r0, r2, #31
    lsr	r0, r0, #31
    movs	r7, #1
    sub	r0, r7, r0
    add	r1, r6, #0
    movs	r2, #0
    movs	r3, #0
    bl	F_0801A36C
    ldr	r3, =card_number_to_id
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
    ldr	r2, =PLAYER_DUEL_DATA_SIZE
    mul	r0, r2
    add	r1, r1, r0
    add	r1, r1, r4
    ldrh	r1, [r1, #36]
    lsl	r0, r1, #17
    lsr	r0, r0, #16
    add	r0, r0, r3
    ldr	r1, =CARD_AQUA_SPIRIT
    ldrh	r0, [r0, #0]
    cmp	r0, r1
    bne	.L_skip_13
    add	r0, r7, #0
    ldrb	r5, [r5, #0]
    and	r0, r5
    movs	r2, #59
    cmp	r0, #0
    beq	.L_skip_14
    ldr	r2, =0x0000803B
.L_skip_14:
    add	r1, r6, #0
    add	r0, r2, #0
    movs	r2, #8
    bl	DrawDialogueNumber
.L_skip_13:
    movs	r0, #125
    b	.L_return
    .ltorg
.L_skip_2:
    movs	r0, #0
.L_return:
    pop	{r4, r5, r6, r7}
    pop	{r1}
    bx	r1
