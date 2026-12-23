.file "_F_0806EA1C.S"
.thumb
F_0806EA1C:
    push	{r4, r5, r6, r7, lr}
    sub	sp, #8
    add	r4, r0, #0
    add	r5, r1, #0
    ldr	r3, =Duelist
    movs	r0, #127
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
    add	r7, r1, r3
    ldrh	r1, [r7, #36]
    lsl	r0, r1, #17
    lsr	r6, r0, #17
    ldr	r1, =card_stats
    lsl	r0, r6, #2
    add	r0, r0, r1
    ldr	r1, [r0, #0]
    movs	r0, #248
    lsl	r0, r0, #17
    and	r0, r1
    lsr	r0, r0, #20
    cmp	r0, #20
    bls	.L_skip
    b	.L_skip_2
.L_skip:
    movs	r0, #192
    lsl	r0, r0, #12
    and	r1, r0
    lsr	r0, r1, #18
    cmp	r0, #3
    bne	.L_skip_3
    b	.L_skip_2
.L_skip_3:
    cmp	r0, #2
    bne	.L_skip_4
    b	.L_skip_2
.L_skip_4:
    add	r0, r4, #0
    bl	CanPlayerSpecialSummon
    lsl	r0, r0, #16
    cmp	r0, #0
    bne	.L_skip_5
    b	.L_skip_2
.L_skip_5:
    add	r0, r4, #0
    add	r1, r5, #0
    movs	r2, #0
    bl	CanPayLifePoints
    cmp	r0, #0
    bne	.L_skip_6
    b	.L_skip_2
.L_skip_6:
    add	r0, r6, #0
    bl	GetToonClass
    cmp	r0, #1
    blt	.L_skip_7
    cmp	r0, #2
    ble	.L_skip_8
    cmp	r0, #3
    bne	.L_skip_9
    b	.L_skip_2
.L_skip_9:
    b	.L_skip_7
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_8:
    ldr	r0, =0x000012BE
    movs	r1, #135
    lsl	r1, r1, #1
    str	r1, [sp, #0]
    movs	r1, #1
    str	r1, [sp, #4]
    movs	r1, #255
    movs	r2, #3
    movs	r3, #32
    bl	CountCardInZones
    cmp	r0, #0
    bne	.L_skip_10
    b	.L_skip_2
.L_skip_10:
    add	r0, r7, #0
    add	r0, #49
    ldrb	r0, [r0, #0]
    lsl	r0, r0, #28
    lsr	r0, r0, #28
    cmp	r0, #0
    blt	.L_skip_11
    cmp	r0, #4
    ble	.L_skip_12
    cmp	r0, #6
    bgt	.L_skip_11
    add	r0, r4, #0
    movs	r1, #255
    movs	r2, #3
    movs	r3, #255
    bl	CountOtherTributableMonsters
    cmp	r0, #0
    bgt	.L_skip_13
    b	.L_skip_2
.L_skip_13:
    movs	r0, #1
    b	.L_skip_14
    .ltorg
.L_skip_12:
    add	r0, r4, #0
    bl	CountEmptyFieldSlots
.L_loop_2:
    cmp	r0, #0
    bgt	.L_skip_13
    b	.L_skip_2
.L_skip_11:
    add	r0, r4, #0
    movs	r1, #255
    movs	r2, #3
    movs	r3, #255
.L_loop:
    bl	CountOtherTributableMonsters
    cmp	r0, #1
    bgt	.L_skip_13
    b	.L_skip_2
.L_skip_7:
    ldr	r0, =card_number_to_id
    lsl	r1, r6, #1
    add	r1, r1, r0
    ldrh	r1, [r1, #0]
    ldr	r0, =CARD_CHAOS_SORCERER
    cmp	r1, r0
    ble	.L_skip_15
    b	.L_skip_16
.L_skip_15:
    sub	r0, #4
    cmp	r1, r0
    blt	.L_skip_17
    b	.L_skip_18
.L_skip_17:
    ldr	r0, =CARD_GRADIUS_OPTION
    cmp	r1, r0
    bne	.L_skip_19
    b	.L_skip_20
.L_skip_19:
    cmp	r1, r0
    bgt	.L_skip_21
    ldr	r0, =CARD_VALKYRION_THE_MAGNA_WARRIOR
    cmp	r1, r0
    bne	.L_skip_22
    b	.L_skip_23
.L_skip_22:
    cmp	r1, r0
    bgt	.L_skip_24
    ldr	r0, =CARD_LA_JINN_THE_MYSTICAL_GENIE_OF_THE_LAMP
    cmp	r1, r0
    bne	.L_skip_25
    b	.L_skip_26
.L_skip_25:
    cmp	r1, r0
    bgt	.L_skip_27
    ldr	r0, =CARD_HARPIE_LADY_SISTERS
    cmp	r1, r0
    bne	.L_skip_28
    b	.L_skip_2
.L_skip_28:
    ldr	r0, =0x00001117
    b	.L_skip_2
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_27:
    ldr	r0, =CARD_METALZOA
    cmp	r1, r0
    bne	.L_skip_29
    b	.L_skip_2
.L_skip_29:
    ldr	r0, =0x0000128C
    b	.L_skip_2
    .ltorg
.L_skip_24:
    ldr	r0, =CARD_GARUDA_THE_WIND_SPIRIT
    cmp	r1, r0
    bgt	.L_skip_30
    sub	r0, #4
    cmp	r1, r0
    blt	.L_skip_31
    b	.L_skip_18
.L_skip_31:
    sub	r0, #29
    cmp	r1, r0
    bne	.L_skip_32
    b	.L_skip_18
.L_skip_32:
    add	r0, #8
    b	.L_skip_2
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_30:
    ldr	r0, =CARD_GILASAURUS
    cmp	r1, r0
    beq	.L_skip_12
    b	.L_skip_2
    .ltorg
.L_skip_21:
    ldr	r0, =CARD_F_G_D
    cmp	r1, r0
    bgt	.L_skip_33
    sub	r0, #1
    cmp	r1, r0
    blt	.L_skip_34
    b	.L_skip_2
.L_skip_34:
    sub	r0, #87
    cmp	r1, r0
    bne	.L_skip_35
    b	.L_skip_2
.L_skip_35:
    cmp	r1, r0
    bgt	.L_skip_36
    sub	r0, #32
    b	.L_skip_2
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_36:
    ldr	r0, =CARD_LAVA_GOLEM
    cmp	r1, r0
    bne	.L_skip_37
    b	.L_skip_38
.L_skip_37:
    b	.L_skip_2
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_33:
    ldr	r0, =CARD_EXODIA_NECROSS
    cmp	r1, r0
    bgt	.L_skip_39
    sub	r0, #2
    cmp	r1, r0
    blt	.L_skip_40
    b	.L_skip_2
.L_skip_40:
    sub	r0, #71
    b	.L_skip_2
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_39:
    ldr	r0, =CARD_DARK_MAGICIAN_KNIGHT
    cmp	r1, r0
    bne	.L_skip_41
    b	.L_skip_2
.L_skip_41:
    add	r0, #24
    b	.L_skip_2
    .ltorg
.L_skip_16:
    ldr	r0, =CARD_RED_EYES_DARKNESS_DRAGON
    cmp	r1, r0
    bne	.L_skip_42
    b	.L_skip_43
.L_skip_42:
    cmp	r1, r0
    bgt	.L_skip_44
    ldr	r0, =CARD_ARCHLORD_ZERATO
    cmp	r1, r0
    bne	.L_skip_45
    b	.L_skip_46
.L_skip_45:
    cmp	r1, r0
    bgt	.L_skip_47
    sub	r0, #108
    cmp	r1, r0
    bne	.L_skip_48
    b	.L_skip_2
.L_skip_48:
    cmp	r1, r0
    bgt	.L_skip_49
    sub	r0, #33
    cmp	r1, r0
    bne	.L_skip_50
    b	.L_skip_18
.L_skip_50:
    add	r0, #25
    cmp	r1, r0
    bne	.L_skip_51
    b	.L_skip_18
.L_skip_51:
    b	.L_skip_2
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_49:
    ldr	r0, =CARD_ORD_5925
    cmp	r1, r0
    bne	.L_skip_52
    b	.L_skip_2
.L_skip_52:
    add	r0, #4
    b	.L_skip_2
    .ltorg
.L_skip_47:
    ldr	r0, =CARD_SPHINX_TELEIA
    cmp	r1, r0
    bgt	.L_skip_53
    sub	r0, #1
    cmp	r1, r0
    blt	.L_skip_54
    b	.L_skip_55
.L_skip_54:
    sub	r0, #63
    b	.L_skip_2
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_53:
    ldr	r0, =CARD_THEINEN_THE_GREAT_SPHINX
    cmp	r1, r0
    bne	.L_skip_56
    b	.L_skip_2
.L_skip_56:
    add	r0, #61
    cmp	r1, r0
    bne	.L_skip_57
    b	.L_skip_58
.L_skip_57:
    b	.L_skip_2
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_44:
    ldr	r0, =CARD_ELEMENTAL_HERO_THUNDER_GIANT
    cmp	r1, r0
    bgt	.L_skip_59
    sub	r0, #1
    cmp	r1, r0
    blt	.L_skip_60
    b	.L_skip_2
.L_skip_60:
    sub	r0, #20
    cmp	r1, r0
    bne	.L_skip_61
    b	.L_skip_62
.L_skip_61:
    cmp	r1, r0
    bgt	.L_skip_63
    sub	r0, #8
    cmp	r1, r0
    ble	.L_skip_64
    b	.L_skip_2
.L_skip_64:
    sub	r0, #1
    b	.L_skip_2
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_63:
    ldr	r0, =CARD_MASTER_MONK
    cmp	r1, r0
    bne	.L_skip_65
    b	.L_skip_66
.L_skip_65:
    b	.L_skip_2
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_59:
    ldr	r0, =CARD_CYBER_DRAGON
    cmp	r1, r0
    bne	.L_skip_67
    b	.L_skip_68
.L_skip_67:
    cmp	r1, r0
    bgt	.L_skip_69
    sub	r0, #22
    cmp	r1, r0
    bne	.L_skip_70
    b	.L_skip_2
.L_skip_70:
    add	r0, #8
    cmp	r1, r0
    bne	.L_skip_71
    b	.L_skip_72
.L_skip_71:
    b	.L_skip_2
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_69:
    ldr	r0, =CARD_ELEMENTAL_HERO_BUBBLEMAN
    cmp	r1, r0
    bne	.L_skip_73
    b	.L_skip_74
.L_skip_73:
    add	r0, #74
    b	.L_skip_2
    .ltorg
.L_skip_26:
    ldr	r0, =0x00001476
    movs	r2, #128
    lsl	r2, r2, #9
    lsl	r2, r4
    lsr	r2, r2, #16
    movs	r1, #14
    str	r1, [sp, #0]
    movs	r1, #0
    str	r1, [sp, #4]
    movs	r1, #255
    movs	r3, #1
    bl	CountCardInZones
    cmp	r0, #0
    bgt	.L_skip_75
    b	.L_skip_2
.L_skip_75:
    add	r0, r4, #0
    bl	CountEmptyFieldSlots
    cmp	r0, #0
    bne	.L_skip_76
    b	.L_skip_2
.L_skip_76:
    b	.L_skip_13
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_23:
    add	r0, r4, #0
    add	r1, r5, #0
    bl	CanTributeMagnetWarriors
    b	.L_skip_77
.L_skip_20:
    add	r0, r4, #0
    bl	CountEmptyFieldSlots
    cmp	r0, #0
    bne	.L_skip_78
    b	.L_skip_2
.L_skip_78:
    ldr	r0, =0x00001414
    movs	r3, #1
    add	r2, r3, #0
    lsl	r2, r4
    lsl	r2, r2, #16
    lsr	r2, r2, #16
    movs	r1, #14
    str	r1, [sp, #0]
    str	r3, [sp, #4]
    movs	r1, #255
    bl	CountCardInZones
    b	.L_skip_77
    .ltorg
.L_skip_18:
    add	r0, r4, #0
    bl	CountEmptyFieldSlots
    cmp	r0, #0
    bne	.L_skip_79
    b	.L_skip_2
.L_skip_79:
    add	r0, r4, #0
    add	r1, r6, #0
    bl	CanAiSummonByBanishing
    b	.L_skip_77
.L_skip_38:
    ldr	r1, =Duelist
    ldr	r0, =DUELIST_SIZE
    mul	r0, r4
    add	r0, r0, r1
    ldr	r1, =0x00002AA5
    add	r0, r0, r1
    ldrb	r0, [r0, #0]
    lsl	r0, r0, #29
    cmp	r0, #0
    bge	.L_skip_80
    b	.L_skip_2
.L_skip_80:
    movs	r0, #1
    sub	r0, r0, r4
    lsl	r3, r5, #16
    lsr	r3, r3, #16
    movs	r1, #255
    movs	r2, #2
    b	.L_loop
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_46:
    add	r0, r4, #0
    bl	F_0806E39C
    b	.L_skip_77
.L_skip_55:
    movs	r2, #250
    lsl	r2, r2, #1
    add	r0, r4, #0
    add	r1, r5, #0
    bl	CanPayLifePoints
    cmp	r0, #0
    beq	.L_skip_2
    add	r0, r4, #0
    bl	CountEmptyFieldSlots
    cmp	r0, #0
    beq	.L_skip_2
    ldr	r0, =CARD_PYRAMID_OF_LIGHT
    movs	r1, #14
    str	r1, [sp, #0]
    movs	r1, #1
    str	r1, [sp, #4]
    movs	r1, #255
    movs	r2, #3
    movs	r3, #32
    bl	CountCardInZones
    b	.L_skip_77
    .ltorg
.L_skip_58:
    add	r0, r4, #0
    bl	CountEmptyFieldSlots
    cmp	r0, #0
    beq	.L_skip_2
    ldr	r2, =Duelist
    ldr	r0, =DUELIST_SIZE
    add	r1, r4, #0
    mul	r1, r0
    add	r1, r1, r2
    ldrb	r0, [r1, #27]
    lsr	r2, r0, #7
    movs	r0, #63
    ldrb	r1, [r1, #28]
    and	r0, r1
    lsl	r0, r0, #1
    orr	r0, r2
    cmp	r0, #1
    bls	.L_skip_2
    add	r0, r4, #0
    bl	CountMonsters
    cmp	r0, #4
    bgt	.L_skip_81
    b	.L_skip_13
.L_skip_81:
    b	.L_skip_2
    .ltorg
.L_skip_43:
    add	r0, r4, #0
    bl	CanTributeRedEyesBDragon
    b	.L_skip_77
.L_skip_62:
    add	r0, r4, #0
    bl	F_0806E4C0
    b	.L_skip_77
.L_skip_66:
    add	r0, r4, #0
    bl	CanTributeMonkFighter
    b	.L_skip_77
.L_skip_72:
    add	r0, r4, #0
    bl	F_0806E5B4
.L_skip_77:
    lsl	r0, r0, #16
    lsr	r0, r0, #16
    b	.L_skip_14
.L_skip_68:
    add	r0, r4, #0
    bl	CountMonsters
    cmp	r0, #0
    bne	.L_skip_2
    movs	r0, #1
    sub	r0, r0, r4
    bl	CountMonsters
    b	.L_loop_2
.L_skip_74:
    add	r0, r4, #0
    bl	CountEmptyFieldSlots
    cmp	r0, #0
    beq	.L_skip_2
    ldr	r6, =Duelist
    movs	r2, #127
    add	r0, r5, #0
    and	r0, r2
    lsl	r1, r0, #2
    add	r1, r1, r0
    lsl	r1, r1, #4
    movs	r3, #128
    and	r5, r3
    asr	r0, r5, #7
    ldr	r4, =DUELIST_SIZE
    mul	r0, r4
    add	r1, r1, r0
    add	r1, r1, r6
    ldr	r0, [r1, #48]
    lsl	r1, r0, #12
    lsr	r0, r1, #24
    and	r2, r0
    cmp	r2, #15
    bne	.L_skip_2
    add	r1, r0, #0
    add	r0, r3, #0
    and	r0, r1
    lsl	r0, r0, #16
    lsr	r0, r0, #23
    add	r1, r0, #0
    mul	r1, r4
    add	r1, r1, r6
    ldrb	r0, [r1, #27]
    lsr	r2, r0, #7
    movs	r0, #63
    ldrb	r1, [r1, #28]
    and	r0, r1
    lsl	r0, r0, #1
    orr	r0, r2
    cmp	r0, #1
    bne	.L_skip_2
    b	.L_skip_13
.L_skip_2:
    movs	r0, #0
.L_skip_14:
    add	sp, #8
    pop	{r4, r5, r6, r7}
    pop	{r1}
    bx	r1
    .ltorg
