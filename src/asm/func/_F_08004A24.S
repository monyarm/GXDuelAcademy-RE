.file "_F_08004A24.S"
.thumb
F_08004A24:
    push	{r4, r5, lr}
    ldr	r0, .L_pool
    ldr	r1, .L_pool_2
    add	r0, r0, r1
    ldrh	r0, [r0, #0]
    lsl	r0, r0, #22
    lsr	r0, r0, #24
    cmp	r0, #21
    bls	.L_skip
    b	.L_case_6
.L_skip:
    lsl	r0, r0, #2
    ldr	r1, .L_pool_3
    add	r0, r0, r1
    ldr	r0, [r0, #0]
    mov	pc, r0
    .hword 0x0000   @ pad to 4-byte boundary before the pool
.L_pool:
    .word SysState
.L_pool_2:
    .word 0x0000022A
.L_pool_3:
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
    .word .L_case_9
    .word .L_case_10
    .word .L_case_6
    .word .L_case_6
    .word .L_case_6
    .word .L_case_6
    .word .L_case_6
    .word .L_case_6
    .word .L_case_11
    .word .L_case_12
.L_case:
    ldr	r0, .L_pool_5
    movs	r1, #8
    bl	FastClearMemory
    ldr	r2, .L_pool_6
    ldr	r3, .L_pool_7
    add	r1, r2, r3
    movs	r0, #127
    ldrb	r4, [r1, #0]
    and	r0, r4
    strb	r0, [r1, #0]
    movs	r0, #255
    lsl	r0, r0, #1
    add	r1, r2, r0
    ldr	r0, .L_pool_8
    ldrh	r3, [r1, #0]
    and	r0, r3
    strh	r0, [r1, #0]
    ldr	r4, .L_pool_9
    add	r2, r2, r4
    ldrh	r3, [r2, #0]
    lsl	r1, r3, #22
    lsr	r1, r1, #24
    add	r1, #1
    movs	r0, #255
    and	r1, r0
    lsl	r1, r1, #2
    ldr	r0, .L_pool_10
    and	r0, r3
    orr	r0, r1
    strh	r0, [r2, #0]
.L_case_2:
    bl	ClearDuel
    ldr	r5, .L_pool_5
    movs	r4, #240
    lsl	r4, r4, #2
    add	r0, r4, #0
    ldrh	r1, [r5, #6]
    and	r0, r1
    cmp	r0, #0
    bne	.L_skip_2
    bl	InitDuelState
.L_skip_2:
    bl	StartDuelLink
    bl	LoadSavedDeck
    movs	r0, #0
    bl	FillDecks
    add	r0, r4, #0
    ldrh	r5, [r5, #6]
    and	r0, r5
    cmp	r0, #0
    beq	.L_skip_3
    ldr	r2, .L_pool_11
    ldr	r3, .L_pool_12
    add	r2, r2, r3
    movs	r0, #15
    ldrb	r4, [r2, #0]
    and	r0, r4
    movs	r1, #16
    orr	r0, r1
    strb	r0, [r2, #0]
    bl	ChooseDuelSettings
.L_pool_4:
.ifdef REGION_JP
    ldr	r2, .L_pool_6
    ldr	r0, .L_pool_9
.else
    .word 0x48074A04
.endif
    add	r2, r2, r0
    ldr	r0, .L_pool_10
    ldrh	r1, [r2, #0]
    and	r0, r1
    movs	r1, #16
    b	.L_skip_4
.L_pool_5:
    .word LinkMatch
.L_pool_6:
    .word SysState
.L_pool_7:
    .word 0x000001FF
.L_pool_8:
    .word 0xFFFF8000
.L_pool_9:
    .word 0x0000022A
.L_pool_10:
    .word 0xFFFFFC03
.L_pool_11:
    .word DuelState
.L_pool_12:
    .word 0x00000437
.L_skip_3:
    ldr	r2, .L_pool_13
    ldr	r3, .L_pool_14
    add	r2, r2, r3
    b	.L_skip_5
.L_pool_13:
    .word SysState
.L_pool_14:
    .word 0x0000022A
.L_case_3:
    bl	StartDuelSetup
    ldr	r2, .L_pool_15
    ldr	r4, .L_pool_16
    add	r2, r2, r4
    movs	r0, #15
    ldrb	r1, [r2, #0]
    and	r0, r1
    movs	r1, #16
    orr	r0, r1
    strb	r0, [r2, #0]
.ifdef REGION_JP
    b	.L_skip_3
.else
    ldr	r2, .L_pool_17
    ldr	r3, .L_pool_18
    add	r2, r2, r3
    b	.L_skip_5
    .hword 0x0000   @ pad to 4-byte boundary before the pool
.endif
.L_pool_15:
    .word DuelState
.L_pool_16:
    .word 0x00000437
.L_pool_17:
.ifndef REGION_JP
    .word SysState
.L_pool_18:
    .word 0x0000022A
.endif
.L_case_4:
    bl	ShowDuelSettingPrompt
    cmp	r0, #0
    bne	.L_skip_6
.ifdef REGION_JP
    b	.L_jp
.else
    b	.L_skip_7
.endif
.L_skip_6:
    ldr	r2, .L_pool_19
    ldr	r4, .L_pool_20
    add	r2, r2, r4
.L_skip_5:
    ldrh	r3, [r2, #0]
    lsl	r1, r3, #22
    lsr	r1, r1, #24
    add	r1, #1
    movs	r0, #255
    and	r1, r0
    lsl	r1, r1, #2
    ldr	r0, .L_pool_21
    and	r0, r3
.L_skip_4:
    orr	r0, r1
    strh	r0, [r2, #0]
.ifdef REGION_JP
    b	.L_jp
.else
    b	.L_skip_7
.endif
.L_pool_19:
    .word SysState
.L_pool_20:
    .word 0x0000022A
.L_pool_21:
    .word 0xFFFFFC03
.L_case_5:
    bl	ResetDuelOptions
    ldr	r1, .L_pool_23
    ldr	r0, .L_pool_24
    add	r1, r1, r0
    movs	r0, #4
    ldrb	r1, [r1, #0]
    and	r0, r1
.L_pool_22:
.ifdef REGION_JP
    cmp	r0, #0
    bne	.L_skip_8
.else
    .word 0xD1112800
.endif
    ldr	r0, .L_pool_25
    ldr	r1, .L_pool_26
    add	r0, r0, r1
    ldr	r1, .L_pool_27
    ldrh	r2, [r0, #0]
    and	r1, r2
    movs	r2, #40
    b	.L_skip_9
.L_pool_23:
    .word LinkState
.L_pool_24:
    .word 0x0000042C
.L_pool_25:
    .word SysState
.L_pool_26:
    .word 0x0000022A
.L_pool_27:
    .word 0xFFFFFC03
.L_skip_8:
    ldr	r0, .L_pool_29
.ifdef REGION_JP
    ldr	r3, .L_jp_2
    add	r0, r0, r3
    ldr	r1, .L_jp_3
.else
    .hword 0x4B06   @ ldr	r3, [pc, #24]	@ (0x8004c24)
.L_pool_28:
    .word 0x490618C0
.endif
    ldrh	r4, [r0, #0]
    and	r1, r4
    movs	r2, #80
.L_skip_9:
    orr	r1, r2
    strh	r1, [r0, #0]
    bl	ChooseDuelSettings
    b	.L_case_6
.L_pool_29:
    .word SysState
.L_jp_2:
.ifdef REGION_JP
    .word 0x0000022A
.L_jp_3:
    .word 0xFFFFFC03
.else
    lsl	r2, r5, #8
    .hword 0x0000
    .hword 0xFC03, 0xFFFF   @ stc2	15, cr15, [r3], {255}	@ 0xff
.endif
.L_case_7:
    bl	ChooseDuelSettings
    ldr	r0, .L_pool_30
    movs	r1, #211
    lsl	r1, r1, #2
    add	r0, r0, r1
    ldrb	r0, [r0, #0]
    lsl	r0, r0, #30
    cmp	r0, #0
    blt	.L_skip_10
    b	.L_case_6
.L_skip_10:
    ldr	r0, .L_pool_31
    bl	QueueDuelCommandNoArgs
    movs	r0, #0
    bl	SendPlayerMonsterZones
    b	.L_skip_11
.L_pool_30:
    .word DuelEngine
.L_pool_31:
    .word 0x0000F001
.L_case_8:
    bl	ChooseDuelSettings
    ldr	r0, .L_pool_32
    ldr	r4, .L_pool_33
    add	r0, r0, r4
    ldrb	r0, [r0, #0]
    lsl	r0, r0, #27
    cmp	r0, #0
    blt	.L_skip_12
    b	.L_case_6
.L_skip_12:
    ldr	r0, .L_pool_34
    bl	QueueDuelCommandNoArgs
    ldr	r2, .L_pool_35
    ldr	r0, .L_pool_36
    add	r2, r2, r0
    b	.L_skip_13
    .hword 0x0000   @ pad to 4-byte boundary before the pool
.L_pool_32:
    .word DuelEngine
.L_pool_33:
    .word 0x0000034D
.L_pool_34:
    .word 0x0000F011
.L_pool_35:
    .word SysState
.L_pool_36:
    .word 0x0000022A
.L_case_9:
    bl	ChooseDuelSettings
    ldr	r0, .L_pool_37
    ldr	r1, .L_pool_38
    add	r0, r0, r1
    ldrb	r0, [r0, #0]
    lsl	r0, r0, #29
    cmp	r0, #0
    blt	.L_skip_11
    b	.L_case_6
.L_skip_11:
    ldr	r2, .L_pool_39
    ldr	r3, .L_pool_40
    add	r2, r2, r3
.L_skip_13:
    ldrh	r3, [r2, #0]
    lsl	r1, r3, #22
    lsr	r1, r1, #24
    add	r1, #1
    movs	r0, #255
    and	r1, r0
    lsl	r1, r1, #2
    ldr	r0, .L_pool_41
    and	r0, r3
    orr	r0, r1
    strh	r0, [r2, #0]
    b	.L_case_6
    .hword 0x0000   @ pad to 4-byte boundary before the pool
.L_pool_37:
    .word DuelEngine
.L_pool_38:
    .word 0x0000034E
.L_pool_39:
    .word SysState
.L_pool_40:
    .word 0x0000022A
.L_pool_41:
    .word 0xFFFFFC03
.L_case_10:
    bl	ChooseDuelSettings
    cmp	r0, #0
    bne	.L_skip_14
    b	.L_case_6
.L_skip_14:
    movs	r0, #1
.L_pool_42:
.ifdef REGION_JP
    bl	FillDecks
.else
    .word 0xFAC4F00B
.endif
    ldr	r1, .L_pool_44
    movs	r0, #240
    lsl	r0, r0, #2
    ldrh	r4, [r1, #6]
    and	r0, r4
    cmp	r0, #0
.L_pool_43:
.ifdef REGION_JP
    bne	.L_pool_47
    ldr	r3, .L_pool_45
.else
    .word 0x4B05D10E
.endif
    ldr	r0, .L_pool_46
    add	r2, r3, r0
    movs	r0, #15
    ldrb	r1, [r2, #0]
    and	r0, r1
    movs	r1, #80
.ifdef REGION_JP
    b	.L_skip_19
.else
    b	.L_skip_15
.endif
    .hword 0x0000   @ pad to 4-byte boundary before the pool
.L_pool_44:
    .word LinkMatch
.L_pool_45:
    .word DuelState
.L_pool_46:
    .word 0x00000437
.L_pool_47:
.ifdef REGION_JP
    ldrb	r1, [r1, #6]
    lsl	r0, r1, #26
    lsr	r1, r0, #30
    cmp	r1, #0
    blt	.L_skip_20
    cmp	r1, #1
    ble	.L_jp_4
    b	.L_skip_21
.else
    .word 0x06887989
.L_pool_48:
    .word 0x29000F81
    blt	.L_pool_54
    cmp	r1, #1
    bgt	.L_pool_51
    add	r0, r1, #0
    lsl	r1, r0, #2
    add	r1, r1, r0
    lsl	r0, r1, #4
    sub	r0, r0, r1
.L_pool_49:
    .word 0xF02000C0
.L_pool_50:
    .word 0xE005FC99
.L_pool_51:
    .word 0xDC032903
.L_pool_52:
    .word 0x00C020E1
.L_pool_53:
    .word 0xFC92F020
.L_pool_54:
    .word 0x48114B10
    ldrh	r0, [r0, #6]
    lsl	r1, r0, #22
    ldr	r4, .L_pool_55
    add	r2, r3, r4
    lsr	r1, r1, #28
    lsl	r1, r1, #4
    movs	r0, #15
    ldrb	r4, [r2, #0]
    and	r0, r4
.L_skip_15:
    orr	r0, r1
    strb	r0, [r2, #0]
    movs	r2, #16
    neg	r2, r2
    add	r0, r2, #0
    ldrb	r1, [r3, #0]
    and	r0, r1
    movs	r1, #6
    orr	r0, r1
    strb	r0, [r3, #0]
    ldr	r0, .L_pool_55
    add	r4, r3, r0
    ldrb	r3, [r4, #0]
    lsl	r0, r3, #28
    lsr	r0, r0, #28
    add	r0, #1
    movs	r1, #15
    and	r0, r1
    and	r2, r3
    orr	r2, r0
    strb	r2, [r4, #0]
    b	.L_skip_16
    .hword 0x0000
    ldr	r7, [sp, #0]
    lsl	r1, r0, #8
    lsr	r0, r1, #18
    lsl	r2, r0, #8
.L_pool_55:
    .word 0x00000437
.endif
.L_case_11:
    bl	ChooseDuelSettings
    ldr	r0, .L_pool_57
    ldr	r1, .L_pool_58
    add	r0, r0, r1
    ldrb	r0, [r0, #0]
    lsl	r0, r0, #27
    cmp	r0, #0
    bge	.L_skip_17
    ldr	r2, .L_pool_59
.L_pool_56:
.ifdef REGION_JP
    ldr	r3, .L_pool_60
    add	r2, r2, r3
.else
    .word 0x18D24B10
.endif
    ldrh	r3, [r2, #0]
    lsl	r1, r3, #22
    lsr	r1, r1, #24
    add	r1, #1
    movs	r0, #255
    and	r1, r0
    lsl	r1, r1, #2
    ldr	r0, .L_pool_61
    and	r0, r3
    orr	r0, r1
    strh	r0, [r2, #0]
.L_skip_17:
    ldr	r0, .L_pool_59
    movs	r4, #253
    lsl	r4, r4, #1
    add	r0, r0, r4
    ldrh	r0, [r0, #0]
    movs	r1, #30
    bl	__umodsi3
    lsl	r0, r0, #16
    cmp	r0, #0
    bne	.L_case_6
    ldr	r0, .L_pool_62
    bl	QueueDuelCommandNoArgs
    b	.L_case_6
.L_pool_57:
    .word DuelEngine
.L_pool_58:
    .word 0x0000034D
.L_pool_59:
    .word SysState
.L_pool_60:
    .word 0x0000022A
.L_pool_61:
    .word 0xFFFFFC03
.L_pool_62:
    .word 0x0000F001
.L_case_12:
    bl	ChooseDuelSettings
    cmp	r0, #0
    beq	.L_case_6
    movs	r0, #1
    bl	FillDecks
    ldr	r1, .L_pool_63
    movs	r0, #240
    lsl	r0, r0, #2
    ldrh	r2, [r1, #6]
    and	r0, r2
    cmp	r0, #0
    bne	.L_skip_18
    ldr	r3, .L_pool_64
    ldr	r4, .L_pool_65
    add	r2, r3, r4
    movs	r0, #15
    ldrb	r1, [r2, #0]
    and	r0, r1
    movs	r1, #80
    b	.L_skip_19
.L_pool_63:
    .word LinkMatch
.L_pool_64:
    .word DuelState
.L_pool_65:
    .word 0x00000437
.L_skip_18:
    ldrb	r1, [r1, #6]
    lsl	r0, r1, #26
    lsr	r1, r0, #30
    cmp	r1, #0
    blt	.L_skip_20
    cmp	r1, #1
    bgt	.L_skip_21
.L_jp_4:
    add	r0, r1, #0
    lsl	r1, r0, #2
    add	r1, r1, r0
    lsl	r0, r1, #4
    sub	r0, r0, r1
    lsl	r0, r0, #3
    bl	SetDuelTimers
    b	.L_skip_20
.L_skip_21:
    cmp	r1, #3
    bgt	.L_skip_20
    movs	r0, #225
    lsl	r0, r0, #3
    bl	SetDuelTimers
.L_skip_20:
    ldr	r3, .L_pool_67
    ldr	r0, .L_pool_68
    ldrh	r0, [r0, #6]
    lsl	r1, r0, #22
    ldr	r4, .L_pool_69
    add	r2, r3, r4
    lsr	r1, r1, #28
    lsl	r1, r1, #4
    movs	r0, #15
    ldrb	r4, [r2, #0]
    and	r0, r4
.L_skip_19:
    orr	r0, r1
    strb	r0, [r2, #0]
    movs	r2, #16
    neg	r2, r2
    add	r0, r2, #0
.L_pool_66:
.ifdef REGION_JP
    ldrb	r1, [r3, #0]
    and	r0, r1
.else
    .word 0x40087819
.endif
    movs	r1, #6
    orr	r0, r1
    strb	r0, [r3, #0]
    ldr	r0, .L_pool_69
    add	r4, r3, r0
    ldrb	r3, [r4, #0]
    lsl	r0, r3, #28
    lsr	r0, r0, #28
    add	r0, #1
    movs	r1, #15
    and	r0, r1
    and	r2, r3
    orr	r2, r0
    strb	r2, [r4, #0]
.ifdef REGION_JP
    movs	r0, #1
    b	.L_return
.else
    b	.L_skip_16
    .hword 0x0000   @ pad to 4-byte boundary before the pool
.endif
.L_pool_67:
    .word DuelState
.L_pool_68:
    .word LinkMatch
.L_pool_69:
    .word 0x00000437
.L_case_6:
.ifdef REGION_JP
    ldr	r4, .L_jp_5
.else
    ldr	r4, .L_pool_70
.endif
    movs	r1, #224
    lsl	r1, r1, #1
    add	r0, r4, r1
    ldr	r1, [r0, #0]
.ifdef REGION_JP
    ldr	r2, .L_jp_6
    add	r1, r1, r2
    movs	r0, #1
.else
    ldr	r2, .L_pool_71
    add	r1, r1, r2
    movs	r5, #1
    add	r0, r5, #0
.endif
    ldrb	r1, [r1, #0]
    and	r0, r1
    cmp	r0, #0
    bne	.L_skip_22
.ifdef REGION_JP
    ldr	r0, .L_jp_7
.else
    ldr	r0, .L_pool_72
.endif
    bl	TestDuelOptionResult
    cmp	r0, #0
.ifdef REGION_JP
    beq	.L_jp
.else
    beq	.L_skip_23
.endif
.L_skip_22:
    movs	r3, #138
    lsl	r3, r3, #2
    add	r2, r4, r3
.ifndef REGION_JP
    b	.L_skip_24
.L_pool_70:
    .word SysState
.L_pool_71:
    .word 0x000004A4
.L_pool_72:
    .word 0x0000EC10
.L_skip_23:
    ldr	r1, .L_pool_73
    ldr	r0, .L_pool_74
    add	r1, r1, r0
    add	r0, r5, #0
    ldrb	r1, [r1, #0]
    and	r0, r1
    cmp	r0, #0
    bne	.L_skip_25
.L_skip_7:
    movs	r0, #0
    b	.L_return
.L_pool_73:
    .word Duelist
.L_pool_74:
    .word 0x00005630
.L_skip_25:
    movs	r1, #138
    lsl	r1, r1, #2
    add	r2, r4, r1
.endif
.L_skip_24:
    ldr	r0, [r2, #0]
.ifdef REGION_JP
    ldr	r1, .L_jp_8
.else
    ldr	r1, .L_pool_75
.endif
    and	r0, r1
    movs	r1, #192
    lsl	r1, r1, #4
    orr	r0, r1
    str	r0, [r2, #0]
.L_skip_16:
    movs	r0, #1
.ifdef REGION_JP
    b	.L_return
    .hword 0x0000
.L_jp_5:
    .word SysState
.L_jp_6:
    .word 0x000004A4
.L_jp_7:
    .word 0x0000EC10
.L_jp_8:
    .word 0xFFFC03FF
.L_jp:
    movs	r0, #0
.endif
.L_return:
    pop	{r4, r5}
    pop	{r1}
    bx	r1
.L_pool_75:
.ifndef REGION_JP
    .word 0xFFFC03FF
.endif
