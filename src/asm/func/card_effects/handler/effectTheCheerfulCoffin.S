.file "effectTheCheerfulCoffin.S"
.thumb
EffectTheCheerfulCoffin:
    push	{r4, r5, r6, lr}
    add	r5, r0, #0
    add	r3, r1, #0
    movs	r0, #8
    ldrb	r1, [r5, #2]
    and	r0, r1
    cmp	r0, #0
    beq	.L_skip
    b	.L_skip_2
.L_skip:
    ldr	r6, =EffectContext
    ldr	r0, =0x000007C6
    add	r2, r6, r0
    ldrb	r0, [r2, #0]
    cmp	r0, #126
    beq	.L_skip_3
    cmp	r0, #126
    bgt	.L_skip_4
    cmp	r0, #125
    beq	.L_skip_5
    b	.L_skip_2
    .ltorg
.L_skip_4:
    cmp	r0, #127
    beq	.L_skip_6
    cmp	r0, #128
    beq	.L_skip_7
    b	.L_skip_2
.L_skip_7:
    ldr	r1, =UnkRam_020204C7 - EffectContext
    add	r0, r6, r1
    movs	r1, #3
    strb	r1, [r0, #0]
    ldrb	r0, [r2, #0]
    sub	r0, #1
    strb	r0, [r2, #0]
.L_skip_6:
    ldr	r0, =UnkRam_020204C7 - EffectContext
    add	r4, r6, r0
    ldrb	r0, [r4, #0]
    cmp	r0, #0
    beq	.L_skip_2
    add	r0, r5, #0
    add	r1, r3, #0
    bl	ConditionTheCheerfulCoffin
    cmp	r0, #0
    beq	.L_skip_2
    ldrb	r4, [r4, #0]
    cmp	r4, #3
    bne	.L_skip_8
    ldr	r0, =PromptState
    ldr	r1, =PromptState_unk_816_0
    add	r0, r0, r1
    movs	r1, #1
    strh	r1, [r0, #0]
    movs	r0, #126
    b	.L_return
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_8:
    ldr	r0, =str_will_you_discard_a_monster_card_in_your
    bl	AskYesOrNoQuestion
    movs	r0, #126
    b	.L_return
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_3:
    ldr	r0, =PromptState
    ldr	r1, =PromptState_unk_816_0
    add	r0, r0, r1
    ldrh	r0, [r0, #0]
    cmp	r0, #0
    beq	.L_skip_2
    ldr	r0, =str_select_monster_card_in_your_hand_to_disc
    bl	AskQuestion
.L_loop:
    movs	r0, #125
    b	.L_return
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_5:
    movs	r0, #1
    bl	F_08009094
    cmp	r0, #0
    beq	.L_loop
    ldr	r3, =PlayerDuelData
    ldr	r1, =0x00005668
    add	r0, r3, r1
    ldrb	r4, [r0, #0]
    movs	r1, #127
    and	r1, r4
    lsl	r0, r1, #2
    add	r0, r0, r1
    lsl	r0, r0, #4
    lsr	r2, r4, #7
    ldr	r1, =PLAYER_DUEL_DATA_SIZE
    mul	r1, r2
    add	r0, r0, r1
    add	r0, r0, r3
    ldrh	r0, [r0, #36]
    lsl	r0, r0, #17
    ldr	r1, =card_stats
    lsr	r0, r0, #15
    add	r0, r0, r1
    ldr	r0, [r0, #0]
    movs	r1, #248
    lsl	r1, r1, #17
    and	r0, r1
    lsr	r0, r0, #20
    cmp	r0, #20
    bhi	.L_skip_9
    movs	r0, #1
    bl	F_080E6D88
    ldrb	r5, [r5, #0]
    lsl	r0, r5, #31
    lsr	r0, r0, #31
    add	r1, r4, #0
    movs	r2, #0
    bl	F_08019598
    ldr	r0, =UnkRam_020204C7 - EffectContext
    add	r1, r6, r0
    ldrb	r0, [r1, #0]
    sub	r0, #1
    strb	r0, [r1, #0]
    movs	r0, #127
    b	.L_return
    .ltorg
.L_skip_9:
    movs	r0, #3
    bl	F_080E6D88
    b	.L_loop
.L_skip_2:
    movs	r0, #0
.L_return:
    pop	{r4, r5, r6}
    pop	{r1}
    bx	r1
