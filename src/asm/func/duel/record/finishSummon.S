.file "finishSummon.S"
.thumb
FinishSummon:
    push	{r4, r5, r6, r7, lr}
    mov	r7, sl
    mov	r6, r9
    mov	r5, r8
    push	{r5, r6, r7}
    sub	sp, #32
    mov	sl, r0
    mov	r8, r1
    str	r2, [sp, #12]
    lsl	r3, r3, #16
    lsr	r3, r3, #16
    str	r3, [sp, #16]
    movs	r0, #0
    str	r0, [sp, #20]
    movs	r1, #0
    str	r1, [sp, #24]
    movs	r7, #0
    ldr	r2, =Duelist
    ldr	r3, =TargetSelect - Duelist
    add	r4, r2, r3
    movs	r3, #1
.L_loop:
    lsl	r0, r7, #1
    mov	r1, sp
    add	r1, r1, r0
    add	r1, #8
    movs	r0, #0
    strh	r0, [r1, #0]
    movs	r6, #0
    add	r5, r7, #1
    mov	r9, r5
    add	r2, r1, #0
    movs	r0, #11
    mul	r0, r7
    add	r1, r0, r4
.L_loop_2:
    ldrb	r0, [r1, #0]
    cmp	r0, #255
    beq	.L_skip
    add	r0, r3, #0
    lsl	r0, r6
    ldrh	r7, [r2, #0]
    orr	r0, r7
    strh	r0, [r2, #0]
.L_skip:
    add	r1, #1
    add	r6, #1
    cmp	r6, #9
    ble	.L_loop_2
    mov	r7, r9
    cmp	r7, #1
    ble	.L_loop
    movs	r0, #127
    mov	r1, r8
    and	r0, r1
    lsl	r2, r0, #2
    add	r2, r2, r0
    lsl	r2, r2, #4
    movs	r0, #128
    and	r0, r1
    asr	r0, r0, #7
    ldr	r1, =DUELIST_SIZE
    mul	r0, r1
    add	r2, r2, r0
    ldr	r3, =Duelist
    add	r0, r2, r3
    add	r0, #51
    ldrb	r0, [r0, #0]
    lsl	r0, r0, #27
    cmp	r0, #0
    blt	.L_skip_4
    ldr	r4, [sp, #12]
    cmp	r4, #6
    bgt	.L_skip_3
    cmp	r4, #3
    blt	.L_skip_3
    mov	r5, r8
    lsl	r0, r5, #16
    lsr	r4, r0, #16
    mov	r0, sl
    movs	r1, #8
    add	r2, r4, #0
    bl	TriggerCardEffectEvent
    movs	r0, #71
    mov	r7, sl
    cmp	r7, #0
    beq	.L_skip_2
    ldr	r0, =0x00008047
.L_skip_2:
    add	r1, r4, #0
    ldr	r2, [sp, #16]
    bl	QueueActionParams
    bl	.L_F_0806DCA2
    .ltorg
.L_skip_3:
    mov	r0, r8
    lsl	r2, r0, #16
    lsr	r2, r2, #16
    mov	r0, sl
    movs	r1, #9
    bl	.L_F_0806DC9E
.L_skip_4:
    ldr	r3, =MonsterRecord
    add	r5, r3, #0
    add	r5, #95
    ldrb	r4, [r5, #0]
    lsr	r1, r4, #5
    add	r4, r3, #0
    add	r4, #96
    movs	r6, #15
    add	r0, r6, #0
    ldrb	r7, [r4, #0]
    and	r0, r7
    lsl	r0, r0, #3
    orr	r0, r1
    cmp	r0, #1
    bne	.L_skip_5
    b	.L_skip_19
.L_skip_5:
    cmp	r0, #1
    bgt	.L_skip_6
    cmp	r0, #0
    beq	.L_skip_9
    b	.L_skip_28
    .ltorg
.L_skip_6:
    cmp	r0, #2
    bne	.L_skip_7
    b	.L_skip_20
.L_skip_7:
    cmp	r0, #3
    bne	.L_skip_8
    b	.L_skip_23
.L_skip_8:
    b	.L_skip_28
.L_skip_9:
    ldr	r0, [sp, #12]
    cmp	r0, #6
    bgt	.L_skip_11
    cmp	r0, #3
    blt	.L_skip_11
    ldr	r1, =Duelist
    ldrh	r2, [r1, #24]
    lsl	r1, r2, #22
    lsr	r0, r1, #25
    cmp	r0, #126
    bhi	.L_skip_10
    add	r0, #1
    movs	r1, #127
    and	r0, r1
    lsl	r0, r0, #3
    ldr	r1, =~Duelist_special_summons_MASK
    and	r1, r2
    orr	r1, r0
    ldr	r2, =Duelist
    strh	r1, [r2, #24]
.L_skip_10:
    ldr	r2, =SysState
    movs	r3, #130
    lsl	r3, r3, #2
    add	r1, r2, r3
    movs	r0, #7
    ldrb	r1, [r1, #0]
    and	r0, r1
    cmp	r0, #5
    bne	.L_skip_11
    ldr	r4, =SysState_duel
    add	r0, r2, r4
    ldrh	r0, [r0, #0]
    cmp	r0, #6
    bne	.L_skip_11
    mov	r5, sl
    cmp	r5, #0
    bne	.L_skip_11
    ldr	r0, =str_special_summon_a_monster_good
    bl	ExamDialogueShow
.L_skip_11:
    movs	r1, #71
    mov	r7, sl
    cmp	r7, #0
    beq	.L_skip_12
    ldr	r1, =0x00008047
.L_skip_12:
    mov	r2, r8
    lsl	r0, r2, #16
    lsr	r5, r0, #16
    add	r0, r1, #0
    add	r1, r5, #0
    ldr	r2, [sp, #16]
    bl	QueueActionParams
    ldr	r4, =card_number_to_id
    ldr	r3, =Duelist
    movs	r0, #127
    mov	r7, r8
    and	r0, r7
    lsl	r1, r0, #2
    add	r1, r1, r0
    lsl	r1, r1, #4
    movs	r0, #128
    and	r0, r7
    asr	r0, r0, #7
    ldr	r2, =DUELIST_SIZE
    mul	r0, r2
    add	r1, r1, r0
    add	r1, r1, r3
    ldrh	r1, [r1, #36]
    lsl	r0, r1, #17
    lsr	r0, r0, #16
    add	r0, r0, r4
    ldrh	r1, [r0, #0]
    ldr	r0, =CARD_COPYCAT
    cmp	r1, r0
    beq	.L_skip_13
    ldr	r0, =CARD_LAVA_GOLEM
    cmp	r1, r0
    beq	.L_skip_15
    b	.L_skip_27
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_13:
    movs	r0, #61
    mov	r1, sl
    cmp	r1, #0
    beq	.L_skip_14
    ldr	r0, =0x0000803D
.L_skip_14:
    add	r1, r5, #0
    movs	r2, #255
    bl	QueueActionParams
    b	.L_skip_27
    .ltorg
.L_skip_15:
    ldr	r2, [sp, #12]
    cmp	r2, #6
    ble	.L_skip_16
    b	.L_skip_27
.L_skip_16:
    cmp	r2, #3
    bge	.L_skip_17
    b	.L_skip_27
.L_skip_17:
    movs	r0, #51
    mov	r3, sl
    cmp	r3, #0
    beq	.L_skip_18
    ldr	r0, =0x00008033
.L_skip_18:
    movs	r1, #1
    movs	r2, #0
    bl	QueueActionParams
    b	.L_skip_27
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_19:
    mov	r0, r8
    ldr	r1, [sp, #16]
    ldr	r2, [sp, #12]
    bl	SetSummonedCardFlags
    ldrb	r3, [r5, #0]
    lsr	r0, r3, #5
    add	r1, r6, #0
    ldrb	r7, [r4, #0]
    and	r1, r7
    lsl	r1, r1, #3
    orr	r1, r0
    add	r1, #1
    movs	r2, #7
    and	r2, r1
    lsl	r2, r2, #5
    movs	r0, #31
    and	r0, r3
    orr	r0, r2
    strb	r0, [r5, #0]
    lsr	r1, r1, #3
    and	r1, r6
    movs	r0, #16
    neg	r0, r0
    ldrb	r2, [r4, #0]
    and	r0, r2
    b	.L_skip_22
.L_skip_20:
    movs	r0, #3
    mov	r7, sl
    cmp	r7, #0
    beq	.L_skip_21
    ldr	r0, =0x00008003
.L_skip_21:
    ldrb	r1, [r3, #2]
    bl	QueueActionParam
    movs	r0, #32
    bl	QueueAction
    ldrb	r3, [r5, #0]
    lsr	r0, r3, #5
    add	r1, r6, #0
    ldrb	r2, [r4, #0]
    and	r1, r2
    lsl	r1, r1, #3
    orr	r1, r0
    add	r1, #1
    movs	r2, #7
    and	r2, r1
    lsl	r2, r2, #5
    movs	r0, #31
    and	r0, r3
    orr	r0, r2
    strb	r0, [r5, #0]
    lsr	r1, r1, #3
    and	r1, r6
    movs	r0, #16
    neg	r0, r0
    ldrb	r3, [r4, #0]
    and	r0, r3
.L_skip_22:
    orr	r0, r1
    strb	r0, [r4, #0]
    movs	r0, #0
    bl	.L_F_0806DCA4
    .ltorg
.L_loop_3:
    mov	r0, sl
    add	r1, r3, #0
    bl	QueueHighlightCard
    b	.L_skip_26
.L_skip_23:
    ldr	r4, [sp, #12]
    cmp	r4, #1
    beq	.L_skip_24
    cmp	r4, #1
    blt	.L_skip_27
    cmp	r4, #6
    bgt	.L_skip_27
    cmp	r4, #3
    blt	.L_skip_27
.L_skip_24:
    ldr	r0, =Duelist
    add	r0, #40
    add	r0, r2, r0
    ldr	r1, [r0, #0]
    movs	r0, #175
    lsl	r0, r0, #3
    cmp	r1, r0
    bhi	.L_skip_27
    ldr	r4, =0x00001398
    movs	r0, #14
    str	r0, [sp, #0]
    movs	r0, #1
    str	r0, [sp, #4]
    add	r0, r4, #0
    movs	r1, #255
    movs	r2, #3
    movs	r3, #1
    bl	CountCardInZones
    cmp	r0, #0
    beq	.L_skip_27
    movs	r7, #0
    ldr	r6, =card_number_to_id
    ldr	r5, =Duelist
.L_loop_4:
    mov	r0, sl
    movs	r1, #0
    add	r2, r7, #0
    bl	GetCardLocationAtSlot
    add	r3, r0, #0
    cmp	r3, #255
    beq	.L_skip_25
    movs	r0, #127
    and	r0, r3
    lsl	r1, r0, #2
    add	r1, r1, r0
    lsl	r1, r1, #4
    movs	r0, #128
    and	r0, r3
    asr	r0, r0, #7
    ldr	r2, =DUELIST_SIZE
    mul	r0, r2
    add	r1, r1, r0
    add	r1, r1, r5
    ldrh	r1, [r1, #36]
    lsl	r0, r1, #17
    lsr	r0, r0, #16
    add	r0, r0, r6
    ldrh	r0, [r0, #0]
    cmp	r0, r4
    beq	.L_loop_3
.L_skip_25:
    add	r7, #1
    cmp	r7, #4
    ble	.L_loop_4
.L_skip_26:
    mov	r0, sl
    mov	r1, r8
    movs	r2, #255
    bl	DestroyCard
    bl	.L_F_0806DCA2
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_27:
    ldr	r3, =MonsterRecord
    add	r6, r3, #0
    add	r6, #95
    ldrb	r4, [r6, #0]
    lsr	r0, r4, #5
    add	r3, #96
    movs	r5, #15
    add	r1, r5, #0
    ldrb	r7, [r3, #0]
    and	r1, r7
    lsl	r1, r1, #3
    orr	r1, r0
    add	r1, #1
    movs	r2, #7
    and	r2, r1
    lsl	r2, r2, #5
    movs	r0, #31
    and	r0, r4
    orr	r0, r2
    strb	r0, [r6, #0]
    lsr	r1, r1, #3
    and	r1, r5
    movs	r0, #16
    neg	r0, r0
    ldrb	r2, [r3, #0]
    and	r0, r2
    orr	r0, r1
    strb	r0, [r3, #0]
    movs	r0, #0
    bl	.L_F_0806DCA4
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_28:
    movs	r3, #0
    str	r3, [sp, #28]
    ldr	r4, [sp, #12]
    cmp	r4, #2
    beq	.L_skip_31
    cmp	r4, #2
    bgt	.L_skip_29
    cmp	r4, #1
    beq	.L_skip_30
    b	.L_skip_32
.L_skip_29:
    ldr	r5, [sp, #12]
    cmp	r5, #6
    bgt	.L_skip_32
    movs	r7, #8
    str	r7, [sp, #28]
    b	.L_skip_32
.L_skip_30:
    movs	r0, #6
    str	r0, [sp, #28]
    b	.L_skip_32
.L_skip_31:
    movs	r1, #7
    str	r1, [sp, #28]
.L_skip_32:
    movs	r7, #0
    ldr	r4, =Duelist
    ldr	r5, =card_number_to_id
.L_loop_5:
    movs	r6, #0
    add	r2, r7, #1
    mov	r9, r2
.L_loop_6:
    movs	r0, #11
    mul	r0, r7
    add	r0, r6, r0
    ldr	r3, =TargetSelect - Duelist
    add	r1, r4, r3
    add	r0, r0, r1
    ldrb	r3, [r0, #0]
    cmp	r3, #255
    beq	.L_skip_33
    movs	r1, #127
    and	r1, r3
    add	r0, r1, #0
    sub	r0, #100
    cmp	r0, #26
    bls	.L_skip_33
    cmp	r3, r8
    beq	.L_skip_33
    lsl	r0, r1, #2
    add	r0, r0, r1
    lsl	r0, r0, #4
    lsr	r2, r3, #7
    ldr	r1, =DUELIST_SIZE
    mul	r1, r2
    add	r0, r0, r1
    add	r2, r0, r4
    ldrh	r1, [r2, #36]
    lsl	r0, r1, #17
    lsr	r0, r0, #16
    add	r0, r0, r5
    ldr	r1, =CARD_MYSTERIOUS_PUPPETEER
    ldrh	r0, [r0, #0]
    cmp	r0, r1
    bne	.L_skip_33
    add	r0, r2, #0
    add	r0, #51
    ldrb	r0, [r0, #0]
    lsl	r0, r0, #27
    cmp	r0, #0
    bge	.L_skip_33
    lsl	r0, r7, #31
    ldr	r2, [sp, #28]
    lsl	r1, r2, #25
    orr	r0, r1
    movs	r1, #192
    lsl	r1, r1, #15
    orr	r3, r1
    orr	r0, r3
    mov	r3, r8
    lsl	r1, r3, #16
    lsr	r1, r1, #16
    bl	TriggerCardEffectEventAtLocation
.L_skip_33:
    add	r6, #1
    cmp	r6, #4
    ble	.L_loop_6
    mov	r7, r9
    cmp	r7, #1
    ble	.L_loop_5
    ldr	r3, =card_number_to_id
    ldr	r2, =Duelist
    movs	r0, #127
    mov	r4, r8
    and	r0, r4
    lsl	r1, r0, #2
    add	r1, r1, r0
    lsl	r1, r1, #4
    movs	r0, #128
    and	r0, r4
    asr	r0, r0, #7
    ldr	r5, =DUELIST_SIZE
    mul	r0, r5
    add	r1, r1, r0
    add	r1, r1, r2
    ldrh	r7, [r1, #36]
    lsl	r0, r7, #17
    lsr	r0, r0, #16
    add	r0, r0, r3
    ldrh	r4, [r0, #0]
    ldr	r0, =CARD_VAMPIRE_ORCHIS
    mov	ip, r3
    cmp	r4, r0
    bne	.L_skip_34
    b	.L_skip_158
.L_skip_34:
    cmp	r4, r0
    ble	.L_skip_35
    b	.L_skip_77
.L_skip_35:
    ldr	r0, =CARD_DARK_SAGE
    cmp	r4, r0
    bne	.L_skip_36
    b	.L_skip_163
.L_skip_36:
    cmp	r4, r0
    bgt	.L_skip_54
    ldr	r0, =CARD_JINZO
    cmp	r4, r0
    bne	.L_skip_37
    b	.L_skip_180
.L_skip_37:
    cmp	r4, r0
    bgt	.L_skip_44
    sub	r0, #136
    cmp	r4, r0
    bne	.L_skip_38
    b	.L_skip_148
.L_skip_38:
    cmp	r4, r0
    bgt	.L_skip_41
    ldr	r0, =CARD_HARPIE_LADY
    cmp	r4, r0
    bge	.L_skip_39
    bl	.L_F_0806DB6C
.L_skip_39:
    add	r0, #1
    cmp	r4, r0
    bgt	.L_skip_40
    b	.L_skip_125
.L_skip_40:
    ldr	r0, =0x0000119A
    b	.L_skip_63
    .ltorg
.L_skip_41:
    ldr	r0, =CARD_HANNIBAL_NECROMANCER
    cmp	r4, r0
    bne	.L_skip_42
    b	.L_skip_122
.L_skip_42:
    cmp	r4, r0
    bgt	.L_skip_43
    sub	r0, #4
    b	.L_skip_63
    .ltorg
.L_skip_43:
    ldr	r0, =0x00001293
    b	.L_skip_63
    .ltorg
.L_skip_44:
    ldr	r0, =CARD_COPYCAT
    cmp	r4, r0
    bne	.L_skip_45
    b	.L_skip_170
.L_skip_45:
    cmp	r4, r0
    bgt	.L_skip_49
    sub	r0, #10
    cmp	r4, r0
    bne	.L_skip_46
    b	.L_skip_168
.L_skip_46:
    cmp	r4, r0
    bgt	.L_skip_47
    sub	r0, #25
    b	.L_skip_116
    .ltorg
.L_skip_47:
    ldr	r0, =CARD_TOTAL_DEFENSE_SHOGUN
    cmp	r4, r0
    bne	.L_skip_48
    b	.L_skip_152
.L_skip_48:
    bl	.L_F_0806DB6C
    .ltorg
.L_skip_49:
    ldr	r0, =CARD_ORD_4925
    cmp	r4, r0
    bne	.L_skip_50
    b	.L_skip_123
.L_skip_50:
    cmp	r4, r0
    bgt	.L_skip_51
    sub	r0, #9
    b	.L_skip_63
    .ltorg
.L_skip_51:
    ldr	r0, =CARD_SONIC_BIRD
    cmp	r4, r0
    bne	.L_skip_52
    b	.L_skip_145
.L_skip_52:
    add	r0, #167
    cmp	r4, r0
    bne	.L_skip_53
    b	.L_skip_123
.L_skip_53:
    bl	.L_F_0806DB6C
    .ltorg
.L_skip_54:
    ldr	r0, =CARD_ORD_5379
    cmp	r4, r0
    bne	.L_skip_55
    b	.L_skip_145
.L_skip_55:
    cmp	r4, r0
    bgt	.L_skip_65
    sub	r0, #72
    cmp	r4, r0
    bne	.L_skip_56
    b	.L_skip_170
.L_skip_56:
    cmp	r4, r0
    bgt	.L_skip_60
    sub	r0, #65
    cmp	r4, r0
    bne	.L_skip_57
    b	.L_skip_131
.L_skip_57:
    cmp	r4, r0
    bgt	.L_skip_59
    sub	r0, #3
    cmp	r4, r0
    bne	.L_skip_58
    b	.L_skip_125
.L_skip_58:
    bl	.L_F_0806DB6C
    .ltorg
.L_skip_59:
    ldr	r0, =0x000014B4
    b	.L_skip_116
    .ltorg
.L_skip_60:
    ldr	r0, =CARD_THE_HUNTER_WITH_7_WEAPONS
    cmp	r4, r0
    bne	.L_skip_61
    b	.L_skip_145
.L_skip_61:
    cmp	r4, r0
    bgt	.L_skip_62
    sub	r0, #6
    b	.L_skip_75
    .ltorg
.L_skip_62:
    ldr	r0, =0x000014FD
.L_skip_63:
    cmp	r4, r0
    bne	.L_skip_64
    b	.L_skip_145
.L_skip_64:
    b	.L_F_0806DB6C
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_65:
    ldr	r0, =CARD_GUARDIAN_SPHINX
    cmp	r4, r0
    bne	.L_skip_66
    b	.L_skip_156
.L_skip_66:
    cmp	r4, r0
    bgt	.L_skip_71
    sub	r0, #8
    cmp	r4, r0
    bne	.L_skip_67
    b	.L_skip_145
.L_skip_67:
    cmp	r4, r0
    bge	.L_skip_68
    b	.L_F_0806DB6C
.L_skip_68:
    add	r0, #5
    cmp	r4, r0
    ble	.L_skip_69
    b	.L_F_0806DB6C
.L_skip_69:
    sub	r0, #1
    cmp	r4, r0
    bge	.L_skip_70
    b	.L_F_0806DB6C
.L_skip_70:
    b	.L_skip_156
    .ltorg
.L_skip_71:
    ldr	r0, =CARD_GRAVEKEEPERS_CURSE
    cmp	r4, r0
    bne	.L_skip_72
    b	.L_skip_170
.L_skip_72:
    cmp	r4, r0
    bgt	.L_skip_73
    sub	r0, #83
    b	.L_skip_112
    .ltorg
.L_skip_73:
    ldr	r0, =CARD_KINGS_KNIGHT
    cmp	r4, r0
    bne	.L_skip_74
    b	.L_skip_145
.L_skip_74:
    add	r0, #26
.L_skip_75:
    cmp	r4, r0
    bne	.L_skip_76
    b	.L_skip_158
.L_skip_76:
    b	.L_F_0806DB6C
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_77:
    ldr	r0, =CARD_SPIRIT_OF_THE_PHARAOH
    cmp	r4, r0
    bne	.L_skip_78
    b	.L_skip_168
.L_skip_78:
    cmp	r4, r0
    bgt	.L_skip_100
    sub	r0, #244
    cmp	r4, r0
    bne	.L_skip_79
    b	.L_skip_145
.L_skip_79:
    cmp	r4, r0
    bgt	.L_skip_89
    sub	r0, #85
    cmp	r4, r0
    bne	.L_skip_80
    b	.L_skip_170
.L_skip_80:
    cmp	r4, r0
    bgt	.L_skip_85
    sub	r0, #45
    cmp	r4, r0
    bne	.L_skip_81
    b	.L_skip_170
.L_skip_81:
    cmp	r4, r0
    bgt	.L_skip_83
    sub	r0, #56
    cmp	r4, r0
    bne	.L_skip_82
    b	.L_skip_185
.L_skip_82:
    b	.L_F_0806DB6C
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_83:
    ldr	r0, =CARD_BREAKER_THE_MAGICAL_WARRIOR
    cmp	r4, r0
    bne	.L_skip_84
    b	.L_skip_121
.L_skip_84:
    b	.L_F_0806DB6C
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_85:
    ldr	r0, =CARD_ORD_5706
    cmp	r4, r0
    bne	.L_skip_86
    b	.L_skip_170
.L_skip_86:
    cmp	r4, r0
    bgt	.L_skip_88
    sub	r0, #5
    cmp	r4, r0
    bne	.L_skip_87
    b	.L_skip_133
.L_skip_87:
    b	.L_F_0806DB6C
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_88:
    ldr	r0, =0x0000167C
    b	.L_skip_96
    .ltorg
.L_skip_89:
    ldr	r0, =CARD_STEALTH_BIRD
    cmp	r4, r0
    bne	.L_skip_90
    b	.L_skip_156
.L_skip_90:
    cmp	r4, r0
    bgt	.L_skip_94
    sub	r0, #3
    cmp	r4, r0
    bne	.L_skip_91
    b	.L_skip_171
.L_skip_91:
    cmp	r4, r0
    bgt	.L_skip_92
    sub	r0, #59
    b	.L_skip_112
    .ltorg
.L_skip_92:
    ldr	r0, =CARD_DARK_MAGICIAN_OF_CHAOS
    cmp	r4, r0
    bne	.L_skip_93
    b	.L_skip_175
.L_skip_93:
    b	.L_F_0806DB6C
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_94:
    ldr	r0, =CARD_DON_TURTLE
    cmp	r4, r0
    bne	.L_skip_95
    b	.L_skip_145
.L_skip_95:
    cmp	r4, r0
    bgt	.L_skip_98
    sub	r0, #2
.L_skip_96:
    cmp	r4, r0
    bne	.L_skip_97
    b	.L_skip_168
.L_skip_97:
    b	.L_F_0806DB6C
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_98:
    ldr	r0, =CARD_MANJU_OF_THE_TEN_THOUSAND_HANDS
    cmp	r4, r0
    bne	.L_skip_99
    b	.L_skip_145
.L_skip_99:
    add	r0, #65
    b	.L_skip_119
    .ltorg
.L_skip_100:
    ldr	r0, =CARD_HARPIE_LADY_3
    cmp	r4, r0
    bgt	.L_skip_108
    sub	r0, #2
    cmp	r4, r0
    bge	.L_skip_125
    sub	r0, #60
    cmp	r4, r0
    bne	.L_skip_101
    b	.L_skip_179
.L_skip_101:
    cmp	r4, r0
    bgt	.L_skip_103
    sub	r0, #37
    cmp	r4, r0
    bne	.L_skip_102
    b	.L_skip_168
.L_skip_102:
    add	r0, #25
    b	.L_skip_119
    .ltorg
.L_skip_103:
    ldr	r0, =CARD_GREEN_GADGET
    cmp	r4, r0
    bne	.L_skip_104
    b	.L_skip_175
.L_skip_104:
    cmp	r4, r0
    bge	.L_skip_105
    b	.L_F_0806DB6C
.L_skip_105:
    add	r0, #5
    cmp	r4, r0
    ble	.L_skip_106
    b	.L_F_0806DB6C
.L_skip_106:
    sub	r0, #1
    cmp	r4, r0
    bge	.L_skip_107
    b	.L_F_0806DB6C
.L_skip_107:
    b	.L_skip_175
    .ltorg
.L_skip_108:
    ldr	r0, =CARD_MEDUSA_WORM
    cmp	r4, r0
    bgt	.L_skip_114
    sub	r0, #1
    cmp	r4, r0
    blt	.L_skip_109
    b	.L_skip_156
.L_skip_109:
    sub	r0, #91
    cmp	r4, r0
    bne	.L_skip_110
    b	.L_skip_160
.L_skip_110:
    cmp	r4, r0
    bgt	.L_skip_111
    sub	r0, #49
    b	.L_skip_119
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_111:
    ldr	r0, =0x0000186E
.L_skip_112:
    cmp	r4, r0
    bne	.L_skip_113
    b	.L_skip_156
.L_skip_113:
    b	.L_F_0806DB6C
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_114:
    ldr	r0, =CARD_GIANT_KOZAKY
    cmp	r4, r0
    bne	.L_skip_115
    b	.L_skip_138
.L_skip_115:
    cmp	r4, r0
    bgt	.L_skip_118
    sub	r0, #27
.L_skip_116:
    cmp	r4, r0
    bne	.L_skip_117
    b	.L_skip_170
.L_skip_117:
    b	.L_F_0806DB6C
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_118:
    ldr	r0, =0x00001918
.L_skip_119:
    cmp	r4, r0
    bne	.L_skip_120
    b	.L_skip_160
.L_skip_120:
    b	.L_F_0806DB6C
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_121:
    ldr	r0, [sp, #12]
    cmp	r0, #1
    beq	.L_skip_122
    b	.L_F_0806DB6C
.L_skip_122:
    mov	r0, sl
    mov	r1, r8
    bl	QueueShowSummonFromHand
    mov	r0, r8
    bl	QueueAddSpellCounter
    b	.L_F_0806DB6C
.L_skip_123:
    ldr	r2, [sp, #12]
    cmp	r2, #1
    beq	.L_skip_124
    b	.L_F_0806DB6C
.L_skip_124:
    mov	r0, sl
    mov	r1, r8
    bl	QueueShowSummonFromHand
    mov	r3, r8
    lsl	r2, r3, #16
    lsr	r2, r2, #16
    mov	r0, sl
    b	.L_skip_144
.L_skip_125:
    ldr	r4, [sp, #12]
    cmp	r4, #1
    beq	.L_skip_128
    cmp	r4, #1
    bge	.L_skip_126
    b	.L_F_0806DB6C
.L_skip_126:
    cmp	r4, #6
    ble	.L_skip_127
    b	.L_F_0806DB6C
.L_skip_127:
    cmp	r4, #3
    bge	.L_skip_128
    b	.L_F_0806DB6C
.L_skip_128:
    movs	r7, #0
    movs	r6, #1
    ldr	r5, [sp, #28]
    lsl	r5, r5, #25
    mov	r9, r5
.L_loop_7:
    mov	r4, sl
    cmp	r7, #0
    beq	.L_skip_129
    sub	r4, r6, r4
.L_skip_129:
    movs	r0, #11
    mul	r0, r4
    ldr	r1, =TargetSelect + TargetSelect_field + 0xA
    add	r0, r0, r1
    ldrb	r5, [r0, #0]
    add	r0, r5, #0
    ldr	r1, =0x0000183F
    movs	r2, #128
    lsl	r2, r2, #3
    movs	r3, #135
    lsl	r3, r3, #1
    bl	CardMatchesFilter
    lsl	r0, r0, #16
    cmp	r0, #0
    beq	.L_skip_130
    and	r4, r6
    lsl	r0, r4, #31
    mov	r2, r9
    orr	r0, r2
    movs	r1, #192
    lsl	r1, r1, #16
    orr	r5, r1
    orr	r0, r5
    mov	r3, r8
    lsl	r1, r3, #16
    lsr	r1, r1, #16
    bl	TriggerCardEffectEventAtLocation
.L_skip_130:
    add	r7, #1
    cmp	r7, #1
    ble	.L_loop_7
    b	.L_F_0806DB6C
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_131:
    ldr	r0, =0x0000146F
    movs	r3, #1
    add	r2, r3, #0
    mov	r4, sl
    lsl	r2, r4
    lsl	r2, r2, #16
    lsr	r2, r2, #16
    movs	r1, #131
    lsl	r1, r1, #1
    str	r1, [sp, #0]
    str	r3, [sp, #4]
    movs	r1, #255
    movs	r3, #32
    bl	CountCardInZones
    cmp	r0, #0
    beq	.L_skip_132
    b	.L_F_0806DB6C
.L_skip_132:
    mov	r0, sl
    mov	r1, r8
    bl	QueueShowCardToGraveyard
    mov	r5, r8
    lsl	r2, r5, #16
    lsr	r2, r2, #16
    mov	r0, sl
    b	.L_skip_144
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_133:
    movs	r4, #0
    movs	r7, #0
    ldr	r3, =Duelist
    movs	r0, #127
    mov	r9, r0
    movs	r6, #128
    b	.L_skip_136
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_loop_8:
    lsr	r1, r2, #24
    add	r0, r6, #0
    and	r0, r1
    lsl	r0, r0, #16
    lsr	r0, r0, #23
    mul	r0, r5
    add	r0, r7, r0
    ldr	r1, =Duelist + Duelist_graveyard
    add	r0, r0, r1
    ldrb	r2, [r0, #0]
    cmp	r2, r8
    beq	.L_skip_135
    add	r0, r2, #0
    mov	r1, r9
    and	r0, r1
    lsl	r1, r0, #2
    add	r1, r1, r0
    lsl	r1, r1, #4
    and	r2, r6
    asr	r0, r2, #7
    mul	r0, r5
    add	r1, r1, r0
    add	r1, r1, r3
    ldrh	r1, [r1, #36]
    lsl	r0, r1, #17
    lsr	r0, r0, #16
    add	r0, ip
    ldrh	r0, [r0, #0]
    ldr	r2, =0xFFFFF049
    add	r0, r0, r2
    cmp	r0, #4
    bhi	.L_skip_135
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
.L_case:
    movs	r0, #1
    b	.L_skip_134
.L_case_2:
    movs	r0, #2
    b	.L_skip_134
.L_case_3:
    movs	r0, #4
    b	.L_skip_134
.L_case_4:
    movs	r0, #8
    b	.L_skip_134
.L_case_5:
    movs	r0, #16
.L_skip_134:
    orr	r4, r0
.L_skip_135:
    add	r7, #1
    ldr	r3, =Duelist
    movs	r5, #127
    mov	r9, r5
    mov	r0, r8
    and	r0, r5
    lsl	r1, r0, #2
    add	r1, r1, r0
    lsl	r1, r1, #4
    movs	r6, #128
    mov	r0, r8
    and	r0, r6
    asr	r0, r0, #7
    ldr	r5, =DUELIST_SIZE
    mul	r0, r5
    add	r1, r1, r0
    add	r1, r1, r3
.L_skip_136:
    ldr	r0, [r1, #48]
    lsl	r2, r0, #12
    lsr	r1, r2, #24
    add	r0, r6, #0
    and	r0, r1
    lsl	r0, r0, #16
    lsr	r0, r0, #23
    mul	r0, r5
    add	r0, r0, r3
    ldr	r0, [r0, #28]
    lsl	r0, r0, #12
    lsr	r0, r0, #25
    cmp	r7, r0
    blt	.L_loop_8
    cmp	r4, #31
    bne	.L_skip_137
    b	.L_F_0806DB6C
.L_skip_137:
    ldr	r4, =Duelist
    movs	r0, #127
    mov	r7, r8
    and	r0, r7
    lsl	r2, r0, #2
    add	r2, r2, r0
    lsl	r2, r2, #4
    movs	r0, #128
    mov	r1, r8
    and	r1, r0
    asr	r1, r1, #7
    ldr	r3, =DUELIST_SIZE
    mul	r1, r3
    add	r2, r2, r1
    add	r2, r2, r4
    ldr	r1, [r2, #48]
    lsl	r1, r1, #12
    lsr	r1, r1, #24
    and	r0, r1
    lsl	r0, r0, #16
    lsr	r0, r0, #23
    lsl	r2, r7, #16
    b	.L_skip_143
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_138:
    movs	r4, #1
    movs	r7, #0
.L_loop_9:
    movs	r6, #0
    add	r0, r7, #1
    mov	r9, r0
    cmp	r4, #0
    beq	.L_skip_140
    ldr	r5, =Duelist
    ldr	r1, =card_number_to_id
    mov	ip, r1
    movs	r0, #11
    add	r1, r7, #0
    mul	r1, r0
    ldr	r2, =TargetSelect - Duelist
    add	r0, r5, r2
    add	r3, r1, r0
.L_loop_10:
    ldrb	r2, [r3, #0]
    cmp	r2, #255
    beq	.L_skip_139
    movs	r1, #127
    and	r1, r2
    add	r0, r1, #0
    sub	r0, #100
    cmp	r0, #26
    bls	.L_skip_139
    lsl	r0, r1, #2
    add	r0, r0, r1
    lsl	r0, r0, #4
    lsr	r2, r2, #7
    ldr	r1, =DUELIST_SIZE
    mul	r1, r2
    add	r0, r0, r1
    add	r2, r0, r5
    add	r0, r2, #0
    add	r0, #51
    ldrb	r0, [r0, #0]
    lsl	r0, r0, #27
    cmp	r0, #0
    bge	.L_skip_139
    ldrh	r2, [r2, #36]
    lsl	r0, r2, #17
    lsr	r0, r0, #16
    add	r0, ip
    ldr	r1, =CARD_KOZAKY
    ldrh	r0, [r0, #0]
    cmp	r0, r1
    bne	.L_skip_139
    movs	r4, #0
.L_skip_139:
    add	r3, #1
    add	r6, #1
    cmp	r6, #4
    bgt	.L_skip_140
    cmp	r4, #0
    bne	.L_loop_10
.L_skip_140:
    mov	r7, r9
    cmp	r7, #1
    bgt	.L_skip_141
    cmp	r4, #0
    bne	.L_loop_9
.L_skip_141:
    cmp	r4, #0
    bne	.L_skip_142
    b	.L_F_0806DB6C
.L_skip_142:
    ldr	r4, =Duelist
    movs	r0, #127
    mov	r3, r8
    and	r0, r3
    lsl	r2, r0, #2
    add	r2, r2, r0
    lsl	r2, r2, #4
    movs	r0, #128
    mov	r1, r8
    and	r1, r0
    asr	r1, r1, #7
    ldr	r3, =DUELIST_SIZE
    mul	r1, r3
    add	r2, r2, r1
    add	r2, r2, r4
    ldr	r1, [r2, #48]
    lsl	r1, r1, #12
    lsr	r1, r1, #24
    and	r0, r1
    lsl	r0, r0, #16
    lsr	r0, r0, #23
    mov	r4, r8
    lsl	r2, r4, #16
.L_skip_143:
    lsr	r2, r2, #16
.L_skip_144:
    mov	r1, r8
    bl	DestroyCard
    b	.L_F_0806DB6C
    .ltorg
.L_skip_145:
    ldr	r5, [sp, #12]
    cmp	r5, #2
    ble	.L_skip_146
    b	.L_F_0806DB6C
.L_skip_146:
    cmp	r5, #1
    bge	.L_skip_147
    b	.L_F_0806DB6C
.L_skip_147:
    b	.L_skip_178
.L_skip_148:
    ldr	r0, [sp, #12]
    cmp	r0, #2
    ble	.L_skip_149
    b	.L_F_0806DB6C
.L_skip_149:
    cmp	r0, #1
    bge	.L_skip_150
    b	.L_F_0806DB6C
.L_skip_150:
    mov	r0, sl
    mov	r1, r8
    bl	QueueShowSummonFromHand
    movs	r0, #59
    mov	r1, sl
    cmp	r1, #0
    beq	.L_skip_151
    ldr	r0, =0x0000803B
.L_skip_151:
    mov	r2, r8
    lsl	r1, r2, #16
    lsr	r1, r1, #16
    movs	r2, #17
    bl	QueueActionParams
    b	.L_F_0806DB6C
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_152:
    ldr	r3, [sp, #12]
    cmp	r3, #2
    ble	.L_skip_153
    b	.L_F_0806DB6C
.L_skip_153:
    cmp	r3, #1
    bge	.L_skip_154
    b	.L_F_0806DB6C
.L_skip_154:
    add	r0, r1, #0
    add	r0, #51
    ldrb	r0, [r0, #0]
    lsl	r0, r0, #26
    cmp	r0, #0
    bge	.L_skip_155
    b	.L_F_0806DB6C
.L_skip_155:
    mov	r0, sl
    mov	r1, r8
    bl	QueueShowSummonFromHand
    mov	r0, sl
    mov	r1, r8
    movs	r2, #0
    movs	r3, #0
    bl	ChangeBattlePosition
    b	.L_F_0806DB6C
.L_skip_156:
    ldr	r4, [sp, #12]
    cmp	r4, #2
    beq	.L_skip_157
    b	.L_F_0806DB6C
.L_skip_157:
    movs	r5, #1
    str	r5, [sp, #20]
    b	.L_F_0806DB6C
.L_skip_158:
    ldr	r7, [sp, #12]
    cmp	r7, #1
    beq	.L_skip_159
    b	.L_F_0806DB6C
.L_skip_159:
    b	.L_skip_179
.L_skip_160:
    ldr	r1, [sp, #12]
    cmp	r1, #1
    beq	.L_skip_161
    b	.L_F_0806DB6C
.L_skip_161:
    ldr	r2, =MonsterRecord
    ldr	r1, [r2, #4]
    lsr	r1, r1, #11
    movs	r0, #15
    ldrb	r2, [r2, #8]
    and	r0, r2
    lsl	r0, r0, #21
    orr	r0, r1
    ldr	r1, =0x00FFFFFF
    cmp	r0, r1
    bne	.L_skip_162
    b	.L_F_0806DB6C
.L_skip_162:
    movs	r2, #1
    str	r2, [sp, #20]
    b	.L_F_0806DB6C
    .ltorg
.L_skip_163:
    ldr	r3, [sp, #12]
    cmp	r3, #6
    ble	.L_skip_164
    b	.L_F_0806DB6C
.L_skip_164:
    cmp	r3, #3
    bge	.L_skip_165
    b	.L_F_0806DB6C
.L_skip_165:
    movs	r0, #1
    ldr	r4, [sp, #16]
    and	r0, r4
    cmp	r0, #0
    bne	.L_skip_166
    b	.L_F_0806DB6C
.L_skip_166:
    movs	r0, #36
    mov	r5, sl
    cmp	r5, #0
    beq	.L_skip_167
    ldr	r0, =0x00008024
.L_skip_167:
    bl	QueueAction
    b	.L_skip_178
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_168:
    ldr	r0, [sp, #12]
    cmp	r0, #6
    ble	.L_skip_169
    b	.L_F_0806DB6C
.L_skip_169:
    cmp	r0, #3
    bge	.L_skip_170
    b	.L_F_0806DB6C
.L_skip_170:
    movs	r1, #1
    str	r1, [sp, #20]
    b	.L_F_0806DB6C
.L_skip_171:
    ldr	r2, [sp, #12]
    cmp	r2, #4
    ble	.L_skip_172
    b	.L_F_0806DB6C
.L_skip_172:
    cmp	r2, #3
    bge	.L_skip_173
    b	.L_F_0806DB6C
.L_skip_173:
    movs	r0, #16
    ldr	r3, [sp, #16]
    and	r0, r3
    cmp	r0, #0
    bne	.L_skip_174
    b	.L_F_0806DB6C
.L_skip_174:
    movs	r4, #1
    str	r4, [sp, #20]
    b	.L_F_0806DB6C
.L_skip_175:
    ldr	r5, [sp, #12]
    cmp	r5, #1
    beq	.L_skip_178
    cmp	r5, #1
    bge	.L_skip_176
    b	.L_F_0806DB6C
.L_skip_176:
    cmp	r5, #6
    ble	.L_skip_177
    b	.L_F_0806DB6C
.L_skip_177:
    cmp	r5, #3
    bge	.L_skip_178
    b	.L_F_0806DB6C
.L_skip_178:
    movs	r7, #1
    str	r7, [sp, #20]
    b	.L_F_0806DB6C
.L_skip_179:
    movs	r0, #1
    str	r0, [sp, #20]
    b	.L_F_0806DB6C
.L_skip_180:
    movs	r0, #1
    mov	r1, sl
    cmp	r1, #0
    beq	.L_skip_181
    ldr	r0, =0x00008001
.L_skip_181:
    mov	r2, r8
    lsl	r1, r2, #16
    lsr	r1, r1, #16
    bl	QueueActionParam
    mov	r0, sl
    mov	r1, r8
    bl	QueueShowSummonFromHand
    movs	r7, #0
.L_loop_11:
    movs	r6, #5
    add	r3, r7, #1
    mov	r9, r3
.L_loop_12:
    movs	r0, #11
    mul	r0, r7
    add	r0, r6, r0
    ldr	r4, =Duelist
    ldr	r5, =TargetSelect - Duelist
    add	r1, r4, r5
    add	r0, r0, r1
    ldrb	r5, [r0, #0]
    cmp	r5, #255
    beq	.L_skip_184
    movs	r1, #127
    and	r1, r5
    add	r0, r1, #0
    sub	r0, #100
    cmp	r0, #26
    bls	.L_skip_184
    cmp	r5, r8
    beq	.L_skip_184
    lsl	r0, r1, #2
    add	r0, r0, r1
    lsl	r0, r0, #4
    lsr	r2, r5, #7
    ldr	r1, =DUELIST_SIZE
    mul	r1, r2
    add	r0, r0, r1
    add	r1, r0, r4
    add	r0, r1, #0
    add	r0, #51
    ldrb	r0, [r0, #0]
    lsl	r0, r0, #27
    cmp	r0, #0
    bge	.L_skip_184
    ldrh	r1, [r1, #36]
    lsl	r0, r1, #17
    lsr	r0, r0, #15
    ldr	r1, =card_stats
    add	r0, r0, r1
    ldr	r0, [r0, #0]
    movs	r1, #248
    lsl	r1, r1, #17
    and	r0, r1
    lsr	r0, r0, #20
    cmp	r0, #21
    bne	.L_skip_184
    add	r0, r5, #0
    movs	r1, #31
    bl	TestCardFlagAt
    lsl	r0, r0, #16
    cmp	r0, #0
    bne	.L_skip_184
    movs	r0, #1
    mov	r2, sl
    cmp	r2, #0
    beq	.L_skip_182
    ldr	r0, =0x00008001
.L_skip_182:
    add	r4, r5, #0
    add	r1, r4, #0
    bl	QueueActionParam
    movs	r0, #59
    mov	r3, sl
    cmp	r3, #0
    beq	.L_skip_183
    ldr	r0, =0x0000803B
.L_skip_183:
    add	r1, r4, #0
    movs	r2, #31
    bl	QueueActionParams
    add	r0, r5, #0
    movs	r1, #32
    bl	TestCardFlagAt
    lsl	r0, r0, #16
    cmp	r0, #0
    beq	.L_skip_184
    add	r0, r5, #0
    movs	r1, #1
    add	r2, sp, #8
    bl	F_0802F73C
.L_skip_184:
    add	r6, #1
    cmp	r6, #10
    ble	.L_loop_12
    mov	r7, r9
    cmp	r7, #1
    ble	.L_loop_11
    b	.L_F_0806DB6C
    .ltorg
.L_skip_185:
    movs	r0, #1
    mov	r4, sl
    cmp	r4, #0
    beq	.L_skip_186
    ldr	r0, =0x00008001
.L_skip_186:
    mov	r5, r8
    lsl	r1, r5, #16
    lsr	r1, r1, #16
    bl	QueueActionParam
    mov	r0, sl
    mov	r1, r8
    bl	QueueShowSummonFromHand
    movs	r7, #0
.L_loop_13:
    movs	r6, #5
    add	r0, r7, #1
    mov	r9, r0
.L_loop_14:
    movs	r0, #11
    mul	r0, r7
    add	r0, r6, r0
    ldr	r2, =Duelist
    ldr	r3, =TargetSelect - Duelist
    add	r1, r2, r3
    add	r0, r0, r1
    ldrb	r5, [r0, #0]
    cmp	r5, #255
    beq	.L_skip_189
    movs	r1, #127
    and	r1, r5
    add	r0, r1, #0
    sub	r0, #100
    cmp	r0, #26
    bls	.L_skip_189
    cmp	r5, r8
    beq	.L_skip_189
    lsl	r0, r1, #2
    add	r0, r0, r1
    lsl	r0, r0, #4
    lsr	r2, r5, #7
    ldr	r1, =DUELIST_SIZE
    mul	r1, r2
    add	r0, r0, r1
    ldr	r4, =Duelist
    add	r1, r0, r4
    add	r0, r1, #0
    add	r0, #51
    ldrb	r0, [r0, #0]
    lsl	r0, r0, #27
    cmp	r0, #0
    bge	.L_skip_189
    ldrh	r1, [r1, #36]
    lsl	r0, r1, #17
    lsr	r0, r0, #15
    ldr	r1, =card_stats
    add	r0, r0, r1
    ldr	r0, [r0, #0]
    movs	r1, #248
    lsl	r1, r1, #17
    and	r0, r1
    lsr	r0, r0, #20
    cmp	r0, #22
    bne	.L_skip_189
    add	r0, r5, #0
    movs	r1, #31
    bl	TestCardFlagAt
    lsl	r0, r0, #16
    cmp	r0, #0
    bne	.L_skip_189
    movs	r0, #1
    mov	r2, sl
    cmp	r2, #0
    beq	.L_skip_187
    ldr	r0, =0x00008001
.L_skip_187:
    add	r4, r5, #0
    add	r1, r4, #0
    bl	QueueActionParam
    movs	r0, #59
    mov	r3, sl
    cmp	r3, #0
    beq	.L_skip_188
    ldr	r0, =0x0000803B
.L_skip_188:
    add	r1, r4, #0
    movs	r2, #31
    bl	QueueActionParams
    add	r0, r5, #0
    movs	r1, #32
    bl	TestCardFlagAt
    lsl	r0, r0, #16
    cmp	r0, #0
    beq	.L_skip_189
    add	r0, r5, #0
    movs	r1, #1
    add	r2, sp, #8
    bl	F_0802F73C
.L_skip_189:
    add	r6, #1
    cmp	r6, #10
    ble	.L_loop_14
    mov	r7, r9
    cmp	r7, #1
    ble	.L_loop_13
.L_F_0806DB6C:
    ldr	r4, =card_number_to_id
    ldr	r3, =Duelist
    movs	r0, #127
    mov	r5, r8
    and	r0, r5
    lsl	r1, r0, #2
    add	r1, r1, r0
    lsl	r1, r1, #4
    movs	r0, #128
    and	r0, r5
    asr	r0, r0, #7
    ldr	r2, =DUELIST_SIZE
    mul	r0, r2
    add	r1, r1, r0
    add	r1, r1, r3
    ldrh	r1, [r1, #36]
    lsl	r0, r1, #17
    lsr	r0, r0, #16
    add	r0, r0, r4
    ldrh	r1, [r0, #0]
    ldr	r0, =CARD_TOON_GOBLIN_ATTACK_FORCE
    cmp	r1, r0
    bgt	.L_skip_190
    sub	r0, #3
    cmp	r1, r0
    bge	.L_skip_191
    ldr	r0, =CARD_MANGA_RYU_RAN
    cmp	r1, r0
    blt	.L_skip_192
    add	r0, #2
    cmp	r1, r0
    ble	.L_skip_191
    add	r0, #38
    cmp	r1, r0
    beq	.L_skip_191
    b	.L_skip_192
    .ltorg
.L_skip_190:
    ldr	r0, =CARD_ARMOR_EXE
    cmp	r1, r0
    beq	.L_skip_191
    cmp	r1, r0
    blt	.L_skip_192
    ldr	r0, =CARD_SPHINX_TELEIA
    cmp	r1, r0
    bgt	.L_skip_192
    sub	r0, #1
    cmp	r1, r0
    blt	.L_skip_192
    ldr	r7, [sp, #12]
    cmp	r7, #2
    beq	.L_skip_192
    movs	r0, #1
    str	r0, [sp, #24]
    b	.L_skip_192
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_191:
    movs	r1, #1
    str	r1, [sp, #24]
.L_skip_192:
    ldr	r0, =0x00001865
    movs	r2, #1
    mov	r3, sl
    sub	r1, r2, r3
    lsl	r2, r1
    lsl	r2, r2, #16
    lsr	r2, r2, #16
    movs	r1, #14
    str	r1, [sp, #0]
    movs	r1, #0
    str	r1, [sp, #4]
    movs	r1, #255
    movs	r3, #1
    bl	CountCardInZones
    cmp	r0, #0
    ble	.L_skip_193
    movs	r4, #1
    str	r4, [sp, #24]
.L_skip_193:
    ldr	r5, [sp, #24]
    cmp	r5, #0
    beq	.L_skip_195
    movs	r0, #59
    mov	r7, sl
    cmp	r7, #0
    beq	.L_skip_194
    ldr	r0, =0x0000803B
.L_skip_194:
    mov	r2, r8
    lsl	r1, r2, #16
    lsr	r1, r1, #16
    movs	r2, #25
    bl	QueueActionParams
.L_skip_195:
    ldr	r3, [sp, #20]
    cmp	r3, #0
    beq	.L_skip_196
    ldr	r4, [sp, #28]
    cmp	r4, #0
    beq	.L_F_0806DCA2
    mov	r0, sl
    mov	r1, r8
    ldr	r2, [sp, #28]
    bl	CanActivateOnEvent
    cmp	r0, #0
    beq	.L_skip_196
    mov	r5, sl
    lsl	r0, r5, #31
    ldr	r7, [sp, #28]
    lsl	r1, r7, #25
    orr	r0, r1
    movs	r1, #255
    mov	r2, r8
    and	r1, r2
    movs	r2, #192
    lsl	r2, r2, #15
    orr	r1, r2
    orr	r0, r1
    mov	r3, r8
    lsl	r1, r3, #16
    lsr	r1, r1, #16
    bl	TriggerCardEffectEventAtLocation
.L_skip_196:
    ldr	r0, =EffectContext
    movs	r4, #192
    lsl	r4, r4, #2
    add	r0, r0, r4
    ldrh	r0, [r0, #0]
    cmp	r0, #0
    bne	.L_F_0806DCA2
    mov	r5, r8
    lsl	r2, r5, #16
    lsr	r2, r2, #16
    mov	r0, sl
    ldr	r1, [sp, #28]
.L_F_0806DC9E:
    bl	TriggerCardEffectEvent
.L_F_0806DCA2:
    movs	r0, #1
.L_F_0806DCA4:
    add	sp, #32
    pop	{r3, r4, r5}
    mov	r8, r3
    mov	r9, r4
    mov	sl, r5
    pop	{r4, r5, r6, r7}
    pop	{r1}
    bx	r1
    .ltorg
