.file "canTargetEquip.S"
.thumb
CanTargetEquip:
    push	{r4, r5, r6, r7, lr}
    mov	r7, sl
    mov	r6, r9
    mov	r5, r8
    push	{r5, r6, r7}
    sub	sp, #8
    mov	ip, r0
    lsl	r1, r1, #16
    lsr	r5, r1, #16
    ldrh	r0, [r0, #0]
    lsl	r3, r0, #23
    lsr	r1, r3, #24
    movs	r4, #127
    add	r0, r4, #0
    and	r0, r1
    lsl	r1, r0, #2
    add	r1, r1, r0
    lsl	r1, r1, #4
    lsr	r3, r3, #24
    movs	r2, #128
    add	r0, r2, #0
    and	r0, r3
    lsl	r0, r0, #16
    lsr	r0, r0, #23
    ldr	r3, =PLAYER_DUEL_DATA_SIZE
    mov	sl, r3
    mov	r3, sl
    mul	r3, r0
    add	r0, r3, #0
    add	r1, r1, r0
    ldr	r0, =PlayerDuelData
    add	r1, r1, r0
    ldrh	r1, [r1, #36]
    lsl	r0, r1, #17
    lsr	r0, r0, #17
    str	r0, [sp, #0]
    add	r3, r5, #0
    and	r3, r4
    lsl	r0, r3, #2
    add	r0, r0, r3
    lsl	r0, r0, #4
    mov	r8, r0
    add	r0, r5, #0
    and	r0, r2
    lsl	r0, r0, #16
    lsr	r1, r0, #16
    mov	r9, r1
    lsr	r0, r0, #23
    mov	r1, sl
    mul	r1, r0
    add	r0, r1, #0
    add	r0, r8
    str	r0, [sp, #4]
    ldr	r1, =PlayerDuelData
    add	r6, r0, r1
    ldrh	r1, [r6, #36]
    lsl	r0, r1, #17
    lsr	r7, r0, #17
    ldr	r0, [r6, #48]
    lsl	r0, r0, #12
    lsr	r1, r0, #24
    and	r2, r1
    lsl	r2, r2, #16
    lsr	r2, r2, #23
    add	r0, r1, #0
    and	r4, r0
    cmp	r4, #0
    beq	.L_skip
    bl	F_08029F70
.L_skip:
    add	r0, r6, #0
    add	r0, #51
    ldrb	r0, [r0, #0]
    lsl	r0, r0, #27
    cmp	r0, #0
    blt	.L_skip_2
    bl	F_08029F70
.L_skip_2:
    ldr	r4, =card_number_to_id
    ldr	r1, [sp, #0]
    lsl	r0, r1, #1
    add	r0, r0, r4
    ldrh	r1, [r0, #0]
    ldr	r0, =CARD_SWORD_OF_DEEP_SEATED
    cmp	r1, r0
    bne	.L_skip_3
    bl	.L_F_08029F68
.L_skip_3:
    cmp	r1, r0
    ble	.L_skip_4
    b	.L_skip_5
.L_skip_4:
    ldr	r0, =CARD_CYBER_SHIELD
    cmp	r1, r0
    bne	.L_skip_6
    b	.L_skip_7
.L_skip_6:
    cmp	r1, r0
    bgt	.L_skip_8
    sub	r0, #9
    cmp	r1, r0
    bne	.L_skip_9
    b	.L_skip_10
.L_skip_9:
    cmp	r1, r0
    bgt	.L_skip_11
    sub	r0, #5
    cmp	r1, r0
    bne	.L_skip_12
    b	.L_skip_13
.L_skip_12:
    cmp	r1, r0
    bgt	.L_skip_14
    sub	r0, #2
    cmp	r1, r0
    bne	.L_skip_15
    b	.L_skip_16
.L_skip_15:
    cmp	r1, r0
    ble	.L_skip_17
    b	.L_skip_18
.L_skip_17:
    sub	r0, #229
    cmp	r1, r0
    bne	.L_skip_19
    b	.L_skip_20
.L_skip_19:
    bl	F_08029F70
    .ltorg
.L_skip_14:
    ldr	r0, =CARD_INSECT_ARMOR_WITH_LASER_CANNON
    cmp	r1, r0
    ble	.L_skip_21
    b	.L_skip_22
.L_skip_21:
    sub	r0, #1
    cmp	r1, r0
    blt	.L_skip_23
    b	.L_skip_24
.L_skip_23:
    bl	.L_F_08029F68
    .ltorg
.L_skip_11:
    ldr	r0, =CARD_SILVER_BOW_AND_ARROW
    cmp	r1, r0
    bne	.L_skip_25
    b	.L_skip_26
.L_skip_25:
    cmp	r1, r0
    bgt	.L_skip_27
    sub	r0, #2
    cmp	r1, r0
    bne	.L_skip_28
    b	.L_skip_29
.L_skip_28:
    cmp	r1, r0
    ble	.L_skip_30
    b	.L_F_08029F68
.L_skip_30:
    add	r0, r5, #0
    movs	r1, #3
    b	.L_skip_31
    .ltorg
.L_skip_27:
    ldr	r0, =CARD_DRAGON_TREASURE
    cmp	r1, r0
    bne	.L_skip_32
    b	.L_skip_33
.L_skip_32:
    cmp	r1, r0
    ble	.L_skip_34
    b	.L_skip_35
.L_skip_34:
    b	.L_F_08029F68
    .ltorg
.L_skip_8:
    ldr	r0, =CARD_POWER_OF_KAISHIN
    cmp	r1, r0
    bne	.L_skip_36
    b	.L_skip_37
.L_skip_36:
    cmp	r1, r0
    bgt	.L_skip_38
    sub	r0, #5
    cmp	r1, r0
    bne	.L_skip_39
    b	.L_skip_40
.L_skip_39:
    cmp	r1, r0
    bgt	.L_skip_41
    sub	r0, #2
    cmp	r1, r0
    bne	.L_skip_42
    b	.L_F_08029F68
.L_skip_42:
    cmp	r1, r0
    ble	.L_skip_43
    b	.L_skip_44
.L_skip_43:
    sub	r0, #2
    cmp	r1, r0
    bne	.L_skip_45
    b	.L_skip_46
.L_skip_45:
    b	F_08029F70
    .ltorg
.L_skip_41:
    ldr	r0, =CARD_MACHINE_CONVERSION_FACTORY
    cmp	r1, r0
    bne	.L_skip_47
    b	.L_skip_48
.L_skip_47:
    cmp	r1, r0
    bge	.L_skip_49
    b	.L_skip_50
.L_skip_49:
    add	r0, #1
    cmp	r1, r0
    bne	.L_skip_51
    b	.L_skip_52
.L_skip_51:
    add	r0, #1
    cmp	r1, r0
    bne	.L_skip_53
    b	.L_skip_54
.L_skip_53:
    b	F_08029F70
    .ltorg
.L_skip_38:
    ldr	r0, =CARD_METALMORPH
    cmp	r1, r0
    bgt	.L_skip_55
    sub	r0, #1
    cmp	r1, r0
    blt	.L_skip_56
    b	.L_F_08029F68
.L_skip_56:
    sub	r0, #5
    cmp	r1, r0
    bne	.L_skip_57
    b	.L_skip_58
.L_skip_57:
    cmp	r1, r0
    bgt	.L_skip_59
    sub	r0, #1
    b	.L_skip_60
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_59:
    ldr	r0, =CARD_SALAMANDRA
    cmp	r1, r0
    bne	.L_skip_61
    b	.L_skip_62
.L_skip_61:
    b	F_08029F70
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_55:
    ldr	r0, =0x000012C6
    cmp	r1, r0
    bne	.L_skip_63
    b	.L_skip_48
.L_skip_63:
    cmp	r1, r0
    bgt	.L_skip_64
    sub	r0, #132
    cmp	r1, r0
    bne	.L_skip_65
    b	.L_skip_22
.L_skip_65:
    b	F_08029F70
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_64:
    ldr	r0, =CARD_BURNING_SPEAR
    cmp	r1, r0
    bne	.L_skip_66
    b	.L_skip_62
.L_skip_66:
    add	r0, #1
    cmp	r1, r0
    bne	.L_skip_67
    b	.L_skip_68
.L_skip_67:
    b	F_08029F70
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_5:
    ldr	r0, =CARD_ORD_5279
    cmp	r1, r0
    bne	.L_skip_69
    b	.L_skip_16
.L_skip_69:
    cmp	r1, r0
    bgt	.L_skip_70
    sub	r0, #171
    cmp	r1, r0
    bgt	.L_skip_71
    sub	r0, #1
    cmp	r1, r0
    blt	.L_skip_72
    b	.L_F_08029F68
.L_skip_72:
    sub	r0, #217
    cmp	r1, r0
    bne	.L_skip_73
    b	.L_F_08029F68
.L_skip_73:
    cmp	r1, r0
    bgt	.L_skip_74
    sub	r0, #13
    cmp	r1, r0
    bge	.L_skip_75
    b	F_08029F70
.L_skip_75:
    add	r0, #1
    cmp	r1, r0
    bgt	.L_skip_76
    b	.L_skip_77
.L_skip_76:
    add	r0, #10
.L_skip_60:
    cmp	r1, r0
    bne	.L_skip_78
    b	.L_skip_79
.L_skip_78:
    b	F_08029F70
    .ltorg
.L_skip_74:
    ldr	r0, =CARD_PREMATURE_BURIAL
    cmp	r1, r0
    bne	.L_skip_80
    b	F_08029F70
.L_skip_80:
    cmp	r1, r0
    bgt	.L_skip_81
    sub	r0, #68
    cmp	r1, r0
    bne	.L_skip_82
    b	.L_skip_83
.L_skip_82:
    b	F_08029F70
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_81:
    ldr	r0, =CARD_ORD_5010
    cmp	r1, r0
    bne	.L_skip_84
    b	.L_skip_16
.L_skip_84:
    add	r0, #88
    b	.L_skip_85
    .ltorg
.L_skip_71:
    ldr	r0, =CARD_MAGE_POWER
    cmp	r1, r0
    bgt	.L_skip_86
    sub	r0, #2
    cmp	r1, r0
    blt	.L_skip_87
    b	.L_F_08029F68
.L_skip_87:
    sub	r0, #83
    cmp	r1, r0
    bne	.L_skip_88
    b	.L_F_08029F68
.L_skip_88:
    cmp	r1, r0
    bgt	.L_skip_89
    sub	r0, #18
    b	.L_skip_90
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_89:
    ldr	r0, =CARD_LIMITER_REMOVAL
    cmp	r1, r0
    bne	.L_skip_91
    b	.L_skip_92
.L_skip_91:
    b	F_08029F70
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_86:
    ldr	r0, =CARD_CYCLON_LASER
    cmp	r1, r0
    bne	.L_skip_93
    b	.L_skip_94
.L_skip_93:
    cmp	r1, r0
    bgt	.L_skip_95
    sub	r0, #47
    cmp	r1, r0
    bne	.L_skip_96
    b	.L_skip_97
.L_skip_96:
    b	F_08029F70
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_95:
    ldr	r0, =0x0000149D
    b	.L_skip_85
    .ltorg
.L_skip_70:
    ldr	r0, =CARD_ORD_5729
    cmp	r1, r0
    bgt	.L_skip_98
    sub	r0, #5
    cmp	r1, r0
    blt	.L_skip_99
    b	.L_F_08029F68
.L_skip_99:
    ldr	r0, =CARD_ORD_5389
    cmp	r1, r0
    bne	.L_skip_100
    b	.L_F_08029F68
.L_skip_100:
    cmp	r1, r0
    bgt	.L_skip_101
    sub	r0, #3
    cmp	r1, r0
    bne	.L_skip_102
    b	.L_F_08029F68
.L_skip_102:
    cmp	r1, r0
    bgt	.L_skip_103
    sub	r0, #29
    cmp	r1, r0
    bne	.L_skip_104
    b	.L_skip_26
.L_skip_104:
    b	F_08029F70
    .ltorg
.L_skip_103:
    ldr	r0, =0x0000150C
.L_skip_90:
    cmp	r1, r0
    beq	.L_skip_16
    b	F_08029F70
    .ltorg
.L_skip_101:
    ldr	r0, =CARD_DEMOTION
    cmp	r1, r0
    bne	.L_skip_105
    b	.L_skip_106
.L_skip_105:
    cmp	r1, r0
    bgt	.L_skip_107
    sub	r0, #69
    cmp	r1, r0
    bne	.L_skip_108
    b	.L_skip_109
.L_skip_108:
    b	F_08029F70
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_107:
    ldr	r0, =CARD_AUTONOMOUS_ACTION_UNIT
    cmp	r1, r0
    bne	.L_skip_110
    b	F_08029F70
.L_skip_110:
    add	r0, #63
    b	.L_skip_85
    .ltorg
.L_skip_98:
    ldr	r0, =CARD_FUSION_WEAPON
    cmp	r1, r0
    bne	.L_skip_111
    b	.L_skip_112
.L_skip_111:
    cmp	r1, r0
    bgt	.L_skip_113
    ldr	r0, =CARD_FUHMA_SHURIKEN
    cmp	r1, r0
    bne	.L_skip_114
    b	.L_skip_115
.L_skip_114:
    cmp	r1, r0
    bgt	.L_skip_116
    sub	r0, #105
.L_skip_85:
    cmp	r1, r0
    bne	.L_skip_117
    b	.L_F_08029F68
.L_skip_117:
    b	F_08029F70
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_116:
    ldr	r0, =CARD_ORD_5838
    cmp	r1, r0
    bne	.L_skip_118
    b	.L_skip_119
.L_skip_118:
    b	F_08029F70
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_113:
    ldr	r0, =CARD_RE_FUSION
    cmp	r1, r0
    bgt	.L_skip_120
    sub	r0, #1
    cmp	r1, r0
    blt	.L_skip_121
    b	F_08029F70
.L_skip_121:
    sub	r0, #133
    cmp	r1, r0
    bne	.L_skip_122
    b	.L_skip_123
.L_skip_122:
    b	F_08029F70
    .ltorg
.L_skip_120:
    ldr	r0, =CARD_LEGENDARY_BLACK_BELT
    cmp	r1, r0
    bne	.L_skip_124
    b	.L_skip_125
.L_skip_124:
    b	F_08029F70
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_16:
    movs	r3, #0
    movs	r0, #127
    and	r0, r5
    lsl	r1, r0, #2
    add	r1, r1, r0
    lsl	r1, r1, #4
    movs	r0, #128
    and	r0, r5
    lsl	r0, r0, #16
    lsr	r0, r0, #23
    ldr	r2, =PLAYER_DUEL_DATA_SIZE
    mul	r0, r2
    add	r1, r1, r0
    ldr	r2, =PlayerDuelData
    add	r1, r1, r2
    add	r1, #48
    ldrb	r1, [r1, #0]
    lsl	r0, r1, #27
    lsr	r0, r0, #27
    cmp	r0, #15
    beq	.L_skip_126
    b	.L_skip_127
.L_skip_126:
    b	.L_skip_128
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_24:
    movs	r1, #0
    mov	r3, r9
    lsr	r0, r3, #7
    mov	r4, sl
    mul	r4, r0
    add	r0, r4, #0
    add	r0, r8
    ldr	r2, =PlayerDuelData
    add	r0, r0, r2
    add	r0, #48
    ldrb	r0, [r0, #0]
    lsl	r0, r0, #27
    lsr	r0, r0, #27
    cmp	r0, #10
    beq	.L_skip_129
    b	.L_skip_130
.L_skip_129:
    b	.L_skip_131
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_48:
    movs	r3, #0
    movs	r0, #127
    and	r0, r5
    lsl	r1, r0, #2
    add	r1, r1, r0
    lsl	r1, r1, #4
    movs	r0, #128
    and	r0, r5
    lsl	r0, r0, #16
    lsr	r0, r0, #23
    ldr	r2, =PLAYER_DUEL_DATA_SIZE
    mul	r0, r2
    add	r1, r1, r0
    ldr	r4, =PlayerDuelData
    add	r1, r1, r4
    add	r1, #48
    ldrb	r1, [r1, #0]
    lsl	r0, r1, #27
    lsr	r0, r0, #27
    cmp	r0, #7
    beq	.L_skip_132
    b	.L_skip_127
.L_skip_132:
    b	.L_skip_128
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_77:
    add	r0, r6, #0
    add	r0, #48
    ldrb	r0, [r0, #0]
    lsl	r1, r0, #27
    lsr	r1, r1, #27
    movs	r0, #7
    eor	r1, r0
    neg	r0, r1
    orr	r0, r1
    lsr	r0, r0, #31
    .hword 0xE21D   @ b.n	0x8029f72
.L_skip_26:
    movs	r3, #0
    movs	r0, #127
    and	r0, r5
    lsl	r1, r0, #2
    add	r1, r1, r0
    lsl	r1, r1, #4
    movs	r0, #128
    and	r0, r5
    lsl	r0, r0, #16
    lsr	r0, r0, #23
    ldr	r2, =PLAYER_DUEL_DATA_SIZE
    mul	r0, r2
    add	r1, r1, r0
    ldr	r0, =PlayerDuelData
    add	r1, r1, r0
    add	r1, #48
    ldrb	r1, [r1, #0]
    lsl	r0, r1, #27
    lsr	r0, r0, #27
    cmp	r0, #17
    beq	.L_skip_133
    b	.L_skip_127
.L_skip_133:
    b	.L_skip_128
    .ltorg
.L_skip_52:
    movs	r3, #0
    movs	r0, #127
    and	r0, r5
    lsl	r1, r0, #2
    add	r1, r1, r0
    lsl	r1, r1, #4
    movs	r0, #128
    and	r0, r5
    lsl	r0, r0, #16
    lsr	r0, r0, #23
    ldr	r2, =PLAYER_DUEL_DATA_SIZE
    mul	r0, r2
    add	r1, r1, r0
    ldr	r2, =PlayerDuelData
    add	r1, r1, r2
    add	r1, #48
    ldrb	r1, [r1, #0]
    lsl	r0, r1, #27
    lsr	r0, r0, #27
    cmp	r0, #9
    bne	.L_skip_127
    b	.L_skip_128
    .ltorg
.L_skip_37:
    movs	r1, #0
    add	r0, r6, #0
    add	r0, #48
    ldrb	r0, [r0, #0]
    lsl	r0, r0, #27
    lsr	r0, r0, #27
    cmp	r0, #14
    beq	.L_skip_134
    b	.L_skip_130
.L_skip_134:
    b	.L_skip_131
.L_skip_35:
    movs	r1, #0
    mov	r3, r9
    lsr	r0, r3, #7
    mov	r4, sl
    mul	r4, r0
    add	r0, r4, #0
    add	r0, r8
    ldr	r2, =PlayerDuelData
    add	r0, r0, r2
    add	r0, #48
    ldrb	r0, [r0, #0]
    lsl	r0, r0, #27
    lsr	r0, r0, #27
    cmp	r0, #19
    beq	.L_skip_135
    b	.L_skip_130
.L_skip_135:
    b	.L_skip_131
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_40:
    movs	r1, #0
    add	r0, r6, #0
    add	r0, #48
    ldrb	r0, [r0, #0]
    lsl	r0, r0, #27
    lsr	r0, r0, #27
    cmp	r0, #18
    beq	.L_skip_136
    b	.L_skip_130
.L_skip_136:
    b	.L_skip_131
.L_skip_33:
    movs	r1, #0
    add	r0, r6, #0
    add	r0, #48
    ldrb	r0, [r0, #0]
    lsl	r0, r0, #27
    lsr	r0, r0, #27
    cmp	r0, #1
    beq	.L_skip_137
    b	.L_skip_130
.L_skip_137:
    b	.L_skip_131
.L_skip_54:
    movs	r3, #0
    movs	r0, #127
    and	r0, r5
    lsl	r1, r0, #2
    add	r1, r1, r0
    lsl	r1, r1, #4
    movs	r0, #128
    and	r0, r5
    lsl	r0, r0, #16
    lsr	r0, r0, #23
    ldr	r2, =PLAYER_DUEL_DATA_SIZE
    mul	r0, r2
    add	r1, r1, r0
    ldr	r4, =PlayerDuelData
    add	r1, r1, r4
    add	r1, #48
    ldrb	r1, [r1, #0]
    lsl	r0, r1, #27
    lsr	r0, r0, #27
    cmp	r0, #16
    bne	.L_skip_127
    b	.L_skip_128
    .ltorg
.L_skip_29:
    movs	r1, #0
    add	r0, r6, #0
    add	r0, #48
    ldrb	r0, [r0, #0]
    lsl	r0, r0, #27
    lsr	r0, r0, #27
    cmp	r0, #13
    beq	.L_skip_138
    b	.L_skip_130
.L_skip_138:
    b	.L_skip_131
.L_skip_46:
    movs	r3, #0
    movs	r0, #127
    and	r0, r5
    lsl	r1, r0, #2
    add	r1, r1, r0
    lsl	r1, r1, #4
    movs	r0, #128
    and	r0, r5
    lsl	r0, r0, #16
    lsr	r0, r0, #23
    ldr	r2, =PLAYER_DUEL_DATA_SIZE
    mul	r0, r2
    add	r1, r1, r0
    ldr	r0, =PlayerDuelData
    add	r1, r1, r0
    add	r1, #48
    ldrb	r1, [r1, #0]
    lsl	r0, r1, #27
    lsr	r0, r0, #27
    cmp	r0, #12
    bne	.L_skip_127
.L_skip_128:
    movs	r3, #1
.L_skip_127:
    add	r0, r3, #0
    .hword 0xE17A   @ b.n	0x8029f72
    .ltorg
.L_skip_44:
    movs	r1, #0
    mov	r2, r9
    lsr	r0, r2, #7
    mov	r3, sl
    mul	r3, r0
    add	r0, r3, #0
    add	r0, r8
    ldr	r4, =PlayerDuelData
    add	r0, r0, r4
    add	r0, #48
    ldrb	r0, [r0, #0]
    lsl	r0, r0, #27
    lsr	r0, r0, #27
    cmp	r0, #2
    beq	.L_skip_139
    b	.L_skip_130
.L_skip_139:
    b	.L_skip_131
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_10:
    movs	r1, #0
    add	r0, r6, #0
    add	r0, #48
    ldrb	r0, [r0, #0]
    lsl	r0, r0, #27
    lsr	r0, r0, #27
    cmp	r0, #11
    beq	.L_skip_140
    b	.L_skip_130
.L_skip_140:
    b	.L_skip_131
.L_skip_13:
    movs	r1, #0
    add	r0, r6, #0
    add	r0, #48
    ldrb	r0, [r0, #0]
    lsl	r0, r0, #27
    lsr	r0, r0, #27
    cmp	r0, #3
    beq	.L_skip_141
    b	.L_skip_130
.L_skip_141:
    b	.L_skip_131
.L_skip_119:
    mov	r1, r9
    lsr	r0, r1, #7
    mov	r2, sl
    mul	r2, r0
    add	r0, r2, #0
    add	r0, r8
    ldr	r3, =PlayerDuelData
    add	r0, r0, r3
    add	r0, #48
    ldrb	r0, [r0, #0]
    lsl	r0, r0, #27
    lsr	r0, r0, #27
    cmp	r0, #12
    ble	.L_skip_142
    b	F_08029F70
.L_skip_142:
    cmp	r0, #11
    blt	.L_skip_143
    b	.L_F_08029F68
.L_skip_143:
    b	F_08029F70
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_50:
    add	r0, r5, #0
    movs	r1, #5
    b	.L_skip_31
.L_skip_62:
    add	r0, r5, #0
    movs	r1, #4
    b	.L_skip_31
.L_skip_22:
    add	r0, r5, #0
    movs	r1, #1
    b	.L_skip_31
.L_skip_68:
    add	r0, r5, #0
    movs	r1, #6
    b	.L_skip_31
.L_skip_18:
    add	r0, r5, #0
    movs	r1, #2
.L_skip_31:
    bl	F_0800DDC0
    lsl	r0, r0, #16
    lsr	r0, r0, #16
    .hword 0xE125   @ b.n	0x8029f72
.L_skip_20:
    movs	r0, #127
    and	r0, r5
    sub	r0, #100
    lsl	r0, r0, #16
    lsr	r0, r0, #16
    cmp	r0, #26
    bhi	.L_skip_144
    b	F_08029F70
.L_skip_144:
    lsl	r0, r7, #1
    ldr	r4, =card_number_to_id
    add	r0, r0, r4
    ldr	r1, =0x000010BC
    ldrh	r0, [r0, #0]
    cmp	r0, r1
    beq	.L_skip_145
    b	F_08029F70
.L_skip_145:
    mov	r1, ip
    ldrb	r1, [r1, #0]
    lsl	r0, r1, #31
.L_loop_3:
    lsr	r0, r0, #31
    cmp	r0, r2
    beq	.L_skip_146
    b	F_08029F70
.L_skip_146:
    b	.L_F_08029F68
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_7:
    add	r0, r3, #0
    sub	r0, #100
    lsl	r0, r0, #16
    lsr	r0, r0, #16
    cmp	r0, #26
    bhi	.L_skip_147
    b	F_08029F70
.L_skip_147:
    lsl	r0, r7, #1
    add	r0, r0, r4
    ldrh	r1, [r0, #0]
    ldr	r0, =CARD_CYBER_HARPIE_LADY
    cmp	r1, r0
    bne	.L_skip_148
    b	.L_F_08029F68
.L_skip_148:
    cmp	r1, r0
    bgt	.L_skip_149
    ldr	r0, =CARD_HARPIE_LADY_SISTERS
    cmp	r1, r0
    ble	.L_skip_150
    b	F_08029F70
.L_skip_150:
    sub	r0, #1
    b	.L_skip_151
    .ltorg
.L_skip_149:
    ldr	r0, =CARD_HARPIE_LADY_3
    cmp	r1, r0
    ble	.L_skip_152
    b	F_08029F70
.L_skip_152:
    sub	r0, #2
.L_skip_151:
    cmp	r1, r0
    blt	.L_skip_153
    b	.L_F_08029F68
.L_skip_153:
    b	F_08029F70
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_58:
    add	r0, r3, #0
    sub	r0, #100
    lsl	r0, r0, #16
    lsr	r0, r0, #16
    cmp	r0, #26
    bhi	.L_skip_154
    b	F_08029F70
.L_skip_154:
    lsl	r0, r7, #1
    add	r0, r0, r4
    ldr	r1, =0x00001114
.L_loop:
    ldrh	r0, [r0, #0]
    cmp	r0, r1
    bne	.L_skip_155
    b	.L_F_08029F68
.L_skip_155:
    b	F_08029F70
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_97:
    add	r0, r3, #0
    sub	r0, #100
    lsl	r0, r0, #16
    lsr	r0, r0, #16
    cmp	r0, #26
    bhi	.L_skip_156
    b	F_08029F70
.L_skip_156:
    lsl	r0, r7, #1
    add	r0, r0, r4
    ldrh	r1, [r0, #0]
    ldr	r0, =CARD_DARK_MAGICIAN_GIRL
    cmp	r1, r0
    bne	.L_skip_157
    b	.L_F_08029F68
.L_skip_157:
    cmp	r1, r0
    bgt	.L_skip_158
    ldr	r0, =0x00000FC9
    b	.L_skip_85
    .ltorg
.L_skip_158:
    ldr	r0, =0x0000142D
    b	.L_skip_85
    .ltorg
.L_skip_94:
    add	r0, r3, #0
    sub	r0, #100
    lsl	r0, r0, #16
    lsr	r0, r0, #16
    cmp	r0, #26
    bhi	.L_skip_159
    b	F_08029F70
.L_skip_159:
    lsl	r0, r7, #1
    add	r0, r0, r4
    ldr	r1, =0x00001414
    b	.L_loop
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_115:
    add	r0, r3, #0
    sub	r0, #100
    lsl	r0, r0, #16
    lsr	r0, r0, #16
    cmp	r0, #26
    bhi	.L_skip_160
    b	F_08029F70
.L_skip_160:
    lsl	r0, r7, #1
    add	r0, r0, r4
    ldrh	r1, [r0, #0]
    ldr	r0, =0x000016B9
    cmp	r1, r0
    bgt	.L_skip_161
    sub	r0, #1
    cmp	r1, r0
    blt	.L_skip_162
    b	.L_F_08029F68
.L_skip_162:
    ldr	r0, =0x0000117B
    b	.L_skip_85
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_161:
    ldr	r0, =CARD_NINJA_GRANDMASTER_SASUKE
    cmp	r1, r0
    bne	.L_skip_163
    b	.L_F_08029F68
.L_skip_163:
    cmp	r1, r0
    bgt	.L_skip_164
    sub	r0, #139
    b	.L_skip_85
    .ltorg
.L_skip_164:
    ldr	r0, =0x000018BE
    b	.L_skip_85
    .ltorg
.L_skip_112:
    add	r0, r3, #0
    sub	r0, #100
    lsl	r0, r0, #16
    lsr	r0, r0, #16
    cmp	r0, #26
    bhi	.L_skip_165
    b	F_08029F70
.L_skip_165:
    add	r0, r7, #0
    bl	F_080DD52C
    cmp	r0, #0
    .hword 0xD075   @ beq.n	0x8029f70
    add	r0, r6, #0
.L_loop_2:
    add	r0, #49
    ldrb	r0, [r0, #0]
    lsl	r0, r0, #28
    lsr	r0, r0, #28
    cmp	r0, #6
    bls	.L_F_08029F68
    b	F_08029F70
.L_skip_123:
    add	r0, r3, #0
    sub	r0, #100
    lsl	r0, r0, #16
    lsr	r0, r0, #16
    cmp	r0, #26
    .hword 0xD967   @ bls.n	0x8029f70
    add	r0, r7, #0
    bl	F_080DD55C
    cmp	r0, #0
    .hword 0xD062   @ beq.n	0x8029f70
    mov	r2, r9
    lsr	r0, r2, #7
    mov	r3, sl
    mul	r3, r0
    add	r0, r3, #0
    add	r0, r8
    ldr	r4, =PlayerDuelData
    add	r0, r0, r4
    b	.L_loop_2
    .ltorg
.L_skip_125:
    add	r0, r3, #0
    sub	r0, #100
    lsl	r0, r0, #16
    lsr	r0, r0, #16
    cmp	r0, #26
    .hword 0xD951   @ bls.n	0x8029f70
    mov	r1, ip
    ldrb	r1, [r1, #0]
    lsl	r0, r1, #31
    lsr	r0, r0, #31
    cmp	r2, r0
    .hword 0xD14B   @ bne.n	0x8029f70
    lsl	r0, r7, #1
    add	r0, r0, r4
    ldrh	r1, [r0, #0]
    ldr	r0, =CARD_CHU_SKE_THE_MOUSE_FIGHTER
    cmp	r1, r0
    beq	.L_F_08029F68
    cmp	r1, r0
    .hword 0xDB43   @ blt.n	0x8029f70
    add	r0, #95
    cmp	r1, r0
    .hword 0xDC40   @ bgt.n	0x8029f70
    sub	r0, #1
    b	.L_skip_151
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_79:
    movs	r1, #0
    mov	r3, ip
    ldrb	r3, [r3, #0]
    lsl	r0, r3, #31
    lsr	r0, r0, #31
    cmp	r0, r2
    bne	.L_skip_130
.L_skip_131:
    movs	r1, #1
.L_skip_130:
    add	r0, r1, #0
    .hword 0xE032   @ b.n	0x8029f72
.L_skip_92:
    add	r0, r6, #0
    add	r0, #48
    ldrb	r0, [r0, #0]
    lsl	r0, r0, #27
    lsr	r0, r0, #27
    cmp	r0, #7
    .hword 0xD12A   @ bne.n	0x8029f70
    mov	r4, ip
    ldrb	r4, [r4, #0]
    lsl	r0, r4, #31
    b	.L_loop_3
.L_skip_106:
    add	r0, r6, #0
    add	r0, #49
    ldrb	r0, [r0, #0]
    lsl	r0, r0, #28
    lsr	r0, r0, #28
    cmp	r0, #1
    .hword 0xD91F   @ bls.n	0x8029f70
    b	.L_F_08029F68
.L_skip_109:
    movs	r2, #0
    ldr	r0, =PlayerDuelData
    add	r0, #40
    ldr	r1, [sp, #4]
    add	r0, r1, r0
    ldr	r1, [r0, #0]
    movs	r0, #250
    lsl	r0, r0, #2
    cmp	r1, r0
    bhi	.L_skip_166
    movs	r2, #1
.L_skip_166:
    add	r0, r2, #0
    .hword 0xE012   @ b.n	0x8029f72
    .ltorg
.L_skip_83:
    mov	r3, ip
    ldrb	r3, [r3, #0]
    lsl	r0, r3, #31
    lsr	r0, r0, #31
    cmp	r0, r2
    .hword 0xD009   @ beq.n	0x8029f70
    lsl	r0, r7, #1
    add	r0, r0, r4
    ldr	r1, =CARD_MATAZA_THE_ZAPPER
    ldrh	r0, [r0, #0]
    cmp	r0, r1
    .hword 0xD003   @ beq.n	0x8029f70
.L_F_08029F68:
    movs	r0, #1
    .hword 0xE002   @ b.n	0x8029f72
    .ltorg
