.file "_F_08012BD8.S"
.thumb
    lsl	r0, r5, #1
    add	r0, r0, r2
    add	r0, r0, r1
    add	r1, r4, #0
    add	r1, #64
    add	r0, r0, r1
    ldrb	r3, [r0, #0]
    ldrh	r0, [r0, #0]
    lsr	r0, r0, #8
    movs	r2, #15
    and	r2, r0
    lsr	r0, r0, #4
    mov	ip, r0
    add	r0, r3, #0
    mov	r1, r9
    and	r0, r1
    lsl	r1, r0, #2
    add	r1, r1, r0
    lsl	r1, r1, #4
    mov	r9, r1
    add	r0, r3, #0
    mov	r1, r8
    and	r0, r1
    lsl	r0, r0, #16
    lsr	r0, r0, #23
    mul	r0, r6
    mov	r6, r9
    add	r1, r6, r0
    add	r1, r1, r4
    ldrh	r4, [r1, #36]
    lsl	r0, r4, #17
    lsr	r4, r0, #17
    ldrh	r6, [r1, #56]
    add	r0, r1, #0
    add	r0, #58
    ldrb	r0, [r0, #0]
    mov	sl, r0
    ldr	r0, [r1, #48]
    lsl	r0, r0, #12
    lsr	r0, r0, #24
    mov	r1, r8
    and	r1, r0
    lsl	r0, r1, #16
    lsr	r0, r0, #23
    str	r0, [sp, #60]
    sub	r0, r2, #1
    add	r2, r5, #1
    mov	r9, r2
    cmp	r0, #14
    bls	.L_skip
    bl	F_08013FE4
.L_skip:
    lsl	r0, r0, #2
    ldr	r1, =.L_jumptable
    add	r0, r0, r1
    ldr	r0, [r0, #0]
    mov	pc, r0
    .hword 0x0000
    movs	r2, #80
    lsl	r2, r0, #8
    cmp	r3, #8
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_jumptable:
    .word .L_case
    .word .L_case
    sub	r6, #184
    lsr	r1, r0, #32
    sub	r3, #76
    lsr	r1, r0, #32
    sub	r7, #228
    lsr	r1, r0, #32
    sub	r7, #228
    lsr	r1, r0, #32
    sub	r7, #12
    lsr	r1, r0, #32
    sub	r7, #228
    lsr	r1, r0, #32
    sub	r7, #34
    lsr	r1, r0, #32
    sub	r7, #56
    lsr	r1, r0, #32
    sub	r7, #122
    lsr	r1, r0, #32
    sub	r7, #148
    lsr	r1, r0, #32
    sub	r7, #96
    lsr	r1, r0, #32
    sub	r7, #170
    lsr	r1, r0, #32
    sub	r7, #202
    lsr	r1, r0, #32
.L_case:
    add	r0, r3, #0
    movs	r1, #31
    bl	F_0800E158
    lsl	r0, r0, #16
    add	r3, r5, #1
    mov	r9, r3
    ldr	r1, [sp, #52]
    add	r1, #1
    mov	r8, r1
    cmp	r0, #0
    beq	.L_skip_2
    bl	F_08013B40
.L_skip_2:
    ldr	r1, =card_number_to_id
    lsl	r0, r4, #1
    add	r0, r0, r1
    ldrh	r2, [r0, #0]
    ldr	r0, =0x00001309
    cmp	r2, r0
    bne	.L_skip_3
    bl	F_080135B4
.L_skip_3:
    cmp	r2, r0
    ble	.L_skip_4
    b	.L_skip_5
.L_skip_4:
    ldr	r0, =0x000010E3
    cmp	r2, r0
    bne	.L_skip_6
    b	.L_skip_7
.L_skip_6:
    cmp	r2, r0
    ble	.L_skip_8
    b	.L_skip_9
.L_skip_8:
    sub	r0, #9
    cmp	r2, r0
    bne	.L_skip_10
    b	.L_skip_11
.L_skip_10:
    cmp	r2, r0
    bgt	.L_skip_12
    sub	r0, #4
    cmp	r2, r0
    bne	.L_skip_13
    b	.L_skip_14
.L_skip_13:
    cmp	r2, r0
    bgt	.L_skip_15
    sub	r0, #2
    cmp	r2, r0
    bne	.L_skip_16
    b	.L_skip_17
.L_skip_16:
    cmp	r2, r0
    ble	.L_skip_18
    b	.L_skip_19
.L_skip_18:
    sub	r0, #1
    cmp	r2, r0
    bne	.L_skip_20
    b	.L_skip_21
.L_skip_20:
    bl	F_08013B40
    .ltorg
.L_skip_15:
    ldr	r0, =0x000010D8
    cmp	r2, r0
    bne	.L_skip_22
    b	.L_skip_23
.L_skip_22:
    cmp	r2, r0
    ble	.L_skip_24
    b	.L_skip_25
.L_skip_24:
    movs	r0, #3
    ldr	r2, [sp, #48]
    and	r0, r2
    cmp	r0, #0
    bne	.L_skip_26
    bl	F_08013B40
.L_skip_26:
    movs	r0, #31
    ldrb	r3, [r7, #2]
    and	r0, r3
    cmp	r0, #10
    beq	.L_skip_27
    bl	F_08013B40
.L_skip_27:
    ldr	r0, [r7, #4]
    movs	r1, #150
    lsl	r1, r1, #1
    add	r0, r0, r1
    str	r0, [r7, #4]
    ldr	r0, [r7, #8]
    add	r0, r0, r1
    str	r0, [r7, #8]
    bl	F_08013A0A
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_12:
    ldr	r0, =0x000010DE
    cmp	r2, r0
    bne	.L_skip_28
    b	.L_skip_29
.L_skip_28:
    cmp	r2, r0
    bgt	.L_skip_30
    sub	r0, #2
    cmp	r2, r0
    bne	.L_skip_31
    b	.L_skip_32
.L_skip_31:
    cmp	r2, r0
    ble	.L_skip_33
    b	.L_skip_34
.L_skip_33:
    movs	r0, #3
    ldr	r6, [sp, #48]
    and	r0, r6
    cmp	r0, #0
    bne	.L_skip_35
    bl	F_08013B40
.L_skip_35:
    add	r0, r7, #0
    movs	r1, #3
    bl	F_0801240C
    lsl	r0, r0, #16
    cmp	r0, #0
    bne	.L_skip_36
    bl	F_08013B40
.L_skip_36:
    ldr	r0, [r7, #4]
    movs	r1, #200
    lsl	r1, r1, #1
    add	r0, r0, r1
    str	r0, [r7, #4]
    ldr	r0, [r7, #8]
    sub	r0, #200
    str	r0, [r7, #8]
    b	.L_skip_37
    .ltorg
.L_skip_30:
    movs	r0, #135
    lsl	r0, r0, #5
    cmp	r2, r0
    bne	.L_skip_38
    b	.L_skip_39
.L_skip_38:
    cmp	r2, r0
    bge	.L_skip_40
    b	.L_skip_41
.L_skip_40:
    add	r0, #1
    cmp	r2, r0
    bne	.L_skip_42
    b	.L_skip_43
.L_skip_42:
    add	r0, #1
    cmp	r2, r0
    bne	.L_skip_44
    b	.L_skip_45
.L_skip_44:
    bl	F_08013B40
.L_skip_9:
    ldr	r0, =0x000010ED
    cmp	r2, r0
    bne	.L_skip_46
    b	.L_skip_47
.L_skip_46:
    cmp	r2, r0
    bgt	.L_skip_48
    sub	r0, #4
    cmp	r2, r0
    bne	.L_skip_49
    b	.L_skip_50
.L_skip_49:
    cmp	r2, r0
    bgt	.L_skip_51
    sub	r0, #2
    cmp	r2, r0
    bne	.L_skip_52
    b	.L_skip_53
.L_skip_52:
    cmp	r2, r0
    ble	.L_skip_54
    b	.L_skip_55
.L_skip_54:
    sub	r0, #2
    cmp	r2, r0
    bne	.L_skip_56
    b	.L_skip_57
.L_skip_56:
    bl	F_08013B40
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_51:
    ldr	r0, =0x000010EB
    cmp	r2, r0
    bne	.L_skip_58
    b	.L_skip_59
.L_skip_58:
    cmp	r2, r0
    ble	.L_skip_60
    b	.L_skip_61
.L_skip_60:
    movs	r0, #3
    ldr	r3, [sp, #48]
    and	r0, r3
    cmp	r0, #0
    bne	.L_skip_62
    bl	F_08013B40
.L_skip_62:
    add	r0, r7, #0
    movs	r1, #5
    bl	F_0801240C
    lsl	r0, r0, #16
    cmp	r0, #0
    bne	.L_skip_63
    bl	F_08013B40
.L_skip_63:
    ldr	r0, [r7, #4]
    movs	r4, #200
    lsl	r4, r4, #1
    add	r0, r0, r4
    str	r0, [r7, #4]
    ldr	r0, [r7, #8]
    sub	r0, #200
    str	r0, [r7, #8]
    bl	F_080137F2
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_48:
    ldr	r0, =0x00001238
    cmp	r2, r0
    bne	.L_skip_64
    b	.L_skip_65
.L_skip_64:
    cmp	r2, r0
    bgt	.L_skip_66
    sub	r0, #7
    cmp	r2, r0
    bne	.L_skip_67
    b	.L_skip_68
.L_skip_67:
    cmp	r2, r0
    bgt	.L_skip_69
    ldr	r0, =0x000010EE
    cmp	r2, r0
    bne	.L_skip_70
    b	.L_skip_71
.L_skip_70:
    bl	F_08013B40
    .ltorg
.L_skip_69:
    ldr	r0, =0x00001234
    cmp	r2, r0
    bne	.L_skip_72
    b	.L_skip_73
.L_skip_72:
    b	.L_skip_74
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_66:
    ldr	r0, =0x000012C6
    cmp	r2, r0
    bne	.L_skip_75
    b	.L_skip_76
.L_skip_75:
    cmp	r2, r0
    bgt	.L_skip_77
    sub	r0, #132
    cmp	r2, r0
    bne	.L_skip_78
    b	.L_skip_79
.L_skip_78:
    bl	F_08013B40
    .ltorg
.L_skip_77:
    ldr	r0, =0x000012EE
    cmp	r2, r0
    bne	.L_skip_80
    b	.L_skip_81
.L_skip_80:
    add	r0, #1
    cmp	r2, r0
    bne	.L_skip_82
    b	.L_skip_83
.L_skip_82:
    bl	F_080138FE
    .ltorg
.L_skip_5:
    ldr	r0, =0x000015B3
    cmp	r2, r0
    bne	.L_skip_84
    bl	F_08013A9C
.L_skip_84:
    cmp	r2, r0
    ble	.L_skip_85
    b	.L_skip_86
.L_skip_85:
    ldr	r0, =0x0000145B
    cmp	r2, r0
    bne	.L_skip_87
    bl	F_080136C2
.L_skip_87:
    cmp	r2, r0
    bgt	.L_skip_88
    sub	r0, #201
    cmp	r2, r0
    bne	.L_skip_89
    .hword 0xE3A7   @ b.n	0x8013632
.L_skip_89:
    cmp	r2, r0
    bgt	.L_skip_90
    sub	r0, #122
    cmp	r2, r0
    bne	.L_skip_91
    .hword 0xE380   @ b.n	0x80135f0
.L_skip_91:
    cmp	r2, r0
    bgt	.L_skip_92
    sub	r0, #11
    cmp	r2, r0
    bne	.L_skip_93
    .hword 0xE360   @ b.n	0x80135bc
.L_skip_93:
    bl	F_08013B40
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_92:
    ldr	r0, =0x0000131A
    cmp	r2, r0
    bne	.L_skip_94
    .hword 0xE37B   @ b.n	0x8013608
.L_skip_94:
    add	r5, #1
    mov	r9, r5
    ldr	r1, [sp, #52]
    add	r1, #1
    mov	r8, r1
    bl	F_08013B40
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_90:
    ldr	r0, =0x000013F4
    cmp	r2, r0
    bne	.L_skip_95
    .hword 0xE3A5   @ b.n	0x8013678
.L_skip_95:
    cmp	r2, r0
    bgt	.L_skip_96
    sub	r0, #17
    cmp	r2, r0
    bne	.L_skip_97
    .hword 0xE38D   @ b.n	0x8013654
.L_skip_97:
    bl	F_08013B40
    .ltorg
.L_skip_96:
    ldr	r0, =0x000013F6
    cmp	r2, r0
    bne	.L_skip_37
    .hword 0xE3A7   @ b.n	0x8013698
.L_skip_37:
    add	r5, #1
    mov	r9, r5
    ldr	r2, [sp, #52]
    add	r2, #1
    mov	r8, r2
    bl	F_08013B40
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_88:
    ldr	r0, =0x00001496
    cmp	r2, r0
    bne	.L_skip_98
    bl	F_08013804
.L_skip_98:
    cmp	r2, r0
    bgt	.L_skip_99
    sub	r0, #57
    cmp	r2, r0
    bne	.L_skip_100
    bl	F_08013758
.L_skip_100:
    cmp	r2, r0
    bge	.L_skip_101
    .hword 0xE3AE   @ b.n	0x80136d8
.L_skip_101:
    add	r0, #10
    cmp	r2, r0
    bne	.L_skip_102
    bl	F_080137A8
.L_skip_102:
    bl	F_08013B40
    .ltorg
.L_skip_99:
    ldr	r0, =0x000014ED
    cmp	r2, r0
    bne	.L_skip_103
    bl	F_0801387A
.L_skip_103:
    cmp	r2, r0
    bgt	.L_skip_104
    sub	r0, #78
    cmp	r2, r0
    bne	.L_skip_105
    bl	F_08013830
.L_skip_105:
    bl	F_08013B40
    .ltorg
.L_skip_104:
    ldr	r0, =0x0000150C
    cmp	r2, r0
    bne	.L_skip_106
    bl	F_0801389C
.L_skip_106:
    add	r0, #164
    cmp	r2, r0
    bne	.L_skip_107
    bl	F_08013A80
.L_skip_107:
    add	r5, #1
    mov	r9, r5
    ldr	r3, [sp, #52]
    add	r3, #1
    mov	r8, r3
    bl	F_08013B40
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_86:
    ldr	r0, =0x0000165D
    cmp	r2, r0
    bne	.L_skip_108
    bl	F_0801393E
.L_skip_108:
    cmp	r2, r0
    bgt	.L_skip_109
    sub	r0, #134
    cmp	r2, r0
    bne	.L_skip_110
    bl	F_08013B02
.L_skip_110:
    cmp	r2, r0
    bgt	.L_skip_111
    sub	r0, #8
    cmp	r2, r0
    bne	.L_skip_112
    bl	F_08013ACA
.L_skip_112:
    cmp	r2, r0
    bgt	.L_skip_113
    sub	r0, #1
    cmp	r2, r0
    bne	.L_skip_114
    bl	F_08013AAE
.L_skip_114:
    bl	F_08013B40
    .ltorg
.L_skip_113:
    ldr	r0, =0x000015D1
    cmp	r2, r0
    bne	.L_skip_115
    bl	F_08013ADC
.L_skip_115:
    bl	F_08013B40
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_111:
    movs	r0, #177
    lsl	r0, r0, #5
    cmp	r2, r0
    bne	.L_skip_116
    bl	F_08013B02
.L_skip_116:
    cmp	r2, r0
    bgt	.L_skip_117
    sub	r0, #61
    cmp	r2, r0
    bne	.L_skip_118
    bl	F_080138C8
.L_skip_118:
    bl	F_08013B40
.L_skip_117:
    ldr	r0, =0x00001625
    cmp	r2, r0
    bne	.L_skip_119
    bl	F_0801390A
.L_skip_119:
    add	r0, #55
    cmp	r2, r0
    bne	.L_skip_120
    bl	F_08013920
.L_skip_120:
    bl	F_08013B40
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_109:
    ldr	r0, =0x00001661
    cmp	r2, r0
    bne	.L_skip_121
    bl	F_08013990
.L_skip_121:
    cmp	r2, r0
    bgt	.L_skip_122
    sub	r0, #2
    cmp	r2, r0
    bne	.L_skip_123
    bl	F_08013958
.L_skip_123:
    cmp	r2, r0
    ble	.L_skip_124
    bl	F_0801396E
.L_skip_124:
    movs	r0, #1
    ldr	r4, [sp, #48]
    and	r0, r4
    cmp	r0, #0
    bne	.L_skip_125
    bl	F_08013B40
.L_skip_125:
    ldr	r0, [r7, #4]
    movs	r5, #250
    lsl	r5, r5, #1
    bl	F_08013B3C
    .ltorg
.L_skip_122:
    ldr	r0, =0x000017FA
    cmp	r2, r0
    bne	.L_skip_126
    bl	F_08013A1C
.L_skip_126:
    cmp	r2, r0
    bgt	.L_skip_127
    ldr	r0, =0x000016CC
    cmp	r2, r0
    bne	.L_skip_128
    bl	F_080139A8
.L_skip_128:
    bl	F_08013B40
    .ltorg
.L_skip_127:
    ldr	r0, =0x000017FB
    cmp	r2, r0
    bne	.L_skip_129
    bl	F_08013A4C
.L_skip_129:
    ldr	r0, =0x00001917
    cmp	r2, r0
    bne	.L_skip_74
    bl	F_08013B24
.L_skip_74:
    add	r5, #1
    mov	r9, r5
    ldr	r6, [sp, #52]
    add	r6, #1
    mov	r8, r6
    bl	F_08013B40
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_21:
    movs	r0, #3
    ldr	r1, [sp, #48]
    and	r0, r1
    add	r5, #1
    mov	r9, r5
    ldr	r2, [sp, #52]
    add	r2, #1
    mov	r8, r2
    cmp	r0, #0
    bne	.L_skip_130
    bl	F_08013B40
.L_skip_130:
    movs	r0, #31
    ldrb	r3, [r7, #2]
    and	r0, r3
    cmp	r0, #15
    beq	.L_skip_131
    bl	F_08013B40
.L_skip_131:
    ldr	r0, [r7, #4]
    movs	r1, #150
    lsl	r1, r1, #1
    bl	F_08013AF6
.L_skip_17:
    movs	r0, #3
    ldr	r4, [sp, #48]
    and	r0, r4
    cmp	r0, #0
    bne	.L_skip_132
    bl	F_08013B40
.L_skip_132:
    add	r0, r7, #0
    movs	r1, #2
    bl	F_0801240C
    lsl	r0, r0, #16
    cmp	r0, #0
    bne	.L_skip_133
    bl	F_08013B40
.L_skip_133:
    ldr	r0, [r7, #4]
    movs	r5, #200
    lsl	r5, r5, #1
    add	r0, r0, r5
    b	.L_skip_134
.L_skip_19:
    movs	r0, #3
    ldr	r6, [sp, #48]
    and	r0, r6
    add	r5, #1
    mov	r9, r5
    ldr	r1, [sp, #52]
    add	r1, #1
    mov	r8, r1
    cmp	r0, #0
    bne	.L_skip_135
    bl	F_08013B40
.L_skip_135:
    movs	r0, #31
    ldrb	r2, [r7, #2]
    and	r0, r2
    cmp	r0, #3
    beq	.L_skip_136
    bl	F_08013B40
.L_skip_136:
    ldr	r0, [r7, #4]
    movs	r1, #150
    lsl	r1, r1, #1
    bl	F_08013AF6
.L_skip_14:
    movs	r0, #1
    ldr	r3, [sp, #48]
    and	r0, r3
    cmp	r0, #0
    bne	.L_skip_137
    bl	F_08013B40
.L_skip_137:
    ldr	r0, [r7, #4]
    movs	r4, #250
    lsl	r4, r4, #2
    add	r0, r0, r4
    bl	F_08013B3E
.L_skip_23:
    movs	r0, #1
    ldr	r5, [sp, #48]
    and	r0, r5
    cmp	r0, #0
    bne	.L_skip_138
    bl	F_08013B40
.L_skip_138:
    movs	r0, #31
    ldrb	r6, [r7, #2]
    and	r0, r6
    cmp	r0, #10
    beq	.L_skip_139
    bl	F_08013B40
.L_skip_139:
    ldr	r0, [r7, #4]
    movs	r1, #175
    lsl	r1, r1, #2
    add	r0, r0, r1
    bl	F_08013B3E
.L_skip_25:
    movs	r0, #3
    ldr	r2, [sp, #48]
    and	r0, r2
    add	r5, #1
    mov	r9, r5
    ldr	r3, [sp, #52]
    add	r3, #1
    mov	r8, r3
    cmp	r0, #0
    bne	.L_skip_140
    bl	F_08013B40
.L_skip_140:
    add	r0, r7, #0
    movs	r1, #1
    bl	F_0801240C
    lsl	r0, r0, #16
    cmp	r0, #0
    bne	.L_skip_141
    bl	F_08013B40
.L_skip_141:
    ldr	r0, [r7, #4]
    movs	r4, #200
    lsl	r4, r4, #1
    add	r0, r0, r4
    b	.L_skip_134
.L_skip_11:
    movs	r0, #3
    ldr	r5, [sp, #48]
    and	r0, r5
    cmp	r0, #0
    bne	.L_skip_142
    bl	F_08013B40
.L_skip_142:
    movs	r0, #31
    ldrb	r6, [r7, #2]
    and	r0, r6
    cmp	r0, #11
    beq	.L_skip_143
    bl	F_08013B40
.L_skip_143:
    ldr	r0, [r7, #4]
    movs	r1, #150
    lsl	r1, r1, #1
    bl	F_08013AF6
.L_skip_32:
    movs	r0, #3
    ldr	r1, [sp, #48]
    and	r0, r1
    cmp	r0, #0
    bne	.L_skip_144
    bl	F_08013B40
.L_skip_144:
    movs	r0, #31
    ldrb	r2, [r7, #2]
    and	r0, r2
    cmp	r0, #13
    beq	.L_skip_145
    bl	F_08013B40
.L_skip_145:
    ldr	r0, [r7, #4]
    movs	r1, #150
    lsl	r1, r1, #1
    bl	F_08013AF6
.L_skip_34:
    movs	r0, #1
    ldr	r3, [sp, #48]
    and	r0, r3
    add	r5, #1
    mov	r9, r5
    ldr	r4, [sp, #52]
    add	r4, #1
    mov	r8, r4
    cmp	r0, #0
    bne	.L_skip_146
    bl	F_08013B40
.L_skip_146:
    ldr	r0, [r7, #4]
    movs	r5, #250
    lsl	r5, r5, #1
    bl	F_08013B3C
.L_skip_29:
    movs	r0, #3
    ldr	r6, [sp, #48]
    and	r0, r6
    cmp	r0, #0
    bne	.L_skip_147
    bl	F_08013B40
.L_skip_147:
    movs	r0, #31
    ldrb	r1, [r7, #2]
    and	r0, r1
    cmp	r0, #17
    beq	.L_skip_148
    bl	F_08013B40
.L_skip_148:
    ldr	r0, [r7, #4]
    movs	r1, #150
    lsl	r1, r1, #1
    bl	F_08013AF6
.L_skip_41:
    movs	r0, #2
    ldr	r2, [sp, #48]
    and	r0, r2
    add	r5, #1
    mov	r9, r5
    ldr	r3, [sp, #52]
    add	r3, #1
    mov	r8, r3
    cmp	r0, #0
    bne	.L_skip_149
    bl	F_08013B40
.L_skip_149:
    ldr	r0, [r7, #8]
    movs	r4, #200
    lsl	r4, r4, #2
    add	r0, r0, r4
    str	r0, [r7, #8]
    bl	F_08013B40
.L_skip_39:
    movs	r0, #3
    ldr	r5, [sp, #48]
    and	r0, r5
    cmp	r0, #0
    bne	.L_skip_150
    bl	F_08013B40
.L_skip_150:
    ldr	r0, [r7, #4]
    movs	r1, #175
    lsl	r1, r1, #2
    bl	F_08013AF6
.L_skip_43:
    movs	r0, #3
    ldr	r6, [sp, #48]
    and	r0, r6
    add	r5, #1
    mov	r9, r5
    ldr	r1, [sp, #52]
    add	r1, #1
    mov	r8, r1
    cmp	r0, #0
    bne	.L_skip_151
    bl	F_08013B40
.L_skip_151:
    movs	r0, #31
    ldrb	r2, [r7, #2]
    and	r0, r2
    cmp	r0, #1
    beq	.L_skip_152
    bl	F_08013B40
.L_skip_152:
    ldr	r0, [r7, #4]
    movs	r1, #150
    lsl	r1, r1, #1
    bl	F_08013AF6
.L_skip_45:
    movs	r0, #3
    ldr	r3, [sp, #48]
    and	r0, r3
    add	r5, #1
    mov	r9, r5
    ldr	r4, [sp, #52]
    add	r4, #1
    mov	r8, r4
    cmp	r0, #0
    bne	.L_skip_153
    bl	F_08013B40
.L_skip_153:
    movs	r0, #31
    ldrb	r5, [r7, #2]
    and	r0, r5
    cmp	r0, #19
    beq	.L_skip_154
    bl	F_08013B40
.L_skip_154:
    ldr	r0, [r7, #4]
    movs	r1, #150
    lsl	r1, r1, #1
    bl	F_08013AF6
.L_skip_7:
    movs	r0, #1
    ldr	r6, [sp, #48]
    and	r0, r6
    cmp	r0, #0
    bne	.L_skip_155
    bl	F_08013B40
.L_skip_155:
    ldrh	r2, [r7, #0]
    lsl	r0, r2, #1
    add	r0, r0, r1
    ldrh	r1, [r0, #0]
    ldr	r0, =0x00001477
    cmp	r1, r0
    beq	.L_skip_156
    cmp	r1, r0
    bgt	.L_skip_157
    ldr	r0, =0x00000FE5
    cmp	r1, r0
    ble	.L_skip_158
    bl	F_08013B40
.L_skip_158:
    sub	r0, #1
    b	.L_skip_159
    .ltorg
.L_skip_157:
    ldr	r0, =0x0000182C
    cmp	r1, r0
    ble	.L_skip_160
    bl	F_08013B40
.L_skip_160:
    sub	r0, #2
.L_skip_159:
    cmp	r1, r0
    bge	.L_skip_156
    bl	F_08013B40
.L_skip_156:
    ldr	r0, [r7, #4]
    movs	r3, #250
    lsl	r3, r3, #1
    .hword 0xE34A   @ b.n	0x8013a06
    .ltorg
.L_skip_57:
    movs	r0, #3
    ldr	r6, [sp, #48]
    and	r0, r6
    add	r5, #1
    mov	r9, r5
    ldr	r1, [sp, #52]
    add	r1, #1
    mov	r8, r1
    cmp	r0, #0
    bne	.L_skip_161
    b	F_08013B40
.L_skip_161:
    movs	r0, #31
    ldrb	r2, [r7, #2]
    and	r0, r2
    cmp	r0, #12
    beq	.L_skip_162
    b	F_08013B40
.L_skip_162:
    ldr	r0, [r7, #4]
    movs	r1, #150
    lsl	r1, r1, #1
    b	F_08013AF6
.L_skip_53:
    movs	r0, #1
    ldr	r3, [sp, #48]
    and	r0, r3
    cmp	r0, #0
    bne	.L_skip_163
    b	F_08013B40
.L_skip_163:
    ldr	r0, [r7, #4]
    movs	r4, #175
    lsl	r4, r4, #2
    add	r0, r0, r4
    b	F_08013B3E
.L_skip_55:
    movs	r0, #3
    ldr	r6, [sp, #48]
    and	r0, r6
    add	r5, #1
    mov	r9, r5
    ldr	r1, [sp, #52]
    add	r1, #1
    mov	r8, r1
    cmp	r0, #0
    bne	.L_skip_164
    b	F_08013B40
.L_skip_164:
    movs	r0, #31
    ldrb	r2, [r7, #2]
    and	r0, r2
    cmp	r0, #2
    beq	.L_skip_165
    b	F_08013B40
.L_skip_165:
    ldr	r0, [r7, #4]
    movs	r1, #150
    lsl	r1, r1, #1
    b	F_08013AF6
.L_skip_50:
    movs	r0, #3
    ldr	r3, [sp, #48]
    and	r0, r3
    cmp	r0, #0
    bne	.L_skip_166
    b	F_08013B40
.L_skip_166:
    movs	r0, #31
    ldrb	r4, [r7, #2]
    and	r0, r4
    cmp	r0, #18
    beq	.L_skip_167
    b	F_08013B40
.L_skip_167:
    ldr	r0, [r7, #4]
    movs	r1, #150
    lsl	r1, r1, #1
    b	F_08013AF6
.L_skip_59:
    movs	r0, #3
    ldr	r5, [sp, #48]
    and	r0, r5
    cmp	r0, #0
    bne	.L_skip_168
    b	F_08013B40
.L_skip_168:
    movs	r0, #31
    ldrb	r6, [r7, #2]
    and	r0, r6
    cmp	r0, #7
    beq	.L_skip_169
    b	F_08013B40
.L_skip_169:
    ldr	r0, [r7, #4]
    movs	r1, #150
    lsl	r1, r1, #1
    b	F_08013AF6
.L_skip_61:
    movs	r0, #3
    ldr	r1, [sp, #48]
    and	r0, r1
    add	r5, #1
    mov	r9, r5
    ldr	r2, [sp, #52]
    add	r2, #1
    mov	r8, r2
    cmp	r0, #0
    bne	.L_skip_170
    b	F_08013B40
.L_skip_170:
    movs	r0, #31
    ldrb	r3, [r7, #2]
    and	r0, r3
    cmp	r0, #9
    beq	.L_skip_171
    b	F_08013B40
.L_skip_171:
    ldr	r0, [r7, #4]
    movs	r1, #150
    lsl	r1, r1, #1
    b	F_08013AF6
.L_skip_47:
    movs	r0, #3
    ldr	r4, [sp, #48]
    and	r0, r4
    cmp	r0, #0
    bne	.L_skip_172
    b	F_08013B40
.L_skip_172:
    movs	r0, #31
    ldrb	r5, [r7, #2]
    and	r0, r5
    cmp	r0, #16
    beq	.L_skip_173
    b	F_08013B40
.L_skip_173:
    ldr	r0, [r7, #4]
    movs	r1, #150
    lsl	r1, r1, #1
    b	F_08013AF6
.L_skip_71:
    movs	r0, #3
    ldr	r6, [sp, #48]
    and	r0, r6
    add	r5, #1
    mov	r9, r5
    ldr	r1, [sp, #52]
    add	r1, #1
    mov	r8, r1
    cmp	r0, #0
    bne	.L_skip_174
    b	F_08013B40
.L_skip_174:
    movs	r0, #31
    ldrb	r2, [r7, #2]
    and	r0, r2
    cmp	r0, #14
    beq	.L_skip_175
    b	F_08013B40
.L_skip_175:
    ldr	r0, [r7, #4]
    movs	r1, #150
    lsl	r1, r1, #1
    b	F_08013AF6
.L_skip_68:
    movs	r0, #1
    ldr	r3, [sp, #48]
    and	r0, r3
    cmp	r0, #0
    bne	.L_skip_176
    b	F_08013B40
.L_skip_176:
    ldr	r0, [r7, #4]
    movs	r4, #250
    lsl	r4, r4, #1
    add	r0, r0, r4
    b	F_08013B3E
.L_skip_73:
    movs	r0, #1
    ldr	r6, [sp, #48]
    and	r0, r6
    add	r5, #1
    mov	r9, r5
    ldr	r1, [sp, #52]
    add	r1, #1
    mov	r8, r1
    cmp	r0, #0
    bne	.L_skip_177
    b	F_08013B40
.L_skip_177:
    add	r0, r7, #0
    movs	r1, #4
    bl	F_0801240C
    lsl	r0, r0, #16
    cmp	r0, #0
    bne	.L_skip_178
    b	F_08013B40
.L_skip_178:
    ldr	r0, [r7, #4]
    movs	r2, #175
    lsl	r2, r2, #2
    add	r0, r0, r2
    b	F_08013B3E
.L_skip_65:
    movs	r0, #3
    ldr	r3, [sp, #48]
    and	r0, r3
    cmp	r0, #0
    bne	.L_skip_179
    b	F_08013B40
.L_skip_179:
    ldr	r0, [r7, #4]
    movs	r1, #150
    lsl	r1, r1, #1
    b	F_08013AF6
.L_skip_79:
    movs	r0, #1
    ldr	r4, [sp, #48]
    and	r0, r4
    add	r5, #1
    mov	r9, r5
    ldr	r5, [sp, #52]
    add	r5, #1
    mov	r8, r5
    cmp	r0, #0
    bne	.L_skip_180
    b	F_08013B40
.L_skip_180:
    add	r0, r7, #0
    movs	r1, #1
    bl	F_0801240C
    lsl	r0, r0, #16
    cmp	r0, #0
    bne	.L_skip_181
    b	F_08013B40
.L_skip_181:
    ldr	r0, [r7, #4]
    movs	r6, #175
    lsl	r6, r6, #2
    add	r0, r0, r6
    b	F_08013B3E
.L_skip_76:
    movs	r0, #3
    ldr	r1, [sp, #48]
    and	r0, r1
    cmp	r0, #0
    bne	.L_skip_182
    b	F_08013B40
.L_skip_182:
    movs	r0, #31
    ldrb	r2, [r7, #2]
    and	r0, r2
    cmp	r0, #7
    beq	.L_skip_183
    b	F_08013B40
.L_skip_183:
    cmp	r6, #1
    bne	.L_skip_184
    .hword 0xE262   @ b.n	0x8013a00
.L_skip_184:
    cmp	r6, #2
    beq	.L_skip_185
    b	F_08013B40
.L_skip_185:
    ldr	r0, [r7, #8]
    movs	r6, #175
    lsl	r6, r6, #2
    add	r0, r0, r6
    str	r0, [r7, #8]
    b	F_080138FE
.L_skip_81:
    movs	r0, #3
    ldr	r1, [sp, #48]
    and	r0, r1
    add	r5, #1
    mov	r9, r5
    ldr	r2, [sp, #52]
    add	r2, #1
    mov	r8, r2
    cmp	r0, #0
    bne	.L_skip_186
    b	F_08013B40
.L_skip_186:
    add	r0, r7, #0
    movs	r1, #4
    bl	F_0801240C
    lsl	r0, r0, #16
    cmp	r0, #0
    bne	.L_skip_187
    b	F_08013B40
.L_skip_187:
    ldr	r0, [r7, #4]
    movs	r3, #200
    lsl	r3, r3, #1
    add	r0, r0, r3
    b	.L_skip_134
.L_skip_83:
    movs	r0, #3
    ldr	r4, [sp, #48]
    and	r0, r4
    add	r5, #1
    mov	r9, r5
    ldr	r5, [sp, #52]
    add	r5, #1
    mov	r8, r5
    cmp	r0, #0
    bne	.L_skip_188
    b	F_08013B40
.L_skip_188:
    add	r0, r7, #0
    movs	r1, #6
    bl	F_0801240C
    lsl	r0, r0, #16
    cmp	r0, #0
    bne	.L_skip_189
    b	F_08013B40
.L_skip_189:
    ldr	r0, [r7, #4]
    movs	r6, #200
    lsl	r6, r6, #1
    add	r0, r0, r6
.L_skip_134:
    str	r0, [r7, #4]
    ldr	r0, [r7, #8]
    sub	r0, #200
    str	r0, [r7, #8]
    b	F_08013B40
