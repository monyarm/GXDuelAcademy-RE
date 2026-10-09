.file "_F_0805AEB0.S"
.thumb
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
    ldr	r0, =0x000015B6
    cmp	r4, r0
    bne	.L_skip
    bl	F_0805E17C
.L_skip:
    cmp	r4, r0
    ble	.L_skip_2
    b	.L_skip_3
.L_skip_2:
    ldr	r0, =0x00001379
    cmp	r4, r0
    bne	.L_skip_4
    bl	F_0805C4D8
.L_skip_4:
    cmp	r4, r0
    ble	.L_skip_5
    b	.L_skip_6
.L_skip_5:
    sub	r0, #118
    cmp	r4, r0
    bne	.L_skip_7
    bl	F_0805C178
.L_skip_7:
    cmp	r4, r0
    ble	.L_skip_8
    b	.L_skip_9
.L_skip_8:
    ldr	r0, =0x000011E4
    cmp	r4, r0
    bne	.L_skip_10
    bl	F_0805BF28
.L_skip_10:
    cmp	r4, r0
    bgt	.L_skip_11
    sub	r0, #172
    cmp	r4, r0
    bne	.L_skip_12
    bl	F_0805BBA8
.L_skip_12:
    cmp	r4, r0
    bgt	.L_skip_13
    ldr	r0, =0x00000FD6
    cmp	r4, r0
    bne	.L_skip_14
    bl	F_0805B7D8
.L_skip_14:
    cmp	r4, r0
    bgt	.L_skip_15
    sub	r0, #32
    cmp	r4, r0
    bne	.L_skip_16
    bl	F_0805BAA8
.L_skip_16:
    bl	F_08061382
    .ltorg
.L_skip_15:
    ldr	r0, =0x0000100C
    cmp	r4, r0
    bne	.L_skip_17
    bl	F_0805B8CC
.L_skip_17:
    add	r0, #216
    cmp	r4, r0
    bne	.L_skip_18
    bl	F_0805B954
.L_skip_18:
    bl	F_08061382
    .ltorg
.L_skip_13:
    ldr	r0, =0x0000114F
    cmp	r4, r0
    bne	.L_skip_19
    bl	F_0805BD84
.L_skip_19:
    cmp	r4, r0
    bgt	.L_skip_20
    sub	r0, #5
    cmp	r4, r0
    bne	.L_skip_21
    bl	F_0805BCAC
.L_skip_21:
    bl	F_08061382
    .ltorg
.L_skip_20:
    ldr	r0, =0x00001152
    cmp	r4, r0
    bne	.L_skip_22
    bl	F_0805BE08
.L_skip_22:
    add	r0, #78
    cmp	r4, r0
    bne	.L_skip_23
    bl	F_0805BC34
.L_skip_23:
    bl	F_08061382
    .ltorg
.L_skip_11:
    ldr	r0, =0x000012DE
    cmp	r4, r0
    bne	.L_skip_24
    bl	F_0805CE10
.L_skip_24:
    cmp	r4, r0
    bgt	.L_skip_25
    sub	r0, #74
    cmp	r4, r0
    bne	.L_skip_26
    bl	F_0805CF24
.L_skip_26:
    cmp	r4, r0
    bgt	.L_skip_27
    sub	r0, #1
    cmp	r4, r0
    bne	.L_skip_28
    bl	F_0805CEA0
.L_skip_28:
    bl	F_08061382
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_27:
    ldr	r0, =0x000012A4
    cmp	r4, r0
    bne	.L_skip_29
    bl	F_0805C008
.L_skip_29:
    add	r0, #38
    cmp	r4, r0
    bne	.L_skip_30
    bl	F_0805C0E0
.L_skip_30:
    bl	F_08061382
    .ltorg
.L_skip_25:
    ldr	r0, =0x000012EA
    cmp	r4, r0
    bne	.L_skip_31
    bl	F_0805C204
.L_skip_31:
    cmp	r4, r0
    bgt	.L_skip_32
    sub	r0, #5
    cmp	r4, r0
    bne	.L_skip_33
    bl	F_0805C178
.L_skip_33:
    bl	F_08061382
    .ltorg
