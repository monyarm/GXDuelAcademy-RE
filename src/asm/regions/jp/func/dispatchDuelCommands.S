.file "dispatchDuelCommands.S"
.thumb
.balign 4
DispatchDuelCommands:
    push	{r4, r5, r6, r7, lr}
    mov	r7, sl
    mov	r6, r9
    mov	r5, r8
    push	{r5, r6, r7}
    sub	sp, #48
    ldr	r0, .L_data_1
    ldrh	r0, [r0, #0]
    ldr	r4, .L_data_2
    movs	r0, #130
    lsl	r0, r0, #2
    add	r1, r4, r0
    movs	r0, #8
    ldrb	r1, [r1, #0]
    and	r0, r1
    cmp	r0, #0
    bne	.L_loc_2
    bl	.L_loc_192
.L_loc_2:
    ldr	r6, .L_data_3
    movs	r1, #211
    lsl	r1, r1, #2
    add	r5, r6, r1
    ldrb	r1, [r5, #0]
    movs	r0, #4
    and	r0, r1
    cmp	r0, #0
    beq	.L_loc_3
    bl	.L_loc_192
.L_loc_3:
    movs	r0, #4
    orr	r0, r1
    strb	r0, [r5, #0]
    movs	r7, #240
    lsl	r7, r7, #8
    strh	r7, [r6, #0]
    add	r0, r6, #0
    bl	DequeueDuelCommand
    add	r1, r0, #0
    movs	r2, #224
    lsl	r2, r2, #1
    add	r0, r4, r2
    ldr	r0, [r0, #0]
    ldr	r3, .L_data_4
    add	r0, r0, r3
    movs	r4, #1
    mov	r8, r4
    movs	r2, #1
    mov	ip, r2
    mov	r3, ip
    ldrb	r0, [r0, #0]
    and	r3, r0
    cmp	r3, #0
    beq	.L_loc_4
    movs	r0, #231
    lsl	r0, r0, #8
    bl	QueueDuelCommandNoArgs
    ldr	r0, .L_data_5
    ldr	r3, .L_data_6
    add	r0, r0, r3
    mov	r1, r8
    ldrb	r4, [r0, #0]
    orr	r1, r4
    strb	r1, [r0, #0]
    movs	r0, #5
    neg	r0, r0
    ldrb	r6, [r5, #0]
    and	r0, r6
    strb	r0, [r5, #0]
    bl	.L_loc_192
    .hword 0x0000
.L_data_1:
    .word REG_SIOCNT
.L_data_2:
    .word SysState
.L_data_3:
    .word UnkRam_02020630
.L_data_4:
    .word 0x000004A4
.L_data_5:
    .word Duelist
.L_data_6:
    .word 0x00005630
.L_loc_4:
    cmp	r1, #0
    bne	.L_loc_7
    movs	r0, #209
    lsl	r0, r0, #2
    add	r4, r6, r0
    ldr	r2, [r4, #0]
    lsl	r1, r2, #12
    lsr	r1, r1, #20
    add	r1, #1
    ldr	r0, .L_data_7
    and	r1, r0
    lsl	r1, r1, #8
    ldr	r0, .L_data_8
    and	r0, r2
    orr	r0, r1
    str	r0, [r4, #0]
    lsl	r0, r0, #12
    lsr	r0, r0, #20
    movs	r1, #5
    bl	__umodsi3
    lsl	r0, r0, #16
    lsr	r0, r0, #16
    lsl	r1, r0, #4
    sub	r1, r1, r0
    lsl	r1, r1, #2
    cmp	r1, #0
    bne	.L_loc_5
    add	r0, r7, #0
    bl	QueueDuelCommandNoArgs
.L_loc_5:
    ldr	r0, [r4, #0]
    lsl	r0, r0, #12
    lsr	r0, r0, #20
    movs	r1, #225
    lsl	r1, r1, #2
    cmp	r0, r1
    bls	.L_loc_6
    movs	r0, #231
    lsl	r0, r0, #8
    bl	QueueDuelCommandNoArgs
    ldr	r0, .L_data_9
    ldr	r1, .L_data_10
    add	r0, r0, r1
    mov	r1, r8
    ldrb	r2, [r0, #0]
    orr	r1, r2
    strb	r1, [r0, #0]
.L_loc_6:
    movs	r0, #5
    neg	r0, r0
    ldrb	r3, [r5, #0]
    and	r0, r3
    strb	r0, [r5, #0]
    bl	.L_loc_192
.L_data_7:
    .word SaveData_room_MASK
.L_data_8:
    .word 0xFFF000FF
.L_data_9:
    .word Duelist
.L_data_10:
    .word 0x00005630
.L_loc_7:
    movs	r4, #209
    lsl	r4, r4, #2
    add	r2, r6, r4
    ldr	r0, [r2, #0]
    ldr	r1, .L_data_11
    and	r0, r1
    str	r0, [r2, #0]
    ldrh	r1, [r6, #0]
    lsr	r0, r1, #8
    cmp	r0, #236
    bne	.L_loc_8
    ldrh	r0, [r6, #0]
    ldr	r2, .L_data_12
    add	r4, r0, r2
    bl	SetDuelOptionResult
    lsl	r4, r4, #1
    movs	r3, #193
    lsl	r3, r3, #2
    add	r0, r6, r3
    add	r4, r4, r0
    ldrh	r0, [r6, #2]
    strh	r0, [r4, #0]
    movs	r0, #5
    neg	r0, r0
    ldrb	r4, [r5, #0]
    and	r0, r4
    bl	.L_loc_156
    .hword 0x0000
.L_data_11:
    .word 0xFFF000FF
.L_data_12:
    .word 0xFFFF1400
.L_loc_8:
    ldrh	r1, [r6, #0]
    ldr	r0, .L_data_13
    cmp	r1, r0
    bne	.L_loc_9
    b	.L_loc_109
.L_loc_9:
    cmp	r1, r0
    ble	.L_loc_10
    b	.L_loc_49
.L_loc_10:
    sub	r0, #45
    cmp	r1, r0
    bne	.L_loc_11
    bl	.L_loc_154
.L_loc_11:
    cmp	r1, r0
    bgt	.L_loc_30
    sub	r0, #14
    cmp	r1, r0
    bne	.L_loc_12
    b	.L_loc_107
.L_loc_12:
    cmp	r1, r0
    bgt	.L_loc_21
    cmp	r1, r7
    bne	.L_loc_13
    b	.L_loc_95
.L_loc_13:
    cmp	r1, r7
    bgt	.L_loc_18
    movs	r0, #207
    lsl	r0, r0, #3
    cmp	r1, r0
    bne	.L_loc_14
    bl	.L_loc_129
.L_loc_14:
    cmp	r1, r0
    bgt	.L_loc_16
    ldr	r0, .L_data_14
    cmp	r1, r0
    bne	.L_loc_15
    bl	.L_loc_129
.L_loc_15:
    bl	.L_loc_190
    .hword 0x0000
.L_data_13:
    .word 0x0000F03F
.L_data_14:
    .word 0x00000375
.L_loc_16:
    movs	r0, #231
    lsl	r0, r0, #8
    cmp	r1, r0
    bne	.L_loc_17
    b	.L_loc_128
.L_loc_17:
    bl	.L_loc_190
.L_loc_18:
    ldr	r0, .L_data_15
    cmp	r1, r0
    bne	.L_loc_19
    b	.L_loc_96
.L_loc_19:
    cmp	r1, r0
    ble	.L_loc_20
    b	.L_loc_97
.L_loc_20:
    movs	r1, #211
    lsl	r1, r1, #2
    add	r0, r6, r1
    movs	r1, #2
    b	.L_loc_105
    .hword 0x0000   @ pad
.L_data_15:
    .word 0x0000F002
.L_loc_21:
    ldr	r0, .L_data_16
    cmp	r1, r0
    bne	.L_loc_22
    bl	.L_loc_130
.L_loc_22:
    cmp	r1, r0
    bgt	.L_loc_25
    sub	r0, #2
    cmp	r1, r0
    bne	.L_loc_23
    b	.L_loc_112
.L_loc_23:
    cmp	r1, r0
    ble	.L_loc_24
    b	.L_loc_113
.L_loc_24:
    ldr	r3, .L_data_17
    add	r0, r6, r3
    movs	r1, #128
    ldrb	r4, [r0, #0]
    orr	r1, r4
    strb	r1, [r0, #0]
    movs	r0, #5
    neg	r0, r0
    ldrb	r6, [r5, #0]
    and	r0, r6
    bl	.L_loc_156
.L_data_16:
    .word 0x0000F008
.L_data_17:
    .word 0x0000034F
.L_loc_25:
    ldr	r0, .L_data_18
    cmp	r1, r0
    bne	.L_loc_26
    b	.L_loc_104
.L_loc_26:
    cmp	r1, r0
    bge	.L_loc_27
    b	.L_loc_108
.L_loc_27:
    add	r0, #1
    cmp	r1, r0
    bne	.L_loc_28
    b	.L_loc_106
.L_loc_28:
    add	r0, #6
    cmp	r1, r0
    bne	.L_loc_29
    bl	.L_loc_153
.L_loc_29:
    bl	.L_loc_190
.L_data_18:
    .word 0x0000F00A
.L_loc_30:
    ldr	r0, .L_data_19
    cmp	r1, r0
    bne	.L_loc_31
    bl	.L_loc_169
.L_loc_31:
    cmp	r1, r0
    bgt	.L_loc_39
    sub	r0, #14
    cmp	r1, r0
    bne	.L_loc_32
    bl	.L_loc_159
.L_loc_32:
    cmp	r1, r0
    bgt	.L_loc_35
    sub	r0, #2
    cmp	r1, r0
    bne	.L_loc_33
    bl	.L_loc_157
.L_loc_33:
    cmp	r1, r0
    ble	.L_loc_34
    bl	.L_loc_158
.L_loc_34:
    movs	r0, #0
    bl	SendPlayerDeck
    bl	.L_loc_155
.L_data_19:
    .word 0x0000F024
.L_loc_35:
    ldr	r0, .L_data_20
    cmp	r1, r0
    bne	.L_loc_36
    bl	.L_loc_163
.L_loc_36:
    cmp	r1, r0
    ble	.L_loc_37
    bl	.L_loc_166
.L_loc_37:
    sub	r0, #1
    cmp	r1, r0
    bne	.L_loc_38
    bl	.L_loc_160
.L_loc_38:
    bl	.L_loc_190
.L_data_20:
    .word 0x0000F022
.L_loc_39:
    ldr	r0, .L_data_21
    cmp	r1, r0
    bne	.L_loc_40
    b	.L_loc_117
.L_loc_40:
    cmp	r1, r0
    bgt	.L_loc_44
    sub	r0, #12
    cmp	r1, r0
    bne	.L_loc_41
    bl	.L_loc_175
.L_loc_41:
    cmp	r1, r0
    bge	.L_loc_42
    bl	.L_loc_172
.L_loc_42:
    add	r0, #11
    cmp	r1, r0
    bne	.L_loc_43
    b	.L_loc_116
.L_loc_43:
    bl	.L_loc_190
    .hword 0x0000   @ pad
.L_data_21:
    .word 0x0000F032
.L_loc_44:
    ldr	r0, .L_data_22
    cmp	r1, r0
    bne	.L_loc_45
    b	.L_loc_119
.L_loc_45:
    cmp	r1, r0
    bge	.L_loc_46
    b	.L_loc_118
.L_loc_46:
    add	r0, #1
    cmp	r1, r0
    bne	.L_loc_47
    b	.L_loc_120
.L_loc_47:
    add	r0, #1
    cmp	r1, r0
    bne	.L_loc_48
    b	.L_loc_121
.L_loc_48:
    bl	.L_loc_190
    .hword 0x0000   @ pad
.L_data_22:
    .word 0x0000F034
.L_loc_49:
    ldr	r0, .L_data_23
    cmp	r1, r0
    bne	.L_loc_50
    bl	.L_loc_152
.L_loc_50:
    cmp	r1, r0
    ble	.L_loc_51
    b	.L_loc_72
.L_loc_51:
    sub	r0, #14
    cmp	r1, r0
    bne	.L_loc_52
    bl	.L_loc_138
.L_loc_52:
    cmp	r1, r0
    bgt	.L_loc_62
    sub	r0, #5
    cmp	r1, r0
    bne	.L_loc_53
    b	.L_loc_134
.L_loc_53:
    cmp	r1, r0
    bgt	.L_loc_58
    sub	r0, #15
    cmp	r1, r0
    bne	.L_loc_54
    b	.L_loc_122
.L_loc_54:
    cmp	r1, r0
    bgt	.L_loc_56
    sub	r0, #1
    cmp	r1, r0
    bne	.L_loc_55
    b	.L_loc_133
.L_loc_55:
    bl	.L_loc_190
    .hword 0x0000   @ pad
.L_data_23:
    .word 0x0000F064
.L_loc_56:
    ldr	r0, .L_data_24
    cmp	r1, r0
    bne	.L_loc_57
    b	.L_loc_123
.L_loc_57:
    bl	.L_loc_190
.L_data_24:
    .word 0x0000F043
.L_loc_58:
    ldr	r0, .L_data_25
    cmp	r1, r0
    bne	.L_loc_59
    bl	.L_loc_137
.L_loc_59:
    cmp	r1, r0
    ble	.L_loc_60
    b	.L_loc_115
.L_loc_60:
    sub	r0, #1
    cmp	r1, r0
    bne	.L_loc_61
    b	.L_loc_135
.L_loc_61:
    bl	.L_loc_190
.L_data_25:
    .word 0x0000F054
.L_loc_62:
    ldr	r0, .L_data_26
    cmp	r1, r0
    bne	.L_loc_63
    b	.L_loc_132
.L_loc_63:
    cmp	r1, r0
    bgt	.L_loc_66
    sub	r0, #2
    cmp	r1, r0
    bne	.L_loc_64
    b	.L_loc_124
.L_loc_64:
    cmp	r1, r0
    ble	.L_loc_65
    b	.L_loc_136
.L_loc_65:
    movs	r2, #179
    lsl	r2, r2, #3
    add	r1, r6, r2
    mov	r0, r8
    ldrb	r4, [r1, #0]
    orr	r0, r4
    strb	r0, [r1, #0]
    ldr	r1, .L_data_27
    add	r0, r6, r1
    strh	r3, [r0, #0]
    ldrh	r1, [r6, #2]
    add	r2, #4
    add	r0, r6, r2
    strh	r1, [r0, #0]
    ldrh	r1, [r6, #4]
    ldr	r3, .L_data_28
    add	r0, r6, r3
    strh	r1, [r0, #0]
    ldrh	r1, [r6, #6]
    movs	r4, #180
    lsl	r4, r4, #3
    add	r0, r6, r4
    strh	r1, [r0, #0]
    movs	r0, #5
    neg	r0, r0
    ldrb	r6, [r5, #0]
    and	r0, r6
    bl	.L_loc_156
.L_data_26:
    .word 0x0000F05A
.L_data_27:
    .word 0x0000059A
.L_data_28:
    .word 0x0000059E
.L_loc_66:
    ldr	r0, .L_data_29
    cmp	r1, r0
    bne	.L_loc_67
    b	.L_loc_126
.L_loc_67:
    cmp	r1, r0
    bgt	.L_loc_69
    sub	r0, #6
    cmp	r1, r0
    bne	.L_loc_68
    b	.L_loc_114
.L_loc_68:
    bl	.L_loc_190
.L_data_29:
    .word 0x0000F061
.L_loc_69:
    ldr	r0, .L_data_30
    cmp	r1, r0
    bne	.L_loc_70
    bl	.L_loc_150
.L_loc_70:
    add	r0, #1
    cmp	r1, r0
    bne	.L_loc_71
    bl	.L_loc_151
.L_loc_71:
    bl	.L_loc_190
.L_data_30:
    .word 0x0000F062
.L_loc_72:
    ldr	r0, .L_data_31
    cmp	r1, r0
    bne	.L_loc_73
    bl	.L_loc_142
.L_loc_73:
    cmp	r1, r0
    bgt	.L_loc_84
    sub	r0, #46
    cmp	r1, r0
    bne	.L_loc_74
    b	.L_loc_125
.L_loc_74:
    cmp	r1, r0
    bgt	.L_loc_78
    sub	r0, #2
    cmp	r1, r0
    bne	.L_loc_75
    bl	.L_loc_148
.L_loc_75:
    cmp	r1, r0
    ble	.L_loc_76
    bl	.L_loc_149
.L_loc_76:
    sub	r0, #12
    cmp	r1, r0
    bne	.L_loc_77
    b	.L_loc_127
.L_loc_77:
    bl	.L_loc_190
.L_data_31:
    .word 0x0000F0A1
.L_loc_78:
    ldr	r0, .L_data_32
    cmp	r1, r0
    bne	.L_loc_79
    bl	.L_loc_147
.L_loc_79:
    cmp	r1, r0
    bgt	.L_loc_81
    sub	r0, #1
    cmp	r1, r0
    bne	.L_loc_80
    bl	.L_loc_146
.L_loc_80:
    bl	.L_loc_190
.L_data_32:
    .word 0x0000F082
.L_loc_81:
    ldr	r0, .L_data_33
    cmp	r1, r0
    bne	.L_loc_82
    bl	.L_loc_144
.L_loc_82:
    add	r0, #1
    cmp	r1, r0
    bne	.L_loc_83
    bl	.L_loc_145
.L_loc_83:
    bl	.L_loc_190
.L_data_33:
    .word 0x0000F091
.L_loc_84:
    ldr	r0, .L_data_34
    cmp	r1, r0
    bne	.L_loc_85
    bl	.L_loc_182
.L_loc_85:
    cmp	r1, r0
    bgt	.L_loc_90
    ldr	r0, .L_data_35
    cmp	r1, r0
    bne	.L_loc_86
    b	.L_loc_141
.L_loc_86:
    cmp	r1, r0
    bgt	.L_loc_88
    sub	r0, #15
    cmp	r1, r0
    bne	.L_loc_87
    bl	.L_loc_143
.L_loc_87:
    bl	.L_loc_190
.L_data_34:
    .word 0x0000FE02
.L_data_35:
    .word 0x0000F0B1
.L_loc_88:
    ldr	r0, .L_data_36
    cmp	r1, r0
    bne	.L_loc_89
    bl	.L_loc_181
.L_loc_89:
    bl	.L_loc_190
    .hword 0x0000   @ pad
.L_data_36:
    .word 0x0000FE01
.L_loc_90:
    ldr	r0, .L_data_37
    cmp	r1, r0
    bne	.L_loc_91
    bl	.L_loc_178
.L_loc_91:
    cmp	r1, r0
    bge	.L_loc_92
    bl	.L_loc_186
.L_loc_92:
    add	r0, #1
    cmp	r1, r0
    bne	.L_loc_93
    bl	.L_loc_179
.L_loc_93:
    add	r0, #1
    cmp	r1, r0
    bne	.L_loc_94
    bl	.L_loc_180
.L_loc_94:
    bl	.L_loc_190
    .hword 0x0000   @ pad
.L_data_37:
    .word 0x0000FE04
.L_loc_95:
    movs	r0, #211
    lsl	r0, r0, #2
    add	r1, r6, r0
    movs	r0, #5
    neg	r0, r0
    ldrb	r2, [r1, #0]
    and	r0, r2
    bl	.L_loc_185
.L_loc_96:
    ldr	r3, .L_data_38
    add	r1, r6, r3
    movs	r0, #2
    ldrb	r4, [r1, #0]
    orr	r0, r4
    strb	r0, [r1, #0]
    movs	r0, #211
    lsl	r0, r0, #2
    add	r1, r6, r0
    movs	r0, #5
    neg	r0, r0
    ldrb	r2, [r1, #0]
    and	r0, r2
    bl	.L_loc_185
.L_data_38:
    .word 0x0000034F
.L_loc_97:
    ldr	r0, .L_data_39
    ldr	r3, .L_data_40
    add	r2, r0, r3
    movs	r1, #4
    ldrb	r4, [r2, #0]
    orr	r1, r4
    strb	r1, [r2, #0]
    ldrh	r1, [r0, #2]
    add	r3, r0, #0
    cmp	r1, #2
    beq	.L_loc_100
    cmp	r1, #2
    bgt	.L_loc_98
    cmp	r1, #1
    beq	.L_loc_99
    b	.L_loc_103
.L_data_39:
    .word UnkRam_02020630
.L_data_40:
    .word 0x0000034F
.L_loc_98:
    cmp	r1, #3
    beq	.L_loc_101
    b	.L_loc_103
.L_loc_99:
    ldr	r0, .L_data_41
    ldr	r6, .L_data_42
    add	r0, r0, r6
    movs	r1, #31
    ldrb	r2, [r0, #0]
    and	r1, r2
    movs	r2, #64
    b	.L_loc_102
    .hword 0x0000
.L_data_41:
    .word Duelist
.L_data_42:
    .word 0x0000562F
.L_loc_100:
    ldr	r0, .L_data_43
    ldr	r4, .L_data_44
    add	r0, r0, r4
    movs	r1, #31
    ldrb	r6, [r0, #0]
    and	r1, r6
    movs	r2, #32
    b	.L_loc_102
.L_data_43:
    .word Duelist
.L_data_44:
    .word 0x0000562F
.L_loc_101:
    ldr	r0, .L_data_45
    ldr	r1, .L_data_46
    add	r0, r0, r1
    movs	r1, #31
    ldrb	r2, [r0, #0]
    and	r1, r2
    movs	r2, #96
.L_loc_102:
    orr	r1, r2
    strb	r1, [r0, #0]
.L_loc_103:
    movs	r4, #211
    lsl	r4, r4, #2
    add	r1, r3, r4
    movs	r0, #5
    neg	r0, r0
    ldrb	r6, [r1, #0]
    and	r0, r6
    bl	.L_loc_185
.L_data_45:
    .word Duelist
.L_data_46:
    .word 0x0000562F
.L_loc_104:
    movs	r1, #211
    lsl	r1, r1, #2
    add	r0, r6, r1
    movs	r1, #32
.L_loc_105:
    ldrb	r2, [r0, #0]
    orr	r1, r2
    movs	r2, #5
    neg	r2, r2
    and	r1, r2
    strb	r1, [r0, #0]
    movs	r0, #1
    bl	.L_loc_193
.L_loc_106:
    ldr	r2, .L_data_47
    movs	r3, #211
    lsl	r3, r3, #2
    add	r2, r2, r3
    movs	r0, #32
    ldrb	r4, [r2, #0]
    orr	r0, r4
    movs	r1, #64
    orr	r0, r1
    movs	r1, #5
    neg	r1, r1
    and	r0, r1
    strb	r0, [r2, #0]
    movs	r0, #1
    bl	.L_loc_193
    .hword 0x0000   @ pad
.L_data_47:
    .word UnkRam_02020630
.L_loc_107:
    ldr	r1, .L_data_48
    mov	r0, ip
    ldrh	r3, [r6, #2]
    sub	r2, r0, r3
    ldr	r0, .L_data_49
    mul	r0, r2
    add	r1, #4
    add	r0, r0, r1
    ldrh	r1, [r6, #4]
    str	r1, [r0, #0]
    movs	r0, #5
    neg	r0, r0
    ldrb	r4, [r5, #0]
    and	r0, r4
    bl	.L_loc_156
.L_data_48:
    .word Duelist
.L_data_49:
    .word DUELIST_SIZE
.L_loc_108:
    ldr	r1, .L_data_50
    ldr	r6, .L_data_51
    add	r2, r1, r6
    movs	r0, #64
    ldrb	r3, [r2, #0]
    orr	r0, r3
    strb	r0, [r2, #0]
    movs	r4, #211
    lsl	r4, r4, #2
    add	r1, r1, r4
    movs	r0, #5
    neg	r0, r0
    ldrb	r6, [r1, #0]
    and	r0, r6
    bl	.L_loc_185
.L_data_50:
    .word UnkRam_02020630
.L_data_51:
    .word 0x0000034F
.L_loc_109:
    ldrh	r2, [r6, #2]
    cmp	r2, #255
    beq	.L_loc_110
    movs	r0, #128
    add	r1, r0, #0
    and	r1, r2
    lsl	r1, r1, #16
    lsr	r1, r1, #23
    mov	r3, ip
    sub	r1, r3, r1
    and	r1, r3
    lsl	r3, r1, #7
    and	r3, r0
    movs	r0, #127
    and	r0, r2
    orr	r3, r0
    b	.L_loc_111
.L_loc_110:
    movs	r3, #255
.L_loc_111:
    ldr	r4, .L_data_52
    ldrh	r6, [r4, #6]
    lsl	r1, r6, #16
    ldrh	r0, [r4, #4]
    orr	r1, r0
    add	r0, r3, #0
    bl	F_0800F7D8
    movs	r1, #211
    lsl	r1, r1, #2
    add	r4, r4, r1
    movs	r0, #5
    neg	r0, r0
    ldrb	r2, [r4, #0]
    and	r0, r2
    bl	.L_loc_189
    .hword 0x0000   @ pad
.L_data_52:
    .word UnkRam_02020630
.L_loc_112:
    ldr	r1, .L_data_53
    ldr	r3, .L_data_54
    add	r1, r1, r3
    movs	r0, #32
    ldrb	r4, [r1, #0]
    orr	r0, r4
    strb	r0, [r1, #0]
    movs	r0, #211
    lsl	r0, r0, #2
    add	r1, r6, r0
    movs	r0, #5
    neg	r0, r0
    ldrb	r2, [r1, #0]
    and	r0, r2
    bl	.L_loc_185
.L_data_53:
    .word Duelist
.L_data_54:
    .word 0x0000562E
.L_loc_113:
    ldr	r1, .L_data_55
    ldr	r3, .L_data_56
    add	r1, r1, r3
    movs	r0, #33
    neg	r0, r0
    ldrb	r4, [r1, #0]
    and	r0, r4
    strb	r0, [r1, #0]
    ldr	r1, .L_data_57
    ldr	r6, .L_data_58
    add	r2, r1, r6
    movs	r0, #127
    ldrb	r3, [r2, #0]
    and	r0, r3
    strb	r0, [r2, #0]
    movs	r4, #211
    lsl	r4, r4, #2
    add	r1, r1, r4
    movs	r0, #5
    neg	r0, r0
    ldrb	r6, [r1, #0]
    and	r0, r6
    bl	.L_loc_185
.L_data_55:
    .word Duelist
.L_data_56:
    .word 0x0000562E
.L_data_57:
    .word UnkRam_02020630
.L_data_58:
    .word 0x0000034F
.L_loc_114:
    ldr	r2, .L_data_59
    movs	r0, #212
    lsl	r0, r0, #2
    add	r1, r2, r0
    movs	r0, #1
    ldrb	r3, [r1, #0]
    orr	r0, r3
    strb	r0, [r1, #0]
    movs	r4, #211
    lsl	r4, r4, #2
    add	r1, r2, r4
    movs	r0, #5
    neg	r0, r0
    ldrb	r6, [r1, #0]
    and	r0, r6
    bl	.L_loc_185
    .hword 0x0000   @ pad
.L_data_59:
    .word UnkRam_02020630
.L_loc_115:
    ldr	r2, .L_data_60
    movs	r0, #212
    lsl	r0, r0, #2
    add	r1, r2, r0
    movs	r0, #16
    ldrb	r3, [r1, #0]
    orr	r0, r3
    strb	r0, [r1, #0]
    movs	r4, #211
    lsl	r4, r4, #2
    add	r1, r2, r4
    movs	r0, #5
    neg	r0, r0
    ldrb	r6, [r1, #0]
    and	r0, r6
    bl	.L_loc_185
    .hword 0x0000   @ pad
.L_data_60:
    .word UnkRam_02020630
.L_loc_116:
    ldr	r1, .L_data_61
    ldr	r0, .L_data_62
    add	r2, r1, r0
    movs	r0, #16
    ldrb	r3, [r2, #0]
    orr	r0, r3
    strb	r0, [r2, #0]
    movs	r4, #211
    lsl	r4, r4, #2
    add	r1, r1, r4
    movs	r0, #5
    neg	r0, r0
    ldrb	r6, [r1, #0]
    and	r0, r6
    bl	.L_loc_185
.L_data_61:
    .word UnkRam_02020630
.L_data_62:
    .word 0x0000034D
.L_loc_117:
    ldr	r0, .L_data_63
    add	r1, r6, r0
    movs	r0, #32
    ldrb	r2, [r1, #0]
    orr	r0, r2
    strb	r0, [r1, #0]
    movs	r3, #211
    lsl	r3, r3, #2
    add	r1, r6, r3
    movs	r0, #5
    neg	r0, r0
    ldrb	r4, [r1, #0]
    and	r0, r4
    bl	.L_loc_185
    .hword 0x0000   @ pad
.L_data_63:
    .word 0x0000034D
.L_loc_118:
    ldr	r1, .L_data_64
    ldr	r6, .L_data_65
    add	r2, r1, r6
    movs	r0, #64
    ldrb	r3, [r2, #0]
    orr	r0, r3
    strb	r0, [r2, #0]
    movs	r4, #211
    lsl	r4, r4, #2
    add	r1, r1, r4
    movs	r0, #5
    neg	r0, r0
    ldrb	r6, [r1, #0]
    and	r0, r6
    bl	.L_loc_185
.L_data_64:
    .word UnkRam_02020630
.L_data_65:
    .word 0x0000034D
.L_loc_119:
    ldr	r0, .L_data_66
    add	r1, r6, r0
    movs	r0, #128
    ldrb	r2, [r1, #0]
    orr	r0, r2
    strb	r0, [r1, #0]
    movs	r3, #211
    lsl	r3, r3, #2
    add	r1, r6, r3
    movs	r0, #5
    neg	r0, r0
    ldrb	r4, [r1, #0]
    and	r0, r4
    bl	.L_loc_185
    .hword 0x0000   @ pad
.L_data_66:
    .word 0x0000034D
.L_loc_120:
    ldr	r1, .L_data_67
    ldr	r6, .L_data_68
    add	r2, r1, r6
    movs	r0, #1
    ldrb	r3, [r2, #0]
    orr	r0, r3
    strb	r0, [r2, #0]
    movs	r4, #211
    lsl	r4, r4, #2
    add	r1, r1, r4
    movs	r0, #5
    neg	r0, r0
    ldrb	r6, [r1, #0]
    and	r0, r6
    bl	.L_loc_185
.L_data_67:
    .word UnkRam_02020630
.L_data_68:
    .word 0x0000034E
.L_loc_121:
    ldr	r1, .L_data_69
    ldr	r0, .L_data_70
    add	r2, r1, r0
    movs	r0, #2
    ldrb	r3, [r2, #0]
    orr	r0, r3
    strb	r0, [r2, #0]
    movs	r4, #211
    lsl	r4, r4, #2
    add	r1, r1, r4
    movs	r0, #5
    neg	r0, r0
    ldrb	r6, [r1, #0]
    and	r0, r6
    bl	.L_loc_185
.L_data_69:
    .word UnkRam_02020630
.L_data_70:
    .word 0x0000034E
.L_loc_122:
    ldr	r0, .L_data_71
    add	r1, r6, r0
    movs	r0, #0
    strh	r0, [r1, #0]
    movs	r2, #211
    lsl	r2, r2, #2
    add	r1, r6, r2
    sub	r0, #5
    bl	.L_loc_184
.L_data_71:
    .word SysState_unk_202_0
.L_loc_123:
    ldr	r2, .L_data_72
    movs	r4, #212
    lsl	r4, r4, #2
    add	r1, r2, r4
    movs	r0, #4
    ldrb	r6, [r1, #0]
    orr	r0, r6
    strb	r0, [r1, #0]
    movs	r0, #211
    lsl	r0, r0, #2
    add	r1, r2, r0
    movs	r0, #5
    neg	r0, r0
    ldrb	r2, [r1, #0]
    and	r0, r2
    bl	.L_loc_185
    .hword 0x0000   @ pad
.L_data_72:
    .word UnkRam_02020630
.L_loc_124:
    movs	r3, #179
    lsl	r3, r3, #3
    add	r1, r6, r3
    movs	r0, #2
    ldrb	r4, [r1, #0]
    orr	r0, r4
    strb	r0, [r1, #0]
    ldrh	r1, [r6, #2]
    ldr	r2, .L_data_73
    add	r0, r6, r2
    strh	r1, [r0, #0]
    movs	r3, #211
    lsl	r3, r3, #2
    add	r1, r6, r3
    movs	r0, #5
    neg	r0, r0
    ldrb	r4, [r1, #0]
    and	r0, r4
    bl	.L_loc_185
.L_data_73:
    .word 0x000005A2
.L_loc_125:
    ldr	r0, .L_data_74
    add	r1, r6, r0
    movs	r0, #64
    ldrb	r2, [r1, #0]
    orr	r0, r2
    strb	r0, [r1, #0]
    movs	r3, #211
    lsl	r3, r3, #2
    add	r1, r6, r3
    movs	r0, #5
    neg	r0, r0
    ldrb	r4, [r1, #0]
    and	r0, r4
    bl	.L_loc_185
    .hword 0x0000   @ pad
.L_data_74:
    .word 0x00000351
.L_loc_126:
    ldr	r0, .L_data_75
    add	r2, r6, r0
    ldrb	r3, [r6, #2]
    lsl	r1, r3, #1
    movs	r0, #1
    ldrb	r4, [r2, #0]
    and	r0, r4
    orr	r0, r1
    strb	r0, [r2, #0]
    movs	r0, #211
    lsl	r0, r0, #2
    add	r1, r6, r0
    movs	r0, #5
    neg	r0, r0
    ldrb	r2, [r1, #0]
    and	r0, r2
    bl	.L_loc_185
.L_data_75:
    .word 0x00000594
.L_loc_127:
    ldr	r1, .L_data_76
    ldr	r3, .L_data_77
    add	r2, r1, r3
    movs	r0, #1
    ldrb	r4, [r2, #0]
    orr	r0, r4
    strb	r0, [r2, #0]
    movs	r6, #211
    lsl	r6, r6, #2
    add	r1, r1, r6
    movs	r0, #5
    neg	r0, r0
    ldrb	r2, [r1, #0]
    and	r0, r2
    bl	.L_loc_185
.L_data_76:
    .word UnkRam_02020630
.L_data_77:
    .word 0x00000352
.L_loc_128:
    ldr	r1, .L_data_78
    ldr	r3, .L_data_79
    add	r1, r1, r3
    movs	r0, #1
    ldrb	r4, [r1, #0]
    orr	r0, r4
    strb	r0, [r1, #0]
    ldr	r1, .L_data_80
    movs	r6, #211
    lsl	r6, r6, #2
    add	r1, r1, r6
    movs	r0, #5
    neg	r0, r0
    ldrb	r2, [r1, #0]
    and	r0, r2
    bl	.L_loc_191
    .hword 0x0000
.L_data_78:
    .word Duelist
.L_data_79:
    .word 0x00005630
.L_data_80:
    .word UnkRam_02020630
.L_loc_129:
    ldr	r1, .L_data_81
    movs	r3, #211
    lsl	r3, r3, #2
    add	r1, r1, r3
    movs	r0, #5
    neg	r0, r0
    ldrb	r4, [r1, #0]
    and	r0, r4
    bl	.L_loc_191
.L_data_81:
    .word UnkRam_02020630
.L_loc_130:
    ldr	r0, .L_data_82
    add	r2, r6, r0
    ldrb	r1, [r2, #0]
    lsl	r0, r1, #26
    cmp	r0, #0
    bge	.L_loc_131
    bl	.L_loc_183
.L_loc_131:
    movs	r0, #32
    orr	r0, r1
    strb	r0, [r2, #0]
    bl	.L_loc_183
    .hword 0x0000   @ pad
.L_data_82:
    .word 0x0000034F
.L_loc_132:
    ldr	r0, .L_data_83
    add	r1, r6, #2
    movs	r2, #104
    bl	LoadDataInWordChuncks
    bl	F_0806C28C
    movs	r4, #211
    lsl	r4, r4, #2
    add	r1, r6, r4
    movs	r0, #5
    neg	r0, r0
    ldrb	r6, [r1, #0]
    and	r0, r6
    bl	.L_loc_185
.L_data_83:
    .word MonsterRecord
.L_loc_133:
    bl	NormalizeDuelActionParams
    ldr	r1, .L_data_84
    movs	r0, #212
    lsl	r0, r0, #2
    add	r2, r1, r0
    movs	r0, #2
    ldrb	r3, [r2, #0]
    orr	r0, r3
    strb	r0, [r2, #0]
    ldr	r4, .L_data_85
    add	r2, r1, r4
    movs	r0, #0
    strb	r0, [r2, #0]
    movs	r6, #211
    lsl	r6, r6, #2
    add	r1, r1, r6
    sub	r0, #5
    ldrb	r2, [r1, #0]
    and	r0, r2
    bl	.L_loc_185
.L_data_84:
    .word UnkRam_02020630
.L_data_85:
    .word 0x000005DC
.L_loc_134:
    ldr	r4, .L_data_86
    add	r1, r6, #2
    add	r0, r4, #0
    movs	r2, #24
    bl	LoadDataInWordChuncks
    add	r0, r4, #0
    bl	F_080277AC
    ldr	r0, .L_data_87
    ldrh	r3, [r4, #50]
    and	r0, r3
    strh	r0, [r4, #50]
    add	r4, #51
    movs	r0, #3
    neg	r0, r0
    ldrb	r1, [r4, #0]
    and	r0, r1
    strb	r0, [r4, #0]
    movs	r2, #212
    lsl	r2, r2, #2
    add	r1, r6, r2
    movs	r0, #8
    ldrb	r3, [r1, #0]
    orr	r0, r3
    strb	r0, [r1, #0]
    movs	r4, #211
    lsl	r4, r4, #2
    add	r1, r6, r4
    movs	r0, #5
    neg	r0, r0
    ldrb	r6, [r1, #0]
    and	r0, r6
    bl	.L_loc_185
    .hword 0x0000
.L_data_86:
    .word UnkRam_0202048C
.L_data_87:
    .word 0xFFFFFE03
.L_loc_135:
    ldr	r4, .L_data_88
    ldrh	r1, [r4, #4]
    lsl	r0, r1, #16
    ldrh	r2, [r4, #2]
    orr	r0, r2
    ldrh	r3, [r4, #8]
    lsl	r1, r3, #16
    ldrh	r6, [r4, #6]
    orr	r1, r6
    bl	TriggerCardEffectEventAtLocation
    movs	r0, #212
    lsl	r0, r0, #2
    add	r1, r4, r0
    movs	r0, #16
    ldrb	r2, [r1, #0]
    orr	r0, r2
    strb	r0, [r1, #0]
    movs	r3, #211
    lsl	r3, r3, #2
    add	r1, r4, r3
    movs	r0, #5
    neg	r0, r0
    ldrb	r4, [r1, #0]
    and	r0, r4
    bl	.L_loc_185
    .hword 0x0000   @ pad
.L_data_88:
    .word UnkRam_02020630
.L_loc_136:
    mov	r2, sp
    ldr	r4, .L_data_89
    movs	r1, #1
    ldrb	r6, [r4, #2]
    and	r1, r6
    movs	r0, #2
    neg	r0, r0
    ldrb	r3, [r2, #0]
    and	r0, r3
    orr	r0, r1
    strb	r0, [r2, #0]
    movs	r1, #63
    ldrh	r6, [r4, #4]
    and	r1, r6
    lsl	r1, r1, #13
    ldr	r0, [sp, #0]
    ldr	r2, .L_data_90
    and	r0, r2
    orr	r0, r1
    str	r0, [sp, #0]
    mov	r1, sp
    movs	r2, #255
    lsl	r2, r2, #1
    add	r0, r2, #0
    ldrh	r3, [r1, #0]
    orr	r0, r3
    strh	r0, [r1, #0]
    mov	r2, sp
    ldrb	r1, [r2, #1]
    movs	r0, #31
    neg	r0, r0
    and	r0, r1
    strb	r0, [r2, #1]
    mov	r1, sp
    ldrh	r0, [r4, #6]
    strh	r0, [r1, #4]
    ldrh	r0, [r4, #8]
    strh	r0, [r1, #6]
    mov	r0, sp
    bl	F_080277AC
    mov	r0, sp
    ldrb	r0, [r0, #0]
    lsl	r0, r0, #31
    lsr	r0, r0, #31
    ldr	r1, [sp, #0]
    lsl	r1, r1, #13
    lsr	r1, r1, #26
    mov	r3, sp
    mov	r2, sp
    ldrh	r2, [r2, #6]
    lsl	r2, r2, #16
    ldrh	r3, [r3, #4]
    orr	r2, r3
    bl	TriggerCardEffectEvent
    bl	.L_loc_187
.L_data_89:
    .word UnkRam_02020630
.L_data_90:
    .word 0xFFF81FFF
.L_loc_137:
    ldr	r4, .L_data_91
    add	r1, r6, #2
    add	r0, r4, #0
    movs	r2, #24
    bl	LoadDataInWordChuncks
    add	r0, r4, #0
    bl	F_080277AC
    add	r0, r4, #0
    sub	r0, #24
    add	r1, r4, #0
    movs	r2, #24
    bl	LoadDataInWordChuncks
    ldr	r0, .L_data_92
    ldrh	r2, [r4, #26]
    and	r0, r2
    strh	r0, [r4, #26]
    movs	r0, #2
    ldrb	r3, [r4, #27]
    orr	r0, r3
    strb	r0, [r4, #27]
    movs	r4, #212
    lsl	r4, r4, #2
    add	r1, r6, r4
    movs	r0, #8
    ldrb	r2, [r1, #0]
    orr	r0, r2
    strb	r0, [r1, #0]
    movs	r3, #211
    lsl	r3, r3, #2
    add	r1, r6, r3
    movs	r0, #5
    neg	r0, r0
    ldrb	r4, [r1, #0]
    and	r0, r4
    bl	.L_loc_185
    .hword 0x0000
.L_data_91:
    .word UnkRam_020204A4
.L_data_92:
    .word 0xFFFFFE03
.L_loc_138:
    ldr	r1, .L_data_93
    ldr	r2, .L_data_94
    add	r0, r1, r2
    ldr	r0, [r0, #0]
    lsl	r0, r0, #13
    lsr	r0, r0, #26
    lsl	r4, r0, #25
    movs	r0, #128
    lsl	r0, r0, #24
    orr	r4, r0
    ldr	r3, .L_data_95
    add	r0, r1, r3
    ldrb	r0, [r0, #0]
    lsl	r0, r0, #27
    lsr	r0, r0, #28
    lsl	r0, r0, #21
    orr	r4, r0
    ldrh	r2, [r6, #2]
    add	r0, r2, #0
    add	r5, r1, #0
    cmp	r0, #255
    beq	.L_loc_139
    movs	r0, #128
    add	r1, r0, #0
    and	r1, r2
    lsl	r1, r1, #16
    lsr	r1, r1, #23
    mov	r6, ip
    sub	r1, r6, r1
    and	r1, r6
    lsl	r3, r1, #7
    and	r3, r0
    movs	r0, #127
    and	r0, r2
    orr	r3, r0
    orr	r3, r4
    b	.L_loc_140
    .hword 0x0000
.L_data_93:
    .word EffectContext
.L_data_94:
    .word 0x0000078C
.L_data_95:
    .word 0x0000078D
.L_loc_139:
    add	r3, r4, #0
    orr	r3, r0
.L_loc_140:
    movs	r0, #242
    lsl	r0, r0, #3
    add	r2, r5, r0
    ldr	r1, .L_data_96
    add	r0, r5, r1
    ldrh	r0, [r0, #0]
    lsl	r1, r0, #16
    ldrh	r2, [r2, #0]
    orr	r1, r2
    add	r0, r3, #0
    bl	TriggerCardEffectEventAtLocation
    ldr	r2, .L_data_97
    add	r0, r5, r2
    ldr	r3, .L_data_98
    add	r1, r5, r3
    movs	r2, #24
    bl	LoadDataInWordChuncks
    ldr	r2, .L_data_99
    movs	r4, #212
    lsl	r4, r4, #2
    add	r1, r2, r4
    movs	r0, #16
    ldrb	r6, [r1, #0]
    orr	r0, r6
    strb	r0, [r1, #0]
    movs	r0, #211
    lsl	r0, r0, #2
    add	r1, r2, r0
    movs	r0, #5
    neg	r0, r0
    ldrb	r2, [r1, #0]
    and	r0, r2
    bl	.L_loc_185
.L_data_96:
    .word 0x00000792
.L_data_97:
    .word 0x000007A4
.L_data_98:
    .word 0x0000078C
.L_data_99:
    .word UnkRam_02020630
.L_loc_141:
    ldrh	r3, [r6, #4]
    lsl	r1, r3, #16
    ldrh	r4, [r6, #2]
    orr	r1, r4
    add	r0, r1, #0
    bl	TriggerCardEffectEventAtLocation
    movs	r0, #211
    lsl	r0, r0, #2
    add	r1, r6, r0
    movs	r0, #5
    neg	r0, r0
    ldrb	r2, [r1, #0]
    and	r0, r2
    bl	.L_loc_185
.L_loc_142:
    ldrh	r1, [r6, #2]
    add	r2, r6, #4
    movs	r0, #0
    movs	r3, #8
    bl	ApplyTargetSelectRequest
    ldr	r0, .L_data_100
    ldr	r3, .L_data_101
    add	r0, r0, r3
    mov	r1, r8
    ldrb	r4, [r0, #0]
    orr	r1, r4
    strb	r1, [r0, #0]
    movs	r0, #5
    neg	r0, r0
    ldrb	r6, [r5, #0]
    and	r0, r6
    b	.L_loc_156
.L_data_100:
    .word Duelist
.L_data_101:
    .word 0x00005641
.L_loc_143:
    ldr	r0, .L_data_102
    ldr	r4, .L_data_103
    add	r1, r4, #0
    movs	r2, #16
    bl	LoadDataInWordChuncks
    ldr	r0, .L_data_104
    add	r1, r4, r0
    movs	r0, #1
    ldrb	r2, [r1, #0]
    orr	r0, r2
    strb	r0, [r1, #0]
    ldr	r3, .L_data_105
    add	r1, r4, r3
    movs	r0, #127
    ldrb	r6, [r1, #0]
    and	r0, r6
    strb	r0, [r1, #0]
    ldr	r0, .L_data_106
    add	r4, r4, r0
    bl	.L_loc_188
.L_data_102:
    .word UnkRam_020278A6
.L_data_103:
    .word UnkRam_02020632
.L_data_104:
    .word 0x0000034F
.L_data_105:
    .word 0x0000034D
.L_data_106:
    .word 0x0000034A
.L_loc_144:
    ldr	r4, .L_data_107
    ldr	r2, .L_data_108
    add	r1, r4, r2
    add	r0, r4, #0
    movs	r2, #48
    bl	LoadDataInWordChuncks
    add	r0, r4, #0
    bl	F_080277AC
    add	r0, r4, #0
    add	r0, #24
    bl	F_080277AC
    ldr	r3, .L_data_109
    add	r0, r4, r3
    add	r2, r4, #0
    add	r2, #60
    movs	r1, #1
    ldrb	r6, [r0, #4]
    and	r1, r6
    ldrb	r0, [r0, #2]
    lsl	r0, r0, #1
    orr	r0, r1
    strb	r0, [r2, #0]
    add	r1, r4, #0
    add	r1, #57
    movs	r0, #0
    strb	r0, [r1, #0]
    ldr	r0, .L_data_110
    add	r1, r4, r0
    movs	r0, #8
    ldrb	r2, [r1, #0]
    orr	r0, r2
    strb	r0, [r1, #0]
    ldr	r3, .L_data_111
    add	r4, r4, r3
    movs	r0, #5
    neg	r0, r0
    ldrb	r6, [r4, #0]
    and	r0, r6
    bl	.L_loc_189
    .hword 0x0000
.L_data_107:
    .word UnkRam_02020BD4
.L_data_108:
    .word 0xFFFFFA62
.L_data_109:
    .word 0xFFFFFA5C
.L_data_110:
    .word 0xFFFFFDAD
.L_data_111:
    .word 0xFFFFFDA8
.L_loc_145:
    ldr	r4, .L_data_112
    ldr	r0, .L_data_113
    add	r1, r4, r0
    movs	r0, #16
    ldrb	r2, [r1, #0]
    orr	r0, r2
    strb	r0, [r1, #0]
    ldr	r3, .L_data_114
    add	r1, r4, r3
    movs	r0, #127
    ldrb	r6, [r1, #0]
    and	r0, r6
    strb	r0, [r1, #0]
    ldr	r5, .L_data_115
    add	r1, r4, #2
    add	r0, r5, #0
    movs	r2, #24
    bl	LoadDataInWordChuncks
    add	r0, r5, #0
    bl	F_080277AC
    ldrb	r2, [r5, #0]
    lsl	r0, r2, #31
    lsr	r0, r0, #31
    movs	r1, #1
    sub	r1, r1, r0
    movs	r0, #1
    and	r1, r0
    movs	r0, #2
    neg	r0, r0
    and	r0, r2
    orr	r0, r1
    strb	r0, [r5, #0]
    movs	r0, #211
    lsl	r0, r0, #2
    add	r4, r4, r0
    bl	.L_loc_188
    .hword 0x0000
.L_data_112:
    .word UnkRam_02020630
.L_data_113:
    .word 0x00000351
.L_data_114:
    .word 0x0000034F
.L_data_115:
    .word UnkRam_0202048C
.L_loc_146:
    ldr	r4, .L_data_116
    ldr	r2, .L_data_117
    add	r1, r4, r2
    add	r0, r4, #0
    movs	r2, #48
    bl	LoadDataInWordChuncks
    add	r0, r4, #0
    bl	F_080277AC
    add	r0, r4, #0
    add	r0, #24
    bl	F_080277AC
    ldr	r3, .L_data_118
    add	r0, r4, r3
    add	r2, r4, #0
    add	r2, #60
    movs	r1, #1
    ldrb	r6, [r0, #4]
    and	r1, r6
    ldrb	r0, [r0, #2]
    lsl	r0, r0, #1
    orr	r0, r1
    strb	r0, [r2, #0]
    add	r1, r4, #0
    add	r1, #58
    movs	r0, #0
    strb	r0, [r1, #0]
    ldr	r0, .L_data_119
    add	r1, r4, r0
    movs	r0, #2
    ldrb	r2, [r1, #0]
    orr	r0, r2
    strb	r0, [r1, #0]
    ldr	r3, .L_data_120
    add	r4, r4, r3
    movs	r0, #5
    neg	r0, r0
    ldrb	r6, [r4, #0]
    and	r0, r6
    bl	.L_loc_189
    .hword 0x0000
.L_data_116:
    .word UnkRam_02020BD4
.L_data_117:
    .word 0xFFFFFA62
.L_data_118:
    .word 0xFFFFFA5C
.L_data_119:
    .word 0xFFFFFDAD
.L_data_120:
    .word 0xFFFFFDA8
.L_loc_147:
    ldr	r0, .L_data_121
    add	r1, r6, r0
    movs	r0, #4
    ldrb	r2, [r1, #0]
    orr	r0, r2
    strb	r0, [r1, #0]
    ldr	r3, .L_data_122
    add	r1, r6, r3
    movs	r0, #127
    ldrb	r4, [r1, #0]
    and	r0, r4
    strb	r0, [r1, #0]
    ldr	r4, .L_data_123
    add	r1, r6, #2
    add	r0, r4, #0
    movs	r2, #24
    bl	LoadDataInWordChuncks
    add	r0, r4, #0
    bl	F_080277AC
    movs	r0, #211
    lsl	r0, r0, #2
    add	r1, r6, r0
    movs	r0, #5
    neg	r0, r0
    ldrb	r2, [r1, #0]
    and	r0, r2
    bl	.L_loc_185
.L_data_121:
    .word 0x00000351
.L_data_122:
    .word 0x0000034F
.L_data_123:
    .word UnkRam_0202048C
.L_loc_148:
    ldr	r3, .L_data_124
    add	r4, r6, r3
    add	r1, r6, #6
    add	r0, r4, #0
    movs	r2, #48
    bl	LoadDataInWordChuncks
    add	r0, r4, #0
    bl	F_080277AC
    movs	r4, #188
    lsl	r4, r4, #3
    add	r2, r6, r4
    movs	r1, #1
    ldrb	r0, [r6, #4]
    and	r1, r0
    ldrb	r3, [r6, #2]
    lsl	r0, r3, #1
    orr	r0, r1
    strb	r0, [r2, #0]
    sub	r4, #1
    add	r1, r6, r4
    movs	r0, #0
    strb	r0, [r1, #0]
    ldr	r0, .L_data_125
    add	r1, r6, r0
    movs	r0, #32
    ldrb	r2, [r1, #0]
    orr	r0, r2
    strb	r0, [r1, #0]
    movs	r3, #211
    lsl	r3, r3, #2
    add	r1, r6, r3
    movs	r0, #5
    neg	r0, r0
    ldrb	r4, [r1, #0]
    and	r0, r4
    b	.L_loc_185
.L_data_124:
    .word EffectContext_hook_args
.L_data_125:
    .word 0x00000351
.L_loc_149:
    ldr	r5, .L_data_126
    ldrh	r6, [r5, #4]
    lsl	r3, r6, #16
    ldrh	r0, [r5, #8]
    lsl	r6, r0, #16
    ldrh	r1, [r5, #6]
    orr	r6, r1
    add	r4, sp, #24
    ldrh	r2, [r5, #2]
    orr	r3, r2
    ldrb	r0, [r5, #2]
    lsl	r1, r0, #1
    ldr	r0, .L_data_127
    ldrh	r2, [r4, #0]
    and	r0, r2
    orr	r0, r1
    strh	r0, [r4, #0]
    lsr	r1, r3, #31
    movs	r0, #2
    neg	r0, r0
    ldrb	r2, [r4, #0]
    and	r0, r2
    orr	r0, r1
    strb	r0, [r4, #0]
    movs	r1, #240
    lsl	r1, r1, #17
    and	r1, r3
    lsr	r1, r1, #20
    ldrb	r2, [r4, #1]
    movs	r0, #31
    neg	r0, r0
    and	r0, r2
    orr	r0, r1
    strb	r0, [r4, #1]
    ldrb	r1, [r4, #2]
    movs	r0, #9
    neg	r0, r0
    and	r0, r1
    movs	r1, #17
    neg	r1, r1
    and	r0, r1
    strb	r0, [r4, #2]
    movs	r0, #252
    lsl	r0, r0, #23
    and	r3, r0
    lsr	r3, r3, #12
    ldr	r0, [sp, #24]
    ldr	r1, .L_data_128
    and	r0, r1
    orr	r0, r3
    str	r0, [sp, #24]
    strh	r6, [r4, #4]
    lsr	r6, r6, #16
    strh	r6, [r4, #6]
    add	r0, r4, #0
    bl	F_080277AC
    ldrb	r3, [r4, #0]
    lsl	r0, r3, #31
    lsr	r0, r0, #31
    ldr	r1, [sp, #24]
    lsl	r1, r1, #13
    lsr	r1, r1, #26
    ldrh	r6, [r4, #6]
    lsl	r2, r6, #16
    ldrh	r3, [r4, #4]
    orr	r2, r3
    bl	TriggerCardEffectEvent
    ldrb	r6, [r4, #0]
    lsl	r0, r6, #31
    ldr	r1, [sp, #24]
    lsl	r1, r1, #13
    lsr	r1, r1, #26
    lsl	r1, r1, #25
    orr	r0, r1
    ldrb	r1, [r4, #1]
    lsl	r1, r1, #27
    lsr	r1, r1, #28
    lsl	r1, r1, #21
    orr	r0, r1
    ldrh	r2, [r4, #0]
    lsl	r1, r2, #23
    lsr	r1, r1, #24
    orr	r0, r1
    ldrh	r3, [r4, #6]
    lsl	r1, r3, #16
    ldrh	r4, [r4, #4]
    orr	r1, r4
    bl	TriggerCardEffectEventAtLocation
    movs	r4, #211
    lsl	r4, r4, #2
    add	r5, r5, r4
    movs	r0, #5
    neg	r0, r0
    ldrb	r6, [r5, #0]
    and	r0, r6
    b	.L_loc_156
    .hword 0x0000
.L_data_126:
    .word UnkRam_02020630
.L_data_127:
    .word 0xFFFFFE01
.L_data_128:
    .word 0xFFF81FFF
.L_loc_150:
    ldr	r5, .L_data_129
    ldrh	r1, [r5, #2]
    lsl	r0, r1, #1
    add	r0, r0, r1
    lsl	r0, r0, #3
    movs	r2, #213
    lsl	r2, r2, #2
    add	r4, r5, r2
    add	r0, r0, r4
    add	r1, r5, #4
    movs	r2, #24
    bl	LoadDataInWordChuncks
    ldrh	r3, [r5, #2]
    lsl	r0, r3, #1
    add	r0, r0, r3
    lsl	r0, r0, #3
    add	r0, r0, r4
    bl	F_080277AC
    movs	r4, #211
    lsl	r4, r4, #2
    add	r1, r5, r4
    movs	r0, #5
    neg	r0, r0
    ldrb	r6, [r1, #0]
    and	r0, r6
    b	.L_loc_185
.L_data_129:
    .word UnkRam_02020630
.L_loc_151:
    ldr	r4, .L_data_130
    add	r0, r4, #0
    movs	r1, #0
    bl	F_080083F8
    sub	r1, r4, #3
    movs	r0, #128
    ldrb	r2, [r1, #0]
    orr	r0, r2
    strb	r0, [r1, #0]
    sub	r4, #8
    movs	r0, #5
    neg	r0, r0
    ldrb	r3, [r4, #0]
    and	r0, r3
    b	.L_loc_189
.L_data_130:
    .word UnkRam_02020984
.L_loc_152:
    movs	r4, #213
    lsl	r4, r4, #2
    add	r0, r6, r4
    movs	r1, #1
    bl	F_080083F8
    ldr	r0, .L_data_131
    add	r1, r6, r0
    movs	r0, #128
    ldrb	r2, [r1, #0]
    orr	r0, r2
    strb	r0, [r1, #0]
    movs	r0, #5
    neg	r0, r0
    ldrb	r3, [r5, #0]
    and	r0, r3
    b	.L_loc_156
    .hword 0x0000   @ pad
.L_data_131:
    .word 0x00000351
.L_loc_153:
    movs	r0, #0
    bl	SendPlayerMonsterZones
    ldr	r1, .L_data_132
    movs	r4, #211
    lsl	r4, r4, #2
    add	r1, r1, r4
    movs	r0, #5
    neg	r0, r0
    ldrb	r6, [r1, #0]
    and	r0, r6
    b	.L_loc_185
.L_data_132:
    .word UnkRam_02020630
.L_loc_154:
    movs	r0, #0
    bl	SendPlayerHand
.L_loc_155:
    movs	r0, #5
    neg	r0, r0
    ldrb	r1, [r5, #0]
    and	r0, r1
.L_loc_156:
    strb	r0, [r5, #0]
    movs	r0, #1
    b	.L_loc_193
.L_loc_157:
    movs	r0, #0
    bl	SendPlayerGraveyard
    b	.L_loc_183
.L_loc_158:
    movs	r0, #0
    bl	SendPlayerFusionDeck
    ldr	r1, .L_data_133
    movs	r4, #211
    lsl	r4, r4, #2
    add	r1, r1, r4
    movs	r0, #5
    neg	r0, r0
    ldrb	r6, [r1, #0]
    and	r0, r6
    b	.L_loc_185
.L_data_133:
    .word UnkRam_02020630
.L_loc_159:
    movs	r0, #0
    bl	SendPlayerRemovedZone
    movs	r0, #211
    lsl	r0, r0, #2
    add	r1, r6, r0
    movs	r0, #5
    neg	r0, r0
    ldrb	r2, [r1, #0]
    and	r0, r2
    b	.L_loc_185
.L_loc_160:
    ldr	r0, .L_data_134
    ldrh	r1, [r0, #2]
    lsr	r4, r1, #8
    lsl	r1, r1, #24
    lsr	r7, r1, #24
    movs	r1, #1
    sub	r4, r1, r4
    add	r3, r0, #0
    cmp	r7, #0
    beq	.L_loc_162
    ldr	r6, .L_data_135
    mov	r8, r6
    ldr	r0, .L_data_136
    add	r1, r4, #0
    mul	r1, r0
    ldr	r0, .L_data_137
    add	r0, #36
    add	r2, r1, r0
    lsl	r1, r4, #1
    add	r0, r3, #2
    add	r3, r1, r0
    ldr	r0, .L_data_138
    mov	r9, r0
    add	r5, r7, #0
.L_loc_161:
    mov	r1, r8
    ldrh	r6, [r3, #0]
    and	r1, r6
    mov	r0, r9
    ldrh	r6, [r2, #0]
    and	r0, r6
    orr	r0, r1
    strh	r0, [r2, #0]
    add	r2, #80
    add	r3, #2
    sub	r5, #1
    cmp	r5, #0
    bne	.L_loc_161
.L_loc_162:
    ldr	r0, .L_data_136
    add	r1, r4, #0
    mul	r1, r0
    ldr	r0, .L_data_137
    add	r1, r1, r0
    movs	r0, #127
    and	r7, r0
    movs	r0, #128
    neg	r0, r0
    ldrb	r2, [r1, #27]
    and	r0, r2
    orr	r0, r7
    strb	r0, [r1, #27]
    ldr	r0, .L_data_139
    bl	QueueDuelCommandNoArgs
    ldr	r1, .L_data_134
    ldr	r3, .L_data_140
    add	r2, r1, r3
    movs	r0, #4
    ldrb	r4, [r2, #0]
    orr	r0, r4
    strb	r0, [r2, #0]
    movs	r6, #211
    lsl	r6, r6, #2
    add	r1, r1, r6
    movs	r0, #5
    neg	r0, r0
    ldrb	r2, [r1, #0]
    and	r0, r2
    b	.L_loc_185
    .hword 0x0000
.L_data_134:
    .word UnkRam_02020630
.L_data_135:
    .word DuelCard_card_MASK
.L_data_136:
    .word DUELIST_SIZE
.L_data_137:
    .word Duelist
.L_data_138:
    .word 0xFFFF8000
.L_data_139:
    .word 0x0000F031
.L_data_140:
    .word 0x0000034E
.L_loc_163:
    ldrh	r0, [r6, #2]
    lsr	r4, r0, #8
    lsl	r0, r0, #24
    lsr	r7, r0, #24
    movs	r0, #1
    sub	r4, r0, r4
    movs	r5, #0
    cmp	r5, r7
    bge	.L_loc_165
    ldr	r0, .L_data_141
    ldr	r3, .L_data_142
    mov	r8, r3
    movs	r6, #255
    mov	ip, r6
    add	r6, r0, #4
    ldr	r0, .L_data_143
    ldr	r1, .L_data_144
    add	r0, r0, r1
    mov	sl, r0
    movs	r1, #1
    add	r0, r4, #0
    and	r0, r1
    lsl	r0, r0, #7
    mov	r9, r0
.L_loc_164:
    ldrh	r1, [r6, #0]
    mov	r0, r8
    mul	r0, r4
    add	r0, r5, r0
    add	r0, sl
    strb	r1, [r0, #0]
    movs	r0, #127
    and	r0, r1
    lsl	r3, r0, #2
    add	r3, r3, r0
    lsl	r3, r3, #4
    movs	r0, #128
    and	r1, r0
    lsl	r1, r1, #16
    lsr	r1, r1, #23
    mov	r0, r8
    mul	r0, r1
    add	r3, r3, r0
    ldr	r2, .L_data_143
    add	r3, r3, r2
    movs	r1, #15
    mov	r0, r9
    orr	r0, r1
    mov	r1, ip
    and	r0, r1
    lsl	r0, r0, #12
    ldr	r1, [r3, #48]
    ldr	r2, .L_data_145
    and	r1, r2
    orr	r1, r0
    str	r1, [r3, #48]
    add	r1, r5, #0
    mov	r2, ip
    and	r1, r2
    lsl	r1, r1, #4
    ldr	r0, .L_data_146
    ldrh	r2, [r3, #50]
    and	r0, r2
    orr	r0, r1
    strh	r0, [r3, #50]
    add	r6, #2
    add	r5, #1
    cmp	r5, r7
    blt	.L_loc_164
.L_loc_165:
    ldr	r0, .L_data_142
    add	r3, r4, #0
    mul	r3, r0
    ldr	r4, .L_data_143
    add	r3, r3, r4
    lsl	r2, r7, #16
    lsr	r1, r2, #16
    movs	r0, #1
    and	r1, r0
    lsl	r1, r1, #7
    movs	r0, #127
    ldrb	r6, [r3, #27]
    and	r0, r6
    orr	r0, r1
    strb	r0, [r3, #27]
    lsr	r2, r2, #17
    movs	r0, #63
    and	r2, r0
    sub	r0, #127
    ldrb	r1, [r3, #28]
    and	r0, r1
    orr	r0, r2
    strb	r0, [r3, #28]
    ldr	r0, .L_data_147
    bl	QueueDuelCommandNoArgs
    ldr	r1, .L_data_141
    ldr	r3, .L_data_148
    add	r2, r1, r3
    movs	r0, #8
    ldrb	r4, [r2, #0]
    orr	r0, r4
    strb	r0, [r2, #0]
    movs	r6, #211
    lsl	r6, r6, #2
    add	r1, r1, r6
    movs	r0, #5
    neg	r0, r0
    ldrb	r2, [r1, #0]
    and	r0, r2
    b	.L_loc_185
    .hword 0x0000
.L_data_141:
    .word UnkRam_02020630
.L_data_142:
    .word DUELIST_SIZE
.L_data_143:
    .word Duelist
.L_data_144:
    .word Duelist_hand
.L_data_145:
    .word 0xFFF00FFF
.L_data_146:
    .word 0xFFFFF00F
.L_data_147:
    .word 0x0000F032
.L_data_148:
    .word 0x0000034E
.L_loc_166:
    ldr	r0, .L_data_149
    ldrh	r1, [r0, #2]
    lsr	r4, r1, #8
    lsl	r1, r1, #24
    lsr	r7, r1, #24
    movs	r1, #1
    sub	r4, r1, r4
    movs	r5, #0
    add	r3, r0, #0
    cmp	r5, r7
    bge	.L_loc_168
    ldr	r6, .L_data_150
    mov	r8, r6
    movs	r0, #255
    mov	ip, r0
    add	r6, r3, #4
    ldr	r1, .L_data_151
    ldr	r2, .L_data_152
    add	r1, r1, r2
    mov	sl, r1
    movs	r1, #1
    add	r0, r4, #0
    and	r0, r1
    lsl	r0, r0, #7
    mov	r9, r0
.L_loc_167:
    ldrh	r1, [r6, #0]
    mov	r0, r8
    mul	r0, r4
    add	r0, r5, r0
    add	r0, sl
    strb	r1, [r0, #0]
    movs	r0, #127
    and	r0, r1
    lsl	r3, r0, #2
    add	r3, r3, r0
    lsl	r3, r3, #4
    movs	r0, #128
    and	r1, r0
    lsl	r1, r1, #16
    lsr	r1, r1, #23
    mov	r0, r8
    mul	r0, r1
    add	r3, r3, r0
    ldr	r0, .L_data_151
    add	r3, r3, r0
    movs	r1, #12
    mov	r0, r9
    orr	r0, r1
    mov	r1, ip
    and	r0, r1
    lsl	r0, r0, #12
    ldr	r1, [r3, #48]
    ldr	r2, .L_data_153
    and	r1, r2
    orr	r1, r0
    str	r1, [r3, #48]
    add	r1, r5, #0
    mov	r2, ip
    and	r1, r2
    lsl	r1, r1, #4
    ldr	r0, .L_data_154
    ldrh	r2, [r3, #50]
    and	r0, r2
    orr	r0, r1
    strh	r0, [r3, #50]
    add	r6, #2
    add	r5, #1
    cmp	r5, r7
    blt	.L_loc_167
.L_loc_168:
    ldr	r0, .L_data_150
    add	r1, r4, #0
    mul	r1, r0
    ldr	r3, .L_data_151
    add	r1, r1, r3
    movs	r0, #127
    and	r7, r0
    lsl	r2, r7, #6
    ldr	r0, .L_data_155
    ldrh	r4, [r1, #28]
    and	r0, r4
    orr	r0, r2
    strh	r0, [r1, #28]
    ldr	r0, .L_data_156
    bl	QueueDuelCommandNoArgs
    ldr	r1, .L_data_149
    ldr	r6, .L_data_157
    add	r2, r1, r6
    movs	r0, #16
    ldrb	r3, [r2, #0]
    orr	r0, r3
    strb	r0, [r2, #0]
    movs	r4, #211
    lsl	r4, r4, #2
    add	r1, r1, r4
    movs	r0, #5
    neg	r0, r0
    ldrb	r6, [r1, #0]
    and	r0, r6
    b	.L_loc_185
.L_data_149:
    .word UnkRam_02020630
.L_data_150:
    .word DUELIST_SIZE
.L_data_151:
    .word Duelist
.L_data_152:
    .word Duelist_deck
.L_data_153:
    .word 0xFFF00FFF
.L_data_154:
    .word 0xFFFFF00F
.L_data_155:
    .word 0xFFFFE03F
.L_data_156:
    .word 0x0000F033
.L_data_157:
    .word 0x0000034E
.L_loc_169:
    ldrh	r0, [r6, #2]
    lsr	r4, r0, #8
    lsl	r0, r0, #24
    lsr	r7, r0, #24
    mov	r0, ip
    sub	r4, r0, r4
    movs	r5, #0
    cmp	r5, r7
    bge	.L_loc_171
    ldr	r1, .L_data_158
    mov	r8, r1
    movs	r2, #255
    mov	ip, r2
    add	r6, #4
    ldr	r3, .L_data_159
    ldr	r0, .L_data_160
    add	r3, r3, r0
    mov	sl, r3
    movs	r1, #1
    add	r0, r4, #0
    and	r0, r1
    lsl	r0, r0, #7
    mov	r9, r0
.L_loc_170:
    ldrh	r1, [r6, #0]
    mov	r0, r8
    mul	r0, r4
    add	r0, r5, r0
    add	r0, sl
    strb	r1, [r0, #0]
    movs	r0, #127
    and	r0, r1
    lsl	r3, r0, #2
    add	r3, r3, r0
    lsl	r3, r3, #4
    movs	r0, #128
    and	r1, r0
    lsl	r1, r1, #16
    lsr	r1, r1, #23
    mov	r0, r8
    mul	r0, r1
    add	r3, r3, r0
    ldr	r1, .L_data_159
    add	r3, r3, r1
    movs	r1, #13
    mov	r0, r9
    orr	r0, r1
    mov	r2, ip
    and	r0, r2
    lsl	r0, r0, #12
    ldr	r1, [r3, #48]
    ldr	r2, .L_data_161
    and	r1, r2
    orr	r1, r0
    str	r1, [r3, #48]
    add	r1, r5, #0
    mov	r0, ip
    and	r1, r0
    lsl	r1, r1, #4
    ldr	r0, .L_data_162
    ldrh	r2, [r3, #50]
    and	r0, r2
    orr	r0, r1
    strh	r0, [r3, #50]
    add	r6, #2
    add	r5, #1
    cmp	r5, r7
    blt	.L_loc_170
.L_loc_171:
    ldr	r0, .L_data_158
    add	r2, r4, #0
    mul	r2, r0
    ldr	r3, .L_data_159
    add	r2, r2, r3
    movs	r0, #127
    and	r7, r0
    lsl	r3, r7, #13
    ldr	r0, [r2, #28]
    ldr	r1, .L_data_163
    and	r0, r1
    orr	r0, r3
    str	r0, [r2, #28]
    ldr	r0, .L_data_164
    bl	QueueDuelCommandNoArgs
    ldr	r1, .L_data_165
    ldr	r4, .L_data_166
    add	r2, r1, r4
    movs	r0, #32
    ldrb	r6, [r2, #0]
    orr	r0, r6
    strb	r0, [r2, #0]
    movs	r0, #211
    lsl	r0, r0, #2
    add	r1, r1, r0
    movs	r0, #5
    neg	r0, r0
    ldrb	r2, [r1, #0]
    and	r0, r2
    b	.L_loc_185
.L_data_158:
    .word DUELIST_SIZE
.L_data_159:
    .word Duelist
.L_data_160:
    .word Duelist_graveyard
.L_data_161:
    .word 0xFFF00FFF
.L_data_162:
    .word 0xFFFFF00F
.L_data_163:
    .word 0xFFF01FFF
.L_data_164:
    .word 0x0000F034
.L_data_165:
    .word UnkRam_02020630
.L_data_166:
    .word 0x0000034E
.L_loc_172:
    ldr	r0, .L_data_167
    ldrh	r1, [r0, #2]
    lsr	r4, r1, #8
    lsl	r1, r1, #24
    lsr	r7, r1, #24
    movs	r1, #1
    sub	r4, r1, r4
    movs	r5, #0
    add	r3, r0, #0
    cmp	r5, r7
    bge	.L_loc_174
    ldr	r6, .L_data_168
    mov	r8, r6
    movs	r0, #255
    mov	ip, r0
    add	r6, r3, #4
    ldr	r1, .L_data_169
    ldr	r2, .L_data_170
    add	r1, r1, r2
    mov	sl, r1
    movs	r1, #1
    add	r0, r4, #0
    and	r0, r1
    lsl	r0, r0, #7
    mov	r9, r0
.L_loc_173:
    ldrh	r1, [r6, #0]
    mov	r0, r8
    mul	r0, r4
    add	r0, r5, r0
    add	r0, sl
    strb	r1, [r0, #0]
    movs	r0, #127
    and	r0, r1
    lsl	r3, r0, #2
    add	r3, r3, r0
    lsl	r3, r3, #4
    movs	r0, #128
    and	r1, r0
    lsl	r1, r1, #16
    lsr	r1, r1, #23
    mov	r0, r8
    mul	r0, r1
    add	r3, r3, r0
    ldr	r0, .L_data_169
    add	r3, r3, r0
    movs	r1, #11
    mov	r0, r9
    orr	r0, r1
    mov	r1, ip
    and	r0, r1
    lsl	r0, r0, #12
    ldr	r1, [r3, #48]
    ldr	r2, .L_data_171
    and	r1, r2
    orr	r1, r0
    str	r1, [r3, #48]
    add	r1, r5, #0
    mov	r2, ip
    and	r1, r2
    lsl	r1, r1, #4
    ldr	r0, .L_data_172
    ldrh	r2, [r3, #50]
    and	r0, r2
    orr	r0, r1
    strh	r0, [r3, #50]
    add	r6, #2
    add	r5, #1
    cmp	r5, r7
    blt	.L_loc_173
.L_loc_174:
    ldr	r0, .L_data_168
    add	r1, r4, #0
    mul	r1, r0
    ldr	r3, .L_data_169
    add	r1, r1, r3
    movs	r0, #127
    and	r7, r0
    lsl	r2, r7, #4
    ldr	r0, .L_data_173
    ldrh	r4, [r1, #30]
    and	r0, r4
    orr	r0, r2
    strh	r0, [r1, #30]
    ldr	r0, .L_data_174
    bl	QueueDuelCommandNoArgs
    ldr	r1, .L_data_167
    ldr	r6, .L_data_175
    add	r2, r1, r6
    movs	r0, #64
    ldrb	r3, [r2, #0]
    orr	r0, r3
    strb	r0, [r2, #0]
    movs	r4, #211
    lsl	r4, r4, #2
    add	r1, r1, r4
    movs	r0, #5
    neg	r0, r0
    ldrb	r6, [r1, #0]
    and	r0, r6
    b	.L_loc_185
.L_data_167:
    .word UnkRam_02020630
.L_data_168:
    .word DUELIST_SIZE
.L_data_169:
    .word Duelist
.L_data_170:
    .word Duelist_fusion_deck
.L_data_171:
    .word 0xFFF00FFF
.L_data_172:
    .word 0xFFFFF00F
.L_data_173:
    .word MonsterRecord_unk_4_11_MASK + 0xf
.L_data_174:
    .word 0x0000F035
.L_data_175:
    .word 0x0000034E
.L_loc_175:
    ldrh	r0, [r6, #2]
    lsr	r4, r0, #8
    lsl	r0, r0, #24
    lsr	r7, r0, #24
    movs	r0, #1
    sub	r4, r0, r4
    movs	r5, #0
    cmp	r5, r7
    bge	.L_loc_177
    ldr	r0, .L_data_176
    ldr	r1, .L_data_177
    mov	r8, r1
    movs	r2, #255
    mov	ip, r2
    add	r6, r0, #4
    ldr	r3, .L_data_178
    ldr	r0, .L_data_179
    add	r3, r3, r0
    mov	sl, r3
    movs	r1, #1
    add	r0, r4, #0
    and	r0, r1
    lsl	r0, r0, #7
    mov	r9, r0
.L_loc_176:
    ldrh	r1, [r6, #0]
    mov	r0, r8
    mul	r0, r4
    add	r0, r5, r0
    add	r0, sl
    strb	r1, [r0, #0]
    movs	r0, #127
    and	r0, r1
    lsl	r3, r0, #2
    add	r3, r3, r0
    lsl	r3, r3, #4
    movs	r0, #128
    and	r1, r0
    lsl	r1, r1, #16
    lsr	r1, r1, #23
    mov	r0, r8
    mul	r0, r1
    add	r3, r3, r0
    ldr	r1, .L_data_178
    add	r3, r3, r1
    movs	r1, #14
    mov	r0, r9
    orr	r0, r1
    mov	r2, ip
    and	r0, r2
    lsl	r0, r0, #12
    ldr	r1, [r3, #48]
    ldr	r2, .L_data_180
    and	r1, r2
    orr	r1, r0
    str	r1, [r3, #48]
    add	r1, r5, #0
    mov	r0, ip
    and	r1, r0
    lsl	r1, r1, #4
    ldr	r0, .L_data_181
    ldrh	r2, [r3, #50]
    and	r0, r2
    orr	r0, r1
    strh	r0, [r3, #50]
    add	r6, #2
    add	r5, #1
    cmp	r5, r7
    blt	.L_loc_176
.L_loc_177:
    ldr	r0, .L_data_177
    add	r2, r4, #0
    mul	r2, r0
    ldr	r3, .L_data_178
    add	r2, r2, r3
    movs	r1, #31
    and	r1, r7
    lsl	r1, r1, #3
    movs	r0, #7
    ldrb	r4, [r2, #31]
    and	r0, r4
    orr	r0, r1
    strb	r0, [r2, #31]
    lsr	r1, r7, #5
    movs	r0, #3
    add	r2, #32
    and	r1, r0
    sub	r0, #7
    ldrb	r6, [r2, #0]
    and	r0, r6
    orr	r0, r1
    strb	r0, [r2, #0]
    ldr	r0, .L_data_182
    bl	QueueDuelCommandNoArgs
    ldr	r1, .L_data_176
    ldr	r0, .L_data_183
    add	r2, r1, r0
    movs	r0, #64
    ldrb	r3, [r2, #0]
    orr	r0, r3
    strb	r0, [r2, #0]
    movs	r4, #211
    lsl	r4, r4, #2
    add	r1, r1, r4
    movs	r0, #5
    neg	r0, r0
    ldrb	r6, [r1, #0]
    and	r0, r6
    b	.L_loc_185
.L_data_176:
    .word UnkRam_02020630
.L_data_177:
    .word DUELIST_SIZE
.L_data_178:
    .word Duelist
.L_data_179:
    .word Duelist_removed
.L_data_180:
    .word 0xFFF00FFF
.L_data_181:
    .word 0xFFFFF00F
.L_data_182:
    .word 0x0000F036
.L_data_183:
    .word 0x0000034E
.L_loc_178:
    ldr	r0, .L_data_184
    add	r1, r6, r0
    movs	r0, #1
    ldrb	r2, [r1, #0]
    orr	r0, r2
    strb	r0, [r1, #0]
    movs	r3, #211
    lsl	r3, r3, #2
    add	r1, r6, r3
    movs	r0, #5
    neg	r0, r0
    ldrb	r4, [r1, #0]
    and	r0, r4
    b	.L_loc_185
.L_data_184:
    .word 0x0000034F
.L_loc_179:
    ldr	r1, .L_data_185
    ldr	r6, .L_data_186
    add	r2, r1, r6
    movs	r0, #1
    ldrb	r3, [r2, #0]
    orr	r0, r3
    strb	r0, [r2, #0]
    movs	r4, #211
    lsl	r4, r4, #2
    add	r1, r1, r4
    movs	r0, #5
    neg	r0, r0
    ldrb	r6, [r1, #0]
    and	r0, r6
    b	.L_loc_185
    .hword 0x0000
.L_data_185:
    .word UnkRam_02020630
.L_data_186:
    .word 0x0000034F
.L_loc_180:
    ldr	r1, .L_data_187
    ldr	r0, .L_data_188
    add	r2, r1, r0
    movs	r0, #1
    ldrb	r3, [r2, #0]
    orr	r0, r3
    strb	r0, [r2, #0]
    movs	r4, #211
    lsl	r4, r4, #2
    add	r1, r1, r4
    movs	r0, #5
    neg	r0, r0
    ldrb	r6, [r1, #0]
    and	r0, r6
    b	.L_loc_185
    .hword 0x0000
.L_data_187:
    .word UnkRam_02020630
.L_data_188:
    .word 0x0000034F
.L_loc_181:
    ldr	r4, .L_data_189
    ldrh	r0, [r4, #2]
    bl	F_08027500
    movs	r0, #211
    lsl	r0, r0, #2
    add	r4, r4, r0
    b	.L_loc_188
.L_data_189:
    .word UnkRam_02020630
.L_loc_182:
    ldrh	r0, [r6, #2]
    bl	F_080275C8
.L_loc_183:
    movs	r2, #211
    lsl	r2, r2, #2
    add	r1, r6, r2
    movs	r0, #5
    neg	r0, r0
.L_loc_184:
    ldrb	r3, [r1, #0]
    and	r0, r3
.L_loc_185:
    strb	r0, [r1, #0]
    movs	r0, #1
    b	.L_loc_193
.L_loc_186:
    ldr	r4, .L_data_190
    ldrh	r0, [r4, #2]
    bl	F_08027694
.L_loc_187:
    movs	r6, #211
    lsl	r6, r6, #2
    add	r4, r4, r6
.L_loc_188:
    movs	r0, #5
    neg	r0, r0
    ldrb	r1, [r4, #0]
    and	r0, r1
.L_loc_189:
    strb	r0, [r4, #0]
    movs	r0, #1
    b	.L_loc_193
    .hword 0x0000   @ pad
.L_data_190:
    .word UnkRam_02020630
.L_loc_190:
    ldr	r1, [pc, #32] @ pool at F_080293DC + 0xc
    movs	r2, #211
    lsl	r2, r2, #2
    add	r1, r1, r2
    movs	r0, #5
    neg	r0, r0
    ldrb	r3, [r1, #0]
    and	r0, r3
.L_loc_191:
    strb	r0, [r1, #0]
.L_loc_192:
    movs	r0, #0
.L_loc_193:
    add	sp, #48
    pop	{r3, r4, r5}
