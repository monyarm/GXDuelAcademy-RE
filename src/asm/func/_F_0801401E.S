.file "_F_0801401E.S"
.thumb
    movs	r6, #127
    ldr	r4, [sp, #44]
    and	r4, r6
    add	r0, r4, #0
    sub	r0, #100
    lsl	r0, r0, #24
    lsr	r0, r0, #24
    cmp	r0, #26
    bhi	.L_skip
    bl	F_080152B0
.L_skip:
    ldr	r1, =card_number_to_id
    ldrh	r2, [r7, #0]
    lsl	r0, r2, #1
    add	r0, r0, r1
    ldrh	r2, [r0, #0]
    ldr	r0, =0x0000154A
    cmp	r2, r0
    bne	.L_skip_2
    b	.L_skip_3
.L_skip_2:
    cmp	r2, r0
    ble	.L_skip_4
    b	.L_skip_5
.L_skip_4:
    ldr	r0, =0x000012AC
    cmp	r2, r0
    bne	.L_skip_6
    b	.L_skip_7
.L_skip_6:
    cmp	r2, r0
    bgt	.L_skip_8
    ldr	r0, =0x00001184
    cmp	r2, r0
    bne	.L_skip_9
    bl	F_080149A4
.L_skip_9:
    cmp	r2, r0
    bgt	.L_skip_10
    sub	r0, #110
    cmp	r2, r0
    bne	.L_skip_11
    b	.L_skip_12
.L_skip_11:
    cmp	r2, r0
    bgt	.L_skip_13
    ldr	r0, =0x00000FB2
    cmp	r2, r0
    bne	.L_skip_14
    b	.L_skip_15
.L_skip_14:
    add	r0, #223
    cmp	r2, r0
    bne	.L_skip_16
    b	.L_skip_17
.L_skip_16:
    bl	F_080152B0
    .hword 0x0000
    movs	r2, #80
    lsl	r2, r0, #8
    cmp	r3, #8
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_13:
    ldr	r0, =0x00001128
    cmp	r2, r0
    bne	.L_skip_18
    b	.L_skip_19
.L_skip_18:
    add	r0, #21
    cmp	r2, r0
    bne	.L_skip_20
    b	.L_skip_21
.L_skip_20:
    bl	F_080152B0
    .ltorg
.L_skip_10:
    ldr	r0, =0x000011D0
    cmp	r2, r0
    bne	.L_skip_22
    b	.L_skip_23
.L_skip_22:
    cmp	r2, r0
    bgt	.L_skip_24
    sub	r0, #61
    cmp	r2, r0
    bne	.L_skip_25
    b	.L_skip_26
.L_skip_25:
    add	r0, #23
    cmp	r2, r0
    bne	.L_skip_27
    b	.L_skip_28
.L_skip_27:
    bl	F_080152B0
    .ltorg
.L_skip_24:
    ldr	r0, =0x0000129E
    cmp	r2, r0
    bne	.L_skip_29
    b	.L_skip_3
.L_skip_29:
    add	r0, #2
    cmp	r2, r0
    bne	.L_skip_30
    b	.L_skip_31
.L_skip_30:
    bl	F_080152B0
    .ltorg
.L_skip_8:
    ldr	r0, =0x000013AD
    cmp	r2, r0
    bne	.L_skip_32
    b	.L_skip_33
.L_skip_32:
    cmp	r2, r0
    bgt	.L_skip_34
    sub	r0, #54
    cmp	r2, r0
    bne	.L_skip_35
    b	.L_skip_36
.L_skip_35:
    cmp	r2, r0
    bgt	.L_skip_37
    sub	r0, #65
    cmp	r2, r0
    bne	.L_skip_38
    bl	F_080148EC
.L_skip_38:
    add	r0, #7
    cmp	r2, r0
    bne	.L_skip_39
    bl	F_08014950
.L_skip_39:
    bl	F_080152B0
    .ltorg
.L_skip_37:
    ldr	r0, =0x00001397
    cmp	r2, r0
    bne	.L_skip_40
    bl	F_080149D0
.L_skip_40:
    add	r0, #16
    cmp	r2, r0
    bne	.L_skip_41
    bl	F_080149FA
.L_skip_41:
    bl	F_080152B0
    .ltorg
.L_skip_34:
    ldr	r0, =0x00001486
    cmp	r2, r0
    bne	.L_skip_42
    bl	F_08014A90
.L_skip_42:
    cmp	r2, r0
    bgt	.L_skip_43
    sub	r0, #158
    cmp	r2, r0
    bne	.L_skip_44
    bl	F_08014A28
.L_skip_44:
    add	r0, #156
    cmp	r2, r0
    bne	.L_skip_45
    bl	F_08014A4A
.L_skip_45:
    bl	F_080152B0
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_43:
    ldr	r0, =0x000014EC
    cmp	r2, r0
    bne	.L_skip_46
    bl	F_08014AD4
.L_skip_46:
    add	r0, #16
    cmp	r2, r0
    bne	.L_skip_47
    bl	F_08014B68
.L_skip_47:
    bl	F_080152B0
    .ltorg
.L_skip_5:
    ldr	r0, =0x000017E1
    cmp	r2, r0
    bne	.L_skip_48
    bl	F_08014E94
.L_skip_48:
    cmp	r2, r0
    bgt	.L_skip_49
    ldr	r0, =0x00001617
    cmp	r2, r0
    bne	.L_skip_50
    bl	F_08014D2C
.L_skip_50:
    cmp	r2, r0
    bgt	.L_skip_51
    sub	r0, #27
    cmp	r2, r0
    bne	.L_skip_52
    b	.L_skip_53
.L_skip_52:
    cmp	r2, r0
    bgt	.L_skip_54
    sub	r0, #175
    cmp	r2, r0
    bne	.L_skip_55
    bl	F_08014C10
.L_skip_55:
    add	r0, #48
    cmp	r2, r0
    bne	.L_skip_56
    b	.L_skip_57
.L_skip_56:
    bl	F_080152B0
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_54:
    ldr	r0, =0x0000160D
    cmp	r2, r0
    bne	.L_skip_58
    bl	F_08014C4C
.L_skip_58:
    add	r0, #8
    cmp	r2, r0
    bne	.L_skip_59
    bl	F_08014CF4
.L_skip_59:
    bl	F_080152B0
    .ltorg
.L_skip_51:
    ldr	r0, =0x0000172B
    cmp	r2, r0
    bne	.L_skip_60
    bl	F_08014DC2
.L_skip_60:
    cmp	r2, r0
    bgt	.L_skip_61
    sub	r0, #230
    cmp	r2, r0
    bne	.L_skip_62
    bl	F_08014D64
.L_skip_62:
    add	r0, #12
    cmp	r2, r0
    bne	.L_skip_63
    bl	F_08014DA4
.L_skip_63:
    bl	F_080152B0
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_61:
    ldr	r0, =0x00001789
    cmp	r2, r0
    bne	.L_skip_64
    bl	F_08014DFC
.L_skip_64:
    add	r0, #64
    cmp	r2, r0
    bne	.L_skip_65
    bl	F_08014E6C
.L_skip_65:
    bl	F_080152B0
    .ltorg
.L_skip_49:
    ldr	r0, =0x00001894
    cmp	r2, r0
    bne	.L_skip_66
    bl	F_080150BC
.L_skip_66:
    cmp	r2, r0
    bgt	.L_skip_67
    sub	r0, #167
    cmp	r2, r0
    bne	.L_skip_68
    bl	F_08015018
.L_skip_68:
    cmp	r2, r0
    bgt	.L_skip_69
    sub	r0, #10
    cmp	r2, r0
    bne	.L_skip_70
    bl	F_08014F18
.L_skip_70:
    add	r0, #8
    cmp	r2, r0
    bne	.L_skip_71
    bl	F_08014FB8
.L_skip_71:
    bl	F_080152B0
    .ltorg
.L_skip_69:
    ldr	r0, =0x0000182D
    cmp	r2, r0
    bne	.L_skip_72
    bl	F_0801503C
.L_skip_72:
    add	r0, #53
    cmp	r2, r0
    bne	.L_skip_73
    bl	F_08015078
.L_skip_73:
    bl	F_080152B0
    .ltorg
.L_skip_67:
    ldr	r0, =0x000018F2
    cmp	r2, r0
    bne	.L_skip_74
    bl	F_08015182
.L_skip_74:
    cmp	r2, r0
    bgt	.L_skip_75
    sub	r0, #68
    cmp	r2, r0
    bne	.L_skip_76
    bl	F_08015078
.L_skip_76:
    add	r0, #21
    cmp	r2, r0
    bne	.L_skip_77
    bl	F_08015140
.L_skip_77:
    bl	F_080152B0
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_75:
    ldr	r0, =0x0000190F
    cmp	r2, r0
    bne	.L_skip_78
    bl	F_080151C4
.L_skip_78:
    add	r0, #52
    cmp	r2, r0
    bne	.L_skip_79
    bl	F_08015200
.L_skip_79:
    bl	F_080152B0
    .ltorg
.L_skip_15:
    movs	r2, #1
    ldr	r0, [sp, #48]
    and	r0, r2
    cmp	r0, #0
    bne	.L_skip_80
    bl	F_080152B0
.L_skip_80:
    ldr	r0, =0x000011D0
    ldr	r3, [sp, #56]
    lsl	r2, r3
    lsl	r2, r2, #16
    lsr	r2, r2, #16
    movs	r1, #14
    str	r1, [sp, #0]
    movs	r1, #0
    str	r1, [sp, #4]
    movs	r1, #255
    movs	r3, #1
    bl	ShowConfirmationPrompt
    add	r4, r0, #0
    lsl	r0, r4, #5
    sub	r0, r0, r4
    lsl	r0, r0, #2
    add	r0, r0, r4
    lsl	r0, r0, #2
    bl	F_0801517A
    .ltorg
.L_skip_23:
    movs	r2, #1
    ldr	r0, [sp, #48]
    and	r0, r2
    cmp	r0, #0
    bne	.L_skip_81
    bl	F_080152B0
.L_skip_81:
    ldr	r0, =0x00000FB2
    ldr	r4, [sp, #56]
    lsl	r2, r4
    lsl	r2, r2, #16
    lsr	r2, r2, #16
    movs	r1, #14
    str	r1, [sp, #0]
    movs	r1, #0
    str	r1, [sp, #4]
    movs	r1, #255
    movs	r3, #1
    bl	ShowConfirmationPrompt
    add	r4, r0, #0
    lsl	r0, r4, #5
    sub	r0, r0, r4
    lsl	r0, r0, #2
    add	r0, r0, r4
    lsl	r0, r0, #2
    bl	F_0801517A
    .ltorg
.L_skip_12:
    movs	r0, #1
    ldr	r5, [sp, #48]
    and	r0, r5
    cmp	r0, #0
    bne	.L_skip_82
    bl	F_080152B0
.L_skip_82:
    movs	r6, #0
    ldr	r3, =0x00002B08
    ldr	r0, [sp, #56]
    add	r2, r0, #0
    mul	r2, r3
    ldr	r4, =PlayerDuelData
    add	r1, r2, r4
    ldr	r0, [r1, #28]
    lsl	r0, r0, #12
    lsr	r0, r0, #25
    cmp	r6, r0
    blt	.L_skip_83
    bl	F_080152B0
.L_skip_83:
    ldr	r5, =card_stats
    mov	r9, r5
    mov	r8, r3
    add	r5, r1, #0
    ldr	r1, =0x00002924
    add	r0, r4, r1
    add	r3, r2, r0
.L_loop:
    ldrb	r2, [r3, #0]
    movs	r0, #127
    and	r0, r2
    lsl	r1, r0, #2
    add	r1, r1, r0
    lsl	r1, r1, #4
    movs	r0, #128
    and	r0, r2
    lsl	r0, r0, #24
    lsr	r0, r0, #31
    mov	r2, r8
    mul	r2, r0
    add	r0, r2, #0
    add	r1, r1, r0
    add	r1, r1, r4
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
    bhi	.L_skip_84
    ldr	r0, [r7, #4]
    add	r0, #100
    str	r0, [r7, #4]
.L_skip_84:
    add	r3, #1
    add	r6, #1
    ldr	r0, [r5, #28]
    lsl	r0, r0, #12
    lsr	r0, r0, #25
    cmp	r6, r0
    blt	.L_loop
    bl	F_080152B0
    .ltorg
.L_skip_17:
    movs	r0, #1
    ldr	r3, [sp, #48]
    and	r0, r3
    cmp	r0, #0
    bne	.L_skip_85
    bl	F_080152B0
.L_skip_85:
    movs	r0, #0
    movs	r1, #13
    bl	F_08010D64
    movs	r4, #100
    add	r1, r0, #0
    mul	r1, r4
    ldr	r0, [r7, #4]
    add	r0, r0, r1
    str	r0, [r7, #4]
    movs	r0, #1
    movs	r1, #13
    bl	F_08010D64
    add	r1, r0, #0
    mul	r1, r4
    bl	F_080152AA
.L_skip_19:
    movs	r0, #3
    ldr	r4, [sp, #48]
    and	r0, r4
    cmp	r0, #0
    bne	.L_skip_86
    bl	F_080152B0
.L_skip_86:
    ldr	r0, =0x00000FE4
    movs	r6, #14
    str	r6, [sp, #0]
    movs	r5, #0
    str	r5, [sp, #4]
    movs	r1, #255
    movs	r2, #3
    movs	r3, #1
    bl	ShowConfirmationPrompt
    add	r4, r0, #0
    ldr	r0, =0x00001477
    str	r6, [sp, #0]
    str	r5, [sp, #4]
    movs	r1, #255
    movs	r2, #3
    movs	r3, #1
    bl	ShowConfirmationPrompt
    mov	sl, r0
    ldr	r0, =0x0000182A
    str	r6, [sp, #0]
    str	r5, [sp, #4]
    movs	r1, #255
    movs	r2, #3
    movs	r3, #1
    bl	ShowConfirmationPrompt
    mov	r9, r0
    ldr	r0, =0x0000182B
    str	r6, [sp, #0]
    str	r5, [sp, #4]
    movs	r1, #255
    movs	r2, #3
    movs	r3, #1
    bl	ShowConfirmationPrompt
    mov	r8, r0
    ldr	r0, =0x0000182C
    str	r6, [sp, #0]
    str	r5, [sp, #4]
    movs	r1, #255
    movs	r2, #3
    movs	r3, #1
    bl	ShowConfirmationPrompt
    add	r4, sl
    add	r4, r9
    add	r4, r8
    add	r4, r4, r0
    lsl	r0, r4, #2
    add	r0, r0, r4
    lsl	r1, r0, #4
    sub	r1, r1, r0
    lsl	r1, r1, #2
    ldr	r0, [r7, #4]
    add	r0, r0, r1
    str	r0, [r7, #4]
    b	.L_skip_87
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_57:
    movs	r0, #1
    ldr	r5, [sp, #48]
    and	r0, r5
    cmp	r0, #0
    bne	.L_skip_88
    bl	F_080152B0
.L_skip_88:
    ldr	r0, [sp, #56]
    movs	r1, #1
    ldr	r2, [sp, #44]
    bl	F_08010CDC
    lsl	r1, r0, #5
    sub	r1, r1, r0
    lsl	r1, r1, #2
    add	r1, r1, r0
    bl	F_080152A8
.L_skip_33:
    movs	r0, #3
    ldr	r6, [sp, #48]
    and	r0, r6
    cmp	r0, #0
    bne	.L_skip_89
    bl	F_080152B0
.L_skip_89:
    ldr	r0, [sp, #44]
    movs	r1, #14
    bl	F_0800E158
    lsl	r0, r0, #16
    cmp	r0, #0
    bne	.L_skip_90
    bl	F_080152B0
.L_skip_90:
    ldr	r0, [r7, #4]
    movs	r1, #250
    lsl	r1, r1, #1
    add	r0, r0, r1
    str	r0, [r7, #4]
    b	.L_skip_87
.L_skip_7:
    movs	r0, #3
    ldr	r1, [sp, #48]
    and	r0, r1
    cmp	r0, #0
    bne	.L_skip_91
    bl	F_080152B0
.L_skip_91:
    ldr	r3, =PlayerDuelData
    lsl	r1, r4, #2
    add	r1, r1, r4
    lsl	r1, r1, #4
    movs	r0, #128
    ldr	r2, [sp, #44]
    and	r0, r2
    lsl	r0, r0, #24
    lsr	r0, r0, #31
    ldr	r2, =0x00002B08
    mul	r0, r2
    add	r1, r1, r0
    add	r1, r1, r3
    add	r1, #58
    ldrb	r1, [r1, #0]
    lsl	r0, r1, #5
    sub	r0, r0, r1
    lsl	r0, r0, #2
    add	r0, r0, r1
    bl	F_08015178
    .ltorg
.L_skip_21:
    movs	r0, #1
    ldr	r3, [sp, #48]
    and	r0, r3
    cmp	r0, #0
    bne	.L_skip_92
    bl	F_080152B0
.L_skip_92:
    movs	r0, #0
    movs	r1, #7
    bl	F_08010D64
    movs	r4, #100
    add	r1, r0, #0
    mul	r1, r4
    ldr	r0, [r7, #4]
    add	r0, r0, r1
    str	r0, [r7, #4]
    movs	r0, #1
    movs	r1, #7
    bl	F_08010D64
    add	r1, r0, #0
    mul	r1, r4
    bl	F_080152AA
.L_skip_26:
    movs	r0, #1
    ldr	r4, [sp, #48]
    and	r0, r4
    cmp	r0, #0
    bne	.L_skip_93
    bl	F_080152B0
.L_skip_93:
    ldr	r5, [sp, #52]
    lsl	r0, r5, #5
    sub	r0, r0, r5
    lsl	r0, r0, #2
    add	r0, r0, r5
    lsl	r0, r0, #2
    bl	F_0801517A
.L_skip_28:
    movs	r0, #3
    ldr	r6, [sp, #48]
    and	r0, r6
    cmp	r0, #0
    bne	.L_skip_94
    bl	F_080152B0
.L_skip_94:
    ldr	r1, =PlayerDuelData
    ldr	r0, =0x00002B08
    ldr	r2, [sp, #56]
    add	r4, r2, #0
    mul	r4, r0
    add	r4, r4, r1
    ldrb	r3, [r4, #27]
    lsr	r1, r3, #7
    movs	r3, #63
    add	r0, r3, #0
    ldrb	r5, [r4, #28]
    and	r0, r5
    lsl	r0, r0, #1
    orr	r0, r1
    lsl	r1, r0, #2
    add	r1, r1, r0
    lsl	r2, r1, #4
    sub	r2, r2, r1
    lsl	r2, r2, #2
    ldr	r0, [r7, #4]
    add	r0, r0, r2
    str	r0, [r7, #4]
    ldrb	r6, [r4, #27]
    lsr	r0, r6, #7
    ldrb	r4, [r4, #28]
    and	r3, r4
    lsl	r3, r3, #1
    orr	r3, r0
    lsl	r0, r3, #2
    add	r0, r0, r3
    lsl	r1, r0, #4
    sub	r1, r1, r0
    lsl	r1, r1, #2
.L_skip_87:
    ldr	r0, [r7, #8]
    add	r0, r0, r1
    str	r0, [r7, #8]
    bl	F_080152B0
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_3:
    movs	r0, #1
    ldr	r1, [sp, #48]
    and	r0, r1
    cmp	r0, #0
    bne	.L_skip_95
    bl	F_080152B0
.L_skip_95:
    movs	r5, #0
.L_loop_3:
    movs	r6, #0
    ldr	r2, =0x00002B08
    add	r1, r5, #0
    mul	r1, r2
    ldr	r3, =PlayerDuelData
    add	r0, r1, r3
    ldr	r0, [r0, #28]
    lsl	r0, r0, #12
    lsr	r0, r0, #25
    add	r4, r5, #1
    mov	r9, r4
    cmp	r6, r0
    bge	.L_skip_96
    mov	r8, r2
    ldr	r0, =0x00002924
    add	r0, r0, r3
    mov	ip, r0
    ldr	r4, =0x00001278
    add	r1, r1, r3
    mov	sl, r1
.L_loop_2:
    mov	r0, r8
    mul	r0, r5
    add	r0, r6, r0
    add	r0, ip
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
    mov	r2, r8
    mul	r2, r0
    add	r0, r2, #0
    add	r1, r1, r0
    add	r1, r1, r3
    ldrh	r1, [r1, #36]
    lsl	r0, r1, #17
    lsr	r0, r0, #16
    ldr	r1, =card_number_to_id
    add	r0, r0, r1
    ldrh	r1, [r0, #0]
    cmp	r1, r4
    beq	.L_skip_97
    cmp	r1, r4
    bgt	.L_skip_98
    ldr	r0, =0x00000FC9
    cmp	r1, r0
    beq	.L_skip_97
    b	.L_skip_99
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_98:
    ldr	r0, =0x0000142D
    cmp	r1, r0
    bne	.L_skip_99
.L_skip_97:
    ldr	r0, [r7, #4]
    movs	r2, #150
    lsl	r2, r2, #1
    add	r0, r0, r2
    str	r0, [r7, #4]
.L_skip_99:
    add	r6, #1
    mov	r1, sl
    ldr	r0, [r1, #28]
    lsl	r0, r0, #12
    lsr	r0, r0, #25
    cmp	r6, r0
    blt	.L_loop_2
.L_skip_96:
    mov	r5, r9
    cmp	r5, #1
    ble	.L_loop_3
    bl	F_080152B0
    .ltorg
.L_skip_31:
    movs	r0, #1
    ldr	r2, [sp, #48]
    and	r0, r2
    cmp	r0, #0
    bne	.L_skip_100
    bl	F_080152B0
.L_skip_100:
    movs	r0, #0
    movs	r1, #10
    bl	F_08010D64
    movs	r4, #200
    add	r1, r0, #0
    mul	r1, r4
    ldr	r0, [r7, #4]
    add	r0, r0, r1
    str	r0, [r7, #4]
    movs	r0, #1
    movs	r1, #10
    bl	F_08010D64
    add	r1, r0, #0
    mul	r1, r4
    bl	F_080152AA
.L_skip_53:
    movs	r0, #1
    ldr	r3, [sp, #48]
    and	r0, r3
    cmp	r0, #0
    bne	.L_skip_101
    bl	F_080152B0
.L_skip_101:
    movs	r5, #0
    ldr	r4, =0x00002B08
    mov	sl, r4
.L_loop_6:
    movs	r6, #0
    ldr	r4, =PlayerDuelData
    mov	r3, sl
    mov	r0, sl
    mul	r0, r5
    add	r0, r0, r4
    ldr	r0, [r0, #28]
    lsl	r0, r0, #12
    lsr	r0, r0, #25
    add	r1, r5, #1
    mov	r9, r1
    cmp	r6, r0
    bge	.L_skip_102
    ldr	r0, =0x00002B08
    add	r2, r5, #0
    mul	r2, r0
    mov	r8, r2
    ldr	r0, =card_stats
    mov	ip, r0
    add	r1, r4, #0
    ldr	r2, =0x00002924
    add	r0, r1, r2
    add	r8, r0
.L_loop_4:
    mov	r0, r8
    ldrb	r2, [r0, #0]
    cmp	r2, #255
    beq	.L_skip_103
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
    lsr	r0, r0, #15
    add	r0, ip
    ldr	r0, [r0, #0]
    movs	r1, #248
    lsl	r1, r1, #17
    and	r0, r1
    lsr	r0, r0, #20
    cmp	r0, #1
    bne	.L_skip_103
    ldr	r0, [r7, #4]
    movs	r1, #250
    lsl	r1, r1, #1
    add	r0, r0, r1
    str	r0, [r7, #4]
.L_skip_103:
    movs	r2, #1
    add	r8, r2
    add	r6, #1
    ldr	r4, =PlayerDuelData
    ldr	r3, =0x00002B08
    add	r0, r5, #0
    mul	r0, r3
    add	r0, r0, r4
    ldr	r0, [r0, #28]
    lsl	r0, r0, #12
    lsr	r0, r0, #25
    cmp	r6, r0
    blt	.L_loop_4
.L_skip_102:
    movs	r0, #11
    add	r1, r5, #0
    mul	r1, r0
    ldr	r3, =PlayerDuelData
    ldr	r4, =0x00005610
    add	r0, r3, r4
    add	r3, r1, r0
    movs	r6, #4
.L_loop_5:
    ldrb	r2, [r3, #0]
    cmp	r2, #255
    beq	.L_skip_104
    movs	r1, #127
    and	r1, r2
    lsl	r0, r1, #2
    add	r0, r0, r1
    lsl	r0, r0, #4
    lsr	r1, r2, #7
    mov	r5, sl
    mul	r5, r1
    add	r1, r5, #0
    add	r0, r0, r1
    ldr	r2, =PlayerDuelData
    add	r1, r0, r2
    add	r0, r1, #0
    add	r0, #48
    ldrb	r0, [r0, #0]
    lsl	r0, r0, #27
    lsr	r0, r0, #27
    cmp	r0, #1
    bne	.L_skip_104
    add	r0, r1, #0
    add	r0, #51
    ldrb	r0, [r0, #0]
    lsl	r0, r0, #27
    cmp	r0, #0
    bge	.L_skip_104
    ldr	r0, [r7, #4]
    movs	r4, #250
    lsl	r4, r4, #1
    add	r0, r0, r4
    str	r0, [r7, #4]
.L_skip_104:
    add	r3, #1
    sub	r6, #1
    cmp	r6, #0
    bge	.L_loop_5
    mov	r5, r9
    cmp	r5, #1
    ble	.L_loop_6
    bl	F_080152B0
    .ltorg
.L_skip_36:
    movs	r1, #1
    ldr	r0, [sp, #48]
    and	r0, r1
    cmp	r0, #0
    bne	.L_skip_105
    bl	F_080152B0
.L_skip_105:
    movs	r5, #0
    ldr	r6, =PlayerDuelData
    ldr	r0, [sp, #56]
    sub	r2, r1, r0
    ldr	r4, =0x00002B08
    add	r1, r2, #0
    mul	r1, r4
    add	r0, r1, r6
    ldr	r0, [r0, #28]
    lsl	r0, r0, #12
    lsr	r0, r0, #25
    cmp	r5, r0
    bge	.L_skip_106
    mov	r8, r2
    ldr	r2, =card_stats
    mov	r9, r2
    ldr	r3, =0x00002924
    add	r0, r6, r3
    add	r3, r1, r0
.L_loop_7:
    ldrb	r2, [r3, #0]
    cmp	r2, #255
    beq	.L_skip_107
    movs	r1, #127
    and	r1, r2
    lsl	r0, r1, #2
    add	r0, r0, r1
    lsl	r0, r0, #4
    lsr	r1, r2, #7
    mul	r1, r4
    add	r0, r0, r1
    add	r0, r0, r6
    ldrh	r0, [r0, #36]
    lsl	r0, r0, #17
    lsr	r0, r0, #15
    add	r0, r9
    ldr	r0, [r0, #0]
    movs	r1, #248
    lsl	r1, r1, #17
    and	r0, r1
    lsr	r0, r0, #20
    cmp	r0, #1
    bne	.L_skip_107
    ldr	r0, [r7, #4]
    movs	r4, #250
    lsl	r4, r4, #1
    add	r0, r0, r4
    str	r0, [r7, #4]
.L_skip_107:
    add	r3, #1
    add	r5, #1
    ldr	r6, =PlayerDuelData
    ldr	r4, =0x00002B08
    mov	r0, r8
    mul	r0, r4
    add	r0, r0, r6
    ldr	r0, [r0, #28]
    lsl	r0, r0, #12
    lsr	r0, r0, #25
    cmp	r5, r0
    blt	.L_loop_7
.L_skip_106:
    movs	r5, #0
    ldr	r2, =PlayerDuelData
    movs	r0, #1
    ldr	r6, [sp, #56]
    sub	r0, r0, r6
    movs	r1, #11
    mul	r0, r1
    ldr	r1, =0x00005610
    add	r2, r2, r1
    add	r3, r0, r2
.L_loop_8:
    ldrb	r2, [r3, #0]
    cmp	r2, #255
    beq	.L_skip_108
    movs	r0, #127
    and	r0, r2
    lsl	r1, r0, #2
    add	r1, r1, r0
    lsl	r1, r1, #4
    lsr	r2, r2, #7
    ldr	r0, =0x00002B08
    mul	r0, r2
    add	r1, r1, r0
    ldr	r2, =PlayerDuelData
    add	r1, r1, r2
    add	r0, r1, #0
    add	r0, #48
    ldrb	r0, [r0, #0]
    lsl	r0, r0, #27
    lsr	r0, r0, #27
    cmp	r0, #1
    bne	.L_skip_108
    add	r0, r1, #0
    add	r0, #51
    ldrb	r0, [r0, #0]
    lsl	r0, r0, #27
    cmp	r0, #0
    bge	.L_skip_108
    ldr	r0, [r7, #4]
    movs	r4, #250
    lsl	r4, r4, #1
    add	r0, r0, r4
    str	r0, [r7, #4]
.L_skip_108:
    add	r3, #1
    add	r5, #1
    cmp	r5, #4
    ble	.L_loop_8
    bl	F_080152B0
    .ltorg
