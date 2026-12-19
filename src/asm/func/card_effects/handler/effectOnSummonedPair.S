.file "effectOnSummonedPair.S"
.thumb
EffectOnSummonedPair:
@ name: low confidence, shared by Decayed Commander; Vampire Orchis
    push	{r4, r5, r6, r7, lr}
    mov	r7, sl
    mov	r6, r9
    mov	r5, r8
    push	{r5, r6, r7}
    sub	sp, #256
    mov	r8, r0
    movs	r0, #8
    mov	r2, r8
    ldrb	r2, [r2, #2]
    and	r0, r2
    cmp	r0, #0
    beq	.L_skip
    b	.L_skip_2
.L_skip:
    ldr	r3, =EffectContext
    mov	r9, r3
    ldr	r0, =0x000007C6
    add	r0, r9
    ldrb	r0, [r0, #0]
    cmp	r0, #127
    bne	.L_skip_3
    b	.L_skip_4
.L_skip_3:
    cmp	r0, #128
    beq	.L_skip_5
    b	.L_skip_2
.L_skip_5:
    mov	r0, r8
    bl	ConditionOnSummon
    cmp	r0, #0
    bne	.L_skip_6
    b	.L_skip_2
.L_skip_6:
    movs	r6, #0
    ldr	r3, =PlayerDuelData
    mov	r0, r8
    ldrb	r4, [r0, #0]
    lsl	r0, r4, #31
    lsr	r0, r0, #31
    ldr	r5, =PLAYER_DUEL_DATA_SIZE
    add	r1, r0, #0
    mul	r1, r5
    add	r1, r1, r3
    ldrb	r0, [r1, #27]
    lsr	r2, r0, #7
    movs	r0, #63
    ldrb	r1, [r1, #28]
    and	r0, r1
    lsl	r0, r0, #1
    orr	r0, r2
    mov	ip, r3
    add	r7, r4, #0
    cmp	r6, r0
    blt	.L_skip_7
    b	.L_skip_8
.L_skip_7:
    movs	r1, #249
    lsl	r1, r1, #3
    add	r1, r9
    mov	sl, r1
    mov	r9, ip
.L_loop:
    mov	r3, r8
    ldrh	r3, [r3, #0]
    lsl	r2, r3, #23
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
    mul	r0, r5
    add	r1, r1, r0
    add	r1, ip
    ldrh	r1, [r1, #36]
    lsl	r0, r1, #17
    lsr	r0, r0, #16
    ldr	r1, =card_number_to_id
    add	r0, r0, r1
    ldrh	r1, [r0, #0]
    ldr	r0, =CARD_DECAYED_COMMANDER
    cmp	r1, r0
    beq	.L_skip_9
    add	r0, #4
    cmp	r1, r0
    beq	.L_skip_10
    b	.L_skip_2
    .ltorg
.L_skip_9:
    ldr	r5, =0x000015D1
    b	.L_skip_11
    .ltorg
.L_skip_10:
    ldr	r5, =0x000015D5
.L_skip_11:
    lsl	r4, r7, #31
    lsr	r0, r4, #31
    ldr	r3, =PLAYER_DUEL_DATA_SIZE
    mul	r0, r3
    add	r0, r6, r0
    ldr	r1, =UnkRam_02024A74 - PlayerDuelData
    add	r1, r9
    add	r0, r0, r1
    ldrb	r0, [r0, #0]
    mov	r2, sl
    strb	r0, [r2, #0]
    movs	r1, #127
    ldrb	r2, [r2, #0]
    add	r0, r2, #0
    and	r0, r1
    lsl	r1, r0, #2
    add	r1, r1, r0
    lsl	r1, r1, #4
    movs	r0, #128
    and	r2, r0
    lsl	r2, r2, #24
    lsr	r2, r2, #31
    add	r0, r2, #0
    mul	r0, r3
    add	r1, r1, r0
    add	r1, r9
    ldrh	r1, [r1, #36]
    lsl	r0, r1, #17
    lsr	r0, r0, #16
    ldr	r1, =card_number_to_id
    add	r0, r0, r1
    ldrh	r0, [r0, #0]
    cmp	r0, r5
    bne	.L_skip_12
    movs	r1, #1
    add	r0, r1, #0
    and	r0, r7
    cmp	r0, #0
    beq	.L_skip_13
    ldr	r0, =PromptState
    ldr	r2, =PromptState_unk_816_0
    add	r0, r0, r2
    strh	r1, [r0, #0]
    b	.L_skip_14
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_13:
    add	r0, r5, #0
    bl	F_080DD72C
    lsl	r0, r0, #16
    lsr	r0, r0, #16
    bl	GetCardNameFromOrdId
    add	r2, r0, #0
    mov	r0, sp
    ldr	r1, =str_will_you_special_summon_5_s_7_to_the_fie
    bl	ReplaceStringInTemplate2
    mov	r0, sp
    bl	AskYesOrNoQuestion
.L_skip_14:
    movs	r0, #127
    b	.L_skip_15
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_12:
    add	r6, #1
    lsr	r0, r4, #31
    add	r5, r3, #0
    add	r1, r0, #0
    mul	r1, r5
    add	r1, ip
    ldrb	r3, [r1, #27]
    lsr	r2, r3, #7
    movs	r0, #63
    ldrb	r1, [r1, #28]
    and	r0, r1
    lsl	r0, r0, #1
    orr	r0, r2
    cmp	r6, r0
    bge	.L_skip_8
    b	.L_loop
.L_skip_8:
    ldr	r0, =str_there_is_no_card_you_can_special_summon
    bl	AskQuestion
    movs	r0, #10
    b	.L_skip_15
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_4:
    ldr	r0, =PromptState
    ldr	r1, =PromptState_unk_816_0
    add	r0, r0, r1
    ldrh	r0, [r0, #0]
    cmp	r0, #0
    beq	.L_skip_2
    mov	r2, r8
    ldrb	r2, [r2, #0]
    lsl	r0, r2, #31
    lsr	r0, r0, #31
    movs	r1, #249
    lsl	r1, r1, #3
    add	r1, r9
    ldrb	r1, [r1, #0]
    movs	r2, #1
    movs	r3, #0
    bl	RecordMonsterSet
.L_skip_2:
    movs	r0, #0
.L_skip_15:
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