.L_skip_32:
    ldr	r0, =0x000012ED
    cmp	r4, r0
    bne	.L_skip_34
    bl	F_0805C2A4
.L_skip_34:
    add	r0, #12
    cmp	r4, r0
    bne	.L_skip_35
    bl	F_0805C334
.L_skip_35:
    bl	F_08061382
    .ltorg
.L_skip_9:
    ldr	r0, =0x0000133B
    cmp	r4, r0
    bne	.L_skip_36
    bl	F_0805CA7C
.L_skip_36:
    cmp	r4, r0
    bgt	.L_skip_37
    sub	r0, #8
    cmp	r4, r0
    bne	.L_skip_38
    bl	F_0805C564
.L_skip_38:
    cmp	r4, r0
    bgt	.L_skip_39
    sub	r0, #15
    cmp	r4, r0
    bne	.L_skip_40
    bl	F_0805CFB0
.L_skip_40:
    cmp	r4, r0
    bgt	.L_skip_41
    sub	r0, #28
    cmp	r4, r0
    bne	.L_skip_42
    bl	F_0805C3BC
.L_skip_42:
    bl	F_08061382
    .ltorg
.L_skip_41:
    ldr	r0, =0x0000132B
    cmp	r4, r0
    bne	.L_skip_43
    bl	F_0805CFB0
.L_skip_43:
    add	r0, #4
    cmp	r4, r0
    bne	.L_skip_44
    bl	F_0805C448
.L_skip_44:
    bl	F_08061382
    .ltorg
.L_skip_39:
    ldr	r0, =0x00001335
    cmp	r4, r0
    bne	.L_skip_45
    bl	F_0805C564
.L_skip_45:
    cmp	r4, r0
    bge	.L_skip_46
    bl	F_0805C844
.L_skip_46:
    add	r0, #4
    cmp	r4, r0
    bge	.L_skip_47
    bl	F_08061382
.L_skip_47:
    bl	F_0805C8D4
    .ltorg
.L_skip_37:
    ldr	r0, =0x00001342
    cmp	r4, r0
    bne	.L_skip_48
    bl	F_0805C564
.L_skip_48:
    cmp	r4, r0
    bgt	.L_skip_49
    sub	r0, #3
    cmp	r4, r0
    bgt	.L_skip_50
    sub	r0, #1
    cmp	r4, r0
    blt	.L_skip_51
    bl	F_0805C564
.L_skip_51:
    sub	r0, #2
    cmp	r4, r0
    bne	.L_skip_52
    bl	F_0805C564
.L_skip_52:
    bl	F_08061382
    .ltorg
.L_skip_50:
    ldr	r0, =0x00001341
    cmp	r4, r0
    bne	.L_skip_53
    bl	F_0805C954
.L_skip_53:
    bl	F_08061382
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_49:
    ldr	r0, =0x00001366
    cmp	r4, r0
    bgt	.L_skip_54
    sub	r0, #1
    cmp	r4, r0
    blt	.L_skip_55
    bl	F_0805C9E4
.L_skip_55:
    sub	r0, #12
    cmp	r4, r0
    bne	.L_skip_56
    bl	F_0805CB14
.L_skip_56:
    bl	F_08061382
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_54:
    ldr	r0, =0x0000136A
    cmp	r4, r0
    bne	.L_skip_57
    bl	F_0805C8D4
.L_skip_57:
    bl	F_08061382
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_6:
    ldr	r0, =0x0000149C
    cmp	r4, r0
    bne	.L_skip_58
    bl	F_0805C178
.L_skip_58:
    cmp	r4, r0
    ble	.L_skip_59
    b	.L_skip_60
.L_skip_59:
    sub	r0, #45
    cmp	r4, r0
    bne	.L_skip_61
    bl	F_0805D6E8
.L_skip_61:
    cmp	r4, r0
    bgt	.L_skip_62
    sub	r0, #100
    cmp	r4, r0
    bne	.L_skip_63
    bl	F_0805D0F0
.L_skip_63:
    cmp	r4, r0
    bgt	.L_skip_64
    sub	r0, #142
    cmp	r4, r0
    bne	.L_skip_65
    bl	F_0805C9E4
