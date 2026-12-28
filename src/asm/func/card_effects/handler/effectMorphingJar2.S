.file "effectMorphingJar2.S"
.thumb
EffectMorphingJar2:
    push	{r4, r5, r6, r7, lr}
    mov	r7, sl
    mov	r6, r9
    mov	r5, r8
    push	{r5, r6, r7}
    sub	sp, #12
    mov	r9, r0
    movs	r0, #8
    mov	r1, r9
    ldrb	r1, [r1, #2]
    and	r0, r1
    cmp	r0, #0
    beq	.L_skip
    b	.L_skip_2
.L_skip:
    ldr	r1, =EffectContext
    ldr	r2, =EffectContext_handler_step
    add	r0, r1, r2
    ldrb	r0, [r0, #0]
    sub	r0, #122
    add	r3, r1, #0
    cmp	r0, #6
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
    .word .L_case_7
.L_case_7:
    movs	r0, #0
    mov	r3, r9
    strb	r0, [r3, #9]
    strb	r0, [r3, #10]
    bl	CleanupCardActions
    movs	r6, #0
    mov	r4, r9
    add	r4, #9
    str	r4, [sp, #4]
.L_loop_2:
    movs	r3, #0
    add	r5, r6, #1
    mov	sl, r5
    ldr	r0, [sp, #4]
    add	r0, r0, r6
    mov	r8, r0
.L_loop:
    movs	r0, #11
    mul	r0, r6
    add	r0, r3, r0
    ldr	r2, =Duelist
    ldr	r4, =TargetSelect - Duelist
    add	r1, r2, r4
    add	r0, r0, r1
    ldrb	r5, [r0, #0]
    cmp	r5, #255
    beq	.L_skip_4
    movs	r4, #127
    and	r4, r5
    add	r0, r4, #0
    sub	r0, #100
    cmp	r0, #26
    bhi	.L_skip_5
    mov	r0, r9
    ldrb	r0, [r0, #0]
    lsl	r1, r0, #31
    lsr	r1, r1, #31
    lsl	r1, r1, #15
    movs	r0, #65
    orr	r1, r0
    mov	r4, r9
    ldrh	r4, [r4, #0]
    lsl	r2, r4, #23
    lsr	r2, r2, #24
    add	r0, r5, #0
    str	r3, [sp, #8]
    bl	SendCardToGraveyard
    ldr	r3, [sp, #8]
    b	.L_skip_4
    .ltorg
.L_skip_5:
    movs	r7, #1
    mov	r0, r9
    ldrh	r0, [r0, #0]
    lsl	r2, r0, #23
    lsr	r2, r2, #24
    add	r0, r5, #0
    movs	r1, #16
    str	r3, [sp, #8]
    bl	SendCardToGraveyard
    lsl	r0, r4, #2
    add	r0, r0, r4
    lsl	r0, r0, #4
    lsr	r2, r5, #7
    ldr	r1, =DUELIST_SIZE
    mul	r1, r2
    add	r0, r0, r1
    ldr	r1, =Duelist
    add	r4, r0, r1
    ldrh	r2, [r4, #36]
    lsl	r0, r2, #17
    lsr	r0, r0, #17
    bl	IsFusionMonster
    ldr	r3, [sp, #8]
    cmp	r0, #0
    beq	.L_skip_6
    movs	r7, #0
.L_skip_6:
    ldr	r0, =card_number_to_id
    ldrh	r5, [r4, #36]
    lsl	r1, r5, #17
    lsr	r1, r1, #16
    add	r1, r1, r0
    ldr	r0, =CARD_DARK_MAGICIAN_OF_CHAOS
    ldrh	r1, [r1, #0]
    cmp	r1, r0
    bne	.L_skip_7
    add	r0, r4, #0
    add	r0, #51
    ldrb	r0, [r0, #0]
    lsl	r0, r0, #27
    cmp	r0, #0
    bge	.L_skip_7
    movs	r7, #0
.L_skip_7:
    cmp	r7, #0
    beq	.L_skip_4
    mov	r1, r8
    ldrb	r0, [r1, #0]
    add	r0, #1
    strb	r0, [r1, #0]
.L_skip_4:
    add	r3, #1
    cmp	r3, #4
    ble	.L_loop
    mov	r6, sl
    cmp	r6, #1
    ble	.L_loop_2
    bl	ProcessCardActions
    movs	r0, #127
    b	.L_skip_8
    .ltorg
.L_case_6:
    movs	r6, #0
    mov	r7, r9
    add	r7, #9
.L_loop_3:
    add	r0, r7, r6
    ldrb	r0, [r0, #0]
    cmp	r0, #0
    beq	.L_skip_9
    movs	r0, #36
    cmp	r6, #0
    beq	.L_skip_10
    ldr	r0, =ACTION_PLAYER_1 | ACTION_SHUFFLE_DECK
.L_skip_10:
    bl	QueueAction
.L_skip_9:
    add	r6, #1
    cmp	r6, #1
    ble	.L_loop_3
    ldr	r0, =EffectContext
    ldr	r1, =Duelist
    ldr	r2, =TargetSelect - Duelist + TargetSelect_duel_music_enabled
    add	r1, r1, r2
    ldrb	r1, [r1, #0]
    lsl	r1, r1, #30
    lsr	r1, r1, #31
    ldr	r3, =EffectContext_handler_counter
    add	r0, r0, r3
    strb	r1, [r0, #0]
    movs	r0, #126
    b	.L_skip_8
    .ltorg
.L_case_5:
    ldr	r1, =EffectContext
    movs	r4, #249
    lsl	r4, r4, #3
    add	r0, r1, r4
    movs	r2, #0
    strb	r2, [r0, #0]
    ldr	r5, =EffectContext_handler_index
    add	r0, r1, r5
    strb	r2, [r0, #0]
    ldr	r0, =EffectContext_handler_step
    add	r1, r1, r0
    ldrb	r0, [r1, #0]
    sub	r0, #1
    strb	r0, [r1, #0]
    bl	CleanupCardActions
.L_case_4:
    ldr	r0, =EffectContext
    movs	r1, #249
    lsl	r1, r1, #3
    add	r6, r0, r1
    ldr	r2, =EffectContext_handler_counter
    add	r1, r0, r2
    ldrb	r2, [r1, #0]
    mov	r7, r9
    add	r7, #9
    add	r1, r7, r2
    ldrb	r3, [r6, #0]
    mov	r8, r3
    add	r3, r0, #0
    ldrb	r1, [r1, #0]
    cmp	r8, r1
    bcs	.L_skip_11
    ldr	r4, =EffectContext_handler_index
    add	r1, r3, r4
    ldr	r4, =Duelist
    ldr	r5, =DUELIST_SIZE
    mul	r2, r5
    add	r0, r2, r4
    ldrh	r0, [r0, #28]
    lsl	r0, r0, #19
    ldrb	r1, [r1, #0]
    lsr	r0, r0, #25
    cmp	r1, r0
    bcs	.L_skip_11
    add	r0, r1, r2
    ldr	r2, =Duelist_deck
    add	r1, r4, r2
    add	r0, r0, r1
    ldrb	r3, [r0, #0]
    ldr	r2, =card_stats
    movs	r1, #127
    and	r1, r3
    lsl	r0, r1, #2
    add	r0, r0, r1
    lsl	r0, r0, #4
    lsr	r1, r3, #7
    mul	r1, r5
    add	r0, r0, r1
    add	r0, r0, r4
    ldrh	r0, [r0, #36]
    lsl	r0, r0, #17
    lsr	r0, r0, #15
    add	r0, r0, r2
    ldr	r0, [r0, #0]
    movs	r1, #248
    lsl	r1, r1, #17
    and	r0, r1
    lsr	r0, r0, #20
    cmp	r0, #20
    bhi	.L_skip_12
    ldrb	r0, [r6, #0]
    add	r0, #2
    add	r0, r7, r0
    strb	r3, [r0, #0]
    mov	r0, r8
    add	r0, #1
    strb	r0, [r6, #0]
    b	.L_skip_13
    .ltorg
.L_skip_12:
    mov	r4, r9
    ldrh	r4, [r4, #0]
    lsl	r2, r4, #23
    lsr	r2, r2, #24
    add	r0, r3, #0
    movs	r1, #1
    bl	SendCardToGraveyard
.L_skip_13:
    ldr	r0, =EffectContext
    ldr	r5, =EffectContext_handler_index
    add	r0, r0, r5
    ldrb	r1, [r0, #0]
    add	r1, #1
    strb	r1, [r0, #0]
    movs	r0, #125
    b	.L_skip_8
    .ltorg
.L_skip_11:
    movs	r1, #249
    lsl	r1, r1, #3
    add	r0, r3, r1
    movs	r1, #0
    strb	r1, [r0, #0]
    ldr	r2, =EffectContext_handler_index
    add	r0, r3, r2
    strb	r1, [r0, #0]
    movs	r0, #124
    b	.L_skip_8
    .ltorg
.L_case_3:
    movs	r5, #249
    lsl	r5, r5, #3
    add	r4, r3, r5
    ldr	r0, =EffectContext_handler_counter
    add	r1, r3, r0
    mov	r2, r9
    add	r2, #9
    ldrb	r5, [r1, #0]
    add	r0, r5, r2
    add	r7, r2, #0
    ldrb	r5, [r4, #0]
    ldrb	r0, [r0, #0]
    cmp	r5, r0
    bcs	.L_skip_14
    mov	r8, r4
    mov	sl, r1
.L_loop_4:
    mov	r1, r8
    ldrb	r0, [r1, #0]
    add	r1, r0, #1
    mov	r3, r8
    strb	r1, [r3, #0]
    lsl	r0, r0, #24
    lsr	r0, r0, #24
    add	r0, #2
    add	r0, r2, r0
    ldrb	r5, [r0, #0]
    movs	r0, #127
    and	r0, r5
    lsl	r1, r0, #2
    add	r1, r1, r0
    lsl	r1, r1, #4
    lsr	r2, r5, #7
    ldr	r0, =DUELIST_SIZE
    mul	r0, r2
    add	r1, r1, r0
    ldr	r4, =Duelist
    add	r1, r1, r4
    ldrh	r1, [r1, #36]
    lsl	r0, r1, #17
    lsr	r2, r0, #17
    ldr	r1, =card_stats
    lsl	r0, r2, #2
    add	r0, r0, r1
    ldr	r0, [r0, #0]
    movs	r1, #240
    lsl	r1, r1, #21
    and	r0, r1
    lsr	r0, r0, #25
    cmp	r0, #4
    bhi	.L_skip_15
    add	r0, r2, #0
    bl	CannotBeSpecialSummoned
    add	r4, r0, #0
    cmp	r4, #0
    bne	.L_skip_15
    ldr	r0, =EffectContext
    ldr	r1, =EffectContext_handler_counter
    add	r6, r0, r1
    ldrb	r0, [r6, #0]
    bl	CountEmptyFieldSlots
    cmp	r0, #0
    bgt	.L_skip_16
.L_skip_15:
    mov	r2, sl
    ldrb	r0, [r2, #0]
    add	r1, r5, #0
    bl	QueueShowCardToGraveyard
    mov	r3, r9
    ldrh	r3, [r3, #0]
    lsl	r2, r3, #23
    lsr	r2, r2, #24
    add	r0, r5, #0
    movs	r1, #1
    bl	SendCardToGraveyard
    add	r2, r7, #0
    mov	r4, sl
    ldrb	r4, [r4, #0]
    add	r0, r4, r2
    mov	r5, r8
    ldrb	r5, [r5, #0]
    ldrb	r0, [r0, #0]
    cmp	r5, r0
    bcc	.L_loop_4
.L_skip_14:
    movs	r0, #123
    b	.L_skip_8
    .ltorg
.L_case_2:
    bl	ProcessCardActions
    movs	r0, #122
    b	.L_skip_8
.L_case:
    ldr	r0, =EffectContext_handler_counter
    add	r2, r3, r0
    ldr	r0, =Duelist
    ldr	r1, =TargetSelect - Duelist + TargetSelect_duel_music_enabled
    add	r0, r0, r1
    ldrb	r0, [r0, #0]
    lsl	r1, r0, #30
    lsr	r0, r1, #31
    ldrb	r3, [r2, #0]
    cmp	r3, r0
    bne	.L_skip_2
    add	r1, r0, #0
    movs	r0, #1
    sub	r0, r0, r1
    strb	r0, [r2, #0]
    movs	r0, #126
    b	.L_skip_8
    .ltorg
.L_skip_16:
    ldrb	r0, [r6, #0]
    str	r4, [sp, #0]
    add	r1, r5, #0
    movs	r2, #1
    movs	r3, #0
    bl	RecordSpecialSummon
    movs	r0, #124
    b	.L_skip_8
.L_skip_2:
    movs	r0, #0
.L_skip_8:
    add	sp, #12
    pop	{r3, r4, r5}
    mov	r8, r3
    mov	r9, r4
    mov	sl, r5
    pop	{r4, r5, r6, r7}
    pop	{r1}
    bx	r1
