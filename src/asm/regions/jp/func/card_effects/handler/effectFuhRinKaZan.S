.file "effectFuhRinKaZan.S"
.thumb
.balign 4
EffectFuhRinKaZan:
    push	{r4, r5, r6, r7, lr}
    mov	r7, r9
    mov	r6, r8
    push	{r6, r7}
    add	r6, r0, #0
    add	r2, r1, #0
    movs	r0, #8
    ldrb	r1, [r6, #2]
    and	r0, r1
    cmp	r0, #0
    beq	.L_loc_2
    b	.L_loc_33
.L_loc_2:
    ldr	r1, .L_data_1
    ldr	r3, .L_data_2
    add	r0, r1, r3
    ldrb	r0, [r0, #0]
    sub	r0, #100
    add	r4, r1, #0
    cmp	r0, #28
    bls	.L_loc_3
    b	.L_loc_33
.L_loc_3:
    lsl	r0, r0, #2
    ldr	r1, .L_data_3
    add	r0, r0, r1
    ldr	r0, [r0, #0]
    mov	pc, r0
.L_data_1:
    .word EffectContext
.L_data_2:
    .word EffectContext_handler_step
.L_data_3:
    .word .L_data_4
.L_data_4:
    .word .L_loc_20
    .word .L_loc_33
    .word .L_loc_33
    .word .L_loc_33
    .word .L_loc_33
    .word .L_loc_33
    .word .L_loc_33
    .word .L_loc_33
    .word .L_loc_33
    .word .L_loc_33
    .word .L_loc_33
    .word .L_loc_33
    .word .L_loc_33
    .word .L_loc_33
    .word .L_loc_33
    .word .L_loc_33
    .word .L_loc_33
    .word .L_loc_33
    .word .L_loc_33
    .word .L_loc_33
    .word .L_loc_19
    .word .L_loc_33
    .word .L_loc_33
    .word .L_loc_33
    .word .L_loc_33
    .word .L_loc_33
    .word .L_loc_15
    .word .L_loc_12
    .word .L_loc_4
.L_loc_4:
    add	r0, r6, #0
    add	r1, r2, #0
    bl	F_080373A8
    ldr	r3, .L_data_5
    movs	r1, #15
    and	r0, r1
    ldr	r4, .L_data_6
    add	r1, r3, r4
    movs	r2, #0
    strb	r0, [r1, #0]
    movs	r5, #249
    lsl	r5, r5, #3
    add	r3, r3, r5
    strb	r2, [r3, #0]
    ldr	r6, .L_data_7
    ldrb	r2, [r1, #0]
    lsl	r0, r2, #2
    add	r0, r0, r2
    lsl	r5, r0, #2
    add	r0, r5, r6
    ldr	r0, [r0, #0]
    cmp	r0, #1
    beq	.L_loc_7
    cmp	r0, #1
    bgt	.L_loc_5
    cmp	r0, #0
    beq	.L_loc_6
    b	.L_loc_11
    .hword 0x0000
.L_data_5:
    .word EffectContext
.L_data_6:
    .word EffectContext_unk_7C7
.L_data_7:
    .word table_17D9524
.L_loc_5:
    cmp	r0, #2
    beq	.L_loc_8
    cmp	r0, #3
    beq	.L_loc_9
    b	.L_loc_11
.L_loc_6:
    ldr	r0, .L_data_8
    bl	AskQuestion
    movs	r0, #1
    b	.L_loc_34
.L_data_8:
    .word str_there_is_no_valid_effect_you_can_select
.L_loc_7:
    add	r0, r6, #4
    add	r0, r5, r0
    ldr	r0, [r0, #0]
    strb	r0, [r3, #0]
    movs	r0, #100
    b	.L_loc_34
.L_loc_8:
    ldr	r0, .L_data_9
    ldr	r3, .L_data_10
    add	r1, r6, #4
    add	r1, r5, r1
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
    b	.L_loc_10
    .hword 0x0000
.L_data_9:
    .word str_select_effect_to_activate
.L_data_10:
    .word D_097D9664
.L_loc_9:
    ldr	r0, .L_data_11
    ldr	r4, .L_data_12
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
.L_loc_10:
    bl	AskMultiple
    movs	r0, #120
    b	.L_loc_34
.L_data_11:
    .word str_select_effect_to_activate
.L_data_12:
    .word D_097D9664
.L_loc_11:
    ldr	r0, .L_data_13
    ldr	r3, .L_data_14
    add	r0, r0, r3
    movs	r1, #2
    strh	r1, [r0, #0]
    ldr	r2, .L_data_15
    ldr	r4, .L_data_16
    add	r1, r2, r4
    ldrb	r0, [r1, #0]
    sub	r0, #1
    strb	r0, [r1, #0]
    add	r4, r2, #0
.L_loc_12:
    ldr	r0, .L_data_13
    ldr	r5, .L_data_14
    add	r0, r0, r5
    ldrh	r0, [r0, #0]
    cmp	r0, #0
    beq	.L_loc_13
    cmp	r0, #1
    beq	.L_loc_14
    ldr	r0, .L_data_17
    ldr	r2, .L_data_18
    add	r1, r0, r2
    ldr	r3, .L_data_19
    add	r2, r0, r3
    ldr	r4, .L_data_20
    add	r3, r0, r4
    bl	AskMultiple
    movs	r0, #126
    b	.L_loc_34
    .hword 0x0000
.L_data_13:
    .word PromptState
.L_data_14:
    .word PromptState_answer
.L_data_15:
    .word EffectContext
.L_data_16:
    .word EffectContext_handler_step
.L_data_17:
    .word str_select_effect_to_activate
.L_data_18:
    .word 0x00000B68
.L_data_19:
    .word 0x00000B94
.L_data_20:
    .word 0x00000E98
.L_loc_13:
    movs	r5, #249
    lsl	r5, r5, #3
    add	r1, r4, r5
    movs	r0, #3
    b	.L_loc_18
.L_loc_14:
    movs	r0, #249
    lsl	r0, r0, #3
    add	r1, r4, r0
    movs	r0, #4
    b	.L_loc_18
.L_loc_15:
    ldr	r0, .L_data_21
    ldr	r1, .L_data_22
    add	r0, r0, r1
    ldrh	r0, [r0, #0]
    cmp	r0, #0
    beq	.L_loc_16
    cmp	r0, #1
    beq	.L_loc_17
    ldr	r0, .L_data_23
    ldr	r2, .L_data_24
    add	r1, r0, r2
    ldr	r3, .L_data_25
    add	r2, r0, r3
    ldr	r4, .L_data_26
    add	r3, r0, r4
    bl	AskMultiple
    movs	r0, #127
    b	.L_loc_34
    .hword 0x0000
.L_data_21:
    .word PromptState
.L_data_22:
    .word PromptState_answer
.L_data_23:
    .word str_select_effect_to_activate
.L_data_24:
    .word 0x00000BC6
.L_data_25:
    .word 0x00000E1C
.L_data_26:
    .word 0x00000E98
.L_loc_16:
    movs	r5, #249
    lsl	r5, r5, #3
    add	r1, r4, r5
    movs	r0, #1
    b	.L_loc_18
.L_loc_17:
    movs	r0, #249
    lsl	r0, r0, #3
    add	r1, r4, r0
    movs	r0, #2
.L_loc_18:
    strb	r0, [r1, #0]
    movs	r0, #100
    b	.L_loc_34
.L_loc_19:
    ldr	r3, .L_data_27
    ldr	r1, .L_data_28
    ldr	r2, .L_data_29
    add	r1, r1, r2
    ldr	r5, .L_data_30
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
    ldr	r3, .L_data_31
    add	r1, r4, r3
    movs	r0, #100
    strb	r0, [r1, #0]
.L_loc_20:
    movs	r5, #249
    lsl	r5, r5, #3
    add	r0, r4, r5
    ldrb	r0, [r0, #0]
    cmp	r0, #2
    beq	.L_loc_26
    cmp	r0, #2
    bgt	.L_loc_21
    cmp	r0, #1
    beq	.L_loc_23
    b	.L_loc_33
.L_data_27:
    .word table_17D9524
.L_data_28:
    .word PromptState
.L_data_29:
    .word PromptState_answer
.L_data_30:
    .word EffectContext_unk_7C7
.L_data_31:
    .word EffectContext_handler_step
.L_loc_21:
    cmp	r0, #3
    beq	.L_loc_31
    cmp	r0, #4
    bne	.L_loc_22
    b	.L_loc_32
.L_loc_22:
    b	.L_loc_33
.L_loc_23:
    bl	CleanupCardActions
    movs	r4, #0
    movs	r5, #1
    ldr	r7, .L_data_32
.L_loc_24:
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
    beq	.L_loc_25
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
.L_loc_25:
    add	r4, #1
    cmp	r4, #4
    ble	.L_loc_24
    bl	ProcessCardActions
    b	.L_loc_33
.L_data_32:
    .word TargetSelect
.L_loc_26:
    bl	CleanupCardActions
    movs	r4, #0
    ldr	r1, .L_data_33
    mov	r8, r1
    ldr	r2, .L_data_34
    mov	r9, r2
.L_loc_27:
    movs	r5, #0
    ldrb	r2, [r6, #0]
    lsl	r0, r2, #31
    lsr	r0, r0, #31
    movs	r1, #1
    sub	r1, r1, r0
    movs	r0, #11
    mul	r0, r1
    add	r0, r4, r0
    ldr	r1, .L_data_35
    add	r1, r8
    add	r0, r0, r1
    ldrb	r3, [r0, #0]
    add	r7, r2, #0
    cmp	r3, #255
    beq	.L_loc_30
    cmp	r4, #4
    ble	.L_loc_28
    movs	r5, #1
.L_loc_28:
    movs	r0, #127
    and	r0, r3
    lsl	r1, r0, #2
    add	r1, r1, r0
    lsl	r1, r1, #4
    lsr	r2, r3, #7
    ldr	r0, .L_data_36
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
    bgt	.L_loc_29
    cmp	r0, #21
    blt	.L_loc_29
    movs	r5, #1
.L_loc_29:
    cmp	r5, #0
    beq	.L_loc_30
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
.L_loc_30:
    add	r4, #1
    cmp	r4, #10
    ble	.L_loc_27
    bl	ProcessCardActions
    b	.L_loc_33
    .hword 0x0000
.L_data_33:
    .word Duelist
.L_data_34:
    .word card_stats
.L_data_35:
    .word 0x00005610
.L_data_36:
    .word DUELIST_SIZE
.L_loc_31:
    ldrb	r6, [r6, #0]
    lsl	r1, r6, #31
    lsr	r1, r1, #31
    movs	r0, #1
    sub	r0, r0, r1
    movs	r1, #1
    movs	r2, #2
    bl	F_08026ADC
    movs	r0, #10
    b	.L_loc_34
.L_loc_32:
    ldrb	r6, [r6, #0]
    lsl	r0, r6, #31
    lsr	r0, r0, #31
    movs	r1, #2
    bl	DrawCards
.L_loc_33:
    movs	r0, #0
.L_loc_34:
    pop	{r3, r4}
    mov	r8, r3
    mov	r9, r4
    pop	{r4, r5, r6, r7}
    pop	{r1}
    bx	r1