.L_skip_65:
    cmp	r4, r0
    bgt	.L_skip_66
    sub	r0, #1
    cmp	r4, r0
    bne	.L_skip_67
    bl	F_0805D014
.L_skip_67:
    bl	F_08061382
    .ltorg
.L_skip_66:
    ldr	r0, =0x0000139D
    cmp	r4, r0
    bne	.L_skip_68
    bl	F_0805CBBC
.L_skip_68:
    add	r0, #88
    cmp	r4, r0
    bne	.L_skip_69
    bl	F_0805D190
.L_skip_69:
    bl	F_08061382
    .ltorg
.L_skip_64:
    ldr	r0, =0x00001466
    cmp	r4, r0
    bne	.L_skip_70
    bl	F_0805D3F0
.L_skip_70:
    cmp	r4, r0
    bgt	.L_skip_71
    sub	r0, #20
    cmp	r4, r0
    bne	.L_skip_72
    bl	F_0805D240
.L_skip_72:
    bl	F_08061382
    .ltorg
.L_skip_71:
    ldr	r0, =0x00001468
    cmp	r4, r0
    bne	.L_skip_73
    bl	F_0805D5F0
.L_skip_73:
    add	r0, #6
    cmp	r4, r0
    bne	.L_skip_74
    bl	F_0805CC60
.L_skip_74:
    bl	F_08061382
    .ltorg
.L_skip_62:
    ldr	r0, =0x00001487
    cmp	r4, r0
    bgt	.L_skip_75
    sub	r0, #4
    cmp	r4, r0
    blt	.L_skip_76
    bl	F_0805D478
.L_skip_76:
    sub	r0, #3
    cmp	r4, r0
    bne	.L_skip_77
    bl	F_0805D2D8
.L_skip_77:
    cmp	r4, r0
    bgt	.L_skip_78
    sub	r0, #12
    cmp	r4, r0
    bne	.L_skip_79
    bl	F_0805D950
.L_skip_79:
    bl	F_08061382
    .ltorg
.L_skip_78:
    ldr	r0, =0x00001481
    cmp	r4, r0
    bne	.L_skip_80
    bl	F_0805BCAC
.L_skip_80:
    add	r0, #1
    cmp	r4, r0
    bne	.L_skip_81
    bl	F_0805D364
.L_skip_81:
    bl	F_08061382
    .ltorg
.L_skip_75:
    ldr	r0, =0x0000148B
    cmp	r4, r0
    bne	.L_skip_82
    bl	F_0805D50C
.L_skip_82:
    cmp	r4, r0
    bgt	.L_skip_83
    sub	r0, #3
    cmp	r4, r0
    bne	.L_skip_84
    bl	F_0805C9E4
.L_skip_84:
    bl	F_08061382
    .ltorg
.L_skip_83:
    ldr	r0, =0x00001490
    cmp	r4, r0
    bne	.L_skip_85
    bl	F_0805D568
.L_skip_85:
    bl	F_08061382
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_60:
    ldr	r0, =0x00001515
    cmp	r4, r0
    bne	.L_skip_86
    bl	F_0805DC62
.L_skip_86:
    cmp	r4, r0
    bgt	.L_skip_87
    sub	r0, #56
    cmp	r4, r0
    bne	.L_skip_88
    bl	F_0805C8D4
.L_skip_88:
    cmp	r4, r0
    bgt	.L_skip_89
    sub	r0, #35
    cmp	r4, r0
    bne	.L_skip_90
    bl	F_0805DA78
.L_skip_90:
    cmp	r4, r0
    bgt	.L_skip_91
    sub	r0, #28
    cmp	r4, r0
    bne	.L_skip_92
    bl	F_0805D9D8
.L_skip_92:
    bl	F_08061382
    .ltorg
.L_skip_91:
    ldr	r0, =0x000014D0
    cmp	r4, r0
    bne	.L_skip_93
    bl	F_0805CCE8
.L_skip_93:
    add	r0, #2
    cmp	r4, r0
    bne	.L_skip_94
    bl	F_0805CD7C
.L_skip_94:
    bl	F_08061382
    .ltorg
