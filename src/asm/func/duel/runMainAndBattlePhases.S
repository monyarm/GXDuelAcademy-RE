.file "runMainAndBattlePhases.S"
.thumb
RunMainAndBattlePhases:
    push	{r4, r5, r6, lr}
    ldr	r1, .L_pool
    ldr	r2, .L_pool_2
    add	r0, r1, r2
    ldr	r0, [r0, #0]
    lsl	r0, r0, #9
    lsr	r0, r0, #24
    add	r4, r1, #0
    cmp	r0, #21
    bls	.L_skip
    b	.L_case_2
.L_skip:
    lsl	r0, r0, #2
    ldr	r1, .L_pool_3
    add	r0, r0, r1
    ldr	r0, [r0, #0]
    mov	pc, r0
.L_pool:
    .word Duelist
.L_pool_2:
    .word 0x00005634
.L_pool_3:
    .word .L_jumptable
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
    .word .L_case_3
    .word .L_case_4
    .word .L_case_5
.L_pool_4:
    .word .L_case_2
.ifdef REGION_JP
    .word .L_case_2
    .word .L_case_2
    .word .L_case_2
    .word .L_case_2
    .word .L_case_2
    .word .L_case_2
    .word .L_jp
    .word .L_jp_2
.else
    ldr	r7, .L_pool_13
    lsr	r6, r0, #32
    ldr	r7, .L_pool_14
    lsr	r6, r0, #32
    ldr	r7, .L_pool_15
    lsr	r6, r0, #32
    ldr	r7, .L_pool_16
    lsr	r6, r0, #32
    ldr	r7, .L_pool_17
    lsr	r6, r0, #32
    ldr	r7, .L_pool_18
    lsr	r6, r0, #32
    ldr	r6, .L_pool_19
    lsr	r6, r0, #32
    ldr	r6, .L_pool_57
    lsr	r6, r0, #32
.endif
.L_case:
    movs	r0, #23
    bl	QueueAction
.L_loop:
    ldr	r2, .L_pool_9
    ldr	r3, .L_pool_10
    add	r2, r2, r3
    ldr	r3, [r2, #0]
    lsl	r1, r3, #9
.L_pool_5:
.ifdef REGION_JP
    lsr	r1, r1, #24
    add	r1, #1
    movs	r0, #255
    and	r1, r0
    lsl	r1, r1, #15
    ldr	r0, .L_pool_11
    and	r0, r3
    b	.L_skip_2
.else
    .word 0x31010E09
.L_pool_6:
    .word 0x400120FF
.L_pool_7:
    .word 0x480303C9
.L_pool_8:
    .word 0xE1684018
.endif
.L_pool_9:
    .word Duelist
.L_pool_10:
    .word 0x00005634
.L_pool_11:
    .word 0xFF807FFF
.L_case_3:
.ifdef REGION_JP
    movs	r0, #0
    bl	CanEnterBattlePhase
    cmp	r0, #0
    beq	.L_jp_3
.else
    .word 0xF7FD2000
.L_pool_12:
    .word 0x2800F8AD
    .hword 0xD032   @ beq.n	0x8064d3c
.endif
    ldr	r4, .L_pool_20
    ldr	r5, .L_pool_21
    add	r0, r4, r5
    ldrb	r0, [r0, #0]
    lsl	r0, r0, #26
    cmp	r0, #0
.ifdef REGION_JP
    blt	.L_jp_3
    ldr	r2, .L_jp_4
    ldr	r1, .L_jp_5
    movs	r0, #130
    lsl	r0, r0, #2
    add	r1, r1, r0
    movs	r0, #7
    ldrb	r1, [r1, #0]
    and	r0, r1
    cmp	r0, #3
    bne	.L_jp_6
    add	r2, #24
.L_jp_6:
    ldr	r0, .L_jp_7
    ldr	r3, .L_jp_8
    add	r1, r0, r3
    ldr	r5, .L_jp_9
.else
    .hword 0xDB2B   @ blt.n	0x8064d3c
.L_pool_13:
    .word 0x490F4A0E
.L_pool_14:
    .word 0x00802082
.L_pool_15:
    .word 0x20071809
.L_pool_16:
    .word 0x40087809
.L_pool_17:
    .word 0xD1002803
.L_pool_18:
    .word 0x480B320A
    ldr	r3, .L_pool_22
    add	r1, r0, r3
    ldr	r5, .L_pool_23
.endif
    add	r3, r0, r5
    bl	AskMultiple
    ldr	r0, .L_pool_24
    add	r2, r4, r0
.L_pool_19:
.ifdef REGION_JP
    ldr	r0, [r2, #0]
    ldr	r1, .L_jp_10
.else
    .word 0x490A6810
.endif
    and	r0, r1
    movs	r1, #160
    lsl	r1, r1, #12
    b	.L_skip_2
.L_pool_20:
    .word Duelist
.L_pool_21:
    .word 0x00002AA6
.L_jp_4:
.ifdef REGION_JP
    .word str_end_turn
.L_jp_5:
    .word SysState
.L_jp_7:
    .word str_start_over + 0x12
.L_jp_8:
    .word 0x00000CFE
.L_jp_9:
    .word 0x00000D4A
.else
    .hword 0xB166   @ cbz	r6, 0x8064d3c
    lsr	r6, r0, #5
    lsl	r0, r0, #1
    lsl	r0, r0, #12
    add	r3, pc, #800
    lsr	r6, r0, #5
.L_pool_22:
    .word 0x00000D2E
.L_pool_23:
    .word 0x00000D76
.endif
.L_pool_24:
    .word 0x00005634
.L_jp_10:
.ifdef REGION_JP
    .word 0xFF807FFF
.L_jp_3:
    ldr	r1, .L_jp_11
.else
    ldrb	r7, [r7, #31]
    .hword 0xFF80, 0x4906   @ @	<UNDEFINED> instruction: 0xff804906
.endif
    movs	r2, #130
    lsl	r2, r2, #2
    add	r1, r1, r2
    movs	r0, #7
    ldrb	r1, [r1, #0]
    and	r0, r1
    cmp	r0, #3
    bne	.L_skip_4
    ldr	r0, .L_pool_25
    bl	AskYesOrNoQuestion
    b	.L_skip_5
    .hword 0x0000
.L_jp_11:
.ifdef REGION_JP
    .word SysState
.else
    lsl	r0, r0, #1
    lsl	r0, r0, #12
.endif
.L_pool_25:
    .word str_will_you_surrender
.L_skip_4:
    ldr	r0, .L_pool_26
    bl	AskYesOrNoQuestion
.L_skip_5:
    ldr	r2, .L_pool_27
    ldr	r3, .L_pool_28
    add	r2, r2, r3
    ldr	r3, [r2, #0]
    lsl	r1, r3, #9
    lsr	r1, r1, #24
    add	r1, #1
    movs	r0, #255
    and	r1, r0
    lsl	r1, r1, #15
    ldr	r0, .L_pool_29
    and	r0, r3
    b	.L_skip_2
.L_pool_26:
    .word str_will_you_end_your_turn
.L_pool_27:
    .word Duelist
.L_pool_28:
    .word 0x00005634
.L_pool_29:
    .word 0xFF807FFF
.L_case_4:
.ifdef REGION_JP
    ldr	r0, .L_jp_12
.else
    .hword 0x480C
.endif
    ldr	r5, .L_pool_30
    add	r0, r0, r5
    ldrh	r0, [r0, #0]
    cmp	r0, #0
    beq	.L_skip_6
    ldr	r1, .L_pool_31
    movs	r0, #130
    lsl	r0, r0, #2
    add	r1, r1, r0
    movs	r0, #7
    ldrb	r1, [r1, #0]
    and	r0, r1
    cmp	r0, #3
    bne	.L_skip_7
    bl	SurrenderDuel
    ldr	r2, .L_pool_32
    ldr	r1, .L_pool_33
    add	r2, r2, r1
    ldr	r0, [r2, #0]
    ldr	r1, .L_pool_34
    and	r0, r1
    movs	r1, #128
    lsl	r1, r1, #8
    b	.L_skip_2
.L_jp_12:
.ifdef REGION_JP
    .word PromptState
.else
    ldrb	r0, [r2, #3]
    lsl	r2, r0, #8
.endif
.L_pool_30:
    .word 0x00000816
.L_pool_31:
    .word SysState
.L_pool_32:
    .word Duelist
.L_pool_33:
    .word 0x00005634
.L_pool_34:
    .word 0xFF807FFF
.L_skip_7:
    movs	r0, #1
    movs	r1, #3
    movs	r2, #0
    bl	TriggerCardEffectEvent
    b	.L_loop
.L_skip_6:
    ldr	r5, .L_pool_35
    add	r2, r4, r5
    ldr	r0, [r2, #0]
    ldr	r1, .L_pool_36
    and	r0, r1
    movs	r1, #128
    lsl	r1, r1, #8
    b	.L_skip_2
.L_pool_35:
    .word 0x00005634
.L_pool_36:
    .word 0xFF807FFF
.L_case_5:
.ifdef REGION_JP
    ldr	r1, .L_jp_13
.else
    .hword 0x4905
.endif
    add	r0, r4, r1
    ldrb	r0, [r0, #0]
    lsl	r0, r0, #26
    cmp	r0, #0
    bge	.L_skip_8
    movs	r0, #47
    movs	r1, #0
    bl	QueueActionParam
    b	.L_skip_8
    .hword 0x0000
.L_jp_13:
.ifdef REGION_JP
    .word 0x00002AA6
.else
    cmp	r2, #166
    .hword 0x0000
.endif
.L_jp:
    ldr	r0, .L_pool_37
    ldr	r2, .L_pool_38
    add	r0, r0, r2
    ldrh	r0, [r0, #0]
    cmp	r0, #0
    beq	.L_skip_9
    cmp	r0, #1
    beq	.L_skip_10
    ldr	r3, .L_pool_39
    add	r2, r4, r3
    ldr	r0, [r2, #0]
    ldr	r1, .L_pool_40
    and	r0, r1
    movs	r1, #128
    lsl	r1, r1, #8
    b	.L_skip_2
.L_pool_37:
    .word PromptState
.L_pool_38:
    .word 0x00000816
.L_pool_39:
    .word 0x00005634
.L_pool_40:
    .word 0xFF807FFF
.L_skip_9:
.ifdef REGION_JP
    ldr	r5, .L_jp_14
.else
    ldr	r5, [pc, #56]
.endif
    add	r1, r4, r5
    movs	r0, #127
    ldrb	r2, [r1, #0]
    and	r0, r2
    strb	r0, [r1, #0]
    ldr	r3, .L_pool_41
    add	r1, r4, r3
    ldr	r0, [r1, #0]
    ldr	r2, .L_pool_42
    and	r0, r2
    str	r0, [r1, #0]
    sub	r5, #7
    add	r4, r4, r5
    ldr	r3, [r4, #0]
    lsl	r0, r3, #9
    lsr	r0, r0, #24
    add	r0, #1
    movs	r1, #255
    and	r0, r1
    lsl	r0, r0, #15
    and	r2, r3
    orr	r2, r0
    str	r2, [r4, #0]
    movs	r0, #1
    movs	r1, #3
    movs	r2, #0
    bl	TriggerCardEffectEvent
    b	.L_skip_11
.L_jp_14:
.ifdef REGION_JP
    .word 0x0000563B
.else
    ldrsb	r3, [r7, r0]
    .hword 0x0000   @ pad to 4-byte boundary before the pool
.endif
.L_pool_41:
    .word 0x00005630
.L_pool_42:
    .word 0xFF807FFF
.L_skip_10:
.ifdef REGION_JP
    ldr	r1, .L_jp_15
.else
    ldr	r1, [pc, #48]
.endif
    movs	r0, #130
    lsl	r0, r0, #2
    add	r1, r1, r0
    movs	r0, #7
    ldrb	r1, [r1, #0]
    and	r0, r1
    cmp	r0, #3
    bne	.L_skip_12
    bl	SurrenderDuel
.L_skip_12:
    movs	r0, #1
    movs	r1, #3
    movs	r2, #0
    bl	TriggerCardEffectEvent
    ldr	r2, .L_pool_44
.ifdef REGION_JP
    ldr	r1, .L_jp_16
    add	r2, r2, r1
    ldr	r0, [r2, #0]
.else
    .hword 0x4906   @ ldr	r1, [pc, #24]	@ (0x8064ed0)
.L_pool_43:
    .word 0x68101852
.endif
    ldr	r1, .L_pool_45
    and	r0, r1
    movs	r1, #192
    lsl	r1, r1, #11
    b	.L_skip_2
    .hword 0x0000
.L_jp_15:
.ifdef REGION_JP
    .word SysState
.else
    lsl	r0, r0, #1
    lsl	r0, r0, #12
.endif
.L_pool_44:
    .word Duelist
.L_jp_16:
.ifdef REGION_JP
    .word 0x00005634
.else
    ldrsb	r4, [r6, r0]
    .hword 0x0000   @ pad to 4-byte boundary before the pool
.endif
.L_pool_45:
    .word 0xFF807FFF
.L_jp_2:
.ifdef REGION_JP
    movs	r0, #0
.else
    .hword 0x2000
.endif
    bl	RunBattlePhaseSteps
    cmp	r0, #0
    beq	.L_skip_11
    ldr	r2, .L_pool_46
    ldr	r3, .L_pool_47
    add	r1, r2, r3
    movs	r0, #128
    ldrb	r1, [r1, #0]
    and	r0, r1
    cmp	r0, #0
    beq	.L_skip_13
.L_skip_8:
    movs	r0, #1
    b	.L_return
    .hword 0x0000   @ pad to 4-byte boundary before the pool
.L_pool_46:
    .word Duelist
.L_pool_47:
    .word 0x0000563B
.L_skip_13:
    ldr	r5, .L_pool_48
    add	r2, r2, r5
    ldr	r0, [r2, #0]
    ldr	r1, .L_pool_49
    and	r0, r1
    movs	r1, #128
    lsl	r1, r1, #8
    b	.L_skip_2
.L_pool_48:
    .word 0x00005634
.L_pool_49:
    .word 0xFF807FFF
.L_case_2:
    add	r6, r4, #0
    ldr	r0, .L_pool_50
    add	r5, r6, r0
    movs	r0, #1
    ldrb	r1, [r5, #0]
    and	r0, r1
    cmp	r0, #0
    beq	.L_skip_14
    bl	RunCardCommand
    b	.L_skip_11
    .hword 0x0000   @ pad to 4-byte boundary before the pool
.L_pool_50:
    .word 0x00005669
.L_skip_14:
    movs	r0, #3
    movs	r1, #0
    bl	RunFieldCommands
    lsl	r0, r0, #16
    lsr	r0, r0, #16
    cmp	r0, #1
    beq	.L_skip_15
    cmp	r0, #2
    bne	.L_skip_11
    movs	r0, #1
    ldrb	r2, [r5, #0]
    orr	r0, r2
    strb	r0, [r5, #0]
    ldr	r3, .L_pool_51
    add	r2, r6, r3
    ldr	r0, [r2, #0]
    ldr	r1, .L_pool_52
    and	r0, r1
    str	r0, [r2, #0]
    ldr	r5, .L_pool_53
    add	r1, r6, r5
    movs	r0, #31
    neg	r0, r0
    ldrb	r2, [r1, #0]
    and	r0, r2
    strb	r0, [r1, #0]
    ldr	r0, .L_pool_54
    ldrh	r3, [r1, #0]
    and	r0, r3
    strh	r0, [r1, #0]
    b	.L_skip_11
.L_pool_51:
    .word 0x00005668
.L_pool_52:
    .word 0xFFFE01FF
.L_pool_53:
    .word 0x0000566A
.L_pool_54:
    .word 0xFFFFFE1F
.L_skip_15:
    ldr	r5, .L_pool_55
    add	r2, r4, r5
    ldr	r0, [r2, #0]
    ldr	r1, .L_pool_56
    and	r0, r1
    movs	r1, #160
    lsl	r1, r1, #11
.L_skip_2:
    orr	r0, r1
    str	r0, [r2, #0]
.L_skip_11:
    movs	r0, #0
.L_return:
    pop	{r4, r5, r6}
    pop	{r1}
    bx	r1
    .hword 0x0000   @ pad to 4-byte boundary before the pool
.L_pool_55:
    .word 0x00005634
.L_pool_56:
    .word 0xFF807FFF
F_08064FA8:
.ifdef REGION_JP
    push	{r4, r5, r6, r7, lr}
.else
    .hword 0xB5F0
.endif
    mov	r7, sl
    mov	r6, r9
    mov	r5, r8
    push	{r5, r6, r7}
    mov	sl, r0
    add	r7, r1, #0
    ldr	r0, .L_pool_58
    mov	r8, r0
    movs	r4, #127
    add	r0, r7, #0
    and	r0, r4
    lsl	r3, r0, #2
    add	r3, r3, r0
    lsl	r3, r3, #4
    movs	r2, #128
    add	r0, r7, #0
    and	r0, r2
    asr	r0, r0, #7
    ldr	r1, .L_pool_59
    mul	r0, r1
    add	r3, r3, r0
    add	r3, r8
    ldr	r0, [r3, #48]
    lsl	r0, r0, #12
    lsr	r1, r0, #24
    and	r2, r1
    lsl	r2, r2, #16
    lsr	r2, r2, #23
    mov	ip, r2
    add	r0, r1, #0
    add	r6, r4, #0
    and	r6, r0
    ldrh	r0, [r3, #36]
    lsl	r2, r0, #17
    add	r0, r3, #0
    add	r0, #51
    ldrb	r0, [r0, #0]
    lsl	r1, r0, #27
    lsr	r5, r1, #31
    lsl	r0, r0, #26
    lsr	r0, r0, #31
    mov	r9, r0
    add	r3, #60
.L_pool_57:
.ifdef REGION_JP
    ldrb	r4, [r3, #0]
    ldr	r0, .L_jp_17
.else
    .word 0x4811781C
.endif
    lsr	r2, r2, #16
    add	r2, r2, r0
    ldrh	r1, [r2, #0]
    ldr	r0, .L_pool_60
    cmp	r1, r0
    bne	.L_skip_16
    b	.L_skip_17
.L_skip_16:
    cmp	r1, r0
    bgt	.L_skip_18
    sub	r0, #161
    cmp	r1, r0
    bne	.L_skip_19
    b	.L_skip_20
.L_skip_19:
    cmp	r1, r0
    bgt	.L_skip_21
    sub	r0, #158
    cmp	r1, r0
    bne	.L_skip_22
    b	.L_skip_23
.L_skip_22:
    cmp	r1, r0
    bgt	.L_skip_24
    sub	r0, #207
    cmp	r1, r0
    bne	.L_skip_25
    b	.L_skip_26
.L_skip_25:
    add	r0, #156
    cmp	r1, r0
    bne	.L_skip_27
    b	.L_skip_26
.L_skip_27:
    b	.L_skip_28
.L_pool_58:
    .word Duelist
.L_pool_59:
    .word 0x00002B08
.L_jp_17:
.ifdef REGION_JP
    .word card_number_to_id
.else
    strh	r4, [r4, #48]
    lsr	r2, r7, #1
.endif
.L_pool_60:
    .word 0x00001494
.L_skip_24:
    ldr	r0, .L_pool_61
    cmp	r1, r0
    bne	.L_skip_29
    b	.L_skip_26
.L_skip_29:
    add	r0, #128
    cmp	r1, r0
    beq	.L_skip_20
    b	.L_skip_28
.L_pool_61:
    .word 0x00001370
.L_skip_21:
    ldr	r0, .L_pool_62
    cmp	r1, r0
    bne	.L_skip_30
    b	.L_skip_31
.L_skip_30:
    cmp	r1, r0
    bgt	.L_skip_32
    sub	r0, #75
    cmp	r1, r0
    bne	.L_skip_33
    b	.L_skip_34
.L_skip_33:
    add	r0, #74
    cmp	r1, r0
    bne	.L_skip_35
    b	.L_skip_36
.L_skip_35:
    b	.L_skip_28
    .hword 0x0000   @ pad to 4-byte boundary before the pool
.L_pool_62:
    .word 0x00001451
.L_skip_32:
    ldr	r0, .L_pool_63
    cmp	r1, r0
    bne	.L_skip_37
    b	.L_skip_38
.L_skip_37:
    cmp	r1, r0
    bgt	.L_skip_39
    sub	r0, #49
    b	.L_skip_40
.L_pool_63:
    .word 0x00001485
.L_skip_39:
    ldr	r0, .L_pool_64
    b	.L_skip_41
.L_pool_64:
    .word 0x00001491
.L_skip_18:
    ldr	r0, .L_pool_65
    cmp	r1, r0
    bne	.L_skip_42
    b	.L_skip_17
.L_skip_42:
    cmp	r1, r0
    bgt	.L_skip_43
    sub	r0, #169
    cmp	r1, r0
    bne	.L_skip_44
    b	.L_skip_17
.L_skip_44:
    cmp	r1, r0
    bgt	.L_skip_45
    sub	r0, #147
    cmp	r1, r0
    bne	.L_skip_46
    b	.L_skip_17
.L_skip_46:
    add	r0, #142
    b	.L_skip_41
.L_pool_65:
    .word 0x000015EE
.L_skip_45:
    ldr	r0, .L_pool_66
    cmp	r1, r0
    bne	.L_skip_47
    b	.L_skip_48
.L_skip_47:
    cmp	r1, r0
    bgt	.L_skip_49
    sub	r0, #43
    b	.L_skip_40
.L_pool_66:
    .word 0x00001578
.L_skip_49:
    movs	r0, #173
    lsl	r0, r0, #5
    b	.L_skip_41
.L_skip_43:
    ldr	r0, .L_pool_67
    cmp	r1, r0
    bne	.L_skip_50
    b	.L_skip_48
.L_skip_50:
    cmp	r1, r0
    bgt	.L_skip_51
    sub	r0, #199
    cmp	r1, r0
    bne	.L_skip_52
    b	.L_skip_48
.L_skip_52:
    add	r0, #14
    b	.L_skip_40
    .hword 0x0000   @ pad to 4-byte boundary before the pool
.L_pool_67:
    .word 0x000016FE
.L_skip_51:
    ldr	r0, .L_pool_68
    cmp	r1, r0
    bne	.L_skip_53
    b	.L_skip_48
.L_skip_53:
    cmp	r1, r0
    bgt	.L_skip_54
    sub	r0, #31
.L_skip_41:
    cmp	r1, r0
    bne	.L_skip_55
    b	.L_skip_17
.L_skip_55:
    b	.L_skip_28
    .hword 0x0000   @ pad to 4-byte boundary before the pool
.L_pool_68:
    .word 0x00001757
.L_skip_54:
    ldr	r0, .L_pool_69
.L_skip_40:
    cmp	r1, r0
    bne	.L_skip_56
    b	.L_skip_48
.L_skip_56:
    b	.L_skip_28
    .hword 0x0000   @ pad to 4-byte boundary before the pool
.L_pool_69:
    .word 0x0000191D
.L_skip_20:
    movs	r0, #127
    and	r0, r7
    lsl	r1, r0, #2
    add	r1, r1, r0
    lsl	r1, r1, #4
    movs	r3, #128
    add	r0, r7, #0
    and	r0, r3
    asr	r0, r0, #7
    ldr	r2, .L_pool_70
    mul	r0, r2
    add	r1, r1, r0
    add	r1, r8
    ldr	r0, [r1, #48]
    lsl	r0, r0, #12
    lsr	r0, r0, #24
    and	r3, r0
    lsl	r3, r3, #16
    ldr	r0, .L_pool_71
    add	r0, r8
    ldrb	r0, [r0, #0]
    lsl	r0, r0, #30
    lsr	r3, r3, #23
    lsr	r0, r0, #31
    cmp	r3, r0
    beq	.L_skip_34
    b	.L_skip_28
.L_skip_34:
    cmp	r6, #5
    beq	.L_skip_57
    b	.L_skip_28
.L_skip_57:
    cmp	r5, #0
    bne	.L_skip_58
    b	.L_skip_28
.L_skip_58:
    add	r0, r7, #0
    movs	r1, #31
    bl	TestCardFlagAt
    lsl	r0, r0, #16
.L_loop_2:
    cmp	r0, #0
    bne	.L_skip_59
    b	.L_skip_60
.L_skip_59:
    b	.L_skip_28
.L_pool_70:
    .word 0x00002B08
.L_pool_71:
    .word 0x0000562E
.L_skip_26:
    movs	r3, #127
    add	r0, r4, #0
    and	r0, r3
    lsl	r1, r0, #2
    add	r1, r1, r0
    lsl	r1, r1, #4
    movs	r0, #128
    and	r4, r0
    lsl	r0, r4, #16
    lsr	r0, r0, #23
    ldr	r2, .L_pool_72
    mul	r0, r2
    add	r1, r1, r0
    add	r1, r8
    ldr	r0, [r1, #48]
    lsl	r0, r0, #12
    lsr	r0, r0, #24
    and	r3, r0
    cmp	r3, #0
    beq	.L_skip_61
    b	.L_skip_28
.L_skip_61:
    cmp	r6, #5
    beq	.L_skip_62
    b	.L_skip_28
.L_skip_62:
    ldr	r0, .L_pool_73
    add	r0, r8
    ldrb	r0, [r0, #0]
    lsl	r1, r0, #30
    lsr	r1, r1, #31
    movs	r0, #1
    sub	r0, r0, r1
    cmp	ip, r0
    bne	.L_skip_28
    b	.L_skip_57
.L_pool_72:
    .word 0x00002B08
.L_pool_73:
    .word 0x0000562E
.L_skip_23:
    cmp	r6, #5
    bne	.L_skip_28
    ldr	r0, .L_pool_74
    add	r0, r8
    ldrb	r0, [r0, #0]
    lsl	r1, r0, #30
    lsr	r1, r1, #31
    movs	r0, #1
    sub	r0, r0, r1
    cmp	ip, r0
    bne	.L_skip_28
    b	.L_skip_57
.L_pool_74:
    .word 0x0000562E
.L_skip_38:
    cmp	r6, #0
    bne	.L_skip_28
    ldr	r0, .L_pool_75
    add	r0, r8
    ldrb	r0, [r0, #0]
    lsl	r1, r0, #30
    lsr	r1, r1, #31
    movs	r0, #1
    sub	r0, r0, r1
    cmp	ip, r0
    bne	.L_skip_28
    cmp	r5, #0
    beq	.L_skip_28
    mov	r0, sl
    add	r1, r7, #0
    movs	r2, #2
    bl	CanActivateOnEvent
    lsl	r0, r0, #16
    lsr	r0, r0, #16
    b	.L_return_2
    .hword 0x0000   @ pad to 4-byte boundary before the pool
.L_pool_75:
    .word 0x0000562E
.L_skip_36:
    ldr	r0, .L_pool_76
    add	r0, r8
    ldrb	r0, [r0, #0]
    lsl	r0, r0, #30
    lsr	r0, r0, #31
    cmp	ip, r0
    bne	.L_skip_28
    cmp	r6, #0
    bne	.L_skip_28
    cmp	r5, #0
    beq	.L_skip_28
    mov	r0, r9
    b	.L_loop_2
    .hword 0x0000   @ pad to 4-byte boundary before the pool
.L_pool_76:
    .word 0x0000562E
.L_skip_31:
    ldr	r0, .L_pool_77
    add	r0, r8
    ldrb	r0, [r0, #0]
    lsl	r0, r0, #30
    lsr	r0, r0, #31
    cmp	ip, r0
    bne	.L_skip_28
    cmp	r6, #0
    bne	.L_skip_28
    cmp	r5, #0
    beq	.L_skip_28
    mov	r0, r9
    cmp	r0, #0
    bne	.L_skip_60
    b	.L_skip_28
    .hword 0x0000   @ pad to 4-byte boundary before the pool
.L_pool_77:
    .word 0x0000562E
.L_skip_48:
    ldr	r0, .L_pool_78
    add	r0, r8
    ldrb	r0, [r0, #0]
    lsl	r0, r0, #30
    lsr	r0, r0, #31
    cmp	ip, r0
    bne	.L_skip_28
    cmp	r6, #0
    bne	.L_skip_28
    cmp	r5, #0
    bne	.L_skip_60
    b	.L_skip_28
.L_pool_78:
    .word 0x0000562E
.L_skip_17:
    cmp	r6, #5
    bne	.L_skip_28
    ldr	r0, .L_pool_79
    add	r0, r8
    ldrb	r0, [r0, #0]
    lsl	r0, r0, #30
    lsr	r0, r0, #31
    cmp	ip, r0
    bne	.L_skip_28
    cmp	r5, #0
    beq	.L_skip_28
    add	r0, r7, #0
    movs	r1, #31
    bl	TestCardFlagAt
    lsl	r0, r0, #16
    cmp	r0, #0
    bne	.L_skip_28
.L_skip_60:
    movs	r0, #1
    b	.L_return_2
.L_pool_79:
    .word 0x0000562E
.L_skip_28:
    movs	r0, #0
.L_return_2:
    pop	{r3, r4, r5}
    mov	r8, r3
    mov	r9, r4
    mov	sl, r5
    pop	{r4, r5, r6, r7}
    pop	{r1}
    bx	r1
