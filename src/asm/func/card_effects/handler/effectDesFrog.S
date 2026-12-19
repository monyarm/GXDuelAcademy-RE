.file "effectDesFrog.S"
.thumb
EffectDesFrog:
    push	{r4, r5, r6, r7, lr}
    mov	r7, sl
    mov	r6, r9
    mov	r5, r8
    push	{r5, r6, r7}
    sub	sp, #260
    add	r6, r0, #0
    str	r1, [sp, #256]
    ldr	r1, =EffectContext
    ldr	r2, =0x000007C6
    add	r0, r1, r2
    ldrb	r0, [r0, #0]
    sub	r0, #124
    mov	sl, r1
    cmp	r0, #4
    bls	.L_skip
    b	.L_skip_2
.L_skip:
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
.L_case_5:
    ldr	r0, =UnkRam_020204C7 - EffectContext
    add	r0, sl
    mov	ip, r0
    movs	r0, #0
    mov	r1, ip
    strb	r0, [r1, #0]
    movs	r4, #0
    ldr	r2, =PlayerDuelData
    ldrb	r3, [r6, #0]
    lsl	r0, r3, #31
    lsr	r0, r0, #31
    ldr	r1, =PLAYER_DUEL_DATA_SIZE
    mul	r0, r1
    add	r0, r0, r2
    ldr	r0, [r0, #28]
    lsl	r0, r0, #12
    lsr	r0, r0, #25
    mov	r9, r3
    cmp	r4, r0
    bge	.L_skip_3
    add	r7, r2, #0
    add	r5, r1, #0
    ldr	r2, =0x00002924
    add	r2, r2, r7
    mov	r8, r2
.L_loop:
    lsl	r3, r3, #31
    lsr	r0, r3, #31
    add	r1, r0, #0
    mul	r1, r5
    add	r1, r4, r1
    add	r1, r8
    movs	r0, #127
    ldrb	r1, [r1, #0]
    and	r0, r1
    lsl	r2, r0, #2
    add	r2, r2, r0
    lsl	r2, r2, #4
    lsr	r3, r3, #31
    add	r1, r3, #0
    mul	r1, r5
    add	r1, r4, r1
    add	r1, r8
    movs	r0, #128
    ldrb	r1, [r1, #0]
    and	r0, r1
    lsl	r0, r0, #24
    lsr	r0, r0, #31
    mul	r0, r5
    add	r2, r2, r0
    add	r2, r2, r7
    ldrh	r2, [r2, #36]
    lsl	r0, r2, #17
    lsr	r0, r0, #16
    ldr	r1, =card_number_to_id
    add	r0, r0, r1
    ldr	r1, =CARD_T_A_D_P_O_L_E
    ldrh	r0, [r0, #0]
    cmp	r0, r1
    bne	.L_skip_4
    mov	r2, ip
    ldrb	r0, [r2, #0]
    add	r0, #1
    strb	r0, [r2, #0]
.L_skip_4:
    add	r4, #1
    mov	r3, r9
    lsl	r0, r3, #31
    lsr	r0, r0, #31
    mul	r0, r5
    add	r0, r0, r7
    ldr	r0, [r0, #28]
    lsl	r0, r0, #12
    lsr	r0, r0, #25
    cmp	r4, r0
    blt	.L_loop
.L_skip_3:
    ldr	r0, =UnkRam_020204C7 - EffectContext
    add	r0, sl
    ldrb	r0, [r0, #0]
    cmp	r0, #0
    bne	.L_skip_5
    b	.L_skip_2
.L_skip_5:
    ldr	r1, =0x000007C6
    add	r1, sl
    ldrb	r0, [r1, #0]
    sub	r0, #1
    strb	r0, [r1, #0]
.L_case_4:
    add	r0, r6, #0
    ldr	r1, [sp, #256]
    bl	ConditionGraveyardHasMonster
    lsl	r0, r0, #16
    cmp	r0, #0
    bne	.L_skip_6
    b	.L_skip_2
.L_skip_6:
    ldr	r4, =str_will_you_special_summon_5_s_7_to_the_fie
    ldr	r0, =CARD_DES_FROG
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
    movs	r0, #126
    b	.L_skip_7
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_case_3:
    ldr	r0, =PromptState
    ldr	r1, =PromptState_unk_816_0
    add	r0, r0, r1
    ldrh	r0, [r0, #0]
    cmp	r0, #0
    beq	.L_skip_2
    ldr	r0, =str_select_monster_in_the_list_to_special_su_3
    bl	AskQuestion
    movs	r0, #125
    b	.L_skip_7
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_case_2:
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
.L_case:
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
    ldr	r0, =EffectContext
    ldr	r1, =UnkRam_020204C7 - EffectContext
    add	r0, r0, r1
    ldrb	r1, [r0, #0]
    sub	r1, #1
    strb	r1, [r0, #0]
    lsl	r1, r1, #24
    cmp	r1, #0
    beq	.L_skip_8
    movs	r0, #127
    b	.L_skip_7
    .ltorg
.L_skip_8:
    movs	r0, #10
    b	.L_skip_7
.L_skip_2:
    movs	r0, #0
.L_skip_7:
    add	sp, #260
    pop	{r3, r4, r5}
    mov	r8, r3
    mov	r9, r4
    mov	sl, r5
    pop	{r4, r5, r6, r7}
    pop	{r1}
    bx	r1
    .hword 0x0000