.L_skip_89:
    ldr	r0, =0x000014EA
    cmp	r4, r0
    bne	.L_skip_95
    bl	F_0805BE08
.L_skip_95:
    cmp	r4, r0
    bgt	.L_skip_96
    sub	r0, #3
    cmp	r4, r0
    bne	.L_skip_97
    bl	F_0805DAF8
.L_skip_97:
    bl	F_08061382
    .ltorg
.L_skip_96:
    ldr	r0, =0x000014EF
    cmp	r4, r0
    bne	.L_skip_98
    bl	F_0805DB4C
.L_skip_98:
    add	r0, #7
    cmp	r4, r0
    bne	.L_skip_99
    bl	F_0805DB9C
.L_skip_99:
    bl	F_08061382
    .ltorg
.L_skip_87:
    ldr	r0, =0x00001585
    cmp	r4, r0
    bne	.L_skip_100
    bl	F_0805DEC8
.L_skip_100:
    cmp	r4, r0
    bgt	.L_skip_101
    sub	r0, #84
    cmp	r4, r0
    bne	.L_skip_102
    bl	F_0805DCB4
.L_skip_102:
    cmp	r4, r0
    bgt	.L_skip_103
    sub	r0, #2
    cmp	r4, r0
    bne	.L_skip_104
    bl	F_0805C758
.L_skip_104:
    bl	F_08061382
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_103:
    ldr	r0, =0x00001562
    cmp	r4, r0
    bne	.L_skip_105
    bl	F_0805DD3C
.L_skip_105:
    add	r0, #16
    cmp	r4, r0
    bne	.L_skip_106
    bl	F_0805DE10
.L_skip_106:
    bl	F_08061382
    .ltorg
.L_skip_101:
    ldr	r0, =0x000015A3
    cmp	r4, r0
    bne	.L_skip_107
    bl	F_0805E000
.L_skip_107:
    cmp	r4, r0
    bgt	.L_skip_108
    sub	r0, #2
    cmp	r4, r0
    bne	.L_skip_109
    bl	F_0805DF70
.L_skip_109:
    bl	F_08061382
    .ltorg
.L_skip_108:
    ldr	r0, =0x000015B1
    cmp	r4, r0
    bne	.L_skip_110
    bl	F_0805E0FC
.L_skip_110:
    add	r0, #3
    cmp	r4, r0
    bne	.L_skip_111
    bl	F_0805E0FC
.L_skip_111:
    bl	F_08061382
    .ltorg
.L_skip_3:
    ldr	r0, =0x000017A2
    cmp	r4, r0
    bne	.L_skip_112
    bl	F_0805FA04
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
    bl	F_0805D478
.L_skip_117:
    sub	r0, #172
    cmp	r4, r0
    bne	.L_skip_118
    bl	F_0805E794
.L_skip_118:
    cmp	r4, r0
    bgt	.L_skip_119
    sub	r0, #31
    cmp	r4, r0
    bgt	.L_skip_120
    sub	r0, #1
    cmp	r4, r0
    blt	.L_skip_121
    bl	F_0805E0FC
.L_skip_121:
    sub	r0, #37
    cmp	r4, r0
    bne	.L_skip_122
    bl	F_0805E28C
.L_skip_122:
    cmp	r4, r0
    bgt	.L_skip_123
    sub	r0, #4
    cmp	r4, r0
    bne	.L_skip_124
    bl	F_0805E1FC
.L_skip_124:
    bl	F_08061382
    .ltorg
.L_skip_123:
    movs	r0, #175
    lsl	r0, r0, #5
    cmp	r4, r0
    bne	.L_skip_125
    bl	F_0805E31C
.L_skip_125:
    add	r0, #6
    cmp	r4, r0
    bne	.L_skip_126
    bl	F_0805E414
.L_skip_126:
    bl	F_08061382
.L_skip_120:
    ldr	r0, =0x00001610
    cmp	r4, r0
    bge	.L_skip_127
    bl	F_08061382
.L_skip_127:
    add	r0, #1
    cmp	r4, r0
    bgt	.L_skip_128
    bl	F_0805E4B0
.L_skip_128:
    add	r0, #1
    cmp	r4, r0
    bne	.L_skip_129
    bl	F_0805E700
