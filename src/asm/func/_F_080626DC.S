.file "_F_080626DC.S"
.thumb
F_080626DC:
    push	{r4, r5, r6, r7, lr}
    mov	r7, sl
    mov	r6, r9
    mov	r5, r8
    push	{r5, r6, r7}
    add	r7, r0, #0
    movs	r1, #1
    sub	r0, r1, r7
    bl	CountMonsters
    cmp	r0, #0
    bne	.L_skip
    ldr	r0, .L_pool
    movs	r1, #1
    ldrb	r2, [r0, #0]
    orr	r1, r2
    strb	r1, [r0, #0]
    movs	r3, #255
    lsl	r3, r3, #5
    add	r1, r3, #0
    ldrh	r4, [r0, #2]
    orr	r1, r4
    strh	r1, [r0, #2]
.L_skip:
    ldr	r5, .L_pool_2
    ldr	r4, .L_pool_3
    ldr	r3, .L_pool
    ldr	r2, [r3, #0]
    lsl	r2, r2, #11
    lsr	r1, r2, #24
    movs	r0, #127
    mov	sl, r0
    and	r0, r1
    lsl	r1, r0, #2
    add	r1, r1, r0
    lsl	r1, r1, #4
    lsr	r2, r2, #24
    movs	r0, #128
    mov	r9, r0
    and	r0, r2
    lsl	r0, r0, #16
    lsr	r0, r0, #23
    ldr	r2, .L_pool_4
    mov	r8, r2
    mov	r2, r8
    mul	r2, r0
    add	r0, r2, #0
    add	r1, r1, r0
    add	r1, r1, r4
    ldrh	r1, [r1, #36]
    lsl	r0, r1, #17
    lsr	r0, r0, #16
    add	r0, r0, r5
    ldr	r1, .L_pool_5
    add	r6, r3, #0
    ldrh	r0, [r0, #0]
    cmp	r0, r1
    bne	.L_skip_2
    movs	r0, #1
    ldrb	r3, [r6, #0]
    orr	r0, r3
    strb	r0, [r6, #0]
    movs	r1, #255
    lsl	r1, r1, #5
    add	r0, r1, #0
    ldrh	r2, [r6, #2]
    orr	r0, r2
    strh	r0, [r6, #2]
.L_skip_2:
    movs	r0, #1
    ldrb	r3, [r6, #0]
    and	r0, r3
    cmp	r0, #0
    beq	.L_skip_3
    cmp	r7, #0
    beq	.L_skip_4
    movs	r3, #0
    ldr	r0, .L_pool_6
    ldr	r1, .L_pool_7
    add	r0, r0, r1
    ldr	r1, [r6, #0]
    lsl	r5, r1, #11
    lsr	r1, r5, #24
    ldrb	r0, [r0, #0]
    cmp	r0, r1
    bne	.L_skip_5
    movs	r3, #1
.L_skip_5:
    lsr	r1, r5, #24
    mov	r0, sl
    and	r0, r1
    lsl	r1, r0, #2
    add	r1, r1, r0
    lsl	r1, r1, #4
    lsr	r2, r5, #24
    mov	r0, r9
    and	r0, r2
    lsl	r0, r0, #16
    lsr	r0, r0, #23
    mov	r2, r8
    mul	r2, r0
    add	r0, r2, #0
    add	r1, r1, r0
    movs	r0, #40
    add	r0, r0, r4
    mov	ip, r0
    add	r1, ip
    ldr	r1, [r1, #0]
    movs	r0, #250
    lsl	r0, r0, #3
    cmp	r1, r0
    bls	.L_skip_6
    movs	r3, #1
.L_skip_6:
    lsr	r1, r5, #24
    mov	r0, sl
    and	r0, r1
    lsl	r1, r0, #2
    add	r1, r1, r0
    lsl	r1, r1, #4
    lsr	r2, r5, #24
    mov	r0, r9
    and	r0, r2
    lsl	r0, r0, #16
    lsr	r0, r0, #23
    mov	r2, r8
    mul	r2, r0
    add	r0, r2, #0
    add	r1, r1, r0
    add	r1, ip
    ldr	r2, [r4, #0]
    ldr	r0, [r1, #0]
    cmp	r2, r0
    bcs	.L_skip_7
    movs	r0, #8
    bl	F_080086EC
    movs	r3, #1
.L_skip_7:
    cmp	r3, #0
    beq	.L_skip_4
    ldr	r0, .L_pool_8
    movs	r3, #130
    lsl	r3, r3, #2
    add	r0, r0, r3
    ldrh	r0, [r0, #0]
    lsl	r4, r0, #22
    lsr	r4, r4, #26
    ldr	r0, [r6, #0]
    lsl	r0, r0, #11
    lsr	r0, r0, #24
    bl	GetCardName
    add	r2, r0, #0
    add	r0, r4, #0
    movs	r1, #8
    movs	r3, #0
    bl	ShowEffectActivationDialogue
.L_skip_4:
    movs	r2, #97
    cmp	r7, #0
    beq	.L_skip_8
    ldr	r2, .L_pool_9
.L_skip_8:
    ldr	r0, .L_pool
    ldr	r1, [r0, #0]
    lsl	r1, r1, #11
    lsr	r1, r1, #24
    add	r0, r2, #0
.L_loop_3:
    movs	r2, #1
    bl	QueueActionParams
    b	.L_case_6
    .hword 0x0000   @ pad to 4-byte boundary before the pool
.L_pool:
    .word BattleState
.L_pool_2:
    .word card_number_to_id
.L_pool_3:
    .word Duelist
.L_pool_4:
    .word 0x00002B08
.L_pool_5:
    .word 0x000014FE
.L_pool_6:
    .word DuelState
.L_pool_7:
    .word 0x00000646
.L_pool_8:
    .word SysState
.L_pool_9:
    .word 0x00008061
.L_skip_3:
    ldr	r1, .L_pool_10
    add	r0, r4, r1
    ldrh	r0, [r0, #0]
    lsl	r0, r0, #17
    lsr	r0, r0, #24
    cmp	r0, #21
    bls	.L_skip_9
    b	.L_case_6
.L_skip_9:
    lsl	r0, r0, #2
    ldr	r1, .L_pool_11
    add	r0, r0, r1
    ldr	r0, [r0, #0]
    mov	pc, r0
    .hword 0x0000   @ pad to 4-byte boundary before the pool
.L_pool_10:
    .word 0x00005632
.L_pool_11:
    .word .L_jumptable
.L_jumptable:
    .word .L_case
    .word .L_case_2
    .word .L_case_3
    .word .L_case_4
    .word .L_case_5
    .word .L_case_6
    .word .L_case_6
    .word .L_case_6
    .word .L_case_6
    .word .L_case_6
    .word .L_case_7
    .word .L_case_8
    .word .L_case_6
    .word .L_case_6
    .word .L_case_6
    .word .L_case_6
    .word .L_case_6
    .word .L_case_6
    .word .L_case_6
    .word .L_case_6
    .word .L_case_9
    .word .L_case_10
.L_case:
    ldr	r1, [r6, #0]
    lsl	r1, r1, #11
    lsr	r1, r1, #24
    add	r0, r7, #0
    bl	F_0801F980
    cmp	r0, #0
    beq	.L_skip_10
    ldr	r0, .L_pool_12
    ldr	r2, .L_pool_13
    add	r0, r0, r2
    ldr	r1, .L_pool_14
    ldrh	r3, [r0, #0]
    and	r1, r3
    movs	r4, #160
    lsl	r4, r4, #3
    add	r2, r4, #0
    b	.L_skip_11
.L_pool_12:
    .word Duelist
.L_pool_13:
    .word 0x00005632
.L_pool_14:
    .word 0xFFFF807F
.L_loop:
    add	r0, r5, #0
    add	r1, r3, #0
    bl	QueueHighlightCard
    b	.L_skip_12
.L_skip_10:
    movs	r0, #1
    sub	r5, r0, r7
    ldr	r6, .L_pool_15
    add	r0, r5, #0
    add	r1, r6, #0
    bl	CountMonstersLinkedTo
    cmp	r0, #0
    bgt	.L_skip_13
    b	.L_skip_14
.L_skip_13:
    movs	r4, #0
    ldr	r0, .L_pool_16
    mov	r9, r0
    ldr	r1, .L_pool_17
    mov	r8, r1
.L_loop_2:
    add	r0, r5, #0
    movs	r1, #5
    add	r2, r4, #0
    bl	GetCardLocationAtSlot
    add	r3, r0, #0
    cmp	r3, #255
    beq	.L_skip_15
    movs	r0, #127
    and	r0, r3
    lsl	r1, r0, #2
    add	r1, r1, r0
    lsl	r1, r1, #4
    movs	r0, #128
    and	r0, r3
    asr	r0, r0, #7
    ldr	r2, .L_pool_18
    mul	r0, r2
    add	r1, r1, r0
    add	r1, r8
    ldrh	r1, [r1, #36]
    lsl	r0, r1, #17
    lsr	r0, r0, #16
    add	r0, r9
    ldrh	r0, [r0, #0]
    cmp	r0, r6
    beq	.L_loop
.L_skip_15:
    add	r4, #1
    cmp	r4, #4
    ble	.L_loop_2
.L_skip_12:
    movs	r0, #1
    sub	r4, r0, r7
    ldr	r5, .L_pool_15
    add	r0, r4, #0
    add	r1, r5, #0
    bl	CountMonstersLinkedTo
    cmp	r0, #1
    bne	.L_skip_16
    add	r0, r4, #0
    add	r1, r5, #0
    bl	FindMonsterLinkedTo
    ldr	r2, .L_pool_19
    movs	r1, #255
    and	r0, r1
    lsl	r0, r0, #5
    ldr	r1, .L_pool_20
    ldrh	r3, [r2, #2]
    and	r1, r3
    orr	r1, r0
    strh	r1, [r2, #2]
    ldr	r2, .L_pool_17
    ldr	r4, .L_pool_21
    add	r2, r2, r4
    b	.L_skip_17
.L_pool_15:
    .word 0x00001318
.L_pool_16:
    .word card_number_to_id
.L_pool_17:
    .word Duelist
.L_pool_18:
    .word 0x00002B08
.L_pool_19:
    .word BattleState
.L_pool_20:
    .word 0xFFFFE01F
.L_pool_21:
    .word 0x00005632
.L_skip_16:
    cmp	r7, #0
    beq	.L_skip_18
    add	r0, r4, #0
    add	r1, r5, #0
    bl	FindMonsterLinkedTo
    ldr	r2, .L_pool_22
    movs	r1, #255
    and	r0, r1
    lsl	r0, r0, #5
    ldr	r1, .L_pool_23
    ldrh	r4, [r2, #2]
    and	r1, r4
    orr	r1, r0
    strh	r1, [r2, #2]
    ldr	r2, .L_pool_24
    ldr	r0, .L_pool_25
    add	r2, r2, r0
.L_skip_17:
    ldr	r0, .L_pool_26
    ldrh	r1, [r2, #0]
    and	r0, r1
    movs	r3, #128
    lsl	r3, r3, #2
    add	r1, r3, #0
    orr	r0, r1
    strh	r0, [r2, #0]
    b	.L_skip_19
    .hword 0x0000   @ pad to 4-byte boundary before the pool
.L_pool_22:
    .word BattleState
.L_pool_23:
    .word 0xFFFFE01F
.L_pool_24:
    .word Duelist
.L_pool_25:
    .word 0x00005632
.L_pool_26:
    .word 0xFFFF807F
.L_skip_18:
.ifdef REGION_JP
    ldr	r0, .L_jp
.else
    ldr	r0, [pc, #16]
.endif
    ldr	r4, .L_pool_27
    add	r0, r0, r4
    ldr	r1, .L_pool_28
    ldrh	r2, [r0, #0]
    and	r1, r2
    movs	r3, #160
    lsl	r3, r3, #4
    b	.L_skip_21
    .hword 0x0000
.L_jp:
.ifdef REGION_JP
    .word Duelist
.else
    movs	r2, #80
    lsl	r2, r0, #8
.endif
.L_pool_27:
    .word 0x00005632
.L_pool_28:
    .word 0xFFFF807F
.L_skip_14:
.ifdef REGION_JP
    ldr	r2, .L_pool_29
.else
    ldr	r2, [pc, #80]
.endif
    ldr	r4, .L_pool_30
    add	r2, r2, r4
    ldrh	r3, [r2, #0]
    lsl	r1, r3, #17
    lsr	r1, r1, #24
    add	r1, #1
    movs	r0, #255
    and	r1, r0
.L_skip_20:
    lsl	r1, r1, #7
    ldr	r0, .L_pool_31
    and	r0, r3
    orr	r0, r1
    strh	r0, [r2, #0]
.L_case_2:
    cmp	r7, #0
    beq	.L_skip_22
    ldr	r3, .L_pool_32
    ldrh	r2, [r3, #2]
    movs	r1, #255
    lsl	r1, r1, #5
    add	r0, r1, #0
    and	r0, r2
    cmp	r0, r1
    beq	.L_skip_23
    ldr	r0, [r3, #0]
    lsl	r0, r0, #11
    lsr	r0, r0, #24
    lsl	r1, r2, #19
    lsr	r1, r1, #24
    bl	CanAttackMonster
    cmp	r0, #0
    beq	.L_skip_23
    ldr	r0, .L_pool_29
    ldr	r1, .L_pool_30
    add	r0, r0, r1
    ldr	r1, .L_pool_31
    ldrh	r2, [r0, #0]
    and	r1, r2
    movs	r3, #192
    lsl	r3, r3, #1
    b	.L_skip_21
.L_pool_29:
    .word Duelist
.L_pool_30:
    .word 0x00005632
.L_pool_31:
    .word 0xFFFF807F
.L_pool_32:
    .word BattleState
.L_skip_23:
    movs	r2, #98
    cmp	r7, #0
    beq	.L_skip_24
    ldr	r2, .L_pool_33
.L_skip_24:
    ldr	r0, .L_pool_34
    ldr	r1, [r0, #0]
    lsl	r1, r1, #11
    lsr	r1, r1, #24
    add	r0, r2, #0
    bl	QueueActionParam
    ldr	r2, .L_pool_35
    ldr	r4, .L_pool_36
    add	r3, r2, r4
    ldr	r0, [r3, #0]
    ldr	r1, .L_pool_37
    and	r0, r1
    movs	r1, #128
    lsl	r1, r1, #8
    orr	r0, r1
    str	r0, [r3, #0]
    ldr	r0, .L_pool_38
    add	r2, r2, r0
    ldr	r0, .L_pool_39
    ldrh	r1, [r2, #0]
    and	r0, r1
    b	.L_skip_25
    .hword 0x0000   @ pad to 4-byte boundary before the pool
.L_pool_33:
    .word 0x00008062
.L_pool_34:
    .word BattleState
.L_pool_35:
    .word Duelist
.L_pool_36:
    .word 0x00005630
.L_pool_37:
    .word 0xFF807FFF
.L_pool_38:
    .word 0x00005632
.L_pool_39:
    .word 0xFFFF807F
.L_skip_22:
.ifdef REGION_JP
    ldr	r0, .L_jp_2
.else
    ldr	r0, [pc, #28]
.endif
    bl	AskQuestion
    ldr	r2, .L_pool_40
    ldr	r3, .L_pool_41
    add	r2, r2, r3
    ldrh	r3, [r2, #0]
    lsl	r1, r3, #17
    lsr	r1, r1, #24
    add	r1, #1
    movs	r0, #255
    and	r1, r0
    lsl	r1, r1, #7
    ldr	r0, .L_pool_42
    and	r0, r3
    b	.L_skip_26
.L_jp_2:
.ifdef REGION_JP
    .word str_its_the_damage_step + 0x18
.else
    add	r1, pc, #512
    lsr	r6, r0, #5
.endif
.L_pool_40:
    .word Duelist
.L_pool_41:
    .word 0x00005632
.L_pool_42:
    .word 0xFFFF807F
.L_case_3:
.ifdef REGION_JP
    movs	r0, #240
.else
    .hword 0x20F0
.endif
    lsl	r0, r0, #16
    bl	PickFieldLocation
    cmp	r0, #0
    beq	.L_skip_27
    ldr	r4, .L_pool_43
    mov	r8, r4
    ldr	r0, .L_pool_44
    add	r0, r8
    ldrb	r5, [r0, #0]
    ldr	r6, .L_pool_45
    ldr	r0, [r6, #0]
    lsl	r0, r0, #11
    lsr	r0, r0, #24
    add	r1, r5, #0
    bl	CanAttackMonster
    cmp	r0, #0
    beq	.L_skip_28
    movs	r0, #1
    bl	PlaySfx
    movs	r4, #255
    lsl	r1, r5, #5
    ldr	r0, .L_pool_46
    ldrh	r2, [r6, #2]
    and	r0, r2
    orr	r0, r1
    strh	r0, [r6, #2]
    ldr	r3, .L_pool_47
    add	r3, r8
    ldrh	r2, [r3, #0]
    lsl	r0, r2, #17
    lsr	r0, r0, #24
    add	r0, #1
    and	r0, r4
    lsl	r0, r0, #7
    ldr	r1, .L_pool_48
    and	r1, r2
    orr	r1, r0
    strh	r1, [r3, #0]
.L_skip_19:
    movs	r0, #0
    b	.L_return
.L_pool_43:
    .word Duelist
.L_pool_44:
    .word 0x00005668
.L_pool_45:
    .word BattleState
.L_pool_46:
    .word 0xFFFFE01F
.L_pool_47:
    .word 0x00005632
.L_pool_48:
    .word 0xFFFF807F
.L_skip_28:
    movs	r0, #3
    bl	PlaySfx
.L_skip_27:
    ldr	r1, .L_pool_49
    movs	r3, #164
    lsl	r3, r3, #1
    add	r1, r1, r3
    movs	r0, #2
    ldrh	r1, [r1, #0]
    and	r0, r1
    cmp	r0, #0
    beq	.L_skip_19
    ldr	r1, .L_pool_50
    movs	r0, #4
    ldrb	r4, [r1, #0]
    and	r0, r4
    cmp	r0, #0
    beq	.L_skip_30
    movs	r0, #2
    bl	PlaySfx
    ldr	r2, .L_pool_51
    ldr	r0, .L_pool_52
    add	r3, r2, r0
    ldr	r0, .L_pool_53
    ldrh	r1, [r3, #0]
    and	r0, r1
.L_skip_29:
    movs	r4, #192
    lsl	r4, r4, #1
    add	r1, r4, #0
    orr	r0, r1
    strh	r0, [r3, #0]
    ldr	r0, .L_pool_54
    add	r2, r2, r0
    ldr	r0, [r2, #0]
    ldr	r1, .L_pool_55
    and	r0, r1
    movs	r1, #192
    lsl	r1, r1, #10
    b	.L_skip_31
.L_pool_49:
    .word SysState
.L_pool_50:
    .word BattleState
.L_pool_51:
    .word Duelist
.L_pool_52:
    .word 0x00005632
.L_pool_53:
    .word 0xFFFF807F
.L_pool_54:
    .word 0x00005630
.L_pool_55:
    .word 0xFF807FFF
.L_skip_30:
    movs	r0, #3
    cmp	r7, #0
    beq	.L_skip_32
    ldr	r0, .L_pool_56
.L_skip_32:
    ldr	r1, [r1, #0]
    lsl	r1, r1, #11
    lsr	r1, r1, #24
    bl	QueueActionParam
    movs	r0, #2
    bl	PlaySfx
    ldr	r2, .L_pool_57
    ldr	r3, .L_pool_58
    add	r1, r2, r3
    ldr	r0, .L_pool_59
    ldrh	r4, [r1, #0]
    and	r0, r4
    strh	r0, [r1, #0]
    ldr	r0, .L_pool_60
    add	r2, r2, r0
    ldr	r0, [r2, #0]
    ldr	r1, .L_pool_61
    and	r0, r1
    movs	r1, #128
    lsl	r1, r1, #8
.L_skip_31:
    orr	r0, r1
    str	r0, [r2, #0]
    b	.L_skip_19
    .hword 0x0000   @ pad to 4-byte boundary before the pool
.L_pool_56:
    .word 0x00008003
.L_pool_57:
    .word Duelist
.L_pool_58:
    .word 0x00005632
.L_pool_59:
    .word 0xFFFF807F
.L_pool_60:
    .word 0x00005630
.L_pool_61:
    .word 0xFF807FFF
.L_case_4:
.ifdef REGION_JP
    movs	r0, #1
.else
    .hword 0x2001
.endif
    ldrb	r1, [r6, #0]
    and	r0, r1
    cmp	r0, #0
    bne	.L_skip_33
    movs	r0, #1
    cmp	r7, #0
    beq	.L_skip_34
    ldr	r0, .L_pool_62
.L_skip_34:
    ldrh	r2, [r6, #2]
    lsl	r1, r2, #19
    lsr	r1, r1, #24
    movs	r2, #1
    bl	QueueActionParams
    cmp	r7, #0
    beq	.L_skip_33
    ldr	r3, .L_pool_63
    ldrh	r4, [r6, #2]
    lsl	r2, r4, #19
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
    ldr	r2, .L_pool_64
    mul	r0, r2
    add	r1, r1, r0
    add	r1, r1, r3
    add	r1, #51
    ldrb	r1, [r1, #0]
    lsl	r0, r1, #27
    cmp	r0, #0
    bge	.L_skip_33
    ldr	r0, .L_pool_65
    movs	r1, #130
    lsl	r1, r1, #2
    add	r0, r0, r1
    ldrh	r0, [r0, #0]
    lsl	r4, r0, #22
    lsr	r4, r4, #26
    ldr	r0, [r6, #0]
    lsl	r0, r0, #11
    lsr	r0, r0, #24
    bl	GetCardName
    add	r5, r0, #0
    ldrh	r6, [r6, #2]
    lsl	r0, r6, #19
    lsr	r0, r0, #24
    bl	GetCardName
    add	r3, r0, #0
    add	r0, r4, #0
    movs	r1, #10
    add	r2, r5, #0
    bl	ShowEffectActivationDialogue
.L_skip_33:
    ldr	r2, .L_pool_63
    ldr	r3, .L_pool_66
    add	r2, r2, r3
    ldrh	r3, [r2, #0]
    lsl	r1, r3, #17
    lsr	r1, r1, #24
    add	r1, #1
    movs	r0, #255
    and	r1, r0
    lsl	r1, r1, #7
    ldr	r0, .L_pool_67
    and	r0, r3
    b	.L_skip_26
    .hword 0x0000   @ pad to 4-byte boundary before the pool
.L_pool_62:
    .word 0x00008001
.L_pool_63:
    .word Duelist
.L_pool_64:
    .word 0x00002B08
.L_pool_65:
    .word SysState
.L_pool_66:
    .word 0x00005632
.L_pool_67:
    .word 0xFFFF807F
.L_case_5:
.ifdef REGION_JP
    movs	r0, #96
.else
    .hword 0x2060
.endif
    cmp	r7, #0
    beq	.L_skip_35
    ldr	r0, .L_pool_68
.L_skip_35:
    ldr	r1, [r6, #0]
    lsl	r1, r1, #11
    lsr	r1, r1, #24
    ldrh	r6, [r6, #2]
    lsl	r2, r6, #19
    lsr	r2, r2, #24
    bl	QueueActionParams
    b	.L_case_6
    .hword 0x0000   @ pad to 4-byte boundary before the pool
.L_pool_68:
    .word 0x00008060
.L_case_7:
    cmp	r7, #0
    beq	.L_skip_36
    ldr	r0, .L_pool_69
    ldr	r1, .L_pool_70
    add	r0, r0, r1
    movs	r1, #1
    strh	r1, [r0, #0]
    b	.L_skip_37
.L_pool_69:
    .word PromptState
.L_pool_70:
    .word 0x00000816
.L_skip_36:
    ldr	r1, .L_pool_71
    movs	r2, #1
    add	r0, r2, #0
    ldrb	r1, [r1, #0]
    and	r0, r1
    cmp	r0, #0
    beq	.L_skip_38
    ldr	r0, .L_pool_72
    ldr	r3, .L_pool_73
    add	r0, r0, r3
    ldrh	r0, [r0, #0]
    cmp	r0, #80
    bne	.L_skip_38
    ldr	r0, .L_pool_74
    ldr	r1, .L_pool_75
    add	r0, r0, r1
    strh	r2, [r0, #0]
.L_skip_37:
    ldr	r2, .L_pool_76
    add	r3, r4, r2
    ldrh	r2, [r3, #0]
    lsl	r1, r2, #17
    lsr	r1, r1, #24
    add	r1, #1
    movs	r0, #255
    and	r1, r0
    lsl	r1, r1, #7
    ldr	r0, .L_pool_77
    and	r0, r2
    orr	r0, r1
    strh	r0, [r3, #0]
    b	.L_skip_19
    .hword 0x0000   @ pad to 4-byte boundary before the pool
.L_pool_71:
    .word UnkRam_02019EE0
.L_pool_72:
    .word SysState
.L_pool_73:
    .word 0x0000020A
.L_pool_74:
    .word PromptState
.L_pool_75:
    .word 0x00000816
.L_pool_76:
    .word 0x00005632
.L_pool_77:
    .word 0xFFFF807F
.L_skip_38:
.ifdef REGION_JP
    ldr	r0, .L_jp_3
.else
    ldr	r0, [pc, #28]
.endif
    bl	AskYesOrNoQuestion
    ldr	r2, .L_pool_78
    ldr	r3, .L_pool_79
    add	r2, r2, r3
    ldrh	r3, [r2, #0]
    lsl	r1, r3, #17
    lsr	r1, r1, #24
    add	r1, #1
    movs	r0, #255
    and	r1, r0
    lsl	r1, r1, #7
    ldr	r0, .L_pool_80
    and	r0, r3
    b	.L_skip_26
.L_jp_3:
.ifdef REGION_JP
    .word 0x0949C330
.else
    add	r1, pc, #680
    lsr	r6, r0, #5
.endif
.L_pool_78:
    .word Duelist
.L_pool_79:
    .word 0x00005632
.L_pool_80:
    .word 0xFFFF807F
.L_case_8:
.ifdef REGION_JP
    ldr	r0, .L_jp_4
.else
    .hword 0x4808
.endif
    ldr	r1, .L_pool_81
    add	r0, r0, r1
    ldrh	r0, [r0, #0]
    cmp	r0, #0
    beq	.L_skip_39
    movs	r0, #1
    ldrb	r2, [r6, #0]
    orr	r0, r2
    strb	r0, [r6, #0]
    movs	r0, #97
    cmp	r7, #0
    beq	.L_skip_40
    ldr	r0, .L_pool_82
.L_skip_40:
    ldr	r1, [r6, #0]
    lsl	r1, r1, #11
    lsr	r1, r1, #24
    b	.L_loop_3
.L_jp_4:
.ifdef REGION_JP
    .word PromptState
.else
    ldrb	r0, [r2, #3]
    lsl	r2, r0, #8
.endif
.L_pool_81:
    .word 0x00000816
.L_pool_82:
    .word 0x00008061
.L_skip_39:
    ldr	r3, .L_pool_83
    add	r0, r4, r3
    ldr	r1, .L_pool_84
    ldrh	r4, [r0, #0]
    and	r1, r4
    movs	r3, #128
    lsl	r3, r3, #1
.L_skip_21:
    add	r2, r3, #0
.L_skip_11:
    orr	r1, r2
    strh	r1, [r0, #0]
    b	.L_skip_19
    .hword 0x0000   @ pad to 4-byte boundary before the pool
.L_pool_83:
    .word 0x00005632
.L_pool_84:
    .word 0xFFFF807F
.L_case_9:
.ifdef REGION_JP
    movs	r0, #1
.else
    .hword 0x2001
.endif
    sub	r0, r0, r7
    movs	r1, #24
    movs	r2, #0
    movs	r3, #0
    bl	SetTargetSelectRequest
    ldr	r2, .L_pool_85
    ldr	r4, .L_pool_86
    add	r2, r2, r4
    ldrh	r3, [r2, #0]
    lsl	r1, r3, #17
    lsr	r1, r1, #24
    add	r1, #1
    movs	r0, #255
    and	r1, r0
    lsl	r1, r1, #7
    ldr	r0, .L_pool_87
    and	r0, r3
    b	.L_skip_26
.L_pool_85:
    .word Duelist
.L_pool_86:
    .word 0x00005632
.L_pool_87:
    .word 0xFFFF807F
.L_case_10:
.ifdef REGION_JP
    ldr	r1, .L_jp_5
.else
    .hword 0x4909
.endif
    add	r0, r4, r1
    ldrb	r0, [r0, #0]
    lsl	r1, r0, #5
    ldr	r0, .L_pool_88
    ldrh	r2, [r6, #2]
    and	r0, r2
    orr	r0, r1
    strh	r0, [r6, #2]
    ldr	r3, .L_pool_89
    add	r2, r4, r3
    ldr	r0, .L_pool_90
    ldrh	r4, [r2, #0]
    and	r0, r4
    movs	r3, #192
    lsl	r3, r3, #1
    add	r1, r3, #0
.L_skip_26:
    orr	r0, r1
.L_skip_25:
    strh	r0, [r2, #0]
    b	.L_skip_19
.L_jp_5:
.ifdef REGION_JP
    .word 0x00005656
.else
    ldrsb	r6, [r2, r1]
    .hword 0x0000   @ pad to 4-byte boundary before the pool
.endif
.L_pool_88:
    .word 0xFFFFE01F
.L_pool_89:
    .word 0x00005632
.L_pool_90:
    .word 0xFFFF807F
.L_case_6:
    movs	r0, #1
.L_return:
    pop	{r3, r4, r5}
    mov	r8, r3
    mov	r9, r4
    mov	sl, r5
    pop	{r4, r5, r6, r7}
    pop	{r1}
    bx	r1
