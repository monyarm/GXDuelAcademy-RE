.file "effectARivalAppears.S"
.thumb
EffectARivalAppears:
    push	{r4, r5, r6, lr}
    add	r6, r0, #0
    movs	r0, #8
    ldrb	r2, [r6, #2]
    and	r0, r2
    cmp	r0, #0
    bne	.L_skip
    ldr	r0, =EffectContext
    ldr	r2, =0x000007C6
    add	r0, r0, r2
    ldrb	r2, [r0, #0]
    cmp	r2, #127
    beq	.L_skip_2
    cmp	r2, #127
    bgt	.L_skip_3
    cmp	r2, #126
    beq	.L_skip_4
    b	.L_skip
    .ltorg
.L_skip_3:
    cmp	r2, #128
    bne	.L_skip
    add	r0, r6, #0
    bl	ConditionARivalAppears
    lsl	r0, r0, #16
    cmp	r0, #0
    bne	.L_skip_5
    ldr	r0, =str_the_application_requirements_for_the_eff
    b	.L_skip_6
    .ltorg
.L_skip_5:
    ldrb	r1, [r6, #9]
    add	r0, r6, #0
    bl	CanTargetARivalAppears
    lsl	r0, r0, #16
    cmp	r0, #0
    bne	.L_skip_7
    ldr	r0, =str_there_is_no_card_that_can_be_the_target
.L_skip_6:
    bl	AskQuestion
    movs	r0, #10
    b	.L_return
    .ltorg
.L_skip_7:
    ldr	r0, =str_select_monster_in_the_list_to_special_su_3
    bl	AskQuestion
    movs	r0, #127
    b	.L_return
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_2:
    ldrb	r1, [r6, #0]
    lsl	r0, r1, #31
    lsr	r0, r0, #31
    ldr	r5, =card_number_to_id
    ldr	r4, =PlayerDuelData
    ldrh	r1, [r6, #0]
    lsl	r3, r1, #23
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
    ldrh	r2, [r1, #0]
    ldrb	r3, [r6, #9]
    movs	r1, #18
    bl	FusionSummonDialogue
    movs	r0, #126
    b	.L_return
    .ltorg
.L_skip_4:
    ldrb	r6, [r6, #0]
    lsl	r0, r6, #31
    lsr	r0, r0, #31
    ldr	r1, =DuelState
    ldr	r1, [r1, #36]
    lsl	r1, r1, #13
    lsr	r1, r1, #24
    movs	r2, #1
    movs	r3, #0
    bl	RecordMonsterSet
    movs	r0, #10
    b	.L_return
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip:
    movs	r0, #0
.L_return:
    pop	{r4, r5, r6}
    pop	{r1}
    bx	r1
