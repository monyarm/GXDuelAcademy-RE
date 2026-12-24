.file "effectDustTornado.S"
.thumb
EffectDustTornado:
    push	{r4, r5, r6, r7, lr}
    mov	r7, sl
    mov	r6, r9
    mov	r5, r8
    push	{r5, r6, r7}
    add	r6, r0, #0
    movs	r0, #8
    ldrb	r1, [r6, #2]
    and	r0, r1
    cmp	r0, #0
    beq	.L_skip
    b	.L_skip_2
.L_skip:
    ldr	r0, =EffectContext
    ldr	r2, =EffectContext_handler_step
    add	r0, r0, r2
    ldrb	r0, [r0, #0]
    sub	r0, #124
    cmp	r0, #4
    bls	.L_skip_3
    b	.L_skip_2
.L_skip_3:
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
.L_case_5:
    movs	r0, #15
    ldrb	r3, [r6, #8]
    and	r0, r3
    cmp	r0, #1
    beq	.L_skip_4
    b	.L_skip_2
.L_skip_4:
    ldrb	r1, [r6, #9]
    add	r0, r6, #0
    bl	CallCanTarget
    cmp	r0, #0
    bne	.L_skip_5
    b	.L_skip_2
.L_skip_5:
    ldrb	r7, [r6, #0]
    lsl	r0, r7, #31
    lsr	r0, r0, #31
    ldrb	r1, [r6, #9]
    ldrh	r6, [r6, #0]
    lsl	r2, r6, #23
    lsr	r2, r2, #24
    bl	DestroyCard
    movs	r0, #127
    b	.L_return
.L_case_4:
    movs	r5, #0
    ldr	r0, =Duelist
    mov	sl, r0
    ldrb	r3, [r6, #0]
    lsl	r0, r3, #31
    lsr	r0, r0, #31
    ldr	r1, =DUELIST_SIZE
    mov	r9, r1
    mov	r1, r9
    mul	r1, r0
    add	r1, sl
    ldrb	r7, [r1, #27]
    lsr	r2, r7, #7
    movs	r0, #63
    ldrb	r1, [r1, #28]
    and	r0, r1
    lsl	r0, r0, #1
    orr	r0, r2
    mov	ip, sl
    cmp	r5, r0
    blt	.L_skip_6
    b	.L_skip_2
.L_skip_6:
    mov	r8, ip
    mov	r7, r9
.L_loop:
    lsl	r0, r3, #31
    lsr	r0, r0, #31
    mul	r0, r7
    add	r0, r5, r0
    ldr	r1, =Duelist_hand
    add	r1, r8
    add	r0, r0, r1
    ldrb	r4, [r0, #0]
    movs	r1, #127
    and	r1, r4
    lsl	r0, r1, #2
    add	r0, r0, r1
    lsl	r0, r0, #4
    lsr	r1, r4, #7
    mul	r1, r7
    add	r0, r0, r1
    mov	r2, r8
    add	r1, r0, r2
    add	r0, r1, #0
    add	r0, #48
    ldrb	r0, [r0, #0]
    lsl	r0, r0, #27
    lsr	r0, r0, #27
    cmp	r0, #22
    bgt	.L_skip_7
    cmp	r0, #21
    blt	.L_skip_7
    ldr	r0, =card_number_to_id
    ldrh	r1, [r1, #36]
    lsl	r1, r1, #17
    lsr	r1, r1, #16
    add	r1, r1, r0
    ldrh	r1, [r1, #0]
    ldr	r0, =CARD_SPIRIT_MESSAGE_I
    cmp	r1, r0
    blt	.L_skip_8
    add	r0, #3
    cmp	r1, r0
    ble	.L_skip_7
    ldr	r0, =CARD_THE_SECOND_SARCOPHAGUS
    cmp	r1, r0
    bgt	.L_skip_8
    sub	r0, #1
    cmp	r1, r0
    bge	.L_skip_7
.L_skip_8:
    ldrb	r3, [r6, #0]
    lsl	r0, r3, #31
    lsr	r0, r0, #31
    movs	r2, #127
    and	r2, r4
    lsl	r1, r2, #2
    add	r1, r1, r2
    lsl	r1, r1, #4
    lsr	r2, r4, #7
    mul	r2, r7
    add	r1, r1, r2
    add	r1, ip
    ldrh	r1, [r1, #36]
    lsl	r1, r1, #17
    lsr	r1, r1, #17
    bl	HasZoneForSpellTrap
    lsl	r0, r0, #16
    cmp	r0, #0
    beq	.L_skip_7
    ldrb	r1, [r6, #0]
    lsl	r0, r1, #31
    lsr	r0, r0, #31
    add	r1, r4, #0
    movs	r2, #0
    bl	CanPayLifePoints
    cmp	r0, #0
    beq	.L_skip_7
    b	.L_skip_9
.L_skip_7:
    add	r5, #1
    ldrb	r3, [r6, #0]
    lsl	r0, r3, #31
    lsr	r0, r0, #31
    mov	r1, r9
    mul	r1, r0
    add	r1, sl
    ldrb	r0, [r1, #27]
    lsr	r2, r0, #7
    movs	r0, #63
    ldrb	r1, [r1, #28]
    and	r0, r1
    lsl	r0, r0, #1
    orr	r0, r2
    ldr	r1, =Duelist
    mov	ip, r1
    cmp	r5, r0
    blt	.L_loop
    b	.L_skip_2
    .ltorg
.L_case_3:
    ldr	r0, =PromptState
    ldr	r2, =PromptState_answer
    add	r0, r0, r2
    ldrh	r0, [r0, #0]
    cmp	r0, #0
    bne	.L_skip_10
    b	.L_skip_2
.L_skip_10:
    ldr	r0, =str_select_card_in_the_list_to_set_on_the_fi
    bl	AskQuestion
    movs	r0, #125
    b	.L_return
    .ltorg
.L_case_2:
    ldrb	r3, [r6, #0]
    lsl	r0, r3, #31
    lsr	r0, r0, #31
    ldr	r5, =card_number_to_id
    ldr	r4, =Duelist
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
    ldr	r3, =DUELIST_SIZE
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
    b	.L_return
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_case:
    ldr	r3, =card_stats
    ldr	r5, =Duelist
    ldr	r4, =DuelState
    ldr	r2, [r4, #36]
    lsl	r2, r2, #13
    lsr	r2, r2, #24
    movs	r1, #127
    and	r1, r2
    lsl	r0, r1, #2
    add	r0, r0, r1
    lsl	r0, r0, #4
    lsr	r2, r2, #7
    ldr	r1, =DUELIST_SIZE
    mul	r1, r2
    add	r0, r0, r1
    add	r0, r0, r5
    ldrh	r0, [r0, #36]
    lsl	r0, r0, #17
    lsr	r0, r0, #15
    add	r0, r0, r3
    ldr	r0, [r0, #0]
    movs	r1, #224
    lsl	r1, r1, #12
    and	r0, r1
    lsr	r0, r0, #17
    cmp	r0, #2
    bne	.L_skip_11
    ldrb	r7, [r6, #0]
    lsl	r1, r7, #31
    lsr	r0, r1, #31
    movs	r3, #11
    mul	r0, r3
    ldr	r7, =TargetSelect - Duelist + TargetSelect_field + 0xA
    add	r2, r5, r7
    add	r0, r0, r2
    ldrb	r0, [r0, #0]
    cmp	r0, #255
    beq	.L_skip_12
    lsr	r0, r1, #31
    add	r1, r0, #0
    mul	r1, r3
    add	r1, r1, r2
    ldrb	r1, [r1, #0]
    ldrh	r3, [r6, #0]
    lsl	r2, r3, #23
    lsr	r2, r2, #24
    bl	DestroyCard
.L_skip_12:
    ldrb	r7, [r6, #0]
    lsl	r0, r7, #31
    lsr	r0, r0, #31
    bl	PayForChainEnergy
    ldr	r0, [r4, #36]
    lsl	r0, r0, #13
    lsr	r0, r0, #24
    ldrb	r6, [r6, #0]
    lsl	r1, r6, #31
    lsr	r1, r1, #31
    lsl	r1, r1, #15
    movs	r2, #160
    lsl	r2, r2, #6
    orr	r1, r2
    bl	ActionMoveCard
    b	.L_skip_2
    .ltorg
.L_skip_11:
    ldrb	r1, [r6, #0]
    lsl	r0, r1, #31
    lsr	r0, r0, #31
    bl	PayForChainEnergy
    ldr	r4, [r4, #36]
    lsl	r4, r4, #13
    lsr	r4, r4, #24
    ldrb	r2, [r6, #0]
    lsl	r0, r2, #31
    lsr	r0, r0, #31
    bl	FindEmptySpellTrapZone
    ldrb	r6, [r6, #0]
    lsl	r1, r6, #31
    lsr	r1, r1, #31
    lsl	r1, r1, #15
    movs	r2, #63
    and	r2, r0
    lsl	r2, r2, #4
    movs	r0, #160
    lsl	r0, r0, #5
    orr	r2, r0
    orr	r1, r2
    add	r0, r4, #0
    bl	ActionMoveCard
    b	.L_skip_2
.L_skip_9:
    ldr	r0, =str_will_you_set_a_spell_or_trap_card_from_y
    bl	AskYesOrNoQuestion
    movs	r0, #126
    b	.L_return
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_2:
    movs	r0, #0
.L_return:
    pop	{r3, r4, r5}
    mov	r8, r3
    mov	r9, r4
    mov	sl, r5
    pop	{r4, r5, r6, r7}
    pop	{r1}
    bx	r1
