.file "effectSpiritOfThePharaoh.S"
.thumb
EffectSpiritOfThePharaoh:
    push	{r4, r5, r6, lr}
    sub	sp, #256
    add	r6, r0, #0
    add	r3, r1, #0
    movs	r0, #8
    ldrb	r1, [r6, #2]
    and	r0, r1
    cmp	r0, #0
    beq	.L_skip
    b	.L_skip_2
.L_skip:
    ldr	r1, =EffectContext
    ldr	r2, =0x000007C6
    add	r0, r1, r2
    ldrb	r0, [r0, #0]
    sub	r0, #123
    add	r2, r1, #0
    cmp	r0, #5
    bls	.L_skip_3
    b	.L_skip_2
.L_skip_3:
    lsl	r0, r0, #2
    ldr	r1, =.L_jumptable
    add	r0, r0, r1
    ldr	r0, [r0, #0]
    mov	pc, r0
    .ltorg
.L_jumptable:
    .word .L_case
    .word .L_case_2
    .word .L_case_3
    .word .L_case_4
    .word .L_case_5
    .word .L_case_6
.L_case_6:
    ldr	r0, =0x000007C7
    add	r1, r2, r0
    movs	r0, #0
    strb	r0, [r1, #0]
    ldr	r0, =0x000007C6
    add	r1, r2, r0
    ldrb	r0, [r1, #0]
    sub	r0, #1
    strb	r0, [r1, #0]
.L_case_5:
    add	r0, r6, #0
    add	r1, r3, #0
    bl	ConditionCanActivate
    cmp	r0, #0
    bne	.L_skip_4
    b	.L_skip_2
.L_skip_4:
    ldrb	r1, [r6, #0]
    lsl	r0, r1, #31
    lsr	r0, r0, #31
    bl	CountEmptyFieldSlots
    cmp	r0, #0
    bne	.L_skip_5
    b	.L_skip_2
.L_skip_5:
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
    ldrh	r1, [r1, #0]
    movs	r2, #0
    bl	F_0805AEB0
    cmp	r0, #0
    bne	.L_skip_6
    b	.L_skip_2
.L_skip_6:
    ldr	r1, =str_will_you_special_summon_5_s_7_monster_to
    ldr	r0, =0x000039A2
    add	r2, r1, r0
    mov	r0, sp
    bl	ReplaceStringInTemplate2
    mov	r0, sp
    bl	AskYesOrNoQuestion
    movs	r0, #126
    b	.L_skip_7
    .ltorg
.L_case_4:
    ldr	r0, =PromptState
    ldr	r1, =PromptState_unk_816_0
    add	r0, r0, r1
    ldrh	r0, [r0, #0]
    cmp	r0, #0
    beq	.L_skip_2
    ldr	r0, =str_select_monster_in_the_list_to_special_su
    bl	AskQuestion
    movs	r0, #125
    b	.L_skip_7
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_case_3:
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
    movs	r0, #124
    b	.L_skip_7
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_case_2:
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
    movs	r0, #123
    b	.L_skip_7
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_case:
    movs	r0, #1
    ldrb	r6, [r6, #0]
    and	r0, r6
    movs	r1, #36
    cmp	r0, #0
    beq	.L_skip_8
    ldr	r1, =0x00008024
.L_skip_8:
    add	r0, r1, #0
    bl	F_080220D4
    ldr	r1, =EffectContext
    ldr	r0, =UnkRam_020204C7 - EffectContext
    add	r1, r1, r0
    ldrb	r0, [r1, #0]
    add	r0, #1
    strb	r0, [r1, #0]
    lsl	r0, r0, #24
    lsr	r0, r0, #24
    cmp	r0, #3
    bhi	.L_skip_2
    movs	r0, #127
    b	.L_skip_7
    .ltorg
.L_skip_2:
    movs	r0, #0
.L_skip_7:
    add	sp, #256
    pop	{r4, r5, r6}
    pop	{r1}
    bx	r1
    .hword 0x0000
