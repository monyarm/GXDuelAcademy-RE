.file "_F_0805AEB0.S"
.thumb
F_0805AEB0:
    push	{r4, r5, r6, r7, lr}
    mov	r7, sl
    mov	r6, r9
    mov	r5, r8
    push	{r5, r6, r7}
    sub	sp, #156
    mov	r8, r0
    mov	sl, r2
    lsl	r1, r1, #16
    lsr	r4, r1, #16
    movs	r0, #0
    str	r0, [sp, #128]
    movs	r1, #1
    str	r1, [sp, #132]
    movs	r0, #6
    movs	r1, #0
    bl	ClearZoneEffects
    ldr	r0, =CARD_KING_S_KNIGHT
    cmp	r4, r0
    bne	.L_skip
    bl	.L_F_0805E17C
.L_skip:
    cmp	r4, r0
    ble	.L_skip_2
    b	.L_skip_3
.L_skip_2:
    ldr	r0, =CARD_ORD_4985
    cmp	r4, r0
    bne	.L_skip_4
    bl	.L_F_0805C4D8
.L_skip_4:
    cmp	r4, r0
    ble	.L_skip_5
    b	.L_skip_6
.L_skip_5:
    sub	r0, #118
    cmp	r4, r0
    bne	.L_skip_7
    bl	.L_F_0805C178
.L_skip_7:
    cmp	r4, r0
    ble	.L_skip_8
    b	.L_skip_9
.L_skip_8:
    ldr	r0, =CARD_WITCH_OF_THE_BLACK_FOREST
    cmp	r4, r0
    bne	.L_skip_10
    bl	.L_F_0805BF28
.L_skip_10:
    cmp	r4, r0
    bgt	.L_skip_11
    sub	r0, #172
    cmp	r4, r0
    bne	.L_skip_12
    bl	.L_F_0805BBA8
.L_skip_12:
    cmp	r4, r0
    bgt	.L_skip_13
    ldr	r0, =CARD_SANGAN
    cmp	r4, r0
    bne	.L_skip_14
    bl	.L_F_0805B7D8
.L_skip_14:
    cmp	r4, r0
    bgt	.L_skip_15
    sub	r0, #32
    cmp	r4, r0
    bne	.L_skip_16
    bl	.L_F_0805BAA8
.L_skip_16:
    bl	.L_F_08061382
    .ltorg
.L_skip_15:
    ldr	r0, =CARD_MASK_OF_DARKNESS
    cmp	r4, r0
    bne	.L_skip_17
    bl	.L_F_0805B8CC
.L_skip_17:
    add	r0, #216
    cmp	r4, r0
    bne	.L_skip_18
    bl	.L_F_0805B954
.L_skip_18:
    bl	.L_F_08061382
    .ltorg
.L_skip_13:
    ldr	r0, =CARD_THUNDER_DRAGON
    cmp	r4, r0
    bne	.L_skip_19
    bl	.L_F_0805BD84
.L_skip_19:
    cmp	r4, r0
    bgt	.L_skip_20
    sub	r0, #5
    cmp	r4, r0
    bne	.L_skip_21
    bl	.L_F_0805BCAC
.L_skip_21:
    bl	.L_F_08061382
    .ltorg
.L_skip_20:
    ldr	r0, =CARD_MAGICIAN_OF_FAITH
    cmp	r4, r0
    bne	.L_skip_22
    bl	.L_F_0805BE08
.L_skip_22:
    add	r0, #78
    cmp	r4, r0
    bne	.L_skip_23
    bl	.L_F_0805BC34
.L_skip_23:
    bl	.L_F_08061382
    .ltorg
.L_skip_11:
    ldr	r0, =CARD_DARK_MAGIC_CURTAIN
    cmp	r4, r0
    bne	.L_skip_24
    bl	.L_F_0805CE10
.L_skip_24:
    cmp	r4, r0
    bgt	.L_skip_25
    sub	r0, #74
    cmp	r4, r0
    bne	.L_skip_26
    bl	.L_F_0805CF24
.L_skip_26:
    cmp	r4, r0
    bgt	.L_skip_27
    sub	r0, #1
    cmp	r4, r0
    bne	.L_skip_28
    bl	.L_F_0805CEA0
.L_skip_28:
    bl	.L_F_08061382
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_27:
    ldr	r0, =CARD_PINCH_HOPPER
    cmp	r4, r0
    bne	.L_skip_29
    bl	.L_F_0805C008
.L_skip_29:
    add	r0, #38
    cmp	r4, r0
    bne	.L_skip_30
    bl	.L_F_0805C0E0
.L_skip_30:
    bl	.L_F_08061382
    .ltorg
.L_skip_25:
    ldr	r0, =CARD_MONSTER_REBORN
    cmp	r4, r0
    bne	.L_skip_31
    bl	.L_F_0805C204
.L_skip_31:
    cmp	r4, r0
    bgt	.L_skip_32
    sub	r0, #5
    cmp	r4, r0
    bne	.L_skip_33
    bl	.L_F_0805C178
.L_skip_33:
    bl	.L_F_08061382
    .ltorg
.L_skip_32:
    ldr	r0, =CARD_GRAVEDIGGER_GHOUL
    cmp	r4, r0
    bne	.L_skip_34
    bl	.L_F_0805C2A4
.L_skip_34:
    add	r0, #12
    cmp	r4, r0
    bne	.L_skip_35
    bl	.L_F_0805C334
.L_skip_35:
    bl	.L_F_08061382
    .ltorg
.L_skip_9:
    ldr	r0, =CARD_ORD_4923
    cmp	r4, r0
    bne	.L_skip_36
    bl	.L_F_0805CA7C
.L_skip_36:
    cmp	r4, r0
    bgt	.L_skip_37
    sub	r0, #8
    cmp	r4, r0
    bne	.L_skip_38
    bl	.L_F_0805C564
.L_skip_38:
    cmp	r4, r0
    bgt	.L_skip_39
    sub	r0, #15
    cmp	r4, r0
    bne	.L_skip_40
    bl	.L_F_0805CFB0
.L_skip_40:
    cmp	r4, r0
    bgt	.L_skip_41
    sub	r0, #28
    cmp	r4, r0
    bne	.L_skip_42
    bl	.L_F_0805C3BC
.L_skip_42:
    bl	.L_F_08061382
    .ltorg
.L_skip_41:
    ldr	r0, =CARD_THE_FORCEFUL_SENTRY
    cmp	r4, r0
    bne	.L_skip_43
    bl	.L_F_0805CFB0
.L_skip_43:
    add	r0, #4
    cmp	r4, r0
    bne	.L_skip_44
    bl	.L_F_0805C448
.L_skip_44:
    bl	.L_F_08061382
    .ltorg
.L_skip_39:
    ldr	r0, =CARD_UFO_TURTLE
    cmp	r4, r0
    bne	.L_skip_45
    bl	.L_F_0805C564
.L_skip_45:
    cmp	r4, r0
    bge	.L_skip_46
    bl	.L_F_0805C844
.L_skip_46:
    add	r0, #4
    cmp	r4, r0
    bge	.L_skip_47
    bl	.L_F_08061382
.L_skip_47:
    bl	.L_F_0805C8D4
    .ltorg
.L_skip_37:
    ldr	r0, =CARD_MYSTIC_TOMATO
    cmp	r4, r0
    bne	.L_skip_48
    bl	.L_F_0805C564
.L_skip_48:
    cmp	r4, r0
    bgt	.L_skip_49
    sub	r0, #3
    cmp	r4, r0
    bgt	.L_skip_50
    sub	r0, #1
    cmp	r4, r0
    blt	.L_skip_51
    bl	.L_F_0805C564
.L_skip_51:
    sub	r0, #2
    cmp	r4, r0
    bne	.L_skip_52
    bl	.L_F_0805C564
.L_skip_52:
    bl	.L_F_08061382
    .ltorg
.L_skip_50:
    ldr	r0, =CARD_SONIC_BIRD
    cmp	r4, r0
    bne	.L_skip_53
    bl	.L_F_0805C954
.L_skip_53:
    bl	.L_F_08061382
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_49:
    ldr	r0, =CARD_PREMATURE_BURIAL
    cmp	r4, r0
    bgt	.L_skip_54
    sub	r0, #1
    cmp	r4, r0
    blt	.L_skip_55
    bl	.L_F_0805C9E4
.L_skip_55:
    sub	r0, #12
    cmp	r4, r0
    bne	.L_skip_56
    bl	.L_F_0805CB14
.L_skip_56:
    bl	.L_F_08061382
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_54:
    ldr	r0, =CARD_BUBONIC_VERMIN
    cmp	r4, r0
    bne	.L_skip_57
    bl	.L_F_0805C8D4
.L_skip_57:
    bl	.L_F_08061382
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_6:
    ldr	r0, =CARD_FUSION_GATE
    cmp	r4, r0
    bne	.L_skip_58
    bl	.L_F_0805C178
.L_skip_58:
    cmp	r4, r0
    ble	.L_skip_59
    b	.L_skip_60
.L_skip_59:
    sub	r0, #45
    cmp	r4, r0
    bne	.L_skip_61
    bl	.L_F_0805D6E8
.L_skip_61:
    cmp	r4, r0
    bgt	.L_skip_62
    sub	r0, #100
    cmp	r4, r0
    bne	.L_skip_63
    bl	.L_F_0805D0F0
.L_skip_63:
    cmp	r4, r0
    bgt	.L_skip_64
    sub	r0, #142
    cmp	r4, r0
    bne	.L_skip_65
    bl	.L_F_0805C9E4
.L_skip_65:
    cmp	r4, r0
    bgt	.L_skip_66
    sub	r0, #1
    cmp	r4, r0
    bne	.L_skip_67
    bl	.L_F_0805D014
.L_skip_67:
    bl	.L_F_08061382
    .ltorg
.L_skip_66:
    ldr	r0, =CARD_BIRDFACE
    cmp	r4, r0
    bne	.L_skip_68
    bl	.L_F_0805CBBC
.L_skip_68:
    add	r0, #88
    cmp	r4, r0
    bne	.L_skip_69
    bl	.L_F_0805D190
.L_skip_69:
    bl	.L_F_08061382
    .ltorg
.L_skip_64:
    ldr	r0, =CARD_ORD_5222
    cmp	r4, r0
    bne	.L_skip_70
    bl	.L_F_0805D3F0
.L_skip_70:
    cmp	r4, r0
    bgt	.L_skip_71
    sub	r0, #20
    cmp	r4, r0
    bne	.L_skip_72
    bl	.L_F_0805D240
.L_skip_72:
    bl	.L_F_08061382
    .ltorg
.L_skip_71:
    ldr	r0, =CARD_DESTINY_BOARD
    cmp	r4, r0
    bne	.L_skip_73
    bl	.L_F_0805D5F0
.L_skip_73:
    add	r0, #6
    cmp	r4, r0
    bne	.L_skip_74
    bl	.L_F_0805CC60
.L_skip_74:
    bl	.L_F_08061382
    .ltorg
.L_skip_62:
    ldr	r0, =CARD_GARUDA_THE_WIND_SPIRIT
    cmp	r4, r0
    bgt	.L_skip_75
    sub	r0, #4
    cmp	r4, r0
    blt	.L_skip_76
    bl	.L_F_0805D478
.L_skip_76:
    sub	r0, #3
    cmp	r4, r0
    bne	.L_skip_77
    bl	.L_F_0805D2D8
.L_skip_77:
    cmp	r4, r0
    bgt	.L_skip_78
    sub	r0, #12
    cmp	r4, r0
    bne	.L_skip_79
    bl	.L_F_0805D950
.L_skip_79:
    bl	.L_F_08061382
    .ltorg
.L_skip_78:
    ldr	r0, =CARD_SUMMONER_OF_ILLUSIONS
    cmp	r4, r0
    bne	.L_skip_80
    bl	.L_F_0805BCAC
.L_skip_80:
    add	r0, #1
    cmp	r4, r0
    bne	.L_skip_81
    bl	.L_F_0805D364
.L_skip_81:
    bl	.L_F_08061382
    .ltorg
.L_skip_75:
    ldr	r0, =CARD_SUPPLY
    cmp	r4, r0
    bne	.L_skip_82
    bl	.L_F_0805D50C
.L_skip_82:
    cmp	r4, r0
    bgt	.L_skip_83
    sub	r0, #3
    cmp	r4, r0
    bne	.L_skip_84
    bl	.L_F_0805C9E4
.L_skip_84:
    bl	.L_F_08061382
    .ltorg
.L_skip_83:
    ldr	r0, =CARD_ORD_5264
    cmp	r4, r0
    bne	.L_skip_85
    bl	.L_F_0805D568
.L_skip_85:
    bl	.L_F_08061382
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_60:
    ldr	r0, =CARD_DISAPPEAR
    cmp	r4, r0
    bne	.L_skip_86
    bl	.L_F_0805DC62
.L_skip_86:
    cmp	r4, r0
    bgt	.L_skip_87
    sub	r0, #56
    cmp	r4, r0
    bne	.L_skip_88
    bl	.L_F_0805C8D4
.L_skip_88:
    cmp	r4, r0
    bgt	.L_skip_89
    sub	r0, #35
    cmp	r4, r0
    bne	.L_skip_90
    bl	.L_F_0805DA78
.L_skip_90:
    cmp	r4, r0
    bgt	.L_skip_91
    sub	r0, #28
    cmp	r4, r0
    bne	.L_skip_92
    bl	.L_F_0805D9D8
.L_skip_92:
    bl	.L_F_08061382
    .ltorg
.L_skip_91:
    ldr	r0, =CARD_REINFORCEMENT_OF_THE_ARMY
    cmp	r4, r0
    bne	.L_skip_93
    bl	.L_F_0805CCE8
.L_skip_93:
    add	r0, #2
    cmp	r4, r0
    bne	.L_skip_94
    bl	.L_F_0805CD7C
.L_skip_94:
    bl	.L_F_08061382
    .ltorg
.L_skip_89:
    ldr	r0, =CARD_SPELL_REPRODUCTION
    cmp	r4, r0
    bne	.L_skip_95
    bl	.L_F_0805BE08
.L_skip_95:
    cmp	r4, r0
    bgt	.L_skip_96
    sub	r0, #3
    cmp	r4, r0
    bne	.L_skip_97
    bl	.L_F_0805DAF8
.L_skip_97:
    bl	.L_F_08061382
    .ltorg
.L_skip_96:
    ldr	r0, =CARD_DES_FERAL_IMP
    cmp	r4, r0
    bne	.L_skip_98
    bl	.L_F_0805DB4C
.L_skip_98:
    add	r0, #7
    cmp	r4, r0
    bne	.L_skip_99
    bl	.L_F_0805DB9C
.L_skip_99:
    bl	.L_F_08061382
    .ltorg
.L_skip_87:
    ldr	r0, =CARD_GRAVEKEEPER_S_SPY
    cmp	r4, r0
    bne	.L_skip_100
    bl	.L_F_0805DEC8
.L_skip_100:
    cmp	r4, r0
    bgt	.L_skip_101
    sub	r0, #84
    cmp	r4, r0
    bne	.L_skip_102
    bl	.L_F_0805DCB4
.L_skip_102:
    cmp	r4, r0
    bgt	.L_skip_103
    sub	r0, #2
    cmp	r4, r0
    bne	.L_skip_104
    bl	.L_F_0805C758
.L_skip_104:
    bl	.L_F_08061382
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_103:
    ldr	r0, =CARD_TOON_TABLE_OF_CONTENTS
    cmp	r4, r0
    bne	.L_skip_105
    bl	.L_F_0805DD3C
.L_skip_105:
    add	r0, #16
    cmp	r4, r0
    bne	.L_skip_106
    bl	.L_F_0805DE10
.L_skip_106:
    bl	.L_F_08061382
    .ltorg
.L_skip_101:
    ldr	r0, =CARD_METAMORPHOSIS
    cmp	r4, r0
    bne	.L_skip_107
    bl	.L_F_0805E000
.L_skip_107:
    cmp	r4, r0
    bgt	.L_skip_108
    sub	r0, #2
    cmp	r4, r0
    bne	.L_skip_109
    bl	.L_F_0805DF70
.L_skip_109:
    bl	.L_F_08061382
    .ltorg
.L_skip_108:
    ldr	r0, =CARD_XY_DRAGON_CANNON
    cmp	r4, r0
    bne	.L_skip_110
    bl	.L_F_0805E0FC
.L_skip_110:
    add	r0, #3
    cmp	r4, r0
    bne	.L_skip_111
    bl	.L_F_0805E0FC
.L_skip_111:
    bl	.L_F_08061382
    .ltorg
.L_skip_3:
    ldr	r0, =CARD_SOUL_REVERSAL
    cmp	r4, r0
    bne	.L_skip_112
    bl	.L_F_0805FA04
.L_skip_112:
    cmp	r4, r0
    ble	.L_skip_113
    b	.L_skip_114
.L_skip_113:
    sub	r0, #217
    cmp	r4, r0
    ble	.L_skip_115
    b	.L_skip_116
.L_skip_115:
    sub	r0, #4
    cmp	r4, r0
    blt	.L_skip_117
    bl	.L_F_0805D478
.L_skip_117:
    sub	r0, #172
    cmp	r4, r0
    bne	.L_skip_118
    bl	.L_F_0805E794
.L_skip_118:
    cmp	r4, r0
    bgt	.L_skip_119
    sub	r0, #31
    cmp	r4, r0
    bgt	.L_skip_120
    sub	r0, #1
    cmp	r4, r0
    blt	.L_skip_121
    bl	.L_F_0805E0FC
.L_skip_121:
    sub	r0, #37
    cmp	r4, r0
    bne	.L_skip_122
    bl	.L_F_0805E28C
.L_skip_122:
    cmp	r4, r0
    bgt	.L_skip_123
    sub	r0, #4
    cmp	r4, r0
    bne	.L_skip_124
    bl	.L_F_0805E1FC
.L_skip_124:
    bl	.L_F_08061382
    .ltorg
.L_skip_123:
    movs	r0, #175
    lsl	r0, r0, #5
    cmp	r4, r0
    bne	.L_skip_125
    bl	.L_F_0805E31C
.L_skip_125:
    add	r0, #6
    cmp	r4, r0
    bne	.L_skip_126
    bl	.L_F_0805E414
.L_skip_126:
    bl	.L_F_08061382
.L_skip_120:
    ldr	r0, =CARD_SKILLED_WHITE_MAGICIAN
    cmp	r4, r0
    bge	.L_skip_127
    bl	.L_F_08061382
.L_skip_127:
    add	r0, #1
    cmp	r4, r0
    bgt	.L_skip_128
    bl	.L_F_0805E4B0
.L_skip_128:
    add	r0, #1
    cmp	r4, r0
    bne	.L_skip_129
    bl	.L_F_0805E700
.L_skip_129:
    bl	.L_F_08061382
    .ltorg
.L_skip_119:
    ldr	r0, =CARD_KNIGHT_S_TITLE
    cmp	r4, r0
    bne	.L_skip_130
    bl	.L_F_0805EB0C
.L_skip_130:
    cmp	r4, r0
    bgt	.L_skip_131
    sub	r0, #77
    cmp	r4, r0
    bne	.L_skip_132
    bl	.L_F_0805BE90
.L_skip_132:
    cmp	r4, r0
    bgt	.L_skip_133
    sub	r0, #7
    cmp	r4, r0
    bne	.L_skip_134
    bl	.L_F_0805E878
.L_skip_134:
    bl	.L_F_08061382
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_133:
    ldr	r0, =CARD_MIRACLE_RESTORING
    cmp	r4, r0
    bne	.L_skip_135
    bl	.L_F_0805E968
.L_skip_135:
    add	r0, #17
    cmp	r4, r0
    bne	.L_skip_136
    bl	.L_F_0805EA08
.L_skip_136:
    bl	.L_F_08061382
    .ltorg
.L_skip_131:
    ldr	r0, =CARD_IRON_BLACKSMITH_KOTETSU
    cmp	r4, r0
    bne	.L_skip_137
    bl	.L_F_0805ED90
.L_skip_137:
    cmp	r4, r0
    bgt	.L_skip_138
    sub	r0, #11
    cmp	r4, r0
    bne	.L_skip_139
    bl	.L_F_0805EC7C
.L_skip_139:
    bl	.L_F_08061382
    .ltorg
.L_skip_138:
    ldr	r0, =CARD_RAY_OF_HOPE
    cmp	r4, r0
    bne	.L_skip_140
    bl	.L_F_0805EE1C
.L_skip_140:
    add	r0, #26
    cmp	r4, r0
    bne	.L_skip_141
    bl	.L_F_0805EEB8
.L_skip_141:
    bl	.L_F_08061382
    .ltorg
.L_skip_116:
    ldr	r0, =CARD_DEDICATION_THROUGH_LIGHT_AND_DARKNESS
    cmp	r4, r0
    bne	.L_skip_142
    bl	.L_F_0805F270
.L_skip_142:
    cmp	r4, r0
    bgt	.L_skip_143
    sub	r0, #59
    cmp	r4, r0
    bne	.L_skip_144
    bl	.L_F_0805F034
.L_skip_144:
    cmp	r4, r0
    bgt	.L_skip_145
    sub	r0, #3
    cmp	r4, r0
    bne	.L_skip_146
    bl	.L_F_0805EF48
.L_skip_146:
    cmp	r4, r0
    bgt	.L_skip_147
    sub	r0, #10
    b	.L_skip_148
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_147:
    ldr	r0, =CARD_PRIMAL_SEED
    cmp	r4, r0
    bne	.L_skip_149
    bl	.L_F_0805EFC0
.L_skip_149:
    bl	.L_F_08061382
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_145:
    ldr	r0, =CARD_THE_THING_IN_THE_CRATER
    cmp	r4, r0
    bne	.L_skip_150
    bl	.L_F_0805F0E4
.L_skip_150:
    cmp	r4, r0
    bgt	.L_skip_151
    sub	r0, #18
.L_skip_148:
    cmp	r4, r0
    bne	.L_skip_152
    bl	.L_F_0805D478
.L_skip_152:
    bl	.L_F_08061382
    .ltorg
.L_skip_151:
    ldr	r0, =CARD_DARK_MAGICIAN_OF_CHAOS
    cmp	r4, r0
    bne	.L_skip_153
    bl	.L_F_0805BE08
.L_skip_153:
    add	r0, #20
    cmp	r4, r0
    bne	.L_skip_154
    bl	.L_F_0805F1B0
.L_skip_154:
    bl	.L_F_08061382
    .ltorg
.L_skip_143:
    ldr	r0, =CARD_BECKONING_LIGHT
    cmp	r4, r0
    bne	.L_skip_155
    bl	.L_F_0805F6F8
.L_skip_155:
    cmp	r4, r0
    bgt	.L_skip_156
    sub	r0, #84
    cmp	r4, r0
    bne	.L_skip_157
    bl	.L_F_0805F480
.L_skip_157:
    cmp	r4, r0
    bge	.L_skip_158
    bl	.L_F_0805F3E0
.L_skip_158:
    add	r0, #79
    cmp	r4, r0
    bne	.L_skip_159
    bl	.L_F_0805F518
.L_skip_159:
    add	r0, #4
    cmp	r4, r0
    bne	.L_skip_160
    bl	.L_F_0805F5A0
.L_skip_160:
    bl	.L_F_08061382
    .ltorg
.L_skip_156:
    ldr	r0, =CARD_ASWAN_APPARITION
    cmp	r4, r0
    bne	.L_skip_161
    bl	.L_F_0805F83C
.L_skip_161:
    cmp	r4, r0
    bgt	.L_skip_162
    sub	r0, #2
    cmp	r4, r0
    bne	.L_skip_163
    bl	.L_F_0805F7A0
.L_skip_163:
    bl	.L_F_08061382
    .ltorg
.L_skip_162:
    ldr	r0, =CARD_NUBIAN_GUARD
    cmp	r4, r0
    bne	.L_skip_164
    bl	.L_F_0805F8C0
.L_skip_164:
    add	r0, #9
    cmp	r4, r0
    bne	.L_skip_165
    bl	.L_F_0805F954
.L_skip_165:
    bl	.L_F_08061382
    .ltorg
.L_skip_114:
    ldr	r0, =CARD_RE_FUSION
    cmp	r4, r0
    bne	.L_skip_166
    bl	.L_F_08060554
.L_skip_166:
    cmp	r4, r0
    ble	.L_skip_167
    b	.L_skip_168
.L_skip_167:
    sub	r0, #122
    cmp	r4, r0
    bne	.L_skip_169
    bl	.L_F_080601E8
.L_skip_169:
    cmp	r4, r0
    bgt	.L_skip_170
    sub	r0, #50
    cmp	r4, r0
    bne	.L_skip_171
    bl	.L_F_0805FE04
.L_skip_171:
    cmp	r4, r0
    bgt	.L_skip_172
    sub	r0, #30
    cmp	r4, r0
    bne	.L_skip_173
    bl	.L_F_0805FB70
.L_skip_173:
    cmp	r4, r0
    bgt	.L_skip_174
    sub	r0, #8
    cmp	r4, r0
    bne	.L_skip_175
    bl	.L_F_0805FA78
.L_skip_175:
    bl	.L_F_08061382
    .ltorg
.L_skip_174:
    ldr	r0, =CARD_PETEN_THE_DARK_CLOWN
    cmp	r4, r0
    bne	.L_skip_176
    bl	.L_F_0805FC00
.L_skip_176:
    add	r0, #4
    cmp	r4, r0
    bne	.L_skip_177
    bl	.L_F_0805FD00
.L_skip_177:
    bl	.L_F_08061382
    .ltorg
.L_skip_172:
    ldr	r0, =CARD_MASKED_DRAGON
    cmp	r4, r0
    bne	.L_skip_178
    bl	.L_F_0806000C
.L_skip_178:
    cmp	r4, r0
    bgt	.L_skip_179
    sub	r0, #1
    cmp	r4, r0
    bne	.L_skip_180
    bl	.L_F_0805FF08
.L_skip_180:
    bl	.L_F_08061382
    .ltorg
.L_skip_179:
    ldr	r0, =CARD_DARK_FACTORY_OF_MASS_PRODUCTION
    cmp	r4, r0
    bne	.L_skip_181
    bl	.L_F_0805FB70
.L_skip_181:
    add	r0, #6
    cmp	r4, r0
    bne	.L_skip_182
    bl	.L_F_08060110
.L_skip_182:
    bl	.L_F_08061382
    .ltorg
.L_skip_170:
    ldr	r0, =CARD_MONSTER_REINCARNATION
    cmp	r4, r0
    bne	.L_skip_183
    bl	.L_F_08060260
.L_skip_183:
    cmp	r4, r0
    bgt	.L_skip_184
    sub	r0, #37
    cmp	r4, r0
    bne	.L_skip_185
    bl	.L_F_0805C9E4
.L_skip_185:
    cmp	r4, r0
    bgt	.L_skip_186
    sub	r0, #20
    cmp	r4, r0
    ble	.L_skip_187
    bl	.L_F_08061382
.L_skip_187:
    sub	r0, #1
    cmp	r4, r0
    bge	.L_skip_188
    bl	.L_F_08061382
.L_skip_188:
    bl	.L_F_080601E8
    .ltorg
.L_skip_186:
    ldr	r0, =CARD_DARK_BLADE_THE_DRAGON_KNIGHT
    cmp	r4, r0
    bne	.L_skip_189
    bl	.L_F_0805D2D8
.L_skip_189:
    bl	.L_F_08061382
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_184:
    ldr	r0, =CARD_A_FEATHER_OF_THE_PHOENIX
    cmp	r4, r0
    bne	.L_skip_190
    bl	.L_F_08060388
.L_skip_190:
    cmp	r4, r0
    bgt	.L_skip_191
    sub	r0, #19
    cmp	r4, r0
    bne	.L_skip_192
    bl	.L_F_08060300
.L_skip_192:
    bl	.L_F_08061382
    .ltorg
.L_skip_191:
    ldr	r0, =CARD_RELEASE_RESTRAINT
    cmp	r4, r0
    bne	.L_skip_193
    bl	.L_F_080603D4
.L_skip_193:
    add	r0, #2
    cmp	r4, r0
    bne	.L_skip_194
    bl	.L_F_080604CC
.L_skip_194:
    bl	.L_F_08061382
    .ltorg
.L_skip_168:
    ldr	r0, =CARD_BUBBLE_SHUFFLE
    cmp	r4, r0
    bne	.L_skip_195
    bl	.L_F_08060D04
.L_skip_195:
    cmp	r4, r0
    bgt	.L_skip_196
    sub	r0, #46
    cmp	r4, r0
    bne	.L_skip_197
    bl	.L_F_08060914
.L_skip_197:
    cmp	r4, r0
    bgt	.L_skip_198
    sub	r0, #21
    cmp	r4, r0
    bne	.L_skip_199
    bl	.L_F_0806064C
.L_skip_199:
    cmp	r4, r0
    bgt	.L_skip_200
    sub	r0, #17
    cmp	r4, r0
    bne	.L_skip_201
    bl	.L_F_080605DC
.L_skip_201:
    bl	.L_F_08061382
    .ltorg
.L_skip_200:
    ldr	r0, =CARD_BATTERY_CHARGER
    cmp	r4, r0
    bne	.L_skip_202
    bl	.L_F_080606E4
.L_skip_202:
    add	r0, #8
    cmp	r4, r0
    bne	.L_skip_203
    bl	.L_F_08060770
.L_skip_203:
    bl	.L_F_08061382
    .ltorg
.L_skip_198:
    ldr	r0, =CARD_WROUGHTWEILER
    cmp	r4, r0
    bne	.L_skip_204
    bl	.L_F_08060AA0
.L_skip_204:
    cmp	r4, r0
    bgt	.L_skip_205
    sub	r0, #3
    cmp	r4, r0
    bne	.L_skip_206
    bl	.L_F_0806099C
.L_skip_206:
    bl	.L_F_08061382
    .ltorg
.L_skip_205:
    ldr	r0, =CARD_POWER_BOND
    cmp	r4, r0
    bne	.L_skip_207
    bl	.L_F_08060B80
.L_skip_207:
    add	r0, #9
    cmp	r4, r0
    bne	.L_skip_208
    bl	.L_F_08060C04
.L_skip_208:
    bl	.L_F_08061382
    .ltorg
.L_skip_196:
    movs	r0, #201
    lsl	r0, r0, #5
    cmp	r4, r0
    bne	.L_skip_209
    bl	.L_F_08060FF0
.L_skip_209:
    cmp	r4, r0
    bgt	.L_skip_210
    sub	r0, #7
    cmp	r4, r0
    bne	.L_skip_211
    bl	.L_F_08060EB8
.L_skip_211:
    cmp	r4, r0
    bgt	.L_skip_212
    sub	r0, #1
    cmp	r4, r0
    bne	.L_skip_213
    bl	.L_F_08060DB8
.L_skip_213:
    bl	.L_F_08061382
.L_skip_212:
    ldr	r0, =CARD_D_D_M_DIFFERENT_DIMENSION_MASTER
    cmp	r4, r0
    bne	.L_skip_214
    bl	.L_F_0805F034
.L_skip_214:
    add	r0, #1
    cmp	r4, r0
    bne	.L_skip_215
    bl	.L_F_08060F3C
.L_skip_215:
    bl	.L_F_08061382
    .ltorg
.L_skip_210:
    ldr	r0, =CARD_SPIRITUAL_WATER_ART_AOI
    cmp	r4, r0
    bne	.L_skip_216
    bl	.L_F_0805CFB0
.L_skip_216:
    cmp	r4, r0
    bgt	.L_skip_217
    sub	r0, #7
    cmp	r4, r0
    bne	.L_skip_218
    bl	.L_F_080610A4
.L_skip_218:
    add	r0, #6
    cmp	r4, r0
    bne	.L_skip_219
    bl	.L_F_08061124
.L_skip_219:
    bl	.L_F_08061382
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_217:
    ldr	r0, =CARD_A_RIVAL_APPEARS
    cmp	r4, r0
    bne	.L_skip_220
    bl	.L_F_080611D0
.L_skip_220:
    add	r0, #14
    cmp	r4, r0
    bne	.L_skip_221
    bl	.L_F_08061288
.L_skip_221:
    bl	.L_F_08061382
    .ltorg

.L_F_0805B7D8:
    movs	r2, #0
    str	r2, [sp, #132]
    movs	r6, #0
    ldr	r1, =PlayerDuelData
    ldr	r3, =PLAYER_DUEL_DATA_SIZE
    mov	r0, r8
    mul	r0, r3
    add	r2, r0, r1
    ldrh	r4, [r2, #28]
    lsl	r0, r4, #19
    lsr	r0, r0, #25
    cmp	r6, r0
    blt	.L_F_0805B7D8_skip
    bl	.L_F_08061382
.L_F_0805B7D8_skip:
    add	r7, r1, #0
    add	r5, r3, #0
    mov	r9, r2
.L_F_0805B7D8_loop:
    mov	r0, r8
    mul	r0, r5
    add	r0, r6, r0
    ldr	r2, =0x000028A4
    add	r1, r7, r2
    add	r0, r0, r1
    ldrb	r4, [r0, #0]
    movs	r0, #127
    and	r0, r4
    lsl	r1, r0, #2
    add	r1, r1, r0
    lsl	r1, r1, #4
    movs	r0, #128
    and	r0, r4
    lsl	r0, r0, #16
    lsr	r0, r0, #23
    mul	r0, r5
    add	r1, r1, r0
    add	r1, r1, r7
    ldrh	r1, [r1, #36]
    lsl	r3, r1, #17
    ldr	r1, =card_stats
    lsr	r0, r3, #15
    add	r0, r0, r1
    ldr	r2, [r0, #0]
    lsl	r0, r2, #14
    lsr	r0, r0, #23
    lsl	r1, r0, #2
    add	r1, r1, r0
    ldr	r0, =0x000002EE
    cmp	r1, r0
    bgt	.L_F_0805B7D8_skip_2
    movs	r0, #248
    lsl	r0, r0, #17
    and	r2, r0
    lsr	r0, r2, #20
    cmp	r0, #20
    bhi	.L_F_0805B7D8_skip_2
    ldr	r1, =card_number_to_id
    lsr	r0, r3, #16
    add	r0, r0, r1
    ldrh	r1, [r0, #0]
    ldr	r0, =CARD_MEGAROCK_DRAGON
    cmp	r1, r0
    beq	.L_F_0805B7D8_skip_2
    cmp	r1, r0
    bgt	.L_F_0805B7D8_skip_3
    ldr	r0, =CARD_ORD_5716
    cmp	r1, r0
    beq	.L_F_0805B7D8_skip_2
    cmp	r1, r0
    bgt	.L_F_0805B7D8_skip_4
    ldr	r0, =0x000014FC
    b	.L_F_0805B7D8_skip_5
    .ltorg
.L_F_0805B7D8_skip_4:
    ldr	r0, =0x000016CA
    b	.L_F_0805B7D8_skip_5
    .ltorg
.L_F_0805B7D8_skip_3:
    ldr	r0, =CARD_UFOROID_FIGHTER
    cmp	r1, r0
    beq	.L_F_0805B7D8_skip_2
    cmp	r1, r0
    bgt	.L_F_0805B7D8_skip_6
    sub	r0, #54
    b	.L_F_0805B7D8_skip_5
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_F_0805B7D8_skip_6:
    ldr	r0, =0x0000191B
.L_F_0805B7D8_skip_5:
    cmp	r1, r0
    beq	.L_F_0805B7D8_skip_2
    add	r0, r4, #0
    bl	RemoveCardFromEffectRegister
.L_F_0805B7D8_skip_2:
    add	r6, #1
    mov	r3, r9
    ldrh	r3, [r3, #28]
    lsl	r0, r3, #19
    lsr	r0, r0, #25
    cmp	r6, r0
    blt	.L_F_0805B7D8_loop
    bl	.L_F_08061382
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg

.L_F_0805B8CC:
    movs	r6, #0
    ldr	r1, =PlayerDuelData
    ldr	r4, =PLAYER_DUEL_DATA_SIZE
    mov	r2, r8
    mul	r2, r4
    add	r3, r2, r1
    ldr	r0, [r3, #28]
    lsl	r0, r0, #12
    lsr	r0, r0, #25
    cmp	r6, r0
    blt	.L_F_0805B8CC_skip
    bl	.L_F_08061382
.L_F_0805B8CC_skip:
    add	r5, r1, #0
    mov	r9, r4
    add	r7, r2, #0
    add	r4, r3, #0
.L_F_0805B8CC_loop:
    add	r0, r6, r7
    ldr	r2, =0x00002924
    add	r1, r5, r2
    add	r0, r0, r1
    ldrb	r2, [r0, #0]
    movs	r0, #127
    and	r0, r2
    lsl	r1, r0, #2
    add	r1, r1, r0
    lsl	r1, r1, #4
    movs	r0, #128
    and	r0, r2
    lsl	r0, r0, #16
    lsr	r0, r0, #23
    mov	r3, r9
    mul	r3, r0
    add	r0, r3, #0
    add	r1, r1, r0
    add	r1, r1, r5
    ldrh	r1, [r1, #36]
    lsl	r0, r1, #17
    ldr	r1, =card_stats
    lsr	r0, r0, #15
    add	r0, r0, r1
    ldr	r0, [r0, #0]
    movs	r1, #248
    lsl	r1, r1, #17
    and	r0, r1
    lsr	r0, r0, #20
    cmp	r0, #21
    bne	.L_F_0805B8CC_skip_2
    add	r0, r2, #0
    bl	RemoveCardFromEffectRegister
.L_F_0805B8CC_skip_2:
    add	r6, #1
    ldr	r0, [r4, #28]
    lsl	r0, r0, #12
    lsr	r0, r0, #25
    cmp	r6, r0
    blt	.L_F_0805B8CC_loop
    bl	.L_F_08061382
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg

.L_F_0805B954:
    movs	r6, #0
    ldr	r2, =PlayerDuelData
    ldr	r4, =PLAYER_DUEL_DATA_SIZE
    mov	r0, r8
    mul	r0, r4
    add	r3, r0, r2
    ldrb	r5, [r3, #27]
    lsr	r1, r5, #7
    movs	r0, #63
    ldrb	r7, [r3, #28]
    and	r0, r7
    lsl	r0, r0, #1
    orr	r0, r1
    cmp	r6, r0
    bge	.L_F_0805B954_skip
    add	r7, r2, #0
    add	r5, r4, #0
    add	r4, r3, #0
.L_F_0805B954_loop:
    mov	r0, r8
    mul	r0, r5
    add	r0, r6, r0
    ldr	r2, =0x00002824
    add	r1, r7, r2
    add	r0, r0, r1
    ldrb	r2, [r0, #0]
    movs	r0, #127
    and	r0, r2
    lsl	r1, r0, #2
    add	r1, r1, r0
    lsl	r1, r1, #4
    movs	r0, #128
    and	r0, r2
    lsl	r0, r0, #16
    lsr	r0, r0, #23
    mul	r0, r5
    add	r1, r1, r0
    add	r1, r1, r7
    ldrh	r1, [r1, #36]
    lsl	r0, r1, #17
    ldr	r1, =card_number_to_id
    lsr	r0, r0, #16
    add	r0, r0, r1
    ldrh	r1, [r0, #0]
    ldr	r0, =CARD_CYBER_HARPIE_LADY
    cmp	r1, r0
    beq	.L_F_0805B954_skip_2
    cmp	r1, r0
    bgt	.L_F_0805B954_skip_3
    ldr	r0, =CARD_HARPIE_LADY_SISTERS
    cmp	r1, r0
    bgt	.L_F_0805B954_skip_4
    sub	r0, #1
    b	.L_F_0805B954_skip_5
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_F_0805B954_skip_3:
    ldr	r0, =CARD_HARPIE_LADY_3
    cmp	r1, r0
    bgt	.L_F_0805B954_skip_4
    sub	r0, #2
.L_F_0805B954_skip_5:
    cmp	r1, r0
    blt	.L_F_0805B954_skip_4
.L_F_0805B954_skip_2:
    add	r0, r2, #0
    bl	RemoveCardFromEffectRegister
.L_F_0805B954_skip_4:
    add	r6, #1
    ldrb	r3, [r4, #27]
    lsr	r1, r3, #7
    movs	r0, #63
    ldrb	r2, [r4, #28]
    and	r0, r2
    lsl	r0, r0, #1
    orr	r0, r1
    cmp	r6, r0
    blt	.L_F_0805B954_loop
.L_F_0805B954_skip:
    movs	r6, #0
    ldr	r2, =PLAYER_DUEL_DATA_SIZE
    mov	r0, r8
    mul	r0, r2
    ldr	r3, =PlayerDuelData
    add	r1, r0, r3
    ldrh	r4, [r1, #28]
    lsl	r0, r4, #19
    lsr	r0, r0, #25
    cmp	r6, r0
    blt	.L_F_0805B954_skip_6
    bl	.L_F_08061382
.L_F_0805B954_skip_6:
    add	r5, r3, #0
    add	r4, r2, #0
    add	r7, r1, #0
.L_F_0805B954_loop_2:
    mov	r0, r8
    mul	r0, r4
    add	r0, r6, r0
    ldr	r2, =0x000028A4
    add	r1, r5, r2
    add	r0, r0, r1
    ldrb	r2, [r0, #0]
    movs	r0, #127
    and	r0, r2
    lsl	r1, r0, #2
    add	r1, r1, r0
    lsl	r1, r1, #4
    movs	r0, #128
    and	r0, r2
    lsl	r0, r0, #16
    lsr	r0, r0, #23
    mul	r0, r4
    add	r1, r1, r0
    add	r1, r1, r5
    ldrh	r1, [r1, #36]
    lsl	r0, r1, #17
    ldr	r1, =card_number_to_id
    lsr	r0, r0, #16
    add	r0, r0, r1
    ldrh	r1, [r0, #0]
    ldr	r0, =CARD_CYBER_HARPIE_LADY
    cmp	r1, r0
    beq	.L_F_0805B954_skip_7
    cmp	r1, r0
    bgt	.L_F_0805B954_skip_8
    ldr	r0, =CARD_HARPIE_LADY_SISTERS
    cmp	r1, r0
    bgt	.L_F_0805B954_skip_9
    sub	r0, #1
    b	.L_F_0805B954_skip_10
    .ltorg
.L_F_0805B954_skip_8:
    ldr	r0, =CARD_HARPIE_LADY_3
    cmp	r1, r0
    bgt	.L_F_0805B954_skip_9
    sub	r0, #2
.L_F_0805B954_skip_10:
    cmp	r1, r0
    blt	.L_F_0805B954_skip_9
.L_F_0805B954_skip_7:
    add	r0, r2, #0
    bl	RemoveCardFromEffectRegister
.L_F_0805B954_skip_9:
    add	r6, #1
    ldrh	r3, [r7, #28]
    lsl	r0, r3, #19
    lsr	r0, r0, #25
    cmp	r6, r0
    blt	.L_F_0805B954_loop_2
    bl	.L_F_08061382
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg

.L_F_0805BAA8:
    movs	r6, #0
    ldr	r2, =PlayerDuelData
    ldr	r7, =PLAYER_DUEL_DATA_SIZE
    mov	r4, r8
    mul	r4, r7
    add	r3, r4, r2
    ldrb	r5, [r3, #27]
    lsr	r1, r5, #7
    movs	r0, #63
    ldrb	r5, [r3, #28]
    and	r0, r5
    lsl	r0, r0, #1
    orr	r0, r1
    cmp	r6, r0
    bge	.L_F_0805BAA8_skip
    add	r5, r2, #0
    mov	r9, r7
    add	r7, r4, #0
    add	r4, r3, #0
.L_F_0805BAA8_loop:
    add	r0, r6, r7
    ldr	r2, =0x00002824
    add	r1, r5, r2
    add	r0, r0, r1
    ldrb	r2, [r0, #0]
    movs	r0, #127
    and	r0, r2
    lsl	r1, r0, #2
    add	r1, r1, r0
    lsl	r1, r1, #4
    movs	r0, #128
    and	r0, r2
    lsl	r0, r0, #16
    lsr	r0, r0, #23
    mov	r3, r9
    mul	r3, r0
    add	r0, r3, #0
    add	r1, r1, r0
    add	r1, r1, r5
    ldrh	r1, [r1, #36]
    lsl	r1, r1, #17
    ldr	r0, =card_number_to_id
    lsr	r1, r1, #16
    add	r1, r1, r0
    ldr	r0, =CARD_DARK_SAGE
    ldrh	r1, [r1, #0]
    cmp	r1, r0
    bne	.L_F_0805BAA8_skip_2
    add	r0, r2, #0
    bl	RemoveCardFromEffectRegister
.L_F_0805BAA8_skip_2:
    add	r6, #1
    ldrb	r0, [r4, #27]
    lsr	r1, r0, #7
    movs	r0, #63
    ldrb	r2, [r4, #28]
    and	r0, r2
    lsl	r0, r0, #1
    orr	r0, r1
    cmp	r6, r0
    blt	.L_F_0805BAA8_loop
.L_F_0805BAA8_skip:
    movs	r6, #0
    ldr	r3, =PLAYER_DUEL_DATA_SIZE
    mov	r1, r8
    mul	r1, r3
    ldr	r4, =PlayerDuelData
    add	r2, r1, r4
    ldrh	r5, [r2, #28]
    lsl	r0, r5, #19
    lsr	r0, r0, #25
    cmp	r6, r0
    blt	.L_F_0805BAA8_skip_3
    bl	.L_F_08061382
.L_F_0805BAA8_skip_3:
    mov	r9, r3
    add	r7, r1, #0
    add	r5, r2, #0
.L_F_0805BAA8_loop_2:
    add	r0, r6, r7
    ldr	r2, =UnkRam_02024AF4 - PlayerDuelData
    add	r1, r4, r2
    add	r0, r0, r1
    ldrb	r2, [r0, #0]
    movs	r0, #127
    and	r0, r2
    lsl	r1, r0, #2
    add	r1, r1, r0
    lsl	r1, r1, #4
    movs	r0, #128
    and	r0, r2
    lsl	r0, r0, #16
    lsr	r0, r0, #23
    mov	r3, r9
    mul	r3, r0
    add	r0, r3, #0
    add	r1, r1, r0
    add	r1, r1, r4
    ldrh	r1, [r1, #36]
    lsl	r1, r1, #17
    ldr	r0, =card_number_to_id
    lsr	r1, r1, #16
    add	r1, r1, r0
    ldr	r0, =CARD_DARK_SAGE
    ldrh	r1, [r1, #0]
    cmp	r1, r0
    bne	.L_F_0805BAA8_skip_4
    add	r0, r2, #0
    bl	RemoveCardFromEffectRegister
.L_F_0805BAA8_skip_4:
    add	r6, #1
    ldrh	r1, [r5, #28]
    lsl	r0, r1, #19
    lsr	r0, r0, #25
    cmp	r6, r0
    blt	.L_F_0805BAA8_loop_2
    bl	.L_F_08061382
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg

.L_F_0805BBA8:
    movs	r6, #0
    ldr	r1, =PlayerDuelData
    ldr	r3, =PLAYER_DUEL_DATA_SIZE
    mov	r0, r8
    mul	r0, r3
    add	r2, r0, r1
    ldr	r0, [r2, #28]
    lsl	r0, r0, #12
    lsr	r0, r0, #25
    cmp	r6, r0
    blt	.L_F_0805BBA8_skip
    bl	.L_F_08061382
.L_F_0805BBA8_skip:
    add	r5, r1, #0
    add	r4, r3, #0
    add	r7, r2, #0
.L_F_0805BBA8_loop:
    mov	r0, r8
    mul	r0, r4
    add	r0, r6, r0
    ldr	r2, =0x00002924
    add	r1, r5, r2
    add	r0, r0, r1
    ldrb	r0, [r0, #0]
    add	r2, r0, #0
    movs	r0, #127
    and	r0, r2
    lsl	r1, r0, #2
    add	r1, r1, r0
    lsl	r1, r1, #4
    movs	r0, #128
    and	r0, r2
    lsl	r0, r0, #16
    lsr	r0, r0, #23
    mul	r0, r4
    add	r1, r1, r0
    add	r1, r1, r5
    ldrh	r1, [r1, #36]
    lsl	r0, r1, #17
    ldr	r1, =card_number_to_id
    lsr	r0, r0, #16
    add	r0, r0, r1
    ldrh	r1, [r0, #0]
    ldr	r0, =CARD_POLYMERIZATION
    cmp	r1, r0
    beq	.L_F_0805BBA8_skip_2
    add	r0, #30
    cmp	r1, r0
    bne	.L_F_0805BBA8_skip_3
.L_F_0805BBA8_skip_2:
    add	r0, r2, #0
    bl	RemoveCardFromEffectRegister
.L_F_0805BBA8_skip_3:
    add	r6, #1
    ldr	r0, [r7, #28]
    lsl	r0, r0, #12
    lsr	r0, r0, #25
    cmp	r6, r0
    blt	.L_F_0805BBA8_loop
    bl	.L_F_08061382
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg

.L_F_0805BC34:
    movs	r3, #0
    mov	sl, r3
    movs	r6, #0
    ldr	r1, =PlayerDuelData
    ldr	r4, =PLAYER_DUEL_DATA_SIZE
    mov	r2, r8
    mul	r2, r4
    add	r3, r2, r1
    ldrh	r5, [r3, #30]
    lsl	r0, r5, #21
    lsr	r0, r0, #25
    cmp	r6, r0
    blt	.L_F_0805BC34_skip
    bl	.L_F_08061486
.L_F_0805BC34_skip:
    add	r5, r1, #0
    mov	r8, r4
    add	r7, r2, #0
    add	r4, r3, #0
.L_F_0805BC34_loop:
    add	r0, r6, r7
    ldr	r2, =0x000029A4
    add	r1, r5, r2
    add	r0, r0, r1
    ldrb	r2, [r0, #0]
    movs	r0, #127
    and	r0, r2
    lsl	r1, r0, #2
    add	r1, r1, r0
    lsl	r1, r1, #4
    movs	r0, #128
    and	r0, r2
    lsl	r0, r0, #16
    lsr	r0, r0, #23
    mov	r3, r8
    mul	r3, r0
    add	r0, r3, #0
    add	r1, r1, r0
    add	r1, r1, r5
    ldrh	r1, [r1, #36]
    lsl	r0, r1, #17
    lsr	r0, r0, #17
    cmp	sl, r0
    beq	.L_F_0805BC34_skip_2
    add	r0, r2, #0
    bl	F_0800B6E8
.L_F_0805BC34_skip_2:
    add	r6, #1
    ldrh	r1, [r4, #30]
    lsl	r0, r1, #21
    lsr	r0, r0, #25
    cmp	r6, r0
    blt	.L_F_0805BC34_loop
    bl	.L_F_08061486
    .ltorg

.L_F_0805BCAC:
    movs	r2, #0
    mov	sl, r2
    movs	r6, #0
    ldr	r1, =PlayerDuelData
    ldr	r3, =PLAYER_DUEL_DATA_SIZE
    mov	r0, r8
    mul	r0, r3
    add	r2, r0, r1
    ldrh	r4, [r2, #30]
    lsl	r0, r4, #21
    lsr	r0, r0, #25
    cmp	r6, r0
    blt	.L_F_0805BCAC_skip
    bl	.L_F_08061382
.L_F_0805BCAC_skip:
    add	r5, r1, #0
    add	r4, r3, #0
    add	r7, r2, #0
.L_F_0805BCAC_loop:
    mov	r0, r8
    mul	r0, r4
    add	r0, r6, r0
    ldr	r2, =0x000029A4
    add	r1, r5, r2
    add	r0, r0, r1
    ldrb	r2, [r0, #0]
    movs	r0, #127
    and	r0, r2
    lsl	r1, r0, #2
    add	r1, r1, r0
    lsl	r1, r1, #4
    movs	r0, #128
    and	r0, r2
    lsl	r0, r0, #16
    lsr	r0, r0, #23
    mul	r0, r4
    add	r1, r1, r0
    add	r1, r1, r5
    ldrh	r1, [r1, #36]
    lsl	r1, r1, #17
    lsr	r0, r1, #17
    cmp	sl, r0
    beq	.L_F_0805BCAC_skip_2
    add	r3, r0, #0
    mov	sl, r3
    ldr	r0, =card_number_to_id
    lsr	r1, r1, #16
    add	r1, r1, r0
    ldrh	r1, [r1, #0]
    ldr	r0, =CARD_YZ_TANK_DRAGON
    cmp	r1, r0
    bgt	.L_F_0805BCAC_skip_3
    sub	r0, #1
    cmp	r1, r0
    bge	.L_F_0805BCAC_skip_2
    sub	r0, #72
    cmp	r1, r0
    beq	.L_F_0805BCAC_skip_2
    cmp	r1, r0
    bgt	.L_F_0805BCAC_skip_4
    sub	r0, #51
    cmp	r1, r0
    bgt	.L_F_0805BCAC_skip_5
    sub	r0, #1
    cmp	r1, r0
    blt	.L_F_0805BCAC_skip_5
    b	.L_F_0805BCAC_skip_2
    .ltorg
.L_F_0805BCAC_skip_4:
    ldr	r0, =0x000015B4
    b	.L_F_0805BCAC_skip_6
    .ltorg
.L_F_0805BCAC_skip_3:
    ldr	r0, =CARD_ELEMENTAL_HERO_THUNDER_GIANT
    cmp	r1, r0
    bgt	.L_F_0805BCAC_skip_7
    sub	r0, #1
    cmp	r1, r0
    bge	.L_F_0805BCAC_skip_2
    ldr	r0, =0x000015FC
    b	.L_F_0805BCAC_skip_6
    .ltorg
.L_F_0805BCAC_skip_7:
    ldr	r0, =0x00001943
.L_F_0805BCAC_skip_6:
    cmp	r1, r0
    beq	.L_F_0805BCAC_skip_2
.L_F_0805BCAC_skip_5:
    add	r0, r2, #0
    bl	F_0800B6E8
.L_F_0805BCAC_skip_2:
    add	r6, #1
    ldrh	r1, [r7, #30]
    lsl	r0, r1, #21
    lsr	r0, r0, #25
    cmp	r6, r0
    blt	.L_F_0805BCAC_loop
    bl	.L_F_08061382
    .ltorg

.L_F_0805BD84:
    movs	r6, #0
    ldr	r1, =PlayerDuelData
    ldr	r4, =PLAYER_DUEL_DATA_SIZE
    mov	r2, r8
    mul	r2, r4
    add	r3, r2, r1
    ldrh	r5, [r3, #28]
    lsl	r0, r5, #19
    lsr	r0, r0, #25
    cmp	r6, r0
    blt	.L_F_0805BD84_skip
    bl	.L_F_08061382
.L_F_0805BD84_skip:
    add	r5, r1, #0
    mov	r9, r4
    add	r7, r2, #0
    add	r4, r3, #0
.L_F_0805BD84_loop:
    add	r0, r6, r7
    ldr	r2, =0x000028A4
    add	r1, r5, r2
    add	r0, r0, r1
    ldrb	r2, [r0, #0]
    movs	r0, #127
    and	r0, r2
    lsl	r1, r0, #2
    add	r1, r1, r0
    lsl	r1, r1, #4
    movs	r0, #128
    and	r0, r2
    lsl	r0, r0, #16
    lsr	r0, r0, #23
    mov	r3, r9
    mul	r3, r0
    add	r0, r3, #0
    add	r1, r1, r0
    add	r1, r1, r5
    ldrh	r1, [r1, #36]
    lsl	r1, r1, #17
    ldr	r0, =card_number_to_id
    lsr	r1, r1, #16
    add	r1, r1, r0
    ldr	r0, =CARD_THUNDER_DRAGON
    ldrh	r1, [r1, #0]
    cmp	r1, r0
    bne	.L_F_0805BD84_skip_2
    add	r0, r2, #0
    bl	RemoveCardFromEffectRegister
.L_F_0805BD84_skip_2:
    add	r6, #1
    ldrh	r1, [r4, #28]
    lsl	r0, r1, #19
    lsr	r0, r0, #25
    cmp	r6, r0
    blt	.L_F_0805BD84_loop
    bl	.L_F_08061382
    .ltorg

.L_F_0805BE08:
    movs	r6, #0
    ldr	r1, =PlayerDuelData
    ldr	r4, =PLAYER_DUEL_DATA_SIZE
    mov	r2, r8
    mul	r2, r4
    add	r3, r2, r1
    ldr	r0, [r3, #28]
    lsl	r0, r0, #12
    lsr	r0, r0, #25
    cmp	r6, r0
    blt	.L_F_0805BE08_skip
    bl	.L_F_08061382
.L_F_0805BE08_skip:
    add	r5, r1, #0
    mov	r9, r4
    add	r7, r2, #0
    add	r4, r3, #0
.L_F_0805BE08_loop:
    add	r0, r6, r7
    ldr	r2, =0x00002924
    add	r1, r5, r2
    add	r0, r0, r1
    ldrb	r2, [r0, #0]
    movs	r0, #127
    and	r0, r2
    lsl	r1, r0, #2
    add	r1, r1, r0
    lsl	r1, r1, #4
    movs	r0, #128
    and	r0, r2
    lsl	r0, r0, #16
    lsr	r0, r0, #23
    mov	r3, r9
    mul	r3, r0
    add	r0, r3, #0
    add	r1, r1, r0
    add	r1, r1, r5
    ldrh	r1, [r1, #36]
    lsl	r0, r1, #17
    ldr	r1, =card_stats
    lsr	r0, r0, #15
    add	r0, r0, r1
    ldr	r0, [r0, #0]
    movs	r1, #248
    lsl	r1, r1, #17
    and	r0, r1
    lsr	r0, r0, #20
    cmp	r0, #22
    bne	.L_F_0805BE08_skip_2
    add	r0, r2, #0
    bl	RemoveCardFromEffectRegister
.L_F_0805BE08_skip_2:
    add	r6, #1
    ldr	r0, [r4, #28]
    lsl	r0, r0, #12
    lsr	r0, r0, #25
    cmp	r6, r0
    blt	.L_F_0805BE08_loop
    bl	.L_F_08061382
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg

.L_F_0805BE90:
    movs	r6, #0
    ldr	r1, =PlayerDuelData
    ldr	r3, =PLAYER_DUEL_DATA_SIZE
    mov	r0, r8
    mul	r0, r3
    add	r2, r0, r1
    ldr	r0, [r2, #28]
    lsl	r0, r0, #12
    lsr	r0, r0, #25
    cmp	r6, r0
    blt	.L_F_0805BE90_skip
    bl	.L_F_08061382
.L_F_0805BE90_skip:
    add	r5, r1, #0
    add	r4, r3, #0
    add	r7, r2, #0
.L_F_0805BE90_loop:
    mov	r0, r8
    mul	r0, r4
    add	r0, r6, r0
    ldr	r2, =0x00002924
    add	r1, r5, r2
    add	r0, r0, r1
    ldrb	r2, [r0, #0]
    add	r3, r2, #0
    movs	r0, #127
    and	r0, r2
    lsl	r1, r0, #2
    add	r1, r1, r0
    lsl	r1, r1, #4
    movs	r0, #128
    and	r0, r2
    lsl	r0, r0, #16
    lsr	r0, r0, #23
    mul	r0, r4
    add	r1, r1, r0
    add	r1, r1, r5
    ldrh	r1, [r1, #36]
    lsl	r0, r1, #17
    ldr	r1, =card_stats
    lsr	r0, r0, #15
    add	r0, r0, r1
    ldr	r0, [r0, #0]
    movs	r1, #248
    lsl	r1, r1, #17
    and	r0, r1
    lsr	r0, r0, #20
    cmp	r0, #22
    bne	.L_F_0805BE90_skip_2
    mov	r1, sl
    lsr	r0, r1, #16
    cmp	r0, #0
    beq	.L_F_0805BE90_skip_3
    lsl	r0, r1, #16
    lsr	r0, r0, #16
    cmp	r2, r0
    beq	.L_F_0805BE90_skip_2
.L_F_0805BE90_skip_3:
    add	r0, r3, #0
    bl	RemoveCardFromEffectRegister
.L_F_0805BE90_skip_2:
    add	r6, #1
    ldr	r0, [r7, #28]
    lsl	r0, r0, #12
    lsr	r0, r0, #25
    cmp	r6, r0
    blt	.L_F_0805BE90_loop
    bl	.L_F_08061382
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg

.L_F_0805BF28:
    movs	r2, #0
    str	r2, [sp, #132]
    movs	r6, #0
    ldr	r1, =PlayerDuelData
    ldr	r3, =PLAYER_DUEL_DATA_SIZE
    mov	r0, r8
    mul	r0, r3
    add	r2, r0, r1
    ldrh	r4, [r2, #28]
    lsl	r0, r4, #19
    lsr	r0, r0, #25
    cmp	r6, r0
    blt	.L_F_0805BF28_skip
    bl	.L_F_08061382
.L_F_0805BF28_skip:
    add	r7, r1, #0
    add	r5, r3, #0
    mov	r9, r2
.L_F_0805BF28_loop:
    mov	r0, r8
    mul	r0, r5
    add	r0, r6, r0
    ldr	r2, =0x000028A4
    add	r1, r7, r2
    add	r0, r0, r1
    ldrb	r4, [r0, #0]
    movs	r0, #127
    and	r0, r4
    lsl	r1, r0, #2
    add	r1, r1, r0
    lsl	r1, r1, #4
    movs	r0, #128
    and	r0, r4
    lsl	r0, r0, #16
    lsr	r0, r0, #23
    mul	r0, r5
    add	r1, r1, r0
    add	r1, r1, r7
    ldrh	r1, [r1, #36]
    lsl	r3, r1, #17
    ldr	r1, =card_stats
    lsr	r0, r3, #15
    add	r0, r0, r1
    ldr	r2, [r0, #0]
    ldr	r0, =0x000001FF
    add	r1, r0, #0
    add	r0, r2, #0
    and	r0, r1
    lsl	r1, r0, #2
    add	r1, r1, r0
    ldr	r0, =0x000002EE
    cmp	r1, r0
    bgt	.L_F_0805BF28_skip_2
    movs	r0, #248
    lsl	r0, r0, #17
    and	r2, r0
    lsr	r0, r2, #20
    cmp	r0, #20
    bhi	.L_F_0805BF28_skip_2
    ldr	r1, =card_number_to_id
    lsr	r0, r3, #16
    add	r0, r0, r1
    ldrh	r1, [r0, #0]
    ldr	r0, =CARD_LOST_GUARDIAN
    cmp	r1, r0
    beq	.L_F_0805BF28_skip_2
    cmp	r1, r0
    bgt	.L_F_0805BF28_skip_3
    ldr	r0, =CARD_GRADIUS_OPTION
    cmp	r1, r0
    beq	.L_F_0805BF28_skip_2
    ldr	r0, =0x000016CA
    b	.L_F_0805BF28_skip_4
    .ltorg
.L_F_0805BF28_skip_3:
    ldr	r0, =CARD_MEGAROCK_DRAGON
    cmp	r1, r0
    beq	.L_F_0805BF28_skip_2
    add	r0, #71
.L_F_0805BF28_skip_4:
    cmp	r1, r0
    beq	.L_F_0805BF28_skip_2
    add	r0, r4, #0
    bl	RemoveCardFromEffectRegister
.L_F_0805BF28_skip_2:
    add	r6, #1
    mov	r1, r9
    ldrh	r1, [r1, #28]
    lsl	r0, r1, #19
    lsr	r0, r0, #25
    cmp	r6, r0
    blt	.L_F_0805BF28_loop
    bl	.L_F_08061382
    .ltorg

.L_F_0805C008:
    movs	r6, #0
    ldr	r3, =PlayerDuelData
    ldr	r4, =PLAYER_DUEL_DATA_SIZE
    mov	r0, r8
    mul	r0, r4
    add	r2, r0, r3
    ldrb	r5, [r2, #27]
    lsr	r1, r5, #7
    movs	r0, #63
    ldrb	r7, [r2, #28]
    and	r0, r7
    lsl	r0, r0, #1
    orr	r0, r1
    cmp	r6, r0
    blt	.L_F_0805C008_skip
    bl	.L_F_08061382
.L_F_0805C008_skip:
    mov	sl, r3
    mov	r9, r4
    add	r7, r2, #0
.L_F_0805C008_loop:
    mov	r1, r9
    mov	r0, r8
    mul	r0, r1
    add	r0, r6, r0
    ldr	r1, =UnkRam_02024A74 - PlayerDuelData
    add	r1, sl
    add	r0, r0, r1
    ldrb	r5, [r0, #0]
    movs	r0, #127
    and	r0, r5
    lsl	r1, r0, #2
    add	r1, r1, r0
    lsl	r1, r1, #4
    movs	r0, #128
    and	r0, r5
    lsl	r0, r0, #16
    lsr	r0, r0, #23
    mov	r2, r9
    mul	r2, r0
    add	r0, r2, #0
    add	r1, r1, r0
    add	r1, sl
    ldrh	r1, [r1, #36]
    lsl	r0, r1, #17
    lsr	r4, r0, #17
    ldr	r1, =card_stats
    lsl	r0, r4, #2
    add	r0, r0, r1
    ldr	r0, [r0, #0]
    movs	r1, #248
    lsl	r1, r1, #17
    and	r0, r1
    lsr	r0, r0, #20
    cmp	r0, #10
    bne	.L_F_0805C008_skip_2
    add	r0, r4, #0
    bl	F_080DD328
    cmp	r0, #0
    bne	.L_F_0805C008_skip_2
    ldr	r1, =card_number_to_id
    lsl	r0, r4, #1
    add	r0, r0, r1
    ldrh	r1, [r0, #0]
    ldr	r0, =CARD_DARK_DUST_SPIRIT
    cmp	r1, r0
    beq	.L_F_0805C008_skip_2
    cmp	r1, r0
    bgt	.L_F_0805C008_skip_3
    sub	r0, #32
    cmp	r1, r0
    bgt	.L_F_0805C008_skip_4
    sub	r0, #9
    cmp	r1, r0
    blt	.L_F_0805C008_skip_4
    b	.L_F_0805C008_skip_2
    .ltorg
.L_F_0805C008_skip_3:
    ldr	r0, =CARD_TSUKUYOMI
    cmp	r1, r0
    beq	.L_F_0805C008_skip_2
.L_F_0805C008_skip_4:
    add	r0, r5, #0
    bl	RemoveCardFromEffectRegister
.L_F_0805C008_skip_2:
    add	r6, #1
    ldrb	r3, [r7, #27]
    lsr	r1, r3, #7
    movs	r0, #63
    ldrb	r4, [r7, #28]
    and	r0, r4
    lsl	r0, r0, #1
    orr	r0, r1
    cmp	r6, r0
    blt	.L_F_0805C008_loop
    bl	.L_F_08061382
    .ltorg

.L_F_0805C0E0:
    movs	r6, #0
    ldr	r4, =PlayerDuelData
    ldr	r7, =PLAYER_DUEL_DATA_SIZE
    mov	r3, r8
    mul	r3, r7
    add	r2, r3, r4
    ldrb	r5, [r2, #27]
    lsr	r1, r5, #7
    movs	r0, #63
    ldrb	r5, [r2, #28]
    and	r0, r5
    lsl	r0, r0, #1
    orr	r0, r1
    cmp	r6, r0
    blt	.L_F_0805C0E0_skip
    bl	.L_F_08061382
.L_F_0805C0E0_skip:
    add	r5, r4, #0
    mov	r9, r7
    add	r7, r3, #0
    add	r4, r2, #0
.L_F_0805C0E0_loop:
    add	r0, r6, r7
    ldr	r2, =0x00002824
    add	r1, r5, r2
    add	r0, r0, r1
    ldrb	r2, [r0, #0]
    movs	r0, #127
    and	r0, r2
    lsl	r1, r0, #2
    add	r1, r1, r0
    lsl	r1, r1, #4
    movs	r0, #128
    and	r0, r2
    lsl	r0, r0, #16
    lsr	r0, r0, #23
    mov	r3, r9
    mul	r3, r0
    add	r0, r3, #0
    add	r1, r1, r0
    add	r1, r1, r5
    ldrh	r1, [r1, #36]
    lsl	r0, r1, #17
    ldr	r1, =card_stats
    lsr	r0, r0, #15
    add	r0, r0, r1
    ldr	r0, [r0, #0]
    movs	r1, #248
    lsl	r1, r1, #17
    and	r0, r1
    lsr	r0, r0, #20
    cmp	r0, #1
    bne	.L_F_0805C0E0_skip_2
    add	r0, r2, #0
    bl	RemoveCardFromEffectRegister
.L_F_0805C0E0_skip_2:
    add	r6, #1
    ldrb	r0, [r4, #27]
    lsr	r1, r0, #7
    movs	r0, #63
    ldrb	r2, [r4, #28]
    and	r0, r2
    lsl	r0, r0, #1
    orr	r0, r1
    cmp	r6, r0
    blt	.L_F_0805C0E0_loop
    bl	.L_F_08061382
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg

.L_F_0805C178:
    movs	r3, #0
    mov	sl, r3
    movs	r6, #0
    ldr	r1, =PlayerDuelData
    ldr	r3, =PLAYER_DUEL_DATA_SIZE
    mov	r0, r8
    mul	r0, r3
    add	r2, r0, r1
    ldrh	r4, [r2, #30]
    lsl	r0, r4, #21
    lsr	r0, r0, #25
    cmp	r6, r0
    blt	.L_F_0805C178_skip
    bl	.L_F_08061382
.L_F_0805C178_skip:
    add	r7, r1, #0
    add	r5, r3, #0
    mov	r9, r2
.L_F_0805C178_loop:
    mov	r0, r8
    mul	r0, r5
    add	r0, r6, r0
    ldr	r2, =0x000029A4
    add	r1, r7, r2
    add	r0, r0, r1
    ldrb	r4, [r0, #0]
    movs	r0, #127
    and	r0, r4
    lsl	r1, r0, #2
    add	r1, r1, r0
    lsl	r1, r1, #4
    movs	r0, #128
    and	r0, r4
    lsl	r0, r0, #24
    lsr	r0, r0, #31
    mul	r0, r5
    add	r1, r1, r0
    add	r1, r1, r7
    ldrh	r1, [r1, #36]
    lsl	r1, r1, #17
    lsr	r0, r1, #17
    cmp	sl, r0
    beq	.L_F_0805C178_skip_2
    add	r1, r0, #0
    mov	sl, r1
    mov	r0, r8
    add	r1, r4, #0
    mov	r2, sp
    bl	BuildTargetListExec
    cmp	r0, #0
    beq	.L_F_0805C178_skip_2
    add	r0, r4, #0
    bl	F_0800B6E8
.L_F_0805C178_skip_2:
    add	r6, #1
    mov	r3, r9
    ldrh	r3, [r3, #30]
    lsl	r0, r3, #21
    lsr	r0, r0, #25
    cmp	r6, r0
    blt	.L_F_0805C178_loop
    bl	.L_F_08061382
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg

.L_F_0805C204:
    movs	r6, #0
.L_F_0805C204_loop_2:
    movs	r5, #0
    ldr	r2, =PLAYER_DUEL_DATA_SIZE
    add	r1, r6, #0
    mul	r1, r2
    ldr	r4, =PlayerDuelData
    add	r0, r1, r4
    ldr	r0, [r0, #28]
    lsl	r0, r0, #12
    lsr	r0, r0, #25
    add	r7, r6, #1
    cmp	r5, r0
    bge	.L_F_0805C204_skip
    mov	sl, r4
    mov	r9, r2
    add	r1, r1, r4
    str	r1, [sp, #136]
.L_F_0805C204_loop:
    mov	r0, r9
    mul	r0, r6
    add	r0, r5, r0
    ldr	r1, =UnkRam_02024B74 - PlayerDuelData
    add	r1, sl
    add	r0, r0, r1
    ldrb	r4, [r0, #0]
    movs	r0, #127
    and	r0, r4
    lsl	r1, r0, #2
    add	r1, r1, r0
    lsl	r1, r1, #4
    movs	r0, #128
    and	r0, r4
    lsl	r0, r0, #16
    lsr	r0, r0, #23
    mov	r2, r9
    mul	r2, r0
    add	r0, r2, #0
    add	r1, r1, r0
    add	r1, sl
    ldrh	r1, [r1, #36]
    lsl	r0, r1, #17
    ldr	r1, =card_stats
    lsr	r0, r0, #15
    add	r0, r0, r1
    ldr	r0, [r0, #0]
    movs	r1, #248
    lsl	r1, r1, #17
    and	r0, r1
    lsr	r0, r0, #20
    cmp	r0, #20
    bhi	.L_F_0805C204_skip_2
    mov	r0, r8
    add	r1, r4, #0
    bl	F_0805AC58
    lsl	r0, r0, #16
    cmp	r0, #0
    beq	.L_F_0805C204_skip_2
    add	r0, r4, #0
    bl	RemoveCardFromEffectRegister
.L_F_0805C204_skip_2:
    add	r5, #1
    ldr	r3, [sp, #136]
    ldr	r0, [r3, #28]
    lsl	r0, r0, #12
    lsr	r0, r0, #25
    cmp	r5, r0
    blt	.L_F_0805C204_loop
.L_F_0805C204_skip:
    add	r6, r7, #0
    cmp	r6, #1
    ble	.L_F_0805C204_loop_2
    bl	.L_F_08061382
    .ltorg

.L_F_0805C2A4:
    movs	r4, #1
    str	r4, [sp, #128]
    movs	r6, #0
    ldr	r1, =PlayerDuelData
    mov	r5, r8
    sub	r0, r4, r5
    ldr	r4, =PLAYER_DUEL_DATA_SIZE
    add	r2, r0, #0
    mul	r2, r4
    add	r3, r2, r1
    ldr	r0, [r3, #28]
    lsl	r0, r0, #12
    lsr	r0, r0, #25
    cmp	r6, r0
    blt	.L_F_0805C2A4_skip
    bl	.L_F_08061382
.L_F_0805C2A4_skip:
    add	r5, r1, #0
    mov	r9, r4
    add	r7, r2, #0
    add	r4, r3, #0
.L_F_0805C2A4_loop:
    add	r0, r6, r7
    ldr	r2, =0x00002924
    add	r1, r5, r2
    add	r0, r0, r1
    ldrb	r2, [r0, #0]
    movs	r0, #127
    and	r0, r2
    lsl	r1, r0, #2
    add	r1, r1, r0
    lsl	r1, r1, #4
    movs	r0, #128
    and	r0, r2
    lsl	r0, r0, #16
    lsr	r0, r0, #23
    mov	r3, r9
    mul	r3, r0
    add	r0, r3, #0
    add	r1, r1, r0
    add	r1, r1, r5
    ldrh	r1, [r1, #36]
    lsl	r0, r1, #17
    ldr	r1, =card_stats
    lsr	r0, r0, #15
    add	r0, r0, r1
    ldr	r0, [r0, #0]
    movs	r1, #248
    lsl	r1, r1, #17
    and	r0, r1
    lsr	r0, r0, #20
    cmp	r0, #20
    bhi	.L_F_0805C2A4_skip_2
    add	r0, r2, #0
    bl	RemoveCardFromEffectRegister
.L_F_0805C2A4_skip_2:
    add	r6, #1
    ldr	r0, [r4, #28]
    lsl	r0, r0, #12
    lsr	r0, r0, #25
    cmp	r6, r0
    blt	.L_F_0805C2A4_loop
    bl	.L_F_08061382
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg

.L_F_0805C334:
    movs	r4, #1
    str	r4, [sp, #128]
    movs	r6, #0
    ldr	r1, =PlayerDuelData
    ldr	r0, =PLAYER_DUEL_DATA_SIZE
    mov	r2, r8
    mul	r2, r0
    add	r3, r2, r1
    ldr	r0, [r3, #28]
    lsl	r0, r0, #12
    lsr	r0, r0, #25
    cmp	r6, r0
    bge	.L_F_0805C334_skip
    add	r7, r1, #0
    add	r5, r2, #0
    add	r4, r3, #0
.L_F_0805C334_loop:
    add	r0, r6, r5
    ldr	r2, =0x00002924
    add	r1, r7, r2
    add	r0, r0, r1
    ldrb	r0, [r0, #0]
    bl	RemoveCardFromEffectRegister
    add	r6, #1
    ldr	r0, [r4, #28]
    lsl	r0, r0, #12
    lsr	r0, r0, #25
    cmp	r6, r0
    blt	.L_F_0805C334_loop
.L_F_0805C334_skip:
    movs	r6, #0
    ldr	r3, =PlayerDuelData
    movs	r0, #1
    mov	r4, r8
    sub	r0, r0, r4
    ldr	r1, =PLAYER_DUEL_DATA_SIZE
    mul	r1, r0
    add	r2, r1, r3
    ldr	r0, [r2, #28]
    lsl	r0, r0, #12
    lsr	r0, r0, #25
    cmp	r6, r0
    blt	.L_F_0805C334_skip_2
    bl	.L_F_08061382
.L_F_0805C334_skip_2:
    add	r7, r3, #0
    add	r5, r1, #0
    add	r4, r2, #0
.L_F_0805C334_loop_2:
    add	r0, r6, r5
    ldr	r2, =0x00002924
    add	r1, r7, r2
    add	r0, r0, r1
    ldrb	r0, [r0, #0]
    bl	RemoveCardFromEffectRegister
    add	r6, #1
    ldr	r0, [r4, #28]
    lsl	r0, r0, #12
    lsr	r0, r0, #25
    cmp	r6, r0
    blt	.L_F_0805C334_loop_2
    bl	.L_F_08061382
    .ltorg

.L_F_0805C3BC:
    movs	r6, #0
    ldr	r1, =PlayerDuelData
    ldr	r3, =PLAYER_DUEL_DATA_SIZE
    mov	r0, r8
    mul	r0, r3
    add	r2, r0, r1
    ldrh	r4, [r2, #28]
    lsl	r0, r4, #19
    lsr	r0, r0, #25
    cmp	r6, r0
    blt	.L_F_0805C3BC_skip
    bl	.L_F_08061382
.L_F_0805C3BC_skip:
    add	r5, r1, #0
    add	r4, r3, #0
    add	r7, r2, #0
.L_F_0805C3BC_loop:
    mov	r0, r8
    mul	r0, r4
    add	r0, r6, r0
    ldr	r2, =0x000028A4
    add	r1, r5, r2
    add	r0, r0, r1
    ldrb	r0, [r0, #0]
    add	r2, r0, #0
    movs	r0, #127
    and	r0, r2
    lsl	r1, r0, #2
    add	r1, r1, r0
    lsl	r1, r1, #4
    movs	r0, #128
    and	r0, r2
    lsl	r0, r0, #16
    lsr	r0, r0, #23
    mul	r0, r4
    add	r1, r1, r0
    add	r1, r1, r5
    ldrh	r1, [r1, #36]
    lsl	r0, r1, #17
    ldr	r1, =card_number_to_id
    lsr	r0, r0, #16
    add	r0, r0, r1
    ldrh	r1, [r0, #0]
    ldr	r0, =CARD_POLYMERIZATION
    cmp	r1, r0
    beq	.L_F_0805C3BC_skip_2
    add	r0, #30
    cmp	r1, r0
    bne	.L_F_0805C3BC_skip_3
.L_F_0805C3BC_skip_2:
    add	r0, r2, #0
    bl	RemoveCardFromEffectRegister
.L_F_0805C3BC_skip_3:
    add	r6, #1
    ldrh	r3, [r7, #28]
    lsl	r0, r3, #19
    lsr	r0, r0, #25
    cmp	r6, r0
    blt	.L_F_0805C3BC_loop
    bl	.L_F_08061382
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg

.L_F_0805C448:
    movs	r4, #1
    str	r4, [sp, #128]
    movs	r6, #0
    ldr	r1, =PlayerDuelData
    ldr	r2, =PLAYER_DUEL_DATA_SIZE
    mov	r0, r8
    mul	r0, r2
    add	r0, r0, r1
    ldrh	r0, [r0, #28]
    lsl	r0, r0, #19
    lsr	r0, r0, #25
    cmp	r6, r0
    blt	.L_F_0805C448_skip
    bl	.L_F_08061382
.L_F_0805C448_skip:
    ldr	r5, =UnkRam_02020620
    mov	r9, r5
.L_F_0805C448_loop_2:
    mov	r0, r8
    mul	r0, r2
    add	r0, r6, r0
    ldr	r7, =UnkRam_02024AF4 - PlayerDuelData
    add	r1, r1, r7
    add	r0, r0, r1
    ldrb	r1, [r0, #0]
    movs	r3, #1
    movs	r5, #0
    add	r7, r6, #1
    mov	r0, r9
    ldrh	r0, [r0, #0]
    cmp	r5, r0
    bge	.L_F_0805C448_skip_2
    ldr	r4, =UnkRam_02020622
    sub	r0, r4, #2
    ldrh	r2, [r0, #0]
.L_F_0805C448_loop:
    add	r0, r5, r4
    ldrb	r0, [r0, #0]
    cmp	r1, r0
    bne	.L_F_0805C448_skip_3
    movs	r3, #0
.L_F_0805C448_skip_3:
    add	r5, #1
    cmp	r5, r2
    bge	.L_F_0805C448_skip_2
    cmp	r3, #0
    bne	.L_F_0805C448_loop
.L_F_0805C448_skip_2:
    cmp	r3, #0
    beq	.L_F_0805C448_skip_4
    add	r0, r1, #0
    bl	RemoveCardFromEffectRegister
.L_F_0805C448_skip_4:
    add	r6, r7, #0
    ldr	r1, =PlayerDuelData
    ldr	r2, =PLAYER_DUEL_DATA_SIZE
    mov	r0, r8
    mul	r0, r2
    add	r0, r0, r1
    ldrh	r0, [r0, #28]
    lsl	r0, r0, #19
    lsr	r0, r0, #25
    cmp	r6, r0
    blt	.L_F_0805C448_loop_2
    bl	.L_F_08061382
    .ltorg

.L_F_0805C4D8:
    movs	r6, #0
    ldr	r1, =PlayerDuelData
    ldr	r2, [sp, #132]
    mov	r3, r8
    sub	r0, r2, r3
    ldr	r4, =PLAYER_DUEL_DATA_SIZE
    add	r2, r0, #0
    mul	r2, r4
    add	r3, r2, r1
    ldr	r0, [r3, #28]
    lsl	r0, r0, #12
    lsr	r0, r0, #25
    cmp	r6, r0
    blt	.L_F_0805C4D8_skip
    bl	.L_F_08061382
.L_F_0805C4D8_skip:
    add	r5, r1, #0
    mov	r9, r4
    add	r7, r2, #0
    add	r4, r3, #0
.L_F_0805C4D8_loop:
    add	r0, r6, r7
    ldr	r2, =0x00002924
    add	r1, r5, r2
    add	r0, r0, r1
    ldrb	r2, [r0, #0]
    movs	r0, #127
    and	r0, r2
    lsl	r1, r0, #2
    add	r1, r1, r0
    lsl	r1, r1, #4
    movs	r0, #128
    and	r0, r2
    lsl	r0, r0, #16
    lsr	r0, r0, #23
    mov	r3, r9
    mul	r3, r0
    add	r0, r3, #0
    add	r1, r1, r0
    add	r1, r1, r5
    ldrh	r1, [r1, #36]
    lsl	r0, r1, #17
    ldr	r1, =card_stats
    lsr	r0, r0, #15
    add	r0, r0, r1
    ldr	r0, [r0, #0]
    movs	r1, #248
    lsl	r1, r1, #17
    and	r0, r1
    lsr	r0, r0, #20
    cmp	r0, #22
    bne	.L_F_0805C4D8_skip_2
    add	r0, r2, #0
    bl	RemoveCardFromEffectRegister
.L_F_0805C4D8_skip_2:
    add	r6, #1
    ldr	r0, [r4, #28]
    lsl	r0, r0, #12
    lsr	r0, r0, #25
    cmp	r6, r0
    blt	.L_F_0805C4D8_loop
    bl	.L_F_08061382
    .ltorg

.L_F_0805C564:
    movs	r6, #0
    ldr	r3, =PlayerDuelData
    ldr	r2, =PLAYER_DUEL_DATA_SIZE
    mov	r0, r8
    mul	r0, r2
    add	r0, r0, r3
    ldrh	r0, [r0, #28]
    lsl	r0, r0, #19
    lsr	r0, r0, #25
    cmp	r6, r0
    blt	.L_F_0805C564_skip
    bl	.L_F_08061382
.L_F_0805C564_skip:
    mov	r0, r8
    mul	r0, r2
    add	r0, r6, r0
    ldr	r5, =UnkRam_02024AF4 - PlayerDuelData
    add	r1, r3, r5
    add	r0, r0, r1
    ldrb	r0, [r0, #0]
    mov	sl, r0
    movs	r0, #127
    mov	r7, sl
    and	r0, r7
    lsl	r1, r0, #2
    add	r1, r1, r0
    lsl	r1, r1, #4
    movs	r0, #128
    and	r0, r7
    lsl	r0, r0, #16
    lsr	r0, r0, #23
    mul	r0, r2
    add	r1, r1, r0
    add	r1, r1, r3
    ldrh	r1, [r1, #36]
    lsl	r0, r1, #17
    lsr	r5, r0, #17
    ldr	r1, =card_stats
    lsl	r0, r5, #2
    add	r0, r0, r1
    ldr	r2, [r0, #0]
    movs	r0, #248
    lsl	r0, r0, #17
    and	r0, r2
    lsr	r0, r0, #20
    mov	r9, r1
    cmp	r0, #20
    bls	.L_F_0805C564_skip_2
    b	.L_F_0805C564_skip_3
.L_F_0805C564_skip_2:
    lsl	r0, r2, #14
    lsr	r0, r0, #23
    lsl	r1, r0, #2
    add	r1, r1, r0
    ldr	r0, =0x000002EE
    cmp	r1, r0
    ble	.L_F_0805C564_skip_4
    b	.L_F_0805C564_skip_3
.L_F_0805C564_skip_4:
    movs	r7, #0
    ldr	r1, =0xFFFFECCD
    add	r0, r4, r1
    cmp	r0, #15
    bhi	.L_F_0805C564_case_2
    lsl	r0, r0, #2
    ldr	r1, =.L_F_0805C564_jumptable
    add	r0, r0, r1
    ldr	r0, [r0, #0]
    mov	pc, r0
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_F_0805C564_jumptable:
    .word .L_F_0805C564_case
    .word .L_F_0805C564_case_2
    .word .L_F_0805C564_case_3
    .word .L_F_0805C564_case_2
    .word .L_F_0805C564_case_2
    .word .L_F_0805C564_case_2
    .word .L_F_0805C564_case_2
    .word .L_F_0805C564_case_2
    .word .L_F_0805C564_case_2
    .word .L_F_0805C564_case_4
    .word .L_F_0805C564_case_2
    .word .L_F_0805C564_case_5
    .word .L_F_0805C564_case_6
    .word .L_F_0805C564_case_2
    .word .L_F_0805C564_case_2
    .word .L_F_0805C564_case_7
.L_F_0805C564_case:
    movs	r1, #0
    lsl	r0, r5, #2
    add	r0, r9
    ldr	r0, [r0, #0]
    lsr	r0, r0, #29
    cmp	r0, #5
    bne	.L_F_0805C564_skip_5
    b	.L_F_0805C564_skip_6
.L_F_0805C564_case_3:
    movs	r1, #0
    lsl	r0, r5, #2
    add	r0, r9
    ldr	r0, [r0, #0]
    lsr	r0, r0, #29
    cmp	r0, #4
    bne	.L_F_0805C564_skip_5
    b	.L_F_0805C564_skip_6
.L_F_0805C564_case_4:
    movs	r1, #0
    lsl	r0, r5, #2
    add	r0, r9
    ldr	r0, [r0, #0]
    lsr	r0, r0, #29
    cmp	r0, #1
    bne	.L_F_0805C564_skip_5
    b	.L_F_0805C564_skip_6
.L_F_0805C564_case_5:
    movs	r1, #0
    lsl	r0, r5, #2
    add	r0, r9
    ldr	r0, [r0, #0]
    lsr	r0, r0, #29
    cmp	r0, #3
    bne	.L_F_0805C564_skip_5
    b	.L_F_0805C564_skip_6
.L_F_0805C564_case_6:
    movs	r1, #0
    lsl	r0, r5, #2
    add	r0, r9
    ldr	r0, [r0, #0]
    lsr	r0, r0, #29
    cmp	r0, #6
    bne	.L_F_0805C564_skip_5
    b	.L_F_0805C564_skip_6
.L_F_0805C564_case_7:
    movs	r1, #0
    lsl	r0, r5, #2
    add	r0, r9
    ldr	r0, [r0, #0]
    lsr	r0, r0, #29
    cmp	r0, #2
    bne	.L_F_0805C564_skip_5
.L_F_0805C564_skip_6:
    movs	r1, #1
.L_F_0805C564_skip_5:
    add	r7, r1, #0
.L_F_0805C564_case_2:
    add	r0, r5, #0
    bl	F_080DD328
    cmp	r0, #0
    beq	.L_F_0805C564_skip_7
    movs	r7, #0
.L_F_0805C564_skip_7:
    ldr	r1, =card_number_to_id
    lsl	r0, r5, #1
    add	r0, r0, r1
    ldrh	r1, [r0, #0]
    ldr	r0, =CARD_TSUKUYOMI
    cmp	r1, r0
    beq	.L_F_0805C564_skip_8
    cmp	r1, r0
    bgt	.L_F_0805C564_skip_9
    ldr	r0, =CARD_DARK_DUST_SPIRIT
    cmp	r1, r0
    beq	.L_F_0805C564_skip_8
    cmp	r1, r0
    bgt	.L_F_0805C564_skip_10
    sub	r0, #32
    cmp	r1, r0
    bgt	.L_F_0805C564_skip_11
    sub	r0, #10
    cmp	r1, r0
    blt	.L_F_0805C564_skip_11
    b	.L_F_0805C564_skip_8
    .ltorg
.L_F_0805C564_skip_10:
    ldr	r0, =0x00001654
    b	.L_F_0805C564_skip_12
    .ltorg
.L_F_0805C564_skip_9:
    ldr	r0, =CARD_KING_OF_THE_SKULL_SERVANTS
    cmp	r1, r0
    beq	.L_F_0805C564_skip_8
    cmp	r1, r0
    bgt	.L_F_0805C564_skip_13
    ldr	r0, =CARD_GREN_MAJU_DA_EIZA
    cmp	r1, r0
    beq	.L_F_0805C564_skip_8
    ldr	r0, =0x000018B4
.L_F_0805C564_skip_12:
    cmp	r1, r0
    beq	.L_F_0805C564_skip_8
    b	.L_F_0805C564_skip_11
    .ltorg
.L_F_0805C564_skip_13:
    ldr	r0, =CARD_UFOROID_FIGHTER
    cmp	r1, r0
    beq	.L_F_0805C564_skip_8
    add	r0, #32
    cmp	r1, r0
    bne	.L_F_0805C564_skip_11
.L_F_0805C564_skip_8:
    movs	r7, #0
.L_F_0805C564_skip_11:
    cmp	r7, #0
    beq	.L_F_0805C564_skip_3
    mov	r0, sl
    bl	RemoveCardFromEffectRegister
.L_F_0805C564_skip_3:
    add	r6, #1
    ldr	r3, =PlayerDuelData
    ldr	r2, =PLAYER_DUEL_DATA_SIZE
    mov	r0, r8
    mul	r0, r2
    add	r0, r0, r3
    ldrh	r0, [r0, #28]
    lsl	r0, r0, #19
    lsr	r0, r0, #25
    cmp	r6, r0
    bge	.L_F_0805C564_skip_14
    b	.L_F_0805C564_skip
.L_F_0805C564_skip_14:
    bl	.L_F_08061382
    .ltorg

.L_F_0805C758:
    movs	r6, #0
    ldr	r1, =PlayerDuelData
    ldr	r3, =PLAYER_DUEL_DATA_SIZE
    mov	r0, r8
    mul	r0, r3
    add	r2, r0, r1
    ldrh	r4, [r2, #28]
    lsl	r0, r4, #19
    lsr	r0, r0, #25
    cmp	r6, r0
    blt	.L_F_0805C758_skip
    bl	.L_F_08061382
.L_F_0805C758_skip:
    mov	r9, r1
    add	r7, r3, #0
    mov	sl, r2
.L_F_0805C758_loop:
    mov	r0, r8
    mul	r0, r7
    add	r0, r6, r0
    ldr	r1, =UnkRam_02024AF4 - PlayerDuelData
    add	r1, r9
    add	r0, r0, r1
    ldrb	r5, [r0, #0]
    movs	r0, #127
    and	r0, r5
    lsl	r1, r0, #2
    add	r1, r1, r0
    lsl	r1, r1, #4
    movs	r0, #128
    and	r0, r5
    lsl	r0, r0, #16
    lsr	r0, r0, #23
    mul	r0, r7
    add	r1, r1, r0
    mov	r0, r9
    add	r4, r1, r0
    ldrh	r1, [r4, #36]
    lsl	r0, r1, #17
    lsr	r2, r0, #17
    ldr	r1, =card_stats
    lsl	r0, r2, #2
    add	r0, r0, r1
    ldr	r1, [r0, #0]
    movs	r0, #248
    lsl	r0, r0, #17
    and	r0, r1
    lsr	r0, r0, #20
    cmp	r0, #2
    bne	.L_F_0805C758_skip_2
    ldr	r3, =0x000001FF
    add	r0, r3, #0
    and	r0, r1
    lsl	r1, r0, #2
    add	r1, r1, r0
    movs	r0, #250
    lsl	r0, r0, #2
    cmp	r1, r0
    bgt	.L_F_0805C758_skip_2
    add	r0, r2, #0
    bl	F_080DD328
    cmp	r0, #0
    bne	.L_F_0805C758_skip_2
    ldr	r1, =card_number_to_id
    ldrh	r4, [r4, #36]
    lsl	r0, r4, #17
    lsr	r0, r0, #16
    add	r0, r0, r1
    ldrh	r1, [r0, #0]
    ldr	r0, =CARD_LOST_GUARDIAN
    cmp	r1, r0
    beq	.L_F_0805C758_skip_2
    cmp	r1, r0
    bgt	.L_F_0805C758_skip_3
    ldr	r0, =CARD_GRADIUS_OPTION
    cmp	r1, r0
    beq	.L_F_0805C758_skip_2
    ldr	r0, =0x000016CA
    b	.L_F_0805C758_skip_4
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_F_0805C758_skip_3:
    ldr	r0, =CARD_MEGAROCK_DRAGON
    cmp	r1, r0
    beq	.L_F_0805C758_skip_2
    add	r0, #71
.L_F_0805C758_skip_4:
    cmp	r1, r0
    beq	.L_F_0805C758_skip_2
    add	r0, r5, #0
    bl	RemoveCardFromEffectRegister
.L_F_0805C758_skip_2:
    add	r6, #1
    mov	r4, sl
    ldrh	r4, [r4, #28]
    lsl	r0, r4, #19
    lsr	r0, r0, #25
    cmp	r6, r0
    blt	.L_F_0805C758_loop
    bl	.L_F_08061382
    .ltorg

.L_F_0805C844:
    movs	r6, #0
    ldr	r1, =PlayerDuelData
    ldr	r3, =PLAYER_DUEL_DATA_SIZE
    mov	r0, r8
    mul	r0, r3
    add	r2, r0, r1
    ldrh	r5, [r2, #28]
    lsl	r0, r5, #19
    lsr	r0, r0, #25
    cmp	r6, r0
    blt	.L_F_0805C844_skip
    bl	.L_F_08061382
.L_F_0805C844_skip:
    add	r5, r1, #0
    add	r4, r3, #0
    add	r7, r2, #0
.L_F_0805C844_loop:
    mov	r0, r8
    mul	r0, r4
    add	r0, r6, r0
    ldr	r2, =0x000028A4
    add	r1, r5, r2
    add	r0, r0, r1
    ldrb	r2, [r0, #0]
    movs	r0, #127
    and	r0, r2
    lsl	r1, r0, #2
    add	r1, r1, r0
    lsl	r1, r1, #4
    movs	r0, #128
    and	r0, r2
    lsl	r0, r0, #16
    lsr	r0, r0, #23
    mul	r0, r4
    add	r1, r1, r0
    add	r1, r1, r5
    ldrh	r1, [r1, #36]
    lsl	r0, r1, #17
    ldr	r1, =card_stats
    lsr	r0, r0, #15
    add	r0, r0, r1
    ldr	r1, [r0, #0]
    movs	r0, #248
    lsl	r0, r0, #17
    and	r0, r1
    lsr	r0, r0, #20
    cmp	r0, #20
    bhi	.L_F_0805C844_skip_2
    movs	r0, #192
    lsl	r0, r0, #12
    and	r1, r0
    lsr	r0, r1, #18
    cmp	r0, #3
    bne	.L_F_0805C844_skip_2
    add	r0, r2, #0
    bl	RemoveCardFromEffectRegister
.L_F_0805C844_skip_2:
    add	r6, #1
    ldrh	r3, [r7, #28]
    lsl	r0, r3, #19
    lsr	r0, r0, #25
    cmp	r6, r0
    blt	.L_F_0805C844_loop
    bl	.L_F_08061382
    .ltorg

.L_F_0805C8D4:
    movs	r6, #0
    ldr	r1, =PlayerDuelData
    ldr	r5, =PLAYER_DUEL_DATA_SIZE
    mov	r2, r8
    mul	r2, r5
    add	r3, r2, r1
    ldrh	r7, [r3, #28]
    lsl	r0, r7, #19
    lsr	r0, r0, #25
    cmp	r6, r0
    blt	.L_F_0805C8D4_skip
    bl	.L_F_08061382
.L_F_0805C8D4_skip:
    add	r7, r1, #0
    mov	sl, r5
    mov	r9, r2
    add	r5, r3, #0
.L_F_0805C8D4_loop:
    mov	r1, r9
    add	r0, r6, r1
    ldr	r2, =0x000028A4
    add	r1, r7, r2
    add	r0, r0, r1
    ldrb	r2, [r0, #0]
    movs	r0, #127
    and	r0, r2
    lsl	r1, r0, #2
    add	r1, r1, r0
    lsl	r1, r1, #4
    movs	r0, #128
    and	r0, r2
    lsl	r0, r0, #16
    lsr	r0, r0, #23
    mov	r3, sl
    mul	r3, r0
    add	r0, r3, #0
    add	r1, r1, r0
    add	r1, r1, r7
    ldrh	r1, [r1, #36]
    lsl	r0, r1, #17
    ldr	r1, =card_number_to_id
    lsr	r0, r0, #16
    add	r0, r0, r1
    ldrh	r0, [r0, #0]
    cmp	r0, r4
    bne	.L_F_0805C8D4_skip_2
    add	r0, r2, #0
    bl	RemoveCardFromEffectRegister
.L_F_0805C8D4_skip_2:
    add	r6, #1
    ldrh	r1, [r5, #28]
    lsl	r0, r1, #19
    lsr	r0, r0, #25
    cmp	r6, r0
    blt	.L_F_0805C8D4_loop
    bl	.L_F_08061382
    .ltorg

.L_F_0805C954:
    movs	r6, #0
    ldr	r1, =PlayerDuelData
    ldr	r3, =PLAYER_DUEL_DATA_SIZE
    mov	r0, r8
    mul	r0, r3
    add	r2, r0, r1
    ldrh	r4, [r2, #28]
    lsl	r0, r4, #19
    lsr	r0, r0, #25
    cmp	r6, r0
    blt	.L_F_0805C954_skip
    bl	.L_F_08061382
.L_F_0805C954_skip:
    add	r5, r1, #0
    add	r4, r3, #0
    add	r7, r2, #0
.L_F_0805C954_loop:
    mov	r0, r8
    mul	r0, r4
    add	r0, r6, r0
    ldr	r2, =0x000028A4
    add	r1, r5, r2
    add	r0, r0, r1
    ldrb	r2, [r0, #0]
    movs	r0, #127
    and	r0, r2
    lsl	r1, r0, #2
    add	r1, r1, r0
    lsl	r1, r1, #4
    movs	r0, #128
    and	r0, r2
    lsl	r0, r0, #16
    lsr	r0, r0, #23
    mul	r0, r4
    add	r1, r1, r0
    add	r1, r1, r5
    ldrh	r1, [r1, #36]
    lsl	r0, r1, #17
    ldr	r1, =card_stats
    lsr	r0, r0, #15
    add	r0, r0, r1
    ldr	r1, [r0, #0]
    movs	r0, #248
    lsl	r0, r0, #17
    and	r0, r1
    lsr	r0, r0, #20
    cmp	r0, #22
    bne	.L_F_0805C954_skip_2
    movs	r0, #224
    lsl	r0, r0, #12
    and	r1, r0
    lsr	r0, r1, #17
    cmp	r0, #6
    bne	.L_F_0805C954_skip_2
    add	r0, r2, #0
    bl	RemoveCardFromEffectRegister
.L_F_0805C954_skip_2:
    add	r6, #1
    ldrh	r3, [r7, #28]
    lsl	r0, r3, #19
    lsr	r0, r0, #25
    cmp	r6, r0
    blt	.L_F_0805C954_loop
    bl	.L_F_08061382
    .ltorg

.L_F_0805C9E4:
    movs	r6, #0
    ldr	r1, =PlayerDuelData
    ldr	r3, =PLAYER_DUEL_DATA_SIZE
    mov	r0, r8
    mul	r0, r3
    add	r2, r0, r1
    ldr	r0, [r2, #28]
    lsl	r0, r0, #12
    lsr	r0, r0, #25
    cmp	r6, r0
    blt	.L_F_0805C9E4_skip
    bl	.L_F_08061382
.L_F_0805C9E4_skip:
    add	r7, r1, #0
    add	r5, r3, #0
    ldr	r4, =card_stats
    mov	sl, r4
    mov	r9, r2
.L_F_0805C9E4_loop:
    mov	r0, r8
    mul	r0, r5
    add	r0, r6, r0
    ldr	r2, =0x00002924
    add	r1, r7, r2
    add	r0, r0, r1
    ldrb	r4, [r0, #0]
    movs	r0, #127
    and	r0, r4
    lsl	r1, r0, #2
    add	r1, r1, r0
    lsl	r1, r1, #4
    movs	r0, #128
    and	r0, r4
    lsl	r0, r0, #16
    lsr	r0, r0, #23
    mul	r0, r5
    add	r1, r1, r0
    add	r1, r1, r7
    ldrh	r1, [r1, #36]
    lsl	r0, r1, #17
    lsr	r0, r0, #15
    add	r0, sl
    ldr	r0, [r0, #0]
    movs	r1, #248
    lsl	r1, r1, #17
    and	r0, r1
    lsr	r0, r0, #20
    cmp	r0, #20
    bhi	.L_F_0805C9E4_skip_2
    mov	r0, r8
    add	r1, r4, #0
    bl	F_0805AC58
    lsl	r0, r0, #16
    cmp	r0, #0
    beq	.L_F_0805C9E4_skip_2
    add	r0, r4, #0
    bl	RemoveCardFromEffectRegister
.L_F_0805C9E4_skip_2:
    add	r6, #1
    mov	r3, r9
    ldr	r0, [r3, #28]
    lsl	r0, r0, #12
    lsr	r0, r0, #25
    cmp	r6, r0
    blt	.L_F_0805C9E4_loop
    bl	.L_F_08061382
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg

.L_F_0805CA7C:
    movs	r6, #0
    ldr	r1, =PlayerDuelData
    ldr	r3, =PLAYER_DUEL_DATA_SIZE
    mov	r0, r8
    mul	r0, r3
    add	r2, r0, r1
    ldr	r0, [r2, #28]
    lsl	r0, r0, #12
    lsr	r0, r0, #25
    cmp	r6, r0
    blt	.L_F_0805CA7C_skip
    bl	.L_F_08061382
.L_F_0805CA7C_skip:
    add	r7, r1, #0
    add	r5, r3, #0
    mov	r9, r2
.L_F_0805CA7C_loop:
    mov	r0, r8
    mul	r0, r5
    add	r0, r6, r0
    ldr	r4, =0x00002924
    add	r1, r7, r4
    add	r0, r0, r1
    ldrb	r4, [r0, #0]
    movs	r0, #127
    and	r0, r4
    lsl	r1, r0, #2
    add	r1, r1, r0
    lsl	r1, r1, #4
    movs	r0, #128
    and	r0, r4
    lsl	r0, r0, #16
    lsr	r0, r0, #23
    mul	r0, r5
    add	r1, r1, r0
    add	r1, r1, r7
    ldrh	r1, [r1, #36]
    lsl	r0, r1, #17
    ldr	r1, =card_stats
    lsr	r0, r0, #15
    add	r0, r0, r1
    ldr	r0, [r0, #0]
    movs	r1, #248
    lsl	r1, r1, #17
    and	r0, r1
    lsr	r0, r0, #20
    cmp	r0, #20
    bhi	.L_F_0805CA7C_skip_2
    mov	r0, r8
    add	r1, r4, #0
    bl	F_0805AC58
    lsl	r0, r0, #16
    cmp	r0, #0
    beq	.L_F_0805CA7C_skip_2
    cmp	r4, sl
    beq	.L_F_0805CA7C_skip_2
    add	r0, r4, #0
    bl	RemoveCardFromEffectRegister
.L_F_0805CA7C_skip_2:
    add	r6, #1
    mov	r1, r9
    ldr	r0, [r1, #28]
    lsl	r0, r0, #12
    lsr	r0, r0, #25
    cmp	r6, r0
    blt	.L_F_0805CA7C_loop
    bl	.L_F_08061382
    .ltorg

.L_F_0805CB14:
    movs	r2, #0
    str	r2, [sp, #132]
    movs	r6, #0
    ldr	r1, =PlayerDuelData
    ldr	r3, =PLAYER_DUEL_DATA_SIZE
    mov	r0, r8
    mul	r0, r3
    add	r2, r0, r1
    ldr	r0, [r2, #28]
    lsl	r0, r0, #12
    lsr	r0, r0, #25
    cmp	r6, r0
    blt	.L_F_0805CB14_skip
    bl	.L_F_08061382
.L_F_0805CB14_skip:
    add	r7, r1, #0
    add	r5, r3, #0
    mov	r9, r2
.L_F_0805CB14_loop:
    mov	r0, r8
    mul	r0, r5
    add	r0, r6, r0
    ldr	r3, =0x00002924
    add	r1, r7, r3
    add	r0, r0, r1
    ldrb	r4, [r0, #0]
    movs	r0, #127
    and	r0, r4
    lsl	r1, r0, #2
    add	r1, r1, r0
    lsl	r1, r1, #4
    movs	r0, #128
    and	r0, r4
    lsl	r0, r0, #16
    lsr	r0, r0, #23
    mul	r0, r5
    add	r1, r1, r0
    add	r1, r1, r7
    ldrh	r1, [r1, #36]
    lsl	r0, r1, #17
    lsr	r2, r0, #17
    ldr	r1, =card_stats
    lsl	r0, r2, #2
    add	r0, r0, r1
    ldr	r1, [r0, #0]
    movs	r0, #248
    lsl	r0, r0, #17
    and	r0, r1
    lsr	r0, r0, #20
    cmp	r0, #20
    bhi	.L_F_0805CB14_skip_2
    lsl	r0, r1, #14
    lsr	r0, r0, #23
    lsl	r1, r0, #2
    add	r1, r1, r0
    ldr	r0, =0x000002EE
    cmp	r1, r0
    bgt	.L_F_0805CB14_skip_2
    add	r0, r2, #0
    bl	F_080DD1CC
    cmp	r0, #0
    bne	.L_F_0805CB14_skip_2
    add	r0, r4, #0
    bl	RemoveCardFromEffectRegister
.L_F_0805CB14_skip_2:
    add	r6, #1
    mov	r4, r9
    ldr	r0, [r4, #28]
    lsl	r0, r0, #12
    lsr	r0, r0, #25
    cmp	r6, r0
    blt	.L_F_0805CB14_loop
    bl	.L_F_08061382
    .ltorg

.L_F_0805CBBC:
    movs	r6, #0
    ldr	r1, =PlayerDuelData
    ldr	r3, =PLAYER_DUEL_DATA_SIZE
    mov	r0, r8
    mul	r0, r3
    add	r2, r0, r1
    ldrh	r5, [r2, #28]
    lsl	r0, r5, #19
    lsr	r0, r0, #25
    cmp	r6, r0
    blt	.L_F_0805CBBC_skip
    bl	.L_F_08061382
.L_F_0805CBBC_skip:
    add	r5, r1, #0
    add	r4, r3, #0
    add	r7, r2, #0
.L_F_0805CBBC_loop:
    mov	r0, r8
    mul	r0, r4
    add	r0, r6, r0
    ldr	r2, =0x000028A4
    add	r1, r5, r2
    add	r0, r0, r1
    ldrb	r2, [r0, #0]
    movs	r0, #127
    and	r0, r2
    lsl	r1, r0, #2
    add	r1, r1, r0
    lsl	r1, r1, #4
    movs	r0, #128
    and	r0, r2
    lsl	r0, r0, #16
    lsr	r0, r0, #23
    mul	r0, r4
    add	r1, r1, r0
    add	r1, r1, r5
    ldrh	r1, [r1, #36]
    lsl	r0, r1, #17
    ldr	r1, =card_number_to_id
    lsr	r0, r0, #16
    add	r0, r0, r1
    ldrh	r1, [r0, #0]
    ldr	r0, =CARD_CYBER_HARPIE_LADY
    cmp	r1, r0
    beq	.L_F_0805CBBC_skip_2
    cmp	r1, r0
    bgt	.L_F_0805CBBC_skip_3
    ldr	r0, =CARD_HARPIE_LADY
    cmp	r1, r0
    beq	.L_F_0805CBBC_skip_2
    b	.L_F_0805CBBC_skip_4
    .ltorg
.L_F_0805CBBC_skip_3:
    ldr	r0, =CARD_HARPIE_LADY_3
    cmp	r1, r0
    bgt	.L_F_0805CBBC_skip_4
    sub	r0, #2
    cmp	r1, r0
    blt	.L_F_0805CBBC_skip_4
.L_F_0805CBBC_skip_2:
    add	r0, r2, #0
    bl	RemoveCardFromEffectRegister
.L_F_0805CBBC_skip_4:
    add	r6, #1
    ldrh	r3, [r7, #28]
    lsl	r0, r3, #19
    lsr	r0, r0, #25
    cmp	r6, r0
    blt	.L_F_0805CBBC_loop
    bl	.L_F_08061382
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg

.L_F_0805CC60:
    movs	r6, #0
    ldr	r1, =PlayerDuelData
    ldr	r4, =PLAYER_DUEL_DATA_SIZE
    mov	r2, r8
    mul	r2, r4
    add	r3, r2, r1
    ldrh	r5, [r3, #28]
    lsl	r0, r5, #19
    lsr	r0, r0, #25
    cmp	r6, r0
    blt	.L_F_0805CC60_skip
    bl	.L_F_08061382
.L_F_0805CC60_skip:
    add	r5, r1, #0
    mov	r9, r4
    add	r7, r2, #0
    add	r4, r3, #0
.L_F_0805CC60_loop:
    add	r0, r6, r7
    ldr	r2, =0x000028A4
    add	r1, r5, r2
    add	r0, r0, r1
    ldrb	r2, [r0, #0]
    movs	r0, #127
    and	r0, r2
    lsl	r1, r0, #2
    add	r1, r1, r0
    lsl	r1, r1, #4
    movs	r0, #128
    and	r0, r2
    lsl	r0, r0, #16
    lsr	r0, r0, #23
    mov	r3, r9
    mul	r3, r0
    add	r0, r3, #0
    add	r1, r1, r0
    add	r1, r1, r5
    ldrh	r1, [r1, #36]
    lsl	r0, r1, #17
    ldr	r1, =card_stats
    lsr	r0, r0, #15
    add	r0, r0, r1
    ldr	r0, [r0, #0]
    movs	r1, #248
    lsl	r1, r1, #17
    and	r0, r1
    lsr	r0, r0, #20
    cmp	r0, #22
    bne	.L_F_0805CC60_skip_2
    add	r0, r2, #0
    bl	RemoveCardFromEffectRegister
.L_F_0805CC60_skip_2:
    add	r6, #1
    ldrh	r1, [r4, #28]
    lsl	r0, r1, #19
    lsr	r0, r0, #25
    cmp	r6, r0
    blt	.L_F_0805CC60_loop
    bl	.L_F_08061382
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg

.L_F_0805CCE8:
    movs	r2, #0
    str	r2, [sp, #132]
    movs	r6, #0
    ldr	r1, =PlayerDuelData
    ldr	r3, =PLAYER_DUEL_DATA_SIZE
    mov	r0, r8
    mul	r0, r3
    add	r2, r0, r1
    ldrh	r4, [r2, #28]
    lsl	r0, r4, #19
    lsr	r0, r0, #25
    cmp	r6, r0
    blt	.L_F_0805CCE8_skip
    bl	.L_F_08061382
.L_F_0805CCE8_skip:
    add	r5, r1, #0
    add	r4, r3, #0
    add	r7, r2, #0
.L_F_0805CCE8_loop:
    mov	r0, r8
    mul	r0, r4
    add	r0, r6, r0
    ldr	r2, =0x000028A4
    add	r1, r5, r2
    add	r0, r0, r1
    ldrb	r2, [r0, #0]
    movs	r0, #127
    and	r0, r2
    lsl	r1, r0, #2
    add	r1, r1, r0
    lsl	r1, r1, #4
    movs	r0, #128
    and	r0, r2
    lsl	r0, r0, #16
    lsr	r0, r0, #23
    mul	r0, r4
    add	r1, r1, r0
    add	r1, r1, r5
    ldrh	r1, [r1, #36]
    lsl	r0, r1, #17
    ldr	r1, =card_stats
    lsr	r0, r0, #15
    add	r0, r0, r1
    ldr	r1, [r0, #0]
    movs	r0, #248
    lsl	r0, r0, #17
    and	r0, r1
    lsr	r0, r0, #20
    cmp	r0, #15
    bne	.L_F_0805CCE8_skip_2
    movs	r0, #240
    lsl	r0, r0, #21
    and	r1, r0
    lsr	r0, r1, #25
    cmp	r0, #4
    bhi	.L_F_0805CCE8_skip_2
    add	r0, r2, #0
    bl	RemoveCardFromEffectRegister
.L_F_0805CCE8_skip_2:
    add	r6, #1
    ldrh	r3, [r7, #28]
    lsl	r0, r3, #19
    lsr	r0, r0, #25
    cmp	r6, r0
    blt	.L_F_0805CCE8_loop
    bl	.L_F_08061382
    .ltorg

.L_F_0805CD7C:
    movs	r4, #0
    str	r4, [sp, #132]
    movs	r6, #0
    ldr	r1, =PlayerDuelData
    ldr	r3, =PLAYER_DUEL_DATA_SIZE
    mov	r0, r8
    mul	r0, r3
    add	r2, r0, r1
    ldr	r0, [r2, #28]
    lsl	r0, r0, #12
    lsr	r0, r0, #25
    cmp	r6, r0
    blt	.L_F_0805CD7C_skip
    bl	.L_F_08061382
.L_F_0805CD7C_skip:
    add	r5, r1, #0
    add	r4, r3, #0
    add	r7, r2, #0
.L_F_0805CD7C_loop:
    mov	r0, r8
    mul	r0, r4
    add	r0, r6, r0
    ldr	r2, =0x00002924
    add	r1, r5, r2
    add	r0, r0, r1
    ldrb	r2, [r0, #0]
    movs	r0, #127
    and	r0, r2
    lsl	r1, r0, #2
    add	r1, r1, r0
    lsl	r1, r1, #4
    movs	r0, #128
    and	r0, r2
    lsl	r0, r0, #16
    lsr	r0, r0, #23
    mul	r0, r4
    add	r1, r1, r0
    add	r1, r1, r5
    ldrh	r1, [r1, #36]
    lsl	r0, r1, #17
    ldr	r1, =card_stats
    lsr	r0, r0, #15
    add	r0, r0, r1
    ldr	r1, [r0, #0]
    movs	r0, #248
    lsl	r0, r0, #17
    and	r0, r1
    lsr	r0, r0, #20
    cmp	r0, #15
    bne	.L_F_0805CD7C_skip_2
    movs	r0, #192
    lsl	r0, r0, #12
    and	r1, r0
    lsr	r0, r1, #18
    cmp	r0, #2
    beq	.L_F_0805CD7C_skip_2
    add	r0, r2, #0
    bl	RemoveCardFromEffectRegister
.L_F_0805CD7C_skip_2:
    add	r6, #1
    ldr	r0, [r7, #28]
    lsl	r0, r0, #12
    lsr	r0, r0, #25
    cmp	r6, r0
    blt	.L_F_0805CD7C_loop
    bl	.L_F_08061382
    .ltorg

.L_F_0805CE10:
    movs	r6, #0
    ldr	r1, =PlayerDuelData
    ldr	r3, =PLAYER_DUEL_DATA_SIZE
    mov	r0, r8
    mul	r0, r3
    add	r2, r0, r1
    ldrh	r4, [r2, #28]
    lsl	r0, r4, #19
    lsr	r0, r0, #25
    cmp	r6, r0
    blt	.L_F_0805CE10_skip
    bl	.L_F_08061382
.L_F_0805CE10_skip:
    add	r5, r1, #0
    add	r4, r3, #0
    add	r7, r2, #0
.L_F_0805CE10_loop:
    mov	r0, r8
    mul	r0, r4
    add	r0, r6, r0
    ldr	r2, =0x000028A4
    add	r1, r5, r2
    add	r0, r0, r1
    ldrb	r0, [r0, #0]
    add	r2, r0, #0
    movs	r0, #127
    and	r0, r2
    lsl	r1, r0, #2
    add	r1, r1, r0
    lsl	r1, r1, #4
    movs	r0, #128
    and	r0, r2
    lsl	r0, r0, #16
    lsr	r0, r0, #23
    mul	r0, r4
    add	r1, r1, r0
    add	r1, r1, r5
    ldrh	r1, [r1, #36]
    lsl	r0, r1, #17
    ldr	r1, =card_number_to_id
    lsr	r0, r0, #16
    add	r0, r0, r1
    ldrh	r1, [r0, #0]
    ldr	r0, =CARD_DARK_MAGICIAN
    cmp	r1, r0
    beq	.L_F_0805CE10_skip_2
    ldr	r0, =CARD_ORD_5165
    cmp	r1, r0
    bne	.L_F_0805CE10_skip_3
.L_F_0805CE10_skip_2:
    add	r0, r2, #0
    bl	RemoveCardFromEffectRegister
.L_F_0805CE10_skip_3:
    add	r6, #1
    ldrh	r3, [r7, #28]
    lsl	r0, r3, #19
    lsr	r0, r0, #25
    cmp	r6, r0
    blt	.L_F_0805CE10_loop
    bl	.L_F_08061382
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg

.L_F_0805CEA0:
    movs	r6, #0
    ldr	r1, =PlayerDuelData
    ldr	r4, =PLAYER_DUEL_DATA_SIZE
    mov	r2, r8
    mul	r2, r4
    add	r3, r2, r1
    ldrh	r5, [r3, #28]
    lsl	r0, r5, #19
    lsr	r0, r0, #25
    cmp	r6, r0
    blt	.L_F_0805CEA0_skip
    bl	.L_F_08061382
.L_F_0805CEA0_skip:
    add	r5, r1, #0
    mov	r9, r4
    add	r7, r2, #0
    add	r4, r3, #0
.L_F_0805CEA0_loop:
    add	r0, r6, r7
    ldr	r2, =0x000028A4
    add	r1, r5, r2
    add	r0, r0, r1
    ldrb	r2, [r0, #0]
    movs	r0, #127
    and	r0, r2
    lsl	r1, r0, #2
    add	r1, r1, r0
    lsl	r1, r1, #4
    movs	r0, #128
    and	r0, r2
    lsl	r0, r0, #16
    lsr	r0, r0, #23
    mov	r3, r9
    mul	r3, r0
    add	r0, r3, #0
    add	r1, r1, r0
    add	r1, r1, r5
    ldrh	r1, [r1, #36]
    lsl	r1, r1, #17
    ldr	r0, =card_number_to_id
    lsr	r1, r1, #16
    add	r1, r1, r0
    ldr	r0, =CARD_GAZELLE_THE_KING_OF_MYTHICAL_BEASTS
    ldrh	r1, [r1, #0]
    cmp	r1, r0
    bne	.L_F_0805CEA0_skip_2
    add	r0, r2, #0
    bl	RemoveCardFromEffectRegister
.L_F_0805CEA0_skip_2:
    add	r6, #1
    ldrh	r1, [r4, #28]
    lsl	r0, r1, #19
    lsr	r0, r0, #25
    cmp	r6, r0
    blt	.L_F_0805CEA0_loop
    bl	.L_F_08061382
    .ltorg

.L_F_0805CF24:
    movs	r6, #0
    ldr	r1, =PlayerDuelData
    ldr	r3, =PLAYER_DUEL_DATA_SIZE
    mov	r0, r8
    mul	r0, r3
    add	r2, r0, r1
    ldr	r0, [r2, #28]
    lsl	r0, r0, #12
    lsr	r0, r0, #25
    cmp	r6, r0
    blt	.L_F_0805CF24_skip
    bl	.L_F_08061382
.L_F_0805CF24_skip:
    add	r5, r1, #0
    add	r4, r3, #0
    add	r7, r2, #0
.L_F_0805CF24_loop:
    mov	r0, r8
    mul	r0, r4
    add	r0, r6, r0
    ldr	r2, =0x00002924
    add	r1, r5, r2
    add	r0, r0, r1
    ldrb	r0, [r0, #0]
    add	r2, r0, #0
    movs	r0, #127
    and	r0, r2
    lsl	r1, r0, #2
    add	r1, r1, r0
    lsl	r1, r1, #4
    movs	r0, #128
    and	r0, r2
    lsl	r0, r0, #16
    lsr	r0, r0, #23
    mul	r0, r4
    add	r1, r1, r0
    add	r1, r1, r5
    ldrh	r1, [r1, #36]
    lsl	r0, r1, #17
    ldr	r1, =card_number_to_id
    lsr	r0, r0, #16
    add	r0, r0, r1
    ldrh	r1, [r0, #0]
    ldr	r0, =CARD_GAZELLE_THE_KING_OF_MYTHICAL_BEASTS
    cmp	r1, r0
    beq	.L_F_0805CF24_skip_2
    add	r0, #2
    cmp	r1, r0
    bne	.L_F_0805CF24_skip_3
.L_F_0805CF24_skip_2:
    add	r0, r2, #0
    bl	RemoveCardFromEffectRegister
.L_F_0805CF24_skip_3:
    add	r6, #1
    ldr	r0, [r7, #28]
    lsl	r0, r0, #12
    lsr	r0, r0, #25
    cmp	r6, r0
    blt	.L_F_0805CF24_loop
    bl	.L_F_08061382
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg

.L_F_0805CFB0:
    movs	r3, #0
    str	r3, [sp, #132]
    movs	r6, #0
    ldr	r4, =PlayerDuelData
    movs	r0, #1
    mov	r5, r8
    sub	r0, r0, r5
    ldr	r1, =PLAYER_DUEL_DATA_SIZE
    add	r3, r0, #0
    mul	r3, r1
    add	r2, r3, r4
    ldrb	r7, [r2, #27]
    lsr	r1, r7, #7
    movs	r0, #63
    ldrb	r5, [r2, #28]
    and	r0, r5
    lsl	r0, r0, #1
    orr	r0, r1
    cmp	r6, r0
    blt	.L_F_0805CFB0_skip
    bl	.L_F_08061382
.L_F_0805CFB0_skip:
    add	r7, r4, #0
    add	r5, r3, #0
    add	r4, r2, #0
.L_F_0805CFB0_loop:
    add	r0, r6, r5
    ldr	r2, =0x00002824
    add	r1, r7, r2
    add	r0, r0, r1
    ldrb	r0, [r0, #0]
    bl	RemoveCardFromEffectRegister
    add	r6, #1
    ldrb	r3, [r4, #27]
    lsr	r1, r3, #7
    movs	r0, #63
    ldrb	r2, [r4, #28]
    and	r0, r2
    lsl	r0, r0, #1
    orr	r0, r1
    cmp	r6, r0
    blt	.L_F_0805CFB0_loop
    bl	.L_F_08061382
    .ltorg

.L_F_0805D014:
    movs	r6, #0
    ldr	r3, =PlayerDuelData
    ldr	r4, =PLAYER_DUEL_DATA_SIZE
    mov	r0, r8
    mul	r0, r4
    add	r2, r0, r3
    ldrb	r5, [r2, #27]
    lsr	r1, r5, #7
    movs	r0, #63
    ldrb	r7, [r2, #28]
    and	r0, r7
    lsl	r0, r0, #1
    orr	r0, r1
    cmp	r6, r0
    blt	.L_F_0805D014_skip
    bl	.L_F_08061382
.L_F_0805D014_skip:
    mov	r9, r3
    add	r7, r4, #0
    add	r5, r2, #0
.L_F_0805D014_loop:
    mov	r0, r8
    mul	r0, r7
    add	r0, r6, r0
    ldr	r1, =UnkRam_02024A74 - PlayerDuelData
    add	r1, r9
    add	r0, r0, r1
    ldrb	r4, [r0, #0]
    movs	r1, #127
    and	r1, r4
    lsl	r0, r1, #2
    add	r0, r0, r1
    lsl	r0, r0, #4
    lsr	r1, r4, #7
    mul	r1, r7
    add	r0, r0, r1
    mov	r2, r9
    add	r1, r0, r2
    add	r0, r1, #0
    add	r0, #48
    ldrb	r0, [r0, #0]
    lsl	r0, r0, #27
    lsr	r0, r0, #27
    cmp	r0, #22
    bgt	.L_F_0805D014_skip_2
    cmp	r0, #21
    blt	.L_F_0805D014_skip_2
    ldr	r0, =card_number_to_id
    ldrh	r1, [r1, #36]
    lsl	r1, r1, #17
    lsr	r1, r1, #16
    add	r1, r1, r0
    ldrh	r1, [r1, #0]
    ldr	r0, =CARD_SPIRIT_MESSAGE_I
    cmp	r1, r0
    blt	.L_F_0805D014_skip_3
    add	r0, #3
    cmp	r1, r0
    ble	.L_F_0805D014_skip_2
    ldr	r0, =CARD_THE_SECOND_SARCOPHAGUS
    cmp	r1, r0
    bgt	.L_F_0805D014_skip_3
    sub	r0, #1
    cmp	r1, r0
    bge	.L_F_0805D014_skip_2
.L_F_0805D014_skip_3:
    movs	r1, #127
    and	r1, r4
    lsl	r0, r1, #2
    add	r0, r0, r1
    lsl	r0, r0, #4
    lsr	r1, r4, #7
    mul	r1, r7
    add	r0, r0, r1
    add	r0, r9
    ldrh	r0, [r0, #36]
    lsl	r1, r0, #17
    lsr	r1, r1, #17
    mov	r0, r8
    bl	F_0801112C
    lsl	r0, r0, #16
    cmp	r0, #0
    beq	.L_F_0805D014_skip_2
    add	r0, r4, #0
    bl	RemoveCardFromEffectRegister
.L_F_0805D014_skip_2:
    add	r6, #1
    ldrb	r3, [r5, #27]
    lsr	r1, r3, #7
    movs	r0, #63
    ldrb	r4, [r5, #28]
    and	r0, r4
    lsl	r0, r0, #1
    orr	r0, r1
    cmp	r6, r0
    blt	.L_F_0805D014_loop
    bl	.L_F_08061382
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg

.L_F_0805D0F0:
    movs	r6, #0
    ldr	r1, =PlayerDuelData
    ldr	r3, =PLAYER_DUEL_DATA_SIZE
    mov	r0, r8
    mul	r0, r3
    add	r2, r0, r1
    ldrh	r5, [r2, #28]
    lsl	r0, r5, #19
    lsr	r0, r0, #25
    cmp	r6, r0
    blt	.L_F_0805D0F0_skip
    bl	.L_F_08061382
.L_F_0805D0F0_skip:
    add	r7, r1, #0
    add	r5, r3, #0
    mov	r9, r2
.L_F_0805D0F0_loop:
    mov	r0, r8
    mul	r0, r5
    add	r0, r6, r0
    ldr	r2, =0x000028A4
    add	r1, r7, r2
    add	r0, r0, r1
    ldrb	r4, [r0, #0]
    movs	r0, #127
    and	r0, r4
    lsl	r1, r0, #2
    add	r1, r1, r0
    lsl	r1, r1, #4
    movs	r0, #128
    and	r0, r4
    lsl	r0, r0, #16
    lsr	r0, r0, #23
    mul	r0, r5
    add	r1, r1, r0
    add	r1, r1, r7
    ldrh	r1, [r1, #36]
    lsl	r0, r1, #17
    lsr	r2, r0, #17
    ldr	r1, =card_stats
    lsl	r0, r2, #2
    add	r0, r0, r1
    ldr	r1, [r0, #0]
    movs	r0, #248
    lsl	r0, r0, #17
    and	r0, r1
    lsr	r0, r0, #20
    cmp	r0, #10
    bne	.L_F_0805D0F0_skip_2
    movs	r0, #240
    lsl	r0, r0, #21
    and	r1, r0
    lsr	r0, r1, #25
    cmp	r0, sl
    bne	.L_F_0805D0F0_skip_2
    add	r0, r2, #0
    bl	F_080DD328
    cmp	r0, #0
    bne	.L_F_0805D0F0_skip_2
    add	r0, r4, #0
    bl	RemoveCardFromEffectRegister
.L_F_0805D0F0_skip_2:
    add	r6, #1
    mov	r3, r9
    ldrh	r3, [r3, #28]
    lsl	r0, r3, #19
    lsr	r0, r0, #25
    cmp	r6, r0
    blt	.L_F_0805D0F0_loop
    bl	.L_F_08061382
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg

.L_F_0805D190:
    movs	r6, #0
    ldr	r1, =PlayerDuelData
    ldr	r3, =PLAYER_DUEL_DATA_SIZE
    mov	r0, r8
    mul	r0, r3
    add	r2, r0, r1
    ldr	r0, [r2, #28]
    lsl	r0, r0, #12
    lsr	r0, r0, #25
    cmp	r6, r0
    blt	.L_F_0805D190_skip
    bl	.L_F_08061382
.L_F_0805D190_skip:
    mov	r9, r1
    add	r7, r3, #0
    mov	sl, r2
.L_F_0805D190_loop:
    mov	r0, r8
    mul	r0, r7
    add	r0, r6, r0
    ldr	r1, =UnkRam_02024B74 - PlayerDuelData
    add	r1, r9
    add	r0, r0, r1
    ldrb	r5, [r0, #0]
    movs	r3, #127
    and	r3, r5
    lsl	r1, r3, #2
    add	r1, r1, r3
    lsl	r1, r1, #4
    movs	r0, #128
    and	r0, r5
    lsl	r0, r0, #16
    lsr	r2, r0, #23
    add	r0, r2, #0
    mul	r0, r7
    add	r1, r1, r0
    add	r1, r9
    ldrh	r1, [r1, #36]
    lsl	r0, r1, #17
    lsr	r4, r0, #17
    ldr	r1, =card_stats
    lsl	r0, r4, #2
    add	r0, r0, r1
    ldr	r0, [r0, #0]
    movs	r1, #248
    lsl	r1, r1, #17
    and	r0, r1
    lsr	r0, r0, #20
    cmp	r0, #20
    bhi	.L_F_0805D190_skip_2
    add	r0, r2, #0
    add	r1, r3, #0
    movs	r2, #5
    bl	F_0800E09C
    lsl	r0, r0, #16
    cmp	r0, #0
    beq	.L_F_0805D190_skip_2
    ldr	r1, =card_number_to_id
    lsl	r0, r4, #1
    add	r0, r0, r1
    ldrh	r0, [r0, #0]
    ldr	r4, =0x00001571
    cmp	r0, r4
    beq	.L_F_0805D190_skip_2
    add	r0, r5, #0
    bl	RemoveCardFromEffectRegister
.L_F_0805D190_skip_2:
    add	r6, #1
    mov	r5, sl
    ldr	r0, [r5, #28]
    lsl	r0, r0, #12
    lsr	r0, r0, #25
    cmp	r6, r0
    blt	.L_F_0805D190_loop
    bl	.L_F_08061382
    .ltorg

.L_F_0805D240:
    movs	r6, #0
    ldr	r1, =PlayerDuelData
    ldr	r3, =PLAYER_DUEL_DATA_SIZE
    mov	r0, r8
    mul	r0, r3
    add	r2, r0, r1
    ldr	r0, [r2, #28]
    lsl	r0, r0, #12
    lsr	r0, r0, #25
    cmp	r6, r0
    blt	.L_F_0805D240_skip
    bl	.L_F_08061382
.L_F_0805D240_skip:
    add	r7, r1, #0
    add	r5, r3, #0
    mov	r9, r2
.L_F_0805D240_loop:
    mov	r0, r8
    mul	r0, r5
    add	r0, r6, r0
    ldr	r2, =0x00002924
    add	r1, r7, r2
    add	r0, r0, r1
    ldrb	r4, [r0, #0]
    movs	r3, #127
    and	r3, r4
    lsl	r1, r3, #2
    add	r1, r1, r3
    lsl	r1, r1, #4
    movs	r0, #128
    and	r0, r4
    lsl	r0, r0, #16
    lsr	r2, r0, #23
    add	r0, r2, #0
    mul	r0, r5
    add	r1, r1, r0
    add	r1, r1, r7
    ldrh	r1, [r1, #36]
    lsl	r0, r1, #17
    ldr	r1, =card_stats
    lsr	r0, r0, #15
    add	r0, r0, r1
    ldr	r0, [r0, #0]
    movs	r1, #248
    lsl	r1, r1, #17
    and	r0, r1
    lsr	r0, r0, #20
    cmp	r0, #22
    bne	.L_F_0805D240_skip_2
    add	r0, r2, #0
    add	r1, r3, #0
    movs	r2, #6
    bl	F_0800E09C
    lsl	r0, r0, #16
    cmp	r0, #0
    beq	.L_F_0805D240_skip_2
    add	r0, r4, #0
    bl	RemoveCardFromEffectRegister
.L_F_0805D240_skip_2:
    add	r6, #1
    mov	r3, r9
    ldr	r0, [r3, #28]
    lsl	r0, r0, #12
    lsr	r0, r0, #25
    cmp	r6, r0
    blt	.L_F_0805D240_loop
    bl	.L_F_08061382
    .ltorg

.L_F_0805D2D8:
    movs	r6, #0
    ldr	r1, =PlayerDuelData
    movs	r0, #1
    mov	r4, r8
    sub	r0, r0, r4
    ldr	r4, =PLAYER_DUEL_DATA_SIZE
    add	r2, r0, #0
    mul	r2, r4
    add	r3, r2, r1
    ldr	r0, [r3, #28]
    lsl	r0, r0, #12
    lsr	r0, r0, #25
    cmp	r6, r0
    blt	.L_F_0805D2D8_skip
    bl	.L_F_08061382
.L_F_0805D2D8_skip:
    add	r5, r1, #0
    mov	r9, r4
    add	r7, r2, #0
    add	r4, r3, #0
.L_F_0805D2D8_loop:
    add	r0, r6, r7
    ldr	r2, =0x00002924
    add	r1, r5, r2
    add	r0, r0, r1
    ldrb	r2, [r0, #0]
    movs	r0, #127
    and	r0, r2
    lsl	r1, r0, #2
    add	r1, r1, r0
    lsl	r1, r1, #4
    movs	r0, #128
    and	r0, r2
    lsl	r0, r0, #16
    lsr	r0, r0, #23
    mov	r3, r9
    mul	r3, r0
    add	r0, r3, #0
    add	r1, r1, r0
    add	r1, r1, r5
    ldrh	r1, [r1, #36]
    lsl	r0, r1, #17
    ldr	r1, =card_stats
    lsr	r0, r0, #15
    add	r0, r0, r1
    ldr	r0, [r0, #0]
    movs	r1, #248
    lsl	r1, r1, #17
    and	r0, r1
    lsr	r0, r0, #20
    cmp	r0, #20
    bhi	.L_F_0805D2D8_skip_2
    add	r0, r2, #0
    bl	RemoveCardFromEffectRegister
.L_F_0805D2D8_skip_2:
    add	r6, #1
    ldr	r0, [r4, #28]
    lsl	r0, r0, #12
    lsr	r0, r0, #25
    cmp	r6, r0
    blt	.L_F_0805D2D8_loop
    bl	.L_F_08061382
    .ltorg

.L_F_0805D364:
    movs	r4, #1
    str	r4, [sp, #128]
    movs	r6, #0
    ldr	r1, =PlayerDuelData
    ldr	r4, =PLAYER_DUEL_DATA_SIZE
    mov	r2, r8
    mul	r2, r4
    add	r3, r2, r1
    ldr	r0, [r3, #28]
    lsl	r0, r0, #12
    lsr	r0, r0, #25
    cmp	r6, r0
    blt	.L_F_0805D364_skip
    bl	.L_F_08061382
.L_F_0805D364_skip:
    add	r5, r1, #0
    mov	r9, r4
    add	r7, r2, #0
    add	r4, r3, #0
.L_F_0805D364_loop:
    add	r0, r6, r7
    ldr	r2, =0x00002924
    add	r1, r5, r2
    add	r0, r0, r1
    ldrb	r2, [r0, #0]
    movs	r0, #127
    and	r0, r2
    lsl	r1, r0, #2
    add	r1, r1, r0
    lsl	r1, r1, #4
    movs	r0, #128
    and	r0, r2
    lsl	r0, r0, #16
    lsr	r0, r0, #23
    mov	r3, r9
    mul	r3, r0
    add	r0, r3, #0
    add	r1, r1, r0
    add	r1, r1, r5
    ldrh	r1, [r1, #36]
    lsl	r0, r1, #17
    ldr	r1, =card_stats
    lsr	r0, r0, #15
    add	r0, r0, r1
    ldr	r0, [r0, #0]
    movs	r1, #248
    lsl	r1, r1, #17
    and	r0, r1
    lsr	r0, r0, #20
    cmp	r0, #20
    bhi	.L_F_0805D364_skip_2
    add	r0, r2, #0
    bl	RemoveCardFromEffectRegister
.L_F_0805D364_skip_2:
    add	r6, #1
    ldr	r0, [r4, #28]
    lsl	r0, r0, #12
    lsr	r0, r0, #25
    cmp	r6, r0
    blt	.L_F_0805D364_loop
    bl	.L_F_08061382
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg

.L_F_0805D3F0:
    movs	r6, #0
    ldr	r1, =PlayerDuelData
    ldr	r4, =PLAYER_DUEL_DATA_SIZE
    mov	r2, r8
    mul	r2, r4
    add	r3, r2, r1
    ldr	r0, [r3, #28]
    lsl	r0, r0, #12
    lsr	r0, r0, #25
    cmp	r6, r0
    blt	.L_F_0805D3F0_skip
    bl	.L_F_08061382
.L_F_0805D3F0_skip:
    add	r5, r1, #0
    mov	r9, r4
    add	r7, r2, #0
    add	r4, r3, #0
.L_F_0805D3F0_loop:
    add	r0, r6, r7
    ldr	r2, =0x00002924
    add	r1, r5, r2
    add	r0, r0, r1
    ldrb	r2, [r0, #0]
    movs	r0, #127
    and	r0, r2
    lsl	r1, r0, #2
    add	r1, r1, r0
    lsl	r1, r1, #4
    movs	r0, #128
    and	r0, r2
    lsl	r0, r0, #16
    lsr	r0, r0, #23
    mov	r3, r9
    mul	r3, r0
    add	r0, r3, #0
    add	r1, r1, r0
    add	r1, r1, r5
    ldrh	r1, [r1, #36]
    lsl	r0, r1, #17
    ldr	r1, =card_stats
    lsr	r0, r0, #15
    add	r0, r0, r1
    ldr	r0, [r0, #0]
    movs	r1, #248
    lsl	r1, r1, #17
    and	r0, r1
    lsr	r0, r0, #20
    cmp	r0, #3
    bne	.L_F_0805D3F0_skip_2
    add	r0, r2, #0
    bl	RemoveCardFromEffectRegister
.L_F_0805D3F0_skip_2:
    add	r6, #1
    ldr	r0, [r4, #28]
    lsl	r0, r0, #12
    lsr	r0, r0, #25
    cmp	r6, r0
    blt	.L_F_0805D3F0_loop
    bl	.L_F_08061382
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg

.L_F_0805D478:
    movs	r6, #0
    ldr	r1, =PlayerDuelData
    ldr	r3, =PLAYER_DUEL_DATA_SIZE
    mov	r0, r8
    mul	r0, r3
    add	r2, r0, r1
    ldr	r0, [r2, #28]
    lsl	r0, r0, #12
    lsr	r0, r0, #25
    cmp	r6, r0
    blt	.L_F_0805D478_skip
    bl	.L_F_08061382
.L_F_0805D478_skip:
    add	r7, r1, #0
    add	r5, r3, #0
    mov	r9, r2
.L_F_0805D478_loop:
    mov	r0, r8
    mul	r0, r5
    add	r0, r6, r0
    ldr	r4, =0x00002924
    add	r1, r7, r4
    add	r0, r0, r1
    ldrb	r4, [r0, #0]
    movs	r0, #127
    and	r0, r4
    lsl	r1, r0, #2
    add	r1, r1, r0
    lsl	r1, r1, #4
    movs	r0, #128
    and	r0, r4
    lsl	r0, r0, #16
    lsr	r0, r0, #23
    mul	r0, r5
    add	r1, r1, r0
    add	r1, r1, r7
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
    cmp	r0, #20
    bhi	.L_F_0805D478_skip_2
    add	r0, r4, #0
    mov	r1, sl
    bl	F_0800DDC0
    lsl	r0, r0, #16
    cmp	r0, #0
    beq	.L_F_0805D478_skip_2
    add	r0, r4, #0
    bl	RemoveCardFromEffectRegister
.L_F_0805D478_skip_2:
    add	r6, #1
    mov	r2, r9
    ldr	r0, [r2, #28]
    lsl	r0, r0, #12
    lsr	r0, r0, #25
    cmp	r6, r0
    blt	.L_F_0805D478_loop
    bl	.L_F_08061382
    .ltorg

.L_F_0805D50C:
    movs	r6, #0
    ldr	r1, =PlayerDuelData
    ldr	r0, =PLAYER_DUEL_DATA_SIZE
    mov	r2, r8
    mul	r2, r0
    add	r3, r2, r1
    ldr	r0, [r3, #28]
    lsl	r0, r0, #12
    lsr	r0, r0, #25
    cmp	r6, r0
    blt	.L_F_0805D50C_skip
    bl	.L_F_08061382
.L_F_0805D50C_skip:
    mov	r9, r1
    add	r7, r2, #0
    add	r5, r3, #0
.L_F_0805D50C_loop:
    add	r0, r6, r7
    ldr	r1, =UnkRam_02024B74 - PlayerDuelData
    add	r1, r9
    add	r0, r0, r1
    ldrb	r4, [r0, #0]
    add	r0, r4, #0
    movs	r1, #4
    bl	F_0800E158
    lsl	r0, r0, #16
    cmp	r0, #0
    beq	.L_F_0805D50C_skip_2
    add	r0, r4, #0
    bl	RemoveCardFromEffectRegister
.L_F_0805D50C_skip_2:
    add	r6, #1
    ldr	r0, [r5, #28]
    lsl	r0, r0, #12
    lsr	r0, r0, #25
    cmp	r6, r0
    blt	.L_F_0805D50C_loop
    bl	.L_F_08061382
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg

.L_F_0805D568:
    movs	r6, #0
    ldr	r1, =PlayerDuelData
    ldr	r4, =PLAYER_DUEL_DATA_SIZE
    mov	r2, r8
    mul	r2, r4
    add	r3, r2, r1
    ldr	r0, [r3, #28]
    lsl	r0, r0, #12
    lsr	r0, r0, #25
    cmp	r6, r0
    blt	.L_F_0805D568_skip
    bl	.L_F_08061382
.L_F_0805D568_skip:
    add	r5, r1, #0
    mov	r9, r4
    add	r7, r2, #0
    add	r4, r3, #0
.L_F_0805D568_loop:
    add	r0, r6, r7
    ldr	r3, =0x00002924
    add	r1, r5, r3
    add	r0, r0, r1
    ldrb	r2, [r0, #0]
    movs	r0, #127
    and	r0, r2
    lsl	r1, r0, #2
    add	r1, r1, r0
    lsl	r1, r1, #4
    movs	r0, #128
    and	r0, r2
    lsl	r0, r0, #16
    lsr	r0, r0, #23
    mov	r3, r9
    mul	r3, r0
    add	r0, r3, #0
    add	r1, r1, r0
    add	r1, r1, r5
    ldrh	r1, [r1, #36]
    lsl	r0, r1, #17
    ldr	r1, =card_stats
    lsr	r0, r0, #15
    add	r0, r0, r1
    ldr	r0, [r0, #0]
    movs	r1, #248
    lsl	r1, r1, #17
    and	r0, r1
    lsr	r0, r0, #20
    cmp	r0, #20
    bhi	.L_F_0805D568_skip_2
    add	r0, r2, #0
    bl	RemoveCardFromEffectRegister
.L_F_0805D568_skip_2:
    add	r6, #1
    ldr	r0, [r4, #28]
    lsl	r0, r0, #12
    lsr	r0, r0, #25
    cmp	r6, r0
    blt	.L_F_0805D568_loop
    bl	.L_F_08061382
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg

.L_F_0805D5F0:
    movs	r6, #0
    ldr	r1, =PlayerDuelData
    ldr	r2, =PLAYER_DUEL_DATA_SIZE
    mov	r3, r8
    mul	r3, r2
    add	r4, r3, r1
    ldrh	r5, [r4, #28]
    lsl	r0, r5, #19
    lsr	r0, r0, #25
    cmp	r6, r0
    bge	.L_F_0805D5F0_skip
    add	r5, r1, #0
    mov	r9, r2
    add	r7, r3, #0
.L_F_0805D5F0_loop:
    add	r0, r6, r7
    ldr	r2, =0x000028A4
    add	r1, r5, r2
    add	r0, r0, r1
    ldrb	r2, [r0, #0]
    movs	r0, #127
    and	r0, r2
    lsl	r1, r0, #2
    add	r1, r1, r0
    lsl	r1, r1, #4
    movs	r0, #128
    and	r0, r2
    lsl	r0, r0, #16
    lsr	r0, r0, #23
    mov	r3, r9
    mul	r3, r0
    add	r0, r3, #0
    add	r1, r1, r0
    add	r1, r1, r5
    ldrh	r1, [r1, #36]
    lsl	r0, r1, #17
    ldr	r1, =card_number_to_id
    lsr	r0, r0, #16
    add	r0, r0, r1
    ldrh	r0, [r0, #0]
    cmp	r0, sl
    bne	.L_F_0805D5F0_skip_2
    add	r0, r2, #0
    bl	RemoveCardFromEffectRegister
.L_F_0805D5F0_skip_2:
    add	r6, #1
    ldrh	r1, [r4, #28]
    lsl	r0, r1, #19
    lsr	r0, r0, #25
    cmp	r6, r0
    blt	.L_F_0805D5F0_loop
.L_F_0805D5F0_skip:
    movs	r6, #0
    ldr	r4, =PLAYER_DUEL_DATA_SIZE
    mov	r3, r8
    mul	r3, r4
    ldr	r5, =PlayerDuelData
    add	r2, r3, r5
    ldrb	r7, [r2, #27]
    lsr	r1, r7, #7
    movs	r0, #63
    ldrb	r5, [r2, #28]
    and	r0, r5
    lsl	r0, r0, #1
    orr	r0, r1
    cmp	r6, r0
    blt	.L_F_0805D5F0_skip_3
    bl	.L_F_08061382
.L_F_0805D5F0_skip_3:
    ldr	r5, =PlayerDuelData
    mov	r9, r4
    add	r7, r3, #0
    add	r4, r2, #0
.L_F_0805D5F0_loop_2:
    add	r0, r6, r7
    ldr	r2, =UnkRam_02024A74 - PlayerDuelData
    add	r1, r5, r2
    add	r0, r0, r1
    ldrb	r2, [r0, #0]
    movs	r0, #127
    and	r0, r2
    lsl	r1, r0, #2
    add	r1, r1, r0
    lsl	r1, r1, #4
    movs	r0, #128
    and	r0, r2
    lsl	r0, r0, #16
    lsr	r0, r0, #23
    mov	r3, r9
    mul	r3, r0
    add	r0, r3, #0
    add	r1, r1, r0
    add	r1, r1, r5
    ldrh	r1, [r1, #36]
    lsl	r0, r1, #17
    ldr	r1, =card_number_to_id
    lsr	r0, r0, #16
    add	r0, r0, r1
    ldrh	r0, [r0, #0]
    cmp	r0, sl
    bne	.L_F_0805D5F0_skip_4
    add	r0, r2, #0
    bl	RemoveCardFromEffectRegister
.L_F_0805D5F0_skip_4:
    add	r6, #1
    ldrb	r0, [r4, #27]
    lsr	r1, r0, #7
    movs	r0, #63
    ldrb	r2, [r4, #28]
    and	r0, r2
    lsl	r0, r0, #1
    orr	r0, r1
    cmp	r6, r0
    blt	.L_F_0805D5F0_loop_2
    bl	.L_F_08061382
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg

.L_F_0805D6E8:
    movs	r6, #0
    ldr	r2, =PlayerDuelData
    ldr	r4, =PLAYER_DUEL_DATA_SIZE
    mov	r0, r8
    mul	r0, r4
    add	r3, r0, r2
    ldrb	r5, [r3, #27]
    lsr	r1, r5, #7
    movs	r0, #63
    ldrb	r7, [r3, #28]
    and	r0, r7
    lsl	r0, r0, #1
    orr	r0, r1
    cmp	r6, r0
    bge	.L_F_0805D6E8_skip
    add	r0, r2, #0
    mov	sl, r0
    mov	r9, r4
    add	r7, r3, #0
.L_F_0805D6E8_loop:
    mov	r1, r9
    mov	r0, r8
    mul	r0, r1
    add	r0, r6, r0
    ldr	r1, =0x00002824
    add	r1, sl
    add	r0, r0, r1
    ldrb	r5, [r0, #0]
    movs	r0, #127
    and	r0, r5
    lsl	r1, r0, #2
    add	r1, r1, r0
    lsl	r1, r1, #4
    movs	r0, #128
    and	r0, r5
    lsl	r0, r0, #16
    lsr	r0, r0, #23
    mov	r2, r9
    mul	r2, r0
    add	r0, r2, #0
    add	r1, r1, r0
    mov	r3, sl
    add	r4, r1, r3
    ldrh	r0, [r4, #36]
    lsl	r2, r0, #17
    lsr	r0, r2, #15
    ldr	r1, =card_stats
    add	r0, r0, r1
    ldr	r0, [r0, #0]
    movs	r1, #248
    lsl	r1, r1, #17
    and	r0, r1
    lsr	r0, r0, #20
    cmp	r0, #20
    bhi	.L_F_0805D6E8_skip_2
    lsr	r0, r2, #17
    bl	F_080DD328
    cmp	r0, #0
    bne	.L_F_0805D6E8_skip_2
    ldrh	r4, [r4, #36]
    lsl	r0, r4, #17
    lsr	r0, r0, #16
    ldr	r2, =card_number_to_id
    add	r0, r0, r2
    ldrh	r1, [r0, #0]
    ldr	r0, =CARD_DARK_DUST_SPIRIT
    cmp	r1, r0
    beq	.L_F_0805D6E8_skip_2
    cmp	r1, r0
    bgt	.L_F_0805D6E8_skip_3
    sub	r0, #32
    cmp	r1, r0
    bgt	.L_F_0805D6E8_skip_4
    sub	r0, #9
    cmp	r1, r0
    blt	.L_F_0805D6E8_skip_4
    b	.L_F_0805D6E8_skip_2
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_F_0805D6E8_skip_3:
    ldr	r0, =CARD_TSUKUYOMI
    cmp	r1, r0
    beq	.L_F_0805D6E8_skip_2
.L_F_0805D6E8_skip_4:
    add	r0, r5, #0
    bl	RemoveCardFromEffectRegister
.L_F_0805D6E8_skip_2:
    add	r6, #1
    ldrb	r3, [r7, #27]
    lsr	r1, r3, #7
    movs	r0, #63
    ldrb	r4, [r7, #28]
    and	r0, r4
    lsl	r0, r0, #1
    orr	r0, r1
    cmp	r6, r0
    blt	.L_F_0805D6E8_loop
.L_F_0805D6E8_skip:
    movs	r6, #0
    ldr	r2, =PLAYER_DUEL_DATA_SIZE
    mov	r1, r8
    mul	r1, r2
    ldr	r5, =PlayerDuelData
    add	r0, r1, r5
    ldrh	r0, [r0, #28]
    lsl	r0, r0, #19
    lsr	r0, r0, #25
    cmp	r6, r0
    bge	.L_F_0805D6E8_skip_5
    mov	r9, r5
    add	r7, r2, #0
    add	r1, r1, r5
    mov	sl, r1
.L_F_0805D6E8_loop_2:
    mov	r0, r8
    mul	r0, r7
    add	r0, r6, r0
    ldr	r1, =UnkRam_02024AF4 - PlayerDuelData
    add	r1, r9
    add	r0, r0, r1
    ldrb	r5, [r0, #0]
    movs	r0, #127
    and	r0, r5
    lsl	r1, r0, #2
    add	r1, r1, r0
    lsl	r1, r1, #4
    movs	r0, #128
    and	r0, r5
    lsl	r0, r0, #16
    lsr	r0, r0, #23
    mul	r0, r7
    add	r1, r1, r0
    mov	r0, r9
    add	r4, r1, r0
    ldrh	r1, [r4, #36]
    lsl	r2, r1, #17
    lsr	r0, r2, #15
    ldr	r3, =card_stats
    add	r0, r0, r3
    ldr	r0, [r0, #0]
    movs	r1, #248
    lsl	r1, r1, #17
    and	r0, r1
    lsr	r0, r0, #20
    cmp	r0, #20
    bhi	.L_F_0805D6E8_skip_6
    lsr	r0, r2, #17
    bl	F_080DD328
    cmp	r0, #0
    bne	.L_F_0805D6E8_skip_6
    ldrh	r4, [r4, #36]
    lsl	r0, r4, #17
    lsr	r0, r0, #16
    ldr	r4, =card_number_to_id
    add	r0, r0, r4
    ldrh	r1, [r0, #0]
    ldr	r0, =CARD_DARK_DUST_SPIRIT
    cmp	r1, r0
    beq	.L_F_0805D6E8_skip_6
    cmp	r1, r0
    bgt	.L_F_0805D6E8_skip_7
    sub	r0, #32
    cmp	r1, r0
    bgt	.L_F_0805D6E8_skip_8
    sub	r0, #9
    cmp	r1, r0
    blt	.L_F_0805D6E8_skip_8
    b	.L_F_0805D6E8_skip_6
    .ltorg
.L_F_0805D6E8_skip_7:
    ldr	r0, =CARD_TSUKUYOMI
    cmp	r1, r0
    beq	.L_F_0805D6E8_skip_6
.L_F_0805D6E8_skip_8:
    add	r0, r5, #0
    bl	RemoveCardFromEffectRegister
.L_F_0805D6E8_skip_6:
    add	r6, #1
    mov	r5, sl
    ldrh	r5, [r5, #28]
    lsl	r0, r5, #19
    lsr	r0, r0, #25
    cmp	r6, r0
    blt	.L_F_0805D6E8_loop_2
.L_F_0805D6E8_skip_5:
    movs	r6, #0
    ldr	r2, =PLAYER_DUEL_DATA_SIZE
    mov	r0, r8
    mul	r0, r2
    ldr	r7, =PlayerDuelData
    add	r1, r0, r7
    ldrh	r3, [r1, #30]
    lsl	r0, r3, #21
    lsr	r0, r0, #25
    cmp	r6, r0
    blt	.L_F_0805D6E8_skip_9
    bl	.L_F_08061382
.L_F_0805D6E8_skip_9:
    add	r5, r7, #0
    add	r4, r2, #0
    ldr	r7, =card_number_to_id
    mov	r9, r7
    add	r7, r1, #0
.L_F_0805D6E8_loop_3:
    mov	r0, r8
    mul	r0, r4
    add	r0, r6, r0
    ldr	r2, =0x000029A4
    add	r1, r5, r2
    add	r0, r0, r1
    ldrb	r2, [r0, #0]
    movs	r0, #127
    and	r0, r2
    lsl	r1, r0, #2
    add	r1, r1, r0
    lsl	r1, r1, #4
    movs	r0, #128
    and	r0, r2
    lsl	r0, r0, #16
    lsr	r0, r0, #23
    mul	r0, r4
    add	r1, r1, r0
    add	r1, r1, r5
    ldrh	r1, [r1, #36]
    lsl	r0, r1, #17
    lsr	r0, r0, #16
    add	r0, r9
    ldrh	r1, [r0, #0]
    ldr	r0, =CARD_YZ_TANK_DRAGON
    cmp	r1, r0
    bgt	.L_F_0805D6E8_skip_10
    sub	r0, #1
    cmp	r1, r0
    bge	.L_F_0805D6E8_skip_11
    sub	r0, #72
    cmp	r1, r0
    beq	.L_F_0805D6E8_skip_11
    cmp	r1, r0
    bgt	.L_F_0805D6E8_skip_12
    sub	r0, #51
    cmp	r1, r0
    bgt	.L_F_0805D6E8_skip_13
    sub	r0, #1
    cmp	r1, r0
    blt	.L_F_0805D6E8_skip_13
    b	.L_F_0805D6E8_skip_11
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_F_0805D6E8_skip_12:
    ldr	r0, =0x000015B4
    b	.L_F_0805D6E8_skip_14
    .ltorg
.L_F_0805D6E8_skip_10:
    ldr	r0, =CARD_ELEMENTAL_HERO_THUNDER_GIANT
    cmp	r1, r0
    bgt	.L_F_0805D6E8_skip_15
    sub	r0, #1
    cmp	r1, r0
    bge	.L_F_0805D6E8_skip_11
    ldr	r0, =0x000015FC
    b	.L_F_0805D6E8_skip_14
    .ltorg
.L_F_0805D6E8_skip_15:
    ldr	r0, =0x00001943
.L_F_0805D6E8_skip_14:
    cmp	r1, r0
    beq	.L_F_0805D6E8_skip_11
.L_F_0805D6E8_skip_13:
    add	r0, r2, #0
    bl	F_0800B6E8
.L_F_0805D6E8_skip_11:
    add	r6, #1
    ldrh	r3, [r7, #30]
    lsl	r0, r3, #21
    lsr	r0, r0, #25
    cmp	r6, r0
    blt	.L_F_0805D6E8_loop_3
    bl	.L_F_08061382
    .ltorg

.L_F_0805D950:
    movs	r6, #0
    ldr	r1, =PlayerDuelData
    ldr	r4, =PLAYER_DUEL_DATA_SIZE
    mov	r2, r8
    mul	r2, r4
    add	r3, r2, r1
    ldrh	r5, [r3, #28]
    lsl	r0, r5, #19
    lsr	r0, r0, #25
    cmp	r6, r0
    blt	.L_F_0805D950_skip
    bl	.L_F_08061382
.L_F_0805D950_skip:
    add	r5, r1, #0
    mov	sl, r4
    add	r7, r2, #0
    ldr	r0, =card_stats
    mov	r9, r0
    add	r4, r3, #0
.L_F_0805D950_loop:
    add	r0, r6, r7
    ldr	r2, =0x000028A4
    add	r1, r5, r2
    add	r0, r0, r1
    ldrb	r2, [r0, #0]
    movs	r0, #127
    and	r0, r2
    lsl	r1, r0, #2
    add	r1, r1, r0
    lsl	r1, r1, #4
    movs	r0, #128
    and	r0, r2
    lsl	r0, r0, #16
    lsr	r0, r0, #23
    mov	r3, sl
    mul	r3, r0
    add	r0, r3, #0
    add	r1, r1, r0
    add	r1, r1, r5
    ldrh	r1, [r1, #36]
    lsl	r0, r1, #17
    lsr	r0, r0, #15
    add	r0, r9
    ldr	r0, [r0, #0]
    movs	r1, #248
    lsl	r1, r1, #17
    and	r0, r1
    lsr	r0, r0, #20
    cmp	r0, #20
    bhi	.L_F_0805D950_skip_2
    add	r0, r2, #0
    bl	RemoveCardFromEffectRegister
.L_F_0805D950_skip_2:
    add	r6, #1
    ldrh	r1, [r4, #28]
    lsl	r0, r1, #19
    lsr	r0, r0, #25
    cmp	r6, r0
    blt	.L_F_0805D950_loop
    bl	.L_F_08061382
    .ltorg

.L_F_0805D9D8:
    movs	r6, #0
    ldr	r5, =PlayerDuelData
    ldr	r2, =PLAYER_DUEL_DATA_SIZE
    mov	r9, r2
    mov	r4, r8
    mul	r4, r2
    add	r2, r4, r5
    ldrb	r3, [r2, #31]
    lsr	r1, r3, #3
    add	r3, r2, #0
    add	r3, #32
    movs	r0, #3
    ldrb	r7, [r3, #0]
    and	r0, r7
    lsl	r0, r0, #5
    orr	r0, r1
    cmp	r6, r0
    blt	.L_F_0805D9D8_skip
    bl	.L_F_08061382
.L_F_0805D9D8_skip:
    mov	sl, r9
    mov	r9, r4
    add	r7, r2, #0
    add	r4, r3, #0
.L_F_0805D9D8_loop:
    mov	r1, r9
    add	r0, r6, r1
    ldr	r2, =UnkRam_02024C74 - PlayerDuelData
    add	r1, r5, r2
    add	r0, r0, r1
    ldrb	r2, [r0, #0]
    movs	r0, #127
    and	r0, r2
    lsl	r1, r0, #2
    add	r1, r1, r0
    lsl	r1, r1, #4
    movs	r0, #128
    and	r0, r2
    lsl	r0, r0, #16
    lsr	r0, r0, #23
    mov	r3, sl
    mul	r3, r0
    add	r0, r3, #0
    add	r1, r1, r0
    add	r1, r1, r5
    ldrh	r1, [r1, #36]
    lsl	r0, r1, #17
    ldr	r1, =card_stats
    lsr	r0, r0, #15
    add	r0, r0, r1
    ldr	r0, [r0, #0]
    movs	r1, #248
    lsl	r1, r1, #17
    and	r0, r1
    lsr	r0, r0, #20
    cmp	r0, #20
    bhi	.L_F_0805D9D8_skip_2
    add	r0, r2, #0
    bl	RemoveCardFromEffectRegister
.L_F_0805D9D8_skip_2:
    add	r6, #1
    ldrb	r0, [r7, #31]
    lsr	r1, r0, #3
    movs	r0, #3
    ldrb	r2, [r4, #0]
    and	r0, r2
    lsl	r0, r0, #5
    orr	r0, r1
    cmp	r6, r0
    blt	.L_F_0805D9D8_loop
    bl	.L_F_08061382
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg

.L_F_0805DA78:
    movs	r6, #0
    ldr	r1, =PlayerDuelData
    ldr	r5, =PLAYER_DUEL_DATA_SIZE
    mov	r2, r8
    mul	r2, r5
    add	r3, r2, r1
    ldrh	r7, [r3, #28]
    lsl	r0, r7, #19
    lsr	r0, r0, #25
    cmp	r6, r0
    blt	.L_F_0805DA78_skip
    bl	.L_F_08061382
.L_F_0805DA78_skip:
    add	r7, r1, #0
    mov	sl, r5
    mov	r9, r2
    add	r5, r3, #0
.L_F_0805DA78_loop:
    mov	r1, r9
    add	r0, r6, r1
    ldr	r2, =0x000028A4
    add	r1, r7, r2
    add	r0, r0, r1
    ldrb	r2, [r0, #0]
    movs	r0, #127
    and	r0, r2
    lsl	r1, r0, #2
    add	r1, r1, r0
    lsl	r1, r1, #4
    movs	r0, #128
    and	r0, r2
    lsl	r0, r0, #16
    lsr	r0, r0, #23
    mov	r3, sl
    mul	r3, r0
    add	r0, r3, #0
    add	r1, r1, r0
    add	r1, r1, r7
    ldrh	r1, [r1, #36]
    lsl	r0, r1, #17
    ldr	r1, =card_number_to_id
    lsr	r0, r0, #16
    add	r0, r0, r1
    ldrh	r0, [r0, #0]
    cmp	r0, r4
    bne	.L_F_0805DA78_skip_2
    add	r0, r2, #0
    bl	RemoveCardFromEffectRegister
.L_F_0805DA78_skip_2:
    add	r6, #1
    ldrh	r1, [r5, #28]
    lsl	r0, r1, #19
    lsr	r0, r0, #25
    cmp	r6, r0
    blt	.L_F_0805DA78_loop
    bl	.L_F_08061382
    .ltorg

.L_F_0805DAF8:
    movs	r2, #0
    str	r2, [sp, #132]
    movs	r6, #0
    ldr	r3, =PlayerDuelData
    movs	r0, #1
    mov	r4, r8
    sub	r0, r0, r4
    ldr	r1, =PLAYER_DUEL_DATA_SIZE
    mul	r1, r0
    add	r2, r1, r3
    ldr	r0, [r2, #28]
    lsl	r0, r0, #12
    lsr	r0, r0, #25
    cmp	r6, r0
    blt	.L_F_0805DAF8_skip
    bl	.L_F_08061382
.L_F_0805DAF8_skip:
    add	r7, r3, #0
    add	r5, r1, #0
    add	r4, r2, #0
.L_F_0805DAF8_loop:
    add	r0, r6, r5
    ldr	r2, =0x00002924
    add	r1, r7, r2
    add	r0, r0, r1
    ldrb	r0, [r0, #0]
    bl	RemoveCardFromEffectRegister
    add	r6, #1
    ldr	r0, [r4, #28]
    lsl	r0, r0, #12
    lsr	r0, r0, #25
    cmp	r6, r0
    blt	.L_F_0805DAF8_loop
    bl	.L_F_08061382
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg

.L_F_0805DB4C:
    movs	r3, #0
    str	r3, [sp, #132]
    movs	r6, #0
    ldr	r1, =PlayerDuelData
    ldr	r0, =PLAYER_DUEL_DATA_SIZE
    mov	r2, r8
    mul	r2, r0
    add	r3, r2, r1
    ldr	r0, [r3, #28]
    lsl	r0, r0, #12
    lsr	r0, r0, #25
    cmp	r6, r0
    blt	.L_F_0805DB4C_skip
    bl	.L_F_08061382
.L_F_0805DB4C_skip:
    add	r7, r1, #0
    add	r5, r2, #0
    add	r4, r3, #0
.L_F_0805DB4C_loop:
    add	r0, r6, r5
    ldr	r2, =0x00002924
    add	r1, r7, r2
    add	r0, r0, r1
    ldrb	r0, [r0, #0]
    bl	RemoveCardFromEffectRegister
    add	r6, #1
    ldr	r0, [r4, #28]
    lsl	r0, r0, #12
    lsr	r0, r0, #25
    cmp	r6, r0
    blt	.L_F_0805DB4C_loop
    bl	.L_F_08061382
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg

.L_F_0805DB9C:
    movs	r6, #0
    ldr	r1, .L_F_0805DB9C_pool
    ldr	r3, .L_F_0805DB9C_pool_2
    mov	r0, r8
    mul	r0, r3
    add	r2, r0, r1
    ldr	r0, [r2, #28]
    lsl	r0, r0, #12
    lsr	r0, r0, #25
    cmp	r6, r0
    blt	.L_F_0805DB9C_skip
    bl	.L_F_08061382
.L_F_0805DB9C_skip:
    mov	r9, r3
    str	r2, [sp, #140]
.L_F_0805DB9C_loop:
    mov	r3, r9
    mov	r0, r8
    mul	r0, r3
    add	r0, r6, r0
    ldr	r4, .L_F_0805DB9C_pool
    ldr	r5, .L_F_0805DB9C_pool_3
    add	r1, r4, r5
    add	r0, r0, r1
    ldrb	r5, [r0, #0]
    add	r7, r5, #0
    movs	r0, #127
    and	r0, r5
    lsl	r1, r0, #2
    add	r1, r1, r0
    lsl	r1, r1, #4
    movs	r0, #128
    and	r0, r5
    lsl	r0, r0, #16
    lsr	r0, r0, #23
    mov	r2, r9
    mul	r2, r0
    add	r0, r2, #0
    add	r1, r1, r0
    add	r1, r1, r4
    ldrh	r1, [r1, #36]
    lsl	r0, r1, #17
    ldr	r1, .L_F_0805DB9C_pool_4
    lsr	r0, r0, #15
    add	r4, r0, r1
    ldr	r0, [r4, #0]
    movs	r1, #248
    lsl	r1, r1, #17
    and	r0, r1
    lsr	r0, r0, #20
    cmp	r0, #17
    bne	.L_F_0805DB9C_skip_2
    mov	r0, r8
    add	r1, r5, #0
    bl	F_0805AC58
    lsl	r0, r0, #16
    cmp	r0, #0
    beq	.L_F_0805DB9C_skip_2
    mov	r3, sl
    cmp	r3, #6
    bne	.L_F_0805DB9C_skip_3
    ldr	r0, [r4, #0]
    movs	r1, #240
    lsl	r1, r1, #21
    and	r0, r1
    lsr	r0, r0, #25
    cmp	r0, #5
    bls	.L_F_0805DB9C_skip_2
    add	r0, r5, #0
    bl	RemoveCardFromEffectRegister
    b	.L_F_0805DB9C_skip_2
.L_F_0805DB9C_pool:
    .word PlayerDuelData
.L_F_0805DB9C_pool_2:
    .word 0x00002B08
.L_F_0805DB9C_pool_3:
    .word 0x00002924
.L_F_0805DB9C_pool_4:
    .word card_stats
.L_F_0805DB9C_skip_3:
    ldr	r0, [r4, #0]
    movs	r1, #240
    lsl	r1, r1, #21
    and	r0, r1
    lsr	r0, r0, #25
    cmp	r0, sl
    bne	.L_F_0805DB9C_skip_2
    add	r0, r7, #0
    bl	RemoveCardFromEffectRegister
.L_F_0805DB9C_skip_2:
    add	r6, #1
    ldr	r4, [sp, #140]
    ldr	r0, [r4, #28]
    lsl	r0, r0, #12
    lsr	r0, r0, #25
    cmp	r6, r0
    blt	.L_F_0805DB9C_loop
    bl	.L_F_08061382

.L_F_0805DC62:
    movs	r5, #1
    str	r5, [sp, #128]
    movs	r6, #0
    ldr	r3, =PlayerDuelData
    ldr	r7, [sp, #132]
    mov	r0, r8
    sub	r1, r7, r0
    ldr	r0, =PLAYER_DUEL_DATA_SIZE
    mul	r1, r0
    add	r2, r1, r3
    ldr	r0, [r2, #28]
    lsl	r0, r0, #12
    lsr	r0, r0, #25
    cmp	r6, r0
    blt	.L_F_0805DC62_skip
    bl	.L_F_08061382
.L_F_0805DC62_skip:
    add	r7, r3, #0
    add	r5, r1, #0
    add	r4, r2, #0
.L_F_0805DC62_loop:
    add	r0, r6, r5
    ldr	r2, =0x00002924
    add	r1, r7, r2
    add	r0, r0, r1
    ldrb	r0, [r0, #0]
    bl	RemoveCardFromEffectRegister
    add	r6, #1
    ldr	r0, [r4, #28]
    lsl	r0, r0, #12
    lsr	r0, r0, #25
    cmp	r6, r0
    blt	.L_F_0805DC62_loop
    bl	.L_F_08061382
    .ltorg

.L_F_0805DCB4:
    movs	r6, #0
    ldr	r1, =PlayerDuelData
    ldr	r4, =PLAYER_DUEL_DATA_SIZE
    mov	r2, r8
    mul	r2, r4
    add	r3, r2, r1
    ldrh	r5, [r3, #28]
    lsl	r0, r5, #19
    lsr	r0, r0, #25
    cmp	r6, r0
    blt	.L_F_0805DCB4_skip
    bl	.L_F_08061382
.L_F_0805DCB4_skip:
    add	r5, r1, #0
    mov	r9, r4
    add	r7, r2, #0
    add	r4, r3, #0
.L_F_0805DCB4_loop:
    add	r0, r6, r7
    ldr	r2, =0x000028A4
    add	r1, r5, r2
    add	r0, r0, r1
    ldrb	r2, [r0, #0]
    movs	r0, #127
    and	r0, r2
    lsl	r1, r0, #2
    add	r1, r1, r0
    lsl	r1, r1, #4
    movs	r0, #128
    and	r0, r2
    lsl	r0, r0, #16
    lsr	r0, r0, #23
    mov	r3, r9
    mul	r3, r0
    add	r0, r3, #0
    add	r1, r1, r0
    add	r1, r1, r5
    ldrh	r1, [r1, #36]
    lsl	r0, r1, #17
    ldr	r1, =card_stats
    lsr	r0, r0, #15
    add	r0, r0, r1
    ldr	r0, [r0, #0]
    movs	r1, #248
    lsl	r1, r1, #17
    and	r0, r1
    lsr	r0, r0, #20
    cmp	r0, #22
    bne	.L_F_0805DCB4_skip_2
    add	r0, r2, #0
    bl	RemoveCardFromEffectRegister
.L_F_0805DCB4_skip_2:
    add	r6, #1
    ldrh	r1, [r4, #28]
    lsl	r0, r1, #19
    lsr	r0, r0, #25
    cmp	r6, r0
    blt	.L_F_0805DCB4_loop
    bl	.L_F_08061382
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg

.L_F_0805DD3C:
    movs	r6, #0
    ldr	r1, =PlayerDuelData
    ldr	r3, =PLAYER_DUEL_DATA_SIZE
    mov	r0, r8
    mul	r0, r3
    add	r2, r0, r1
    ldrh	r4, [r2, #28]
    lsl	r0, r4, #19
    lsr	r0, r0, #25
    cmp	r6, r0
    blt	.L_F_0805DD3C_skip
    bl	.L_F_08061486
.L_F_0805DD3C_skip:
    add	r5, r1, #0
    add	r4, r3, #0
    ldr	r7, =card_number_to_id
    mov	r9, r7
    add	r7, r2, #0
.L_F_0805DD3C_loop:
    mov	r0, r8
    mul	r0, r4
    add	r0, r6, r0
    ldr	r2, =0x000028A4
    add	r1, r5, r2
    add	r0, r0, r1
    ldrb	r2, [r0, #0]
    movs	r0, #127
    and	r0, r2
    lsl	r1, r0, #2
    add	r1, r1, r0
    lsl	r1, r1, #4
    movs	r0, #128
    and	r0, r2
    lsl	r0, r0, #16
    lsr	r0, r0, #23
    mul	r0, r4
    add	r1, r1, r0
    add	r1, r1, r5
    ldrh	r1, [r1, #36]
    lsl	r0, r1, #17
    lsr	r0, r0, #16
    add	r0, r9
    ldrh	r1, [r0, #0]
    ldr	r0, =CARD_BLUE_EYES_TOON_DRAGON
    cmp	r1, r0
    beq	.L_F_0805DD3C_skip_2
    cmp	r1, r0
    bgt	.L_F_0805DD3C_skip_3
    ldr	r0, =0x00001123
    cmp	r1, r0
    beq	.L_F_0805DD3C_skip_2
    cmp	r1, r0
    blt	.L_F_0805DD3C_skip_4
    ldr	r0, =CARD_TOON_SUMMONED_SKULL
    cmp	r1, r0
    bgt	.L_F_0805DD3C_skip_4
    sub	r0, #2
    b	.L_F_0805DD3C_skip_5
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_F_0805DD3C_skip_3:
    ldr	r0, =CARD_TOON_DARK_MAGICIAN_GIRL
    cmp	r1, r0
    beq	.L_F_0805DD3C_skip_2
    cmp	r1, r0
    bgt	.L_F_0805DD3C_skip_6
    ldr	r0, =CARD_TOON_WORLD
    cmp	r1, r0
    beq	.L_F_0805DD3C_skip_2
    b	.L_F_0805DD3C_skip_4
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_F_0805DD3C_skip_6:
    ldr	r0, =CARD_TOON_GOBLIN_ATTACK_FORCE
    cmp	r1, r0
    bgt	.L_F_0805DD3C_skip_4
    sub	r0, #5
.L_F_0805DD3C_skip_5:
    cmp	r1, r0
    blt	.L_F_0805DD3C_skip_4
.L_F_0805DD3C_skip_2:
    add	r0, r2, #0
    bl	RemoveCardFromEffectRegister
.L_F_0805DD3C_skip_4:
    add	r6, #1
    ldrh	r3, [r7, #28]
    lsl	r0, r3, #19
    lsr	r0, r0, #25
    cmp	r6, r0
    blt	.L_F_0805DD3C_loop
    bl	.L_F_08061486
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg

.L_F_0805DE10:
    movs	r6, #0
    ldr	r3, =PlayerDuelData
    ldr	r4, =PLAYER_DUEL_DATA_SIZE
    mov	r0, r8
    mul	r0, r4
    add	r2, r0, r3
    ldrb	r5, [r2, #27]
    lsr	r1, r5, #7
    movs	r0, #63
    ldrb	r7, [r2, #28]
    and	r0, r7
    lsl	r0, r0, #1
    orr	r0, r1
    cmp	r6, r0
    blt	.L_F_0805DE10_skip
    bl	.L_F_08061382
.L_F_0805DE10_skip:
    mov	sl, r3
    mov	r9, r4
    add	r7, r2, #0
.L_F_0805DE10_loop:
    mov	r1, r9
    mov	r0, r8
    mul	r0, r1
    add	r0, r6, r0
    ldr	r1, =UnkRam_02024A74 - PlayerDuelData
    add	r1, sl
    add	r0, r0, r1
    ldrb	r5, [r0, #0]
    movs	r0, #127
    and	r0, r5
    lsl	r1, r0, #2
    add	r1, r1, r0
    lsl	r1, r1, #4
    movs	r0, #128
    and	r0, r5
    lsl	r0, r0, #16
    lsr	r0, r0, #23
    mov	r2, r9
    mul	r2, r0
    add	r0, r2, #0
    add	r1, r1, r0
    mov	r3, sl
    add	r4, r1, r3
    add	r0, r4, #0
    add	r0, #48
    ldrb	r0, [r0, #0]
    lsl	r0, r0, #27
    lsr	r0, r0, #27
    cmp	r0, #20
    bhi	.L_F_0805DE10_skip_2
    add	r0, r5, #0
    movs	r1, #2
    bl	F_0800DDC0
    lsl	r0, r0, #16
    cmp	r0, #0
    beq	.L_F_0805DE10_skip_2
    add	r0, r4, #0
    add	r0, #49
    ldrb	r0, [r0, #0]
    lsl	r0, r0, #28
    lsr	r0, r0, #28
    cmp	r0, #4
    bhi	.L_F_0805DE10_skip_2
    ldrh	r4, [r4, #36]
    lsl	r0, r4, #17
    lsr	r0, r0, #17
    bl	F_080DD328
    cmp	r0, #0
    bne	.L_F_0805DE10_skip_2
    add	r0, r5, #0
    bl	RemoveCardFromEffectRegister
.L_F_0805DE10_skip_2:
    add	r6, #1
    ldrb	r4, [r7, #27]
    lsr	r1, r4, #7
    movs	r0, #63
    ldrb	r5, [r7, #28]
    and	r0, r5
    lsl	r0, r0, #1
    orr	r0, r1
    cmp	r6, r0
    blt	.L_F_0805DE10_loop
    bl	.L_F_08061382
    .ltorg

.L_F_0805DEC8:
    movs	r6, #0
    ldr	r1, =PlayerDuelData
    ldr	r3, =PLAYER_DUEL_DATA_SIZE
    mov	r0, r8
    mul	r0, r3
    add	r2, r0, r1
    ldrh	r7, [r2, #28]
    lsl	r0, r7, #19
    lsr	r0, r0, #25
    cmp	r6, r0
    blt	.L_F_0805DEC8_skip
    bl	.L_F_08061382
.L_F_0805DEC8_skip:
    add	r5, r1, #0
    add	r4, r3, #0
    ldr	r0, =card_number_to_id
    mov	r9, r0
    add	r7, r2, #0
.L_F_0805DEC8_loop:
    mov	r0, r8
    mul	r0, r4
    add	r0, r6, r0
    ldr	r2, =0x000028A4
    add	r1, r5, r2
    add	r0, r0, r1
    ldrb	r3, [r0, #0]
    movs	r0, #127
    and	r0, r3
    lsl	r1, r0, #2
    add	r1, r1, r0
    lsl	r1, r1, #4
    movs	r0, #128
    and	r0, r3
    lsl	r0, r0, #16
    lsr	r0, r0, #23
    mul	r0, r4
    add	r1, r1, r0
    add	r1, r1, r5
    ldrh	r1, [r1, #36]
    lsl	r2, r1, #17
    lsr	r0, r2, #16
    add	r0, r9
    ldrh	r1, [r0, #0]
    ldr	r0, =0x0000158D
    cmp	r1, r0
    bgt	.L_F_0805DEC8_skip_2
    sub	r0, #8
    cmp	r1, r0
    blt	.L_F_0805DEC8_skip_2
    ldr	r1, =card_stats
    lsr	r0, r2, #15
    add	r0, r0, r1
    ldr	r0, [r0, #0]
    lsl	r0, r0, #14
    lsr	r0, r0, #23
    lsl	r1, r0, #2
    add	r1, r1, r0
    ldr	r0, =0x000002EE
    cmp	r1, r0
    bgt	.L_F_0805DEC8_skip_2
    add	r0, r3, #0
    bl	RemoveCardFromEffectRegister
.L_F_0805DEC8_skip_2:
    add	r6, #1
    ldrh	r3, [r7, #28]
    lsl	r0, r3, #19
    lsr	r0, r0, #25
    cmp	r6, r0
    blt	.L_F_0805DEC8_loop
    bl	.L_F_08061382
    .ltorg

.L_F_0805DF70:
    movs	r6, #0
    ldr	r1, =PlayerDuelData
    ldr	r3, =PLAYER_DUEL_DATA_SIZE
    mov	r0, r8
    mul	r0, r3
    add	r2, r0, r1
    ldrh	r4, [r2, #28]
    lsl	r0, r4, #19
    lsr	r0, r0, #25
    cmp	r6, r0
    blt	.L_F_0805DF70_skip
    bl	.L_F_08061382
.L_F_0805DF70_skip:
    add	r5, r1, #0
    add	r4, r3, #0
    add	r7, r2, #0
.L_F_0805DF70_loop:
    mov	r0, r8
    mul	r0, r4
    add	r0, r6, r0
    ldr	r2, =0x000028A4
    add	r1, r5, r2
    add	r0, r0, r1
    ldrb	r2, [r0, #0]
    movs	r0, #127
    and	r0, r2
    lsl	r1, r0, #2
    add	r1, r1, r0
    lsl	r1, r1, #4
    movs	r0, #128
    and	r0, r2
    lsl	r0, r0, #16
    lsr	r0, r0, #23
    mul	r0, r4
    add	r1, r1, r0
    add	r1, r1, r5
    ldrh	r1, [r1, #36]
    lsl	r0, r1, #17
    ldr	r1, =card_stats
    lsr	r0, r0, #15
    add	r0, r0, r1
    ldr	r1, [r0, #0]
    movs	r0, #248
    lsl	r0, r0, #17
    and	r0, r1
    lsr	r0, r0, #20
    cmp	r0, #22
    bne	.L_F_0805DF70_skip_2
    movs	r0, #224
    lsl	r0, r0, #12
    and	r1, r0
    lsr	r0, r1, #17
    cmp	r0, #2
    bne	.L_F_0805DF70_skip_2
    add	r0, r2, #0
    bl	RemoveCardFromEffectRegister
.L_F_0805DF70_skip_2:
    add	r6, #1
    ldrh	r3, [r7, #28]
    lsl	r0, r3, #19
    lsr	r0, r0, #25
    cmp	r6, r0
    blt	.L_F_0805DF70_loop
    bl	.L_F_08061382
    .ltorg

.L_F_0805E000:
    movs	r6, #0
    ldr	r1, =PlayerDuelData
    ldr	r3, =PLAYER_DUEL_DATA_SIZE
    mov	r0, r8
    mul	r0, r3
    add	r2, r0, r1
    ldrh	r4, [r2, #30]
    lsl	r0, r4, #21
    lsr	r0, r0, #25
    cmp	r6, r0
    blt	.L_F_0805E000_skip
    bl	.L_F_08061382
.L_F_0805E000_skip:
    mov	r9, r1
    add	r7, r3, #0
    str	r2, [sp, #144]
.L_F_0805E000_loop:
    mov	r0, r8
    mul	r0, r7
    add	r0, r6, r0
    ldr	r1, =PlayerDuelData_unk_29A4_0
    add	r1, r9
    add	r0, r0, r1
    ldrb	r4, [r0, #0]
    movs	r3, #127
    and	r3, r4
    lsl	r1, r3, #2
    add	r1, r1, r3
    lsl	r1, r1, #4
    movs	r2, #128
    and	r2, r4
    lsl	r0, r2, #16
    lsr	r0, r0, #23
    mul	r0, r7
    add	r1, r1, r0
    add	r1, r9
    ldrh	r1, [r1, #36]
    lsl	r5, r1, #17
    lsl	r0, r3, #2
    add	r0, r0, r3
    lsl	r0, r0, #4
    lsl	r2, r2, #24
    lsr	r2, r2, #31
    add	r1, r2, #0
    mul	r1, r7
    add	r0, r0, r1
    add	r0, r9
    ldrh	r0, [r0, #36]
    lsl	r0, r0, #17
    lsr	r0, r0, #15
    ldr	r1, =card_stats
    add	r0, r0, r1
    ldr	r0, [r0, #0]
    movs	r1, #240
    lsl	r1, r1, #21
    and	r0, r1
    lsr	r0, r0, #25
    cmp	r0, sl
    bne	.L_F_0805E000_skip_2
    ldr	r0, =card_number_to_id
    lsr	r1, r5, #16
    add	r1, r1, r0
    ldrh	r1, [r1, #0]
    ldr	r0, =CARD_YZ_TANK_DRAGON
    cmp	r1, r0
    bgt	.L_F_0805E000_skip_3
    sub	r0, #1
    cmp	r1, r0
    bge	.L_F_0805E000_skip_2
    sub	r0, #72
    cmp	r1, r0
    beq	.L_F_0805E000_skip_2
    cmp	r1, r0
    bgt	.L_F_0805E000_skip_4
    sub	r0, #51
    cmp	r1, r0
    bgt	.L_F_0805E000_skip_5
    sub	r0, #1
    cmp	r1, r0
    blt	.L_F_0805E000_skip_5
    b	.L_F_0805E000_skip_2
    .ltorg
.L_F_0805E000_skip_4:
    ldr	r0, =0x000015B4
    b	.L_F_0805E000_skip_6
    .ltorg
.L_F_0805E000_skip_3:
    ldr	r0, =CARD_ELEMENTAL_HERO_THUNDER_GIANT
    cmp	r1, r0
    bgt	.L_F_0805E000_skip_7
    sub	r0, #1
    cmp	r1, r0
    bge	.L_F_0805E000_skip_2
    ldr	r0, =0x000015FC
    b	.L_F_0805E000_skip_6
    .ltorg
.L_F_0805E000_skip_7:
    ldr	r0, =0x00001943
.L_F_0805E000_skip_6:
    cmp	r1, r0
    beq	.L_F_0805E000_skip_2
.L_F_0805E000_skip_5:
    add	r0, r4, #0
    bl	F_0800B6E8
.L_F_0805E000_skip_2:
    add	r6, #1
    ldr	r2, [sp, #144]
    ldrh	r2, [r2, #30]
    lsl	r0, r2, #21
    lsr	r0, r0, #25
    cmp	r6, r0
    blt	.L_F_0805E000_loop
    bl	.L_F_08061382
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg

.L_F_0805E0FC:
    movs	r3, #0
    str	r3, [sp, #132]
    movs	r6, #0
    ldr	r1, =PlayerDuelData
    ldr	r4, =PLAYER_DUEL_DATA_SIZE
    mov	r2, r8
    mul	r2, r4
    add	r3, r2, r1
    ldrh	r5, [r3, #30]
    lsl	r0, r5, #21
    lsr	r0, r0, #25
    cmp	r6, r0
    blt	.L_F_0805E0FC_skip
    bl	.L_F_08061382
.L_F_0805E0FC_skip:
    add	r5, r1, #0
    mov	sl, r4
    mov	r9, r2
    add	r7, r3, #0
.L_F_0805E0FC_loop:
    mov	r1, r9
    add	r0, r6, r1
    ldr	r2, =0x000029A4
    add	r1, r5, r2
    add	r0, r0, r1
    ldrb	r4, [r0, #0]
    movs	r0, #127
    and	r0, r4
    lsl	r1, r0, #2
    add	r1, r1, r0
    lsl	r1, r1, #4
    movs	r0, #128
    and	r0, r4
    lsl	r0, r0, #16
    lsr	r0, r0, #23
    mov	r3, sl
    mul	r3, r0
    add	r0, r3, #0
    add	r1, r1, r0
    add	r1, r1, r5
    ldrh	r1, [r1, #36]
    lsl	r1, r1, #17
    lsr	r1, r1, #17
    mov	r0, r8
    bl	F_0806E22C
    cmp	r0, #0
    beq	.L_F_0805E0FC_skip_2
    add	r0, r4, #0
    bl	F_0800B6E8
.L_F_0805E0FC_skip_2:
    add	r6, #1
    ldrh	r4, [r7, #30]
    lsl	r0, r4, #21
    lsr	r0, r0, #25
    cmp	r6, r0
    blt	.L_F_0805E0FC_loop
    bl	.L_F_08061382
    .ltorg

.L_F_0805E17C:
    movs	r6, #0
    ldr	r1, =PlayerDuelData
    ldr	r4, =PLAYER_DUEL_DATA_SIZE
    mov	r2, r8
    mul	r2, r4
    add	r3, r2, r1
    ldrh	r5, [r3, #28]
    lsl	r0, r5, #19
    lsr	r0, r0, #25
    cmp	r6, r0
    blt	.L_F_0805E17C_skip
    bl	.L_F_08061382
.L_F_0805E17C_skip:
    add	r5, r1, #0
    mov	sl, r4
    add	r7, r2, #0
    ldr	r0, =card_number_to_id
    mov	r9, r0
    add	r4, r3, #0
.L_F_0805E17C_loop:
    add	r0, r6, r7
    ldr	r2, =0x000028A4
    add	r1, r5, r2
    add	r0, r0, r1
    ldrb	r2, [r0, #0]
    movs	r1, #127
    and	r1, r2
    lsl	r0, r1, #2
    add	r0, r0, r1
    lsl	r0, r0, #4
    lsr	r1, r2, #7
    mov	r3, sl
    mul	r3, r1
    add	r1, r3, #0
    add	r0, r0, r1
    add	r0, r0, r5
    ldrh	r0, [r0, #36]
    lsl	r0, r0, #17
    lsr	r0, r0, #16
    add	r0, r9
    ldr	r1, =CARD_JACK_S_KNIGHT
    ldrh	r0, [r0, #0]
    cmp	r0, r1
    bne	.L_F_0805E17C_skip_2
    add	r0, r2, #0
    bl	RemoveCardFromEffectRegister
.L_F_0805E17C_skip_2:
    add	r6, #1
    ldrh	r1, [r4, #28]
    lsl	r0, r1, #19
    lsr	r0, r0, #25
    cmp	r6, r0
    blt	.L_F_0805E17C_loop
    bl	.L_F_08061382
    .ltorg

.L_F_0805E1FC:
    movs	r6, #0
    ldr	r4, =PlayerDuelData
    ldr	r7, =PLAYER_DUEL_DATA_SIZE
    mov	r3, r8
    mul	r3, r7
    add	r2, r3, r4
    ldrb	r5, [r2, #27]
    lsr	r1, r5, #7
    movs	r0, #63
    ldrb	r5, [r2, #28]
    and	r0, r5
    lsl	r0, r0, #1
    orr	r0, r1
    cmp	r6, r0
    blt	.L_F_0805E1FC_skip
    bl	.L_F_08061382
.L_F_0805E1FC_skip:
    add	r5, r4, #0
    mov	sl, r7
    add	r7, r3, #0
    ldr	r0, =card_number_to_id
    mov	r9, r0
    add	r4, r2, #0
.L_F_0805E1FC_loop:
    add	r0, r6, r7
    ldr	r2, =0x00002824
    add	r1, r5, r2
    add	r0, r0, r1
    ldrb	r2, [r0, #0]
    movs	r1, #127
    and	r1, r2
    lsl	r0, r1, #2
    add	r0, r0, r1
    lsl	r0, r0, #4
    lsr	r1, r2, #7
    mov	r3, sl
    mul	r3, r1
    add	r1, r3, #0
    add	r0, r0, r1
    add	r0, r0, r5
    ldrh	r0, [r0, #36]
    lsl	r0, r0, #17
    lsr	r0, r0, #16
    add	r0, r9
    ldr	r1, =CARD_ZOMBIE_TIGER
    ldrh	r0, [r0, #0]
    cmp	r0, r1
    bne	.L_F_0805E1FC_skip_2
    add	r0, r2, #0
    bl	RemoveCardFromEffectRegister
.L_F_0805E1FC_skip_2:
    add	r6, #1
    ldrb	r0, [r4, #27]
    lsr	r1, r0, #7
    movs	r0, #63
    ldrb	r2, [r4, #28]
    and	r0, r2
    lsl	r0, r0, #1
    orr	r0, r1
    cmp	r6, r0
    blt	.L_F_0805E1FC_loop
    bl	.L_F_08061382
    .ltorg

.L_F_0805E28C:
    movs	r6, #0
    ldr	r4, =PlayerDuelData
    ldr	r7, =PLAYER_DUEL_DATA_SIZE
    mov	r3, r8
    mul	r3, r7
    add	r2, r3, r4
    ldrb	r5, [r2, #27]
    lsr	r1, r5, #7
    movs	r0, #63
    ldrb	r5, [r2, #28]
    and	r0, r5
    lsl	r0, r0, #1
    orr	r0, r1
    cmp	r6, r0
    blt	.L_F_0805E28C_skip
    bl	.L_F_08061382
.L_F_0805E28C_skip:
    add	r5, r4, #0
    mov	sl, r7
    add	r7, r3, #0
    ldr	r0, =card_number_to_id
    mov	r9, r0
    add	r4, r2, #0
.L_F_0805E28C_loop:
    add	r0, r6, r7
    ldr	r2, =0x00002824
    add	r1, r5, r2
    add	r0, r0, r1
    ldrb	r2, [r0, #0]
    movs	r1, #127
    and	r1, r2
    lsl	r0, r1, #2
    add	r0, r0, r1
    lsl	r0, r0, #4
    lsr	r1, r2, #7
    mov	r3, sl
    mul	r3, r1
    add	r1, r3, #0
    add	r0, r0, r1
    add	r0, r0, r5
    ldrh	r0, [r0, #36]
    lsl	r0, r0, #17
    lsr	r0, r0, #16
    add	r0, r9
    ldr	r1, =CARD_WICKED_PLANT_TOKEN
    ldrh	r0, [r0, #0]
    cmp	r0, r1
    bne	.L_F_0805E28C_skip_2
    add	r0, r2, #0
    bl	RemoveCardFromEffectRegister
.L_F_0805E28C_skip_2:
    add	r6, #1
    ldrb	r0, [r4, #27]
    lsr	r1, r0, #7
    movs	r0, #63
    ldrb	r2, [r4, #28]
    and	r0, r2
    lsl	r0, r0, #1
    orr	r0, r1
    cmp	r6, r0
    blt	.L_F_0805E28C_loop
    bl	.L_F_08061382
    .ltorg

.L_F_0805E31C:
    movs	r6, #0
    ldr	r1, =PlayerDuelData
    ldr	r2, =PLAYER_DUEL_DATA_SIZE
    mov	r3, r8
    mul	r3, r2
    add	r4, r3, r1
    ldrh	r5, [r4, #28]
    lsl	r0, r5, #19
    lsr	r0, r0, #25
    cmp	r6, r0
    bge	.L_F_0805E31C_skip
    add	r5, r1, #0
    mov	sl, r2
    add	r7, r3, #0
    ldr	r0, =card_number_to_id
    mov	r9, r0
.L_F_0805E31C_loop:
    add	r0, r6, r7
    ldr	r2, =0x000028A4
    add	r1, r5, r2
    add	r0, r0, r1
    ldrb	r2, [r0, #0]
    movs	r1, #127
    and	r1, r2
    lsl	r0, r1, #2
    add	r0, r0, r1
    lsl	r0, r0, #4
    lsr	r1, r2, #7
    mov	r3, sl
    mul	r3, r1
    add	r1, r3, #0
    add	r0, r0, r1
    add	r0, r0, r5
    ldrh	r0, [r0, #36]
    lsl	r0, r0, #17
    lsr	r0, r0, #16
    add	r0, r9
    ldr	r1, =CARD_BLUE_EYES_WHITE_DRAGON
    ldrh	r0, [r0, #0]
    cmp	r0, r1
    bne	.L_F_0805E31C_skip_2
    add	r0, r2, #0
    bl	RemoveCardFromEffectRegister
.L_F_0805E31C_skip_2:
    add	r6, #1
    ldrh	r1, [r4, #28]
    lsl	r0, r1, #19
    lsr	r0, r0, #25
    cmp	r6, r0
    blt	.L_F_0805E31C_loop
.L_F_0805E31C_skip:
    movs	r6, #0
    ldr	r4, =PLAYER_DUEL_DATA_SIZE
    mov	r3, r8
    mul	r3, r4
    ldr	r5, =PlayerDuelData
    add	r2, r3, r5
    ldrb	r7, [r2, #27]
    lsr	r1, r7, #7
    movs	r0, #63
    ldrb	r5, [r2, #28]
    and	r0, r5
    lsl	r0, r0, #1
    orr	r0, r1
    cmp	r6, r0
    blt	.L_F_0805E31C_skip_3
    bl	.L_F_08061382
.L_F_0805E31C_skip_3:
    ldr	r5, =PlayerDuelData
    mov	sl, r4
    add	r7, r3, #0
    ldr	r0, =card_number_to_id
    mov	r9, r0
    add	r4, r2, #0
.L_F_0805E31C_loop_2:
    add	r0, r6, r7
    ldr	r2, =UnkRam_02024A74 - PlayerDuelData
    add	r1, r5, r2
    add	r0, r0, r1
    ldrb	r2, [r0, #0]
    movs	r1, #127
    and	r1, r2
    lsl	r0, r1, #2
    add	r0, r0, r1
    lsl	r0, r0, #4
    lsr	r1, r2, #7
    mov	r3, sl
    mul	r3, r1
    add	r1, r3, #0
    add	r0, r0, r1
    add	r0, r0, r5
    ldrh	r0, [r0, #36]
    lsl	r0, r0, #17
    lsr	r0, r0, #16
    add	r0, r9
    ldr	r1, =CARD_BLUE_EYES_WHITE_DRAGON
    ldrh	r0, [r0, #0]
    cmp	r0, r1
    bne	.L_F_0805E31C_skip_4
    add	r0, r2, #0
    bl	RemoveCardFromEffectRegister
.L_F_0805E31C_skip_4:
    add	r6, #1
    ldrb	r0, [r4, #27]
    lsr	r1, r0, #7
    movs	r0, #63
    ldrb	r2, [r4, #28]
    and	r0, r2
    lsl	r0, r0, #1
    orr	r0, r1
    cmp	r6, r0
    blt	.L_F_0805E31C_loop_2
    bl	.L_F_08061382
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg

.L_F_0805E414:
    movs	r6, #0
    ldr	r1, =PlayerDuelData
    movs	r0, #1
    mov	r3, r8
    sub	r0, r0, r3
    ldr	r4, =PLAYER_DUEL_DATA_SIZE
    add	r2, r0, #0
    mul	r2, r4
    add	r3, r2, r1
    ldr	r0, [r3, #28]
    lsl	r0, r0, #12
    lsr	r0, r0, #25
    cmp	r6, r0
    blt	.L_F_0805E414_skip
    bl	.L_F_08061382
.L_F_0805E414_skip:
    add	r5, r1, #0
    mov	sl, r4
    mov	r9, r2
    add	r7, r3, #0
.L_F_0805E414_loop:
    mov	r4, r9
    add	r0, r6, r4
    ldr	r2, =0x00002924
    add	r1, r5, r2
    add	r0, r0, r1
    ldrb	r4, [r0, #0]
    movs	r0, #127
    and	r0, r4
    lsl	r1, r0, #2
    add	r1, r1, r0
    lsl	r1, r1, #4
    movs	r0, #128
    and	r0, r4
    lsl	r0, r0, #16
    lsr	r0, r0, #23
    mov	r3, sl
    mul	r3, r0
    add	r0, r3, #0
    add	r1, r1, r0
    add	r1, r1, r5
    ldrh	r1, [r1, #36]
    lsl	r0, r1, #17
    ldr	r1, =card_stats
    lsr	r0, r0, #15
    add	r0, r0, r1
    ldr	r0, [r0, #0]
    movs	r1, #248
    lsl	r1, r1, #17
    and	r0, r1
    lsr	r0, r0, #20
    cmp	r0, #20
    bhi	.L_F_0805E414_skip_2
    mov	r0, r8
    add	r1, r4, #0
    bl	F_0805AC58
    lsl	r0, r0, #16
    cmp	r0, #0
    beq	.L_F_0805E414_skip_2
    add	r0, r4, #0
    bl	RemoveCardFromEffectRegister
.L_F_0805E414_skip_2:
    add	r6, #1
    ldr	r0, [r7, #28]
    lsl	r0, r0, #12
    lsr	r0, r0, #25
    cmp	r6, r0
    blt	.L_F_0805E414_loop
    bl	.L_F_08061382
    .ltorg

.L_F_0805E4B0:
    movs	r6, #0
    ldr	r2, =PlayerDuelData
    ldr	r5, =PLAYER_DUEL_DATA_SIZE
    mov	r0, r8
    mul	r0, r5
    add	r3, r0, r2
    ldrb	r7, [r3, #27]
    lsr	r1, r7, #7
    movs	r0, #63
    ldrb	r7, [r3, #28]
    and	r0, r7
    lsl	r0, r0, #1
    orr	r0, r1
    cmp	r6, r0
    bge	.L_F_0805E4B0_skip
    add	r0, r2, #0
    mov	r9, r0
    add	r7, r5, #0
    ldr	r1, =card_number_to_id
    mov	sl, r1
    add	r5, r3, #0
.L_F_0805E4B0_loop:
    mov	r0, r8
    mul	r0, r7
    add	r0, r6, r0
    ldr	r1, =0x00002824
    add	r1, r9
    add	r0, r0, r1
    ldrb	r2, [r0, #0]
    cmp	r2, #255
    beq	.L_F_0805E4B0_skip_2
    movs	r1, #127
    and	r1, r2
    add	r0, r1, #0
    sub	r0, #100
    cmp	r0, #26
    bls	.L_F_0805E4B0_skip_2
    lsl	r0, r1, #2
    add	r0, r0, r1
    lsl	r0, r0, #4
    lsr	r1, r2, #7
    mul	r1, r7
    add	r0, r0, r1
    add	r0, r9
    ldrh	r0, [r0, #36]
    lsl	r0, r0, #17
    lsr	r0, r0, #16
    add	r0, sl
    ldrh	r1, [r0, #0]
    ldr	r0, =CARD_BUSTER_BLADER
    cmp	r1, r0
    beq	.L_F_0805E4B0_skip_3
    cmp	r1, r0
    bgt	.L_F_0805E4B0_skip_4
    ldr	r0, =0x00000FC9
    b	.L_F_0805E4B0_skip_5
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_F_0805E4B0_skip_4:
    ldr	r0, =0x0000142D
.L_F_0805E4B0_skip_5:
    cmp	r1, r0
    beq	.L_F_0805E4B0_skip_6
    b	.L_F_0805E4B0_skip_2
    .ltorg
.L_F_0805E4B0_skip_3:
    ldr	r0, =CARD_SKILLED_WHITE_MAGICIAN
    cmp	r4, r0
    bne	.L_F_0805E4B0_skip_2
    add	r0, r2, #0
    bl	RemoveCardFromEffectRegister
    b	.L_F_0805E4B0_skip_2
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_F_0805E4B0_skip_6:
    ldr	r0, =CARD_SKILLED_DARK_MAGICIAN
    cmp	r4, r0
    bne	.L_F_0805E4B0_skip_2
    add	r0, r2, #0
    bl	RemoveCardFromEffectRegister
.L_F_0805E4B0_skip_2:
    add	r6, #1
    ldrb	r2, [r5, #27]
    lsr	r1, r2, #7
    movs	r0, #63
    ldrb	r3, [r5, #28]
    and	r0, r3
    lsl	r0, r0, #1
    orr	r0, r1
    cmp	r6, r0
    blt	.L_F_0805E4B0_loop
.L_F_0805E4B0_skip:
    movs	r6, #0
    ldr	r2, =PLAYER_DUEL_DATA_SIZE
    mov	r1, r8
    mul	r1, r2
    ldr	r5, =PlayerDuelData
    add	r0, r1, r5
    ldrh	r0, [r0, #28]
    lsl	r0, r0, #19
    lsr	r0, r0, #25
    cmp	r6, r0
    bge	.L_F_0805E4B0_skip_7
    add	r7, r5, #0
    add	r5, r2, #0
    ldr	r0, =card_number_to_id
    mov	sl, r0
    add	r2, r7, #0
    add	r1, r1, r2
    mov	r9, r1
.L_F_0805E4B0_loop_2:
    mov	r0, r8
    mul	r0, r5
    add	r0, r6, r0
    ldr	r3, =0x000028A4
    add	r1, r7, r3
    add	r0, r0, r1
    ldrb	r2, [r0, #0]
    cmp	r2, #255
    beq	.L_F_0805E4B0_skip_8
    movs	r1, #127
    and	r1, r2
    add	r0, r1, #0
    sub	r0, #100
    cmp	r0, #26
    bls	.L_F_0805E4B0_skip_8
    lsl	r0, r1, #2
    add	r0, r0, r1
    lsl	r0, r0, #4
    lsr	r1, r2, #7
    mul	r1, r5
    add	r0, r0, r1
    add	r0, r0, r7
    ldrh	r0, [r0, #36]
    lsl	r0, r0, #17
    lsr	r0, r0, #16
    add	r0, sl
    ldrh	r1, [r0, #0]
    ldr	r0, =CARD_BUSTER_BLADER
    cmp	r1, r0
    beq	.L_F_0805E4B0_skip_9
    cmp	r1, r0
    bgt	.L_F_0805E4B0_skip_10
    ldr	r0, =0x00000FC9
    b	.L_F_0805E4B0_skip_11
    .ltorg
.L_F_0805E4B0_skip_10:
    ldr	r0, =0x0000142D
.L_F_0805E4B0_skip_11:
    cmp	r1, r0
    beq	.L_F_0805E4B0_skip_12
    b	.L_F_0805E4B0_skip_8
    .ltorg
.L_F_0805E4B0_skip_9:
    ldr	r0, =CARD_SKILLED_WHITE_MAGICIAN
    cmp	r4, r0
    bne	.L_F_0805E4B0_skip_8
    add	r0, r2, #0
    bl	RemoveCardFromEffectRegister
    b	.L_F_0805E4B0_skip_8
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_F_0805E4B0_skip_12:
    ldr	r0, =CARD_SKILLED_DARK_MAGICIAN
    cmp	r4, r0
    bne	.L_F_0805E4B0_skip_8
    add	r0, r2, #0
    bl	RemoveCardFromEffectRegister
.L_F_0805E4B0_skip_8:
    add	r6, #1
    mov	r1, r9
    ldrh	r1, [r1, #28]
    lsl	r0, r1, #19
    lsr	r0, r0, #25
    cmp	r6, r0
    blt	.L_F_0805E4B0_loop_2
.L_F_0805E4B0_skip_7:
    movs	r6, #0
    ldr	r2, =PLAYER_DUEL_DATA_SIZE
    mov	r0, r8
    mul	r0, r2
    ldr	r3, =PlayerDuelData
    add	r1, r0, r3
    ldr	r0, [r1, #28]
    lsl	r0, r0, #12
    lsr	r0, r0, #25
    cmp	r6, r0
    blt	.L_F_0805E4B0_skip_13
    bl	.L_F_08061382
.L_F_0805E4B0_skip_13:
    add	r7, r3, #0
    add	r5, r2, #0
    ldr	r0, =card_number_to_id
    mov	sl, r0
    mov	r9, r1
.L_F_0805E4B0_loop_3:
    mov	r0, r8
    mul	r0, r5
    add	r0, r6, r0
    ldr	r2, =0x00002924
    add	r1, r7, r2
    add	r0, r0, r1
    ldrb	r2, [r0, #0]
    cmp	r2, #255
    beq	.L_F_0805E4B0_skip_14
    movs	r1, #127
    and	r1, r2
    add	r0, r1, #0
    sub	r0, #100
    cmp	r0, #26
    bls	.L_F_0805E4B0_skip_14
    lsl	r0, r1, #2
    add	r0, r0, r1
    lsl	r0, r0, #4
    lsr	r1, r2, #7
    mul	r1, r5
    add	r0, r0, r1
    add	r0, r0, r7
    ldrh	r0, [r0, #36]
    lsl	r0, r0, #17
    lsr	r0, r0, #16
    add	r0, sl
    ldrh	r1, [r0, #0]
    ldr	r0, =CARD_BUSTER_BLADER
    cmp	r1, r0
    beq	.L_F_0805E4B0_skip_15
    cmp	r1, r0
    bgt	.L_F_0805E4B0_skip_16
    ldr	r0, =0x00000FC9
    b	.L_F_0805E4B0_skip_17
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_F_0805E4B0_skip_16:
    ldr	r0, =0x0000142D
.L_F_0805E4B0_skip_17:
    cmp	r1, r0
    beq	.L_F_0805E4B0_skip_18
    b	.L_F_0805E4B0_skip_14
    .ltorg
.L_F_0805E4B0_skip_15:
    ldr	r0, =CARD_SKILLED_WHITE_MAGICIAN
    cmp	r4, r0
    bne	.L_F_0805E4B0_skip_14
    add	r0, r2, #0
    bl	RemoveCardFromEffectRegister
    b	.L_F_0805E4B0_skip_14
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_F_0805E4B0_skip_18:
    ldr	r0, =CARD_SKILLED_DARK_MAGICIAN
    cmp	r4, r0
    bne	.L_F_0805E4B0_skip_14
    add	r0, r2, #0
    bl	RemoveCardFromEffectRegister
.L_F_0805E4B0_skip_14:
    add	r6, #1
    mov	r3, r9
    ldr	r0, [r3, #28]
    lsl	r0, r0, #12
    lsr	r0, r0, #25
    cmp	r6, r0
    blt	.L_F_0805E4B0_loop_3
    bl	.L_F_08061382
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg

.L_F_0805E700:
    movs	r6, #0
    ldr	r1, =PlayerDuelData
    ldr	r3, =PLAYER_DUEL_DATA_SIZE
    mov	r0, r8
    mul	r0, r3
    add	r2, r0, r1
    ldrh	r4, [r2, #28]
    lsl	r0, r4, #19
    lsr	r0, r0, #25
    cmp	r6, r0
    blt	.L_F_0805E700_skip
    bl	.L_F_08061382
.L_F_0805E700_skip:
    add	r7, r1, #0
    add	r5, r3, #0
    mov	r9, r2
.L_F_0805E700_loop:
    mov	r0, r8
    mul	r0, r5
    add	r0, r6, r0
    ldr	r2, =0x000028A4
    add	r1, r7, r2
    add	r0, r0, r1
    ldrb	r4, [r0, #0]
    movs	r0, #127
    and	r0, r4
    lsl	r1, r0, #2
    add	r1, r1, r0
    lsl	r1, r1, #4
    movs	r0, #128
    and	r0, r4
    lsl	r0, r0, #16
    lsr	r0, r0, #23
    mul	r0, r5
    add	r1, r1, r0
    add	r1, r1, r7
    add	r0, r1, #0
    add	r0, #49
    ldrb	r0, [r0, #0]
    lsl	r0, r0, #28
    lsr	r0, r0, #28
    cmp	r0, #2
    bhi	.L_F_0805E700_skip_2
    add	r0, r1, #0
    add	r0, #48
    ldrb	r0, [r0, #0]
    lsl	r0, r0, #27
    lsr	r0, r0, #27
    cmp	r0, #18
    bne	.L_F_0805E700_skip_2
    ldrh	r1, [r1, #36]
    lsl	r0, r1, #17
    lsr	r0, r0, #17
    bl	F_080DD328
    cmp	r0, #0
    bne	.L_F_0805E700_skip_2
    add	r0, r4, #0
    bl	RemoveCardFromEffectRegister
.L_F_0805E700_skip_2:
    add	r6, #1
    mov	r3, r9
    ldrh	r3, [r3, #28]
    lsl	r0, r3, #19
    lsr	r0, r0, #25
    cmp	r6, r0
    blt	.L_F_0805E700_loop
    bl	.L_F_08061382
    .ltorg

.L_F_0805E794:
    movs	r6, #0
    ldr	r1, =PlayerDuelData
    ldr	r3, =PLAYER_DUEL_DATA_SIZE
    mov	r0, r8
    mul	r0, r3
    add	r2, r0, r1
    ldrh	r4, [r2, #30]
    lsl	r0, r4, #21
    lsr	r0, r0, #25
    cmp	r6, r0
    blt	.L_F_0805E794_skip
    bl	.L_F_08061382
.L_F_0805E794_skip:
    add	r5, r1, #0
    add	r4, r3, #0
    add	r7, r2, #0
.L_F_0805E794_loop:
    mov	r0, r8
    mul	r0, r4
    add	r0, r6, r0
    ldr	r2, =0x000029A4
    add	r1, r5, r2
    add	r0, r0, r1
    ldrb	r3, [r0, #0]
    movs	r0, #127
    and	r0, r3
    lsl	r1, r0, #2
    add	r1, r1, r0
    lsl	r1, r1, #4
    movs	r0, #128
    and	r0, r3
    lsl	r0, r0, #16
    lsr	r0, r0, #23
    mul	r0, r4
    add	r1, r1, r0
    add	r1, r1, r5
    ldrh	r1, [r1, #36]
    lsl	r2, r1, #17
    ldr	r1, =card_stats
    lsr	r0, r2, #15
    add	r0, r0, r1
    ldr	r0, [r0, #0]
    movs	r1, #240
    lsl	r1, r1, #21
    and	r0, r1
    lsr	r0, r0, #25
    cmp	r0, #6
    bhi	.L_F_0805E794_skip_2
    ldr	r0, =card_number_to_id
    lsr	r1, r2, #16
    add	r1, r1, r0
    ldrh	r1, [r1, #0]
    ldr	r0, =CARD_YZ_TANK_DRAGON
    cmp	r1, r0
    bgt	.L_F_0805E794_skip_3
    sub	r0, #1
    cmp	r1, r0
    bge	.L_F_0805E794_skip_2
    sub	r0, #72
    cmp	r1, r0
    beq	.L_F_0805E794_skip_2
    cmp	r1, r0
    bgt	.L_F_0805E794_skip_4
    sub	r0, #51
    cmp	r1, r0
    bgt	.L_F_0805E794_skip_5
    sub	r0, #1
    cmp	r1, r0
    blt	.L_F_0805E794_skip_5
    b	.L_F_0805E794_skip_2
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_F_0805E794_skip_4:
    ldr	r0, =0x000015B4
    b	.L_F_0805E794_skip_6
    .ltorg
.L_F_0805E794_skip_3:
    ldr	r0, =CARD_ELEMENTAL_HERO_THUNDER_GIANT
    cmp	r1, r0
    bgt	.L_F_0805E794_skip_7
    sub	r0, #1
    cmp	r1, r0
    bge	.L_F_0805E794_skip_2
    ldr	r0, =0x000015FC
    b	.L_F_0805E794_skip_6
    .ltorg
.L_F_0805E794_skip_7:
    ldr	r0, =0x00001943
.L_F_0805E794_skip_6:
    cmp	r1, r0
    beq	.L_F_0805E794_skip_2
.L_F_0805E794_skip_5:
    add	r0, r3, #0
    bl	F_0800B6E8
.L_F_0805E794_skip_2:
    add	r6, #1
    ldrh	r3, [r7, #30]
    lsl	r0, r3, #21
    lsr	r0, r0, #25
    cmp	r6, r0
    blt	.L_F_0805E794_loop
    bl	.L_F_08061382
    .ltorg

.L_F_0805E878:
    movs	r6, #0
    ldr	r1, =PlayerDuelData
    ldr	r2, =PLAYER_DUEL_DATA_SIZE
    mov	r3, r8
    mul	r3, r2
    add	r4, r3, r1
    ldrh	r5, [r4, #28]
    lsl	r0, r5, #19
    lsr	r0, r0, #25
    cmp	r6, r0
    bge	.L_F_0805E878_skip
    add	r5, r1, #0
    mov	sl, r2
    add	r7, r3, #0
    ldr	r0, =0x00001377
    mov	r9, r0
.L_F_0805E878_loop:
    add	r0, r6, r7
    ldr	r2, =0x000028A4
    add	r1, r5, r2
    add	r0, r0, r1
    ldrb	r2, [r0, #0]
    movs	r0, #127
    and	r0, r2
    lsl	r1, r0, #2
    add	r1, r1, r0
    lsl	r1, r1, #4
    movs	r0, #128
    and	r0, r2
    lsl	r0, r0, #16
    lsr	r0, r0, #23
    mov	r3, sl
    mul	r3, r0
    add	r0, r3, #0
    add	r1, r1, r0
    add	r1, r1, r5
    ldrh	r1, [r1, #36]
    lsl	r0, r1, #17
    ldr	r1, =card_number_to_id
    lsr	r0, r0, #16
    add	r0, r0, r1
    ldrh	r0, [r0, #0]
    cmp	r0, r9
    bne	.L_F_0805E878_skip_2
    add	r0, r2, #0
    bl	RemoveCardFromEffectRegister
.L_F_0805E878_skip_2:
    add	r6, #1
    ldrh	r1, [r4, #28]
    lsl	r0, r1, #19
    lsr	r0, r0, #25
    cmp	r6, r0
    blt	.L_F_0805E878_loop
.L_F_0805E878_skip:
    movs	r6, #0
    ldr	r3, =PLAYER_DUEL_DATA_SIZE
    mov	r1, r8
    mul	r1, r3
    ldr	r4, =PlayerDuelData
    add	r2, r1, r4
    ldr	r0, [r2, #28]
    lsl	r0, r0, #12
    lsr	r0, r0, #25
    cmp	r6, r0
    blt	.L_F_0805E878_skip_3
    bl	.L_F_08061382
.L_F_0805E878_skip_3:
    mov	sl, r3
    add	r7, r1, #0
    add	r5, r2, #0
    ldr	r0, =0x00001377
    mov	r9, r0
.L_F_0805E878_loop_2:
    add	r0, r6, r7
    ldr	r2, =UnkRam_02024B74 - PlayerDuelData
    add	r1, r4, r2
    add	r0, r0, r1
    ldrb	r2, [r0, #0]
    movs	r0, #127
    and	r0, r2
    lsl	r1, r0, #2
    add	r1, r1, r0
    lsl	r1, r1, #4
    movs	r0, #128
    and	r0, r2
    lsl	r0, r0, #16
    lsr	r0, r0, #23
    mov	r3, sl
    mul	r3, r0
    add	r0, r3, #0
    add	r1, r1, r0
    add	r1, r1, r4
    ldrh	r1, [r1, #36]
    lsl	r0, r1, #17
    ldr	r1, =card_number_to_id
    lsr	r0, r0, #16
    add	r0, r0, r1
    ldrh	r0, [r0, #0]
    cmp	r0, r9
    bne	.L_F_0805E878_skip_4
    add	r0, r2, #0
    bl	RemoveCardFromEffectRegister
.L_F_0805E878_skip_4:
    add	r6, #1
    ldr	r0, [r5, #28]
    lsl	r0, r0, #12
    lsr	r0, r0, #25
    cmp	r6, r0
    blt	.L_F_0805E878_loop_2
    bl	.L_F_08061382
    .ltorg

.L_F_0805E968:
    movs	r6, #0
    ldr	r1, =PlayerDuelData
    ldr	r3, =PLAYER_DUEL_DATA_SIZE
    mov	r0, r8
    mul	r0, r3
    add	r2, r0, r1
    ldr	r0, [r2, #28]
    lsl	r0, r0, #12
    lsr	r0, r0, #25
    cmp	r6, r0
    blt	.L_F_0805E968_skip
    bl	.L_F_08061382
.L_F_0805E968_skip:
    add	r5, r1, #0
    add	r4, r3, #0
    ldr	r7, =card_number_to_id
    mov	r9, r7
    add	r7, r2, #0
.L_F_0805E968_loop:
    mov	r0, r8
    mul	r0, r4
    add	r0, r6, r0
    ldr	r2, =0x00002924
    add	r1, r5, r2
    add	r0, r0, r1
    ldrb	r2, [r0, #0]
    movs	r0, #127
    and	r0, r2
    lsl	r1, r0, #2
    add	r1, r1, r0
    lsl	r1, r1, #4
    movs	r0, #128
    and	r0, r2
    lsl	r0, r0, #16
    lsr	r0, r0, #23
    mul	r0, r4
    add	r1, r1, r0
    add	r1, r1, r5
    ldrh	r1, [r1, #36]
    lsl	r0, r1, #17
    lsr	r0, r0, #16
    add	r0, r9
    ldrh	r1, [r0, #0]
    ldr	r0, =CARD_BUSTER_BLADER
    cmp	r1, r0
    beq	.L_F_0805E968_skip_2
    cmp	r1, r0
    bgt	.L_F_0805E968_skip_3
    ldr	r0, =CARD_DARK_MAGICIAN
    cmp	r1, r0
    beq	.L_F_0805E968_skip_2
    b	.L_F_0805E968_skip_4
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_F_0805E968_skip_3:
    ldr	r0, =CARD_ORD_5165
    cmp	r1, r0
    bne	.L_F_0805E968_skip_4
.L_F_0805E968_skip_2:
    add	r0, r2, #0
    bl	RemoveCardFromEffectRegister
.L_F_0805E968_skip_4:
    add	r6, #1
    ldr	r0, [r7, #28]
    lsl	r0, r0, #12
    lsr	r0, r0, #25
    cmp	r6, r0
    blt	.L_F_0805E968_loop
    bl	.L_F_08061382
    .ltorg

.L_F_0805EA08:
    movs	r6, #0
    ldr	r1, =PlayerDuelData
    ldr	r2, =PLAYER_DUEL_DATA_SIZE
    mov	r3, r8
    mul	r3, r2
    add	r4, r3, r1
    ldrh	r5, [r4, #28]
    lsl	r0, r5, #19
    lsr	r0, r0, #25
    cmp	r6, r0
    bge	.L_F_0805EA08_skip
    add	r5, r1, #0
    mov	sl, r2
    add	r7, r3, #0
    ldr	r0, =0x00001643
    mov	r9, r0
.L_F_0805EA08_loop:
    add	r0, r6, r7
    ldr	r2, =0x000028A4
    add	r1, r5, r2
    add	r0, r0, r1
    ldrb	r2, [r0, #0]
    movs	r0, #127
    and	r0, r2
    lsl	r1, r0, #2
    add	r1, r1, r0
    lsl	r1, r1, #4
    movs	r0, #128
    and	r0, r2
    lsl	r0, r0, #16
    lsr	r0, r0, #23
    mov	r3, sl
    mul	r3, r0
    add	r0, r3, #0
    add	r1, r1, r0
    add	r1, r1, r5
    ldrh	r1, [r1, #36]
    lsl	r0, r1, #17
    ldr	r1, =card_number_to_id
    lsr	r0, r0, #16
    add	r0, r0, r1
    ldrh	r0, [r0, #0]
    cmp	r0, r9
    bne	.L_F_0805EA08_skip_2
    add	r0, r2, #0
    bl	RemoveCardFromEffectRegister
.L_F_0805EA08_skip_2:
    add	r6, #1
    ldrh	r1, [r4, #28]
    lsl	r0, r1, #19
    lsr	r0, r0, #25
    cmp	r6, r0
    blt	.L_F_0805EA08_loop
.L_F_0805EA08_skip:
    movs	r6, #0
    ldr	r4, =PLAYER_DUEL_DATA_SIZE
    mov	r3, r8
    mul	r3, r4
    ldr	r5, =PlayerDuelData
    add	r2, r3, r5
    ldrb	r7, [r2, #27]
    lsr	r1, r7, #7
    movs	r0, #63
    ldrb	r5, [r2, #28]
    and	r0, r5
    lsl	r0, r0, #1
    orr	r0, r1
    cmp	r6, r0
    blt	.L_F_0805EA08_skip_3
    bl	.L_F_08061382
.L_F_0805EA08_skip_3:
    ldr	r5, =PlayerDuelData
    mov	sl, r4
    add	r7, r3, #0
    add	r4, r2, #0
    ldr	r0, =0x00001643
    mov	r9, r0
.L_F_0805EA08_loop_2:
    add	r0, r6, r7
    ldr	r2, =UnkRam_02024A74 - PlayerDuelData
    add	r1, r5, r2
    add	r0, r0, r1
    ldrb	r2, [r0, #0]
    movs	r0, #127
    and	r0, r2
    lsl	r1, r0, #2
    add	r1, r1, r0
    lsl	r1, r1, #4
    movs	r0, #128
    and	r0, r2
    lsl	r0, r0, #16
    lsr	r0, r0, #23
    mov	r3, sl
    mul	r3, r0
    add	r0, r3, #0
    add	r1, r1, r0
    add	r1, r1, r5
    ldrh	r1, [r1, #36]
    lsl	r0, r1, #17
    ldr	r1, =card_number_to_id
    lsr	r0, r0, #16
    add	r0, r0, r1
    ldrh	r0, [r0, #0]
    cmp	r0, r9
    bne	.L_F_0805EA08_skip_4
    add	r0, r2, #0
    bl	RemoveCardFromEffectRegister
.L_F_0805EA08_skip_4:
    add	r6, #1
    ldrb	r0, [r4, #27]
    lsr	r1, r0, #7
    movs	r0, #63
    ldrb	r2, [r4, #28]
    and	r0, r2
    lsl	r0, r0, #1
    orr	r0, r1
    cmp	r6, r0
    blt	.L_F_0805EA08_loop_2
    bl	.L_F_08061382
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg

.L_F_0805EB0C:
    movs	r6, #0
    ldr	r2, =PlayerDuelData
    ldr	r7, =PLAYER_DUEL_DATA_SIZE
    mov	r4, r8
    mul	r4, r7
    add	r3, r4, r2
    ldrb	r5, [r3, #27]
    lsr	r1, r5, #7
    movs	r0, #63
    ldrb	r5, [r3, #28]
    and	r0, r5
    lsl	r0, r0, #1
    orr	r0, r1
    cmp	r6, r0
    bge	.L_F_0805EB0C_skip
    add	r5, r2, #0
    mov	sl, r7
    add	r7, r4, #0
    add	r4, r3, #0
    ldr	r0, =0x0000167C
    mov	r9, r0
.L_F_0805EB0C_loop:
    add	r0, r6, r7
    ldr	r2, =0x00002824
    add	r1, r5, r2
    add	r0, r0, r1
    ldrb	r2, [r0, #0]
    movs	r0, #127
    and	r0, r2
    lsl	r1, r0, #2
    add	r1, r1, r0
    lsl	r1, r1, #4
    movs	r0, #128
    and	r0, r2
    lsl	r0, r0, #16
    lsr	r0, r0, #23
    mov	r3, sl
    mul	r3, r0
    add	r0, r3, #0
    add	r1, r1, r0
    add	r1, r1, r5
    ldrh	r1, [r1, #36]
    lsl	r0, r1, #17
    ldr	r1, =card_number_to_id
    lsr	r0, r0, #16
    add	r0, r0, r1
    ldrh	r0, [r0, #0]
    cmp	r0, r9
    bne	.L_F_0805EB0C_skip_2
    add	r0, r2, #0
    bl	RemoveCardFromEffectRegister
.L_F_0805EB0C_skip_2:
    add	r6, #1
    ldrb	r0, [r4, #27]
    lsr	r1, r0, #7
    movs	r0, #63
    ldrb	r2, [r4, #28]
    and	r0, r2
    lsl	r0, r0, #1
    orr	r0, r1
    cmp	r6, r0
    blt	.L_F_0805EB0C_loop
.L_F_0805EB0C_skip:
    movs	r6, #0
    ldr	r3, =PLAYER_DUEL_DATA_SIZE
    mov	r1, r8
    mul	r1, r3
    ldr	r4, =PlayerDuelData
    add	r2, r1, r4
    ldr	r0, [r2, #28]
    lsl	r0, r0, #12
    lsr	r0, r0, #25
    cmp	r6, r0
    bge	.L_F_0805EB0C_skip_3
    mov	sl, r3
    add	r7, r1, #0
    add	r5, r2, #0
    ldr	r0, =0x0000167C
    mov	r9, r0
.L_F_0805EB0C_loop_2:
    add	r0, r6, r7
    ldr	r2, =UnkRam_02024B74 - PlayerDuelData
    add	r1, r4, r2
    add	r0, r0, r1
    ldrb	r2, [r0, #0]
    movs	r0, #127
    and	r0, r2
    lsl	r1, r0, #2
    add	r1, r1, r0
    lsl	r1, r1, #4
    movs	r0, #128
    and	r0, r2
    lsl	r0, r0, #16
    lsr	r0, r0, #23
    mov	r3, sl
    mul	r3, r0
    add	r0, r3, #0
    add	r1, r1, r0
    add	r1, r1, r4
    ldrh	r1, [r1, #36]
    lsl	r0, r1, #17
    ldr	r1, =card_number_to_id
    lsr	r0, r0, #16
    add	r0, r0, r1
    ldrh	r0, [r0, #0]
    cmp	r0, r9
    bne	.L_F_0805EB0C_skip_4
    add	r0, r2, #0
    bl	RemoveCardFromEffectRegister
.L_F_0805EB0C_skip_4:
    add	r6, #1
    ldr	r0, [r5, #28]
    lsl	r0, r0, #12
    lsr	r0, r0, #25
    cmp	r6, r0
    blt	.L_F_0805EB0C_loop_2
.L_F_0805EB0C_skip_3:
    movs	r6, #0
    ldr	r3, =PLAYER_DUEL_DATA_SIZE
    mov	r1, r8
    mul	r1, r3
    ldr	r4, =PlayerDuelData
    add	r2, r1, r4
    ldrh	r5, [r2, #28]
    lsl	r0, r5, #19
    lsr	r0, r0, #25
    cmp	r6, r0
    blt	.L_F_0805EB0C_skip_5
    bl	.L_F_08061382
.L_F_0805EB0C_skip_5:
    mov	sl, r3
    add	r7, r1, #0
    add	r5, r2, #0
    ldr	r0, =0x0000167C
    mov	r9, r0
.L_F_0805EB0C_loop_3:
    add	r0, r6, r7
    ldr	r2, =UnkRam_02024AF4 - PlayerDuelData
    add	r1, r4, r2
    add	r0, r0, r1
    ldrb	r2, [r0, #0]
    movs	r0, #127
    and	r0, r2
    lsl	r1, r0, #2
    add	r1, r1, r0
    lsl	r1, r1, #4
    movs	r0, #128
    and	r0, r2
    lsl	r0, r0, #16
    lsr	r0, r0, #23
    mov	r3, sl
    mul	r3, r0
    add	r0, r3, #0
    add	r1, r1, r0
    add	r1, r1, r4
    ldrh	r1, [r1, #36]
    lsl	r0, r1, #17
    ldr	r1, =card_number_to_id
    lsr	r0, r0, #16
    add	r0, r0, r1
    ldrh	r0, [r0, #0]
    cmp	r0, r9
    bne	.L_F_0805EB0C_skip_6
    add	r0, r2, #0
    bl	RemoveCardFromEffectRegister
.L_F_0805EB0C_skip_6:
    add	r6, #1
    ldrh	r1, [r5, #28]
    lsl	r0, r1, #19
    lsr	r0, r0, #25
    cmp	r6, r0
    blt	.L_F_0805EB0C_loop_3
    bl	.L_F_08061382
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg

.L_F_0805EC7C:
    movs	r6, #0
    ldr	r1, =PlayerDuelData
    ldr	r2, =PLAYER_DUEL_DATA_SIZE
    mov	r0, r8
    mul	r0, r2
    add	r3, r0, r1
    ldrh	r4, [r3, #28]
    lsl	r0, r4, #19
    lsr	r0, r0, #25
    cmp	r6, r0
    bge	.L_F_0805EC7C_skip
    add	r5, r1, #0
    add	r4, r2, #0
    ldr	r7, =card_number_to_id
    mov	r9, r7
    add	r7, r3, #0
.L_F_0805EC7C_loop:
    mov	r0, r8
    mul	r0, r4
    add	r0, r6, r0
    ldr	r2, =0x000028A4
    add	r1, r5, r2
    add	r0, r0, r1
    ldrb	r0, [r0, #0]
    add	r2, r0, #0
    movs	r0, #127
    and	r0, r2
    lsl	r1, r0, #2
    add	r1, r1, r0
    lsl	r1, r1, #4
    movs	r0, #128
    and	r0, r2
    lsl	r0, r0, #16
    lsr	r0, r0, #23
    mul	r0, r4
    add	r1, r1, r0
    add	r1, r1, r5
    ldrh	r1, [r1, #36]
    lsl	r0, r1, #17
    lsr	r0, r0, #16
    add	r0, r9
    ldrh	r1, [r0, #0]
    ldr	r0, =CARD_DARK_MAGICIAN
    cmp	r1, r0
    beq	.L_F_0805EC7C_skip_2
    ldr	r0, =CARD_ORD_5165
    cmp	r1, r0
    bne	.L_F_0805EC7C_skip_3
.L_F_0805EC7C_skip_2:
    add	r0, r2, #0
    bl	RemoveCardFromEffectRegister
.L_F_0805EC7C_skip_3:
    add	r6, #1
    ldrh	r3, [r7, #28]
    lsl	r0, r3, #19
    lsr	r0, r0, #25
    cmp	r6, r0
    blt	.L_F_0805EC7C_loop
.L_F_0805EC7C_skip:
    movs	r6, #0
    ldr	r3, =PLAYER_DUEL_DATA_SIZE
    mov	r0, r8
    mul	r0, r3
    ldr	r4, =PlayerDuelData
    add	r2, r0, r4
    ldrb	r5, [r2, #27]
    lsr	r1, r5, #7
    movs	r0, #63
    ldrb	r7, [r2, #28]
    and	r0, r7
    lsl	r0, r0, #1
    orr	r0, r1
    cmp	r6, r0
    blt	.L_F_0805EC7C_skip_4
    bl	.L_F_08061382
.L_F_0805EC7C_skip_4:
    add	r7, r4, #0
    add	r5, r3, #0
    ldr	r0, =card_number_to_id
    mov	r9, r0
    add	r4, r2, #0
.L_F_0805EC7C_loop_2:
    mov	r0, r8
    mul	r0, r5
    add	r0, r6, r0
    ldr	r2, =0x00002824
    add	r1, r7, r2
    add	r0, r0, r1
    ldrb	r0, [r0, #0]
    add	r2, r0, #0
    movs	r0, #127
    and	r0, r2
    lsl	r1, r0, #2
    add	r1, r1, r0
    lsl	r1, r1, #4
    movs	r0, #128
    and	r0, r2
    lsl	r0, r0, #16
    lsr	r0, r0, #23
    mul	r0, r5
    add	r1, r1, r0
    add	r1, r1, r7
    ldrh	r1, [r1, #36]
    lsl	r0, r1, #17
    lsr	r0, r0, #16
    add	r0, r9
    ldrh	r1, [r0, #0]
    ldr	r0, =CARD_DARK_MAGICIAN
    cmp	r1, r0
    beq	.L_F_0805EC7C_skip_5
    ldr	r0, =CARD_ORD_5165
    cmp	r1, r0
    bne	.L_F_0805EC7C_skip_6
.L_F_0805EC7C_skip_5:
    add	r0, r2, #0
    bl	RemoveCardFromEffectRegister
.L_F_0805EC7C_skip_6:
    add	r6, #1
    ldrb	r3, [r4, #27]
    lsr	r1, r3, #7
    movs	r0, #63
    ldrb	r2, [r4, #28]
    and	r0, r2
    lsl	r0, r0, #1
    orr	r0, r1
    cmp	r6, r0
    blt	.L_F_0805EC7C_loop_2
    bl	.L_F_08061382
    .ltorg

.L_F_0805ED90:
    movs	r6, #0
    ldr	r1, =PlayerDuelData
    ldr	r3, =PLAYER_DUEL_DATA_SIZE
    mov	r0, r8
    mul	r0, r3
    add	r2, r0, r1
    ldrh	r4, [r2, #28]
    lsl	r0, r4, #19
    lsr	r0, r0, #25
    cmp	r6, r0
    blt	.L_F_0805ED90_skip
    bl	.L_F_08061382
.L_F_0805ED90_skip:
    add	r5, r1, #0
    add	r4, r3, #0
    add	r7, r2, #0
.L_F_0805ED90_loop:
    mov	r0, r8
    mul	r0, r4
    add	r0, r6, r0
    ldr	r2, =0x000028A4
    add	r1, r5, r2
    add	r0, r0, r1
    ldrb	r2, [r0, #0]
    movs	r1, #127
    and	r1, r2
    lsl	r0, r1, #2
    add	r0, r0, r1
    lsl	r0, r0, #4
    lsr	r1, r2, #7
    mul	r1, r4
    add	r0, r0, r1
    add	r0, r0, r5
    ldrh	r0, [r0, #36]
    lsl	r0, r0, #17
    ldr	r1, =card_stats
    lsr	r0, r0, #15
    add	r0, r0, r1
    ldr	r1, [r0, #0]
    movs	r0, #248
    lsl	r0, r0, #17
    and	r0, r1
    lsr	r0, r0, #20
    cmp	r0, #22
    bne	.L_F_0805ED90_skip_2
    movs	r0, #224
    lsl	r0, r0, #12
    and	r1, r0
    lsr	r0, r1, #17
    cmp	r0, #3
    bne	.L_F_0805ED90_skip_2
    add	r0, r2, #0
    bl	RemoveCardFromEffectRegister
.L_F_0805ED90_skip_2:
    add	r6, #1
    ldrh	r3, [r7, #28]
    lsl	r0, r3, #19
    lsr	r0, r0, #25
    cmp	r6, r0
    blt	.L_F_0805ED90_loop
    bl	.L_F_08061382
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg

.L_F_0805EE1C:
    movs	r4, #0
    str	r4, [sp, #132]
    movs	r6, #0
    ldr	r1, =PlayerDuelData
    ldr	r3, =PLAYER_DUEL_DATA_SIZE
    mov	r0, r8
    mul	r0, r3
    add	r2, r0, r1
    ldr	r0, [r2, #28]
    lsl	r0, r0, #12
    lsr	r0, r0, #25
    cmp	r6, r0
    blt	.L_F_0805EE1C_skip
    bl	.L_F_08061382
.L_F_0805EE1C_skip:
    add	r7, r1, #0
    add	r5, r3, #0
    ldr	r0, =card_stats
    mov	sl, r0
    mov	r9, r2
.L_F_0805EE1C_loop:
    mov	r0, r8
    mul	r0, r5
    add	r0, r6, r0
    ldr	r2, =0x00002924
    add	r1, r7, r2
    add	r0, r0, r1
    ldrb	r4, [r0, #0]
    movs	r0, #127
    and	r0, r4
    lsl	r1, r0, #2
    add	r1, r1, r0
    lsl	r1, r1, #4
    movs	r0, #128
    and	r0, r4
    lsl	r0, r0, #16
    lsr	r0, r0, #23
    mul	r0, r5
    add	r1, r1, r0
    add	r1, r1, r7
    ldrh	r1, [r1, #36]
    lsl	r0, r1, #17
    lsr	r0, r0, #15
    add	r0, sl
    ldr	r0, [r0, #0]
    movs	r1, #248
    lsl	r1, r1, #17
    and	r0, r1
    lsr	r0, r0, #20
    cmp	r0, #20
    bhi	.L_F_0805EE1C_skip_2
    add	r0, r4, #0
    movs	r1, #1
    bl	F_0800DDC0
    lsl	r0, r0, #16
    cmp	r0, #0
    beq	.L_F_0805EE1C_skip_2
    add	r0, r4, #0
    bl	RemoveCardFromEffectRegister
.L_F_0805EE1C_skip_2:
    add	r6, #1
    mov	r3, r9
    ldr	r0, [r3, #28]
    lsl	r0, r0, #12
    lsr	r0, r0, #25
    cmp	r6, r0
    blt	.L_F_0805EE1C_loop
    bl	.L_F_08061382
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg

.L_F_0805EEB8:
    movs	r6, #0
.L_F_0805EEB8_loop_2:
    movs	r5, #0
    ldr	r1, =PlayerDuelData
    ldr	r4, =PLAYER_DUEL_DATA_SIZE
    add	r2, r6, #0
    mul	r2, r4
    add	r3, r2, r1
    ldr	r0, [r3, #28]
    lsl	r0, r0, #12
    lsr	r0, r0, #25
    add	r7, r6, #1
    cmp	r5, r0
    bge	.L_F_0805EEB8_skip
    add	r6, r1, #0
    mov	sl, r4
    mov	r9, r2
    add	r4, r3, #0
.L_F_0805EEB8_loop:
    mov	r1, r9
    add	r0, r5, r1
    ldr	r2, =0x00002924
    add	r1, r6, r2
    add	r0, r0, r1
    ldrb	r2, [r0, #0]
    movs	r0, #127
    and	r0, r2
    lsl	r1, r0, #2
    add	r1, r1, r0
    lsl	r1, r1, #4
    movs	r0, #128
    and	r0, r2
    lsl	r0, r0, #16
    lsr	r0, r0, #23
    mov	r3, sl
    mul	r3, r0
    add	r0, r3, #0
    add	r1, r1, r0
    add	r1, r1, r6
    ldrh	r1, [r1, #36]
    lsl	r0, r1, #17
    ldr	r1, =card_stats
    lsr	r0, r0, #15
    add	r0, r0, r1
    ldr	r0, [r0, #0]
    movs	r1, #248
    lsl	r1, r1, #17
    and	r0, r1
    lsr	r0, r0, #20
    cmp	r0, #20
    bhi	.L_F_0805EEB8_skip_2
    add	r0, r2, #0
    bl	RemoveCardFromEffectRegister
.L_F_0805EEB8_skip_2:
    add	r5, #1
    ldr	r0, [r4, #28]
    lsl	r0, r0, #12
    lsr	r0, r0, #25
    cmp	r5, r0
    blt	.L_F_0805EEB8_loop
.L_F_0805EEB8_skip:
    add	r6, r7, #0
    cmp	r6, #1
    ble	.L_F_0805EEB8_loop_2
    bl	.L_F_08061382
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg

.L_F_0805EF48:
    movs	r6, #0
    ldr	r1, =PlayerDuelData
    ldr	r3, =PLAYER_DUEL_DATA_SIZE
    mov	r0, r8
    mul	r0, r3
    add	r2, r0, r1
    ldr	r0, [r2, #28]
    lsl	r0, r0, #12
    lsr	r0, r0, #25
    cmp	r6, r0
    blt	.L_F_0805EF48_skip
    bl	.L_F_08061382
.L_F_0805EF48_skip:
    add	r5, r1, #0
    add	r4, r3, #0
    add	r7, r2, #0
.L_F_0805EF48_loop:
    mov	r0, r8
    mul	r0, r4
    add	r0, r6, r0
    ldr	r2, =0x00002924
    add	r1, r5, r2
    add	r0, r0, r1
    ldrb	r2, [r0, #0]
    movs	r0, #127
    and	r0, r2
    lsl	r1, r0, #2
    add	r1, r1, r0
    lsl	r1, r1, #4
    movs	r0, #128
    and	r0, r2
    lsl	r0, r0, #16
    lsr	r0, r0, #23
    mul	r0, r4
    add	r1, r1, r0
    add	r1, r1, r5
    add	r1, #48
    ldrb	r1, [r1, #0]
    lsl	r0, r1, #27
    lsr	r0, r0, #27
    cmp	r0, #22
    bgt	.L_F_0805EF48_skip_2
    cmp	r0, #21
    blt	.L_F_0805EF48_skip_2
    add	r0, r2, #0
    bl	RemoveCardFromEffectRegister
.L_F_0805EF48_skip_2:
    add	r6, #1
    ldr	r0, [r7, #28]
    lsl	r0, r0, #12
    lsr	r0, r0, #25
    cmp	r6, r0
    blt	.L_F_0805EF48_loop
    bl	.L_F_08061382
    .ltorg

.L_F_0805EFC0:
    movs	r3, #0
    str	r3, [sp, #132]
    movs	r6, #0
    ldr	r5, =PlayerDuelData
    ldr	r0, =PLAYER_DUEL_DATA_SIZE
    mov	r4, r8
    mul	r4, r0
    add	r2, r4, r5
    ldrb	r7, [r2, #31]
    lsr	r1, r7, #3
    add	r3, r2, #0
    add	r3, #32
    movs	r0, #3
    ldrb	r7, [r3, #0]
    and	r0, r7
    lsl	r0, r0, #5
    orr	r0, r1
    cmp	r6, r0
    blt	.L_F_0805EFC0_skip
    bl	.L_F_08061382
.L_F_0805EFC0_skip:
    mov	sl, r5
    add	r7, r4, #0
    add	r5, r2, #0
    add	r4, r3, #0
    ldr	r0, =UnkRam_02020622
    mov	r9, r0
.L_F_0805EFC0_loop:
    add	r0, r6, r7
    ldr	r1, =UnkRam_02024C74 - PlayerDuelData
    add	r1, sl
    add	r0, r0, r1
    ldrb	r0, [r0, #0]
    mov	r1, r9
    ldrb	r1, [r1, #0]
    cmp	r0, r1
    beq	.L_F_0805EFC0_skip_2
    bl	RemoveCardFromEffectRegister
.L_F_0805EFC0_skip_2:
    add	r6, #1
    ldrb	r2, [r5, #31]
    lsr	r1, r2, #3
    movs	r0, #3
    ldrb	r3, [r4, #0]
    and	r0, r3
    lsl	r0, r0, #5
    orr	r0, r1
    cmp	r6, r0
    blt	.L_F_0805EFC0_loop
    bl	.L_F_08061382
    .ltorg

.L_F_0805F034:
    movs	r4, #0
    str	r4, [sp, #132]
    movs	r6, #0
    ldr	r4, =PlayerDuelData
    ldr	r5, =PLAYER_DUEL_DATA_SIZE
    mov	r0, r8
    mul	r0, r5
    add	r2, r0, r4
    ldrb	r7, [r2, #31]
    lsr	r1, r7, #3
    add	r3, r2, #0
    add	r3, #32
    movs	r0, #3
    ldrb	r7, [r3, #0]
    and	r0, r7
    lsl	r0, r0, #5
    orr	r0, r1
    cmp	r6, r0
    blt	.L_F_0805F034_skip
    bl	.L_F_08061382
.L_F_0805F034_skip:
    add	r7, r4, #0
    mov	sl, r2
    mov	r9, r3
.L_F_0805F034_loop:
    mov	r0, r8
    mul	r0, r5
    add	r0, r6, r0
    ldr	r2, =0x00002A24
    add	r1, r7, r2
    add	r0, r0, r1
    ldrb	r4, [r0, #0]
    movs	r0, #127
    and	r0, r4
    lsl	r1, r0, #2
    add	r1, r1, r0
    lsl	r1, r1, #4
    movs	r0, #128
    and	r0, r4
    lsl	r0, r0, #16
    lsr	r0, r0, #23
    mul	r0, r5
    add	r1, r1, r0
    add	r1, r1, r7
    ldrh	r1, [r1, #36]
    lsl	r0, r1, #17
    ldr	r1, =card_stats
    lsr	r0, r0, #15
    add	r0, r0, r1
    ldr	r0, [r0, #0]
    movs	r1, #248
    lsl	r1, r1, #17
    and	r0, r1
    lsr	r0, r0, #20
    cmp	r0, #20
    bhi	.L_F_0805F034_skip_2
    mov	r0, r8
    add	r1, r4, #0
    bl	F_0805AC58
    lsl	r0, r0, #16
    cmp	r0, #0
    beq	.L_F_0805F034_skip_2
    add	r0, r4, #0
    bl	RemoveCardFromEffectRegister
.L_F_0805F034_skip_2:
    add	r6, #1
    mov	r3, sl
    ldrb	r3, [r3, #31]
    lsr	r1, r3, #3
    movs	r0, #3
    mov	r4, r9
    ldrb	r4, [r4, #0]
    and	r0, r4
    lsl	r0, r0, #5
    orr	r0, r1
    cmp	r6, r0
    blt	.L_F_0805F034_loop
    bl	.L_F_08061382
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg

.L_F_0805F0E4:
    movs	r6, #0
    ldr	r3, =PlayerDuelData
    ldr	r4, =PLAYER_DUEL_DATA_SIZE
    mov	r0, r8
    mul	r0, r4
    add	r2, r0, r3
    ldrb	r5, [r2, #27]
    lsr	r1, r5, #7
    movs	r0, #63
    ldrb	r7, [r2, #28]
    and	r0, r7
    lsl	r0, r0, #1
    orr	r0, r1
    cmp	r6, r0
    blt	.L_F_0805F0E4_skip
    bl	.L_F_08061382
.L_F_0805F0E4_skip:
    mov	sl, r3
    mov	r9, r4
    add	r7, r2, #0
.L_F_0805F0E4_loop:
    mov	r1, r9
    mov	r0, r8
    mul	r0, r1
    add	r0, r6, r0
    ldr	r1, =UnkRam_02024A74 - PlayerDuelData
    add	r1, sl
    add	r0, r0, r1
    ldrb	r5, [r0, #0]
    movs	r0, #127
    and	r0, r5
    lsl	r1, r0, #2
    add	r1, r1, r0
    lsl	r1, r1, #4
    movs	r0, #128
    and	r0, r5
    lsl	r0, r0, #16
    lsr	r0, r0, #23
    mov	r2, r9
    mul	r2, r0
    add	r0, r2, #0
    add	r1, r1, r0
    add	r1, sl
    ldrh	r3, [r1, #36]
    lsl	r0, r3, #17
    lsr	r4, r0, #17
    add	r1, #48
    ldrb	r1, [r1, #0]
    lsl	r0, r1, #27
    lsr	r0, r0, #27
    cmp	r0, #4
    bne	.L_F_0805F0E4_skip_2
    add	r0, r4, #0
    bl	F_080DD328
    cmp	r0, #0
    bne	.L_F_0805F0E4_skip_2
    ldr	r1, =card_number_to_id
    lsl	r0, r4, #1
    add	r0, r0, r1
    ldrh	r1, [r0, #0]
    ldr	r0, =CARD_DARK_DUST_SPIRIT
    cmp	r1, r0
    beq	.L_F_0805F0E4_skip_2
    cmp	r1, r0
    bgt	.L_F_0805F0E4_skip_3
    sub	r0, #32
    cmp	r1, r0
    bgt	.L_F_0805F0E4_skip_4
    sub	r0, #9
    cmp	r1, r0
    blt	.L_F_0805F0E4_skip_4
    b	.L_F_0805F0E4_skip_2
    .ltorg
.L_F_0805F0E4_skip_3:
    ldr	r0, =CARD_TSUKUYOMI
    cmp	r1, r0
    beq	.L_F_0805F0E4_skip_2
.L_F_0805F0E4_skip_4:
    add	r0, r5, #0
    bl	RemoveCardFromEffectRegister
.L_F_0805F0E4_skip_2:
    add	r6, #1
    ldrb	r4, [r7, #27]
    lsr	r1, r4, #7
    movs	r0, #63
    ldrb	r5, [r7, #28]
    and	r0, r5
    lsl	r0, r0, #1
    orr	r0, r1
    cmp	r6, r0
    blt	.L_F_0805F0E4_loop
    bl	.L_F_08061382
    .ltorg

.L_F_0805F1B0:
    movs	r6, #0
    ldr	r1, =PlayerDuelData
    ldr	r3, =PLAYER_DUEL_DATA_SIZE
    mov	r0, r8
    mul	r0, r3
    add	r2, r0, r1
    ldrh	r7, [r2, #28]
    lsl	r0, r7, #19
    lsr	r0, r0, #25
    cmp	r6, r0
    blt	.L_F_0805F1B0_skip
    bl	.L_F_08061382
.L_F_0805F1B0_skip:
    add	r7, r1, #0
    add	r5, r3, #0
    ldr	r0, =card_stats
    mov	r9, r0
    mov	sl, r2
.L_F_0805F1B0_loop:
    mov	r0, r8
    mul	r0, r5
    add	r0, r6, r0
    ldr	r2, =0x000028A4
    add	r1, r7, r2
    add	r0, r0, r1
    ldrb	r3, [r0, #0]
    movs	r0, #127
    and	r0, r3
    lsl	r1, r0, #2
    add	r1, r1, r0
    lsl	r1, r1, #4
    movs	r0, #128
    and	r0, r3
    lsl	r0, r0, #16
    lsr	r0, r0, #23
    mul	r0, r5
    add	r1, r1, r0
    add	r1, r1, r7
    ldrh	r1, [r1, #36]
    lsl	r0, r1, #17
    lsr	r2, r0, #17
    movs	r4, #0
    ldr	r1, =card_stats
    lsl	r0, r2, #2
    add	r0, r0, r1
    ldr	r1, [r0, #0]
    movs	r0, #248
    lsl	r0, r0, #17
    and	r0, r1
    lsr	r0, r0, #20
    cmp	r0, #22
    bne	.L_F_0805F1B0_skip_2
    movs	r0, #224
    lsl	r0, r0, #12
    and	r1, r0
    lsr	r0, r1, #17
    cmp	r0, #6
    bne	.L_F_0805F1B0_skip_2
    movs	r4, #1
.L_F_0805F1B0_skip_2:
    lsl	r0, r2, #2
    add	r0, r9
    ldr	r1, [r0, #0]
    movs	r0, #248
    lsl	r0, r0, #17
    and	r0, r1
    lsr	r0, r0, #20
    cmp	r0, #20
    bhi	.L_F_0805F1B0_skip_3
    movs	r0, #192
    lsl	r0, r0, #12
    and	r1, r0
    lsr	r0, r1, #18
    cmp	r0, #3
    bne	.L_F_0805F1B0_skip_3
    movs	r4, #1
.L_F_0805F1B0_skip_3:
    cmp	r4, #0
    beq	.L_F_0805F1B0_skip_4
    add	r0, r3, #0
    bl	RemoveCardFromEffectRegister
.L_F_0805F1B0_skip_4:
    add	r6, #1
    mov	r3, sl
    ldrh	r3, [r3, #28]
    lsl	r0, r3, #19
    lsr	r0, r0, #25
    cmp	r6, r0
    blt	.L_F_0805F1B0_loop
    bl	.L_F_08061382
    .ltorg

.L_F_0805F270:
    movs	r6, #0
    ldr	r2, =PlayerDuelData
    ldr	r7, =PLAYER_DUEL_DATA_SIZE
    mov	r4, r8
    mul	r4, r7
    add	r3, r4, r2
    ldrb	r5, [r3, #27]
    lsr	r1, r5, #7
    movs	r0, #63
    ldrb	r5, [r3, #28]
    and	r0, r5
    lsl	r0, r0, #1
    orr	r0, r1
    cmp	r6, r0
    bge	.L_F_0805F270_skip
    add	r5, r2, #0
    mov	sl, r7
    add	r7, r4, #0
    add	r4, r3, #0
    ldr	r0, =0x000016F8
    mov	r9, r0
.L_F_0805F270_loop:
    add	r0, r6, r7
    ldr	r2, =0x00002824
    add	r1, r5, r2
    add	r0, r0, r1
    ldrb	r2, [r0, #0]
    movs	r0, #127
    and	r0, r2
    lsl	r1, r0, #2
    add	r1, r1, r0
    lsl	r1, r1, #4
    movs	r0, #128
    and	r0, r2
    lsl	r0, r0, #16
    lsr	r0, r0, #23
    mov	r3, sl
    mul	r3, r0
    add	r0, r3, #0
    add	r1, r1, r0
    add	r1, r1, r5
    ldrh	r1, [r1, #36]
    lsl	r0, r1, #17
    ldr	r1, =card_number_to_id
    lsr	r0, r0, #16
    add	r0, r0, r1
    ldrh	r0, [r0, #0]
    cmp	r0, r9
    bne	.L_F_0805F270_skip_2
    add	r0, r2, #0
    bl	RemoveCardFromEffectRegister
.L_F_0805F270_skip_2:
    add	r6, #1
    ldrb	r0, [r4, #27]
    lsr	r1, r0, #7
    movs	r0, #63
    ldrb	r2, [r4, #28]
    and	r0, r2
    lsl	r0, r0, #1
    orr	r0, r1
    cmp	r6, r0
    blt	.L_F_0805F270_loop
.L_F_0805F270_skip:
    movs	r6, #0
    ldr	r3, =PLAYER_DUEL_DATA_SIZE
    mov	r1, r8
    mul	r1, r3
    ldr	r4, =PlayerDuelData
    add	r2, r1, r4
    ldr	r0, [r2, #28]
    lsl	r0, r0, #12
    lsr	r0, r0, #25
    cmp	r6, r0
    bge	.L_F_0805F270_skip_3
    mov	sl, r3
    add	r7, r1, #0
    add	r5, r2, #0
    ldr	r0, =0x000016F8
    mov	r9, r0
.L_F_0805F270_loop_2:
    add	r0, r6, r7
    ldr	r2, =UnkRam_02024B74 - PlayerDuelData
    add	r1, r4, r2
    add	r0, r0, r1
    ldrb	r2, [r0, #0]
    movs	r0, #127
    and	r0, r2
    lsl	r1, r0, #2
    add	r1, r1, r0
    lsl	r1, r1, #4
    movs	r0, #128
    and	r0, r2
    lsl	r0, r0, #16
    lsr	r0, r0, #23
    mov	r3, sl
    mul	r3, r0
    add	r0, r3, #0
    add	r1, r1, r0
    add	r1, r1, r4
    ldrh	r1, [r1, #36]
    lsl	r0, r1, #17
    ldr	r1, =card_number_to_id
    lsr	r0, r0, #16
    add	r0, r0, r1
    ldrh	r0, [r0, #0]
    cmp	r0, r9
    bne	.L_F_0805F270_skip_4
    add	r0, r2, #0
    bl	RemoveCardFromEffectRegister
.L_F_0805F270_skip_4:
    add	r6, #1
    ldr	r0, [r5, #28]
    lsl	r0, r0, #12
    lsr	r0, r0, #25
    cmp	r6, r0
    blt	.L_F_0805F270_loop_2
.L_F_0805F270_skip_3:
    movs	r6, #0
    ldr	r3, =PLAYER_DUEL_DATA_SIZE
    mov	r1, r8
    mul	r1, r3
    ldr	r4, =PlayerDuelData
    add	r2, r1, r4
    ldrh	r5, [r2, #28]
    lsl	r0, r5, #19
    lsr	r0, r0, #25
    cmp	r6, r0
    blt	.L_F_0805F270_skip_5
    bl	.L_F_08061382
.L_F_0805F270_skip_5:
    mov	sl, r3
    add	r7, r1, #0
    add	r5, r2, #0
    ldr	r0, =0x000016F8
    mov	r9, r0
.L_F_0805F270_loop_3:
    add	r0, r6, r7
    ldr	r2, =UnkRam_02024AF4 - PlayerDuelData
    add	r1, r4, r2
    add	r0, r0, r1
    ldrb	r2, [r0, #0]
    movs	r0, #127
    and	r0, r2
    lsl	r1, r0, #2
    add	r1, r1, r0
    lsl	r1, r1, #4
    movs	r0, #128
    and	r0, r2
    lsl	r0, r0, #16
    lsr	r0, r0, #23
    mov	r3, sl
    mul	r3, r0
    add	r0, r3, #0
    add	r1, r1, r0
    add	r1, r1, r4
    ldrh	r1, [r1, #36]
    lsl	r0, r1, #17
    ldr	r1, =card_number_to_id
    lsr	r0, r0, #16
    add	r0, r0, r1
    ldrh	r0, [r0, #0]
    cmp	r0, r9
    bne	.L_F_0805F270_skip_6
    add	r0, r2, #0
    bl	RemoveCardFromEffectRegister
.L_F_0805F270_skip_6:
    add	r6, #1
    ldrh	r1, [r5, #28]
    lsl	r0, r1, #19
    lsr	r0, r0, #25
    cmp	r6, r0
    blt	.L_F_0805F270_loop_3
    bl	.L_F_08061382
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg

.L_F_0805F3E0:
    movs	r2, #0
    str	r2, [sp, #132]
    movs	r6, #0
    ldr	r1, =PlayerDuelData
    ldr	r3, =PLAYER_DUEL_DATA_SIZE
    mov	r0, r8
    mul	r0, r3
    add	r2, r0, r1
    ldr	r0, [r2, #28]
    lsl	r0, r0, #12
    lsr	r0, r0, #25
    cmp	r6, r0
    blt	.L_F_0805F3E0_skip
    bl	.L_F_08061382
.L_F_0805F3E0_skip:
    add	r5, r1, #0
    add	r4, r3, #0
    add	r7, r2, #0
.L_F_0805F3E0_loop:
    mov	r0, r8
    mul	r0, r4
    add	r0, r6, r0
    ldr	r3, =0x00002924
    add	r1, r5, r3
    add	r0, r0, r1
    ldrb	r3, [r0, #0]
    movs	r0, #127
    and	r0, r3
    lsl	r1, r0, #2
    add	r1, r1, r0
    lsl	r1, r1, #4
    movs	r0, #128
    and	r0, r3
    lsl	r0, r0, #16
    lsr	r0, r0, #23
    mul	r0, r4
    add	r1, r1, r0
    add	r1, r1, r5
    ldrh	r1, [r1, #36]
    lsl	r0, r1, #17
    ldr	r1, =card_stats
    lsr	r0, r0, #15
    add	r0, r0, r1
    ldr	r2, [r0, #0]
    lsl	r0, r2, #14
    lsr	r0, r0, #23
    lsl	r1, r0, #2
    add	r1, r1, r0
    ldr	r0, =0x000002EE
    cmp	r1, r0
    bgt	.L_F_0805F3E0_skip_2
    lsr	r0, r2, #29
    cmp	r0, #3
    bne	.L_F_0805F3E0_skip_2
    movs	r0, #248
    lsl	r0, r0, #17
    and	r2, r0
    lsr	r0, r2, #20
    cmp	r0, #20
    bhi	.L_F_0805F3E0_skip_2
    add	r0, r3, #0
    bl	RemoveCardFromEffectRegister
.L_F_0805F3E0_skip_2:
    add	r6, #1
    ldr	r0, [r7, #28]
    lsl	r0, r0, #12
    lsr	r0, r0, #25
    cmp	r6, r0
    blt	.L_F_0805F3E0_loop
    bl	.L_F_08061382
    .ltorg

.L_F_0805F480:
    movs	r6, #0
    ldr	r4, =PlayerDuelData
    ldr	r7, =PLAYER_DUEL_DATA_SIZE
    mov	r3, r8
    mul	r3, r7
    add	r2, r3, r4
    ldrb	r5, [r2, #27]
    lsr	r1, r5, #7
    movs	r0, #63
    ldrb	r5, [r2, #28]
    and	r0, r5
    lsl	r0, r0, #1
    orr	r0, r1
    cmp	r6, r0
    blt	.L_F_0805F480_skip
    bl	.L_F_08061382
.L_F_0805F480_skip:
    add	r5, r4, #0
    mov	r9, r7
    add	r7, r3, #0
    add	r4, r2, #0
.L_F_0805F480_loop:
    add	r0, r6, r7
    ldr	r2, =0x00002824
    add	r1, r5, r2
    add	r0, r0, r1
    ldrb	r2, [r0, #0]
    movs	r0, #127
    and	r0, r2
    lsl	r1, r0, #2
    add	r1, r1, r0
    lsl	r1, r1, #4
    movs	r0, #128
    and	r0, r2
    lsl	r0, r0, #16
    lsr	r0, r0, #23
    mov	r3, r9
    mul	r3, r0
    add	r0, r3, #0
    add	r1, r1, r0
    add	r1, r1, r5
    ldrh	r1, [r1, #36]
    lsl	r0, r1, #17
    ldr	r1, =card_stats
    lsr	r0, r0, #15
    add	r0, r0, r1
    ldr	r0, [r0, #0]
    movs	r1, #248
    lsl	r1, r1, #17
    and	r0, r1
    lsr	r0, r0, #20
    cmp	r0, #9
    bne	.L_F_0805F480_skip_2
    add	r0, r2, #0
    bl	RemoveCardFromEffectRegister
.L_F_0805F480_skip_2:
    add	r6, #1
    ldrb	r0, [r4, #27]
    lsr	r1, r0, #7
    movs	r0, #63
    ldrb	r2, [r4, #28]
    and	r0, r2
    lsl	r0, r0, #1
    orr	r0, r1
    cmp	r6, r0
    blt	.L_F_0805F480_loop
    bl	.L_F_08061382
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg

.L_F_0805F518:
    movs	r6, #0
    movs	r0, #1
    mov	r3, r8
    sub	r0, r0, r3
    ldr	r2, =TargetSelect
    movs	r1, #11
    mul	r0, r1
    add	r4, r0, r2
.L_F_0805F518_loop:
    ldrb	r0, [r4, #0]
    cmp	r0, #255
    beq	.L_F_0805F518_skip
    bl	RemoveCardFromEffectRegister
.L_F_0805F518_skip:
    add	r4, #1
    add	r6, #1
    cmp	r6, #10
    ble	.L_F_0805F518_loop
    movs	r6, #0
    ldr	r4, =PlayerDuelData
    movs	r0, #1
    mov	r5, r8
    sub	r0, r0, r5
    ldr	r1, =PLAYER_DUEL_DATA_SIZE
    add	r3, r0, #0
    mul	r3, r1
    add	r2, r3, r4
    ldrb	r7, [r2, #27]
    lsr	r1, r7, #7
    movs	r0, #63
    ldrb	r5, [r2, #28]
    and	r0, r5
    lsl	r0, r0, #1
    orr	r0, r1
    cmp	r6, r0
    blt	.L_F_0805F518_skip_2
    bl	.L_F_08061382
.L_F_0805F518_skip_2:
    add	r7, r4, #0
    add	r5, r3, #0
    add	r4, r2, #0
.L_F_0805F518_loop_2:
    add	r0, r6, r5
    ldr	r2, =0x00002824
    add	r1, r7, r2
    add	r0, r0, r1
    ldrb	r0, [r0, #0]
    bl	RemoveCardFromEffectRegister
    add	r6, #1
    ldrb	r3, [r4, #27]
    lsr	r1, r3, #7
    movs	r0, #63
    ldrb	r2, [r4, #28]
    and	r0, r2
    lsl	r0, r0, #1
    orr	r0, r1
    cmp	r6, r0
    blt	.L_F_0805F518_loop_2
    bl	.L_F_08061382
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg

.L_F_0805F5A0:
    movs	r6, #0
    ldr	r2, =PlayerDuelData
    ldr	r4, =PLAYER_DUEL_DATA_SIZE
    mov	r0, r8
    mul	r0, r4
    add	r3, r0, r2
    ldrb	r5, [r3, #27]
    lsr	r1, r5, #7
    movs	r0, #63
    ldrb	r7, [r3, #28]
    and	r0, r7
    lsl	r0, r0, #1
    orr	r0, r1
    cmp	r6, r0
    bge	.L_F_0805F5A0_skip
    mov	r9, r3
.L_F_0805F5A0_loop:
    ldr	r1, =PLAYER_DUEL_DATA_SIZE
    mov	r0, r8
    mul	r0, r1
    add	r0, r6, r0
    ldr	r2, =PlayerDuelData
    ldr	r3, =UnkRam_02024A74 - PlayerDuelData
    add	r1, r2, r3
    add	r0, r0, r1
    ldrb	r7, [r0, #0]
    movs	r1, #127
    and	r1, r7
    lsl	r0, r1, #2
    add	r0, r0, r1
    lsl	r0, r0, #4
    lsr	r1, r7, #7
    ldr	r4, =PLAYER_DUEL_DATA_SIZE
    mul	r1, r4
    add	r0, r0, r1
    add	r4, r0, r2
    ldrh	r5, [r4, #36]
    lsl	r0, r5, #17
    lsr	r5, r0, #17
    add	r0, r4, #0
    add	r0, #49
    ldrb	r0, [r0, #0]
    lsl	r0, r0, #28
    lsr	r0, r0, #28
    mov	r1, sl
    add	r1, #4
    cmp	r0, r1
    bcs	.L_F_0805F5A0_skip_2
    add	r0, r5, #0
    bl	F_080DCE18
    cmp	r0, #0
    bne	.L_F_0805F5A0_skip_2
    add	r0, r5, #0
    bl	F_080DD328
    cmp	r0, #0
    bne	.L_F_0805F5A0_skip_2
    add	r0, r4, #0
    add	r0, #48
    ldrb	r0, [r0, #0]
    lsl	r0, r0, #27
    lsr	r0, r0, #27
    cmp	r0, #10
    blt	.L_F_0805F5A0_skip_2
    cmp	r0, #11
    ble	.L_F_0805F5A0_skip_3
    cmp	r0, #16
    bne	.L_F_0805F5A0_skip_2
.L_F_0805F5A0_skip_3:
    add	r0, r7, #0
    bl	RemoveCardFromEffectRegister
.L_F_0805F5A0_skip_2:
    add	r6, #1
    mov	r7, r9
    ldrb	r7, [r7, #27]
    lsr	r1, r7, #7
    movs	r0, #63
    mov	r2, r9
    ldrb	r2, [r2, #28]
    and	r0, r2
    lsl	r0, r0, #1
    orr	r0, r1
    cmp	r6, r0
    blt	.L_F_0805F5A0_loop
.L_F_0805F5A0_skip:
    movs	r6, #0
    ldr	r2, =PLAYER_DUEL_DATA_SIZE
    mov	r0, r8
    mul	r0, r2
    ldr	r3, =PlayerDuelData
    add	r1, r0, r3
    ldrh	r4, [r1, #28]
    lsl	r0, r4, #19
    lsr	r0, r0, #25
    cmp	r6, r0
    blt	.L_F_0805F5A0_skip_4
    bl	.L_F_08061382
.L_F_0805F5A0_skip_4:
    mov	r9, r2
    str	r1, [sp, #148]
.L_F_0805F5A0_loop_2:
    mov	r5, r9
    mov	r0, r8
    mul	r0, r5
    add	r0, r6, r0
    ldr	r7, =PlayerDuelData
    ldr	r2, =UnkRam_02024AF4 - PlayerDuelData
    add	r1, r7, r2
    add	r0, r0, r1
    ldrb	r7, [r0, #0]
    movs	r1, #127
    and	r1, r7
    lsl	r0, r1, #2
    add	r0, r0, r1
    lsl	r0, r0, #4
    lsr	r1, r7, #7
    mov	r3, r9
    mul	r3, r1
    add	r1, r3, #0
    add	r0, r0, r1
    ldr	r5, =PlayerDuelData
    add	r4, r0, r5
    ldrh	r1, [r4, #36]
    lsl	r0, r1, #17
    lsr	r5, r0, #17
    add	r0, r4, #0
    add	r0, #49
    ldrb	r0, [r0, #0]
    lsl	r0, r0, #28
    lsr	r0, r0, #28
    mov	r1, sl
    add	r1, #4
    cmp	r0, r1
    bcs	.L_F_0805F5A0_skip_5
    add	r0, r5, #0
    bl	F_080DCE18
    cmp	r0, #0
    bne	.L_F_0805F5A0_skip_5
    add	r0, r5, #0
    bl	F_080DD328
    cmp	r0, #0
    bne	.L_F_0805F5A0_skip_5
    add	r0, r4, #0
    add	r0, #48
    ldrb	r0, [r0, #0]
    lsl	r0, r0, #27
    lsr	r0, r0, #27
    cmp	r0, #10
    blt	.L_F_0805F5A0_skip_5
    cmp	r0, #11
    ble	.L_F_0805F5A0_skip_6
    cmp	r0, #16
    bne	.L_F_0805F5A0_skip_5
.L_F_0805F5A0_skip_6:
    add	r0, r7, #0
    bl	RemoveCardFromEffectRegister
.L_F_0805F5A0_skip_5:
    add	r6, #1
    ldr	r2, [sp, #148]
    ldrh	r2, [r2, #28]
    lsl	r0, r2, #19
    lsr	r0, r0, #25
    cmp	r6, r0
    blt	.L_F_0805F5A0_loop_2
    bl	.L_F_08061382
    .ltorg

.L_F_0805F6F8:
    movs	r6, #0
    ldr	r1, =PlayerDuelData
    ldr	r3, =PLAYER_DUEL_DATA_SIZE
    mov	r0, r8
    mul	r0, r3
    add	r2, r0, r1
    ldr	r0, [r2, #28]
    lsl	r0, r0, #12
    lsr	r0, r0, #25
    cmp	r6, r0
    blt	.L_F_0805F6F8_skip
    bl	.L_F_08061382
.L_F_0805F6F8_skip:
    mov	r9, r1
    add	r7, r3, #0
    ldr	r5, =card_stats
    mov	sl, r2
.L_F_0805F6F8_loop:
    mov	r0, r8
    mul	r0, r7
    add	r0, r6, r0
    ldr	r1, =UnkRam_02024B74 - PlayerDuelData
    add	r1, r9
    add	r0, r0, r1
    ldrb	r4, [r0, #0]
    movs	r0, #127
    and	r0, r4
    lsl	r1, r0, #2
    add	r1, r1, r0
    lsl	r1, r1, #4
    movs	r0, #128
    and	r0, r4
    lsl	r0, r0, #16
    lsr	r0, r0, #23
    mul	r0, r7
    add	r1, r1, r0
    add	r1, r9
    ldrh	r1, [r1, #36]
    lsl	r2, r1, #17
    lsr	r0, r2, #15
    add	r0, r0, r5
    ldr	r0, [r0, #0]
    movs	r1, #248
    lsl	r1, r1, #17
    and	r0, r1
    lsr	r0, r0, #20
    cmp	r0, #20
    bhi	.L_F_0805F6F8_skip_2
    lsr	r0, r2, #15
    add	r0, r0, r5
    ldr	r0, [r0, #0]
    movs	r1, #192
    lsl	r1, r1, #12
    and	r0, r1
    lsr	r0, r0, #18
    cmp	r0, #2
    beq	.L_F_0805F6F8_skip_2
    add	r0, r4, #0
    movs	r1, #1
    bl	F_0800DDC0
    lsl	r0, r0, #16
    cmp	r0, #0
    beq	.L_F_0805F6F8_skip_2
    add	r0, r4, #0
    bl	RemoveCardFromEffectRegister
.L_F_0805F6F8_skip_2:
    add	r6, #1
    mov	r3, sl
    ldr	r0, [r3, #28]
    lsl	r0, r0, #12
    lsr	r0, r0, #25
    cmp	r6, r0
    blt	.L_F_0805F6F8_loop
    bl	.L_F_08061382
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg

.L_F_0805F7A0:
    movs	r6, #0
    ldr	r1, =PlayerDuelData
    ldr	r3, =PLAYER_DUEL_DATA_SIZE
    mov	r0, r8
    mul	r0, r3
    add	r2, r0, r1
    ldr	r0, [r2, #28]
    lsl	r0, r0, #12
    lsr	r0, r0, #25
    cmp	r6, r0
    blt	.L_F_0805F7A0_skip
    bl	.L_F_08061382
.L_F_0805F7A0_skip:
    add	r5, r1, #0
    add	r4, r3, #0
    add	r7, r2, #0
.L_F_0805F7A0_loop:
    mov	r0, r8
    mul	r0, r4
    add	r0, r6, r0
    ldr	r2, =0x00002924
    add	r1, r5, r2
    add	r0, r0, r1
    ldrb	r2, [r0, #0]
    movs	r0, #127
    and	r0, r2
    lsl	r1, r0, #2
    add	r1, r1, r0
    lsl	r1, r1, #4
    movs	r0, #128
    and	r0, r2
    lsl	r0, r0, #16
    lsr	r0, r0, #23
    mul	r0, r4
    add	r1, r1, r0
    add	r1, r1, r5
    ldrh	r1, [r1, #36]
    lsl	r0, r1, #17
    ldr	r1, =card_stats
    lsr	r0, r0, #15
    add	r0, r0, r1
    ldr	r1, [r0, #0]
    movs	r0, #240
    lsl	r0, r0, #21
    and	r0, r1
    lsr	r0, r0, #25
    cmp	r0, #2
    bhi	.L_F_0805F7A0_skip_2
    movs	r0, #248
    lsl	r0, r0, #17
    and	r0, r1
    lsr	r0, r0, #20
    cmp	r0, #2
    bne	.L_F_0805F7A0_skip_2
    movs	r0, #192
    lsl	r0, r0, #12
    and	r1, r0
    cmp	r1, #0
    bne	.L_F_0805F7A0_skip_2
    add	r0, r2, #0
    bl	RemoveCardFromEffectRegister
.L_F_0805F7A0_skip_2:
    add	r6, #1
    ldr	r0, [r7, #28]
    lsl	r0, r0, #12
    lsr	r0, r0, #25
    cmp	r6, r0
    blt	.L_F_0805F7A0_loop
    bl	.L_F_08061382
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg

.L_F_0805F83C:
    movs	r6, #0
    ldr	r1, =PlayerDuelData
    ldr	r4, =PLAYER_DUEL_DATA_SIZE
    mov	r2, r8
    mul	r2, r4
    add	r3, r2, r1
    ldr	r0, [r3, #28]
    lsl	r0, r0, #12
    lsr	r0, r0, #25
    cmp	r6, r0
    blt	.L_F_0805F83C_skip
    bl	.L_F_08061382
.L_F_0805F83C_skip:
    add	r5, r1, #0
    mov	sl, r4
    add	r7, r2, #0
    ldr	r4, =card_stats
    mov	r9, r4
    add	r4, r3, #0
.L_F_0805F83C_loop:
    add	r0, r6, r7
    ldr	r2, =0x00002924
    add	r1, r5, r2
    add	r0, r0, r1
    ldrb	r2, [r0, #0]
    movs	r1, #127
    and	r1, r2
    lsl	r0, r1, #2
    add	r0, r0, r1
    lsl	r0, r0, #4
    lsr	r1, r2, #7
    mov	r3, sl
    mul	r3, r1
    add	r1, r3, #0
    add	r0, r0, r1
    add	r0, r0, r5
    ldrh	r0, [r0, #36]
    lsl	r0, r0, #17
    lsr	r0, r0, #15
    add	r0, r9
    ldr	r0, [r0, #0]
    movs	r1, #248
    lsl	r1, r1, #17
    and	r0, r1
    lsr	r0, r0, #20
    cmp	r0, #21
    bne	.L_F_0805F83C_skip_2
    add	r0, r2, #0
    bl	RemoveCardFromEffectRegister
.L_F_0805F83C_skip_2:
    add	r6, #1
    ldr	r0, [r4, #28]
    lsl	r0, r0, #12
    lsr	r0, r0, #25
    cmp	r6, r0
    blt	.L_F_0805F83C_loop
    bl	.L_F_08061382
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg

.L_F_0805F8C0:
    movs	r6, #0
    ldr	r1, =PlayerDuelData
    ldr	r3, =PLAYER_DUEL_DATA_SIZE
    mov	r0, r8
    mul	r0, r3
    add	r2, r0, r1
    ldr	r0, [r2, #28]
    lsl	r0, r0, #12
    lsr	r0, r0, #25
    cmp	r6, r0
    blt	.L_F_0805F8C0_skip
    bl	.L_F_08061382
.L_F_0805F8C0_skip:
    add	r7, r1, #0
    add	r5, r3, #0
    ldr	r4, =card_stats
    mov	r9, r2
.L_F_0805F8C0_loop:
    mov	r0, r8
    mul	r0, r5
    add	r0, r6, r0
    ldr	r2, =0x00002924
    add	r1, r7, r2
    add	r0, r0, r1
    ldrb	r3, [r0, #0]
    movs	r1, #127
    and	r1, r3
    lsl	r0, r1, #2
    add	r0, r0, r1
    lsl	r0, r0, #4
    lsr	r1, r3, #7
    mul	r1, r5
    add	r0, r0, r1
    add	r0, r0, r7
    ldrh	r0, [r0, #36]
    lsl	r2, r0, #17
    lsr	r0, r2, #15
    add	r0, r0, r4
    ldr	r0, [r0, #0]
    movs	r1, #248
    lsl	r1, r1, #17
    and	r0, r1
    lsr	r0, r0, #20
    cmp	r0, #22
    bne	.L_F_0805F8C0_skip_2
    lsr	r0, r2, #15
    add	r0, r0, r4
    ldr	r0, [r0, #0]
    movs	r1, #224
    lsl	r1, r1, #12
    and	r0, r1
    lsr	r0, r0, #17
    cmp	r0, #4
    bne	.L_F_0805F8C0_skip_2
    add	r0, r3, #0
    bl	RemoveCardFromEffectRegister
.L_F_0805F8C0_skip_2:
    add	r6, #1
    mov	r3, r9
    ldr	r0, [r3, #28]
    lsl	r0, r0, #12
    lsr	r0, r0, #25
    cmp	r6, r0
    blt	.L_F_0805F8C0_loop
    bl	.L_F_08061382
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg

.L_F_0805F954:
    movs	r6, #0
    ldr	r1, =PlayerDuelData
    ldr	r3, =PLAYER_DUEL_DATA_SIZE
    mov	r0, r8
    mul	r0, r3
    add	r2, r0, r1
    ldr	r0, [r2, #28]
    lsl	r0, r0, #12
    lsr	r0, r0, #25
    cmp	r6, r0
    blt	.L_F_0805F954_skip
    bl	.L_F_08061382
.L_F_0805F954_skip:
    mov	r9, r1
    add	r7, r3, #0
    ldr	r5, =card_stats
    mov	sl, r2
.L_F_0805F954_loop:
    mov	r0, r8
    mul	r0, r7
    add	r0, r6, r0
    ldr	r1, =UnkRam_02024B74 - PlayerDuelData
    add	r1, r9
    add	r0, r0, r1
    ldrb	r4, [r0, #0]
    movs	r1, #127
    and	r1, r4
    lsl	r0, r1, #2
    add	r0, r0, r1
    lsl	r0, r0, #4
    lsr	r1, r4, #7
    mul	r1, r7
    add	r0, r0, r1
    add	r0, r9
    ldrh	r0, [r0, #36]
    lsl	r2, r0, #17
    lsr	r0, r2, #15
    add	r0, r0, r5
    ldr	r0, [r0, #0]
    movs	r1, #248
    lsl	r1, r1, #17
    and	r0, r1
    lsr	r0, r0, #20
    cmp	r0, #20
    bhi	.L_F_0805F954_skip_2
    lsr	r0, r2, #15
    add	r0, r0, r5
    ldr	r0, [r0, #0]
    movs	r1, #192
    lsl	r1, r1, #12
    and	r0, r1
    cmp	r0, #0
    bne	.L_F_0805F954_skip_2
    lsr	r0, r2, #15
    add	r0, r0, r5
    ldr	r0, [r0, #0]
    movs	r1, #240
    lsl	r1, r1, #21
    and	r0, r1
    lsr	r0, r0, #25
    cmp	r0, #3
    bhi	.L_F_0805F954_skip_2
    add	r1, r4, #0
    mov	r0, r8
    bl	F_0805AC58
    lsl	r0, r0, #16
    cmp	r0, #0
    beq	.L_F_0805F954_skip_2
    add	r0, r4, #0
    bl	RemoveCardFromEffectRegister
.L_F_0805F954_skip_2:
    add	r6, #1
    mov	r4, sl
    ldr	r0, [r4, #28]
    lsl	r0, r0, #12
    lsr	r0, r0, #25
    cmp	r6, r0
    blt	.L_F_0805F954_loop
    bl	.L_F_08061382
    .ltorg

.L_F_0805FA04:
    movs	r6, #0
    ldr	r1, =PlayerDuelData
    ldr	r4, =PLAYER_DUEL_DATA_SIZE
    mov	r2, r8
    mul	r2, r4
    add	r3, r2, r1
    ldr	r0, [r3, #28]
    lsl	r0, r0, #12
    lsr	r0, r0, #25
    cmp	r6, r0
    blt	.L_F_0805FA04_skip
    bl	.L_F_08061382
.L_F_0805FA04_skip:
    add	r5, r1, #0
    mov	sl, r4
    mov	r9, r2
    add	r7, r3, #0
.L_F_0805FA04_loop:
    mov	r1, r9
    add	r0, r6, r1
    ldr	r2, =0x00002924
    add	r1, r5, r2
    add	r0, r0, r1
    ldrb	r4, [r0, #0]
    movs	r1, #127
    and	r1, r4
    lsl	r0, r1, #2
    add	r0, r0, r1
    lsl	r0, r0, #4
    lsr	r1, r4, #7
    mov	r3, sl
    mul	r3, r1
    add	r1, r3, #0
    add	r0, r0, r1
    add	r0, r0, r5
    ldrh	r0, [r0, #36]
    lsl	r0, r0, #17
    lsr	r0, r0, #17
    bl	F_080DCED4
    cmp	r0, #0
    beq	.L_F_0805FA04_skip_2
    add	r0, r4, #0
    bl	RemoveCardFromEffectRegister
.L_F_0805FA04_skip_2:
    add	r6, #1
    ldr	r0, [r7, #28]
    lsl	r0, r0, #12
    lsr	r0, r0, #25
    cmp	r6, r0
    blt	.L_F_0805FA04_loop
    bl	.L_F_08061382
    .ltorg

.L_F_0805FA78:
    movs	r6, #0
    ldr	r1, =PlayerDuelData
    ldr	r2, =PLAYER_DUEL_DATA_SIZE
    mov	r3, r8
    mul	r3, r2
    add	r4, r3, r1
    ldrh	r5, [r4, #28]
    lsl	r0, r5, #19
    lsr	r0, r0, #25
    cmp	r6, r0
    bge	.L_F_0805FA78_skip
    add	r5, r1, #0
    mov	r9, r2
    add	r7, r3, #0
.L_F_0805FA78_loop:
    add	r0, r6, r7
    ldr	r2, =0x000028A4
    add	r1, r5, r2
    add	r0, r0, r1
    ldrb	r2, [r0, #0]
    movs	r0, #127
    and	r0, r2
    lsl	r1, r0, #2
    add	r1, r1, r0
    lsl	r1, r1, #4
    movs	r0, #128
    and	r0, r2
    lsl	r0, r0, #16
    lsr	r0, r0, #23
    mov	r3, r9
    mul	r3, r0
    add	r0, r3, #0
    add	r1, r1, r0
    add	r1, r1, r5
    ldrh	r1, [r1, #36]
    lsl	r0, r1, #17
    ldr	r1, =card_number_to_id
    lsr	r0, r0, #16
    add	r0, r0, r1
    ldrh	r0, [r0, #0]
    cmp	r0, sl
    bne	.L_F_0805FA78_skip_2
    add	r0, r2, #0
    bl	RemoveCardFromEffectRegister
.L_F_0805FA78_skip_2:
    add	r6, #1
    ldrh	r1, [r4, #28]
    lsl	r0, r1, #19
    lsr	r0, r0, #25
    cmp	r6, r0
    blt	.L_F_0805FA78_loop
.L_F_0805FA78_skip:
    movs	r6, #0
    ldr	r4, =PLAYER_DUEL_DATA_SIZE
    mov	r3, r8
    mul	r3, r4
    ldr	r5, =PlayerDuelData
    add	r2, r3, r5
    ldrb	r7, [r2, #27]
    lsr	r1, r7, #7
    movs	r0, #63
    ldrb	r5, [r2, #28]
    and	r0, r5
    lsl	r0, r0, #1
    orr	r0, r1
    cmp	r6, r0
    blt	.L_F_0805FA78_skip_3
    bl	.L_F_08061382
.L_F_0805FA78_skip_3:
    ldr	r5, =PlayerDuelData
    mov	r9, r4
    add	r7, r3, #0
    add	r4, r2, #0
.L_F_0805FA78_loop_2:
    add	r0, r6, r7
    ldr	r2, =UnkRam_02024A74 - PlayerDuelData
    add	r1, r5, r2
    add	r0, r0, r1
    ldrb	r2, [r0, #0]
    movs	r0, #127
    and	r0, r2
    lsl	r1, r0, #2
    add	r1, r1, r0
    lsl	r1, r1, #4
    movs	r0, #128
    and	r0, r2
    lsl	r0, r0, #16
    lsr	r0, r0, #23
    mov	r3, r9
    mul	r3, r0
    add	r0, r3, #0
    add	r1, r1, r0
    add	r1, r1, r5
    ldrh	r1, [r1, #36]
    lsl	r0, r1, #17
    ldr	r1, =card_number_to_id
    lsr	r0, r0, #16
    add	r0, r0, r1
    ldrh	r0, [r0, #0]
    cmp	r0, sl
    bne	.L_F_0805FA78_skip_4
    add	r0, r2, #0
    bl	RemoveCardFromEffectRegister
.L_F_0805FA78_skip_4:
    add	r6, #1
    ldrb	r0, [r4, #27]
    lsr	r1, r0, #7
    movs	r0, #63
    ldrb	r2, [r4, #28]
    and	r0, r2
    lsl	r0, r0, #1
    orr	r0, r1
    cmp	r6, r0
    blt	.L_F_0805FA78_loop_2
    bl	.L_F_08061382
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg

.L_F_0805FB70:
    movs	r6, #0
    ldr	r1, =PlayerDuelData
    ldr	r3, =PLAYER_DUEL_DATA_SIZE
    mov	r0, r8
    mul	r0, r3
    add	r2, r0, r1
    ldr	r0, [r2, #28]
    lsl	r0, r0, #12
    lsr	r0, r0, #25
    cmp	r6, r0
    blt	.L_F_0805FB70_skip
    bl	.L_F_08061382
.L_F_0805FB70_skip:
    add	r5, r1, #0
    add	r4, r3, #0
    add	r7, r2, #0
.L_F_0805FB70_loop:
    mov	r0, r8
    mul	r0, r4
    add	r0, r6, r0
    ldr	r3, =0x00002924
    add	r1, r5, r3
    add	r0, r0, r1
    ldrb	r2, [r0, #0]
    movs	r0, #127
    and	r0, r2
    lsl	r1, r0, #2
    add	r1, r1, r0
    lsl	r1, r1, #4
    movs	r0, #128
    and	r0, r2
    lsl	r0, r0, #16
    lsr	r0, r0, #23
    mul	r0, r4
    add	r1, r1, r0
    add	r1, r1, r5
    ldrh	r1, [r1, #36]
    lsl	r0, r1, #17
    ldr	r1, =card_stats
    lsr	r0, r0, #15
    add	r0, r0, r1
    ldr	r1, [r0, #0]
    movs	r0, #248
    lsl	r0, r0, #17
    and	r0, r1
    lsr	r0, r0, #20
    cmp	r0, #20
    bhi	.L_F_0805FB70_skip_2
    movs	r0, #192
    lsl	r0, r0, #12
    and	r1, r0
    cmp	r1, #0
    bne	.L_F_0805FB70_skip_2
    add	r0, r2, #0
    bl	RemoveCardFromEffectRegister
.L_F_0805FB70_skip_2:
    add	r6, #1
    ldr	r0, [r7, #28]
    lsl	r0, r0, #12
    lsr	r0, r0, #25
    cmp	r6, r0
    blt	.L_F_0805FB70_loop
    bl	.L_F_08061382
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg

.L_F_0805FC00:
    movs	r6, #0
    ldr	r4, =PlayerDuelData
    ldr	r3, =PLAYER_DUEL_DATA_SIZE
    mov	r0, r8
    mul	r0, r3
    add	r0, r0, r4
    ldrh	r0, [r0, #28]
    lsl	r0, r0, #19
    lsr	r0, r0, #25
    cmp	r6, r0
    bge	.L_F_0805FC00_skip
    ldr	r5, =card_number_to_id
.L_F_0805FC00_loop:
    mov	r0, r8
    mul	r0, r3
    add	r0, r6, r0
    ldr	r7, =UnkRam_02024AF4 - PlayerDuelData
    add	r1, r4, r7
    add	r0, r0, r1
    ldrb	r2, [r0, #0]
    cmp	r2, sl
    beq	.L_F_0805FC00_skip_2
    movs	r1, #127
    and	r1, r2
    lsl	r0, r1, #2
    add	r0, r0, r1
    lsl	r0, r0, #4
    lsr	r1, r2, #7
    mul	r1, r3
    add	r0, r0, r1
    add	r0, r0, r4
    ldrh	r0, [r0, #36]
    lsl	r0, r0, #17
    lsr	r0, r0, #16
    add	r0, r0, r5
    ldr	r1, =CARD_PETEN_THE_DARK_CLOWN
    ldrh	r0, [r0, #0]
    cmp	r0, r1
    bne	.L_F_0805FC00_skip_2
    add	r0, r2, #0
    bl	RemoveCardFromEffectRegister
.L_F_0805FC00_skip_2:
    add	r6, #1
    ldr	r4, =PlayerDuelData
    ldr	r3, =PLAYER_DUEL_DATA_SIZE
    mov	r0, r8
    mul	r0, r3
    add	r0, r0, r4
    ldrh	r0, [r0, #28]
    lsl	r0, r0, #19
    lsr	r0, r0, #25
    cmp	r6, r0
    blt	.L_F_0805FC00_loop
.L_F_0805FC00_skip:
    movs	r6, #0
    ldr	r4, =PlayerDuelData
    ldr	r3, =PLAYER_DUEL_DATA_SIZE
    mov	r0, r8
    mul	r0, r3
    add	r0, r0, r4
    ldrb	r1, [r0, #27]
    lsr	r2, r1, #7
    movs	r1, #63
    ldrb	r0, [r0, #28]
    and	r1, r0
    lsl	r1, r1, #1
    orr	r1, r2
    cmp	r6, r1
    blt	.L_F_0805FC00_skip_3
    bl	.L_F_08061382
.L_F_0805FC00_skip_3:
    ldr	r5, =card_number_to_id
.L_F_0805FC00_loop_2:
    mov	r0, r8
    mul	r0, r3
    add	r0, r6, r0
    ldr	r2, =UnkRam_02024A74 - PlayerDuelData
    add	r1, r4, r2
    add	r0, r0, r1
    ldrb	r2, [r0, #0]
    cmp	r2, sl
    beq	.L_F_0805FC00_skip_4
    movs	r1, #127
    and	r1, r2
    lsl	r0, r1, #2
    add	r0, r0, r1
    lsl	r0, r0, #4
    lsr	r1, r2, #7
    mul	r1, r3
    add	r0, r0, r1
    add	r0, r0, r4
    ldrh	r0, [r0, #36]
    lsl	r0, r0, #17
    lsr	r0, r0, #16
    add	r0, r0, r5
    ldr	r1, =CARD_PETEN_THE_DARK_CLOWN
    ldrh	r0, [r0, #0]
    cmp	r0, r1
    bne	.L_F_0805FC00_skip_4
    add	r0, r2, #0
    bl	RemoveCardFromEffectRegister
.L_F_0805FC00_skip_4:
    add	r6, #1
    ldr	r4, =PlayerDuelData
    ldr	r3, =PLAYER_DUEL_DATA_SIZE
    mov	r0, r8
    mul	r0, r3
    add	r0, r0, r4
    ldrb	r7, [r0, #27]
    lsr	r2, r7, #7
    movs	r1, #63
    ldrb	r0, [r0, #28]
    and	r1, r0
    lsl	r1, r1, #1
    orr	r1, r2
    cmp	r6, r1
    blt	.L_F_0805FC00_loop_2
    bl	.L_F_08061382
    .ltorg

.L_F_0805FD00:
    movs	r6, #0
    ldr	r2, =PlayerDuelData
    ldr	r7, =PLAYER_DUEL_DATA_SIZE
    mov	r4, r8
    mul	r4, r7
    add	r3, r4, r2
    ldrb	r0, [r3, #27]
    lsr	r1, r0, #7
    movs	r0, #63
    ldrb	r5, [r3, #28]
    and	r0, r5
    lsl	r0, r0, #1
    orr	r0, r1
    cmp	r6, r0
    bge	.L_F_0805FD00_skip
    add	r5, r2, #0
    mov	sl, r7
    add	r7, r4, #0
    ldr	r0, =card_number_to_id
    mov	r9, r0
    add	r4, r3, #0
.L_F_0805FD00_loop:
    add	r0, r6, r7
    ldr	r2, =0x00002824
    add	r1, r5, r2
    add	r0, r0, r1
    ldrb	r2, [r0, #0]
    movs	r0, #127
    and	r0, r2
    lsl	r1, r0, #2
    add	r1, r1, r0
    lsl	r1, r1, #4
    movs	r0, #128
    and	r0, r2
    lsl	r0, r0, #24
    lsr	r0, r0, #31
    mov	r3, sl
    mul	r3, r0
    add	r0, r3, #0
    add	r1, r1, r0
    add	r1, r1, r5
    ldrh	r1, [r1, #36]
    lsl	r0, r1, #17
    lsr	r0, r0, #16
    add	r0, r9
    ldr	r1, =CARD_THEINEN_THE_GREAT_SPHINX
    ldrh	r0, [r0, #0]
    cmp	r0, r1
    bne	.L_F_0805FD00_skip_2
    add	r0, r2, #0
    bl	RemoveCardFromEffectRegister
.L_F_0805FD00_skip_2:
    add	r6, #1
    ldrb	r0, [r4, #27]
    lsr	r1, r0, #7
    movs	r0, #63
    ldrb	r2, [r4, #28]
    and	r0, r2
    lsl	r0, r0, #1
    orr	r0, r1
    cmp	r6, r0
    blt	.L_F_0805FD00_loop
.L_F_0805FD00_skip:
    movs	r6, #0
    ldr	r3, =PLAYER_DUEL_DATA_SIZE
    mov	r1, r8
    mul	r1, r3
    ldr	r4, =PlayerDuelData
    add	r2, r1, r4
    ldrh	r5, [r2, #28]
    lsl	r0, r5, #19
    lsr	r0, r0, #25
    cmp	r6, r0
    blt	.L_F_0805FD00_skip_3
    bl	.L_F_08061382
.L_F_0805FD00_skip_3:
    mov	sl, r3
    add	r7, r1, #0
    ldr	r0, =card_number_to_id
    mov	r9, r0
    add	r5, r2, #0
.L_F_0805FD00_loop_2:
    add	r0, r6, r7
    ldr	r2, =UnkRam_02024AF4 - PlayerDuelData
    add	r1, r4, r2
    add	r0, r0, r1
    ldrb	r2, [r0, #0]
    movs	r0, #127
    and	r0, r2
    lsl	r1, r0, #2
    add	r1, r1, r0
    lsl	r1, r1, #4
    movs	r0, #128
    and	r0, r2
    lsl	r0, r0, #24
    lsr	r0, r0, #31
    mov	r3, sl
    mul	r3, r0
    add	r0, r3, #0
    add	r1, r1, r0
    add	r1, r1, r4
    ldrh	r1, [r1, #36]
    lsl	r0, r1, #17
    lsr	r0, r0, #16
    add	r0, r9
    ldr	r1, =CARD_THEINEN_THE_GREAT_SPHINX
    ldrh	r0, [r0, #0]
    cmp	r0, r1
    bne	.L_F_0805FD00_skip_4
    add	r0, r2, #0
    bl	RemoveCardFromEffectRegister
.L_F_0805FD00_skip_4:
    add	r6, #1
    ldrh	r1, [r5, #28]
    lsl	r0, r1, #19
    lsr	r0, r0, #25
    cmp	r6, r0
    blt	.L_F_0805FD00_loop_2
    bl	.L_F_08061382
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg

.L_F_0805FE04:
    movs	r6, #0
    ldr	r2, =PlayerDuelData
    ldr	r7, =PLAYER_DUEL_DATA_SIZE
    mov	r4, r8
    mul	r4, r7
    add	r3, r4, r2
    ldrb	r5, [r3, #27]
    lsr	r1, r5, #7
    movs	r0, #63
    ldrb	r5, [r3, #28]
    and	r0, r5
    lsl	r0, r0, #1
    orr	r0, r1
    cmp	r6, r0
    bge	.L_F_0805FE04_skip
    add	r5, r2, #0
    mov	sl, r7
    add	r7, r4, #0
    ldr	r0, =card_number_to_id
    mov	r9, r0
    add	r4, r3, #0
.L_F_0805FE04_loop:
    add	r0, r6, r7
    ldr	r2, =0x00002824
    add	r1, r5, r2
    add	r0, r0, r1
    ldrb	r2, [r0, #0]
    movs	r0, #127
    and	r0, r2
    lsl	r1, r0, #2
    add	r1, r1, r0
    lsl	r1, r1, #4
    movs	r0, #128
    and	r0, r2
    lsl	r0, r0, #24
    lsr	r0, r0, #31
    mov	r3, sl
    mul	r3, r0
    add	r0, r3, #0
    add	r1, r1, r0
    add	r1, r1, r5
    ldrh	r1, [r1, #36]
    lsl	r0, r1, #17
    lsr	r0, r0, #16
    add	r0, r9
    ldr	r1, =CARD_ORD_6102
    ldrh	r0, [r0, #0]
    cmp	r0, r1
    bne	.L_F_0805FE04_skip_2
    add	r0, r2, #0
    bl	RemoveCardFromEffectRegister
.L_F_0805FE04_skip_2:
    add	r6, #1
    ldrb	r0, [r4, #27]
    lsr	r1, r0, #7
    movs	r0, #63
    ldrb	r2, [r4, #28]
    and	r0, r2
    lsl	r0, r0, #1
    orr	r0, r1
    cmp	r6, r0
    blt	.L_F_0805FE04_loop
.L_F_0805FE04_skip:
    movs	r6, #0
    ldr	r3, =PLAYER_DUEL_DATA_SIZE
    mov	r1, r8
    mul	r1, r3
    ldr	r4, =PlayerDuelData
    add	r2, r1, r4
    ldrh	r5, [r2, #28]
    lsl	r0, r5, #19
    lsr	r0, r0, #25
    cmp	r6, r0
    blt	.L_F_0805FE04_skip_3
    bl	.L_F_08061382
.L_F_0805FE04_skip_3:
    mov	sl, r3
    add	r7, r1, #0
    ldr	r0, =card_number_to_id
    mov	r9, r0
    add	r5, r2, #0
.L_F_0805FE04_loop_2:
    add	r0, r6, r7
    ldr	r2, =UnkRam_02024AF4 - PlayerDuelData
    add	r1, r4, r2
    add	r0, r0, r1
    ldrb	r2, [r0, #0]
    movs	r0, #127
    and	r0, r2
    lsl	r1, r0, #2
    add	r1, r1, r0
    lsl	r1, r1, #4
    movs	r0, #128
    and	r0, r2
    lsl	r0, r0, #24
    lsr	r0, r0, #31
    mov	r3, sl
    mul	r3, r0
    add	r0, r3, #0
    add	r1, r1, r0
    add	r1, r1, r4
    ldrh	r1, [r1, #36]
    lsl	r0, r1, #17
    lsr	r0, r0, #16
    add	r0, r9
    ldr	r1, =CARD_ORD_6102
    ldrh	r0, [r0, #0]
    cmp	r0, r1
    bne	.L_F_0805FE04_skip_4
    add	r0, r2, #0
    bl	RemoveCardFromEffectRegister
.L_F_0805FE04_skip_4:
    add	r6, #1
    ldrh	r1, [r5, #28]
    lsl	r0, r1, #19
    lsr	r0, r0, #25
    cmp	r6, r0
    blt	.L_F_0805FE04_loop_2
    bl	.L_F_08061382
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg

.L_F_0805FF08:
    movs	r6, #0
    ldr	r1, =PlayerDuelData
    ldr	r3, =PLAYER_DUEL_DATA_SIZE
    mov	r0, r8
    mul	r0, r3
    add	r2, r0, r1
    ldrh	r4, [r2, #28]
    lsl	r0, r4, #19
    lsr	r0, r0, #25
    cmp	r6, r0
    blt	.L_F_0805FF08_skip
    bl	.L_F_08061382
.L_F_0805FF08_skip:
    mov	r9, r1
    add	r7, r3, #0
    mov	sl, r2
.L_F_0805FF08_loop:
    mov	r0, r8
    mul	r0, r7
    add	r0, r6, r0
    ldr	r1, =UnkRam_02024AF4 - PlayerDuelData
    add	r1, r9
    add	r0, r0, r1
    ldrb	r5, [r0, #0]
    movs	r0, #127
    and	r0, r5
    lsl	r1, r0, #2
    add	r1, r1, r0
    lsl	r1, r1, #4
    movs	r0, #128
    and	r0, r5
    lsl	r0, r0, #16
    lsr	r0, r0, #23
    mul	r0, r7
    add	r1, r1, r0
    mov	r0, r9
    add	r4, r1, r0
    ldrh	r1, [r4, #36]
    lsl	r0, r1, #17
    lsr	r2, r0, #17
    ldr	r1, =card_stats
    lsl	r0, r2, #2
    add	r0, r0, r1
    ldr	r1, [r0, #0]
    movs	r0, #248
    lsl	r0, r0, #17
    and	r0, r1
    lsr	r0, r0, #20
    cmp	r0, #10
    bne	.L_F_0805FF08_skip_2
    lsl	r0, r1, #14
    lsr	r0, r0, #23
    lsl	r1, r0, #2
    add	r1, r1, r0
    ldr	r0, =0x000002EE
    cmp	r1, r0
    bgt	.L_F_0805FF08_skip_2
    add	r0, r2, #0
    bl	F_080DD328
    cmp	r0, #0
    bne	.L_F_0805FF08_skip_2
    ldr	r1, =card_number_to_id
    ldrh	r4, [r4, #36]
    lsl	r0, r4, #17
    lsr	r0, r0, #16
    add	r0, r0, r1
    ldrh	r1, [r0, #0]
    ldr	r0, =CARD_MEGAROCK_DRAGON
    cmp	r1, r0
    beq	.L_F_0805FF08_skip_2
    cmp	r1, r0
    bgt	.L_F_0805FF08_skip_3
    ldr	r0, =CARD_ORD_5716
    cmp	r1, r0
    beq	.L_F_0805FF08_skip_2
    cmp	r1, r0
    bgt	.L_F_0805FF08_skip_4
    ldr	r0, =0x000014FC
    b	.L_F_0805FF08_skip_5
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_F_0805FF08_skip_4:
    ldr	r0, =0x000016CA
    b	.L_F_0805FF08_skip_5
    .ltorg
.L_F_0805FF08_skip_3:
    ldr	r0, =CARD_UFOROID_FIGHTER
    cmp	r1, r0
    beq	.L_F_0805FF08_skip_2
    cmp	r1, r0
    bgt	.L_F_0805FF08_skip_6
    sub	r0, #54
    b	.L_F_0805FF08_skip_5
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_F_0805FF08_skip_6:
    ldr	r0, =0x0000191B
.L_F_0805FF08_skip_5:
    cmp	r1, r0
    beq	.L_F_0805FF08_skip_2
    add	r0, r5, #0
    bl	RemoveCardFromEffectRegister
.L_F_0805FF08_skip_2:
    add	r6, #1
    mov	r2, sl
    ldrh	r2, [r2, #28]
    lsl	r0, r2, #19
    lsr	r0, r0, #25
    cmp	r6, r0
    blt	.L_F_0805FF08_loop
    bl	.L_F_08061382
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg

.L_F_0806000C:
    movs	r6, #0
    ldr	r1, =PlayerDuelData
    ldr	r3, =PLAYER_DUEL_DATA_SIZE
    mov	r0, r8
    mul	r0, r3
    add	r2, r0, r1
    ldrh	r4, [r2, #28]
    lsl	r0, r4, #19
    lsr	r0, r0, #25
    cmp	r6, r0
    blt	.L_F_0806000C_skip
    bl	.L_F_08061382
.L_F_0806000C_skip:
    mov	r9, r1
    add	r7, r3, #0
    mov	sl, r2
.L_F_0806000C_loop:
    mov	r0, r8
    mul	r0, r7
    add	r0, r6, r0
    ldr	r1, =UnkRam_02024AF4 - PlayerDuelData
    add	r1, r9
    add	r0, r0, r1
    ldrb	r5, [r0, #0]
    movs	r0, #127
    and	r0, r5
    lsl	r1, r0, #2
    add	r1, r1, r0
    lsl	r1, r1, #4
    movs	r0, #128
    and	r0, r5
    lsl	r0, r0, #16
    lsr	r0, r0, #23
    mul	r0, r7
    add	r1, r1, r0
    mov	r0, r9
    add	r4, r1, r0
    ldrh	r1, [r4, #36]
    lsl	r0, r1, #17
    lsr	r2, r0, #17
    ldr	r1, =card_stats
    lsl	r0, r2, #2
    add	r0, r0, r1
    ldr	r1, [r0, #0]
    movs	r0, #248
    lsl	r0, r0, #17
    and	r0, r1
    lsr	r0, r0, #20
    cmp	r0, #1
    bne	.L_F_0806000C_skip_2
    lsl	r0, r1, #14
    lsr	r0, r0, #23
    lsl	r1, r0, #2
    add	r1, r1, r0
    ldr	r0, =0x000002EE
    cmp	r1, r0
    bgt	.L_F_0806000C_skip_2
    add	r0, r2, #0
    bl	F_080DD328
    cmp	r0, #0
    bne	.L_F_0806000C_skip_2
    ldr	r1, =card_number_to_id
    ldrh	r4, [r4, #36]
    lsl	r0, r4, #17
    lsr	r0, r0, #16
    add	r0, r0, r1
    ldrh	r1, [r0, #0]
    ldr	r0, =CARD_MEGAROCK_DRAGON
    cmp	r1, r0
    beq	.L_F_0806000C_skip_2
    cmp	r1, r0
    bgt	.L_F_0806000C_skip_3
    ldr	r0, =CARD_ORD_5716
    cmp	r1, r0
    beq	.L_F_0806000C_skip_2
    cmp	r1, r0
    bgt	.L_F_0806000C_skip_4
    ldr	r0, =0x000014FC
    b	.L_F_0806000C_skip_5
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_F_0806000C_skip_4:
    ldr	r0, =0x000016CA
    b	.L_F_0806000C_skip_5
    .ltorg
.L_F_0806000C_skip_3:
    ldr	r0, =CARD_UFOROID_FIGHTER
    cmp	r1, r0
    beq	.L_F_0806000C_skip_2
    cmp	r1, r0
    bgt	.L_F_0806000C_skip_6
    sub	r0, #54
    b	.L_F_0806000C_skip_5
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_F_0806000C_skip_6:
    ldr	r0, =0x0000191B
.L_F_0806000C_skip_5:
    cmp	r1, r0
    beq	.L_F_0806000C_skip_2
    add	r0, r5, #0
    bl	RemoveCardFromEffectRegister
.L_F_0806000C_skip_2:
    add	r6, #1
    mov	r2, sl
    ldrh	r2, [r2, #28]
    lsl	r0, r2, #19
    lsr	r0, r0, #25
    cmp	r6, r0
    blt	.L_F_0806000C_loop
    bl	.L_F_08061382
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg

.L_F_08060110:
    movs	r6, #0
    ldr	r1, =PlayerDuelData
    ldr	r3, =PLAYER_DUEL_DATA_SIZE
    mov	r0, r8
    mul	r0, r3
    add	r2, r0, r1
    ldr	r0, [r2, #28]
    lsl	r0, r0, #12
    lsr	r0, r0, #25
    cmp	r6, r0
    blt	.L_F_08060110_skip
    bl	.L_F_08061382
.L_F_08060110_skip:
    add	r5, r1, #0
    add	r4, r3, #0
    ldr	r3, =card_number_to_id
    mov	r9, r3
    add	r7, r2, #0
.L_F_08060110_loop:
    mov	r0, r8
    mul	r0, r4
    add	r0, r6, r0
    ldr	r2, =0x00002924
    add	r1, r5, r2
    add	r0, r0, r1
    ldrb	r2, [r0, #0]
    movs	r0, #127
    and	r0, r2
    lsl	r1, r0, #2
    add	r1, r1, r0
    lsl	r1, r1, #4
    movs	r0, #128
    and	r0, r2
    lsl	r0, r0, #16
    lsr	r0, r0, #23
    mul	r0, r4
    add	r1, r1, r0
    add	r1, r1, r5
    ldrh	r1, [r1, #36]
    lsl	r0, r1, #17
    lsr	r0, r0, #16
    add	r0, r9
    ldrh	r1, [r0, #0]
    ldr	r0, =0x00001816
    cmp	r1, r0
    beq	.L_F_08060110_skip_2
    cmp	r1, r0
    bgt	.L_F_08060110_skip_3
    sub	r0, #4
    cmp	r1, r0
    beq	.L_F_08060110_skip_2
    cmp	r1, r0
    bgt	.L_F_08060110_skip_4
    sub	r0, #55
    cmp	r1, r0
    bgt	.L_F_08060110_skip_5
    sub	r0, #10
    b	.L_F_08060110_skip_6
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_F_08060110_skip_4:
    ldr	r0, =0x00001814
    cmp	r1, r0
    beq	.L_F_08060110_skip_2
    b	.L_F_08060110_skip_5
    .ltorg
.L_F_08060110_skip_3:
    ldr	r0, =0x0000185E
    cmp	r1, r0
    beq	.L_F_08060110_skip_2
    cmp	r1, r0
    bgt	.L_F_08060110_skip_7
    sub	r0, #59
    cmp	r1, r0
    bgt	.L_F_08060110_skip_5
    sub	r0, #1
.L_F_08060110_skip_6:
    cmp	r1, r0
    blt	.L_F_08060110_skip_5
    b	.L_F_08060110_skip_2
    .ltorg
.L_F_08060110_skip_7:
    ldr	r0, =0x000018AF
    cmp	r1, r0
    beq	.L_F_08060110_skip_2
    add	r0, #87
    cmp	r1, r0
    bne	.L_F_08060110_skip_5
.L_F_08060110_skip_2:
    add	r0, r2, #0
    bl	RemoveCardFromEffectRegister
.L_F_08060110_skip_5:
    add	r6, #1
    ldr	r0, [r7, #28]
    lsl	r0, r0, #12
    lsr	r0, r0, #25
    cmp	r6, r0
    blt	.L_F_08060110_loop
    bl	.L_F_08061382
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg

.L_F_080601E8:
    movs	r6, #0
    ldr	r1, =PlayerDuelData
    ldr	r4, =PLAYER_DUEL_DATA_SIZE
    mov	r2, r8
    mul	r2, r4
    add	r3, r2, r1
    ldrh	r5, [r3, #28]
    lsl	r0, r5, #19
    lsr	r0, r0, #25
    cmp	r6, r0
    blt	.L_F_080601E8_skip
    bl	.L_F_08061382
.L_F_080601E8_skip:
    add	r5, r1, #0
    add	r7, r2, #0
    ldr	r0, =card_number_to_id
    mov	r9, r0
    add	r4, r3, #0
.L_F_080601E8_loop:
    add	r0, r6, r7
    ldr	r2, =0x000028A4
    add	r1, r5, r2
    add	r0, r0, r1
    ldrb	r2, [r0, #0]
    movs	r1, #127
    and	r1, r2
    lsl	r0, r1, #2
    add	r0, r0, r1
    lsl	r0, r0, #4
    lsr	r1, r2, #7
    ldr	r3, =PLAYER_DUEL_DATA_SIZE
    mul	r1, r3
    add	r0, r0, r1
    add	r0, r0, r5
    ldrh	r0, [r0, #36]
    lsl	r0, r0, #17
    lsr	r0, r0, #16
    add	r0, r9
    ldrh	r0, [r0, #0]
    cmp	r0, sl
    bne	.L_F_080601E8_skip_2
    add	r0, r2, #0
    bl	RemoveCardFromEffectRegister
.L_F_080601E8_skip_2:
    add	r6, #1
    ldrh	r1, [r4, #28]
    lsl	r0, r1, #19
    lsr	r0, r0, #25
    cmp	r6, r0
    blt	.L_F_080601E8_loop
    bl	.L_F_08061382
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg

.L_F_08060260:
    movs	r2, #0
    str	r2, [sp, #132]
    movs	r3, #1
    str	r3, [sp, #128]
    movs	r6, #0
    ldr	r1, =PlayerDuelData
    ldr	r3, =PLAYER_DUEL_DATA_SIZE
    mov	r0, r8
    mul	r0, r3
    add	r2, r0, r1
    ldr	r0, [r2, #28]
    lsl	r0, r0, #12
    lsr	r0, r0, #25
    cmp	r6, r0
    blt	.L_F_08060260_skip
    bl	.L_F_08061382
.L_F_08060260_skip:
    add	r7, r1, #0
    add	r5, r3, #0
    ldr	r4, =card_stats
    mov	r9, r2
.L_F_08060260_loop:
    mov	r0, r8
    mul	r0, r5
    add	r0, r6, r0
    ldr	r2, =0x00002924
    add	r1, r7, r2
    add	r0, r0, r1
    ldrb	r3, [r0, #0]
    movs	r0, #127
    and	r0, r3
    lsl	r1, r0, #2
    add	r1, r1, r0
    lsl	r1, r1, #4
    movs	r0, #128
    and	r0, r3
    lsl	r0, r0, #16
    lsr	r0, r0, #23
    mul	r0, r5
    add	r1, r1, r0
    add	r1, r1, r7
    ldrh	r1, [r1, #36]
    lsl	r2, r1, #17
    lsr	r0, r2, #15
    add	r0, r0, r4
    ldr	r0, [r0, #0]
    movs	r1, #248
    lsl	r1, r1, #17
    and	r0, r1
    lsr	r0, r0, #20
    cmp	r0, #20
    bhi	.L_F_08060260_skip_2
    lsr	r0, r2, #15
    add	r0, r0, r4
    ldr	r0, [r0, #0]
    movs	r1, #192
    lsl	r1, r1, #12
    and	r0, r1
    lsr	r0, r0, #18
    cmp	r0, #2
    beq	.L_F_08060260_skip_2
    add	r0, r3, #0
    bl	RemoveCardFromEffectRegister
.L_F_08060260_skip_2:
    add	r6, #1
    mov	r3, r9
    ldr	r0, [r3, #28]
    lsl	r0, r0, #12
    lsr	r0, r0, #25
    cmp	r6, r0
    blt	.L_F_08060260_loop
    bl	.L_F_08061382
    .ltorg

.L_F_08060300:
    movs	r6, #0
    ldr	r1, =PlayerDuelData
    ldr	r4, =PLAYER_DUEL_DATA_SIZE
    mov	r2, r8
    mul	r2, r4
    add	r3, r2, r1
    ldrh	r5, [r3, #28]
    lsl	r0, r5, #19
    lsr	r0, r0, #25
    cmp	r6, r0
    blt	.L_F_08060300_skip
    bl	.L_F_08061382
.L_F_08060300_skip:
    add	r5, r1, #0
    mov	sl, r4
    add	r7, r2, #0
    ldr	r0, =card_number_to_id
    mov	r9, r0
    add	r4, r3, #0
.L_F_08060300_loop:
    add	r0, r6, r7
    ldr	r2, =0x000028A4
    add	r1, r5, r2
    add	r0, r0, r1
    ldrb	r2, [r0, #0]
    movs	r0, #127
    and	r0, r2
    lsl	r1, r0, #2
    add	r1, r1, r0
    lsl	r1, r1, #4
    movs	r0, #128
    and	r0, r2
    lsl	r0, r0, #16
    lsr	r0, r0, #23
    mov	r3, sl
    mul	r3, r0
    add	r0, r3, #0
    add	r1, r1, r0
    add	r1, r1, r5
    ldrh	r1, [r1, #36]
    lsl	r0, r1, #17
    lsr	r0, r0, #16
    add	r0, r9
    ldr	r1, =CARD_HYENA
    ldrh	r0, [r0, #0]
    cmp	r0, r1
    bne	.L_F_08060300_skip_2
    add	r0, r2, #0
    bl	RemoveCardFromEffectRegister
.L_F_08060300_skip_2:
    add	r6, #1
    ldrh	r1, [r4, #28]
    lsl	r0, r1, #19
    lsr	r0, r0, #25
    cmp	r6, r0
    blt	.L_F_08060300_loop
    bl	.L_F_08061382
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg

.L_F_08060388:
    movs	r6, #0
    ldr	r1, =PlayerDuelData
    ldr	r0, =PLAYER_DUEL_DATA_SIZE
    mov	r2, r8
    mul	r2, r0
    add	r3, r2, r1
    ldr	r0, [r3, #28]
    lsl	r0, r0, #12
    lsr	r0, r0, #25
    cmp	r6, r0
    blt	.L_F_08060388_skip
    bl	.L_F_08061382
.L_F_08060388_skip:
    add	r7, r1, #0
    add	r5, r2, #0
    add	r4, r3, #0
.L_F_08060388_loop:
    add	r0, r6, r5
    ldr	r2, =0x00002924
    add	r1, r7, r2
    add	r0, r0, r1
    ldrb	r0, [r0, #0]
    bl	RemoveCardFromEffectRegister
    add	r6, #1
    ldr	r0, [r4, #28]
    lsl	r0, r0, #12
    lsr	r0, r0, #25
    cmp	r6, r0
    blt	.L_F_08060388_loop
    bl	.L_F_08061382
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg

.L_F_080603D4:
    movs	r6, #0
    ldr	r1, =PlayerDuelData
    ldr	r2, =PLAYER_DUEL_DATA_SIZE
    mov	r3, r8
    mul	r3, r2
    add	r4, r3, r1
    ldrh	r5, [r4, #28]
    lsl	r0, r5, #19
    lsr	r0, r0, #25
    cmp	r6, r0
    bge	.L_F_080603D4_skip
    add	r5, r1, #0
    mov	sl, r2
    add	r7, r3, #0
    ldr	r0, =card_number_to_id
    mov	r9, r0
.L_F_080603D4_loop:
    add	r0, r6, r7
    ldr	r2, =0x000028A4
    add	r1, r5, r2
    add	r0, r0, r1
    ldrb	r2, [r0, #0]
    movs	r1, #127
    and	r1, r2
    lsl	r0, r1, #2
    add	r0, r0, r1
    lsl	r0, r0, #4
    lsr	r1, r2, #7
    mov	r3, sl
    mul	r3, r1
    add	r1, r3, #0
    add	r0, r0, r1
    add	r0, r0, r5
    ldrh	r0, [r0, #36]
    lsl	r0, r0, #17
    lsr	r0, r0, #16
    add	r0, r9
    ldr	r1, =CARD_GEARFRIED_THE_SWORDMASTER
    ldrh	r0, [r0, #0]
    cmp	r0, r1
    bne	.L_F_080603D4_skip_2
    add	r0, r2, #0
    bl	RemoveCardFromEffectRegister
.L_F_080603D4_skip_2:
    add	r6, #1
    ldrh	r1, [r4, #28]
    lsl	r0, r1, #19
    lsr	r0, r0, #25
    cmp	r6, r0
    blt	.L_F_080603D4_loop
.L_F_080603D4_skip:
    movs	r6, #0
    ldr	r4, =PLAYER_DUEL_DATA_SIZE
    mov	r3, r8
    mul	r3, r4
    ldr	r5, =PlayerDuelData
    add	r2, r3, r5
    ldrb	r7, [r2, #27]
    lsr	r1, r7, #7
    movs	r0, #63
    ldrb	r5, [r2, #28]
    and	r0, r5
    lsl	r0, r0, #1
    orr	r0, r1
    cmp	r6, r0
    blt	.L_F_080603D4_skip_3
    bl	.L_F_08061382
.L_F_080603D4_skip_3:
    ldr	r5, =PlayerDuelData
    mov	sl, r4
    add	r7, r3, #0
    ldr	r0, =card_number_to_id
    mov	r9, r0
    add	r4, r2, #0
.L_F_080603D4_loop_2:
    add	r0, r6, r7
    ldr	r2, =UnkRam_02024A74 - PlayerDuelData
    add	r1, r5, r2
    add	r0, r0, r1
    ldrb	r2, [r0, #0]
    movs	r1, #127
    and	r1, r2
    lsl	r0, r1, #2
    add	r0, r0, r1
    lsl	r0, r0, #4
    lsr	r1, r2, #7
    mov	r3, sl
    mul	r3, r1
    add	r1, r3, #0
    add	r0, r0, r1
    add	r0, r0, r5
    ldrh	r0, [r0, #36]
    lsl	r0, r0, #17
    lsr	r0, r0, #16
    add	r0, r9
    ldr	r1, =CARD_GEARFRIED_THE_SWORDMASTER
    ldrh	r0, [r0, #0]
    cmp	r0, r1
    bne	.L_F_080603D4_skip_4
    add	r0, r2, #0
    bl	RemoveCardFromEffectRegister
.L_F_080603D4_skip_4:
    add	r6, #1
    ldrb	r0, [r4, #27]
    lsr	r1, r0, #7
    movs	r0, #63
    ldrb	r2, [r4, #28]
    and	r0, r2
    lsl	r0, r0, #1
    orr	r0, r1
    cmp	r6, r0
    blt	.L_F_080603D4_loop_2
    bl	.L_F_08061382
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg

.L_F_080604CC:
    movs	r6, #0
    ldr	r1, =PlayerDuelData
    ldr	r3, =PLAYER_DUEL_DATA_SIZE
    mov	r0, r8
    mul	r0, r3
    add	r2, r0, r1
    ldr	r0, [r2, #28]
    lsl	r0, r0, #12
    lsr	r0, r0, #25
    cmp	r6, r0
    blt	.L_F_080604CC_skip
    bl	.L_F_08061382
.L_F_080604CC_skip:
    add	r7, r1, #0
    add	r5, r3, #0
    mov	r9, r2
.L_F_080604CC_loop:
    mov	r0, r8
    mul	r0, r5
    add	r0, r6, r0
    ldr	r3, =0x00002924
    add	r1, r7, r3
    add	r0, r0, r1
    ldrb	r4, [r0, #0]
    movs	r0, #127
    and	r0, r4
    lsl	r1, r0, #2
    add	r1, r1, r0
    lsl	r1, r1, #4
    movs	r0, #128
    and	r0, r4
    lsl	r0, r0, #16
    lsr	r0, r0, #23
    mul	r0, r5
    add	r1, r1, r0
    add	r1, r1, r7
    ldrh	r1, [r1, #36]
    lsl	r0, r1, #17
    lsr	r0, r0, #17
    bl	F_080DD55C
    cmp	r0, #0
    beq	.L_F_080604CC_skip_2
    mov	r0, r8
    add	r1, r4, #0
    bl	F_0805AC58
    lsl	r0, r0, #16
    cmp	r0, #0
    beq	.L_F_080604CC_skip_2
    add	r0, r4, #0
    bl	RemoveCardFromEffectRegister
.L_F_080604CC_skip_2:
    add	r6, #1
    mov	r4, r9
    ldr	r0, [r4, #28]
    lsl	r0, r0, #12
    lsr	r0, r0, #25
    cmp	r6, r0
    blt	.L_F_080604CC_loop
    bl	.L_F_08061382
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg

.L_F_08060554:
    movs	r6, #0
    ldr	r1, =PlayerDuelData
    ldr	r3, =PLAYER_DUEL_DATA_SIZE
    mov	r0, r8
    mul	r0, r3
    add	r2, r0, r1
    ldr	r0, [r2, #28]
    lsl	r0, r0, #12
    lsr	r0, r0, #25
    cmp	r6, r0
    blt	.L_F_08060554_skip
    bl	.L_F_08061382
.L_F_08060554_skip:
    add	r7, r1, #0
    add	r5, r3, #0
    mov	r9, r2
.L_F_08060554_loop:
    mov	r0, r8
    mul	r0, r5
    add	r0, r6, r0
    ldr	r2, =0x00002924
    add	r1, r7, r2
    add	r0, r0, r1
    ldrb	r4, [r0, #0]
    movs	r0, #127
    and	r0, r4
    lsl	r1, r0, #2
    add	r1, r1, r0
    lsl	r1, r1, #4
    movs	r0, #128
    and	r0, r4
    lsl	r0, r0, #16
    lsr	r0, r0, #23
    mul	r0, r5
    add	r1, r1, r0
    add	r1, r1, r7
    ldrh	r1, [r1, #36]
    lsl	r0, r1, #17
    lsr	r0, r0, #17
    bl	F_080DD52C
    cmp	r0, #0
    beq	.L_F_08060554_skip_2
    mov	r0, r8
    add	r1, r4, #0
    bl	F_0805AC58
    lsl	r0, r0, #16
    cmp	r0, #0
    beq	.L_F_08060554_skip_2
    add	r0, r4, #0
    bl	RemoveCardFromEffectRegister
.L_F_08060554_skip_2:
    add	r6, #1
    mov	r3, r9
    ldr	r0, [r3, #28]
    lsl	r0, r0, #12
    lsr	r0, r0, #25
    cmp	r6, r0
    blt	.L_F_08060554_loop
    bl	.L_F_08061382
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg

.L_F_080605DC:
    movs	r6, #0
    ldr	r1, =PlayerDuelData
    ldr	r5, =PLAYER_DUEL_DATA_SIZE
    mov	r2, r8
    mul	r2, r5
    add	r3, r2, r1
    ldr	r0, [r3, #28]
    lsl	r0, r0, #12
    lsr	r0, r0, #25
    cmp	r6, r0
    blt	.L_F_080605DC_skip
    bl	.L_F_08061382
.L_F_080605DC_skip:
    add	r4, r1, #0
    mov	r9, r5
    add	r7, r2, #0
    add	r5, r3, #0
.L_F_080605DC_loop:
    add	r0, r6, r7
    ldr	r2, =0x00002924
    add	r1, r4, r2
    add	r0, r0, r1
    ldrb	r2, [r0, #0]
    movs	r1, #127
    and	r1, r2
    lsl	r0, r1, #2
    add	r0, r0, r1
    lsl	r0, r0, #4
    lsr	r1, r2, #7
    mov	r3, r9
    mul	r3, r1
    add	r1, r3, #0
    add	r0, r0, r1
    add	r0, r0, r4
    add	r0, #48
    ldrb	r0, [r0, #0]
    lsl	r0, r0, #27
    lsr	r0, r0, #27
    cmp	r0, #6
    bne	.L_F_080605DC_skip_2
    add	r0, r2, #0
    bl	RemoveCardFromEffectRegister
.L_F_080605DC_skip_2:
    add	r6, #1
    ldr	r0, [r5, #28]
    lsl	r0, r0, #12
    lsr	r0, r0, #25
    cmp	r6, r0
    blt	.L_F_080605DC_loop
    bl	.L_F_08061382
    .ltorg

.L_F_0806064C:
    movs	r6, #0
    ldr	r5, =PlayerDuelData
    ldr	r4, =PLAYER_DUEL_DATA_SIZE
    mov	r0, r8
    mul	r0, r4
    add	r0, r0, r5
    ldr	r0, [r0, #28]
    lsl	r0, r0, #12
    lsr	r0, r0, #25
    cmp	r6, r0
    blt	.L_F_0806064C_skip
    bl	.L_F_08061382
.L_F_0806064C_skip:
    ldr	r7, =card_number_to_id
.L_F_0806064C_loop:
    mov	r0, r8
    mul	r0, r4
    add	r0, r6, r0
    ldr	r2, =UnkRam_02024B74 - PlayerDuelData
    add	r1, r5, r2
    add	r0, r0, r1
    ldrb	r2, [r0, #0]
    add	r3, r2, #0
    cmp	r2, sl
    beq	.L_F_0806064C_skip_2
    movs	r0, #127
    and	r0, r2
    lsl	r1, r0, #2
    add	r1, r1, r0
    lsl	r1, r1, #4
    movs	r0, #128
    and	r2, r0
    lsl	r0, r2, #16
    lsr	r0, r0, #23
    mul	r0, r4
    add	r1, r1, r0
    add	r1, r1, r5
    ldrh	r1, [r1, #36]
    lsl	r0, r1, #17
    lsr	r0, r0, #16
    add	r0, r0, r7
    ldrh	r1, [r0, #0]
    ldr	r0, =CARD_SKULL_SERVANT
    cmp	r1, r0
    beq	.L_F_0806064C_skip_3
    ldr	r0, =CARD_KING_OF_THE_SKULL_SERVANTS
    cmp	r1, r0
    bne	.L_F_0806064C_skip_2
.L_F_0806064C_skip_3:
    add	r0, r3, #0
    bl	RemoveCardFromEffectRegister
.L_F_0806064C_skip_2:
    add	r6, #1
    ldr	r5, =PlayerDuelData
    ldr	r4, =PLAYER_DUEL_DATA_SIZE
    mov	r0, r8
    mul	r0, r4
    add	r0, r0, r5
    ldr	r0, [r0, #28]
    lsl	r0, r0, #12
    lsr	r0, r0, #25
    cmp	r6, r0
    blt	.L_F_0806064C_loop
    bl	.L_F_08061382
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg

.L_F_080606E4:
    movs	r6, #0
    ldr	r1, =PlayerDuelData
    ldr	r3, =PLAYER_DUEL_DATA_SIZE
    mov	r0, r8
    mul	r0, r3
    add	r2, r0, r1
    ldr	r0, [r2, #28]
    lsl	r0, r0, #12
    lsr	r0, r0, #25
    cmp	r6, r0
    blt	.L_F_080606E4_skip
    bl	.L_F_08061382
.L_F_080606E4_skip:
    add	r5, r1, #0
    add	r4, r3, #0
    ldr	r3, =card_number_to_id
    mov	r9, r3
    add	r7, r2, #0
.L_F_080606E4_loop:
    mov	r0, r8
    mul	r0, r4
    add	r0, r6, r0
    ldr	r2, =0x00002924
    add	r1, r5, r2
    add	r0, r0, r1
    ldrb	r0, [r0, #0]
    add	r2, r0, #0
    movs	r0, #127
    and	r0, r2
    lsl	r1, r0, #2
    add	r1, r1, r0
    lsl	r1, r1, #4
    movs	r0, #128
    and	r0, r2
    lsl	r0, r0, #16
    lsr	r0, r0, #23
    mul	r0, r4
    add	r1, r1, r0
    add	r1, r1, r5
    ldrh	r1, [r1, #36]
    lsl	r0, r1, #17
    lsr	r0, r0, #16
    add	r0, r9
    ldrh	r1, [r0, #0]
    ldr	r0, =CARD_BATTERYMAN_AA
    cmp	r1, r0
    beq	.L_F_080606E4_skip_2
    add	r0, #89
    cmp	r1, r0
    bne	.L_F_080606E4_skip_3
.L_F_080606E4_skip_2:
    add	r0, r2, #0
    bl	RemoveCardFromEffectRegister
.L_F_080606E4_skip_3:
    add	r6, #1
    ldr	r0, [r7, #28]
    lsl	r0, r0, #12
    lsr	r0, r0, #25
    cmp	r6, r0
    blt	.L_F_080606E4_loop
    bl	.L_F_08061382
    .ltorg

.L_F_08060770:
    movs	r6, #0
    ldr	r2, =PlayerDuelData
    ldr	r4, =PLAYER_DUEL_DATA_SIZE
    mov	r0, r8
    mul	r0, r4
    add	r3, r0, r2
    ldrb	r5, [r3, #27]
    lsr	r1, r5, #7
    movs	r0, #63
    ldrb	r7, [r3, #28]
    and	r0, r7
    lsl	r0, r0, #1
    orr	r0, r1
    cmp	r6, r0
    bge	.L_F_08060770_skip
    add	r7, r2, #0
    add	r5, r4, #0
    ldr	r0, =card_number_to_id
    mov	r9, r0
    add	r4, r3, #0
.L_F_08060770_loop:
    mov	r0, r8
    mul	r0, r5
    add	r0, r6, r0
    ldr	r2, =0x00002824
    add	r1, r7, r2
    add	r0, r0, r1
    ldrb	r2, [r0, #0]
    movs	r0, #127
    and	r0, r2
    lsl	r1, r0, #2
    add	r1, r1, r0
    lsl	r1, r1, #4
    movs	r0, #128
    and	r0, r2
    lsl	r0, r0, #24
    lsr	r0, r0, #31
    mul	r0, r5
    add	r1, r1, r0
    add	r1, r1, r7
    ldrh	r1, [r1, #36]
    lsl	r0, r1, #17
    lsr	r0, r0, #16
    add	r0, r9
    ldrh	r1, [r0, #0]
    ldr	r0, =CARD_ELEMENTAL_HERO_THUNDER_GIANT
    cmp	r1, r0
    bgt	.L_F_08060770_skip_2
    sub	r0, #1
    cmp	r1, r0
    bge	.L_F_08060770_skip_3
    sub	r0, #31
    cmp	r1, r0
    bgt	.L_F_08060770_skip_4
    sub	r0, #3
    cmp	r1, r0
    blt	.L_F_08060770_skip_4
    b	.L_F_08060770_skip_3
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_F_08060770_skip_2:
    ldr	r0, =CARD_ELEMENTAL_HERO_BUBBLEMAN
    cmp	r1, r0
    beq	.L_F_08060770_skip_3
    add	r0, #74
    cmp	r1, r0
    bne	.L_F_08060770_skip_4
.L_F_08060770_skip_3:
    movs	r0, #127
    and	r0, r2
    lsl	r1, r0, #2
    add	r1, r1, r0
    lsl	r1, r1, #4
    movs	r0, #128
    and	r0, r2
    lsl	r0, r0, #24
    lsr	r0, r0, #31
    mul	r0, r5
    add	r1, r1, r0
    add	r1, r1, r7
    add	r1, #49
    ldrb	r1, [r1, #0]
    lsl	r0, r1, #28
    lsr	r0, r0, #28
    cmp	r0, #4
    bhi	.L_F_08060770_skip_4
    add	r0, r2, #0
    bl	RemoveCardFromEffectRegister
.L_F_08060770_skip_4:
    add	r6, #1
    ldrb	r3, [r4, #27]
    lsr	r1, r3, #7
    movs	r0, #63
    ldrb	r2, [r4, #28]
    and	r0, r2
    lsl	r0, r0, #1
    orr	r0, r1
    cmp	r6, r0
    blt	.L_F_08060770_loop
.L_F_08060770_skip:
    movs	r6, #0
    ldr	r2, =PLAYER_DUEL_DATA_SIZE
    mov	r0, r8
    mul	r0, r2
    ldr	r3, =PlayerDuelData
    add	r1, r0, r3
    ldrh	r4, [r1, #28]
    lsl	r0, r4, #19
    lsr	r0, r0, #25
    cmp	r6, r0
    blt	.L_F_08060770_skip_5
    bl	.L_F_08061382
.L_F_08060770_skip_5:
    add	r5, r3, #0
    add	r4, r2, #0
    ldr	r7, =card_number_to_id
    mov	r9, r7
    add	r7, r1, #0
.L_F_08060770_loop_2:
    mov	r0, r8
    mul	r0, r4
    add	r0, r6, r0
    ldr	r2, =0x000028A4
    add	r1, r5, r2
    add	r0, r0, r1
    ldrb	r2, [r0, #0]
    movs	r0, #127
    and	r0, r2
    lsl	r1, r0, #2
    add	r1, r1, r0
    lsl	r1, r1, #4
    movs	r0, #128
    and	r0, r2
    lsl	r0, r0, #24
    lsr	r0, r0, #31
    mul	r0, r4
    add	r1, r1, r0
    add	r1, r1, r5
    ldrh	r1, [r1, #36]
    lsl	r0, r1, #17
    lsr	r0, r0, #16
    add	r0, r9
    ldrh	r1, [r0, #0]
    ldr	r0, =CARD_ELEMENTAL_HERO_THUNDER_GIANT
    cmp	r1, r0
    bgt	.L_F_08060770_skip_6
    sub	r0, #1
    cmp	r1, r0
    bge	.L_F_08060770_skip_7
    sub	r0, #31
    cmp	r1, r0
    bgt	.L_F_08060770_skip_8
    sub	r0, #3
    cmp	r1, r0
    blt	.L_F_08060770_skip_8
    b	.L_F_08060770_skip_7
    .ltorg
.L_F_08060770_skip_6:
    ldr	r0, =CARD_ELEMENTAL_HERO_BUBBLEMAN
    cmp	r1, r0
    beq	.L_F_08060770_skip_7
    add	r0, #74
    cmp	r1, r0
    bne	.L_F_08060770_skip_8
.L_F_08060770_skip_7:
    movs	r0, #127
    and	r0, r2
    lsl	r1, r0, #2
    add	r1, r1, r0
    lsl	r1, r1, #4
    movs	r0, #128
    and	r0, r2
    lsl	r0, r0, #24
    lsr	r0, r0, #31
    mul	r0, r4
    add	r1, r1, r0
    add	r1, r1, r5
    add	r1, #49
    ldrb	r1, [r1, #0]
    lsl	r0, r1, #28
    lsr	r0, r0, #28
    cmp	r0, #4
    bhi	.L_F_08060770_skip_8
    add	r0, r2, #0
    bl	RemoveCardFromEffectRegister
.L_F_08060770_skip_8:
    add	r6, #1
    ldrh	r3, [r7, #28]
    lsl	r0, r3, #19
    lsr	r0, r0, #25
    cmp	r6, r0
    blt	.L_F_08060770_loop_2
    bl	.L_F_08061382
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg

.L_F_08060914:
    movs	r6, #0
    ldr	r1, =PlayerDuelData
    ldr	r4, =PLAYER_DUEL_DATA_SIZE
    mov	r2, r8
    mul	r2, r4
    add	r3, r2, r1
    ldrh	r5, [r3, #28]
    lsl	r0, r5, #19
    lsr	r0, r0, #25
    cmp	r6, r0
    blt	.L_F_08060914_skip
    bl	.L_F_08061382
.L_F_08060914_skip:
    add	r5, r1, #0
    mov	sl, r4
    add	r7, r2, #0
    ldr	r0, =card_stats
    mov	r9, r0
    add	r4, r3, #0
.L_F_08060914_loop:
    add	r0, r6, r7
    ldr	r2, =0x000028A4
    add	r1, r5, r2
    add	r0, r0, r1
    ldrb	r2, [r0, #0]
    movs	r0, #127
    and	r0, r2
    lsl	r1, r0, #2
    add	r1, r1, r0
    lsl	r1, r1, #4
    movs	r0, #128
    and	r0, r2
    lsl	r0, r0, #16
    lsr	r0, r0, #23
    mov	r3, sl
    mul	r3, r0
    add	r0, r3, #0
    add	r1, r1, r0
    add	r1, r1, r5
    ldrh	r1, [r1, #36]
    lsl	r0, r1, #17
    lsr	r0, r0, #15
    add	r0, r9
    ldr	r0, [r0, #0]
    movs	r1, #248
    lsl	r1, r1, #17
    and	r0, r1
    lsr	r0, r0, #20
    cmp	r0, #6
    bne	.L_F_08060914_skip_2
    add	r0, r2, #0
    bl	RemoveCardFromEffectRegister
.L_F_08060914_skip_2:
    add	r6, #1
    ldrh	r1, [r4, #28]
    lsl	r0, r1, #19
    lsr	r0, r0, #25
    cmp	r6, r0
    blt	.L_F_08060914_loop
    bl	.L_F_08061382
    .ltorg

.L_F_0806099C:
    movs	r6, #0
    ldr	r1, =PlayerDuelData
    ldr	r3, =PLAYER_DUEL_DATA_SIZE
    mov	r0, r8
    mul	r0, r3
    add	r2, r0, r1
    ldrh	r4, [r2, #28]
    lsl	r0, r4, #19
    lsr	r0, r0, #25
    cmp	r6, r0
    blt	.L_F_0806099C_skip
    bl	.L_F_08061382
.L_F_0806099C_skip:
    mov	r9, r1
    add	r7, r3, #0
    mov	sl, r2
.L_F_0806099C_loop:
    mov	r0, r8
    mul	r0, r7
    add	r0, r6, r0
    ldr	r1, =UnkRam_02024AF4 - PlayerDuelData
    add	r1, r9
    add	r0, r0, r1
    ldrb	r5, [r0, #0]
    movs	r0, #127
    and	r0, r5
    lsl	r1, r0, #2
    add	r1, r1, r0
    lsl	r1, r1, #4
    movs	r0, #128
    and	r0, r5
    lsl	r0, r0, #16
    lsr	r0, r0, #23
    mul	r0, r7
    add	r1, r1, r0
    mov	r0, r9
    add	r4, r1, r0
    ldrh	r1, [r4, #36]
    lsl	r0, r1, #17
    lsr	r2, r0, #17
    ldr	r1, =card_stats
    lsl	r0, r2, #2
    add	r0, r0, r1
    ldr	r1, [r0, #0]
    movs	r0, #248
    lsl	r0, r0, #17
    and	r0, r1
    lsr	r0, r0, #20
    cmp	r0, #7
    bne	.L_F_0806099C_skip_2
    lsl	r0, r1, #14
    lsr	r0, r0, #23
    lsl	r1, r0, #2
    add	r1, r1, r0
    ldr	r0, =0x000002EE
    cmp	r1, r0
    bgt	.L_F_0806099C_skip_2
    add	r0, r2, #0
    bl	F_080DD328
    cmp	r0, #0
    bne	.L_F_0806099C_skip_2
    ldr	r1, =card_number_to_id
    ldrh	r4, [r4, #36]
    lsl	r0, r4, #17
    lsr	r0, r0, #16
    add	r0, r0, r1
    ldrh	r1, [r0, #0]
    ldr	r0, =CARD_MEGAROCK_DRAGON
    cmp	r1, r0
    beq	.L_F_0806099C_skip_2
    cmp	r1, r0
    bgt	.L_F_0806099C_skip_3
    ldr	r0, =CARD_ORD_5716
    cmp	r1, r0
    beq	.L_F_0806099C_skip_2
    cmp	r1, r0
    bgt	.L_F_0806099C_skip_4
    ldr	r0, =0x000014FC
    b	.L_F_0806099C_skip_5
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_F_0806099C_skip_4:
    ldr	r0, =0x000016CA
    b	.L_F_0806099C_skip_5
    .ltorg
.L_F_0806099C_skip_3:
    ldr	r0, =CARD_UFOROID_FIGHTER
    cmp	r1, r0
    beq	.L_F_0806099C_skip_2
    cmp	r1, r0
    bgt	.L_F_0806099C_skip_6
    sub	r0, #54
    b	.L_F_0806099C_skip_5
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_F_0806099C_skip_6:
    ldr	r0, =0x0000191B
.L_F_0806099C_skip_5:
    cmp	r1, r0
    beq	.L_F_0806099C_skip_2
    add	r0, r5, #0
    bl	RemoveCardFromEffectRegister
.L_F_0806099C_skip_2:
    add	r6, #1
    mov	r2, sl
    ldrh	r2, [r2, #28]
    lsl	r0, r2, #19
    lsr	r0, r0, #25
    cmp	r6, r0
    blt	.L_F_0806099C_loop
    bl	.L_F_08061382
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg

.L_F_08060AA0:
    movs	r6, #0
    ldr	r1, =PlayerDuelData
    ldr	r3, =PLAYER_DUEL_DATA_SIZE
    mov	r0, r8
    mul	r0, r3
    add	r2, r0, r1
    ldr	r0, [r2, #28]
    lsl	r0, r0, #12
    lsr	r0, r0, #25
    cmp	r6, r0
    blt	.L_F_08060AA0_skip
    bl	.L_F_08061382
.L_F_08060AA0_skip:
    add	r5, r1, #0
    add	r4, r3, #0
    ldr	r3, =card_number_to_id
    mov	r9, r3
    add	r7, r2, #0
.L_F_08060AA0_loop:
    mov	r0, r8
    mul	r0, r4
    add	r0, r6, r0
    ldr	r2, =0x00002924
    add	r1, r5, r2
    add	r0, r0, r1
    ldrb	r2, [r0, #0]
    movs	r0, #127
    and	r0, r2
    lsl	r1, r0, #2
    add	r1, r1, r0
    lsl	r1, r1, #4
    movs	r0, #128
    and	r0, r2
    lsl	r0, r0, #16
    lsr	r0, r0, #23
    mul	r0, r4
    add	r1, r1, r0
    add	r1, r1, r5
    ldrh	r1, [r1, #36]
    lsl	r0, r1, #17
    lsr	r0, r0, #16
    add	r0, r9
    ldrh	r1, [r0, #0]
    ldr	r0, =CARD_ELEMENTAL_HERO_SPARKMAN
    cmp	r1, r0
    bgt	.L_F_08060AA0_skip_2
    sub	r0, #3
    cmp	r1, r0
    bge	.L_F_08060AA0_skip_3
    ldr	r0, =CARD_POLYMERIZATION
    cmp	r1, r0
    beq	.L_F_08060AA0_skip_4
    add	r0, #30
    cmp	r1, r0
    beq	.L_F_08060AA0_skip_4
    b	.L_F_08060AA0_skip_5
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_F_08060AA0_skip_2:
    ldr	r0, =CARD_ELEMENTAL_HERO_BUBBLEMAN
    cmp	r1, r0
    beq	.L_F_08060AA0_skip_3
    cmp	r1, r0
    bgt	.L_F_08060AA0_skip_6
    sub	r0, #48
    cmp	r1, r0
    bgt	.L_F_08060AA0_skip_5
    sub	r0, #1
    cmp	r1, r0
    blt	.L_F_08060AA0_skip_5
    b	.L_F_08060AA0_skip_3
    .ltorg
.L_F_08060AA0_skip_6:
    ldr	r0, =CARD_ELEMENTAL_HERO_SHINING_FLARE_WINGMAN
    cmp	r1, r0
    bne	.L_F_08060AA0_skip_5
.L_F_08060AA0_skip_3:
    movs	r0, #1
    mov	r3, sl
    and	r0, r3
    cmp	r0, #0
    beq	.L_F_08060AA0_skip_5
    add	r0, r2, #0
    bl	RemoveCardFromEffectRegister
    b	.L_F_08060AA0_skip_5
    .ltorg
.L_F_08060AA0_skip_4:
    movs	r0, #2
    mov	r1, sl
    and	r0, r1
    cmp	r0, #0
    beq	.L_F_08060AA0_skip_5
    add	r0, r2, #0
    bl	RemoveCardFromEffectRegister
.L_F_08060AA0_skip_5:
    add	r6, #1
    ldr	r0, [r7, #28]
    lsl	r0, r0, #12
    lsr	r0, r0, #25
    cmp	r6, r0
    blt	.L_F_08060AA0_loop
    bl	.L_F_08061382

.L_F_08060B80:
    movs	r6, #0
    ldr	r1, =PlayerDuelData
    ldr	r3, =PLAYER_DUEL_DATA_SIZE
    mov	r0, r8
    mul	r0, r3
    add	r2, r0, r1
    ldrh	r4, [r2, #30]
    lsl	r0, r4, #21
    lsr	r0, r0, #25
    cmp	r6, r0
    blt	.L_F_08060B80_skip
    bl	.L_F_08061382
.L_F_08060B80_skip:
    add	r7, r1, #0
    add	r5, r3, #0
    mov	r9, r2
.L_F_08060B80_loop:
    mov	r0, r8
    mul	r0, r5
    add	r0, r6, r0
    ldr	r2, =0x000029A4
    add	r1, r7, r2
    add	r0, r0, r1
    ldrb	r4, [r0, #0]
    movs	r0, #127
    and	r0, r4
    lsl	r1, r0, #2
    add	r1, r1, r0
    lsl	r1, r1, #4
    movs	r0, #128
    and	r0, r4
    lsl	r0, r0, #24
    lsr	r0, r0, #31
    mul	r0, r5
    add	r1, r1, r0
    add	r1, r1, r7
    add	r1, #48
    ldrb	r1, [r1, #0]
    lsl	r0, r1, #27
    lsr	r0, r0, #27
    cmp	r0, #7
    bne	.L_F_08060B80_skip_2
    mov	r0, r8
    add	r1, r4, #0
    mov	r2, sp
    bl	BuildTargetListExec
    cmp	r0, #0
    beq	.L_F_08060B80_skip_2
    add	r0, r4, #0
    bl	F_0800B6E8
.L_F_08060B80_skip_2:
    add	r6, #1
    mov	r3, r9
    ldrh	r3, [r3, #30]
    lsl	r0, r3, #21
    lsr	r0, r0, #25
    cmp	r6, r0
    blt	.L_F_08060B80_loop
    b	.L_F_08061382
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg

.L_F_08060C04:
    movs	r6, #0
    ldr	r2, =PlayerDuelData
    ldr	r7, =PLAYER_DUEL_DATA_SIZE
    mov	r4, r8
    mul	r4, r7
    add	r3, r4, r2
    ldrb	r5, [r3, #27]
    lsr	r1, r5, #7
    movs	r0, #63
    ldrb	r5, [r3, #28]
    and	r0, r5
    lsl	r0, r0, #1
    orr	r0, r1
    cmp	r6, r0
    bge	.L_F_08060C04_skip
    add	r5, r2, #0
    mov	sl, r7
    add	r7, r4, #0
    ldr	r0, =card_number_to_id
    mov	r9, r0
    add	r4, r3, #0
.L_F_08060C04_loop:
    add	r0, r6, r7
    ldr	r2, =0x00002824
    add	r1, r5, r2
    add	r0, r0, r1
    ldrb	r2, [r0, #0]
    movs	r0, #127
    and	r0, r2
    lsl	r1, r0, #2
    add	r1, r1, r0
    lsl	r1, r1, #4
    movs	r0, #128
    and	r0, r2
    lsl	r0, r0, #16
    lsr	r0, r0, #23
    mov	r3, sl
    mul	r3, r0
    add	r0, r3, #0
    add	r1, r1, r0
    add	r1, r1, r5
    ldrh	r1, [r1, #36]
    lsl	r0, r1, #17
    lsr	r0, r0, #16
    add	r0, r9
    ldr	r1, =CARD_WINGED_KURIBOH_LV10
    ldrh	r0, [r0, #0]
    cmp	r0, r1
    bne	.L_F_08060C04_skip_2
    add	r0, r2, #0
    bl	RemoveCardFromEffectRegister
.L_F_08060C04_skip_2:
    add	r6, #1
    ldrb	r0, [r4, #27]
    lsr	r1, r0, #7
    movs	r0, #63
    ldrb	r2, [r4, #28]
    and	r0, r2
    lsl	r0, r0, #1
    orr	r0, r1
    cmp	r6, r0
    blt	.L_F_08060C04_loop
.L_F_08060C04_skip:
    movs	r6, #0
    ldr	r3, =PLAYER_DUEL_DATA_SIZE
    mov	r1, r8
    mul	r1, r3
    ldr	r4, =PlayerDuelData
    add	r2, r1, r4
    ldrh	r5, [r2, #28]
    lsl	r0, r5, #19
    lsr	r0, r0, #25
    cmp	r6, r0
    blt	.L_F_08060C04_skip_3
    b	.L_F_08061382
.L_F_08060C04_skip_3:
    mov	sl, r3
    add	r7, r1, #0
    ldr	r0, =card_number_to_id
    mov	r9, r0
    add	r5, r2, #0
.L_F_08060C04_loop_2:
    add	r0, r6, r7
    ldr	r2, =UnkRam_02024AF4 - PlayerDuelData
    add	r1, r4, r2
    add	r0, r0, r1
    ldrb	r2, [r0, #0]
    movs	r0, #127
    and	r0, r2
    lsl	r1, r0, #2
    add	r1, r1, r0
    lsl	r1, r1, #4
    movs	r0, #128
    and	r0, r2
    lsl	r0, r0, #16
    lsr	r0, r0, #23
    mov	r3, sl
    mul	r3, r0
    add	r0, r3, #0
    add	r1, r1, r0
    add	r1, r1, r4
    ldrh	r1, [r1, #36]
    lsl	r0, r1, #17
    lsr	r0, r0, #16
    add	r0, r9
    ldr	r1, =CARD_WINGED_KURIBOH_LV10
    ldrh	r0, [r0, #0]
    cmp	r0, r1
    bne	.L_F_08060C04_skip_4
    add	r0, r2, #0
    bl	RemoveCardFromEffectRegister
.L_F_08060C04_skip_4:
    add	r6, #1
    ldrh	r1, [r5, #28]
    lsl	r0, r1, #19
    lsr	r0, r0, #25
    cmp	r6, r0
    blt	.L_F_08060C04_loop_2
    b	.L_F_08061382
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg

.L_F_08060D04:
    movs	r6, #0
    ldr	r3, =PlayerDuelData
    ldr	r4, =PLAYER_DUEL_DATA_SIZE
    mov	r0, r8
    mul	r0, r4
    add	r2, r0, r3
    ldrb	r5, [r2, #27]
    lsr	r1, r5, #7
    movs	r0, #63
    ldrb	r7, [r2, #28]
    and	r0, r7
    lsl	r0, r0, #1
    orr	r0, r1
    cmp	r6, r0
    blt	.L_F_08060D04_skip
    b	.L_F_08061382
.L_F_08060D04_skip:
    add	r7, r3, #0
    add	r5, r4, #0
    ldr	r0, =card_number_to_id
    mov	r9, r0
    add	r4, r2, #0
.L_F_08060D04_loop:
    mov	r0, r8
    mul	r0, r5
    add	r0, r6, r0
    ldr	r2, =0x00002824
    add	r1, r7, r2
    add	r0, r0, r1
    ldrb	r2, [r0, #0]
    movs	r0, #127
    and	r0, r2
    lsl	r1, r0, #2
    add	r1, r1, r0
    lsl	r1, r1, #4
    movs	r0, #128
    and	r0, r2
    lsl	r0, r0, #24
    lsr	r0, r0, #31
    mul	r0, r5
    add	r1, r1, r0
    add	r1, r1, r7
    ldrh	r1, [r1, #36]
    lsl	r0, r1, #17
    lsr	r0, r0, #16
    add	r0, r9
    ldrh	r1, [r0, #0]
    ldr	r0, =CARD_ELEMENTAL_HERO_THUNDER_GIANT
    cmp	r1, r0
    bgt	.L_F_08060D04_skip_2
    sub	r0, #1
    cmp	r1, r0
    bge	.L_F_08060D04_skip_3
    sub	r0, #31
    cmp	r1, r0
    bgt	.L_F_08060D04_skip_4
    sub	r0, #3
    cmp	r1, r0
    blt	.L_F_08060D04_skip_4
    b	.L_F_08060D04_skip_3
    .ltorg
.L_F_08060D04_skip_2:
    ldr	r0, =CARD_ELEMENTAL_HERO_BUBBLEMAN
    cmp	r1, r0
    beq	.L_F_08060D04_skip_3
    add	r0, #74
    cmp	r1, r0
    bne	.L_F_08060D04_skip_4
.L_F_08060D04_skip_3:
    add	r0, r2, #0
    bl	RemoveCardFromEffectRegister
.L_F_08060D04_skip_4:
    add	r6, #1
    ldrb	r3, [r4, #27]
    lsr	r1, r3, #7
    movs	r0, #63
    ldrb	r2, [r4, #28]
    and	r0, r2
    lsl	r0, r0, #1
    orr	r0, r1
    cmp	r6, r0
    blt	.L_F_08060D04_loop
    b	.L_F_08061382
    .ltorg

.L_F_08060DB8:
    movs	r6, #0
    ldr	r2, =PlayerDuelData
    ldr	r7, =PLAYER_DUEL_DATA_SIZE
    mov	r4, r8
    mul	r4, r7
    add	r3, r4, r2
    ldrb	r5, [r3, #27]
    lsr	r1, r5, #7
    movs	r0, #63
    ldrb	r5, [r3, #28]
    and	r0, r5
    lsl	r0, r0, #1
    orr	r0, r1
    cmp	r6, r0
    bge	.L_F_08060DB8_skip
    add	r5, r2, #0
    mov	sl, r7
    add	r7, r4, #0
    ldr	r0, =card_number_to_id
    mov	r9, r0
    add	r4, r3, #0
.L_F_08060DB8_loop:
    add	r0, r6, r7
    ldr	r2, =0x00002824
    add	r1, r5, r2
    add	r0, r0, r1
    ldrb	r2, [r0, #0]
    movs	r0, #127
    and	r0, r2
    lsl	r1, r0, #2
    add	r1, r1, r0
    lsl	r1, r1, #4
    movs	r0, #128
    and	r0, r2
    lsl	r0, r0, #24
    lsr	r0, r0, #31
    mov	r3, sl
    mul	r3, r0
    add	r0, r3, #0
    add	r1, r1, r0
    add	r1, r1, r5
    ldrh	r1, [r1, #36]
    lsl	r0, r1, #17
    lsr	r0, r0, #16
    add	r0, r9
    ldr	r1, =CARD_DES_FROG
    ldrh	r0, [r0, #0]
    cmp	r0, r1
    bne	.L_F_08060DB8_skip_2
    add	r0, r2, #0
    bl	RemoveCardFromEffectRegister
.L_F_08060DB8_skip_2:
    add	r6, #1
    ldrb	r0, [r4, #27]
    lsr	r1, r0, #7
    movs	r0, #63
    ldrb	r2, [r4, #28]
    and	r0, r2
    lsl	r0, r0, #1
    orr	r0, r1
    cmp	r6, r0
    blt	.L_F_08060DB8_loop
.L_F_08060DB8_skip:
    movs	r6, #0
    ldr	r3, =PLAYER_DUEL_DATA_SIZE
    mov	r1, r8
    mul	r1, r3
    ldr	r4, =PlayerDuelData
    add	r2, r1, r4
    ldrh	r5, [r2, #28]
    lsl	r0, r5, #19
    lsr	r0, r0, #25
    cmp	r6, r0
    blt	.L_F_08060DB8_skip_3
    b	.L_F_08061382
.L_F_08060DB8_skip_3:
    mov	sl, r3
    add	r7, r1, #0
    ldr	r0, =card_number_to_id
    mov	r9, r0
    add	r5, r2, #0
.L_F_08060DB8_loop_2:
    add	r0, r6, r7
    ldr	r2, =UnkRam_02024AF4 - PlayerDuelData
    add	r1, r4, r2
    add	r0, r0, r1
    ldrb	r2, [r0, #0]
    movs	r0, #127
    and	r0, r2
    lsl	r1, r0, #2
    add	r1, r1, r0
    lsl	r1, r1, #4
    movs	r0, #128
    and	r0, r2
    lsl	r0, r0, #24
    lsr	r0, r0, #31
    mov	r3, sl
    mul	r3, r0
    add	r0, r3, #0
    add	r1, r1, r0
    add	r1, r1, r4
    ldrh	r1, [r1, #36]
    lsl	r0, r1, #17
    lsr	r0, r0, #16
    add	r0, r9
    ldr	r1, =CARD_DES_FROG
    ldrh	r0, [r0, #0]
    cmp	r0, r1
    bne	.L_F_08060DB8_skip_4
    add	r0, r2, #0
    bl	RemoveCardFromEffectRegister
.L_F_08060DB8_skip_4:
    add	r6, #1
    ldrh	r1, [r5, #28]
    lsl	r0, r1, #19
    lsr	r0, r0, #25
    cmp	r6, r0
    blt	.L_F_08060DB8_loop_2
    b	.L_F_08061382
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg

.L_F_08060EB8:
    movs	r6, #0
    ldr	r1, =PlayerDuelData
    ldr	r4, =PLAYER_DUEL_DATA_SIZE
    mov	r2, r8
    mul	r2, r4
    add	r3, r2, r1
    ldrh	r5, [r3, #28]
    lsl	r0, r5, #19
    lsr	r0, r0, #25
    cmp	r6, r0
    blt	.L_F_08060EB8_skip
    b	.L_F_08061382
.L_F_08060EB8_skip:
    add	r5, r1, #0
    mov	sl, r4
    add	r7, r2, #0
    ldr	r0, =card_number_to_id
    mov	r9, r0
    add	r4, r3, #0
.L_F_08060EB8_loop:
    add	r0, r6, r7
    ldr	r2, =0x000028A4
    add	r1, r5, r2
    add	r0, r0, r1
    ldrb	r2, [r0, #0]
    movs	r0, #127
    and	r0, r2
    lsl	r1, r0, #2
    add	r1, r1, r0
    lsl	r1, r1, #4
    movs	r0, #128
    and	r0, r2
    lsl	r0, r0, #24
    lsr	r0, r0, #31
    mov	r3, sl
    mul	r3, r0
    add	r0, r3, #0
    add	r1, r1, r0
    add	r1, r1, r5
    ldrh	r1, [r1, #36]
    lsl	r0, r1, #17
    lsr	r0, r0, #16
    add	r0, r9
    ldr	r1, =CARD_T_A_D_P_O_L_E
    ldrh	r0, [r0, #0]
    cmp	r0, r1
    bne	.L_F_08060EB8_skip_2
    add	r0, r2, #0
    bl	RemoveCardFromEffectRegister
.L_F_08060EB8_skip_2:
    add	r6, #1
    ldrh	r1, [r4, #28]
    lsl	r0, r1, #19
    lsr	r0, r0, #25
    cmp	r6, r0
    blt	.L_F_08060EB8_loop
    b	.L_F_08061382
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg

.L_F_08060F3C:
    movs	r6, #0
    ldr	r1, =PlayerDuelData
    ldr	r2, =PLAYER_DUEL_DATA_SIZE
    mov	r0, r8
    mul	r0, r2
    add	r0, r0, r1
    ldr	r0, [r0, #28]
    lsl	r0, r0, #12
    lsr	r0, r0, #25
    cmp	r6, r0
    blt	.L_F_08060F3C_skip
    b	.L_F_08061382
.L_F_08060F3C_skip:
    ldr	r7, =card_number_to_id
    add	r5, r1, #0
.L_F_08060F3C_loop:
    mov	r0, r8
    mul	r0, r2
    add	r0, r6, r0
    ldr	r2, =UnkRam_02024B74 - PlayerDuelData
    add	r1, r1, r2
    add	r0, r0, r1
    ldrb	r4, [r0, #0]
    add	r0, r4, #0
    movs	r1, #4
    bl	F_0800E158
    lsl	r0, r0, #16
    cmp	r0, #0
    beq	.L_F_08060F3C_skip_2
    movs	r0, #1
    mov	r3, sl
    and	r0, r3
    cmp	r0, #0
    beq	.L_F_08060F3C_skip_2
    add	r0, r4, #0
    bl	RemoveCardFromEffectRegister
.L_F_08060F3C_skip_2:
    movs	r0, #127
    and	r0, r4
    lsl	r2, r0, #2
    add	r2, r2, r0
    lsl	r2, r2, #4
    movs	r0, #128
    and	r0, r4
    lsl	r0, r0, #16
    lsr	r0, r0, #23
    ldr	r1, =PLAYER_DUEL_DATA_SIZE
    mul	r0, r1
    add	r2, r2, r0
    add	r2, r2, r5
    ldrh	r2, [r2, #36]
    lsl	r0, r2, #17
    lsr	r0, r0, #16
    add	r0, r0, r7
    ldrh	r1, [r0, #0]
    ldr	r0, =CARD_POLYMERIZATION
    cmp	r1, r0
    beq	.L_F_08060F3C_skip_3
    add	r0, #30
    cmp	r1, r0
    bne	.L_F_08060F3C_skip_4
.L_F_08060F3C_skip_3:
    movs	r0, #2
    mov	r1, sl
    and	r0, r1
    cmp	r0, #0
    beq	.L_F_08060F3C_skip_4
    add	r0, r4, #0
    bl	RemoveCardFromEffectRegister
.L_F_08060F3C_skip_4:
    add	r6, #1
    ldr	r1, =PlayerDuelData
    ldr	r2, =PLAYER_DUEL_DATA_SIZE
    mov	r0, r8
    mul	r0, r2
    add	r0, r0, r1
    ldr	r0, [r0, #28]
    lsl	r0, r0, #12
    lsr	r0, r0, #25
    cmp	r6, r0
    blt	.L_F_08060F3C_loop
    b	.L_F_08061382
    .ltorg

.L_F_08060FF0:
    movs	r6, #0
    ldr	r1, =PlayerDuelData
    ldr	r3, =PLAYER_DUEL_DATA_SIZE
    mov	r0, r8
    mul	r0, r3
    add	r2, r0, r1
    ldrh	r4, [r2, #30]
    lsl	r0, r4, #21
    lsr	r0, r0, #25
    cmp	r6, r0
    blt	.L_F_08060FF0_skip
    b	.L_F_08061382
.L_F_08060FF0_skip:
    add	r7, r1, #0
    add	r5, r3, #0
    ldr	r0, =card_number_to_id
    mov	sl, r0
    mov	r9, r2
.L_F_08060FF0_loop:
    mov	r0, r8
    mul	r0, r5
    add	r0, r6, r0
    ldr	r2, =0x000029A4
    add	r1, r7, r2
    add	r0, r0, r1
    ldrb	r4, [r0, #0]
    movs	r0, #127
    and	r0, r4
    lsl	r1, r0, #2
    add	r1, r1, r0
    lsl	r1, r1, #4
    movs	r0, #128
    and	r0, r4
    lsl	r0, r0, #24
    lsr	r0, r0, #31
    mul	r0, r5
    add	r1, r1, r0
    add	r1, r1, r7
    ldrh	r1, [r1, #36]
    lsl	r0, r1, #17
    lsr	r0, r0, #16
    add	r0, sl
    ldrh	r1, [r0, #0]
    ldr	r0, =CARD_ELEMENTAL_HERO_THUNDER_GIANT
    cmp	r1, r0
    bgt	.L_F_08060FF0_skip_2
    sub	r0, #1
    cmp	r1, r0
    bge	.L_F_08060FF0_skip_3
    sub	r0, #31
    cmp	r1, r0
    bgt	.L_F_08060FF0_skip_4
    sub	r0, #3
    cmp	r1, r0
    blt	.L_F_08060FF0_skip_4
    b	.L_F_08060FF0_skip_3
    .ltorg
.L_F_08060FF0_skip_2:
    ldr	r0, =CARD_ELEMENTAL_HERO_BUBBLEMAN
    cmp	r1, r0
    beq	.L_F_08060FF0_skip_3
    add	r0, #74
    cmp	r1, r0
    bne	.L_F_08060FF0_skip_4
.L_F_08060FF0_skip_3:
    mov	r0, r8
    add	r1, r4, #0
    mov	r2, sp
    bl	BuildTargetListCondition
    cmp	r0, #0
    beq	.L_F_08060FF0_skip_4
    add	r0, r4, #0
    bl	F_0800B6E8
.L_F_08060FF0_skip_4:
    add	r6, #1
    mov	r3, r9
    ldrh	r3, [r3, #30]
    lsl	r0, r3, #21
    lsr	r0, r0, #25
    cmp	r6, r0
    blt	.L_F_08060FF0_loop
    b	.L_F_08061382
    .ltorg

.L_F_080610A4:
    movs	r6, #0
    ldr	r1, =PlayerDuelData
    ldr	r3, =PLAYER_DUEL_DATA_SIZE
    mov	r0, r8
    mul	r0, r3
    add	r2, r0, r1
    ldrh	r4, [r2, #30]
    lsl	r0, r4, #21
    lsr	r0, r0, #25
    cmp	r6, r0
    blt	.L_F_080610A4_skip
    b	.L_F_08061382
.L_F_080610A4_skip:
    add	r7, r1, #0
    add	r5, r3, #0
    mov	r9, r2
.L_F_080610A4_loop:
    mov	r0, r8
    mul	r0, r5
    add	r0, r6, r0
    ldr	r2, =0x000029A4
    add	r1, r7, r2
    add	r0, r0, r1
    ldrb	r4, [r0, #0]
    movs	r0, #127
    and	r0, r4
    lsl	r1, r0, #2
    add	r1, r1, r0
    lsl	r1, r1, #4
    movs	r0, #128
    and	r0, r4
    lsl	r0, r0, #24
    lsr	r0, r0, #31
    mul	r0, r5
    add	r1, r1, r0
    add	r1, r1, r7
    add	r1, #48
    ldrb	r1, [r1, #0]
    lsl	r0, r1, #27
    lsr	r0, r0, #27
    cmp	r0, #1
    bne	.L_F_080610A4_skip_2
    mov	r0, r8
    add	r1, r4, #0
    mov	r2, sp
    bl	BuildTargetListCondition
    cmp	r0, #0
    beq	.L_F_080610A4_skip_2
    add	r0, r4, #0
    bl	F_0800B6E8
.L_F_080610A4_skip_2:
    add	r6, #1
    mov	r3, r9
    ldrh	r3, [r3, #30]
    lsl	r0, r3, #21
    lsr	r0, r0, #25
    cmp	r6, r0
    blt	.L_F_080610A4_loop
    b	.L_F_08061382
    .ltorg

.L_F_08061124:
    movs	r6, #0
    ldr	r1, =PlayerDuelData
    ldr	r3, =PLAYER_DUEL_DATA_SIZE
    mov	r0, r8
    mul	r0, r3
    add	r2, r0, r1
    ldr	r0, [r2, #28]
    lsl	r0, r0, #12
    lsr	r0, r0, #25
    cmp	r6, r0
    blt	.L_F_08061124_skip
    b	.L_F_08061382
.L_F_08061124_skip:
    add	r7, r1, #0
    add	r5, r3, #0
    mov	r9, r2
.L_F_08061124_loop:
    mov	r0, r8
    mul	r0, r5
    add	r0, r6, r0
    ldr	r4, =0x00002924
    add	r1, r7, r4
    add	r0, r0, r1
    ldrb	r4, [r0, #0]
    movs	r1, #127
    and	r1, r4
    lsl	r0, r1, #2
    add	r0, r0, r1
    lsl	r0, r0, #4
    lsr	r1, r4, #7
    mul	r1, r5
    add	r0, r0, r1
    add	r2, r0, r7
    ldrh	r1, [r2, #36]
    lsl	r0, r1, #17
    lsr	r0, r0, #15
    ldr	r3, =card_stats
    add	r0, r0, r3
    ldr	r0, [r0, #0]
    movs	r1, #248
    lsl	r1, r1, #17
    and	r0, r1
    lsr	r0, r0, #20
    cmp	r0, #20
    bhi	.L_F_08061124_skip_2
    add	r0, r2, #0
    add	r0, #49
    ldrb	r0, [r0, #0]
    lsl	r0, r0, #28
    lsr	r0, r0, #28
    cmp	r0, #4
    bhi	.L_F_08061124_skip_2
    add	r0, r4, #0
    movs	r1, #5
    bl	F_0800DDC0
    lsl	r0, r0, #16
    cmp	r0, #0
    beq	.L_F_08061124_skip_2
    cmp	r4, sl
    beq	.L_F_08061124_skip_2
    add	r1, r4, #0
    mov	r0, r8
    bl	F_0805AC58
    lsl	r0, r0, #16
    cmp	r0, #0
    beq	.L_F_08061124_skip_2
    add	r0, r4, #0
    bl	RemoveCardFromEffectRegister
.L_F_08061124_skip_2:
    add	r6, #1
    mov	r4, r9
    ldr	r0, [r4, #28]
    lsl	r0, r0, #12
    lsr	r0, r0, #25
    cmp	r6, r0
    blt	.L_F_08061124_loop
    b	.L_F_08061382
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg

.L_F_080611D0:
    movs	r6, #0
    ldr	r3, =PlayerDuelData
    ldr	r7, =PLAYER_DUEL_DATA_SIZE
    mov	r0, r8
    mul	r0, r7
    add	r0, r0, r3
    ldrb	r5, [r0, #27]
    lsr	r2, r5, #7
    movs	r1, #63
    ldrb	r0, [r0, #28]
    and	r1, r0
    lsl	r1, r1, #1
    orr	r1, r2
    cmp	r6, r1
    blt	.L_F_080611D0_skip
    b	.L_F_08061382
.L_F_080611D0_skip:
    movs	r0, #128
    mov	r9, r0
    mov	r5, sl
    movs	r1, #127
    and	r5, r1
.L_F_080611D0_loop:
    mov	r0, r8
    mul	r0, r7
    add	r0, r6, r0
    ldr	r2, =UnkRam_02024A74 - PlayerDuelData
    add	r1, r3, r2
    add	r0, r0, r1
    ldrb	r4, [r0, #0]
    mov	r0, r8
    add	r1, r4, #0
    str	r3, [sp, #152]
    bl	F_0806DCC0
    ldr	r3, [sp, #152]
    cmp	r0, #0
    beq	.L_F_080611D0_skip_2
    lsl	r1, r5, #2
    add	r1, r1, r5
    lsl	r1, r1, #4
    mov	r0, sl
    mov	r2, r9
    and	r0, r2
    lsr	r0, r0, #7
    mul	r0, r7
    add	r1, r1, r0
    add	r1, r1, r3
    add	r1, #49
    ldrb	r1, [r1, #0]
    lsl	r1, r1, #28
    mov	ip, r1
    add	r0, r4, #0
    movs	r1, #127
    and	r0, r1
    lsl	r1, r0, #2
    add	r1, r1, r0
    lsl	r1, r1, #4
    add	r0, r4, #0
    and	r0, r2
    asr	r0, r0, #7
    mul	r0, r7
    add	r1, r1, r0
    add	r1, r1, r3
    add	r1, #49
    ldrb	r1, [r1, #0]
    lsl	r0, r1, #28
    cmp	ip, r0
    bne	.L_F_080611D0_skip_2
    add	r0, r4, #0
    bl	RemoveCardFromEffectRegister
.L_F_080611D0_skip_2:
    add	r6, #1
    ldr	r3, =PlayerDuelData
    ldr	r7, =PLAYER_DUEL_DATA_SIZE
    mov	r0, r8
    mul	r0, r7
    add	r0, r0, r3
    ldrb	r4, [r0, #27]
    lsr	r2, r4, #7
    movs	r1, #63
    ldrb	r0, [r0, #28]
    and	r1, r0
    lsl	r1, r1, #1
    orr	r1, r2
    cmp	r6, r1
    blt	.L_F_080611D0_loop
    b	.L_F_08061382
    .ltorg

.L_F_08061288:
    movs	r6, #0
    ldr	r1, =PlayerDuelData
    ldr	r3, =PLAYER_DUEL_DATA_SIZE
    mov	r0, r8
    mul	r0, r3
    add	r2, r0, r1
    ldrh	r5, [r2, #28]
    lsl	r0, r5, #19
    lsr	r0, r0, #25
    cmp	r6, r0
    bge	.L_F_08061382
    mov	r9, r1
    add	r7, r3, #0
    mov	sl, r2
.L_F_08061288_loop:
    mov	r0, r8
    mul	r0, r7
    add	r0, r6, r0
    ldr	r1, =UnkRam_02024AF4 - PlayerDuelData
    add	r1, r9
    add	r0, r0, r1
    ldrb	r5, [r0, #0]
    movs	r0, #127
    and	r0, r5
    lsl	r1, r0, #2
    add	r1, r1, r0
    lsl	r1, r1, #4
    movs	r0, #128
    and	r0, r5
    lsl	r0, r0, #16
    lsr	r0, r0, #23
    mul	r0, r7
    add	r1, r1, r0
    mov	r0, r9
    add	r4, r1, r0
    ldrh	r1, [r4, #36]
    lsl	r0, r1, #17
    lsr	r2, r0, #17
    ldr	r1, =card_stats
    lsl	r0, r2, #2
    add	r0, r0, r1
    ldr	r1, [r0, #0]
    movs	r0, #248
    lsl	r0, r0, #17
    and	r0, r1
    lsr	r0, r0, #20
    cmp	r0, #15
    bne	.L_F_08061288_skip
    lsr	r0, r1, #29
    cmp	r0, #5
    bne	.L_F_08061288_skip
    lsl	r0, r1, #14
    lsr	r0, r0, #23
    lsl	r1, r0, #2
    add	r1, r1, r0
    ldr	r0, =0x000002EE
    cmp	r1, r0
    bgt	.L_F_08061288_skip
    add	r0, r2, #0
    bl	F_080DD328
    cmp	r0, #0
    bne	.L_F_08061288_skip
    ldr	r1, =card_number_to_id
    ldrh	r4, [r4, #36]
    lsl	r0, r4, #17
    lsr	r0, r0, #16
    add	r0, r0, r1
    ldrh	r1, [r0, #0]
    ldr	r0, =CARD_MEGAROCK_DRAGON
    cmp	r1, r0
    beq	.L_F_08061288_skip
    cmp	r1, r0
    bgt	.L_F_08061288_skip_2
    ldr	r0, =CARD_ORD_5716
    cmp	r1, r0
    beq	.L_F_08061288_skip
    cmp	r1, r0
    bgt	.L_F_08061288_skip_3
    ldr	r0, =0x000014FC
    b	.L_F_08061288_skip_4
    .ltorg
.L_F_08061288_skip_3:
    ldr	r0, =0x000016CA
    b	.L_F_08061288_skip_4
    .ltorg
.L_F_08061288_skip_2:
    ldr	r0, =CARD_UFOROID_FIGHTER
    cmp	r1, r0
    beq	.L_F_08061288_skip
    cmp	r1, r0
    bgt	.L_F_08061288_skip_5
    sub	r0, #54
    b	.L_F_08061288_skip_4
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_F_08061288_skip_5:
    ldr	r0, =0x0000191B
.L_F_08061288_skip_4:
    cmp	r1, r0
    beq	.L_F_08061288_skip
    add	r0, r5, #0
    bl	RemoveCardFromEffectRegister
.L_F_08061288_skip:
    add	r6, #1
    mov	r2, sl
    ldrh	r2, [r2, #28]
    lsl	r0, r2, #19
    lsr	r0, r0, #25
    cmp	r6, r0
    blt	.L_F_08061288_loop
.L_F_08061382:
    bl	F_0800B858
    cmp	r0, #0
    bne	.L_F_08061288_skip_6
    movs	r0, #0
    b	.L_F_0806148A
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_F_08061288_skip_6:
    ldr	r1, =0x000012BE
    mov	r0, r8
    movs	r2, #255
    bl	F_08010CAC
    lsl	r0, r0, #16
    lsr	r1, r0, #16
    movs	r0, #0
    cmp	r0, #0
    bne	.L_F_08061288_skip_7
    cmp	r1, #0
    bne	.L_F_08061288_skip_8
.L_F_08061288_skip_7:
    ldr	r3, [sp, #128]
    cmp	r3, #0
    bne	.L_F_08061288_skip_8
    movs	r6, #0
    ldr	r5, =PlayerDuelData
    b	.L_F_08061288_skip_9
    .ltorg
.L_F_08061288_loop_2:
    add	r0, r6, #0
    bl	F_0800B86C
    add	r4, r0, #0
    movs	r0, #127
    and	r0, r4
    lsl	r1, r0, #2
    add	r1, r1, r0
    lsl	r1, r1, #4
    movs	r0, #128
    and	r0, r4
    asr	r0, r0, #7
    ldr	r2, =PLAYER_DUEL_DATA_SIZE
    mul	r0, r2
    add	r1, r1, r0
    add	r1, r1, r5
    ldrh	r1, [r1, #36]
    lsl	r0, r1, #17
    lsr	r0, r0, #17
    bl	F_080DCDC0
    cmp	r0, #2
    bgt	.L_F_08061288_skip_10
    cmp	r0, #1
    blt	.L_F_08061288_skip_10
    add	r0, r4, #0
    bl	F_0800B7FC
    b	.L_F_08061288_skip_9
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_F_08061288_skip_10:
    add	r6, #1
.L_F_08061288_skip_9:
    bl	F_0800B858
    cmp	r6, r0
    blt	.L_F_08061288_loop_2
.L_F_08061288_skip_8:
    ldr	r4, [sp, #132]
    cmp	r4, #0
    beq	.L_F_08061486
    movs	r6, #0
    ldr	r5, =card_number_to_id
    ldr	r4, =PlayerDuelData
    b	.L_F_08061288_skip_11
    .ltorg
.L_F_08061288_loop_3:
    add	r0, r6, #0
    bl	F_0800B86C
    add	r3, r0, #0
    movs	r0, #127
    and	r0, r3
    lsl	r1, r0, #2
    add	r1, r1, r0
    lsl	r1, r1, #4
    movs	r0, #128
    and	r0, r3
    asr	r0, r0, #7
    ldr	r2, =PLAYER_DUEL_DATA_SIZE
    mul	r0, r2
    add	r1, r1, r0
    add	r1, r1, r4
    ldrh	r1, [r1, #36]
    lsl	r0, r1, #17
    lsr	r0, r0, #16
    add	r0, r0, r5
    ldrh	r1, [r0, #0]
    ldr	r0, =CARD_XYZ_DRAGON_CANNON
    cmp	r1, r0
    beq	.L_F_08061288_skip_12
    cmp	r1, r0
    bgt	.L_F_08061288_skip_13
    sub	r0, #3
    cmp	r1, r0
    beq	.L_F_08061288_skip_12
    b	.L_F_08061288_skip_14
    .ltorg
.L_F_08061288_skip_13:
    ldr	r0, =CARD_YZ_TANK_DRAGON
    cmp	r1, r0
    bgt	.L_F_08061288_skip_14
    sub	r0, #1
    cmp	r1, r0
    blt	.L_F_08061288_skip_14
.L_F_08061288_skip_12:
    add	r0, r3, #0
    bl	F_0800B7FC
    b	.L_F_08061288_skip_11
    .ltorg
.L_F_08061288_skip_14:
    add	r6, #1
.L_F_08061288_skip_11:
    bl	F_0800B858
    cmp	r6, r0
    blt	.L_F_08061288_loop_3
.L_F_08061486:
    bl	F_0800B858
.L_F_0806148A:
    add	sp, #156
    pop	{r3, r4, r5}
    mov	r8, r3
    mov	r9, r4
    mov	sl, r5
    pop	{r4, r5, r6, r7}
    pop	{r1}
    bx	r1
    .hword 0x0000   @ pad to 4-byte boundary
