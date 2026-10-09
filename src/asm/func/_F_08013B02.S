.file "_F_08013B02.S"
.thumb
    movs	r0, #1
    ldr	r6, [sp, #48]
    and	r0, r6
    add	r5, #1
    mov	r9, r5
    ldr	r1, [sp, #52]
    add	r1, #1
    mov	r8, r1
    cmp	r0, #0
    beq	F_08013B40
    ldr	r0, [r7, #4]
    ldr	r2, =0x00000BB8
    add	r0, r0, r2
    b	F_08013B3E
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
F_08013B24:
    movs	r0, #1
    ldr	r3, [sp, #48]
    and	r0, r3
    add	r5, #1
    mov	r9, r5
    ldr	r4, [sp, #52]
    add	r4, #1
    mov	r8, r4
    cmp	r0, #0
    beq	F_08013B40
    ldr	r0, [r7, #4]
    ldr	r5, =0x000009C4
F_08013B3C:
    add	r0, r0, r5
F_08013B3E:
    str	r0, [r7, #4]
F_08013B40:
    mov	r6, r8
    str	r6, [sp, #52]
    b	F_08013FE4
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
    ldr	r1, =card_number_to_id
    lsl	r0, r4, #1
    add	r0, r0, r1
    ldrh	r1, [r0, #0]
    ldr	r0, =0x000013CB
    cmp	r1, r0
    bne	.L_skip
    b	.L_skip_2
.L_skip:
    cmp	r1, r0
    bgt	.L_skip_3
    sub	r0, #218
    cmp	r1, r0
    bne	.L_skip_4
    b	.L_skip_5
.L_skip_4:
    cmp	r1, r0
    bgt	.L_skip_6
    sub	r0, #34
    cmp	r1, r0
    bne	.L_skip_7
    b	.L_skip_8
.L_skip_7:
    cmp	r1, r0
    bgt	.L_skip_9
    ldr	r0, =0x000010AC
    cmp	r1, r0
    beq	.L_skip_10
    b	.L_skip_11
    .ltorg
.L_skip_9:
    ldr	r0, =0x000012D0
    cmp	r1, r0
    bne	.L_skip_12
    b	.L_skip_13
.L_skip_12:
    b	.L_skip_11
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_6:
    ldr	r0, =0x00001329
    cmp	r1, r0
    beq	.L_skip_14
    cmp	r1, r0
    bgt	.L_skip_15
    sub	r0, #55
    cmp	r1, r0
    beq	.L_skip_16
    b	.L_skip_11
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_15:
    ldr	r0, =0x0000132A
    cmp	r1, r0
    beq	.L_skip_17
    add	r0, #6
    cmp	r1, r0
    bne	.L_skip_18
    b	.L_skip_19
.L_skip_18:
    b	.L_skip_11
    .ltorg
.L_skip_3:
    ldr	r0, =0x000015A6
    cmp	r1, r0
    bne	.L_skip_20
    b	.L_skip_21
.L_skip_20:
    cmp	r1, r0
    bgt	.L_skip_22
    ldr	r0, =0x00001409
    cmp	r1, r0
    bne	.L_skip_23
    b	.L_skip_24
.L_skip_23:
    cmp	r1, r0
    bgt	.L_skip_25
    sub	r0, #27
    cmp	r1, r0
    bne	.L_skip_26
    b	.L_skip_27
.L_skip_26:
    b	.L_skip_11
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_25:
    ldr	r0, =0x00001492
    cmp	r1, r0
    bne	.L_skip_28
    b	.L_skip_29
.L_skip_28:
    b	.L_skip_11
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_22:
    ldr	r0, =0x000016E3
    cmp	r1, r0
    bne	.L_skip_30
    b	.L_skip_31
.L_skip_30:
    cmp	r1, r0
    bgt	.L_skip_32
    sub	r0, #21
    cmp	r1, r0
    bne	.L_skip_33
    b	.L_skip_34
.L_skip_33:
    b	.L_skip_11
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_32:
    ldr	r0, =0x00001882
    cmp	r1, r0
    bne	.L_skip_35
    b	.L_skip_36
.L_skip_35:
    add	r0, #171
    cmp	r1, r0
    bne	.L_skip_11
    b	.L_skip_37
.L_skip_11:
    add	r5, #1
    mov	r9, r5
    b	F_08013FE4
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_10:
    movs	r0, #1
    ldr	r1, [sp, #48]
    and	r0, r1
    add	r5, #1
    mov	r9, r5
    cmp	r0, #0
    bne	.L_skip_38
    b	F_08013FE4
.L_skip_38:
    ldr	r0, [r7, #4]
    movs	r2, #175
    lsl	r2, r2, #2
    b	.L_skip_39
.L_skip_5:
    movs	r0, #1
    ldr	r3, [sp, #48]
    and	r0, r3
    add	r5, #1
    mov	r9, r5
    cmp	r0, #0
    bne	.L_skip_40
    b	F_08013FE4
.L_skip_40:
    ldr	r0, [r7, #4]
    movs	r4, #250
    lsl	r4, r4, #1
    b	.L_skip_41
.L_skip_16:
    movs	r0, #2
    ldr	r6, [sp, #48]
    and	r0, r6
    add	r5, #1
    mov	r9, r5
    cmp	r0, #0
    bne	.L_skip_42
    b	F_08013FE4
.L_skip_42:
    ldr	r0, [r7, #8]
    movs	r1, #250
    lsl	r1, r1, #1
    b	.L_skip_43
.L_skip_14:
    movs	r0, #1
    ldr	r2, [sp, #48]
    and	r0, r2
    add	r5, #1
    mov	r9, r5
    cmp	r0, #0
    bne	.L_skip_44
    b	F_08013FE4
.L_skip_44:
    ldr	r0, [r7, #4]
    movs	r3, #175
    lsl	r3, r3, #2
    b	.L_skip_45
.L_skip_17:
    movs	r0, #2
    ldr	r4, [sp, #48]
    and	r0, r4
    add	r5, #1
    mov	r9, r5
    cmp	r0, #0
    bne	.L_skip_46
    b	F_08013FE4
.L_skip_46:
    ldr	r0, [r7, #8]
    movs	r5, #175
    lsl	r5, r5, #2
    add	r0, r0, r5
    str	r0, [r7, #8]
    b	F_08013FE4
.L_skip_19:
    movs	r0, #2
    ldr	r6, [sp, #48]
    and	r0, r6
    add	r5, #1
    mov	r9, r5
    cmp	r0, #0
    bne	.L_skip_47
    b	F_08013FE4
.L_skip_47:
    ldr	r0, [r7, #8]
    ldr	r1, =0xFFFFFE0C
    b	.L_skip_43
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_8:
    movs	r0, #3
    ldr	r2, [sp, #48]
    and	r0, r2
    add	r5, #1
    mov	r9, r5
    cmp	r0, #0
    bne	.L_skip_48
    b	F_08013FE4
.L_skip_48:
    movs	r0, #100
    mov	r1, ip
    mul	r1, r0
    ldr	r0, [r7, #4]
    b	.L_skip_49
.L_skip_13:
    movs	r0, #3
    ldr	r3, [sp, #48]
    and	r0, r3
    add	r5, #1
    mov	r9, r5
    cmp	r0, #0
    bne	.L_skip_50
    b	F_08013FE4
.L_skip_50:
    movs	r0, #100
    mov	r1, ip
    mul	r1, r0
    b	.L_skip_51
.L_skip_2:
    movs	r0, #1
    ldr	r4, [sp, #48]
    and	r0, r4
    add	r5, #1
    mov	r9, r5
    cmp	r0, #0
    bne	.L_skip_52
    b	F_08013FE4
.L_skip_52:
    add	r0, r6, #1
    lsl	r1, r0, #5
    sub	r1, r1, r0
    lsl	r1, r1, #2
    add	r1, r1, r0
    lsl	r1, r1, #2
    ldr	r0, [r7, #4]
    sub	r0, r0, r1
    str	r0, [r7, #4]
    b	F_08013FE4
.L_skip_24:
    movs	r0, #1
    ldr	r6, [sp, #48]
    and	r0, r6
    add	r5, #1
    mov	r9, r5
    cmp	r0, #0
    bne	.L_skip_53
    b	F_08013FE4
.L_skip_53:
    ldr	r0, [r7, #4]
    lsl	r0, r0, #1
    str	r0, [r7, #4]
    b	F_08013FE4
.L_skip_27:
    movs	r0, #1
    ldr	r1, [sp, #48]
    and	r0, r1
    add	r5, #1
    mov	r9, r5
    cmp	r0, #0
    bne	.L_skip_54
    b	F_08013FE4
.L_skip_54:
    ldr	r0, [r7, #4]
    ldr	r2, =0xFFFFFD44
.L_skip_39:
    add	r0, r0, r2
    str	r0, [r7, #4]
    b	F_08013FE4
    .ltorg
.L_skip_29:
    movs	r0, #1
    ldr	r3, [sp, #48]
    and	r0, r3
    add	r5, #1
    mov	r9, r5
    cmp	r0, #0
    bne	.L_skip_55
    b	F_08013FE4
.L_skip_55:
    movs	r6, #0
    ldr	r2, =0x00002B08
    ldr	r4, [sp, #60]
    add	r1, r4, #0
    mul	r1, r2
    ldr	r5, =PlayerDuelData
    add	r3, r1, r5
    ldr	r0, [r3, #28]
    lsl	r0, r0, #12
    lsr	r0, r0, #25
    cmp	r6, r0
    blt	.L_skip_56
    b	F_08013FE4
.L_skip_56:
    ldr	r0, =card_stats
    mov	sl, r0
    mov	r8, r2
    add	r4, r3, #0
    ldr	r2, =0x00002924
    add	r0, r5, r2
    add	r3, r1, r0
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
    add	r1, r1, r5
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
    bhi	.L_skip_57
    ldr	r0, [r7, #4]
    add	r0, #100
    str	r0, [r7, #4]
.L_skip_57:
    add	r3, #1
    add	r6, #1
    ldr	r0, [r4, #28]
    lsl	r0, r0, #12
    lsr	r0, r0, #25
    cmp	r6, r0
    blt	.L_loop
    b	F_08013FE4
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_21:
    movs	r0, #3
    ldr	r3, [sp, #48]
    and	r0, r3
    add	r5, #1
    mov	r9, r5
    cmp	r0, #0
    bne	.L_skip_58
    b	F_08013FE4
.L_skip_58:
    ldr	r0, [r7, #4]
    ldr	r1, =0xFFFFFE0C
    b	.L_skip_49
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_34:
    movs	r0, #1
    ldr	r4, [sp, #48]
    and	r0, r4
    add	r5, #1
    mov	r9, r5
    cmp	r0, #0
    bne	.L_skip_59
    b	F_08013FE4
.L_skip_59:
    ldr	r1, =card_stats
    ldrh	r5, [r7, #0]
    lsl	r0, r5, #2
    add	r0, r0, r1
    ldr	r2, [r0, #0]
    ldr	r0, =0x000001FF
    and	r2, r0
    lsl	r1, r2, #2
    add	r1, r1, r2
    lsl	r1, r1, #1
    ldr	r0, [r7, #4]
    b	.L_skip_60
    .ltorg
.L_skip_31:
    movs	r0, #2
    ldr	r6, [sp, #48]
    and	r0, r6
    add	r5, #1
    mov	r9, r5
    cmp	r0, #0
    bne	.L_skip_61
    b	F_08013FE4
.L_skip_61:
    ldr	r2, =PlayerDuelData
    movs	r0, #1
    ldr	r1, [sp, #60]
    sub	r0, r0, r1
    ldr	r1, =0x00002B08
    mul	r1, r0
    add	r1, r1, r2
    ldrb	r3, [r1, #27]
    lsr	r2, r3, #7
    movs	r0, #63
    ldrb	r1, [r1, #28]
    and	r0, r1
    lsl	r0, r0, #1
    orr	r0, r2
    movs	r1, #200
    mul	r1, r0
    ldr	r0, [r7, #4]
    b	.L_skip_49
    .ltorg
.L_skip_36:
    movs	r0, #1
    ldr	r4, [sp, #48]
    and	r0, r4
    add	r5, #1
    mov	r9, r5
    cmp	r0, #0
    bne	.L_skip_62
    b	F_08013FE4
.L_skip_62:
    ldr	r0, [sp, #56]
    movs	r1, #11
    movs	r2, #255
    bl	F_08010CDC
    movs	r1, #200
    mul	r1, r0
    ldr	r0, [r7, #4]
    b	.L_skip_60
.L_skip_37:
    movs	r0, #1
    ldr	r6, [sp, #48]
    and	r0, r6
    add	r5, #1
    mov	r9, r5
    cmp	r0, #0
    bne	.L_skip_63
    b	F_08013FE4
.L_skip_63:
    ldr	r0, [r7, #4]
    ldr	r1, =0x000005DC
    b	.L_skip_60
    .ltorg
    add	r5, #1
    mov	r9, r5
    cmp	r4, #0
    bne	.L_skip_64
    b	F_08013FE4
.L_skip_64:
    ldr	r0, =card_number_to_id
    lsl	r1, r4, #1
    add	r1, r1, r0
    ldrh	r1, [r1, #0]
    ldr	r0, =0x00000FF9
    cmp	r1, r0
    beq	.L_skip_65
    ldr	r0, =0x00001243
    cmp	r1, r0
    beq	.L_skip_66
    b	F_08013FE4
    .ltorg
.L_skip_65:
    movs	r0, #3
    ldr	r2, [sp, #48]
    and	r0, r2
    cmp	r0, #0
    beq	F_08013FE4
    add	r1, r6, #1
    movs	r0, #200
    mul	r1, r0
    ldr	r0, [r7, #4]
    b	.L_skip_49
.L_skip_66:
    movs	r0, #1
    ldr	r3, [sp, #48]
    and	r0, r3
    cmp	r0, #0
    beq	F_08013FE4
    ldr	r0, [r7, #4]
    ldr	r4, =0xFFFFFD44
    b	.L_skip_41
    .ltorg
    movs	r0, #1
    ldr	r6, [sp, #48]
    and	r0, r6
    add	r5, #1
    mov	r9, r5
    cmp	r0, #0
    beq	F_08013FE4
    ldr	r0, [r7, #4]
    add	r0, #200
    str	r0, [r7, #4]
    b	F_08013FE4
    movs	r0, #1
    ldr	r1, [sp, #48]
    and	r0, r1
    add	r5, #1
    mov	r9, r5
    cmp	r0, #0
    beq	F_08013FE4
    ldr	r0, [r7, #4]
.L_skip_45:
    add	r0, r0, r3
    str	r0, [r7, #4]
    b	F_08013FE4
    movs	r0, #3
    ldr	r2, [sp, #48]
    and	r0, r2
    add	r5, #1
    mov	r9, r5
    cmp	r0, #0
    beq	F_08013FE4
    add	r0, r6, #1
    lsl	r1, r0, #5
    sub	r1, r1, r0
    lsl	r1, r1, #2
    add	r1, r1, r0
    lsl	r1, r1, #2
.L_skip_51:
    ldr	r0, [r7, #4]
    sub	r0, r0, r1
    str	r0, [r7, #4]
    ldr	r0, [r7, #8]
    sub	r0, r0, r1
    str	r0, [r7, #8]
    b	F_08013FE4
    movs	r0, #1
    ldr	r3, [sp, #48]
    and	r0, r3
    add	r5, #1
    mov	r9, r5
    cmp	r0, #0
    beq	F_08013FE4
    ldr	r0, [r7, #4]
    movs	r4, #150
    lsl	r4, r4, #1
.L_skip_41:
    add	r0, r0, r4
    str	r0, [r7, #4]
    b	F_08013FE4
    movs	r0, #1
    ldr	r6, [sp, #48]
    and	r0, r6
    add	r5, #1
    mov	r9, r5
    cmp	r0, #0
    beq	F_08013FE4
    ldr	r0, [r7, #4]
    movs	r1, #250
    lsl	r1, r1, #1
.L_skip_60:
    add	r0, r0, r1
    str	r0, [r7, #4]
    b	F_08013FE4
    movs	r0, #1
    ldr	r2, [sp, #48]
    and	r0, r2
    add	r5, #1
    mov	r9, r5
    cmp	r0, #0
    beq	F_08013FE4
    ldr	r0, [r7, #4]
    sub	r0, #200
    str	r0, [r7, #4]
    b	F_08013FE4
    movs	r0, #3
    ldr	r3, [sp, #48]
    and	r0, r3
    add	r5, #1
    mov	r9, r5
    cmp	r0, #0
    beq	F_08013FE4
    ldr	r0, [r7, #4]
    movs	r1, #150
    lsl	r1, r1, #1
.L_skip_49:
    add	r0, r0, r1
    str	r0, [r7, #4]
    ldr	r0, [r7, #8]
.L_skip_43:
    add	r0, r0, r1
    str	r0, [r7, #8]
    b	F_08013FE4
    movs	r0, #1
    ldr	r4, [sp, #48]
    and	r0, r4
    add	r5, #1
    mov	r9, r5
    cmp	r0, #0
    beq	F_08013FE4
    ldr	r0, [sp, #44]
    bl	F_080122EC
    ldr	r1, [r7, #4]
    add	r1, r1, r0
    str	r1, [r7, #4]
F_08013FE4:
    mov	r5, r9
    ldr	r4, =PlayerDuelData
    movs	r6, #127
    mov	r9, r6
    ldr	r1, [sp, #44]
    and	r1, r6
    lsl	r0, r1, #2
    add	r0, r0, r1
    lsl	r2, r0, #4
    movs	r0, #128
    mov	r8, r0
    ldr	r0, [sp, #44]
    mov	r1, r8
    and	r0, r1
    lsl	r0, r0, #24
    lsr	r0, r0, #31
    ldr	r6, =0x00002B08
    add	r1, r0, #0
    mul	r1, r6
    add	r0, r2, r1
    add	r0, r0, r4
    add	r0, #62
    ldrb	r0, [r0, #0]
    lsl	r0, r0, #28
    lsr	r0, r0, #28
    cmp	r5, r0
    bge	F_0801401E
    bl	F_08012BD8
F_0801401E:
    movs	r6, #127
    ldr	r4, [sp, #44]
    and	r4, r6
    add	r0, r4, #0
    sub	r0, #100
    lsl	r0, r0, #24
    lsr	r0, r0, #24
    cmp	r0, #26
    bhi	.L_skip_67
    bl	F_080152B0
.L_skip_67:
    ldr	r1, =card_number_to_id
    ldrh	r2, [r7, #0]
    lsl	r0, r2, #1
    add	r0, r0, r1
    ldrh	r2, [r0, #0]
    ldr	r0, =0x0000154A
    cmp	r2, r0
    bne	.L_skip_68
    b	.L_skip_69
.L_skip_68:
    cmp	r2, r0
    ble	.L_skip_70
    b	.L_skip_71
.L_skip_70:
    ldr	r0, =0x000012AC
    cmp	r2, r0
    bne	.L_skip_72
    b	.L_skip_73
.L_skip_72:
    cmp	r2, r0
    bgt	.L_skip_74
    ldr	r0, =0x00001184
    cmp	r2, r0
    bne	.L_skip_75
    bl	F_080149A4
.L_skip_75:
    cmp	r2, r0
    bgt	.L_skip_76
    sub	r0, #110
    cmp	r2, r0
    bne	.L_skip_77
    b	.L_skip_78
.L_skip_77:
    cmp	r2, r0
    bgt	.L_skip_79
    ldr	r0, =0x00000FB2
    cmp	r2, r0
    bne	.L_skip_80
    b	.L_skip_81
.L_skip_80:
    add	r0, #223
    cmp	r2, r0
    bne	.L_skip_82
    b	.L_skip_83
.L_skip_82:
    bl	F_080152B0
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_79:
    ldr	r0, =0x00001128
    cmp	r2, r0
    bne	.L_skip_84
    b	.L_skip_85
.L_skip_84:
    add	r0, #21
    cmp	r2, r0
    bne	.L_skip_86
    b	.L_skip_87
.L_skip_86:
    bl	F_080152B0
    .ltorg
.L_skip_76:
    ldr	r0, =0x000011D0
    cmp	r2, r0
    bne	.L_skip_88
    b	.L_skip_89
.L_skip_88:
    cmp	r2, r0
    bgt	.L_skip_90
    sub	r0, #61
    cmp	r2, r0
    bne	.L_skip_91
    b	.L_skip_92
.L_skip_91:
    add	r0, #23
    cmp	r2, r0
    bne	.L_skip_93
    b	.L_skip_94
.L_skip_93:
    bl	F_080152B0
    .ltorg
.L_skip_90:
    ldr	r0, =0x0000129E
    cmp	r2, r0
    bne	.L_skip_95
    b	.L_skip_69
.L_skip_95:
    add	r0, #2
    cmp	r2, r0
    bne	.L_skip_96
    b	.L_skip_97
.L_skip_96:
    bl	F_080152B0
    .ltorg
.L_skip_74:
    ldr	r0, =0x000013AD
    cmp	r2, r0
    bne	.L_skip_98
    b	.L_skip_99
.L_skip_98:
    cmp	r2, r0
    bgt	.L_skip_100
    sub	r0, #54
    cmp	r2, r0
    bne	.L_skip_101
    b	.L_skip_102
.L_skip_101:
    cmp	r2, r0
    bgt	.L_skip_103
    sub	r0, #65
    cmp	r2, r0
    bne	.L_skip_104
    bl	F_080148EC
.L_skip_104:
    add	r0, #7
    cmp	r2, r0
    bne	.L_skip_105
    bl	F_08014950
.L_skip_105:
    bl	F_080152B0
    .ltorg
.L_skip_103:
    ldr	r0, =0x00001397
    cmp	r2, r0
    bne	.L_skip_106
    bl	F_080149D0
.L_skip_106:
    add	r0, #16
    cmp	r2, r0
    bne	.L_skip_107
    bl	F_080149FA
.L_skip_107:
    bl	F_080152B0
    .ltorg
.L_skip_100:
    ldr	r0, =0x00001486
    cmp	r2, r0
    bne	.L_skip_108
    bl	F_08014A90
.L_skip_108:
    cmp	r2, r0
    bgt	.L_skip_109
    sub	r0, #158
    cmp	r2, r0
    bne	.L_skip_110
    bl	F_08014A28
.L_skip_110:
    add	r0, #156
    cmp	r2, r0
    bne	.L_skip_111
    bl	F_08014A4A
.L_skip_111:
    bl	F_080152B0
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_109:
    ldr	r0, =0x000014EC
    cmp	r2, r0
    bne	.L_skip_112
    bl	F_08014AD4
.L_skip_112:
    add	r0, #16
    cmp	r2, r0
    bne	.L_skip_113
    bl	F_08014B68
.L_skip_113:
    bl	F_080152B0
    .ltorg
.L_skip_71:
    ldr	r0, =0x000017E1
    cmp	r2, r0
    bne	.L_skip_114
    bl	F_08014E94
.L_skip_114:
    cmp	r2, r0
    bgt	.L_skip_115
    ldr	r0, =0x00001617
    cmp	r2, r0
    bne	.L_skip_116
    bl	F_08014D2C
.L_skip_116:
    cmp	r2, r0
    bgt	.L_skip_117
    sub	r0, #27
    cmp	r2, r0
    bne	.L_skip_118
    b	.L_skip_119
.L_skip_118:
    cmp	r2, r0
    bgt	.L_skip_120
    sub	r0, #175
    cmp	r2, r0
    bne	.L_skip_121
    bl	F_08014C10
.L_skip_121:
    add	r0, #48
    cmp	r2, r0
    bne	.L_skip_122
    b	.L_skip_123
.L_skip_122:
    bl	F_080152B0
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_120:
    ldr	r0, =0x0000160D
    cmp	r2, r0
    bne	.L_skip_124
    bl	F_08014C4C
.L_skip_124:
    add	r0, #8
    cmp	r2, r0
    bne	.L_skip_125
    bl	F_08014CF4
.L_skip_125:
    bl	F_080152B0
    .ltorg
.L_skip_117:
    ldr	r0, =0x0000172B
    cmp	r2, r0
    bne	.L_skip_126
    bl	F_08014DC2
.L_skip_126:
    cmp	r2, r0
    bgt	.L_skip_127
    sub	r0, #230
    cmp	r2, r0
    bne	.L_skip_128
    bl	F_08014D64
.L_skip_128:
    add	r0, #12
    cmp	r2, r0
    bne	.L_skip_129
    bl	F_08014DA4
.L_skip_129:
    bl	F_080152B0
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_127:
    ldr	r0, =0x00001789
    cmp	r2, r0
    bne	.L_skip_130
    bl	F_08014DFC
.L_skip_130:
    add	r0, #64
    cmp	r2, r0
    bne	.L_skip_131
    bl	F_08014E6C
.L_skip_131:
    bl	F_080152B0
    .ltorg
.L_skip_115:
    ldr	r0, =0x00001894
    cmp	r2, r0
    bne	.L_skip_132
    bl	F_080150BC
.L_skip_132:
    cmp	r2, r0
    bgt	.L_skip_133
    sub	r0, #167
    cmp	r2, r0
    bne	.L_skip_134
    bl	F_08015018
.L_skip_134:
    cmp	r2, r0
    bgt	.L_skip_135
    sub	r0, #10
    cmp	r2, r0
    bne	.L_skip_136
    bl	F_08014F18
.L_skip_136:
    add	r0, #8
    cmp	r2, r0
    bne	.L_skip_137
    bl	F_08014FB8
.L_skip_137:
    bl	F_080152B0
    .ltorg
.L_skip_135:
    ldr	r0, =0x0000182D
    cmp	r2, r0
    bne	.L_skip_138
    bl	F_0801503C
.L_skip_138:
    add	r0, #53
    cmp	r2, r0
    bne	.L_skip_139
    bl	F_08015078
.L_skip_139:
    bl	F_080152B0
    .ltorg
.L_skip_133:
    ldr	r0, =0x000018F2
    cmp	r2, r0
    bne	.L_skip_140
    bl	F_08015182
.L_skip_140:
    cmp	r2, r0
    bgt	.L_skip_141
    sub	r0, #68
    cmp	r2, r0
    bne	.L_skip_142
    bl	F_08015078
.L_skip_142:
    add	r0, #21
    cmp	r2, r0
    bne	.L_skip_143
    bl	F_08015140
.L_skip_143:
    bl	F_080152B0
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_141:
    ldr	r0, =0x0000190F
    cmp	r2, r0
    bne	.L_skip_144
    bl	F_080151C4
.L_skip_144:
    add	r0, #52
    cmp	r2, r0
    bne	.L_skip_145
    bl	F_08015200
.L_skip_145:
    bl	F_080152B0
    .ltorg
.L_skip_81:
    movs	r2, #1
    ldr	r0, [sp, #48]
    and	r0, r2
    cmp	r0, #0
    bne	.L_skip_146
    bl	F_080152B0
.L_skip_146:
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
.L_skip_89:
    movs	r2, #1
    ldr	r0, [sp, #48]
    and	r0, r2
    cmp	r0, #0
    bne	.L_skip_147
    bl	F_080152B0
.L_skip_147:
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
.L_skip_78:
    movs	r0, #1
    ldr	r5, [sp, #48]
    and	r0, r5
    cmp	r0, #0
    bne	.L_skip_148
    bl	F_080152B0
.L_skip_148:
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
    blt	.L_skip_149
    bl	F_080152B0
.L_skip_149:
    ldr	r5, =card_stats
    mov	r9, r5
    mov	r8, r3
    add	r5, r1, #0
    ldr	r1, =0x00002924
    add	r0, r4, r1
    add	r3, r2, r0
.L_loop_2:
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
    bhi	.L_skip_150
    ldr	r0, [r7, #4]
    add	r0, #100
    str	r0, [r7, #4]
.L_skip_150:
    add	r3, #1
    add	r6, #1
    ldr	r0, [r5, #28]
    lsl	r0, r0, #12
    lsr	r0, r0, #25
    cmp	r6, r0
    blt	.L_loop_2
    bl	F_080152B0
    .ltorg
.L_skip_83:
    movs	r0, #1
    ldr	r3, [sp, #48]
    and	r0, r3
    cmp	r0, #0
    bne	.L_skip_151
    bl	F_080152B0
.L_skip_151:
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
.L_skip_85:
    movs	r0, #3
    ldr	r4, [sp, #48]
    and	r0, r4
    cmp	r0, #0
    bne	.L_skip_152
    bl	F_080152B0
.L_skip_152:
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
    b	.L_skip_153
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_123:
    movs	r0, #1
    ldr	r5, [sp, #48]
    and	r0, r5
    cmp	r0, #0
    bne	.L_skip_154
    bl	F_080152B0
.L_skip_154:
    ldr	r0, [sp, #56]
    movs	r1, #1
    ldr	r2, [sp, #44]
    bl	F_08010CDC
    lsl	r1, r0, #5
    sub	r1, r1, r0
    lsl	r1, r1, #2
    add	r1, r1, r0
    bl	F_080152A8
.L_skip_99:
    movs	r0, #3
    ldr	r6, [sp, #48]
    and	r0, r6
    cmp	r0, #0
    bne	.L_skip_155
    bl	F_080152B0
.L_skip_155:
    ldr	r0, [sp, #44]
    movs	r1, #14
    bl	F_0800E158
    lsl	r0, r0, #16
    cmp	r0, #0
    bne	.L_skip_156
    bl	F_080152B0
.L_skip_156:
    ldr	r0, [r7, #4]
    movs	r1, #250
    lsl	r1, r1, #1
    add	r0, r0, r1
    str	r0, [r7, #4]
    b	.L_skip_153
.L_skip_73:
    movs	r0, #3
    ldr	r1, [sp, #48]
    and	r0, r1
    cmp	r0, #0
    bne	.L_skip_157
    bl	F_080152B0
.L_skip_157:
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
.L_skip_87:
    movs	r0, #1
    ldr	r3, [sp, #48]
    and	r0, r3
    cmp	r0, #0
    bne	.L_skip_158
    bl	F_080152B0
.L_skip_158:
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
.L_skip_92:
    movs	r0, #1
    ldr	r4, [sp, #48]
    and	r0, r4
    cmp	r0, #0
    bne	.L_skip_159
    bl	F_080152B0
.L_skip_159:
    ldr	r5, [sp, #52]
    lsl	r0, r5, #5
    sub	r0, r0, r5
    lsl	r0, r0, #2
    add	r0, r0, r5
    lsl	r0, r0, #2
    bl	F_0801517A
.L_skip_94:
    movs	r0, #3
    ldr	r6, [sp, #48]
    and	r0, r6
    cmp	r0, #0
    bne	.L_skip_160
    bl	F_080152B0
.L_skip_160:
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
.L_skip_153:
    ldr	r0, [r7, #8]
    add	r0, r0, r1
    str	r0, [r7, #8]
    bl	F_080152B0
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_69:
    movs	r0, #1
    ldr	r1, [sp, #48]
    and	r0, r1
    cmp	r0, #0
    bne	.L_skip_161
    bl	F_080152B0
.L_skip_161:
    movs	r5, #0
.L_loop_4:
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
    bge	.L_skip_162
    mov	r8, r2
    ldr	r0, =0x00002924
    add	r0, r0, r3
    mov	ip, r0
    ldr	r4, =0x00001278
    add	r1, r1, r3
    mov	sl, r1
.L_loop_3:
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
    beq	.L_skip_163
    cmp	r1, r4
    bgt	.L_skip_164
    ldr	r0, =0x00000FC9
    cmp	r1, r0
    beq	.L_skip_163
    b	.L_skip_165
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_164:
    ldr	r0, =0x0000142D
    cmp	r1, r0
    bne	.L_skip_165
.L_skip_163:
    ldr	r0, [r7, #4]
    movs	r2, #150
    lsl	r2, r2, #1
    add	r0, r0, r2
    str	r0, [r7, #4]
.L_skip_165:
    add	r6, #1
    mov	r1, sl
    ldr	r0, [r1, #28]
    lsl	r0, r0, #12
    lsr	r0, r0, #25
    cmp	r6, r0
    blt	.L_loop_3
.L_skip_162:
    mov	r5, r9
    cmp	r5, #1
    ble	.L_loop_4
    bl	F_080152B0
    .ltorg
.L_skip_97:
    movs	r0, #1
    ldr	r2, [sp, #48]
    and	r0, r2
    cmp	r0, #0
    bne	.L_skip_166
    bl	F_080152B0
.L_skip_166:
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
.L_skip_119:
    movs	r0, #1
    ldr	r3, [sp, #48]
    and	r0, r3
    cmp	r0, #0
    bne	.L_skip_167
    bl	F_080152B0
.L_skip_167:
    movs	r5, #0
    ldr	r4, =0x00002B08
    mov	sl, r4
.L_loop_7:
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
    bge	.L_skip_168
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
.L_loop_5:
    mov	r0, r8
    ldrb	r2, [r0, #0]
    cmp	r2, #255
    beq	.L_skip_169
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
    bne	.L_skip_169
    ldr	r0, [r7, #4]
    movs	r1, #250
    lsl	r1, r1, #1
    add	r0, r0, r1
    str	r0, [r7, #4]
.L_skip_169:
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
    blt	.L_loop_5
.L_skip_168:
    movs	r0, #11
    add	r1, r5, #0
    mul	r1, r0
    ldr	r3, =PlayerDuelData
    ldr	r4, =0x00005610
    add	r0, r3, r4
    add	r3, r1, r0
    movs	r6, #4
.L_loop_6:
    ldrb	r2, [r3, #0]
    cmp	r2, #255
    beq	.L_skip_170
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
    bne	.L_skip_170
    add	r0, r1, #0
    add	r0, #51
    ldrb	r0, [r0, #0]
    lsl	r0, r0, #27
    cmp	r0, #0
    bge	.L_skip_170
    ldr	r0, [r7, #4]
    movs	r4, #250
    lsl	r4, r4, #1
    add	r0, r0, r4
    str	r0, [r7, #4]
.L_skip_170:
    add	r3, #1
    sub	r6, #1
    cmp	r6, #0
    bge	.L_loop_6
    mov	r5, r9
    cmp	r5, #1
    ble	.L_loop_7
    bl	F_080152B0
    .ltorg
.L_skip_102:
    movs	r1, #1
    ldr	r0, [sp, #48]
    and	r0, r1
    cmp	r0, #0
    bne	.L_skip_171
    bl	F_080152B0
.L_skip_171:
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
    bge	.L_skip_172
    mov	r8, r2
    ldr	r2, =card_stats
    mov	r9, r2
    ldr	r3, =0x00002924
    add	r0, r6, r3
    add	r3, r1, r0
.L_loop_8:
    ldrb	r2, [r3, #0]
    cmp	r2, #255
    beq	.L_skip_173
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
    bne	.L_skip_173
    ldr	r0, [r7, #4]
    movs	r4, #250
    lsl	r4, r4, #1
    add	r0, r0, r4
    str	r0, [r7, #4]
.L_skip_173:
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
    blt	.L_loop_8
.L_skip_172:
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
.L_loop_9:
    ldrb	r2, [r3, #0]
    cmp	r2, #255
    beq	.L_skip_174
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
    bne	.L_skip_174
    add	r0, r1, #0
    add	r0, #51
    ldrb	r0, [r0, #0]
    lsl	r0, r0, #27
    cmp	r0, #0
    bge	.L_skip_174
    ldr	r0, [r7, #4]
    movs	r4, #250
    lsl	r4, r4, #1
    add	r0, r0, r4
    str	r0, [r7, #4]
.L_skip_174:
    add	r3, #1
    add	r5, #1
    cmp	r5, #4
    ble	.L_loop_9
    bl	F_080152B0
    .ltorg
