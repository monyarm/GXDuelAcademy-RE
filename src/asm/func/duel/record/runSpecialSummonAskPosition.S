.file "runSpecialSummonAskPosition.S"
.thumb
RunSpecialSummonAskPosition:
    push	{r4, r5, r6, r7, lr}
    mov	r7, r8
    push	{r7}
    ldr	r2, =MonsterRecord
    ldr	r1, [r2, #4]
    lsr	r1, r1, #11
    movs	r0, #15
    ldrb	r3, [r2, #8]
    and	r0, r3
    lsl	r0, r0, #21
    orr	r0, r1
    lsl	r1, r0, #24
    lsr	r6, r1, #24
    lsl	r1, r0, #16
    lsr	r7, r1, #24
    lsr	r0, r0, #16
    lsl	r1, r0, #24
    lsr	r1, r1, #24
    mov	r8, r1
    lsr	r0, r0, #8
    movs	r1, #129
    add	r4, r2, #0
    cmp	r0, #0
    beq	.L_skip
    movs	r1, #130
.L_skip:
    add	r5, r1, #0
    add	r0, r4, #0
    add	r0, #94
    ldrh	r0, [r0, #0]
    lsl	r0, r0, #19
    lsr	r0, r0, #25
    cmp	r0, #5
    bls	.L_skip_2
    b	.L_skip_3
.L_skip_2:
    lsl	r0, r0, #2
    ldr	r1, =.L_jumptable
    add	r0, r0, r1
    ldr	r0, [r0, #0]
    mov	pc, r0
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_jumptable:
    .word .L_case
    .word .L_case_2
    .word .L_case_3
    .word .L_case_4
    .word .L_case_5
    .word .L_case_6
.L_case:
    bl	CleanupCardActions
    cmp	r6, #255
    beq	.L_skip_4
    add	r0, r6, #0
    add	r1, r5, #0
    movs	r2, #255
    bl	SendCardToGraveyard
.L_skip_4:
    cmp	r7, #255
    beq	.L_skip_5
    add	r0, r7, #0
    add	r1, r5, #0
    movs	r2, #255
    bl	SendCardToGraveyard
.L_skip_5:
    mov	r0, r8
    cmp	r0, #255
    beq	.L_skip_6
    add	r1, r5, #0
    movs	r2, #255
    bl	SendCardToGraveyard
.L_skip_6:
    bl	ProcessCardActions
    b	.L_skip_7
.L_case_2:
    ldrb	r1, [r4, #3]
    lsl	r0, r1, #31
    cmp	r0, #0
    beq	.L_skip_8
    ldr	r3, =Duelist
    ldrb	r2, [r4, #2]
    movs	r0, #127
    and	r0, r2
    lsl	r1, r0, #2
    add	r1, r1, r0
    lsl	r1, r1, #4
    movs	r0, #128
    and	r0, r2
    lsl	r0, r0, #24
    lsr	r0, r0, #31
    ldr	r2, =DUELIST_SIZE
    mul	r0, r2
    add	r1, r1, r0
    add	r1, r1, r3
    ldrh	r1, [r1, #36]
    lsl	r0, r1, #17
    lsr	r0, r0, #17
    add	r4, r0, #0
    ldr	r0, =PromptState
    ldr	r2, =PromptState_answer
    add	r5, r0, r2
    movs	r6, #0
    strh	r6, [r5, #0]
    add	r0, r4, #0
    bl	IsFlipEffectMonster
    cmp	r0, #0
    beq	.L_skip_9
    movs	r0, #1
    strh	r0, [r5, #0]
.L_skip_9:
    ldr	r1, =card_number_to_id
    lsl	r0, r4, #1
    add	r0, r0, r1
    ldrh	r1, [r0, #0]
    ldr	r0, =CARD_KISEITAI
    cmp	r1, r0
    beq	.L_skip_10
    cmp	r1, r0
    bgt	.L_skip_11
    sub	r0, #234
    cmp	r1, r0
    beq	.L_skip_10
    b	.L_skip_7
    .ltorg
.L_skip_11:
    ldr	r0, =CARD_SLATE_WARRIOR
    cmp	r1, r0
    beq	.L_skip_12
    b	.L_skip_7
    .ltorg
.L_skip_10:
    ldr	r0, =PromptState
    ldr	r3, =PromptState_answer
    add	r0, r0, r3
    movs	r1, #1
    strh	r1, [r0, #0]
    b	.L_skip_7
    .ltorg
.L_skip_12:
    strh	r6, [r5, #0]
    b	.L_skip_7
.L_skip_8:
    ldr	r0, =str_select_card_position
    ldrb	r1, [r4, #2]
    ldrb	r3, [r4, #5]
    lsl	r2, r3, #30
    lsr	r2, r2, #31
    bl	AskCardPositionDialogue
    b	.L_skip_13
    .ltorg
.L_case_3:
    ldr	r6, =MonsterRecord
    ldr	r0, =PromptState
    ldr	r1, =PromptState_answer
    add	r0, r0, r1
    movs	r4, #1
    ldrh	r0, [r0, #0]
    and	r0, r4
    lsl	r0, r0, #2
    movs	r1, #5
    neg	r1, r1
    ldrb	r2, [r6, #5]
    and	r1, r2
    orr	r1, r0
    strb	r1, [r6, #5]
    lsl	r0, r1, #29
    cmp	r0, #0
    blt	.L_skip_14
    movs	r0, #2
    orr	r1, r0
    strb	r1, [r6, #5]
.L_skip_14:
    ldrb	r3, [r6, #3]
    lsl	r0, r3, #31
    lsr	r0, r0, #31
    movs	r1, #0
    bl	FindFreeMonsterZone
    movs	r1, #127
    mov	r8, r1
    add	r1, r0, #0
    mov	r2, r8
    and	r1, r2
    lsl	r1, r1, #1
    movs	r7, #1
    add	r5, r7, #0
    ldrb	r3, [r6, #3]
    and	r5, r3
    orr	r5, r1
    strb	r5, [r6, #3]
    lsr	r0, r0, #7
    and	r0, r7
    and	r0, r4
    movs	r1, #2
    neg	r1, r1
    ldrb	r2, [r6, #4]
    and	r1, r2
    orr	r1, r0
    strb	r1, [r6, #4]
    ldr	r4, =card_number_to_id
    ldr	r3, =Duelist
    ldrb	r2, [r6, #2]
    mov	r0, r8
    and	r0, r2
    lsl	r1, r0, #2
    add	r1, r1, r0
    lsl	r1, r1, #4
    movs	r0, #128
    mov	ip, r0
    and	r0, r2
    lsl	r0, r0, #24
    lsr	r0, r0, #31
    ldr	r2, =DUELIST_SIZE
    mul	r0, r2
    add	r1, r1, r0
    add	r2, r1, r3
    ldrh	r1, [r2, #36]
    lsl	r0, r1, #17
    lsr	r0, r0, #16
    add	r0, r0, r4
    ldr	r1, =CARD_LAVA_GOLEM
    ldrh	r0, [r0, #0]
    cmp	r0, r1
    bne	.L_skip_15
    add	r1, r6, #0
    add	r1, #92
    add	r0, r7, #0
    ldrh	r1, [r1, #0]
    and	r0, r1
    cmp	r0, #0
    beq	.L_skip_15
    ldr	r0, [r2, #48]
    lsl	r2, r0, #12
    lsr	r1, r2, #24
    mov	r0, r8
    and	r0, r1
    cmp	r0, #15
    bne	.L_skip_15
    add	r0, r1, #0
    mov	r1, ip
    and	r1, r0
    lsl	r1, r1, #16
    lsr	r1, r1, #23
    lsl	r0, r5, #31
    lsr	r0, r0, #31
    cmp	r1, r0
    bne	.L_skip_15
    ldrb	r4, [r6, #2]
    sub	r0, r7, r1
    movs	r1, #0
    bl	FindFreeMonsterZone
    ldrb	r2, [r6, #3]
    lsl	r1, r2, #31
    lsr	r1, r1, #31
    sub	r1, r7, r1
    and	r1, r7
    lsl	r1, r1, #15
    movs	r2, #63
    and	r2, r0
    lsl	r2, r2, #4
    orr	r1, r2
    ldrb	r2, [r6, #5]
    lsl	r0, r2, #30
    lsr	r0, r0, #31
    and	r0, r7
    lsl	r0, r0, #3
    orr	r1, r0
    lsl	r2, r2, #29
    lsr	r2, r2, #31
    and	r2, r7
    lsl	r2, r2, #2
    orr	r1, r2
    add	r0, r4, #0
    bl	ActionMoveCard
    b	.L_skip_16
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_15:
    ldr	r4, =MonsterRecord
    ldrb	r0, [r4, #2]
    ldrb	r2, [r4, #3]
    lsl	r1, r2, #31
    lsr	r1, r1, #31
    lsl	r1, r1, #15
    lsr	r2, r2, #1
    movs	r3, #63
    and	r2, r3
    lsl	r2, r2, #4
    orr	r1, r2
    ldrb	r3, [r4, #5]
    lsl	r2, r3, #30
    lsr	r2, r2, #31
    lsl	r2, r2, #3
    orr	r1, r2
    movs	r2, #4
    and	r2, r3
    orr	r1, r2
    bl	ActionMoveCard
.L_skip_16:
    ldr	r4, =MonsterRecord
    ldrb	r3, [r4, #3]
    lsl	r0, r3, #31
    movs	r2, #59
    cmp	r0, #0
    beq	.L_skip_17
    ldr	r2, =0x0000803B
.L_skip_17:
    ldrb	r1, [r4, #2]
    add	r0, r2, #0
    movs	r2, #8
    bl	QueueActionParams
    b	.L_skip_13
    .ltorg
.L_case_4:
    bl	F_080185D4
.L_skip_7:
    ldr	r2, =MonsterRecord
    add	r2, #94
    ldrh	r3, [r2, #0]
    lsl	r1, r3, #19
    lsr	r1, r1, #25
    add	r1, #1
    movs	r0, #127
    and	r1, r0
    lsl	r1, r1, #6
    ldr	r0, =0xFFFFE03F
    and	r0, r3
    orr	r0, r1
    strh	r0, [r2, #0]
    movs	r0, #0
    b	.L_return
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_case_5:
    .hword 0x7961
    lsl	r0, r1, #30
    cmp	r0, #0
    bge	.L_skip_19
    ldrb	r1, [r4, #2]
    movs	r0, #85
    movs	r2, #1
    bl	QueueActionParams
.L_skip_19:
    add	r1, r4, #0
    add	r1, #95
    movs	r0, #31
    ldrb	r2, [r1, #0]
    and	r0, r2
    strb	r0, [r1, #0]
    add	r1, #1
    movs	r0, #16
    neg	r0, r0
    ldrb	r3, [r1, #0]
    and	r0, r3
    strb	r0, [r1, #0]
.L_skip_13:
    add	r3, r4, #0
    add	r3, #94
    ldrh	r2, [r3, #0]
    lsl	r1, r2, #19
    lsr	r1, r1, #25
    add	r1, #1
    movs	r0, #127
    and	r1, r0
    lsl	r1, r1, #6
    ldr	r0, =0xFFFFE03F
    and	r0, r2
    orr	r0, r1
    strh	r0, [r3, #0]
    movs	r0, #0
    b	.L_return
    .ltorg
.L_case_6:
    .hword 0x78E1
    lsl	r0, r1, #31
    lsr	r0, r0, #31
    ldrb	r1, [r4, #2]
    add	r5, r4, #0
    add	r5, #94
    ldrb	r3, [r5, #0]
    lsl	r2, r3, #26
    lsr	r2, r2, #28
    add	r3, r4, #0
    add	r3, #92
    ldrh	r3, [r3, #0]
    bl	FinishSummon
    cmp	r0, #0
    bne	.L_skip_20
    movs	r0, #0
    b	.L_return
.L_skip_20:
    add	r1, r4, #0
    add	r1, #95
    movs	r0, #31
    ldrb	r2, [r1, #0]
    and	r0, r2
    strb	r0, [r1, #0]
    add	r1, #1
.L_skip_18:
    movs	r0, #16
    neg	r0, r0
    ldrb	r3, [r1, #0]
    and	r0, r3
    strb	r0, [r1, #0]
    ldrh	r2, [r5, #0]
    lsl	r1, r2, #19
    lsr	r1, r1, #25
    add	r1, #1
    movs	r0, #127
    and	r1, r0
    lsl	r1, r1, #6
    ldr	r0, =0xFFFFE03F
    and	r0, r2
    orr	r0, r1
    strh	r0, [r5, #0]
    movs	r0, #0
    b	.L_return
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_3:
    movs	r0, #1
.L_return:
    pop	{r3}
    mov	r8, r3
    pop	{r4, r5, r6, r7}
    pop	{r1}
    bx	r1
