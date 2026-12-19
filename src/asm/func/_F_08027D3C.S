.file "_F_08027D3C.S"
.thumb
F_08027D3C:
    push	{r4, r5, r6, r7, lr}
    mov	r7, sl
    mov	r6, r9
    mov	r5, r8
    push	{r5, r6, r7}
    sub	sp, #48
    ldr	r1, =REG_SIOCNT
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
    ldr	r1, =UnkRam_02020630
    movs	r3, #211
    lsl	r3, r3, #2
    add	r1, r1, r3
    movs	r0, #5
    neg	r0, r0
    ldrb	r4, [r1, #0]
    and	r0, r4
    bl	.L_F_080293C4
    .ltorg
.L_skip:
    ldr	r4, =SysState
    movs	r6, #130
    lsl	r6, r6, #2
    add	r1, r4, r6
    movs	r0, #8
    ldrb	r1, [r1, #0]
    and	r0, r1
    cmp	r0, #0
    bne	.L_skip_2
    bl	.L_F_080293C6
.L_skip_2:
    ldr	r6, =UnkRam_02020630
    movs	r0, #211
    lsl	r0, r0, #2
    add	r5, r6, r0
    ldrb	r1, [r5, #0]
    movs	r0, #4
    and	r0, r1
    cmp	r0, #0
    beq	.L_skip_3
    bl	.L_F_080293C6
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
    bl	.L_F_080293C6
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_4:
    cmp	r1, #0
    bne	.L_skip_7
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
    bl	__umodsi3
    lsl	r0, r0, #16
    lsr	r0, r0, #16
    lsl	r1, r0, #4
    sub	r1, r1, r0
    lsl	r1, r1, #2
    cmp	r1, #0
    bne	.L_skip_5
    add	r0, r7, #0
    bl	F_08026E2C
.L_skip_5:
    ldr	r0, [r4, #0]
    lsl	r0, r0, #12
    lsr	r0, r0, #20
    movs	r1, #225
    lsl	r1, r1, #2
    cmp	r0, r1
    bls	.L_skip_6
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
.L_skip_6:
    movs	r0, #5
    neg	r0, r0
    ldrb	r3, [r5, #0]
    and	r0, r3
    strb	r0, [r5, #0]
    bl	.L_F_080293C6
    .ltorg
.L_skip_7:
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
    bl	.L_F_08028D5A
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_8:
    ldrh	r1, [r6, #0]
    ldr	r0, =0x0000F03F
    cmp	r1, r0
    bne	.L_skip_9
    b	.L_skip_109
.L_skip_9:
    cmp	r1, r0
    ble	.L_skip_10
    b	.L_skip_49
.L_skip_10:
    sub	r0, #45
    cmp	r1, r0
    bne	.L_skip_11
    bl	.L_F_08028D4C
.L_skip_11:
    cmp	r1, r0
    bgt	.L_skip_30
    sub	r0, #14
    cmp	r1, r0
    bne	.L_skip_12
    b	.L_skip_107
.L_skip_12:
    cmp	r1, r0
    bgt	.L_skip_21
    cmp	r1, r7
    bne	.L_skip_13
    b	.L_skip_95
.L_skip_13:
    cmp	r1, r7
    bgt	.L_skip_18
    movs	r0, #207
    lsl	r0, r0, #3
    cmp	r1, r0
    bne	.L_skip_14
    bl	.L_F_080286D0
.L_skip_14:
    cmp	r1, r0
    bgt	.L_skip_16
    ldr	r0, =0x00000375
    cmp	r1, r0
    bne	.L_skip_15
    bl	.L_F_080286D0
.L_skip_15:
    bl	.L_F_080293B4
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_16:
    movs	r0, #231
    lsl	r0, r0, #8
    cmp	r1, r0
    bne	.L_skip_17
    b	.L_skip_128
.L_skip_17:
    bl	.L_F_080293B4
.L_skip_18:
    ldr	r0, =0x0000F002
    cmp	r1, r0
    bne	.L_skip_19
    b	.L_skip_96
.L_skip_19:
    cmp	r1, r0
    ble	.L_skip_20
    b	.L_skip_97
.L_skip_20:
    movs	r1, #211
    lsl	r1, r1, #2
    add	r0, r6, r1
    movs	r1, #2
    b	.L_skip_105
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_21:
    ldr	r0, =0x0000F008
    cmp	r1, r0
    bne	.L_skip_22
    bl	.L_F_080286E8
.L_skip_22:
    cmp	r1, r0
    bgt	.L_skip_25
    sub	r0, #2
    cmp	r1, r0
    bne	.L_skip_23
    b	.L_skip_112
.L_skip_23:
    cmp	r1, r0
    ble	.L_skip_24
    b	.L_skip_113
.L_skip_24:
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
    bl	.L_F_08028D5A
    .ltorg
.L_skip_25:
    ldr	r0, =0x0000F00A
    cmp	r1, r0
    bne	.L_skip_26
    b	.L_skip_104
.L_skip_26:
    cmp	r1, r0
    bge	.L_skip_27
    b	.L_skip_108
.L_skip_27:
    add	r0, #1
    cmp	r1, r0
    bne	.L_skip_28
    b	.L_skip_106
.L_skip_28:
    add	r0, #6
    cmp	r1, r0
    bne	.L_skip_29
    bl	.L_F_08028D30
.L_skip_29:
    bl	.L_F_080293B4
    .ltorg
.L_skip_30:
    ldr	r0, =0x0000F024
    cmp	r1, r0
    bne	.L_skip_31
    bl	.L_F_08029028
.L_skip_31:
    cmp	r1, r0
    bgt	.L_skip_39
    sub	r0, #14
    cmp	r1, r0
    bne	.L_skip_32
    bl	.L_F_08028D84
.L_skip_32:
    cmp	r1, r0
    bgt	.L_skip_35
    sub	r0, #2
    cmp	r1, r0
    bne	.L_skip_33
    bl	.L_F_08028D60
.L_skip_33:
    cmp	r1, r0
    ble	.L_skip_34
    bl	.L_F_08028D68
.L_skip_34:
    movs	r0, #0
    bl	F_08027140
    bl	.L_F_08028D52
    .ltorg
.L_skip_35:
    ldr	r0, =0x0000F022
    cmp	r1, r0
    bne	.L_skip_36
    bl	.L_F_08028E40
.L_skip_36:
    cmp	r1, r0
    ble	.L_skip_37
    bl	.L_F_08028F3C
.L_skip_37:
    sub	r0, #1
    cmp	r1, r0
    bne	.L_skip_38
    bl	.L_F_08028D9A
.L_skip_38:
    bl	.L_F_080293B4
    .ltorg
.L_skip_39:
    ldr	r0, =0x0000F032
    cmp	r1, r0
    bne	.L_skip_40
    b	.L_skip_117
.L_skip_40:
    cmp	r1, r0
    bgt	.L_skip_44
    sub	r0, #12
    cmp	r1, r0
    bne	.L_skip_41
    bl	.L_F_080291FC
.L_skip_41:
    cmp	r1, r0
    bge	.L_skip_42
    bl	.L_F_08029110
.L_skip_42:
    add	r0, #11
    cmp	r1, r0
    bne	.L_skip_43
    b	.L_skip_116
.L_skip_43:
    bl	.L_F_080293B4
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_44:
    ldr	r0, =0x0000F034
    cmp	r1, r0
    bne	.L_skip_45
    b	.L_skip_119
.L_skip_45:
    cmp	r1, r0
    bge	.L_skip_46
    b	.L_skip_118
.L_skip_46:
    add	r0, #1
    cmp	r1, r0
    bne	.L_skip_47
    b	.L_skip_120
.L_skip_47:
    add	r0, #1
    cmp	r1, r0
    bne	.L_skip_48
    b	.L_skip_121
.L_skip_48:
    bl	.L_F_080293B4
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_49:
    ldr	r0, =0x0000F064
    cmp	r1, r0
    bne	.L_skip_50
    bl	.L_F_08028D08
.L_skip_50:
    cmp	r1, r0
    ble	.L_skip_51
    b	.L_skip_72
.L_skip_51:
    sub	r0, #14
    cmp	r1, r0
    bne	.L_skip_52
    bl	.L_F_080288C0
.L_skip_52:
    cmp	r1, r0
    bgt	.L_skip_62
    sub	r0, #5
    cmp	r1, r0
    bne	.L_skip_53
    b	.L_skip_132
.L_skip_53:
    cmp	r1, r0
    bgt	.L_skip_58
    sub	r0, #15
    cmp	r1, r0
    bne	.L_skip_54
    b	.L_skip_122
.L_skip_54:
    cmp	r1, r0
    bgt	.L_skip_56
    sub	r0, #1
    cmp	r1, r0
    bne	.L_skip_55
    b	.L_skip_131
.L_skip_55:
    bl	.L_F_080293B4
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_56:
    ldr	r0, =0x0000F043
    cmp	r1, r0
    bne	.L_skip_57
    b	.L_skip_123
.L_skip_57:
    bl	.L_F_080293B4
    .ltorg
.L_skip_58:
    ldr	r0, =0x0000F054
    cmp	r1, r0
    bne	.L_skip_59
    bl	.L_F_08028868
.L_skip_59:
    cmp	r1, r0
    ble	.L_skip_60
    b	.L_skip_115
.L_skip_60:
    sub	r0, #1
    cmp	r1, r0
    bne	.L_skip_61
    b	.L_skip_133
.L_skip_61:
    bl	.L_F_080293B4
    .ltorg
.L_skip_62:
    ldr	r0, =0x0000F05A
    cmp	r1, r0
    bne	.L_skip_63
    b	.L_skip_130
.L_skip_63:
    cmp	r1, r0
    bgt	.L_skip_66
    sub	r0, #2
    cmp	r1, r0
    bne	.L_skip_64
    b	.L_skip_124
.L_skip_64:
    cmp	r1, r0
    ble	.L_skip_65
    b	.L_skip_134
.L_skip_65:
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
    bl	.L_F_08028D5A
    .ltorg
.L_skip_66:
    ldr	r0, =0x0000F061
    cmp	r1, r0
    bne	.L_skip_67
    b	.L_skip_126
.L_skip_67:
    cmp	r1, r0
    bgt	.L_skip_69
    sub	r0, #6
    cmp	r1, r0
    bne	.L_skip_68
    b	.L_skip_114
.L_skip_68:
    bl	.L_F_080293B4
    .ltorg
.L_skip_69:
    ldr	r0, =0x0000F062
    cmp	r1, r0
    bne	.L_skip_70
    bl	.L_F_08028CA8
.L_skip_70:
    add	r0, #1
    cmp	r1, r0
    bne	.L_skip_71
    bl	.L_F_08028CE4
.L_skip_71:
    bl	.L_F_080293B4
    .ltorg
.L_skip_72:
    ldr	r0, =0x0000F0A1
    cmp	r1, r0
    bne	.L_skip_73
    bl	.L_F_08028994
.L_skip_73:
    cmp	r1, r0
    bgt	.L_skip_84
    sub	r0, #46
    cmp	r1, r0
    bne	.L_skip_74
    b	.L_skip_125
.L_skip_74:
    cmp	r1, r0
    bgt	.L_skip_78
    sub	r0, #2
    cmp	r1, r0
    bne	.L_skip_75
    bl	.L_F_08028B80
.L_skip_75:
    cmp	r1, r0
    ble	.L_skip_76
    bl	.L_F_08028BD4
.L_skip_76:
    sub	r0, #12
    cmp	r1, r0
    bne	.L_skip_77
    b	.L_skip_127
.L_skip_77:
    bl	.L_F_080293B4
    .ltorg
.L_skip_78:
    ldr	r0, =0x0000F082
    cmp	r1, r0
    bne	.L_skip_79
    bl	.L_F_08028B38
.L_skip_79:
    cmp	r1, r0
    bgt	.L_skip_81
    sub	r0, #1
    cmp	r1, r0
    bne	.L_skip_80
    bl	.L_F_08028ACC
.L_skip_80:
    bl	.L_F_080293B4
    .ltorg
.L_skip_81:
    ldr	r0, =0x0000F091
    cmp	r1, r0
    bne	.L_skip_82
    bl	.L_F_08028A00
.L_skip_82:
    add	r0, #1
    cmp	r1, r0
    bne	.L_skip_83
    bl	.L_F_08028A6C
.L_skip_83:
    bl	.L_F_080293B4
    .ltorg
.L_skip_84:
    ldr	r0, =0x0000FE02
    cmp	r1, r0
    bne	.L_skip_85
    bl	.L_F_08029378
.L_skip_85:
    cmp	r1, r0
    bgt	.L_skip_90
    ldr	r0, =0x0000F0B1
    cmp	r1, r0
    bne	.L_skip_86
    b	.L_skip_137
.L_skip_86:
    cmp	r1, r0
    bgt	.L_skip_88
    sub	r0, #15
    cmp	r1, r0
    bne	.L_skip_87
    bl	.L_F_080289C0
.L_skip_87:
    bl	.L_F_080293B4
    .ltorg
.L_skip_88:
    ldr	r0, =0x0000FE01
    cmp	r1, r0
    bne	.L_skip_89
    bl	.L_F_08029364
.L_skip_89:
    bl	.L_F_080293B4
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_90:
    ldr	r0, =0x0000FE04
    cmp	r1, r0
    bne	.L_skip_91
    bl	.L_F_080292F4
.L_skip_91:
    cmp	r1, r0
    bge	.L_skip_92
    bl	.L_F_08029392
.L_skip_92:
    add	r0, #1
    cmp	r1, r0
    bne	.L_skip_93
    bl	.L_F_08029314
.L_skip_93:
    add	r0, #1
    cmp	r1, r0
    bne	.L_skip_94
    bl	.L_F_0802933C
.L_skip_94:
    bl	.L_F_080293B4
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_95:
    movs	r0, #211
    lsl	r0, r0, #2
    add	r1, r6, r0
    movs	r0, #5
    neg	r0, r0
    ldrb	r2, [r1, #0]
    and	r0, r2
    bl	.L_F_0802938C
.L_skip_96:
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
    bl	.L_F_0802938C
    .ltorg
.L_skip_97:
    ldr	r0, =UnkRam_02020630
    ldr	r3, =0x0000034F
    add	r2, r0, r3
    movs	r1, #4
    ldrb	r4, [r2, #0]
    orr	r1, r4
    strb	r1, [r2, #0]
    ldrh	r1, [r0, #2]
    add	r3, r0, #0
    cmp	r1, #2
    beq	.L_skip_100
    cmp	r1, #2
    bgt	.L_skip_98
    cmp	r1, #1
    beq	.L_skip_99
    b	.L_skip_103
    .ltorg
.L_skip_98:
    cmp	r1, #3
    beq	.L_skip_101
    b	.L_skip_103
.L_skip_99:
    ldr	r0, =PlayerDuelData
    ldr	r6, =0x0000562F
    add	r0, r0, r6
    movs	r1, #31
    ldrb	r2, [r0, #0]
    and	r1, r2
    movs	r2, #64
    b	.L_skip_102
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_100:
    ldr	r0, =PlayerDuelData
    ldr	r4, =0x0000562F
    add	r0, r0, r4
    movs	r1, #31
    ldrb	r6, [r0, #0]
    and	r1, r6
    movs	r2, #32
    b	.L_skip_102
    .ltorg
.L_skip_101:
    ldr	r0, =PlayerDuelData
    ldr	r1, =0x0000562F
    add	r0, r0, r1
    movs	r1, #31
    ldrb	r2, [r0, #0]
    and	r1, r2
    movs	r2, #96
.L_skip_102:
    orr	r1, r2
    strb	r1, [r0, #0]
.L_skip_103:
    movs	r4, #211
    lsl	r4, r4, #2
    add	r1, r3, r4
    movs	r0, #5
    neg	r0, r0
    ldrb	r6, [r1, #0]
    and	r0, r6
    bl	.L_F_0802938C
    .ltorg
.L_skip_104:
    movs	r1, #211
    lsl	r1, r1, #2
    add	r0, r6, r1
    movs	r1, #32
.L_skip_105:
    ldrb	r2, [r0, #0]
    orr	r1, r2
    movs	r2, #5
    neg	r2, r2
    and	r1, r2
    strb	r1, [r0, #0]
    movs	r0, #1
    bl	.L_F_080293C8
.L_skip_106:
    ldr	r2, =UnkRam_02020630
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
    bl	.L_F_080293C8
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_107:
    ldr	r1, =PlayerDuelData
    mov	r0, ip
    ldrh	r3, [r6, #2]
    sub	r2, r0, r3
    ldr	r0, =PLAYER_DUEL_DATA_SIZE
    mul	r0, r2
    add	r1, #4
    add	r0, r0, r1
    ldrh	r1, [r6, #4]
    str	r1, [r0, #0]
    movs	r0, #5
    neg	r0, r0
    ldrb	r4, [r5, #0]
    and	r0, r4
    bl	.L_F_08028D5A
    .ltorg
.L_skip_108:
    ldr	r1, =UnkRam_02020630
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
    bl	.L_F_0802938C
    .ltorg
.L_skip_109:
    ldrh	r2, [r6, #2]
    cmp	r2, #255
    beq	.L_skip_110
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
    b	.L_skip_111
.L_skip_110:
    movs	r3, #255
.L_skip_111:
    ldr	r4, =UnkRam_02020630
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
    bl	.L_F_080293A8
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_112:
    ldr	r1, =PlayerDuelData
    ldr	r3, =UnkRam_0202787E - PlayerDuelData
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
    bl	.L_F_0802938C
    .ltorg
.L_skip_113:
    ldr	r1, =PlayerDuelData
    ldr	r3, =UnkRam_0202787E - PlayerDuelData
    add	r1, r1, r3
    movs	r0, #33
    neg	r0, r0
    ldrb	r4, [r1, #0]
    and	r0, r4
    strb	r0, [r1, #0]
    ldr	r1, =UnkRam_02020630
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
    bl	.L_F_0802938C
    .ltorg
.L_skip_114:
    ldr	r2, =UnkRam_02020630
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
    bl	.L_F_0802938C
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_115:
    ldr	r2, =UnkRam_02020630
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
    bl	.L_F_0802938C
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_116:
    ldr	r1, =UnkRam_02020630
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
    bl	.L_F_0802938C
    .ltorg
.L_skip_117:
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
    bl	.L_F_0802938C
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_118:
    ldr	r1, =UnkRam_02020630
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
    bl	.L_F_0802938C
    .ltorg
.L_skip_119:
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
    bl	.L_F_0802938C
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_120:
    ldr	r1, =UnkRam_02020630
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
    bl	.L_F_0802938C
    .ltorg
.L_skip_121:
    ldr	r1, =UnkRam_02020630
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
    bl	.L_F_0802938C
    .ltorg
.L_skip_122:
    ldr	r0, =0x00000202
    add	r1, r6, r0
    movs	r0, #0
    strh	r0, [r1, #0]
    movs	r2, #211
    lsl	r2, r2, #2
    add	r1, r6, r2
    sub	r0, #5
    bl	.L_F_08029388
    .ltorg
.L_skip_123:
    ldr	r2, =UnkRam_02020630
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
    bl	.L_F_0802938C
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_124:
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
    bl	.L_F_0802938C
    .ltorg
.L_skip_125:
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
    bl	.L_F_0802938C
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_126:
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
    bl	.L_F_0802938C
    .ltorg
.L_skip_127:
    ldr	r1, =UnkRam_02020630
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
    bl	.L_F_0802938C
    .ltorg
.L_skip_128:
    ldr	r1, =PlayerDuelData
    ldr	r3, =0x00005630
    add	r1, r1, r3
    movs	r0, #1
    ldrb	r4, [r1, #0]
    orr	r0, r4
    strb	r0, [r1, #0]
    ldr	r1, =UnkRam_02020630
    movs	r6, #211
    lsl	r6, r6, #2
    add	r1, r1, r6
    movs	r0, #5
    neg	r0, r0
    ldrb	r2, [r1, #0]
    and	r0, r2
    bl	.L_F_080293C4
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_F_080286D0:
    ldr	r1, =UnkRam_02020630
    movs	r3, #211
    lsl	r3, r3, #2
    add	r1, r1, r3
    movs	r0, #5
    neg	r0, r0
    ldrb	r4, [r1, #0]
    and	r0, r4
    bl	.L_F_080293C4
    .ltorg
.L_F_080286E8:
    ldr	r0, =0x0000034F
    add	r2, r6, r0
    ldrb	r1, [r2, #0]
    lsl	r0, r1, #26
    cmp	r0, #0
    bge	.L_skip_129
    bl	.L_F_0802937E
.L_skip_129:
    movs	r0, #32
    orr	r0, r1
    strb	r0, [r2, #0]
    bl	.L_F_0802937E
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_130:
    ldr	r0, =MonsterRecord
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
    bl	.L_F_0802938C
    .ltorg
.L_skip_131:
    bl	F_0802794C
    ldr	r1, =UnkRam_02020630
    movs	r0, #212
    lsl	r0, r0, #2
    add	r2, r1, r0
    movs	r0, #2
    ldrb	r3, [r2, #0]
    orr	r0, r3
    strb	r0, [r2, #0]
    ldr	r4, =0x000005DC
    add	r2, r1, r4
    movs	r0, #0
    strb	r0, [r2, #0]
    movs	r6, #211
    lsl	r6, r6, #2
    add	r1, r1, r6
    sub	r0, #5
    ldrb	r2, [r1, #0]
    and	r0, r2
    bl	.L_F_0802938C
    .ltorg
.L_skip_132:
    ldr	r4, =UnkRam_0202048C
    add	r1, r6, #2
    add	r0, r4, #0
    movs	r2, #24
    bl	LoadDataInWordChuncks
    add	r0, r4, #0
    bl	F_080277AC
    ldr	r0, =0xFFFFFE03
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
    bl	.L_F_0802938C
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_133:
    ldr	r4, =UnkRam_02020630
    ldrh	r1, [r4, #4]
    lsl	r0, r1, #16
    ldrh	r2, [r4, #2]
    orr	r0, r2
    ldrh	r3, [r4, #8]
    lsl	r1, r3, #16
    ldrh	r6, [r4, #6]
    orr	r1, r6
    bl	F_080234F4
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
    bl	.L_F_0802938C
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_134:
    mov	r2, sp
    ldr	r4, =UnkRam_02020630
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
    ldr	r2, =0xFFF81FFF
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
    bl	F_08059478
    bl	.L_F_0802939A
    .ltorg
.L_F_08028868:
    ldr	r4, =UnkRam_020204A4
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
    ldr	r0, =0xFFFFFE03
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
    bl	.L_F_0802938C
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_F_080288C0:
    ldr	r1, =EffectContext
    ldr	r2, =UnkRam_0202048C - EffectContext
    add	r0, r1, r2
    ldr	r0, [r0, #0]
    lsl	r0, r0, #13
    lsr	r0, r0, #26
    lsl	r4, r0, #25
    movs	r0, #128
    lsl	r0, r0, #24
    orr	r4, r0
    ldr	r3, =0x0000078D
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
    beq	.L_skip_135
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
    b	.L_skip_136
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_135:
    add	r3, r4, #0
    orr	r3, r0
.L_skip_136:
    movs	r0, #242
    lsl	r0, r0, #3
    add	r2, r5, r0
    ldr	r1, =0x00000792
    add	r0, r5, r1
    ldrh	r0, [r0, #0]
    lsl	r1, r0, #16
    ldrh	r2, [r2, #0]
    orr	r1, r2
    add	r0, r3, #0
    bl	F_080234F4
    ldr	r2, =0x000007A4
    add	r0, r5, r2
    ldr	r3, =0x0000078C
    add	r1, r5, r3
    movs	r2, #24
    bl	LoadDataInWordChuncks
    ldr	r2, =UnkRam_02020630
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
    bl	.L_F_0802938C
    .ltorg
.L_skip_137:
    ldrh	r3, [r6, #4]
    lsl	r1, r3, #16
    ldrh	r4, [r6, #2]
    orr	r1, r4
    add	r0, r1, #0
    bl	F_080234F4
    movs	r0, #211
    lsl	r0, r0, #2
    add	r1, r6, r0
    movs	r0, #5
    neg	r0, r0
    ldrb	r2, [r1, #0]
    and	r0, r2
    bl	.L_F_0802938C
.L_F_08028994:
    ldrh	r1, [r6, #2]
    add	r2, r6, #4
    movs	r0, #0
    movs	r3, #8
    bl	F_080269D0
    ldr	r0, =PlayerDuelData
    ldr	r3, =0x00005641
    add	r0, r0, r3
    mov	r1, r8
    ldrb	r4, [r0, #0]
    orr	r1, r4
    strb	r1, [r0, #0]
    movs	r0, #5
    neg	r0, r0
    ldrb	r6, [r5, #0]
    and	r0, r6
    b	.L_F_08028D5A
    .ltorg
.L_F_080289C0:
    ldr	r0, =UnkRam_020278A6
    ldr	r4, =UnkRam_02020632
    add	r1, r4, #0
    movs	r2, #16
    bl	LoadDataInWordChuncks
    ldr	r0, =0x0000034F
    add	r1, r4, r0
    movs	r0, #1
    ldrb	r2, [r1, #0]
    orr	r0, r2
    strb	r0, [r1, #0]
    ldr	r3, =0x0000034D
    add	r1, r4, r3
    movs	r0, #127
    ldrb	r6, [r1, #0]
    and	r0, r6
    strb	r0, [r1, #0]
    ldr	r0, =0x0000034A
    add	r4, r4, r0
    bl	.L_F_080293A0
    .ltorg
.L_F_08028A00:
    ldr	r4, =UnkRam_02020BD4
    ldr	r2, =0xFFFFFA62
    add	r1, r4, r2
    add	r0, r4, #0
    movs	r2, #48
    bl	LoadDataInWordChuncks
    add	r0, r4, #0
    bl	F_080277AC
    add	r0, r4, #0
    add	r0, #24
    bl	F_080277AC
    ldr	r3, =0xFFFFFA5C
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
    ldr	r0, =0xFFFFFDAD
    add	r1, r4, r0
    movs	r0, #8
    ldrb	r2, [r1, #0]
    orr	r0, r2
    strb	r0, [r1, #0]
    ldr	r3, =0xFFFFFDA8
    add	r4, r4, r3
    movs	r0, #5
    neg	r0, r0
    ldrb	r6, [r4, #0]
    and	r0, r6
    bl	.L_F_080293A8
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_F_08028A6C:
    ldr	r4, =UnkRam_02020630
    ldr	r0, =0x00000351
    add	r1, r4, r0
    movs	r0, #16
    ldrb	r2, [r1, #0]
    orr	r0, r2
    strb	r0, [r1, #0]
    ldr	r3, =0x0000034F
    add	r1, r4, r3
    movs	r0, #127
    ldrb	r6, [r1, #0]
    and	r0, r6
    strb	r0, [r1, #0]
    ldr	r5, =UnkRam_0202048C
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
    bl	.L_F_080293A0
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_F_08028ACC:
    ldr	r4, =UnkRam_02020BD4
    ldr	r2, =0xFFFFFA62
    add	r1, r4, r2
    add	r0, r4, #0
    movs	r2, #48
    bl	LoadDataInWordChuncks
    add	r0, r4, #0
    bl	F_080277AC
    add	r0, r4, #0
    add	r0, #24
    bl	F_080277AC
    ldr	r3, =0xFFFFFA5C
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
    ldr	r0, =0xFFFFFDAD
    add	r1, r4, r0
    movs	r0, #2
    ldrb	r2, [r1, #0]
    orr	r0, r2
    strb	r0, [r1, #0]
    ldr	r3, =0xFFFFFDA8
    add	r4, r4, r3
    movs	r0, #5
    neg	r0, r0
    ldrb	r6, [r4, #0]
    and	r0, r6
    bl	.L_F_080293A8
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_F_08028B38:
    ldr	r0, =0x00000351
    add	r1, r6, r0
    movs	r0, #4
    ldrb	r2, [r1, #0]
    orr	r0, r2
    strb	r0, [r1, #0]
    ldr	r3, =0x0000034F
    add	r1, r6, r3
    movs	r0, #127
    ldrb	r4, [r1, #0]
    and	r0, r4
    strb	r0, [r1, #0]
    ldr	r4, =UnkRam_0202048C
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
    bl	.L_F_0802938C
    .ltorg
.L_F_08028B80:
    ldr	r3, =0x000005A4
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
    ldr	r0, =0x00000351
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
    b	.L_F_0802938C
    .ltorg
.L_F_08028BD4:
    ldr	r5, =UnkRam_02020630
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
    ldr	r0, =0xFFFFFE01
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
    ldr	r1, =0xFFF81FFF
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
    bl	F_08059478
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
    bl	F_080234F4
    movs	r4, #211
    lsl	r4, r4, #2
    add	r5, r5, r4
    movs	r0, #5
    neg	r0, r0
    ldrb	r6, [r5, #0]
    and	r0, r6
    b	.L_F_08028D5A
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_F_08028CA8:
    ldr	r5, =UnkRam_02020630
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
    b	.L_F_0802938C
    .ltorg
.L_F_08028CE4:
    ldr	r4, =UnkRam_02020984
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
    b	.L_F_080293A8
    .ltorg
.L_F_08028D08:
    movs	r4, #213
    lsl	r4, r4, #2
    add	r0, r6, r4
    movs	r1, #1
    bl	F_080083F8
    ldr	r0, =0x00000351
    add	r1, r6, r0
    movs	r0, #128
    ldrb	r2, [r1, #0]
    orr	r0, r2
    strb	r0, [r1, #0]
    movs	r0, #5
    neg	r0, r0
    ldrb	r3, [r5, #0]
    and	r0, r3
    b	.L_F_08028D5A
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_F_08028D30:
    movs	r0, #0
    bl	F_08026F80
    ldr	r1, =UnkRam_02020630
    movs	r4, #211
    lsl	r4, r4, #2
    add	r1, r1, r4
    movs	r0, #5
    neg	r0, r0
    ldrb	r6, [r1, #0]
    and	r0, r6
    b	.L_F_0802938C
    .ltorg
.L_F_08028D4C:
    movs	r0, #0
    bl	F_0802703C
.L_F_08028D52:
    movs	r0, #5
    neg	r0, r0
    ldrb	r1, [r5, #0]
    and	r0, r1
.L_F_08028D5A:
    strb	r0, [r5, #0]
    movs	r0, #1
    b	.L_F_080293C8
.L_F_08028D60:
    movs	r0, #0
    bl	F_08027224
    b	.L_F_0802937E
.L_F_08028D68:
    movs	r0, #0
    bl	F_08027308
    ldr	r1, =UnkRam_02020630
    movs	r4, #211
    lsl	r4, r4, #2
    add	r1, r1, r4
    movs	r0, #5
    neg	r0, r0
    ldrb	r6, [r1, #0]
    and	r0, r6
    b	.L_F_0802938C
    .ltorg
.L_F_08028D84:
    movs	r0, #0
    bl	F_080273EC
    movs	r0, #211
    lsl	r0, r0, #2
    add	r1, r6, r0
    movs	r0, #5
    neg	r0, r0
    ldrb	r2, [r1, #0]
    and	r0, r2
    b	.L_F_0802938C
.L_F_08028D9A:
    ldr	r0, =UnkRam_02020630
    ldrh	r1, [r0, #2]
    lsr	r4, r1, #8
    lsl	r1, r1, #24
    lsr	r7, r1, #24
    movs	r1, #1
    sub	r4, r1, r4
    add	r3, r0, #0
    cmp	r7, #0
    beq	.L_skip_138
    ldr	r6, =0x00007FFF
    mov	r8, r6
    ldr	r0, =PLAYER_DUEL_DATA_SIZE
    add	r1, r4, #0
    mul	r1, r0
    ldr	r0, =PlayerDuelData
    add	r0, #36
    add	r2, r1, r0
    lsl	r1, r4, #1
    add	r0, r3, #2
    add	r3, r1, r0
    ldr	r0, =0xFFFF8000
    mov	r9, r0
    add	r5, r7, #0
.L_loop:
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
    bne	.L_loop
.L_skip_138:
    ldr	r0, =PLAYER_DUEL_DATA_SIZE
    add	r1, r4, #0
    mul	r1, r0
    ldr	r0, =PlayerDuelData
    add	r1, r1, r0
    movs	r0, #127
    and	r7, r0
    movs	r0, #128
    neg	r0, r0
    ldrb	r2, [r1, #27]
    and	r0, r2
    orr	r0, r7
    strb	r0, [r1, #27]
    ldr	r0, =0x0000F031
    bl	F_08026E2C
    ldr	r1, =UnkRam_02020630
    ldr	r3, =0x0000034E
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
    b	.L_F_0802938C
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_F_08028E40:
    ldrh	r0, [r6, #2]
    lsr	r4, r0, #8
    lsl	r0, r0, #24
    lsr	r7, r0, #24
    movs	r0, #1
    sub	r4, r0, r4
    movs	r5, #0
    cmp	r5, r7
    bge	.L_skip_139
    ldr	r0, =UnkRam_02020630
    ldr	r3, =PLAYER_DUEL_DATA_SIZE
    mov	r8, r3
    movs	r6, #255
    mov	ip, r6
    add	r6, r0, #4
    ldr	r0, =PlayerDuelData
    ldr	r1, =UnkRam_02024A74 - PlayerDuelData
    add	r0, r0, r1
    mov	sl, r0
    movs	r1, #1
    add	r0, r4, #0
    and	r0, r1
    lsl	r0, r0, #7
    mov	r9, r0
.L_loop_2:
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
    ldr	r2, =PlayerDuelData
    add	r3, r3, r2
    movs	r1, #15
    mov	r0, r9
    orr	r0, r1
    mov	r1, ip
    and	r0, r1
    lsl	r0, r0, #12
    ldr	r1, [r3, #48]
    ldr	r2, =0xFFF00FFF
    and	r1, r2
    orr	r1, r0
    str	r1, [r3, #48]
    add	r1, r5, #0
    mov	r2, ip
    and	r1, r2
    lsl	r1, r1, #4
    ldr	r0, =0xFFFFF00F
    ldrh	r2, [r3, #50]
    and	r0, r2
    orr	r0, r1
    strh	r0, [r3, #50]
    add	r6, #2
    add	r5, #1
    cmp	r5, r7
    blt	.L_loop_2
.L_skip_139:
    ldr	r0, =PLAYER_DUEL_DATA_SIZE
    add	r3, r4, #0
    mul	r3, r0
    ldr	r4, =PlayerDuelData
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
    ldr	r0, =0x0000F032
    bl	F_08026E2C
    ldr	r1, =UnkRam_02020630
    ldr	r3, =0x0000034E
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
    b	.L_F_0802938C
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_F_08028F3C:
    ldr	r0, =UnkRam_02020630
    ldrh	r1, [r0, #2]
    lsr	r4, r1, #8
    lsl	r1, r1, #24
    lsr	r7, r1, #24
    movs	r1, #1
    sub	r4, r1, r4
    movs	r5, #0
    add	r3, r0, #0
    cmp	r5, r7
    bge	.L_skip_140
    ldr	r6, =PLAYER_DUEL_DATA_SIZE
    mov	r8, r6
    movs	r0, #255
    mov	ip, r0
    add	r6, r3, #4
    ldr	r1, =PlayerDuelData
    ldr	r2, =UnkRam_02024AF4 - PlayerDuelData
    add	r1, r1, r2
    mov	sl, r1
    movs	r1, #1
    add	r0, r4, #0
    and	r0, r1
    lsl	r0, r0, #7
    mov	r9, r0
.L_loop_3:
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
    ldr	r0, =PlayerDuelData
    add	r3, r3, r0
    movs	r1, #12
    mov	r0, r9
    orr	r0, r1
    mov	r1, ip
    and	r0, r1
    lsl	r0, r0, #12
    ldr	r1, [r3, #48]
    ldr	r2, =0xFFF00FFF
    and	r1, r2
    orr	r1, r0
    str	r1, [r3, #48]
    add	r1, r5, #0
    mov	r2, ip
    and	r1, r2
    lsl	r1, r1, #4
    ldr	r0, =0xFFFFF00F
    ldrh	r2, [r3, #50]
    and	r0, r2
    orr	r0, r1
    strh	r0, [r3, #50]
    add	r6, #2
    add	r5, #1
    cmp	r5, r7
    blt	.L_loop_3
.L_skip_140:
    ldr	r0, =PLAYER_DUEL_DATA_SIZE
    add	r1, r4, #0
    mul	r1, r0
    ldr	r3, =PlayerDuelData
    add	r1, r1, r3
    movs	r0, #127
    and	r7, r0
    lsl	r2, r7, #6
    ldr	r0, =0xFFFFE03F
    ldrh	r4, [r1, #28]
    and	r0, r4
    orr	r0, r2
    strh	r0, [r1, #28]
    ldr	r0, =0x0000F033
    bl	F_08026E2C
    ldr	r1, =UnkRam_02020630
    ldr	r6, =0x0000034E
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
    b	.L_F_0802938C
    .ltorg
.L_F_08029028:
    ldrh	r0, [r6, #2]
    lsr	r4, r0, #8
    lsl	r0, r0, #24
    lsr	r7, r0, #24
    mov	r0, ip
    sub	r4, r0, r4
    movs	r5, #0
    cmp	r5, r7
    bge	.L_skip_141
    ldr	r1, =PLAYER_DUEL_DATA_SIZE
    mov	r8, r1
    movs	r2, #255
    mov	ip, r2
    add	r6, #4
    ldr	r3, =PlayerDuelData
    ldr	r0, =UnkRam_02024B74 - PlayerDuelData
    add	r3, r3, r0
    mov	sl, r3
    movs	r1, #1
    add	r0, r4, #0
    and	r0, r1
    lsl	r0, r0, #7
    mov	r9, r0
.L_loop_4:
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
    ldr	r1, =PlayerDuelData
    add	r3, r3, r1
    movs	r1, #13
    mov	r0, r9
    orr	r0, r1
    mov	r2, ip
    and	r0, r2
    lsl	r0, r0, #12
    ldr	r1, [r3, #48]
    ldr	r2, =0xFFF00FFF
    and	r1, r2
    orr	r1, r0
    str	r1, [r3, #48]
    add	r1, r5, #0
    mov	r0, ip
    and	r1, r0
    lsl	r1, r1, #4
    ldr	r0, =0xFFFFF00F
    ldrh	r2, [r3, #50]
    and	r0, r2
    orr	r0, r1
    strh	r0, [r3, #50]
    add	r6, #2
    add	r5, #1
    cmp	r5, r7
    blt	.L_loop_4
.L_skip_141:
    ldr	r0, =PLAYER_DUEL_DATA_SIZE
    add	r2, r4, #0
    mul	r2, r0
    ldr	r3, =PlayerDuelData
    add	r2, r2, r3
    movs	r0, #127
    and	r7, r0
    lsl	r3, r7, #13
    ldr	r0, [r2, #28]
    ldr	r1, =0xFFF01FFF
    and	r0, r1
    orr	r0, r3
    str	r0, [r2, #28]
    ldr	r0, =0x0000F034
    bl	F_08026E2C
    ldr	r1, =UnkRam_02020630
    ldr	r4, =0x0000034E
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
    b	.L_F_0802938C
    .ltorg
.L_F_08029110:
    ldr	r0, =UnkRam_02020630
    ldrh	r1, [r0, #2]
    lsr	r4, r1, #8
    lsl	r1, r1, #24
    lsr	r7, r1, #24
    movs	r1, #1
    sub	r4, r1, r4
    movs	r5, #0
    add	r3, r0, #0
    cmp	r5, r7
    bge	.L_skip_142
    ldr	r6, =PLAYER_DUEL_DATA_SIZE
    mov	r8, r6
    movs	r0, #255
    mov	ip, r0
    add	r6, r3, #4
    ldr	r1, =PlayerDuelData
    ldr	r2, =PlayerDuelData_unk_29A4_0
    add	r1, r1, r2
    mov	sl, r1
    movs	r1, #1
    add	r0, r4, #0
    and	r0, r1
    lsl	r0, r0, #7
    mov	r9, r0
.L_loop_5:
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
    ldr	r0, =PlayerDuelData
    add	r3, r3, r0
    movs	r1, #11
    mov	r0, r9
    orr	r0, r1
    mov	r1, ip
    and	r0, r1
    lsl	r0, r0, #12
    ldr	r1, [r3, #48]
    ldr	r2, =0xFFF00FFF
    and	r1, r2
    orr	r1, r0
    str	r1, [r3, #48]
    add	r1, r5, #0
    mov	r2, ip
    and	r1, r2
    lsl	r1, r1, #4
    ldr	r0, =0xFFFFF00F
    ldrh	r2, [r3, #50]
    and	r0, r2
    orr	r0, r1
    strh	r0, [r3, #50]
    add	r6, #2
    add	r5, #1
    cmp	r5, r7
    blt	.L_loop_5
.L_skip_142:
    ldr	r0, =PLAYER_DUEL_DATA_SIZE
    add	r1, r4, #0
    mul	r1, r0
    ldr	r3, =PlayerDuelData
    add	r1, r1, r3
    movs	r0, #127
    and	r7, r0
    lsl	r2, r7, #4
    ldr	r0, =0xFFFFF80F
    ldrh	r4, [r1, #30]
    and	r0, r4
    orr	r0, r2
    strh	r0, [r1, #30]
    ldr	r0, =0x0000F035
    bl	F_08026E2C
    ldr	r1, =UnkRam_02020630
    ldr	r6, =0x0000034E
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
    b	.L_F_0802938C
    .ltorg
.L_F_080291FC:
    ldrh	r0, [r6, #2]
    lsr	r4, r0, #8
    lsl	r0, r0, #24
    lsr	r7, r0, #24
    movs	r0, #1
    sub	r4, r0, r4
    movs	r5, #0
    cmp	r5, r7
    bge	.L_skip_143
    ldr	r0, =UnkRam_02020630
    ldr	r1, =PLAYER_DUEL_DATA_SIZE
    mov	r8, r1
    movs	r2, #255
    mov	ip, r2
    add	r6, r0, #4
    ldr	r3, =PlayerDuelData
    ldr	r0, =UnkRam_02024C74 - PlayerDuelData
    add	r3, r3, r0
    mov	sl, r3
    movs	r1, #1
    add	r0, r4, #0
    and	r0, r1
    lsl	r0, r0, #7
    mov	r9, r0
.L_loop_6:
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
    ldr	r1, =PlayerDuelData
    add	r3, r3, r1
    movs	r1, #14
    mov	r0, r9
    orr	r0, r1
    mov	r2, ip
    and	r0, r2
    lsl	r0, r0, #12
    ldr	r1, [r3, #48]
    ldr	r2, =0xFFF00FFF
    and	r1, r2
    orr	r1, r0
    str	r1, [r3, #48]
    add	r1, r5, #0
    mov	r0, ip
    and	r1, r0
    lsl	r1, r1, #4
    ldr	r0, =0xFFFFF00F
    ldrh	r2, [r3, #50]
    and	r0, r2
    orr	r0, r1
    strh	r0, [r3, #50]
    add	r6, #2
    add	r5, #1
    cmp	r5, r7
    blt	.L_loop_6
.L_skip_143:
    ldr	r0, =PLAYER_DUEL_DATA_SIZE
    add	r2, r4, #0
    mul	r2, r0
    ldr	r3, =PlayerDuelData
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
    ldr	r0, =0x0000F036
    bl	F_08026E2C
    ldr	r1, =UnkRam_02020630
    ldr	r0, =0x0000034E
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
    b	.L_F_0802938C
    .ltorg
.L_F_080292F4:
    ldr	r0, =0x0000034F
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
    b	.L_F_0802938C
    .ltorg
.L_F_08029314:
    ldr	r1, =UnkRam_02020630
    ldr	r6, =0x0000034F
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
    b	.L_F_0802938C
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_F_0802933C:
    ldr	r1, =UnkRam_02020630
    ldr	r0, =0x0000034F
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
    b	.L_F_0802938C
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_F_08029364:
    ldr	r4, =UnkRam_02020630
    ldrh	r0, [r4, #2]
    bl	F_08027500
    movs	r0, #211
    lsl	r0, r0, #2
    add	r4, r4, r0
    b	.L_F_080293A0
    .ltorg
.L_F_08029378:
    ldrh	r0, [r6, #2]
    bl	F_080275C8
.L_F_0802937E:
    movs	r2, #211
    lsl	r2, r2, #2
    add	r1, r6, r2
    movs	r0, #5
    neg	r0, r0
.L_F_08029388:
    ldrb	r3, [r1, #0]
    and	r0, r3
.L_F_0802938C:
    strb	r0, [r1, #0]
    movs	r0, #1
    b	.L_F_080293C8
.L_F_08029392:
    ldr	r4, =UnkRam_02020630
    ldrh	r0, [r4, #2]
    bl	F_08027694
.L_F_0802939A:
    movs	r6, #211
    lsl	r6, r6, #2
    add	r4, r4, r6
.L_F_080293A0:
    movs	r0, #5
    neg	r0, r0
    ldrb	r1, [r4, #0]
    and	r0, r1
.L_F_080293A8:
    strb	r0, [r4, #0]
    movs	r0, #1
    b	.L_F_080293C8
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_F_080293B4:
    ldr	r1, =UnkRam_02020630
    movs	r2, #211
    lsl	r2, r2, #2
    add	r1, r1, r2
    movs	r0, #5
    neg	r0, r0
    ldrb	r3, [r1, #0]
    and	r0, r3
.L_F_080293C4:
    strb	r0, [r1, #0]
.L_F_080293C6:
    movs	r0, #0
.L_F_080293C8:
    add	sp, #48
    pop	{r3, r4, r5}
    mov	r8, r3
    mov	r9, r4
    mov	sl, r5
    pop	{r4, r5, r6, r7}
    pop	{r1}
    bx	r1
    .ltorg
