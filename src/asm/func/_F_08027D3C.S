.file "_F_08027D3C.S"
.thumb
    push	{r4, r5, r6, r7, lr}
    mov	r7, sl
    mov	r6, r9
    mov	r5, r8
    push	{r5, r6, r7}
    sub	sp, #48
    ldr	r1, =0x04000128
    ldrh	r0, [r1, #0]
    movs	r0, #48
    ldrh	r1, [r1, #0]
    and	r0, r1
    cmp	r0, #16
    bls	.L_skip
    ldr	r1, =PlayerDuelData
    ldr	r0, =0x00005630
    add	r1, r1, r0
    movs	r0, #1
    ldrb	r2, [r1, #0]
    orr	r0, r2
    strb	r0, [r1, #0]
    ldr	r1, =0x02020630
    movs	r3, #211
    lsl	r3, r3, #2
    add	r1, r1, r3
    movs	r0, #5
    neg	r0, r0
    ldrb	r4, [r1, #0]
    and	r0, r4
    bl	F_080293C4
    .ltorg
.L_skip:
    ldr	r4, =0x03000040
    movs	r6, #130
    lsl	r6, r6, #2
    add	r1, r4, r6
    movs	r0, #8
    ldrb	r1, [r1, #0]
    and	r0, r1
    cmp	r0, #0
    bne	.L_skip_2
    bl	F_080293C6
.L_skip_2:
    ldr	r6, =0x02020630
    movs	r0, #211
    lsl	r0, r0, #2
    add	r5, r6, r0
    ldrb	r1, [r5, #0]
    movs	r0, #4
    and	r0, r1
    cmp	r0, #0
    beq	.L_skip_3
    bl	F_080293C6
.L_skip_3:
    movs	r0, #4
    orr	r0, r1
    strb	r0, [r5, #0]
    movs	r7, #240
    lsl	r7, r7, #8
    strh	r7, [r6, #0]
    add	r0, r6, #0
    bl	F_080DBDEC
    add	r1, r0, #0
    movs	r2, #224
    lsl	r2, r2, #1
    add	r0, r4, r2
    ldr	r0, [r0, #0]
    ldr	r3, =0x000004A4
    add	r0, r0, r3
    movs	r4, #1
    mov	r8, r4
    movs	r2, #1
    mov	ip, r2
    mov	r3, ip
    ldrb	r0, [r0, #0]
    and	r3, r0
    cmp	r3, #0
    beq	.L_skip_4
    movs	r0, #231
    lsl	r0, r0, #8
    bl	F_08026E2C
    ldr	r0, =PlayerDuelData
    ldr	r3, =0x00005630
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
    bl	F_080293C6
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_4:
    cmp	r1, #0
    bne	.L_skip_5
    movs	r0, #209
    lsl	r0, r0, #2
    add	r4, r6, r0
    ldr	r2, [r4, #0]
    lsl	r1, r2, #12
    lsr	r1, r1, #20
    add	r1, #1
    ldr	r0, =0x00000FFF
    and	r1, r0
    lsl	r1, r1, #8
    ldr	r0, =0xFFF000FF
    and	r0, r2
    orr	r0, r1
    str	r0, [r4, #0]
    lsl	r0, r0, #12
    lsr	r0, r0, #20
    movs	r1, #5
    bl	FastModulo
    lsl	r0, r0, #16
    lsr	r0, r0, #16
    lsl	r1, r0, #4
    sub	r1, r1, r0
    lsl	r1, r1, #2
    cmp	r1, #0
    bne	.L_skip_6
    add	r0, r7, #0
    bl	F_08026E2C
.L_skip_6:
    ldr	r0, [r4, #0]
    lsl	r0, r0, #12
    lsr	r0, r0, #20
    movs	r1, #225
    lsl	r1, r1, #2
    cmp	r0, r1
    bls	.L_skip_7
    movs	r0, #231
    lsl	r0, r0, #8
    bl	F_08026E2C
    ldr	r0, =PlayerDuelData
    ldr	r1, =0x00005630
    add	r0, r0, r1
    mov	r1, r8
    ldrb	r2, [r0, #0]
    orr	r1, r2
    strb	r1, [r0, #0]
.L_skip_7:
    movs	r0, #5
    neg	r0, r0
    ldrb	r3, [r5, #0]
    and	r0, r3
    strb	r0, [r5, #0]
    bl	F_080293C6
    .ltorg
.L_skip_5:
    movs	r4, #209
    lsl	r4, r4, #2
    add	r2, r6, r4
    ldr	r0, [r2, #0]
    ldr	r1, =0xFFF000FF
    and	r0, r1
    str	r0, [r2, #0]
    ldrh	r1, [r6, #0]
    lsr	r0, r1, #8
    cmp	r0, #236
    bne	.L_skip_8
    ldrh	r0, [r6, #0]
    ldr	r2, =0xFFFF1400
    add	r4, r0, r2
    bl	F_08026D24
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
    bl	F_08028D5A
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_8:
    .hword 0x8831
    ldr	r0, =0x0000F03F
    cmp	r1, r0
    bne	.L_skip_9
    b	.L_skip_10
.L_skip_9:
    cmp	r1, r0
    ble	.L_skip_11
    b	.L_skip_12
.L_skip_11:
    sub	r0, #45
    cmp	r1, r0
    bne	.L_skip_13
    bl	F_08028D4C
.L_skip_13:
    cmp	r1, r0
    bgt	.L_skip_14
    sub	r0, #14
    cmp	r1, r0
    bne	.L_skip_15
    b	.L_skip_16
.L_skip_15:
    cmp	r1, r0
    bgt	.L_skip_17
    cmp	r1, r7
    bne	.L_skip_18
    b	.L_skip_19
.L_skip_18:
    cmp	r1, r7
    bgt	.L_skip_20
    movs	r0, #207
    lsl	r0, r0, #3
    cmp	r1, r0
    bne	.L_skip_21
    bl	F_080286D0
.L_skip_21:
    cmp	r1, r0
    bgt	.L_skip_22
    ldr	r0, =0x00000375
    cmp	r1, r0
    bne	.L_skip_23
    bl	F_080286D0
.L_skip_23:
    bl	F_080293B4
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_22:
    movs	r0, #231
    lsl	r0, r0, #8
    cmp	r1, r0
    bne	.L_skip_24
    b	.L_skip_25
.L_skip_24:
    bl	F_080293B4
.L_skip_20:
    ldr	r0, =0x0000F002
    cmp	r1, r0
    bne	.L_skip_26
    b	.L_skip_27
.L_skip_26:
    cmp	r1, r0
    ble	.L_skip_28
    b	.L_skip_29
.L_skip_28:
    movs	r1, #211
    lsl	r1, r1, #2
    add	r0, r6, r1
    movs	r1, #2
    b	.L_skip_30
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_17:
    ldr	r0, =0x0000F008
    cmp	r1, r0
    bne	.L_skip_31
    bl	F_080286E8
.L_skip_31:
    cmp	r1, r0
    bgt	.L_skip_32
    sub	r0, #2
    cmp	r1, r0
    bne	.L_skip_33
    b	.L_skip_34
.L_skip_33:
    cmp	r1, r0
    ble	.L_skip_35
    b	.L_skip_36
.L_skip_35:
    ldr	r3, =0x0000034F
    add	r0, r6, r3
    movs	r1, #128
    ldrb	r4, [r0, #0]
    orr	r1, r4
    strb	r1, [r0, #0]
    movs	r0, #5
    neg	r0, r0
    ldrb	r6, [r5, #0]
    and	r0, r6
    bl	F_08028D5A
    .ltorg
.L_skip_32:
    ldr	r0, =0x0000F00A
    cmp	r1, r0
    bne	.L_skip_37
    b	.L_skip_38
.L_skip_37:
    cmp	r1, r0
    bge	.L_skip_39
    b	.L_skip_40
.L_skip_39:
    add	r0, #1
    cmp	r1, r0
    bne	.L_skip_41
    b	.L_skip_42
.L_skip_41:
    add	r0, #6
    cmp	r1, r0
    bne	.L_skip_43
    bl	F_08028D30
.L_skip_43:
    bl	F_080293B4
    .ltorg
.L_skip_14:
    ldr	r0, =0x0000F024
    cmp	r1, r0
    bne	.L_skip_44
    bl	F_08029028
.L_skip_44:
    cmp	r1, r0
    bgt	.L_skip_45
    sub	r0, #14
    cmp	r1, r0
    bne	.L_skip_46
    bl	F_08028D84
.L_skip_46:
    cmp	r1, r0
    bgt	.L_skip_47
    sub	r0, #2
    cmp	r1, r0
    bne	.L_skip_48
    bl	F_08028D60
.L_skip_48:
    cmp	r1, r0
    ble	.L_skip_49
    bl	F_08028D68
.L_skip_49:
    movs	r0, #0
    bl	F_08027140
    bl	F_08028D52
    .ltorg
.L_skip_47:
    ldr	r0, =0x0000F022
    cmp	r1, r0
    bne	.L_skip_50
    bl	F_08028E40
.L_skip_50:
    cmp	r1, r0
    ble	.L_skip_51
    bl	F_08028F3C
.L_skip_51:
    sub	r0, #1
    cmp	r1, r0
    bne	.L_skip_52
    bl	F_08028D9A
.L_skip_52:
    bl	F_080293B4
    .ltorg
.L_skip_45:
    ldr	r0, =0x0000F032
    cmp	r1, r0
    bne	.L_skip_53
    b	.L_skip_54
.L_skip_53:
    cmp	r1, r0
    bgt	.L_skip_55
    sub	r0, #12
    cmp	r1, r0
    bne	.L_skip_56
    bl	F_080291FC
.L_skip_56:
    cmp	r1, r0
    bge	.L_skip_57
    bl	F_08029110
.L_skip_57:
    add	r0, #11
    cmp	r1, r0
    bne	.L_skip_58
    b	.L_skip_59
.L_skip_58:
    bl	F_080293B4
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_55:
    ldr	r0, =0x0000F034
    cmp	r1, r0
    bne	.L_skip_60
    b	.L_skip_61
.L_skip_60:
    cmp	r1, r0
    bge	.L_skip_62
    b	.L_skip_63
.L_skip_62:
    add	r0, #1
    cmp	r1, r0
    bne	.L_skip_64
    b	.L_skip_65
.L_skip_64:
    add	r0, #1
    cmp	r1, r0
    bne	.L_skip_66
    b	.L_skip_67
.L_skip_66:
    bl	F_080293B4
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_12:
    ldr	r0, =0x0000F064
    cmp	r1, r0
    bne	.L_skip_68
    bl	F_08028D08
.L_skip_68:
    cmp	r1, r0
    ble	.L_skip_69
    b	.L_skip_70
.L_skip_69:
    sub	r0, #14
    cmp	r1, r0
    bne	.L_skip_71
    bl	F_080288C0
.L_skip_71:
    cmp	r1, r0
    bgt	.L_skip_72
    sub	r0, #5
    cmp	r1, r0
    bne	.L_skip_73
    .hword 0xE358   @ b.n	0x8028760
.L_skip_73:
    cmp	r1, r0
    bgt	.L_skip_74
    sub	r0, #15
    cmp	r1, r0
    bne	.L_skip_75
    b	.L_skip_76
.L_skip_75:
    cmp	r1, r0
    bgt	.L_skip_77
    sub	r0, #1
    cmp	r1, r0
    bne	.L_skip_78
    .hword 0xE332   @ b.n	0x802872c
.L_skip_78:
    bl	F_080293B4
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_77:
    ldr	r0, =0x0000F043
    cmp	r1, r0
    bne	.L_skip_79
    b	.L_skip_80
.L_skip_79:
    bl	F_080293B4
    .ltorg
.L_skip_74:
    ldr	r0, =0x0000F054
    cmp	r1, r0
    bne	.L_skip_81
    bl	F_08028868
.L_skip_81:
    cmp	r1, r0
    ble	.L_skip_82
    b	.L_skip_83
.L_skip_82:
    sub	r0, #1
    cmp	r1, r0
    bne	.L_skip_84
    .hword 0xE35B   @ b.n	0x80287b0
.L_skip_84:
    bl	F_080293B4
    .ltorg
.L_skip_72:
    ldr	r0, =0x0000F05A
    cmp	r1, r0
    bne	.L_skip_85
    .hword 0xE2FF   @ b.n	0x8028708
.L_skip_85:
    cmp	r1, r0
    bgt	.L_skip_86
    sub	r0, #2
    cmp	r1, r0
    bne	.L_skip_87
    b	.L_skip_88
.L_skip_87:
    cmp	r1, r0
    ble	.L_skip_89
    .hword 0xE368   @ b.n	0x80287ec
.L_skip_89:
    movs	r2, #179
    lsl	r2, r2, #3
    add	r1, r6, r2
    mov	r0, r8
    ldrb	r4, [r1, #0]
    orr	r0, r4
    strb	r0, [r1, #0]
    ldr	r1, =0x0000059A
    add	r0, r6, r1
    strh	r3, [r0, #0]
    ldrh	r1, [r6, #2]
    add	r2, #4
    add	r0, r6, r2
    strh	r1, [r0, #0]
    ldrh	r1, [r6, #4]
    ldr	r3, =0x0000059E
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
    bl	F_08028D5A
    .ltorg
.L_skip_86:
    ldr	r0, =0x0000F061
    cmp	r1, r0
    bne	.L_skip_90
    b	.L_skip_91
.L_skip_90:
    cmp	r1, r0
    bgt	.L_skip_92
    sub	r0, #6
    cmp	r1, r0
    bne	.L_skip_93
    b	.L_skip_94
.L_skip_93:
    bl	F_080293B4
    .ltorg
.L_skip_92:
    ldr	r0, =0x0000F062
    cmp	r1, r0
    bne	.L_skip_95
    bl	F_08028CA8
.L_skip_95:
    add	r0, #1
    cmp	r1, r0
    bne	.L_skip_96
    bl	F_08028CE4
.L_skip_96:
    bl	F_080293B4
    .ltorg
.L_skip_70:
    ldr	r0, =0x0000F0A1
    cmp	r1, r0
    bne	.L_skip_97
    bl	F_08028994
.L_skip_97:
    cmp	r1, r0
    bgt	.L_skip_98
    sub	r0, #46
    cmp	r1, r0
    bne	.L_skip_99
    b	.L_skip_100
.L_skip_99:
    cmp	r1, r0
    bgt	.L_skip_101
    sub	r0, #2
    cmp	r1, r0
    bne	.L_skip_102
    bl	F_08028B80
.L_skip_102:
    cmp	r1, r0
    ble	.L_skip_103
    bl	F_08028BD4
.L_skip_103:
    sub	r0, #12
    cmp	r1, r0
    bne	.L_skip_104
    b	.L_skip_105
.L_skip_104:
    bl	F_080293B4
    .ltorg
.L_skip_101:
    ldr	r0, =0x0000F082
    cmp	r1, r0
    bne	.L_skip_106
    bl	F_08028B38
.L_skip_106:
    cmp	r1, r0
    bgt	.L_skip_107
    sub	r0, #1
    cmp	r1, r0
    bne	.L_skip_108
    bl	F_08028ACC
.L_skip_108:
    bl	F_080293B4
    .ltorg
.L_skip_107:
    ldr	r0, =0x0000F091
    cmp	r1, r0
    bne	.L_skip_109
    bl	F_08028A00
.L_skip_109:
    add	r0, #1
    cmp	r1, r0
    bne	.L_skip_110
    bl	F_08028A6C
.L_skip_110:
    bl	F_080293B4
    .ltorg
.L_skip_98:
    ldr	r0, =0x0000FE02
    cmp	r1, r0
    bne	.L_skip_111
    bl	F_08029378
.L_skip_111:
    cmp	r1, r0
    bgt	.L_skip_112
    ldr	r0, =0x0000F0B1
    cmp	r1, r0
    bne	.L_skip_113
    .hword 0xE3A6   @ b.n	0x8028974
.L_skip_113:
    cmp	r1, r0
    bgt	.L_skip_114
    sub	r0, #15
    cmp	r1, r0
    bne	.L_skip_115
    bl	F_080289C0
.L_skip_115:
    bl	F_080293B4
    .ltorg
.L_skip_114:
    ldr	r0, =0x0000FE01
    cmp	r1, r0
    bne	.L_skip_116
    bl	F_08029364
.L_skip_116:
    bl	F_080293B4
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_112:
    ldr	r0, =0x0000FE04
    cmp	r1, r0
    bne	.L_skip_117
    bl	F_080292F4
.L_skip_117:
    cmp	r1, r0
    bge	.L_skip_118
    bl	F_08029392
.L_skip_118:
    add	r0, #1
    cmp	r1, r0
    bne	.L_skip_119
    bl	F_08029314
.L_skip_119:
    add	r0, #1
    cmp	r1, r0
    bne	.L_skip_120
    bl	F_0802933C
.L_skip_120:
    bl	F_080293B4
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_19:
    movs	r0, #211
    lsl	r0, r0, #2
    add	r1, r6, r0
    movs	r0, #5
    neg	r0, r0
    ldrb	r2, [r1, #0]
    and	r0, r2
    bl	F_0802938C
.L_skip_27:
    ldr	r3, =0x0000034F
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
    bl	F_0802938C
    .ltorg
.L_skip_29:
    ldr	r0, =0x02020630
    ldr	r3, =0x0000034F
    add	r2, r0, r3
    movs	r1, #4
    ldrb	r4, [r2, #0]
    orr	r1, r4
    strb	r1, [r2, #0]
    ldrh	r1, [r0, #2]
    add	r3, r0, #0
    cmp	r1, #2
    beq	.L_skip_121
    cmp	r1, #2
    bgt	.L_skip_122
    cmp	r1, #1
    beq	.L_skip_123
    b	.L_skip_124
    .ltorg
.L_skip_122:
    cmp	r1, #3
    beq	.L_skip_125
    b	.L_skip_124
.L_skip_123:
    ldr	r0, =PlayerDuelData
    ldr	r6, =0x0000562F
    add	r0, r0, r6
    movs	r1, #31
    ldrb	r2, [r0, #0]
    and	r1, r2
    movs	r2, #64
    b	.L_skip_126
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_121:
    ldr	r0, =PlayerDuelData
    ldr	r4, =0x0000562F
    add	r0, r0, r4
    movs	r1, #31
    ldrb	r6, [r0, #0]
    and	r1, r6
    movs	r2, #32
    b	.L_skip_126
    .ltorg
.L_skip_125:
    ldr	r0, =PlayerDuelData
    ldr	r1, =0x0000562F
    add	r0, r0, r1
    movs	r1, #31
    ldrb	r2, [r0, #0]
    and	r1, r2
    movs	r2, #96
.L_skip_126:
    orr	r1, r2
    strb	r1, [r0, #0]
.L_skip_124:
    movs	r4, #211
    lsl	r4, r4, #2
    add	r1, r3, r4
    movs	r0, #5
    neg	r0, r0
    ldrb	r6, [r1, #0]
    and	r0, r6
    bl	F_0802938C
    .ltorg
.L_skip_38:
    movs	r1, #211
    lsl	r1, r1, #2
    add	r0, r6, r1
    movs	r1, #32
.L_skip_30:
    ldrb	r2, [r0, #0]
    orr	r1, r2
    movs	r2, #5
    neg	r2, r2
    and	r1, r2
    strb	r1, [r0, #0]
    movs	r0, #1
    bl	F_080293C8
.L_skip_42:
    ldr	r2, =0x02020630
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
    bl	F_080293C8
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_16:
    ldr	r1, =PlayerDuelData
    mov	r0, ip
    ldrh	r3, [r6, #2]
    sub	r2, r0, r3
    ldr	r0, =0x00002B08
    mul	r0, r2
    add	r1, #4
    add	r0, r0, r1
    ldrh	r1, [r6, #4]
    str	r1, [r0, #0]
    movs	r0, #5
    neg	r0, r0
    ldrb	r4, [r5, #0]
    and	r0, r4
    bl	F_08028D5A
    .ltorg
.L_skip_40:
    ldr	r1, =0x02020630
    ldr	r6, =0x0000034F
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
    bl	F_0802938C
    .ltorg
.L_skip_10:
    ldrh	r2, [r6, #2]
    cmp	r2, #255
    beq	.L_skip_127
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
    b	.L_skip_128
.L_skip_127:
    movs	r3, #255
.L_skip_128:
    ldr	r4, =0x02020630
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
    bl	F_080293A8
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_34:
    ldr	r1, =PlayerDuelData
    ldr	r3, =0x0000562E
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
    bl	F_0802938C
    .ltorg
.L_skip_36:
    ldr	r1, =PlayerDuelData
    ldr	r3, =0x0000562E
    add	r1, r1, r3
    movs	r0, #33
    neg	r0, r0
    ldrb	r4, [r1, #0]
    and	r0, r4
    strb	r0, [r1, #0]
    ldr	r1, =0x02020630
    ldr	r6, =0x0000034F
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
    bl	F_0802938C
    .ltorg
.L_skip_94:
    ldr	r2, =0x02020630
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
    bl	F_0802938C
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_83:
    ldr	r2, =0x02020630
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
    bl	F_0802938C
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_59:
    ldr	r1, =0x02020630
    ldr	r0, =0x0000034D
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
    bl	F_0802938C
    .ltorg
.L_skip_54:
    ldr	r0, =0x0000034D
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
    bl	F_0802938C
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_63:
    ldr	r1, =0x02020630
    ldr	r6, =0x0000034D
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
    bl	F_0802938C
    .ltorg
.L_skip_61:
    ldr	r0, =0x0000034D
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
    bl	F_0802938C
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_65:
    ldr	r1, =0x02020630
    ldr	r6, =0x0000034E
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
    bl	F_0802938C
    .ltorg
.L_skip_67:
    ldr	r1, =0x02020630
    ldr	r0, =0x0000034E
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
    bl	F_0802938C
    .ltorg
.L_skip_76:
    ldr	r0, =0x00000202
    add	r1, r6, r0
    movs	r0, #0
    strh	r0, [r1, #0]
    movs	r2, #211
    lsl	r2, r2, #2
    add	r1, r6, r2
    sub	r0, #5
    bl	F_08029388
    .ltorg
.L_skip_80:
    ldr	r2, =0x02020630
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
    bl	F_0802938C
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_88:
    movs	r3, #179
    lsl	r3, r3, #3
    add	r1, r6, r3
    movs	r0, #2
    ldrb	r4, [r1, #0]
    orr	r0, r4
    strb	r0, [r1, #0]
    ldrh	r1, [r6, #2]
    ldr	r2, =0x000005A2
    add	r0, r6, r2
    strh	r1, [r0, #0]
    movs	r3, #211
    lsl	r3, r3, #2
    add	r1, r6, r3
    movs	r0, #5
    neg	r0, r0
    ldrb	r4, [r1, #0]
    and	r0, r4
    bl	F_0802938C
    .ltorg
.L_skip_100:
    ldr	r0, =0x00000351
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
    bl	F_0802938C
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_91:
    ldr	r0, =0x00000594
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
    bl	F_0802938C
    .ltorg
.L_skip_105:
    ldr	r1, =0x02020630
    ldr	r3, =0x00000352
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
    bl	F_0802938C
    .ltorg
.L_skip_25:
    ldr	r1, =PlayerDuelData
    ldr	r3, =0x00005630
    add	r1, r1, r3
    movs	r0, #1
    ldrb	r4, [r1, #0]
    orr	r0, r4
    strb	r0, [r1, #0]
    ldr	r1, =0x02020630
    movs	r6, #211
    lsl	r6, r6, #2
    add	r1, r1, r6
    movs	r0, #5
    neg	r0, r0
    ldrb	r2, [r1, #0]
    and	r0, r2
    bl	F_080293C4
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