.L_skip_129:
    bl	F_08061382
    .ltorg
.L_skip_119:
    ldr	r0, =0x0000167D
    cmp	r4, r0
    bne	.L_skip_130
    bl	F_0805EB0C
.L_skip_130:
    cmp	r4, r0
    bgt	.L_skip_131
    sub	r0, #77
    cmp	r4, r0
    bne	.L_skip_132
    bl	F_0805BE90
.L_skip_132:
    cmp	r4, r0
    bgt	.L_skip_133
    sub	r0, #7
    cmp	r4, r0
    bne	.L_skip_134
    bl	F_0805E878
.L_skip_134:
    bl	F_08061382
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_133:
    ldr	r0, =0x00001631
    cmp	r4, r0
    bne	.L_skip_135
    bl	F_0805E968
.L_skip_135:
    add	r0, #17
    cmp	r4, r0
    bne	.L_skip_136
    bl	F_0805EA08
.L_skip_136:
    bl	F_08061382
    .ltorg
.L_skip_131:
    ldr	r0, =0x00001689
    cmp	r4, r0
    bne	.L_skip_137
    bl	F_0805ED90
.L_skip_137:
    cmp	r4, r0
    bgt	.L_skip_138
    sub	r0, #11
    cmp	r4, r0
    bne	.L_skip_139
    bl	F_0805EC7C
.L_skip_139:
    bl	F_08061382
    .ltorg
.L_skip_138:
    ldr	r0, =0x000016A8
    cmp	r4, r0
    bne	.L_skip_140
    bl	F_0805EE1C
.L_skip_140:
    add	r0, #26
    cmp	r4, r0
    bne	.L_skip_141
    bl	F_0805EEB8
.L_skip_141:
    bl	F_08061382
    .ltorg
.L_skip_116:
    ldr	r0, =0x00001713
    cmp	r4, r0
    bne	.L_skip_142
    bl	F_0805F270
.L_skip_142:
    cmp	r4, r0
    bgt	.L_skip_143
    sub	r0, #59
    cmp	r4, r0
    bne	.L_skip_144
    bl	F_0805F034
.L_skip_144:
    cmp	r4, r0
    bgt	.L_skip_145
    sub	r0, #3
    cmp	r4, r0
    bne	.L_skip_146
    bl	F_0805EF48
.L_skip_146:
    cmp	r4, r0
    bgt	.L_skip_147
    sub	r0, #10
    b	.L_skip_148
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_147:
    ldr	r0, =0x000016D6
    cmp	r4, r0
    bne	.L_skip_149
    bl	F_0805EFC0
.L_skip_149:
    bl	F_08061382
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_145:
    ldr	r0, =0x000016F6
    cmp	r4, r0
    bne	.L_skip_150
    bl	F_0805F0E4
.L_skip_150:
    cmp	r4, r0
    bgt	.L_skip_151
    sub	r0, #18
.L_skip_148:
    cmp	r4, r0
    bne	.L_skip_152
    bl	F_0805D478
.L_skip_152:
    bl	F_08061382
    .ltorg
.L_skip_151:
    ldr	r0, =0x000016F8
    cmp	r4, r0
    bne	.L_skip_153
    bl	F_0805BE08
.L_skip_153:
    add	r0, #20
    cmp	r4, r0
    bne	.L_skip_154
    bl	F_0805F1B0
.L_skip_154:
    bl	F_08061382
    .ltorg
.L_skip_143:
    ldr	r0, =0x00001769
    cmp	r4, r0
    bne	.L_skip_155
    bl	F_0805F6F8
.L_skip_155:
    cmp	r4, r0
    bgt	.L_skip_156
    sub	r0, #84
    cmp	r4, r0
    bne	.L_skip_157
    bl	F_0805F480
.L_skip_157:
    cmp	r4, r0
    bge	.L_skip_158
    bl	F_0805F3E0
.L_skip_158:
    add	r0, #79
    cmp	r4, r0
    bne	.L_skip_159
    bl	F_0805F518
.L_skip_159:
    add	r0, #4
    cmp	r4, r0
    bne	.L_skip_160
    bl	F_0805F5A0
