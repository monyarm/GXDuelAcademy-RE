.file "stateMachineDuelPhases.S"
.thumb
.balign 4
StateMachineDuelPhases:
    push	{r4, r5, r6, r7, lr}
    mov	r7, r8
    push	{r7}
    sub	sp, #280
    mov	r8, r0
    ldr	r0, .L_data_1
    ldr	r2, .L_data_2
    add	r1, r0, r2
    ldrh	r1, [r1, #0]
    lsl	r1, r1, #17
    lsr	r1, r1, #24
    add	r5, r0, #0
    cmp	r1, #30
    bls	.L_loc_2
    b	.L_loc_42
.L_loc_2:
    lsl	r0, r1, #2
    ldr	r1, .L_data_3
    add	r0, r0, r1
    ldr	r0, [r0, #0]
    mov	pc, r0
.L_data_1:
    .word Duelist
.L_data_2:
    .word 0x00005632
.L_data_3:
    .word .L_data_4
.L_data_4:
    .word .L_loc_3
    .word .L_loc_5
    .word .L_loc_42
    .word .L_loc_42
    .word .L_loc_42
    .word .L_loc_42
    .word .L_loc_42
    .word .L_loc_42
    .word .L_loc_42
    .word .L_loc_42
    .word .L_loc_15
    .word .L_loc_42
    .word .L_loc_42
    .word .L_loc_42
    .word .L_loc_42
    .word .L_loc_42
    .word .L_loc_42
    .word .L_loc_42
    .word .L_loc_42
    .word .L_loc_42
    .word .L_loc_23
    .word .L_loc_31
    .word .L_loc_42
    .word .L_loc_42
    .word .L_loc_42
    .word .L_loc_42
    .word .L_loc_42
    .word .L_loc_42
    .word .L_loc_42
    .word .L_loc_42
    .word .L_loc_33
.L_loc_3:
    ldr	r2, .L_data_5
    movs	r0, #5
    neg	r0, r0
    ldrb	r3, [r2, #0]
    and	r0, r3
    movs	r1, #2
    neg	r1, r1
    and	r0, r1
    sub	r1, #7
    and	r0, r1
    strb	r0, [r2, #0]
    ldrb	r4, [r2, #1]
    and	r1, r4
    strb	r1, [r2, #1]
    ldr	r0, .L_data_6
    add	r3, r5, r0
    ldrh	r2, [r3, #0]
    lsl	r1, r2, #17
    lsr	r1, r1, #24
    add	r1, #1
    movs	r0, #255
    and	r1, r0
    lsl	r1, r1, #7
    ldr	r0, .L_data_7
    and	r0, r2
    orr	r0, r1
    strh	r0, [r3, #0]
.L_loc_4:
    movs	r0, #0
    b	.L_loc_44
    .hword 0x0000
.L_data_5:
    .word UnkRam_02020C20
.L_data_6:
    .word 0x00005632
.L_data_7:
    .word 0xFFFF807F
.L_loc_5:
    mov	r1, r8
    cmp	r1, #0
    beq	.L_loc_6
    b	.L_loc_12
.L_loc_6:
    ldr	r2, .L_data_8
    add	r4, r5, r2
    movs	r0, #1
    ldrb	r3, [r4, #0]
    and	r0, r3
    cmp	r0, #0
    beq	.L_loc_7
    bl	F_08078688
    b	.L_loc_4
.L_data_8:
    .word 0x00005669
.L_loc_7:
    movs	r0, #3
    movs	r1, #0
    bl	F_0800912C
    lsl	r0, r0, #16
    lsr	r0, r0, #16
    cmp	r0, #1
    beq	.L_loc_8
    cmp	r0, #2
    bne	.L_loc_4
    movs	r0, #1
    ldrb	r1, [r4, #0]
    orr	r0, r1
    strb	r0, [r4, #0]
    ldr	r3, .L_data_9
    add	r2, r5, r3
    ldr	r0, [r2, #0]
    ldr	r1, .L_data_10
    and	r0, r1
    str	r0, [r2, #0]
    ldr	r4, .L_data_11
    add	r1, r5, r4
    movs	r0, #31
    neg	r0, r0
    ldrb	r2, [r1, #0]
    and	r0, r2
    strb	r0, [r1, #0]
    ldr	r0, .L_data_12
    ldrh	r3, [r1, #0]
    and	r0, r3
    b	.L_loc_41
    .hword 0x0000
.L_data_9:
    .word 0x00005668
.L_data_10:
    .word 0xFFFE01FF
.L_data_11:
    .word 0x0000566A
.L_data_12:
    .word 0xFFFFFE1F
.L_loc_8:
    ldr	r1, .L_data_13
    ldrb	r1, [r1, #0]
    and	r0, r1
    cmp	r0, #0
    bne	.L_loc_4
    ldr	r2, .L_data_14
    ldr	r1, .L_data_15
    movs	r4, #130
    lsl	r4, r4, #2
    add	r1, r1, r4
    movs	r0, #7
    ldrb	r1, [r1, #0]
    and	r0, r1
    cmp	r0, #3
    bne	.L_loc_9
    add	r2, #24
.L_loc_9:
    ldr	r1, .L_data_16
    add	r0, r5, r1
    ldrb	r0, [r0, #0]
    lsl	r0, r0, #26
    cmp	r0, #0
    bge	.L_loc_10
    ldr	r0, .L_data_17
    ldr	r3, .L_data_18
    add	r1, r0, r3
    ldr	r4, .L_data_19
    add	r3, r0, r4
    bl	AskMultiple
    b	.L_loc_11
.L_data_13:
    .word UnkRam_02019EE0
.L_data_14:
    .word str_end_turn
.L_data_15:
    .word SysState
.L_data_16:
    .word Duelist_unk_2AA5_0
.L_data_17:
    .word str_will_you_end_the_battle_phase
.L_data_18:
    .word 0x00000F1A
.L_data_19:
    .word 0x00000F38
.L_loc_10:
    ldr	r0, .L_data_20
    ldr	r3, .L_data_21
    add	r1, r0, r3
    ldr	r4, .L_data_22
    add	r3, r0, r4
    bl	AskMultiple
.L_loc_11:
    ldr	r0, .L_data_23
    ldr	r1, .L_data_24
    add	r0, r0, r1
    ldr	r1, .L_data_25
    ldrh	r2, [r0, #0]
    and	r1, r2
    movs	r3, #160
    lsl	r3, r3, #3
    add	r2, r3, #0
    b	.L_loc_22
    .hword 0x0000
.L_data_20:
    .word str_will_you_end_the_battle_phase
.L_data_21:
    .word 0x00000F68
.L_data_22:
    .word 0x00000F38
.L_data_23:
    .word Duelist
.L_data_24:
    .word 0x00005632
.L_data_25:
    .word 0xFFFF807F
.L_loc_12:
    bl	F_08071AF8
    add	r0, sp, #8
    bl	F_08071A68
    lsl	r0, r0, #16
    lsr	r4, r0, #16
    bl	F_08071B84
    ldr	r0, .L_data_26
    ldr	r0, [r0, #0]
    movs	r1, #255
    lsl	r1, r1, #13
    and	r0, r1
    cmp	r0, r1
    beq	.L_loc_13
    ldr	r0, .L_data_27
    movs	r1, #135
    lsl	r1, r1, #1
    str	r1, [sp, #0]
    movs	r1, #1
    str	r1, [sp, #4]
    movs	r1, #255
    movs	r2, #3
    movs	r3, #32
    bl	CountCardInZones
    cmp	r0, #0
    beq	.L_loc_13
    movs	r4, #0
.L_loc_13:
    cmp	r4, #0
    beq	.L_loc_14
    ldr	r2, .L_data_26
    add	r0, sp, #8
    ldrb	r0, [r0, #0]
    lsl	r3, r0, #13
    ldr	r0, [r2, #0]
    ldr	r1, .L_data_28
    and	r0, r1
    orr	r0, r3
    str	r0, [r2, #0]
    add	r0, sp, #8
    ldrb	r1, [r0, #1]
    movs	r4, #255
    lsl	r1, r1, #5
    ldr	r0, .L_data_29
    ldrh	r3, [r2, #2]
    and	r0, r3
    orr	r0, r1
    strh	r0, [r2, #2]
    add	r0, sp, #8
    ldrb	r1, [r0, #2]
    lsl	r1, r1, #31
    lsr	r1, r1, #31
    movs	r0, #2
    neg	r0, r0
    ldrb	r3, [r2, #0]
    and	r0, r3
    orr	r0, r1
    strb	r0, [r2, #0]
    ldr	r2, .L_data_30
    ldr	r0, .L_data_31
    add	r2, r2, r0
    ldrh	r3, [r2, #0]
    lsl	r0, r3, #17
    lsr	r0, r0, #24
    add	r0, #1
    and	r0, r4
    lsl	r0, r0, #7
    ldr	r1, .L_data_32
    and	r1, r3
    orr	r1, r0
    strh	r1, [r2, #0]
    b	.L_loc_4
.L_data_26:
    .word UnkRam_02020C20
.L_data_27:
    .word CARD_THE_DARK_DOOR
.L_data_28:
    .word 0xFFE01FFF
.L_data_29:
    .word 0xFFFFE01F
.L_data_30:
    .word Duelist
.L_data_31:
    .word 0x00005632
.L_data_32:
    .word 0xFFFF807F
.L_loc_14:
    ldr	r2, .L_data_33
    ldr	r1, .L_data_34
    add	r3, r2, r1
    ldr	r0, [r3, #0]
    ldr	r1, .L_data_35
    and	r0, r1
    movs	r1, #224
    lsl	r1, r1, #10
    orr	r0, r1
    str	r0, [r3, #0]
    ldr	r3, .L_data_36
    add	r2, r2, r3
    ldr	r0, .L_data_37
    ldrh	r4, [r2, #0]
    and	r0, r4
    b	.L_loc_30
.L_data_33:
    .word Duelist
.L_data_34:
    .word 0x00005630
.L_data_35:
    .word 0xFF807FFF
.L_data_36:
    .word 0x00005632
.L_data_37:
    .word 0xFFFF807F
.L_loc_15:
    ldr	r0, .L_data_38
    ldr	r1, .L_data_39
    add	r0, r0, r1
    ldrh	r0, [r0, #0]
    cmp	r0, #1
    beq	.L_loc_18
    cmp	r0, #1
    bgt	.L_loc_16
    cmp	r0, #0
    beq	.L_loc_17
    b	.L_loc_4
    .hword 0x0000
.L_data_38:
    .word PromptState
.L_data_39:
    .word PromptState_answer
.L_loc_16:
    cmp	r0, #2
    beq	.L_loc_21
    b	.L_loc_4
.L_loc_17:
    ldr	r3, .L_data_40
    add	r2, r5, r3
    ldr	r0, [r2, #0]
    ldr	r1, .L_data_41
    and	r0, r1
    movs	r1, #224
    lsl	r1, r1, #10
    orr	r0, r1
    str	r0, [r2, #0]
    ldr	r4, .L_data_42
    add	r1, r5, r4
    ldr	r0, .L_data_43
    ldrh	r2, [r1, #0]
    and	r0, r2
    strh	r0, [r1, #0]
    add	r3, #11
    add	r1, r5, r3
    movs	r0, #127
    ldrb	r4, [r1, #0]
    and	r0, r4
    b	.L_loc_20
.L_data_40:
    .word 0x00005630
.L_data_41:
    .word 0xFF807FFF
.L_data_42:
    .word 0x00005632
.L_data_43:
    .word 0xFFFF807F
.L_loc_18:
    ldr	r1, .L_data_44
    movs	r0, #130
    lsl	r0, r0, #2
    add	r1, r1, r0
    movs	r0, #7
    ldrb	r1, [r1, #0]
    and	r0, r1
    cmp	r0, #3
    bne	.L_loc_19
    bl	F_08005F40
    ldr	r2, .L_data_45
    ldr	r1, .L_data_46
    add	r3, r2, r1
    ldr	r0, [r3, #0]
    ldr	r1, .L_data_47
    and	r0, r1
    movs	r1, #224
    lsl	r1, r1, #10
    orr	r0, r1
    str	r0, [r3, #0]
    ldr	r3, .L_data_48
    add	r1, r2, r3
    ldr	r0, .L_data_49
    ldrh	r4, [r1, #0]
    and	r0, r4
    strh	r0, [r1, #0]
    ldr	r0, .L_data_50
    add	r2, r2, r0
    movs	r0, #127
    ldrb	r1, [r2, #0]
    and	r0, r1
    strb	r0, [r2, #0]
    b	.L_loc_4
.L_data_44:
    .word SysState
.L_data_45:
    .word Duelist
.L_data_46:
    .word 0x00005630
.L_data_47:
    .word 0xFF807FFF
.L_data_48:
    .word 0x00005632
.L_data_49:
    .word 0xFFFF807F
.L_data_50:
    .word 0x0000563B
.L_loc_19:
    ldr	r3, .L_data_51
    add	r2, r5, r3
    ldr	r0, [r2, #0]
    ldr	r1, .L_data_52
    and	r0, r1
    movs	r1, #224
    lsl	r1, r1, #10
    orr	r0, r1
    str	r0, [r2, #0]
    ldr	r4, .L_data_53
    add	r1, r5, r4
    ldr	r0, .L_data_54
    ldrh	r2, [r1, #0]
    and	r0, r2
    strh	r0, [r1, #0]
    add	r3, #11
    add	r1, r5, r3
    movs	r0, #128
    ldrb	r4, [r1, #0]
    orr	r0, r4
.L_loc_20:
    strb	r0, [r1, #0]
    b	.L_loc_4
.L_data_51:
    .word 0x00005630
.L_data_52:
    .word 0xFF807FFF
.L_data_53:
    .word 0x00005632
.L_data_54:
    .word 0xFFFF807F
.L_loc_21:
    ldr	r1, .L_data_55
    add	r0, r5, r1
    ldr	r1, .L_data_56
    ldrh	r2, [r0, #0]
    and	r1, r2
    movs	r2, #128
.L_loc_22:
    orr	r1, r2
    strh	r1, [r0, #0]
    b	.L_loc_4
    .hword 0x0000
.L_data_55:
    .word 0x00005632
.L_data_56:
    .word 0xFFFF807F
.L_loc_23:
    ldr	r7, .L_data_57
    ldr	r0, [r7, #0]
    lsl	r4, r0, #11
    lsr	r1, r4, #24
    movs	r3, #127
    add	r0, r3, #0
    and	r0, r1
    lsl	r1, r0, #2
    add	r1, r1, r0
    lsl	r1, r1, #4
    lsr	r2, r4, #24
    movs	r0, #128
    and	r0, r2
    lsl	r0, r0, #16
    lsr	r0, r0, #23
    ldr	r2, .L_data_58
    mul	r0, r2
    add	r1, r1, r0
    add	r1, r1, r5
    ldr	r0, [r1, #48]
    lsl	r0, r0, #12
    lsr	r0, r0, #24
    add	r6, r3, #0
    and	r6, r0
    cmp	r6, #0
    beq	.L_loc_24
    ldr	r3, .L_data_59
    add	r1, r5, r3
    ldr	r0, .L_data_60
    ldrh	r4, [r1, #0]
    and	r0, r4
    b	.L_loc_41
.L_data_57:
    .word UnkRam_02020C20
.L_data_58:
    .word DUELIST_SIZE
.L_data_59:
    .word 0x00005632
.L_data_60:
    .word 0xFFFF807F
.L_loc_24:
    lsr	r0, r4, #24
    bl	CanMonsterAttack
    cmp	r0, #0
    bne	.L_loc_25
    b	.L_loc_39
.L_loc_25:
    ldr	r0, [r7, #0]
    lsl	r0, r0, #11
    lsr	r0, r0, #24
    movs	r1, #13
    bl	TestCardFlagAt
    lsl	r0, r0, #16
    cmp	r0, #0
    bne	.L_loc_26
    ldr	r3, .L_data_61
    add	r1, r5, r3
    ldr	r0, .L_data_62
    ldrh	r4, [r1, #0]
    and	r0, r4
    b	.L_loc_41
    .hword 0x0000
.L_data_61:
    .word 0x00005632
.L_data_62:
    .word 0xFFFF807F
.L_loc_26:
    mov	r0, r8
    cmp	r0, #0
    bne	.L_loc_27
    add	r4, sp, #16
    ldr	r5, .L_data_63
    ldr	r0, [r7, #0]
    lsl	r0, r0, #11
    lsr	r0, r0, #24
    bl	GetCardName
    add	r2, r0, #0
    add	r0, r4, #0
    add	r1, r5, #0
    bl	ReplaceStringInTemplate2
    add	r0, r4, #0
    bl	AskYesOrNoQuestion
    b	.L_loc_29
    .hword 0x0000   @ pad
.L_data_63:
    .word str_the_battle_has_been_rewound_will_you_con
.L_loc_27:
    bl	F_08071AF8
    add	r4, sp, #272
    add	r0, r4, #0
    bl	F_08071A68
    ldr	r1, .L_data_64
    ldr	r2, .L_data_65
    add	r5, r1, r2
    strh	r0, [r5, #0]
    bl	F_08071B84
    ldrh	r0, [r5, #0]
    cmp	r0, #0
    beq	.L_loc_29
    ldr	r2, [r7, #0]
    lsl	r0, r2, #11
    lsr	r0, r0, #24
    ldrb	r3, [r4, #0]
    cmp	r0, r3
    beq	.L_loc_28
    strh	r6, [r5, #0]
    b	.L_loc_29
    .hword 0x0000
.L_data_64:
    .word PromptState
.L_data_65:
    .word PromptState_answer
.L_loc_28:
    lsl	r1, r0, #13
    ldr	r0, .L_data_66
    and	r0, r2
    orr	r0, r1
    str	r0, [r7, #0]
    ldrb	r1, [r4, #1]
    lsl	r1, r1, #5
    ldr	r0, .L_data_67
    ldrh	r2, [r7, #2]
    and	r0, r2
    orr	r0, r1
    strh	r0, [r7, #2]
    ldrb	r1, [r4, #2]
    lsl	r1, r1, #31
    lsr	r1, r1, #31
    movs	r0, #2
    neg	r0, r0
    ldrb	r3, [r7, #0]
    and	r0, r3
    orr	r0, r1
    strb	r0, [r7, #0]
.L_loc_29:
    ldr	r2, .L_data_68
    ldr	r4, .L_data_69
    add	r2, r2, r4
    ldrh	r3, [r2, #0]
    lsl	r1, r3, #17
    lsr	r1, r1, #24
    add	r1, #1
    movs	r0, #255
    and	r1, r0
    lsl	r1, r1, #7
    ldr	r0, .L_data_70
    and	r0, r3
    orr	r0, r1
.L_loc_30:
    strh	r0, [r2, #0]
    b	.L_loc_4
.L_data_66:
    .word 0xFFE01FFF
.L_data_67:
    .word 0xFFFFE01F
.L_data_68:
    .word Duelist
.L_data_69:
    .word 0x00005632
.L_data_70:
    .word 0xFFFF807F
.L_loc_31:
    ldr	r0, .L_data_71
    ldr	r1, .L_data_72
    add	r0, r0, r1
    ldrh	r0, [r0, #0]
    cmp	r0, #0
    bne	.L_loc_32
    ldr	r0, .L_data_73
    ldr	r0, [r0, #0]
    lsl	r0, r0, #11
    lsr	r0, r0, #24
    bl	F_080666B8
    ldr	r1, .L_data_74
    ldr	r2, .L_data_75
    add	r1, r1, r2
    ldr	r0, .L_data_76
    ldrh	r3, [r1, #0]
    and	r0, r3
    b	.L_loc_41
    .hword 0x0000
.L_data_71:
    .word PromptState
.L_data_72:
    .word PromptState_answer
.L_data_73:
    .word UnkRam_02020C20
.L_data_74:
    .word Duelist
.L_data_75:
    .word 0x00005632
.L_data_76:
    .word 0xFFFF807F
.L_loc_32:
    ldr	r0, .L_data_77
    movs	r1, #2
    neg	r1, r1
    ldrb	r4, [r0, #0]
    and	r1, r4
    movs	r2, #9
    neg	r2, r2
    and	r1, r2
    strb	r1, [r0, #0]
    b	.L_loc_42
.L_data_77:
    .word UnkRam_02020C20
.L_loc_33:
    add	r6, r5, #0
    ldr	r7, .L_data_78
    ldr	r0, [r7, #0]
    lsl	r4, r0, #11
    lsr	r1, r4, #24
    movs	r3, #127
    add	r0, r3, #0
    and	r0, r1
    lsl	r1, r0, #2
    add	r1, r1, r0
    lsl	r1, r1, #4
    lsr	r2, r4, #24
    movs	r0, #128
    and	r0, r2
    lsl	r0, r0, #16
    lsr	r0, r0, #23
    ldr	r2, .L_data_79
    mul	r0, r2
    add	r1, r1, r0
    add	r1, r1, r6
    ldr	r0, [r1, #48]
    lsl	r0, r0, #12
    lsr	r0, r0, #24
    and	r3, r0
    cmp	r3, #0
    beq	.L_loc_34
    ldr	r0, .L_data_80
    add	r1, r6, r0
    b	.L_loc_40
    .hword 0x0000
.L_data_78:
    .word UnkRam_02020C20
.L_data_79:
    .word DUELIST_SIZE
.L_data_80:
    .word 0x00005632
.L_loc_34:
    lsr	r0, r4, #24
    bl	CanMonsterAttack
    cmp	r0, #0
    bne	.L_loc_35
    ldr	r3, .L_data_81
    add	r1, r6, r3
    ldr	r0, .L_data_82
    ldrh	r4, [r1, #0]
    and	r0, r4
    b	.L_loc_41
    .hword 0x0000
.L_data_81:
    .word 0x00005632
.L_data_82:
    .word 0xFFFF807F
.L_loc_35:
    ldr	r0, [r7, #0]
    lsl	r0, r0, #11
    lsr	r0, r0, #24
    movs	r1, #13
    bl	TestCardFlagAt
    lsl	r0, r0, #16
    cmp	r0, #0
    bne	.L_loc_36
    ldr	r0, .L_data_83
    add	r1, r6, r0
    b	.L_loc_40
.L_data_83:
    .word 0x00005632
.L_loc_36:
    movs	r0, #98
    mov	r3, r8
    cmp	r3, #0
    beq	.L_loc_37
    ldr	r0, .L_data_84
.L_loc_37:
    ldr	r1, [r7, #0]
    lsl	r1, r1, #11
    lsr	r1, r1, #24
    bl	QueueActionParam
    movs	r0, #59
    mov	r4, r8
    cmp	r4, #0
    beq	.L_loc_38
    ldr	r0, .L_data_85
.L_loc_38:
    ldr	r1, [r7, #0]
    lsl	r1, r1, #11
    lsr	r1, r1, #24
    movs	r2, #8
    bl	QueueActionParams
.L_loc_39:
    ldr	r0, .L_data_86
    add	r1, r5, r0
.L_loc_40:
    ldr	r0, .L_data_87
    ldrh	r2, [r1, #0]
    and	r0, r2
.L_loc_41:
    strh	r0, [r1, #0]
    b	.L_loc_4
.L_data_84:
    .word 0x00008062
.L_data_85:
    .word 0x0000803B
.L_data_86:
    .word 0x00005632
.L_data_87:
    .word 0xFFFF807F
.L_loc_42:
    movs	r0, #1
    mov	r3, r8
    cmp	r3, #0
    beq	.L_loc_43
    ldr	r0, .L_data_88
.L_loc_43:
    ldr	r4, .L_data_89
    ldr	r1, [r4, #0]
    lsl	r1, r1, #11
    lsr	r1, r1, #24
    bl	QueueActionParam
    movs	r0, #5
    neg	r0, r0
    ldrb	r1, [r4, #1]
    and	r0, r1
    strb	r0, [r4, #1]
    movs	r0, #17
    neg	r0, r0
    ldrb	r2, [r4, #0]
    and	r0, r2
    strb	r0, [r4, #0]
    movs	r0, #1
.L_loc_44:
    add	sp, #280
    pop	{r3}
    mov	r8, r3
    pop	{r4, r5, r6, r7}
    pop	{r1}
    bx	r1
.L_data_88:
    .word 0x00008001
.L_data_89:
    .word UnkRam_02020C20
