.file "_F_08013B40.S"
.thumb
    mov	r6, r8
    str	r6, [sp, #52]
    b	F_08013FE4
    .hword 0x0000
    lsr	r4, r0, #7
    .hword 0x0000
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
    .hword 0xD07A   @ beq.n	0x8013fe4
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
    .hword 0xD070   @ beq.n	0x8013fe4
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
    .hword 0xD064   @ beq.n	0x8013fe4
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
    .hword 0xD059   @ beq.n	0x8013fe4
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
    .hword 0xD04E   @ beq.n	0x8013fe4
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
    .hword 0xD03A   @ beq.n	0x8013fe4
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
    .hword 0xD02D   @ beq.n	0x8013fe4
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
    .hword 0xD020   @ beq.n	0x8013fe4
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
    .hword 0xD015   @ beq.n	0x8013fe4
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
    .hword 0xD005   @ beq.n	0x8013fe4
    ldr	r0, [sp, #44]
    bl	F_080122EC
    ldr	r1, [r7, #4]
    add	r1, r1, r0
    str	r1, [r7, #4]