.L_skip_160:
    bl	F_08061382
    .ltorg
.L_skip_156:
    ldr	r0, =0x0000178A
    cmp	r4, r0
    bne	.L_skip_161
    bl	F_0805F83C
.L_skip_161:
    cmp	r4, r0
    bgt	.L_skip_162
    sub	r0, #2
    cmp	r4, r0
    bne	.L_skip_163
    bl	F_0805F7A0
.L_skip_163:
    bl	F_08061382
    .ltorg
.L_skip_162:
    ldr	r0, =0x0000178C
    cmp	r4, r0
    bne	.L_skip_164
    bl	F_0805F8C0
.L_skip_164:
    add	r0, #9
    cmp	r4, r0
    bne	.L_skip_165
    bl	F_0805F954
.L_skip_165:
    bl	F_08061382
    .ltorg
.L_skip_114:
    ldr	r0, =0x00001881
    cmp	r4, r0
    bne	.L_skip_166
    bl	F_08060554
.L_skip_166:
    cmp	r4, r0
    ble	.L_skip_167
    b	.L_skip_168
.L_skip_167:
    sub	r0, #122
    cmp	r4, r0
    bne	.L_skip_169
    bl	F_080601E8
.L_skip_169:
    cmp	r4, r0
    bgt	.L_skip_170
    sub	r0, #50
    cmp	r4, r0
    bne	.L_skip_171
    bl	F_0805FE04
.L_skip_171:
    cmp	r4, r0
    bgt	.L_skip_172
    sub	r0, #30
    cmp	r4, r0
    bne	.L_skip_173
    bl	F_0805FB70
.L_skip_173:
    cmp	r4, r0
    bgt	.L_skip_174
    sub	r0, #8
    cmp	r4, r0
    bne	.L_skip_175
    bl	F_0805FA78
.L_skip_175:
    bl	F_08061382
    .ltorg
.L_skip_174:
    ldr	r0, =0x000017C5
    cmp	r4, r0
    bne	.L_skip_176
    bl	F_0805FC00
.L_skip_176:
    add	r0, #4
    cmp	r4, r0
    bne	.L_skip_177
    bl	F_0805FD00
.L_skip_177:
    bl	F_08061382
    .ltorg
.L_skip_172:
    ldr	r0, =0x000017E6
    cmp	r4, r0
    bne	.L_skip_178
    bl	F_0806000C
.L_skip_178:
    cmp	r4, r0
    bgt	.L_skip_179
    sub	r0, #1
    cmp	r4, r0
    bne	.L_skip_180
    bl	F_0805FF08
.L_skip_180:
    bl	F_08061382
    .ltorg
.L_skip_179:
    ldr	r0, =0x000017F1
    cmp	r4, r0
    bne	.L_skip_181
    bl	F_0805FB70
.L_skip_181:
    add	r0, #6
    cmp	r4, r0
    bne	.L_skip_182
    bl	F_08060110
.L_skip_182:
    bl	F_08061382
    .ltorg
.L_skip_170:
    ldr	r0, =0x00001845
    cmp	r4, r0
    bne	.L_skip_183
    bl	F_08060260
.L_skip_183:
    cmp	r4, r0
    bgt	.L_skip_184
    sub	r0, #37
    cmp	r4, r0
    bne	.L_skip_185
    bl	F_0805C9E4
.L_skip_185:
    cmp	r4, r0
    bgt	.L_skip_186
    sub	r0, #20
    cmp	r4, r0
    ble	.L_skip_187
    bl	F_08061382
.L_skip_187:
    sub	r0, #1
    cmp	r4, r0
    bge	.L_skip_188
    bl	F_08061382
.L_skip_188:
    bl	F_080601E8
    .ltorg
.L_skip_186:
    ldr	r0, =0x0000183C
    cmp	r4, r0
    bne	.L_skip_189
    bl	F_0805D2D8
.L_skip_189:
    bl	F_08061382
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_184:
    ldr	r0, =0x0000187A
    cmp	r4, r0
    bne	.L_skip_190
    bl	F_08060388
.L_skip_190:
    cmp	r4, r0
    bgt	.L_skip_191
    sub	r0, #19
    cmp	r4, r0
    bne	.L_skip_192
    bl	F_08060300
