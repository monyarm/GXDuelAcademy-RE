.file "_F_08077544.S"
.thumb
F_08077544:
    push	{r4, r5, r6, r7, lr}
    mov	r7, sl
    mov	r6, r9
    mov	r5, r8
    push	{r5, r6, r7}
    sub	sp, #260
    lsl	r0, r0, #16
    lsr	r0, r0, #16
    str	r0, [sp, #256]
    lsl	r1, r1, #16
    lsr	r1, r1, #16
    mov	r9, r1
    ldr	r1, =Duelist
    ldr	r2, =0x00005668
    add	r0, r1, r2
    ldr	r0, [r0, #0]
    lsl	r0, r0, #15
    lsr	r0, r0, #24
    add	r5, r1, #0
    cmp	r0, #12
    bls	.L_skip
    bl	.L_F_08077F44
.L_skip:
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
    .word .L_case_8
    .word .L_case_9
    .word .L_F_08077F44
    .word .L_case_10
    .word .L_case_11
    .word .L_case_12
.L_case:
    ldr	r0, =0x0000566A
    add	r1, r5, r0
    movs	r0, #31
    neg	r0, r0
    ldrb	r2, [r1, #0]
    and	r0, r2
    strb	r0, [r1, #0]
    ldr	r0, =0xFFFFFE1F
    ldrh	r2, [r1, #0]
    and	r0, r2
    strh	r0, [r1, #0]
    ldr	r0, =0x00005668
    add	r3, r5, r0
    ldr	r2, [r3, #0]
    lsl	r1, r2, #15
    lsr	r1, r1, #24
    add	r1, #1
    movs	r0, #255
    and	r1, r0
    lsl	r1, r1, #9
    ldr	r0, =0xFFFE01FF
    and	r0, r2
    orr	r0, r1
    str	r0, [r3, #0]
.L_case_2:
    ldr	r3, =card_number_to_id
    ldr	r6, =DuelState
    ldr	r0, [r6, #28]
    lsl	r4, r0, #15
    lsr	r1, r4, #24
    movs	r7, #127
    add	r0, r7, #0
    and	r0, r1
    lsl	r1, r0, #2
    add	r1, r1, r0
    lsl	r1, r1, #4
    lsr	r2, r4, #24
    movs	r0, #128
    mov	r8, r0
    and	r0, r2
    lsl	r0, r0, #16
    lsr	r0, r0, #23
    ldr	r2, =DUELIST_SIZE
    mov	sl, r2
    mov	r2, sl
    mul	r2, r0
    add	r0, r2, #0
    add	r1, r1, r0
    add	r1, r1, r5
    ldrh	r1, [r1, #36]
    lsl	r0, r1, #17
    lsr	r0, r0, #16
    add	r0, r0, r3
    ldrh	r1, [r0, #0]
    ldr	r0, =CARD_BLACK_LUSTER_SOLDIER_ENVOY_OF_THE_BEGINNING
    cmp	r1, r0
    bne	.L_skip_2
    b	.L_skip_34
.L_skip_2:
    cmp	r1, r0
    bgt	.L_skip_16
    ldr	r0, =CARD_GARUDA_THE_WIND_SPIRIT
    cmp	r1, r0
    bgt	.L_skip_10
    sub	r0, #4
    cmp	r1, r0
    blt	.L_skip_3
    b	.L_skip_34
.L_skip_3:
    sub	r0, #249
    cmp	r1, r0
    bne	.L_skip_4
    b	.L_skip_31
.L_skip_4:
    cmp	r1, r0
    bgt	.L_skip_7
    ldr	r0, =CARD_ORD_4380
    cmp	r1, r0
    bne	.L_skip_5
    b	.L_skip_29
.L_skip_5:
    ldr	r0, =CARD_THE_FIEND_MEGACYBER
    cmp	r1, r0
    bne	.L_skip_6
    b	.L_skip_32
.L_skip_6:
    b	.L_skip_59
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_7:
    ldr	r0, =CARD_ORD_5222
    cmp	r1, r0
    bne	.L_skip_8
    b	.L_skip_34
.L_skip_8:
    add	r0, #21
    cmp	r1, r0
    bne	.L_skip_9
    b	.L_skip_36
.L_skip_9:
    b	.L_skip_59
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_10:
    ldr	r0, =CARD_LAVA_GOLEM
    cmp	r1, r0
    bne	.L_skip_11
    b	.L_skip_40
.L_skip_11:
    cmp	r1, r0
    bgt	.L_skip_13
    sub	r0, #124
    cmp	r1, r0
    bne	.L_skip_12
    b	.L_skip_38
.L_skip_12:
    b	.L_skip_59
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_13:
    ldr	r0, =CARD_CHAOS_SORCERER
    cmp	r1, r0
    ble	.L_skip_14
    b	.L_skip_59
.L_skip_14:
    sub	r0, #4
    cmp	r1, r0
    bge	.L_skip_15
    b	.L_skip_59
.L_skip_15:
    b	.L_skip_34
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_16:
    ldr	r0, =CARD_RED_EYES_DARKNESS_DRAGON
    cmp	r1, r0
    bne	.L_skip_17
    b	.L_skip_49
.L_skip_17:
    cmp	r1, r0
    bgt	.L_skip_22
    sub	r0, #204
    cmp	r1, r0
    bgt	.L_skip_20
    sub	r0, #1
    cmp	r1, r0
    blt	.L_skip_18
    b	.L_skip_44
.L_skip_18:
    sub	r0, #227
    cmp	r1, r0
    beq	.L_skip_34
    add	r0, #116
    cmp	r1, r0
    bne	.L_skip_19
    b	.L_skip_42
.L_skip_19:
    b	.L_skip_59
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_20:
    ldr	r0, =CARD_TRICKY
    cmp	r1, r0
    bne	.L_skip_21
    b	.L_skip_46
.L_skip_21:
    b	.L_skip_59
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_22:
    ldr	r0, =CARD_OCEAN_DRAGON_LORD_NEO_DAEDALUS
    cmp	r1, r0
    bne	.L_skip_23
    b	.L_skip_55
.L_skip_23:
    cmp	r1, r0
    bgt	.L_skip_26
    sub	r0, #52
    cmp	r1, r0
    bne	.L_skip_24
    b	.L_skip_51
.L_skip_24:
    add	r0, #5
    cmp	r1, r0
    bne	.L_skip_25
    b	.L_skip_53
.L_skip_25:
    b	.L_skip_59
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_26:
    ldr	r0, =CARD_CYBER_DRAGON
    cmp	r1, r0
    bne	.L_skip_27
    b	.L_skip_57
.L_skip_27:
    add	r0, #3
    cmp	r1, r0
    bne	.L_skip_28
    b	.L_skip_58
.L_skip_28:
    b	.L_skip_59
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_29:
    bl	F_0806F758
.L_loop:
    cmp	r0, #0
    bne	.L_skip_30
    bl	.L_F_08077F52
.L_skip_30:
    movs	r0, #0
    bl	PayForChainEnergy
    bl	.L_F_08077F44
.L_skip_31:
    bl	F_0806FA30
    b	.L_loop
.L_skip_32:
    mov	r0, r9
    cmp	r0, #0
    bne	.L_skip_33
    b	.L_skip_59
.L_skip_33:
    lsr	r1, r4, #24
    movs	r0, #0
    movs	r2, #1
    movs	r3, #1
    bl	RecordSpecialSummonAskPosition
    movs	r0, #0
    bl	PayForChainEnergy
    ldr	r2, =0x00005669
    add	r1, r5, r2
    bl	.L_F_08077F48
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_34:
    ldr	r0, =DuelState
    ldr	r1, [r0, #28]
    lsl	r1, r1, #15
    lsr	r1, r1, #24
    movs	r0, #0
    bl	F_0806FF54
    cmp	r0, #0
    bne	.L_skip_35
    b	.L_F_08077F52
.L_skip_35:
    ldr	r2, =DuelState
    ldr	r1, [r2, #28]
    lsl	r1, r1, #15
    lsr	r1, r1, #24
    movs	r0, #0
    movs	r2, #1
    movs	r3, #1
    bl	RecordSpecialSummonAskPosition
    movs	r0, #0
    bl	PayForChainEnergy
    ldr	r1, =Duelist
    ldr	r0, =0x00005669
    add	r1, r1, r0
    b	.L_F_08077F48
    .ltorg
.L_skip_36:
    lsr	r1, r4, #24
    add	r0, r7, #0
    and	r0, r1
    lsl	r1, r0, #2
    add	r1, r1, r0
    lsl	r1, r1, #4
    lsr	r2, r4, #24
    mov	r0, r8
    and	r0, r2
    lsl	r0, r0, #16
    lsr	r0, r0, #23
    mov	r2, sl
    mul	r2, r0
    add	r0, r2, #0
    add	r1, r1, r0
    add	r1, r1, r5
    ldrh	r1, [r1, #36]
    lsl	r1, r1, #17
    lsr	r1, r1, #17
    movs	r0, #0
    bl	AskSummonWithoutTribute
    cmp	r0, #0
    bne	.L_skip_37
    b	.L_F_08077F52
.L_skip_37:
    ldr	r1, [r6, #28]
    lsl	r1, r1, #15
    lsr	r1, r1, #24
    ldr	r2, =0x00FFFFFF
    movs	r0, #0
    movs	r3, #1
    bl	RecordNormalSummon
    b	.L_skip_30
    .ltorg
.L_skip_38:
    movs	r0, #0
    bl	F_080705A0
    cmp	r0, #0
    bne	.L_skip_39
    b	.L_F_08077F52
.L_skip_39:
    ldr	r1, [r6, #28]
    lsl	r1, r1, #15
    lsr	r1, r1, #24
    movs	r0, #0
    movs	r2, #1
    movs	r3, #1
    bl	RecordSpecialSummonAskPosition
    b	.L_skip_30
.L_skip_40:
    movs	r0, #0
    bl	TributeTwoOpponentMonsters
    cmp	r0, #0
    bne	.L_skip_41
    b	.L_F_08077F52
.L_skip_41:
    ldr	r1, [r6, #28]
    lsl	r1, r1, #15
    lsr	r1, r1, #24
    movs	r0, #0
    movs	r2, #1
    movs	r3, #1
    bl	RecordSpecialSummonAskPosition
    b	.L_skip_30
.L_skip_42:
    bl	OfferWarriorOfZera
    cmp	r0, #0
    bne	.L_skip_43
    b	.L_F_08077F52
.L_skip_43:
    ldr	r1, [r6, #28]
    lsl	r1, r1, #15
    lsr	r1, r1, #24
    movs	r0, #0
    movs	r2, #1
    movs	r3, #1
    bl	RecordSpecialSummonAskPosition
    b	.L_skip_30
.L_skip_44:
    mov	r0, r9
    cmp	r0, #0
    bne	.L_skip_45
    b	.L_skip_59
.L_skip_45:
    movs	r1, #250
    lsl	r1, r1, #1
    movs	r0, #0
    bl	PayLifePoints
    ldr	r1, [r6, #28]
    lsl	r1, r1, #15
    lsr	r1, r1, #24
    movs	r0, #0
    movs	r2, #1
    movs	r3, #1
    bl	RecordSpecialSummonAskPosition
    movs	r0, #0
    bl	PayForChainEnergy
    ldr	r2, =0x00005669
    add	r1, r5, r2
    b	.L_F_08077F48
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_46:
    mov	r0, r9
    cmp	r0, #0
    bne	.L_skip_47
    b	.L_skip_59
.L_skip_47:
    lsr	r1, r4, #24
    movs	r0, #0
    bl	F_08070CC4
    cmp	r0, #0
    bne	.L_skip_48
    b	.L_F_08077F52
.L_skip_48:
    ldr	r1, [r6, #28]
    lsl	r1, r1, #15
    lsr	r1, r1, #24
    movs	r0, #0
    movs	r2, #1
    movs	r3, #1
    bl	RecordSpecialSummonAskPosition
    movs	r0, #0
    bl	PayForChainEnergy
    ldr	r2, =0x00005669
    add	r1, r5, r2
    b	.L_F_08077F48
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_49:
    bl	OfferRedEyesBDragon
    cmp	r0, #0
    bne	.L_skip_50
    b	.L_F_08077F52
.L_skip_50:
    ldr	r1, [r6, #28]
    lsl	r1, r1, #15
    lsr	r1, r1, #24
    movs	r0, #0
    movs	r2, #1
    movs	r3, #1
    bl	RecordSpecialSummonAskPosition
    b	.L_skip_30
.L_skip_51:
    movs	r0, #0
    bl	F_08070E0C
    cmp	r0, #0
    bne	.L_skip_52
    b	.L_F_08077F52
.L_skip_52:
    ldr	r1, [r6, #28]
    lsl	r1, r1, #15
    lsr	r1, r1, #24
    movs	r0, #0
    movs	r2, #1
    movs	r3, #1
    bl	RecordSpecialSummonAskPosition
    b	.L_skip_30
.L_skip_53:
    bl	OfferMonkFighter
    cmp	r0, #0
    bne	.L_skip_54
    b	.L_F_08077F52
.L_skip_54:
    ldr	r1, [r6, #28]
    lsl	r1, r1, #15
    lsr	r1, r1, #24
    movs	r0, #0
    movs	r2, #1
    movs	r3, #1
    bl	RecordSpecialSummonAskPosition
    b	.L_skip_30
.L_skip_55:
    bl	OfferLeviaDragonDaedalus
    cmp	r0, #0
    bne	.L_skip_56
    b	.L_F_08077F52
.L_skip_56:
    ldr	r1, [r6, #28]
    lsl	r1, r1, #15
    lsr	r1, r1, #24
    movs	r0, #0
    movs	r2, #1
    movs	r3, #1
    bl	RecordSpecialSummonAskPosition
    b	.L_skip_30
.L_skip_57:
    lsr	r1, r4, #24
    add	r0, r7, #0
    and	r0, r1
    lsl	r1, r0, #2
    add	r1, r1, r0
    lsl	r1, r1, #4
    lsr	r2, r4, #24
    mov	r0, r8
    and	r0, r2
    lsl	r0, r0, #16
    lsr	r0, r0, #23
    mov	r2, sl
    mul	r2, r0
    add	r0, r2, #0
    add	r1, r1, r0
    add	r1, r1, r5
    ldr	r1, [r1, #48]
    lsl	r1, r1, #12
    lsr	r1, r1, #24
    mov	r0, r8
    and	r0, r1
    lsl	r0, r0, #16
    lsr	r0, r0, #23
    bl	CountMonsters
    cmp	r0, #0
    bne	.L_skip_59
    ldr	r2, [r6, #28]
    lsl	r2, r2, #15
    lsr	r1, r2, #24
    add	r0, r7, #0
    and	r0, r1
    lsl	r1, r0, #2
    add	r1, r1, r0
    lsl	r1, r1, #4
    lsr	r2, r2, #24
    mov	r0, r8
    and	r0, r2
    lsl	r0, r0, #16
    lsr	r0, r0, #23
    mov	r2, sl
    mul	r2, r0
    add	r0, r2, #0
    add	r1, r1, r0
    add	r1, r1, r5
    ldr	r0, [r1, #48]
    lsl	r0, r0, #12
    lsr	r0, r0, #24
    mov	r1, r8
    and	r1, r0
    lsl	r1, r1, #16
    lsr	r1, r1, #23
    movs	r0, #1
    sub	r0, r0, r1
    bl	CountMonsters
    cmp	r0, #0
    ble	.L_skip_59
    ldr	r1, [r6, #28]
    lsl	r1, r1, #15
    lsr	r1, r1, #24
    movs	r0, #0
    movs	r2, #1
    movs	r3, #0
    bl	RecordSpecialSummonAskPosition
    b	.L_skip_30
.L_skip_58:
    lsr	r1, r4, #24
    add	r0, r7, #0
    and	r0, r1
    lsl	r1, r0, #2
    add	r1, r1, r0
    lsl	r1, r1, #4
    lsr	r2, r4, #24
    mov	r0, r8
    and	r0, r2
    lsl	r0, r0, #16
    lsr	r0, r0, #23
    mov	r2, sl
    mul	r2, r0
    add	r0, r2, #0
    add	r1, r1, r0
    add	r1, r1, r5
    ldr	r1, [r1, #48]
    lsl	r1, r1, #12
    lsr	r1, r1, #24
    add	r0, r7, #0
    and	r0, r1
    cmp	r0, #15
    bne	.L_skip_59
    lsr	r1, r4, #24
    add	r0, r7, #0
    and	r0, r1
    lsl	r1, r0, #2
    add	r1, r1, r0
    lsl	r1, r1, #4
    lsr	r2, r4, #24
    mov	r0, r8
    and	r0, r2
    lsl	r0, r0, #16
    lsr	r0, r0, #23
    mov	r2, sl
    mul	r2, r0
    add	r0, r2, #0
    add	r1, r1, r0
    add	r1, r1, r5
    ldr	r1, [r1, #48]
    lsl	r1, r1, #12
    lsr	r1, r1, #24
    mov	r0, r8
    and	r0, r1
    lsl	r0, r0, #16
    lsr	r0, r0, #23
    mov	r1, sl
    mul	r1, r0
    add	r1, r1, r5
    ldrb	r0, [r1, #27]
    lsr	r2, r0, #7
    movs	r0, #63
    ldrb	r1, [r1, #28]
    and	r0, r1
    lsl	r0, r0, #1
    orr	r0, r2
    cmp	r0, #1
    bne	.L_skip_59
    mov	r1, r9
    cmp	r1, #0
    beq	.L_skip_59
    lsr	r1, r4, #24
    movs	r0, #0
    movs	r2, #1
    movs	r3, #1
    bl	RecordSpecialSummonAskPosition
    movs	r0, #0
    bl	PayForChainEnergy
    ldr	r2, =0x00005669
    add	r1, r5, r2
    b	.L_F_08077F48
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_59:
    ldr	r5, =Duelist
    ldr	r4, =DuelState
    ldr	r0, [r4, #28]
    lsl	r3, r0, #15
    lsr	r1, r3, #24
    movs	r0, #127
    mov	r8, r0
    and	r0, r1
    lsl	r1, r0, #2
    add	r1, r1, r0
    lsl	r1, r1, #4
    lsr	r2, r3, #24
    movs	r7, #128
    add	r0, r7, #0
    and	r0, r2
    lsl	r0, r0, #16
    lsr	r0, r0, #23
    ldr	r6, =DUELIST_SIZE
    mul	r0, r6
    add	r1, r1, r0
    add	r1, r1, r5
    add	r1, #49
    ldrb	r1, [r1, #0]
    lsl	r0, r1, #28
    lsr	r0, r0, #28
    cmp	r0, #0
    blt	.L_skip_63
    cmp	r0, #4
    ble	.L_skip_60
    cmp	r0, #6
    bgt	.L_skip_63
    ldr	r0, =tribute_prompts
    ldr	r0, [r0, #0]
    bl	AskYesOrNoQuestion
    ldr	r2, =0x0000566C
    add	r1, r5, r2
    movs	r0, #0
    strh	r0, [r1, #0]
    ldr	r0, =0x00005668
    add	r2, r5, r0
    ldr	r0, [r2, #0]
    ldr	r1, =0xFFFE01FF
    and	r0, r1
    movs	r1, #160
    lsl	r1, r1, #5
    b	.L_skip_79
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_60:
    mov	r1, r9
    cmp	r1, #0
    beq	.L_skip_61
    lsr	r1, r3, #24
    movs	r0, #0
    movs	r2, #1
    movs	r3, #1
    bl	RecordSpecialSummonAskPosition
    movs	r0, #0
    bl	PayForChainEnergy
    ldr	r3, =card_number_to_id
    ldr	r0, [r4, #28]
    lsl	r4, r0, #15
    lsr	r1, r4, #24
    mov	r0, r8
    and	r0, r1
    lsl	r1, r0, #2
    add	r1, r1, r0
    lsl	r1, r1, #4
    lsr	r2, r4, #24
    add	r0, r7, #0
    and	r0, r2
    lsl	r0, r0, #16
    lsr	r0, r0, #23
    mul	r0, r6
    add	r1, r1, r0
    add	r1, r1, r5
    ldrh	r1, [r1, #36]
    lsl	r0, r1, #17
    lsr	r0, r0, #16
    add	r0, r0, r3
    ldr	r1, =CARD_GILASAURUS
    ldrh	r0, [r0, #0]
    cmp	r0, r1
    bne	.L_skip_62
    add	r0, r2, #0
    movs	r1, #131
    lsl	r1, r1, #21
    orr	r0, r1
    add	r1, r2, #0
    bl	TriggerCardEffectEventAtLocation
    b	.L_skip_62
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_61:
    lsr	r1, r3, #24
    ldr	r2, =0x00FFFFFF
    movs	r0, #0
    ldr	r3, [sp, #256]
    bl	RecordNormalSummon
.L_skip_62:
    ldr	r1, =Duelist
    ldr	r2, =0x00005669
    add	r1, r1, r2
    b	.L_F_08077F48
    .ltorg
.L_skip_63:
    ldr	r0, =tribute_prompts
    ldr	r0, [r0, #4]
    bl	AskYesOrNoQuestion
    ldr	r2, =Duelist
    ldr	r0, =0x0000566C
    add	r1, r2, r0
    movs	r0, #0
    strh	r0, [r1, #0]
    ldr	r1, =0x00005668
    add	r2, r2, r1
    b	.L_skip_78
    .ltorg
.L_case_3:
    ldr	r0, =PromptState
    ldr	r2, =PromptState_answer
    add	r0, r0, r2
    ldrh	r0, [r0, #0]
    cmp	r0, #0
    bne	.L_skip_64
    b	.L_F_08077F44
.L_skip_64:
    ldr	r0, =0x00005668
    add	r3, r5, r0
    ldr	r2, [r3, #0]
    lsl	r1, r2, #15
    lsr	r1, r1, #24
    add	r1, #1
    movs	r0, #255
    and	r1, r0
    lsl	r1, r1, #9
    ldr	r0, =0xFFFE01FF
    and	r0, r2
    orr	r0, r1
    str	r0, [r3, #0]
.L_case_4:
    ldr	r0, =tribute_prompts
    ldr	r0, [r0, #8]
    bl	AskQuestion
    ldr	r2, =Duelist
    ldr	r1, =0x00005668
    add	r2, r2, r1
    b	.L_skip_78
    .ltorg
.L_case_5:
    ldr	r1, =SysState
    movs	r2, #164
    lsl	r2, r2, #1
    add	r1, r1, r2
    movs	r0, #2
    ldrh	r1, [r1, #0]
    and	r0, r1
    cmp	r0, #0
    beq	.L_skip_65
    b	.L_skip_80
.L_skip_65:
    movs	r0, #240
    bl	PickFieldLocation
    cmp	r0, #0
    bne	.L_skip_66
    b	.L_F_08077F52
.L_skip_66:
    ldr	r6, =Duelist
    ldr	r2, =0x00005668
    add	r5, r6, r2
    ldrb	r4, [r5, #0]
    movs	r1, #1
    mov	r0, r9
    cmp	r0, #0
    beq	.L_skip_67
    movs	r1, #2
.L_skip_67:
    ldr	r0, =DuelState
    ldr	r2, [r0, #28]
    lsl	r2, r2, #15
    lsr	r2, r2, #24
    add	r0, r4, #0
    bl	CanTributeCard
    lsl	r0, r0, #16
    cmp	r0, #0
    bne	.L_skip_68
    b	.L_skip_85
.L_skip_68:
    ldr	r1, =0x0000566C
    add	r0, r6, r1
    strh	r4, [r0, #0]
    movs	r0, #1
    bl	PlaySfx
    add	r1, r4, #0
    movs	r0, #1
    movs	r2, #1
    bl	QueueActionParams
    b	.L_skip_84
    .ltorg
.L_case_6:
    ldr	r2, =0x00005668
    add	r3, r5, r2
    ldr	r2, [r3, #0]
    lsl	r1, r2, #15
    lsr	r1, r1, #24
    add	r1, #1
    movs	r0, #255
    and	r1, r0
    lsl	r1, r1, #9
    ldr	r0, =0xFFFE01FF
    and	r0, r2
    orr	r0, r1
    str	r0, [r3, #0]
    b	.L_F_08077F52
    .ltorg
.L_case_7:
    ldr	r0, =tribute_prompts
    ldr	r0, [r0, #12]
    b	.L_skip_77
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_case_8:
    ldr	r1, =SysState
    movs	r2, #164
    lsl	r2, r2, #1
    add	r1, r1, r2
    movs	r0, #2
    ldrh	r1, [r1, #0]
    and	r0, r1
    cmp	r0, #0
    beq	.L_skip_69
    b	.L_skip_80
.L_skip_69:
    movs	r0, #240
    bl	PickFieldLocation
    cmp	r0, #0
    bne	.L_skip_70
    b	.L_F_08077F52
.L_skip_70:
    ldr	r0, =Duelist
    ldr	r2, =0x00005668
    add	r6, r0, r2
    ldrb	r4, [r6, #0]
    ldr	r1, =0x0000566C
    add	r5, r0, r1
    ldrh	r2, [r5, #0]
    cmp	r2, r4
    bne	.L_skip_71
    b	.L_skip_85
.L_skip_71:
    movs	r1, #1
    mov	r0, r9
    cmp	r0, #0
    beq	.L_skip_72
    movs	r1, #2
.L_skip_72:
    ldr	r0, =DuelState
    ldr	r2, [r0, #28]
    lsl	r2, r2, #15
    lsr	r2, r2, #24
    add	r0, r4, #0
    bl	CanTributeCard
    lsl	r0, r0, #16
    cmp	r0, #0
    bne	.L_skip_73
    b	.L_skip_85
.L_skip_73:
    movs	r0, #1
    bl	PlaySfx
    movs	r0, #1
    add	r1, r4, #0
    movs	r2, #1
    bl	QueueActionParams
    lsl	r4, r4, #8
    ldrb	r1, [r5, #0]
    orr	r4, r1
    strh	r4, [r5, #0]
    ldr	r2, [r6, #0]
    lsl	r1, r2, #15
    lsr	r1, r1, #24
    add	r1, #1
    movs	r0, #255
    and	r1, r0
    lsl	r1, r1, #9
    ldr	r0, =0xFFFE01FF
    and	r0, r2
    orr	r0, r1
    str	r0, [r6, #0]
    b	.L_F_08077F52
    .ltorg
.L_case_9:
    mov	r2, r9
    cmp	r2, #0
    beq	.L_skip_74
    bl	CleanupCardActions
    ldr	r4, =Duelist
    ldr	r0, =0x0000566C
    add	r4, r4, r0
    ldrb	r0, [r4, #0]
    movs	r1, #129
    movs	r2, #255
    bl	SendCardToGraveyard
    ldrh	r4, [r4, #0]
    lsr	r0, r4, #8
    movs	r1, #129
    movs	r2, #255
    bl	SendCardToGraveyard
    bl	ProcessCardActions
    ldr	r0, =DuelState
    ldr	r1, [r0, #28]
    lsl	r1, r1, #15
    lsr	r1, r1, #24
    movs	r0, #0
    movs	r2, #1
    movs	r3, #1
    bl	RecordSpecialSummonAskPosition
    movs	r0, #0
    bl	PayForChainEnergy
    b	.L_skip_75
    .ltorg
.L_skip_74:
    ldr	r0, =DuelState
    ldr	r1, [r0, #28]
    lsl	r1, r1, #15
    lsr	r1, r1, #24
    ldr	r0, =Duelist
    ldr	r2, =0x0000566C
    add	r0, r0, r2
    ldr	r2, =0xFFFF0000
    ldrh	r0, [r0, #0]
    orr	r2, r0
    movs	r0, #0
    ldr	r3, [sp, #256]
    bl	RecordNormalSummon
.L_skip_75:
    ldr	r1, =Duelist
    ldr	r0, =0x00005669
    add	r1, r1, r0
    b	.L_F_08077F48
    .ltorg
.L_case_10:
    ldr	r0, =PromptState
    ldr	r1, =PromptState_answer
    add	r0, r0, r1
    ldrh	r0, [r0, #0]
    cmp	r0, #0
    bne	.L_skip_76
    ldr	r2, =0x00005669
    add	r1, r5, r2
    b	.L_F_08077F48
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_76:
    ldr	r0, =tribute_prompts
    ldr	r0, [r0, #16]
.L_skip_77:
    bl	AskQuestion
    ldr	r2, =Duelist
    ldr	r0, =0x00005668
    add	r2, r2, r0
.L_skip_78:
    ldr	r3, [r2, #0]
    lsl	r1, r3, #15
    lsr	r1, r1, #24
    add	r1, #1
    movs	r0, #255
    and	r1, r0
    lsl	r1, r1, #9
    ldr	r0, =0xFFFE01FF
    and	r0, r3
.L_skip_79:
    orr	r0, r1
    str	r0, [r2, #0]
    b	.L_F_08077F52
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_case_11:
    ldr	r1, =SysState
    movs	r2, #164
    lsl	r2, r2, #1
    add	r1, r1, r2
    movs	r0, #2
    ldrh	r1, [r1, #0]
    and	r0, r1
    cmp	r0, #0
    beq	.L_skip_81
.L_skip_80:
    ldr	r0, =0x0000566C
    add	r1, r5, r0
    movs	r0, #0
    strh	r0, [r1, #0]
    ldr	r1, =0x00005668
    add	r2, r5, r1
    ldr	r0, [r2, #0]
    ldr	r1, =0xFFFE01FF
    and	r0, r1
    str	r0, [r2, #0]
    b	.L_F_08077F52
    .ltorg
.L_skip_81:
    movs	r0, #240
    bl	PickFieldLocation
    cmp	r0, #0
    bne	.L_skip_82
    b	.L_F_08077F52
.L_skip_82:
    ldr	r6, =Duelist
    ldr	r2, =0x00005668
    add	r5, r6, r2
    ldrb	r4, [r5, #0]
    movs	r1, #1
    mov	r0, r9
    cmp	r0, #0
    beq	.L_skip_83
    movs	r1, #2
.L_skip_83:
    ldr	r0, =DuelState
    ldr	r2, [r0, #28]
    lsl	r2, r2, #15
    lsr	r2, r2, #24
    add	r0, r4, #0
    bl	CanTributeCard
    lsl	r0, r0, #16
    cmp	r0, #0
    beq	.L_skip_85
    movs	r0, #1
    bl	PlaySfx
    movs	r0, #1
    add	r1, r4, #0
    movs	r2, #1
    bl	QueueActionParams
    movs	r1, #255
    lsl	r1, r1, #8
    add	r0, r1, #0
    ldr	r2, =0x0000566C
    add	r1, r6, r2
    orr	r4, r0
    strh	r4, [r1, #0]
.L_skip_84:
    ldr	r2, [r5, #0]
    lsl	r1, r2, #15
    lsr	r1, r1, #24
    add	r1, #1
    movs	r0, #255
    and	r1, r0
    lsl	r1, r1, #9
    ldr	r0, =0xFFFE01FF
    and	r0, r2
    orr	r0, r1
    str	r0, [r5, #0]
    b	.L_F_08077F52
    .ltorg
.L_skip_85:
    movs	r0, #3
    bl	PlaySfx
    b	.L_F_08077F52
.L_case_12:
    mov	r0, r9
    cmp	r0, #0
    beq	.L_skip_86
    bl	CleanupCardActions
    ldr	r0, =Duelist
    ldr	r1, =0x0000566C
    add	r0, r0, r1
    ldrb	r0, [r0, #0]
    movs	r1, #129
    movs	r2, #255
    bl	SendCardToGraveyard
    bl	ProcessCardActions
    ldr	r0, =DuelState
    ldr	r1, [r0, #28]
    lsl	r1, r1, #15
    lsr	r1, r1, #24
    movs	r0, #0
    movs	r2, #1
    movs	r3, #1
    bl	RecordSpecialSummonAskPosition
    movs	r0, #0
    bl	PayForChainEnergy
    b	.L_skip_87
    .ltorg
.L_skip_86:
    ldr	r0, =DuelState
    ldr	r1, [r0, #28]
    lsl	r1, r1, #15
    lsr	r1, r1, #24
    ldr	r0, =Duelist
    ldr	r2, =0x0000566C
    add	r0, r0, r2
    movs	r2, #255
    lsl	r2, r2, #16
    ldrh	r0, [r0, #0]
    orr	r2, r0
    movs	r0, #0
    ldr	r3, [sp, #256]
    bl	RecordNormalSummon
.L_skip_87:
    ldr	r1, =Duelist
    ldr	r0, =0x00005669
    add	r1, r1, r0
    b	.L_F_08077F48
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_F_08077F44:
    ldr	r0, =0x00005669
    add	r1, r5, r0
.L_F_08077F48:
    movs	r0, #2
    neg	r0, r0
    ldrb	r2, [r1, #0]
    and	r0, r2
    strb	r0, [r1, #0]
.L_F_08077F52:
    add	sp, #260
    pop	{r3, r4, r5}
    mov	r8, r3
    mov	r9, r4
    mov	sl, r5
    pop	{r4, r5, r6, r7}
    pop	{r0}
    bx	r0
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
