.file "effectSummonCopies.S"
.thumb
EffectSummonCopies:
    push	{r4, r5, r6, r7, lr}
    mov	r7, sl
    mov	r6, r9
    mov	r5, r8
    push	{r5, r6, r7}
    sub	sp, #260
    add	r6, r0, #0
    mov	sl, r1
    movs	r0, #8
    ldrb	r1, [r6, #2]
    and	r0, r1
    lsl	r0, r0, #24
    lsr	r7, r0, #24
    cmp	r7, #0
    beq	.L_skip
    b	.L_skip_2
.L_skip:
    ldr	r0, =EffectContext
    ldr	r2, =EffectContext_handler_step
    add	r0, r0, r2
    ldrb	r5, [r0, #0]
    cmp	r5, #126
    bne	.L_skip_3
    b	.L_skip_4
.L_skip_3:
    cmp	r5, #126
    bgt	.L_skip_5
    cmp	r5, #125
    bne	.L_skip_6
    b	.L_skip_7
.L_skip_6:
    b	.L_skip_8
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_5:
    cmp	r5, #127
    beq	.L_skip_9
    cmp	r5, #128
    beq	.L_skip_10
    b	.L_skip_8
.L_skip_10:
    ldr	r4, =card_number_to_id
    ldr	r3, =Duelist
    ldrh	r0, [r6, #0]
    lsl	r2, r0, #23
    lsr	r1, r2, #24
    movs	r0, #127
    and	r0, r1
    lsl	r1, r0, #2
    add	r1, r1, r0
    lsl	r1, r1, #4
    lsr	r2, r2, #24
    and	r5, r2
    lsr	r2, r5, #7
    ldr	r0, =DUELIST_SIZE
    mul	r0, r2
    add	r1, r1, r0
    add	r1, r1, r3
    ldrh	r1, [r1, #36]
    lsl	r0, r1, #17
    lsr	r0, r0, #16
    add	r0, r0, r4
    ldrh	r1, [r0, #0]
    ldr	r0, =CARD_GIANT_GERM
    cmp	r1, r0
    beq	.L_skip_11
    add	r0, #1
    cmp	r1, r0
    beq	.L_skip_12
    b	.L_skip_13
    .ltorg
.L_skip_11:
    ldrb	r6, [r6, #0]
    lsl	r1, r6, #31
    lsr	r1, r1, #31
    movs	r0, #1
    sub	r0, r0, r1
    movs	r1, #250
    lsl	r1, r1, #1
    bl	InflictDamage
    b	.L_skip_13
.L_skip_12:
    ldrb	r6, [r6, #0]
    lsl	r0, r6, #31
    lsr	r0, r0, #31
    movs	r1, #250
    lsl	r1, r1, #2
    bl	GainLifePoints
    b	.L_skip_13
.L_skip_9:
    ldrb	r1, [r6, #0]
    lsl	r0, r1, #31
    lsr	r0, r0, #31
    ldrh	r2, [r6, #0]
    lsl	r3, r2, #23
    lsr	r2, r3, #24
    add	r1, r5, #0
    and	r1, r2
    lsl	r2, r1, #2
    add	r2, r2, r1
    lsl	r2, r2, #4
    lsr	r3, r3, #24
    movs	r1, #128
    mov	r9, r1
    and	r1, r3
    lsl	r1, r1, #16
    lsr	r1, r1, #23
    ldr	r3, =DUELIST_SIZE
    mov	r8, r3
    mov	r3, r8
    mul	r3, r1
    add	r1, r3, #0
    add	r2, r2, r1
    ldr	r1, =Duelist
    add	r2, r2, r1
    ldrh	r2, [r2, #36]
    lsl	r1, r2, #17
    lsr	r1, r1, #16
    ldr	r2, =card_number_to_id
    add	r1, r1, r2
    ldrh	r1, [r1, #0]
    movs	r2, #0
    bl	CountEffectCandidates
    cmp	r0, #0
    bne	.L_skip_14
    b	.L_skip_2
.L_skip_14:
    ldrb	r3, [r6, #0]
    lsl	r0, r3, #31
    lsr	r0, r0, #31
    bl	CountEmptyFieldSlots
    cmp	r0, #0
    bne	.L_skip_15
    b	.L_skip_2
.L_skip_15:
    add	r0, r6, #0
    mov	r1, sl
    bl	ConditionCanActivate
    cmp	r0, #0
    bne	.L_skip_16
    b	.L_skip_2
.L_skip_16:
    movs	r4, #1
    add	r0, r4, #0
    ldrb	r1, [r6, #0]
    and	r0, r1
    cmp	r0, #0
    bne	.L_skip_17
    ldrh	r3, [r6, #0]
    lsl	r7, r3, #23
    lsr	r0, r7, #24
    and	r0, r5
    lsl	r1, r0, #2
    add	r1, r1, r0
    lsl	r1, r1, #4
    lsr	r2, r7, #24
    mov	r0, r9
    and	r0, r2
    lsl	r0, r0, #16
    lsr	r0, r0, #23
    mov	r2, r8
    mul	r2, r0
    add	r0, r2, #0
    add	r1, r1, r0
    ldr	r0, =Duelist
    add	r1, r1, r0
    ldrh	r1, [r1, #36]
    lsl	r0, r1, #17
    lsr	r0, r0, #16
    ldr	r1, =card_number_to_id
    add	r0, r0, r1
    ldrh	r1, [r0, #0]
    ldr	r0, =CARD_NIMBLE_MOMONGA
    cmp	r1, r0
    beq	.L_skip_18
    cmp	r1, r0
    bgt	.L_skip_19
    sub	r0, #1
    cmp	r1, r0
    beq	.L_skip_20
    b	.L_skip_21
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_19:
    ldr	r0, =CARD_BUBONIC_VERMIN
    cmp	r1, r0
    beq	.L_skip_18
    ldr	r0, =CARD_TROOP_DRAGON
    cmp	r1, r0
    beq	.L_skip_22
    b	.L_skip_21
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_20:
    ldr	r4, =str_will_you_special_summon_5_s_7_to_the_fie
    lsr	r0, r7, #24
    b	.L_skip_23
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_18:
    ldr	r4, =str_will_you_set_5_s_7_on_the_field
    lsl	r0, r3, #23
    lsr	r0, r0, #24
.L_skip_23:
    bl	GetCardName
    add	r2, r0, #0
    add	r0, sp, #4
    add	r1, r4, #0
    bl	ReplaceStringInTemplate2
    b	.L_skip_21
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_22:
    add	r0, r6, #0
    mov	r1, sl
    bl	ConditionCanActivate
    cmp	r0, #0
    bne	.L_skip_17
    b	.L_skip_2
.L_skip_17:
    ldr	r0, =PromptState
    ldr	r2, =PromptState_answer
    add	r0, r0, r2
    strh	r4, [r0, #0]
    movs	r0, #126
    b	.L_skip_24
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_21:
    add	r0, sp, #4
    bl	AskYesOrNoQuestion
    movs	r0, #126
    b	.L_skip_24
.L_skip_4:
    ldr	r0, =PromptState
    ldr	r3, =PromptState_answer
    add	r0, r0, r3
    ldrh	r0, [r0, #0]
    cmp	r0, #0
    beq	.L_skip_8
    movs	r0, #125
    b	.L_skip_24
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_7:
    ldr	r4, =card_number_to_id
    ldr	r3, =Duelist
    ldrh	r0, [r6, #0]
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
    ldr	r2, =DUELIST_SIZE
    mul	r0, r2
    add	r1, r1, r0
    add	r1, r1, r3
    ldrh	r1, [r1, #36]
    lsl	r0, r1, #17
    lsr	r0, r0, #16
    add	r0, r0, r4
    ldrh	r1, [r0, #0]
    ldr	r0, =CARD_NIMBLE_MOMONGA
    cmp	r1, r0
    beq	.L_skip_25
    cmp	r1, r0
    bgt	.L_skip_26
    sub	r0, #1
    cmp	r1, r0
    beq	.L_skip_27
    b	.L_skip_13
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_26:
    ldr	r0, =CARD_BUBONIC_VERMIN
    cmp	r1, r0
    beq	.L_skip_28
    ldr	r0, =CARD_TROOP_DRAGON
    cmp	r1, r0
    beq	.L_skip_29
    b	.L_skip_13
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_27:
    movs	r0, #0
    bl	GetCardListLocation
    add	r1, r0, #0
    ldrb	r6, [r6, #0]
    lsl	r0, r6, #31
    lsr	r0, r0, #31
    str	r7, [sp, #0]
    movs	r2, #0
    movs	r3, #1
    bl	RecordSpecialSummon
    b	.L_skip_13
.L_skip_25:
    movs	r0, #0
    bl	GetCardListLocation
    add	r1, r0, #0
    ldrb	r6, [r6, #0]
    lsl	r0, r6, #31
    lsr	r0, r0, #31
    str	r7, [sp, #0]
    movs	r2, #1
    movs	r3, #0
    bl	RecordSpecialSummon
    b	.L_skip_13
.L_skip_28:
    movs	r0, #0
    bl	GetCardListLocation
    add	r1, r0, #0
    ldrb	r6, [r6, #0]
    lsl	r0, r6, #31
    lsr	r0, r0, #31
    str	r7, [sp, #0]
    movs	r2, #1
    movs	r3, #0
    bl	RecordSpecialSummon
    movs	r0, #10
    b	.L_skip_24
.L_skip_29:
    ldrb	r6, [r6, #0]
    lsl	r4, r6, #31
    lsr	r4, r4, #31
    movs	r0, #0
    bl	GetCardListLocation
    add	r1, r0, #0
    add	r0, r4, #0
    movs	r2, #1
    movs	r3, #0
    bl	RecordSpecialSummonAskPosition
    movs	r0, #10
    b	.L_skip_24
.L_skip_13:
    movs	r0, #127
    b	.L_skip_24
.L_skip_8:
    movs	r0, #1
    ldrb	r6, [r6, #0]
    and	r0, r6
    movs	r1, #36
    cmp	r0, #0
    beq	.L_skip_30
    ldr	r1, =0x00008024
.L_skip_30:
    add	r0, r1, #0
    bl	QueueAction
.L_skip_2:
    movs	r0, #0
.L_skip_24:
    add	sp, #260
    pop	{r3, r4, r5}
    mov	r8, r3
    mov	r9, r4
    mov	sl, r5
    pop	{r4, r5, r6, r7}
    pop	{r1}
    bx	r1
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