.L_skip_192:
    bl	F_08061382
    .ltorg
.L_skip_191:
    ldr	r0, =0x0000187E
    cmp	r4, r0
    bne	.L_skip_193
    bl	F_080603D4
.L_skip_193:
    add	r0, #2
    cmp	r4, r0
    bne	.L_skip_194
    bl	F_080604CC
.L_skip_194:
    bl	F_08061382
    .ltorg
.L_skip_168:
    ldr	r0, =0x00001908
    cmp	r4, r0
    bne	.L_skip_195
    bl	F_08060D04
.L_skip_195:
    cmp	r4, r0
    bgt	.L_skip_196
    sub	r0, #46
    cmp	r4, r0
    bne	.L_skip_197
    bl	F_08060914
.L_skip_197:
    cmp	r4, r0
    bgt	.L_skip_198
    sub	r0, #21
    cmp	r4, r0
    bne	.L_skip_199
    bl	F_0806064C
.L_skip_199:
    cmp	r4, r0
    bgt	.L_skip_200
    sub	r0, #17
    cmp	r4, r0
    bne	.L_skip_201
    bl	F_080605DC
.L_skip_201:
    bl	F_08061382
    .ltorg
.L_skip_200:
    ldr	r0, =0x000018CC
    cmp	r4, r0
    bne	.L_skip_202
    bl	F_080606E4
.L_skip_202:
    add	r0, #8
    cmp	r4, r0
    bne	.L_skip_203
    bl	F_08060770
.L_skip_203:
    bl	F_08061382
    .ltorg
.L_skip_198:
    ldr	r0, =0x000018F7
    cmp	r4, r0
    bne	.L_skip_204
    bl	F_08060AA0
.L_skip_204:
    cmp	r4, r0
    bgt	.L_skip_205
    sub	r0, #3
    cmp	r4, r0
    bne	.L_skip_206
    bl	F_0806099C
.L_skip_206:
    bl	F_08061382
    .ltorg
.L_skip_205:
    ldr	r0, =0x000018FE
    cmp	r4, r0
    bne	.L_skip_207
    bl	F_08060B80
.L_skip_207:
    add	r0, #9
    cmp	r4, r0
    bne	.L_skip_208
    bl	F_08060C04
.L_skip_208:
    bl	F_08061382
    .ltorg
.L_skip_196:
    movs	r0, #201
    lsl	r0, r0, #5
    cmp	r4, r0
    bne	.L_skip_209
    bl	F_08060FF0
.L_skip_209:
    cmp	r4, r0
    bgt	.L_skip_210
    sub	r0, #7
    cmp	r4, r0
    bne	.L_skip_211
    bl	F_08060EB8
.L_skip_211:
    cmp	r4, r0
    bgt	.L_skip_212
    sub	r0, #1
    cmp	r4, r0
    bne	.L_skip_213
    bl	F_08060DB8
.L_skip_213:
    bl	F_08061382
.L_skip_212:
    ldr	r0, =0x0000191E
    cmp	r4, r0
    bne	.L_skip_214
    bl	F_0805F034
.L_skip_214:
    add	r0, #1
    cmp	r4, r0
    bne	.L_skip_215
    bl	F_08060F3C
.L_skip_215:
    bl	F_08061382
    .ltorg
.L_skip_210:
    ldr	r0, =0x00001928
    cmp	r4, r0
    bne	.L_skip_216
    bl	F_0805CFB0
.L_skip_216:
    cmp	r4, r0
    bgt	.L_skip_217
    sub	r0, #7
    cmp	r4, r0
    bne	.L_skip_218
    bl	F_080610A4
.L_skip_218:
    add	r0, #6
    cmp	r4, r0
    bne	.L_skip_219
    bl	F_08061124
.L_skip_219:
    bl	F_08061382
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_217:
    ldr	r0, =0x0000192B
    cmp	r4, r0
    bne	.L_skip_220
    bl	F_080611D0
.L_skip_220:
    add	r0, #14
    cmp	r4, r0
    bne	.L_skip_221
    bl	F_08061288
.L_skip_221:
    bl	F_08061382
    .ltorg
