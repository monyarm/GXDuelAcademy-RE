.file "effectNinjitsuArtOfTransformation.S"
.thumb
EffectNinjitsuArtOfTransformation:
    push	{r4, r5, r6, r7, lr}
    add	r7, r0, #0
    movs	r0, #8
    ldrb	r2, [r7, #2]
    and	r0, r2
    cmp	r0, #0
    beq	.L_skip
    b	.L_skip_2
.L_skip:
    ldr	r0, =EffectContext
    ldr	r2, =0x000007C6
    add	r0, r0, r2
    ldrb	r6, [r0, #0]
    cmp	r6, #126
    beq	.L_skip_3
    cmp	r6, #126
    bgt	.L_skip_4
    cmp	r6, #10
    bne	.L_skip_5
    b	.L_skip_6
.L_skip_5:
    cmp	r6, #125
    bne	.L_skip_7
    b	.L_skip_8
.L_skip_7:
    b	.L_skip_2
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_4:
    cmp	r6, #127
    beq	.L_skip_9
    cmp	r6, #128
    beq	.L_skip_10
    b	.L_skip_2
.L_skip_10:
    add	r0, r7, #0
    bl	ConditionOnSummon
    cmp	r0, #0
    bne	.L_skip_11
    b	.L_skip_2
.L_skip_11:
    ldrb	r1, [r7, #0]
    lsl	r0, r1, #31
    lsr	r0, r0, #31
    ldr	r5, =card_number_to_id
    ldr	r4, =PlayerDuelData
    ldrh	r2, [r7, #0]
    lsl	r3, r2, #23
    lsr	r2, r3, #24
    movs	r1, #127
    and	r1, r2
    lsl	r2, r1, #2
    add	r2, r2, r1
    lsl	r2, r2, #4
    lsr	r3, r3, #24
    and	r6, r3
    lsr	r3, r6, #7
    ldr	r1, =PLAYER_DUEL_DATA_SIZE
    mul	r1, r3
    add	r2, r2, r1
    add	r2, r2, r4
    ldrh	r2, [r2, #36]
    lsl	r1, r2, #17
    lsr	r1, r1, #16
    add	r1, r1, r5
    ldrh	r1, [r1, #0]
    ldrb	r2, [r7, #9]
    bl	F_0805AEB0
    cmp	r0, #0
    bne	.L_skip_12
    ldr	r0, =str_there_is_no_card_you_can_special_summon
    bl	AskQuestion
    movs	r0, #10
    b	.L_return
    .ltorg
.L_skip_12:
    ldr	r0, =str_select_monster_in_the_list_to_special_su_3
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
    ldr	r4, =PlayerDuelData
    ldrh	r2, [r7, #0]
    lsl	r3, r2, #23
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
    ldr	r3, =PLAYER_DUEL_DATA_SIZE
    mul	r1, r3
    add	r2, r2, r1
    add	r2, r2, r4
    ldrh	r2, [r2, #36]
    lsl	r1, r2, #17
    lsr	r1, r1, #16
    add	r1, r1, r5
    ldrh	r2, [r1, #0]
    ldrb	r3, [r7, #9]
    movs	r1, #18
    bl	FusionSummonDialogue
    movs	r0, #126
    b	.L_return
    .ltorg
.L_skip_3:
    ldrb	r7, [r7, #0]
    lsl	r0, r7, #31
    lsr	r0, r0, #31
    ldr	r1, =DuelState
    ldr	r1, [r1, #36]
    lsl	r1, r1, #13
    lsr	r1, r1, #24
    movs	r2, #1
    movs	r3, #0
    bl	RecordMonsterSet
    movs	r0, #125
    b	.L_return
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_8:
    movs	r0, #1
    ldrb	r1, [r7, #0]
    and	r0, r1
    movs	r3, #74
    cmp	r0, #0
    beq	.L_skip_13
    ldr	r3, =0x0000804A
.L_skip_13:
    ldrh	r7, [r7, #0]
    lsl	r1, r7, #23
    lsr	r1, r1, #24
    ldr	r0, =DuelState
    ldr	r2, [r0, #36]
    lsl	r2, r2, #13
    lsr	r2, r2, #24
    add	r0, r3, #0
    movs	r3, #3
    bl	DrawDialogueText
    movs	r0, #10
    b	.L_return
    .ltorg
.L_skip_6:
    movs	r0, #1
    ldrb	r7, [r7, #0]
    and	r0, r7
    movs	r1, #36
    cmp	r0, #0
    beq	.L_skip_14
    ldr	r1, =0x00008024
.L_skip_14:
    add	r0, r1, #0
    bl	F_080220D4
.L_skip_2:
    movs	r0, #0
.L_return:
    pop	{r4, r5, r6, r7}
    pop	{r1}
    bx	r1
    .ltorg
