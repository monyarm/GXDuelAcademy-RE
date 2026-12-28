.file "effectFuhRinKaZan.S"
.thumb
EffectFuhRinKaZan:
    push	{r4, r5, r6, r7, lr}
    mov	r7, r9
.L_loop_24:
    mov	r6, r8
    push	{r6, r7}
    add	r6, r0, #0
    add	r2, r1, #0
.L_loop_25:
    movs	r0, #8
    ldrb	r1, [r6, #2]
    and	r0, r1
    cmp	r0, #0
    beq	.L_skip_8
    b	.L_case_2
.L_skip_8:
    ldr	r1, =EffectContext
    ldr	r3, =EffectContext_handler_step
    add	r0, r1, r3
    ldrb	r0, [r0, #0]
    sub	r0, #100
    add	r4, r1, #0
    cmp	r0, #28
    bls	.L_skip_9
    b	.L_case_2
.L_skip_9:
    lsl	r0, r0, #2
    ldr	r1, =.L_jumptable
    add	r0, r0, r1
    ldr	r0, [r0, #0]
    mov	pc, r0
    .ltorg
.L_jumptable:
    .word .L_case
    .word .L_case_2
    .word .L_case_2
    .word .L_case_2
    .word .L_case_2
    .word .L_case_2
    .word .L_case_2
    .word .L_case_2
    .word .L_case_2
    .word .L_case_2
    .word .L_case_2
    .word .L_case_2
    .word .L_case_2
    .word .L_case_2
    .word .L_case_2
    .word .L_case_2
    .word .L_case_2
    .word .L_case_2
    .word .L_case_2
    .word .L_case_2
    .word .L_case_3
    .word .L_case_2
    .word .L_case_2
    .word .L_case_2
    .word .L_case_2
    .word .L_case_2
    .word .L_case_4
    .word .L_case_5
    .word .L_case_6
.L_case_6:
    add	r0, r6, #0
    add	r1, r2, #0
    bl	FuhRinKaZanEffects
    ldr	r3, =EffectContext
    movs	r1, #15
    and	r0, r1
    ldr	r4, =EffectContext_handler_counter
    add	r1, r3, r4
    movs	r2, #0
    strb	r0, [r1, #0]
    movs	r5, #249
    lsl	r5, r5, #3
    add	r3, r3, r5
    strb	r2, [r3, #0]
    ldr	r6, =table_17D9524
    ldrb	r2, [r1, #0]
    lsl	r0, r2, #2
    add	r0, r0, r2
    lsl	r5, r0, #2
    add	r0, r5, r6
    ldr	r0, [r0, #0]
    cmp	r0, #1
    beq	.L_skip_12
    cmp	r0, #1
    bgt	.L_skip_13
    cmp	r0, #0
    beq	.L_skip_14
    b	.L_skip_15
    .ltorg
.L_skip_13:
    cmp	r0, #2
    beq	.L_skip_16
    cmp	r0, #3
    beq	.L_skip_17
    b	.L_skip_15
.L_skip_14:
    ldr	r0, =str_there_is_no_valid_effect_you_can_select
    bl	AskQuestion
    movs	r0, #1
    b	.L_return
    .ltorg
.L_skip_12:
    add	r0, r6, #4
    add	r0, r5, r0
    ldr	r0, [r0, #0]
    strb	r0, [r3, #0]
.L_skip_11:
    movs	r0, #100
    b	.L_return
.L_skip_16:
    ldr	r0, =str_select_effect_to_activate
    ldr	r3, =fuh_rin_ka_zan_texts
    add	r1, r6, #4
    add	r1, r5, r1
.L_skip_10:
    ldr	r1, [r1, #0]
    lsl	r1, r1, #2
    add	r1, r1, r3
    ldr	r1, [r1, #0]
    add	r2, r6, #0
    add	r2, #8
    add	r2, r5, r2
    ldr	r2, [r2, #0]
    lsl	r2, r2, #2
    add	r2, r2, r3
    ldr	r2, [r2, #0]
    movs	r3, #0
    b	.L_skip_18
    .ltorg
.L_skip_17:
    ldr	r0, =str_select_effect_to_activate
    ldr	r4, =fuh_rin_ka_zan_texts
    add	r1, r6, #4
    add	r1, r5, r1
    ldr	r1, [r1, #0]
    lsl	r1, r1, #2
    add	r1, r1, r4
    ldr	r1, [r1, #0]
    add	r2, r6, #0
    add	r2, #8
    add	r2, r5, r2
    ldr	r2, [r2, #0]
    lsl	r2, r2, #2
    add	r2, r2, r4
    ldr	r2, [r2, #0]
    add	r3, r6, #0
    add	r3, #12
    add	r3, r5, r3
    ldr	r3, [r3, #0]
    lsl	r3, r3, #2
    add	r3, r3, r4
    ldr	r3, [r3, #0]
.L_skip_18:
    bl	AskMultiple
    movs	r0, #120
    b	.L_return
    .ltorg
.L_skip_15:
    ldr	r0, =PromptState
    ldr	r3, =PromptState_answer
    add	r0, r0, r3
    movs	r1, #2
    strh	r1, [r0, #0]
    ldr	r2, =EffectContext
    ldr	r4, =EffectContext_handler_step
    add	r1, r2, r4
    ldrb	r0, [r1, #0]
    sub	r0, #1
    strb	r0, [r1, #0]
    add	r4, r2, #0
.L_case_5:
    ldr	r0, =PromptState
    ldr	r5, =PromptState_answer
    add	r0, r0, r5
    ldrh	r0, [r0, #0]
    cmp	r0, #0
    beq	.L_skip_19
    cmp	r0, #1
    beq	.L_skip_20
    ldr	r0, =str_select_effect_to_activate
.ifdef REGION_JP
    ldr	r2, =0x00000B68
    add	r1, r0, r2
    ldr	r3, =0x00000B94
    add	r2, r0, r3
    ldr	r4, =0x00000E98
.else
    ldr	r2, =0x00000B8E
    add	r1, r0, r2
    ldr	r3, =0x00000BB8
    add	r2, r0, r3
    movs	r4, #240
    lsl	r4, r4, #4
.endif
    add	r3, r0, r4
    bl	AskMultiple
    movs	r0, #126
    b	.L_return
    .ltorg
.L_skip_19:
    movs	r5, #249
    lsl	r5, r5, #3
    add	r1, r4, r5
    movs	r0, #3
    b	.L_skip_21
.L_skip_20:
    movs	r0, #249
    lsl	r0, r0, #3
    add	r1, r4, r0
    movs	r0, #4
    b	.L_skip_21
.L_case_4:
    ldr	r0, =PromptState
    ldr	r1, =PromptState_answer
    add	r0, r0, r1
    ldrh	r0, [r0, #0]
    cmp	r0, #0
    beq	.L_skip_22
    cmp	r0, #1
    beq	.L_skip_23
    ldr	r0, =str_select_effect_to_activate
.ifdef REGION_JP
    ldr	r2, =0x00000BC6
    add	r1, r0, r2
    ldr	r3, =0x00000E1C
    add	r2, r0, r3
    ldr	r4, =0x00000E98
.else
    ldr	r2, =0x00000BEA
    add	r1, r0, r2
    ldr	r3, =0x00000E7C
    add	r2, r0, r3
    movs	r4, #240
    lsl	r4, r4, #4
.endif
    add	r3, r0, r4
    bl	AskMultiple
    movs	r0, #127
    b	.L_return
    .ltorg
.L_skip_22:
    movs	r5, #249
    lsl	r5, r5, #3
    add	r1, r4, r5
    movs	r0, #1
    b	.L_skip_21
.L_skip_23:
    movs	r0, #249
    lsl	r0, r0, #3
    add	r1, r4, r0
    movs	r0, #2
.L_skip_21:
    strb	r0, [r1, #0]
    movs	r0, #100
    b	.L_return
.L_case_3:
    ldr	r3, =table_17D9524
    ldr	r1, =PromptState
    ldr	r2, =PromptState_answer
    add	r1, r1, r2
    ldr	r5, =EffectContext_handler_counter
    add	r2, r4, r5
    ldrb	r5, [r2, #0]
    lsl	r0, r5, #2
    add	r0, r0, r5
    ldrh	r1, [r1, #0]
    add	r0, r1, r0
    lsl	r0, r0, #2
    add	r3, #4
    add	r0, r0, r3
    ldr	r1, [r0, #0]
    movs	r2, #249
    lsl	r2, r2, #3
    add	r0, r4, r2
    strb	r1, [r0, #0]
    ldr	r3, =EffectContext_handler_step
    add	r1, r4, r3
    movs	r0, #100
    strb	r0, [r1, #0]
.L_case:
    movs	r5, #249
    lsl	r5, r5, #3
    add	r0, r4, r5
    ldrb	r0, [r0, #0]
    cmp	r0, #2
    beq	.L_skip_24
    cmp	r0, #2
    bgt	.L_skip_25
    cmp	r0, #1
    beq	.L_skip_26
    b	.L_case_2
    .ltorg
.L_skip_25:
    cmp	r0, #3
    beq	.L_skip_27
    cmp	r0, #4
    bne	.L_skip_28
    b	.L_skip_29
.L_skip_28:
    b	.L_case_2
.L_skip_26:
    bl	CleanupCardActions
    movs	r4, #0
    movs	r5, #1
    ldr	r7, =TargetSelect
.L_loop_26:
    ldrb	r0, [r6, #0]
    lsl	r2, r0, #31
    lsr	r0, r2, #31
    sub	r0, r5, r0
    movs	r1, #11
    mul	r0, r1
    add	r0, r4, r0
    add	r0, r0, r7
    ldrb	r3, [r0, #0]
    cmp	r3, #255
    beq	.L_skip_30
    lsr	r0, r2, #31
    add	r1, r5, #0
    and	r1, r0
    lsl	r1, r1, #15
    movs	r0, #65
    orr	r1, r0
    ldrh	r0, [r6, #0]
    lsl	r2, r0, #23
    lsr	r2, r2, #24
    add	r0, r3, #0
    bl	SendCardToGraveyard
.L_skip_30:
    add	r4, #1
    cmp	r4, #4
    ble	.L_loop_26
    bl	ProcessCardActions
    b	.L_case_2
    .ltorg
.L_skip_24:
    bl	CleanupCardActions
    movs	r4, #0
    ldr	r1, =Duelist
    mov	r8, r1
    ldr	r2, =card_stats
    mov	r9, r2
.L_loop_27:
    movs	r5, #0
    ldrb	r2, [r6, #0]
    lsl	r0, r2, #31
    lsr	r0, r0, #31
    movs	r1, #1
    sub	r1, r1, r0
    movs	r0, #11
    mul	r0, r1
    add	r0, r4, r0
    ldr	r1, =TargetSelect - Duelist
    add	r1, r8
    add	r0, r0, r1
    ldrb	r3, [r0, #0]
    add	r7, r2, #0
    cmp	r3, #255
    beq	.L_skip_31
    cmp	r4, #4
    ble	.L_skip_32
    movs	r5, #1
.L_skip_32:
    movs	r0, #127
    and	r0, r3
    lsl	r1, r0, #2
    add	r1, r1, r0
    lsl	r1, r1, #4
    lsr	r2, r3, #7
    ldr	r0, =DUELIST_SIZE
    mul	r0, r2
    add	r1, r1, r0
    add	r1, r8
    ldrh	r1, [r1, #36]
    lsl	r0, r1, #17
    lsr	r0, r0, #15
    add	r0, r9
    ldr	r0, [r0, #0]
    movs	r1, #248
    lsl	r1, r1, #17
    and	r0, r1
    lsr	r0, r0, #20
    cmp	r0, #22
    bgt	.L_skip_33
    cmp	r0, #21
    blt	.L_skip_33
    movs	r5, #1
.L_skip_33:
    cmp	r5, #0
    beq	.L_skip_31
    lsl	r1, r7, #31
    lsr	r1, r1, #31
    lsl	r1, r1, #15
    movs	r0, #65
    orr	r1, r0
    ldrh	r5, [r6, #0]
    lsl	r2, r5, #23
    lsr	r2, r2, #24
    add	r0, r3, #0
    bl	SendCardToGraveyard
.L_skip_31:
    add	r4, #1
    cmp	r4, #10
    ble	.L_loop_27
    bl	ProcessCardActions
    b	.L_case_2
    .ltorg
.L_skip_27:
    ldrb	r6, [r6, #0]
    lsl	r1, r6, #31
    lsr	r1, r1, #31
    movs	r0, #1
    sub	r0, r0, r1
    movs	r1, #1
    movs	r2, #2
    bl	RequestRandomDiscard
    movs	r0, #10
    b	.L_return
.L_skip_29:
    ldrb	r6, [r6, #0]
    lsl	r0, r6, #31
    lsr	r0, r0, #31
    movs	r1, #2
    bl	DrawCards
.L_case_2:
    movs	r0, #0
.L_return:
    pop	{r3, r4}
    mov	r8, r3
    mov	r9, r4
    pop	{r4, r5, r6, r7}
    pop	{r1}
    bx	r1
