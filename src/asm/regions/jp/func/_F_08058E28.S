.file "_F_08058E28.S"
.thumb
.balign 4
F_08058E28:
    push	{r4, r5, r6, lr}
    ldr	r4, .L_data_1
    add	sp, r4
    lsl	r0, r0, #16
    lsr	r5, r0, #16
    ldr	r1, .L_data_2
    ldr	r0, .L_data_3
    add	r3, r1, r0
    ldr	r2, [r3, #0]
    lsl	r0, r2, #14
    lsr	r0, r0, #24
    add	r6, r1, #0
    cmp	r0, #101
    beq	.L_loc_25
    cmp	r0, #101
    bgt	.L_loc_13
    cmp	r0, #5
    bne	.L_loc_2
    b	.L_loc_51
.L_loc_2:
    cmp	r0, #5
    bgt	.L_loc_7
    cmp	r0, #2
    bne	.L_loc_3
    b	.L_loc_31
.L_loc_3:
    cmp	r0, #2
    bgt	.L_loc_4
    cmp	r0, #1
    beq	.L_loc_25
    b	.L_loc_67
    .hword 0x0000
.L_data_1:
    .word 0xFFFFFE00
.L_data_2:
    .word EffectContext
.L_data_3:
    .word EffectContext_unk_7BC_0
.L_loc_4:
    cmp	r0, #3
    bne	.L_loc_5
    b	.L_loc_39
.L_loc_5:
    cmp	r0, #4
    bne	.L_loc_6
    b	.L_loc_44
.L_loc_6:
    b	.L_loc_67
.L_loc_7:
    cmp	r0, #11
    bne	.L_loc_8
    b	.L_loc_55
.L_loc_8:
    cmp	r0, #11
    bgt	.L_loc_10
    cmp	r0, #6
    bne	.L_loc_9
    b	.L_loc_54
.L_loc_9:
    b	.L_loc_67
.L_loc_10:
    cmp	r0, #12
    bne	.L_loc_11
    b	.L_loc_59
.L_loc_11:
    cmp	r0, #21
    bne	.L_loc_12
    b	.L_loc_62
.L_loc_12:
    b	.L_loc_67
.L_loc_13:
    cmp	r0, #106
    bne	.L_loc_14
    b	.L_loc_54
.L_loc_14:
    cmp	r0, #106
    bgt	.L_loc_19
    cmp	r0, #103
    bne	.L_loc_15
    b	.L_loc_39
.L_loc_15:
    cmp	r0, #103
    bge	.L_loc_16
    b	.L_loc_31
.L_loc_16:
    cmp	r0, #104
    bne	.L_loc_17
    b	.L_loc_44
.L_loc_17:
    cmp	r0, #105
    bne	.L_loc_18
    b	.L_loc_51
.L_loc_18:
    b	.L_loc_67
.L_loc_19:
    cmp	r0, #112
    bne	.L_loc_20
    b	.L_loc_59
.L_loc_20:
    cmp	r0, #112
    bgt	.L_loc_22
    cmp	r0, #111
    bne	.L_loc_21
    b	.L_loc_55
.L_loc_21:
    b	.L_loc_67
.L_loc_22:
    cmp	r0, #121
    bne	.L_loc_23
    b	.L_loc_62
.L_loc_23:
    cmp	r0, #200
    beq	.L_loc_24
    b	.L_loc_67
.L_loc_24:
    ldr	r1, .L_data_4
    add	r1, #94
    movs	r0, #1
    ldrb	r1, [r1, #0]
    and	r0, r1
    cmp	r0, #0
    bne	.L_loc_26
    ldr	r0, .L_data_5
    and	r0, r2
    movs	r1, #128
    lsl	r1, r1, #3
    b	.L_loc_53
.L_data_4:
    .word MonsterRecord
.L_data_5:
    .word 0xFFFC03FF
.L_loc_25:
    cmp	r5, #0
    beq	.L_loc_27
    ldr	r4, .L_data_6
    add	r0, r4, #0
    sub	r0, #24
    ldrb	r0, [r0, #0]
    lsl	r1, r0, #31
    lsr	r1, r1, #31
    add	r0, r4, #0
    movs	r2, #1
    bl	F_080315DC
    cmp	r0, #0
    beq	.L_loc_28
    ldr	r2, [r4, #24]
    lsl	r1, r2, #14
    lsr	r1, r1, #24
    add	r1, #1
    movs	r0, #255
    and	r1, r0
    lsl	r1, r1, #10
    ldr	r0, .L_data_7
    and	r0, r2
    orr	r0, r1
    str	r0, [r4, #24]
.L_loc_26:
    movs	r0, #0
    b	.L_loc_70
    .hword 0x0000
.L_data_6:
    .word UnkRam_020204A4
.L_data_7:
    .word 0xFFFC03FF
.L_loc_27:
    ldr	r4, .L_data_8
    ldrb	r2, [r4, #0]
    lsl	r1, r2, #31
    lsr	r1, r1, #31
    add	r0, r4, #0
    movs	r2, #0
    bl	F_080315DC
    cmp	r0, #0
    beq	.L_loc_28
    ldr	r2, [r4, #48]
    lsl	r1, r2, #14
    lsr	r1, r1, #24
    add	r1, #1
    movs	r0, #255
    and	r1, r0
    lsl	r1, r1, #10
    ldr	r0, .L_data_9
    and	r0, r2
    orr	r0, r1
    str	r0, [r4, #48]
    b	.L_loc_26
.L_data_8:
    .word UnkRam_0202048C
.L_data_9:
    .word 0xFFFC03FF
.L_loc_28:
    movs	r3, #1
    ldr	r2, .L_data_10
    ldr	r1, .L_data_11
    add	r0, r2, r1
    ldr	r1, [r0, #0]
    movs	r0, #255
    lsl	r0, r0, #10
    and	r1, r0
    movs	r0, #128
    lsl	r0, r0, #3
    add	r6, r2, #0
    cmp	r1, r0
    bne	.L_loc_30
    ldr	r2, .L_data_12
    add	r1, r6, r2
    ldr	r0, [r1, #0]
    lsl	r0, r0, #13
    lsr	r0, r0, #26
    cmp	r0, #4
    bgt	.L_loc_29
    cmp	r0, #3
    blt	.L_loc_29
    add	r0, r3, #0
    ldrb	r1, [r1, #0]
    and	r0, r1
    cmp	r0, #0
    beq	.L_loc_29
    neg	r0, r5
    orr	r0, r5
    lsr	r3, r0, #31
.L_loc_29:
    cmp	r3, #0
    beq	.L_loc_30
    ldr	r3, .L_data_11
    add	r2, r6, r3
    ldr	r0, [r2, #0]
    ldr	r1, .L_data_13
    and	r0, r1
    movs	r1, #202
    lsl	r1, r1, #9
    orr	r0, r1
    str	r0, [r2, #0]
    ldr	r0, .L_data_12
    add	r3, r6, r0
    b	.L_loc_65
.L_data_10:
    .word EffectContext
.L_data_11:
    .word EffectContext_unk_7BC_0
.L_data_12:
    .word 0x0000078C
.L_data_13:
    .word 0xFFFC03FF
.L_loc_30:
    ldr	r1, .L_data_14
    add	r0, r6, r1
    b	.L_loc_68
    .hword 0x0000   @ pad
.L_data_14:
    .word 0x0000078C
.L_loc_31:
    ldr	r2, .L_data_15
    add	r1, r6, r2
    movs	r0, #1
    ldrb	r3, [r1, #0]
    and	r0, r3
    cmp	r0, #0
    beq	.L_loc_34
    ldr	r1, .L_data_16
    movs	r0, #130
    lsl	r0, r0, #2
    add	r1, r1, r0
    movs	r0, #8
    ldrb	r1, [r1, #0]
    and	r0, r1
    cmp	r0, #0
    beq	.L_loc_32
    ldr	r1, .L_data_17
    add	r3, r6, r1
    ldr	r2, [r3, #0]
    lsr	r0, r2, #10
    lsl	r0, r0, #24
    lsr	r0, r0, #8
    movs	r1, #144
    lsl	r1, r1, #12
    b	.L_loc_33
    .hword 0x0000
.L_data_15:
    .word 0x0000078C
.L_data_16:
    .word SysState
.L_data_17:
    .word EffectContext_unk_7BC_0
.L_loc_32:
    ldr	r2, .L_data_18
    add	r3, r6, r2
    ldr	r2, [r3, #0]
    lsr	r0, r2, #10
    lsl	r0, r0, #24
    lsr	r0, r0, #8
    movs	r1, #152
    lsl	r1, r1, #13
.L_loc_33:
    add	r0, r0, r1
    lsr	r0, r0, #16
    movs	r1, #255
    and	r0, r1
    lsl	r0, r0, #10
    ldr	r1, .L_data_19
    and	r1, r2
    orr	r1, r0
    str	r1, [r3, #0]
    b	.L_loc_26
.L_data_18:
    .word EffectContext_unk_7BC_0
.L_data_19:
    .word 0xFFFC03FF
.L_loc_34:
    cmp	r5, #0
    beq	.L_loc_37
    ldr	r4, .L_data_20
    ldr	r3, .L_data_21
    ldr	r2, .L_data_22
    add	r0, r6, r2
    ldrh	r0, [r0, #0]
    lsl	r5, r0, #23
    lsr	r1, r5, #24
    movs	r0, #127
    and	r0, r1
    lsl	r1, r0, #2
    add	r1, r1, r0
    lsl	r1, r1, #4
    lsr	r2, r5, #24
    movs	r0, #128
    and	r0, r2
    lsl	r0, r0, #16
    lsr	r0, r0, #23
    ldr	r2, .L_data_23
    mul	r0, r2
    add	r1, r1, r0
    add	r1, r1, r3
    ldrh	r1, [r1, #36]
    lsl	r0, r1, #17
    lsr	r0, r0, #15
    add	r0, r0, r4
    ldr	r0, [r0, #0]
    movs	r1, #248
    lsl	r1, r1, #17
    and	r0, r1
    lsr	r0, r0, #20
    cmp	r0, #20
    bhi	.L_loc_35
    ldr	r4, .L_data_24
    b	.L_loc_36
.L_data_20:
    .word card_stats
.L_data_21:
    .word Duelist
.L_data_22:
    .word 0x000007A4
.L_data_23:
    .word DUELIST_SIZE
.L_data_24:
    .word str_the_effect_of_5_s_7_has_activated_will_y
.L_loc_35:
    ldr	r4, .L_data_25
.L_loc_36:
    lsr	r0, r5, #24
    bl	GetCardName
    add	r2, r0, #0
    mov	r0, sp
    add	r1, r4, #0
    bl	ReplaceStringInTemplate2
    b	.L_loc_38
.L_data_25:
    .word str_5_s_7_has_activated_will_you_chain
.L_loc_37:
    add	r0, r1, #0
    mov	r1, sp
    bl	F_08058A88
.L_loc_38:
    mov	r0, sp
    bl	AskYesOrNoQuestion
    ldr	r2, .L_data_26
    ldr	r3, .L_data_27
    add	r2, r2, r3
    b	.L_loc_58
    .hword 0x0000
.L_data_26:
    .word EffectContext
.L_data_27:
    .word EffectContext_unk_7BC_0
.L_loc_39:
    ldr	r0, .L_data_28
    ldr	r1, .L_data_29
    add	r0, r0, r1
    ldrh	r0, [r0, #0]
    cmp	r0, #0
    bne	.L_loc_43
    movs	r2, #1
    ldr	r3, .L_data_30
    add	r0, r6, r3
    ldr	r0, [r0, #0]
    movs	r1, #255
    lsl	r1, r1, #10
    and	r0, r1
    movs	r1, #192
    lsl	r1, r1, #4
    cmp	r0, r1
    beq	.L_loc_40
    b	.L_loc_67
.L_loc_40:
    ldr	r0, .L_data_31
    add	r1, r6, r0
    add	r0, r2, #0
    ldrb	r3, [r1, #0]
    and	r0, r3
    cmp	r0, #0
    beq	.L_loc_41
    ldr	r0, [r1, #0]
    lsl	r0, r0, #13
    lsr	r0, r0, #26
    cmp	r0, #4
    bgt	.L_loc_41
    cmp	r0, #3
    blt	.L_loc_41
    movs	r2, #0
.L_loc_41:
    cmp	r2, #0
    bne	.L_loc_42
    b	.L_loc_67
.L_loc_42:
    ldr	r0, .L_data_30
    add	r2, r6, r0
    ldr	r0, [r2, #0]
    ldr	r1, .L_data_32
    and	r0, r1
    movs	r1, #202
    lsl	r1, r1, #9
    orr	r0, r1
    str	r0, [r2, #0]
    ldr	r1, .L_data_31
    add	r3, r6, r1
    b	.L_loc_65
.L_data_28:
    .word PromptState
.L_data_29:
    .word PromptState_answer
.L_data_30:
    .word EffectContext_unk_7BC_0
.L_data_31:
    .word 0x0000078C
.L_data_32:
    .word 0xFFFC03FF
.L_loc_43:
    ldr	r0, .L_data_33
    bl	AskQuestion
    ldr	r2, .L_data_34
    ldr	r3, .L_data_35
    add	r2, r2, r3
    b	.L_loc_58
    .hword 0x0000
.L_data_33:
    .word str_select_spell_trap_card_to_activate
.L_data_34:
    .word EffectContext
.L_data_35:
    .word EffectContext_unk_7BC_0
.L_loc_44:
    cmp	r5, #0
    beq	.L_loc_45
    ldr	r1, .L_data_36
    movs	r0, #9
    b	.L_loc_46
    .hword 0x0000   @ pad
.L_data_36:
    .word UnkRam_020204A4
.L_loc_45:
    ldr	r1, .L_data_37
    movs	r0, #5
.L_loc_46:
    bl	F_0800912C
    lsl	r0, r0, #16
    lsr	r0, r0, #16
    cmp	r0, #1
    beq	.L_loc_50
    cmp	r0, #2
    beq	.L_loc_47
    b	.L_loc_26
.L_loc_47:
    ldr	r2, .L_data_38
    ldr	r0, .L_data_39
    add	r1, r2, r0
    movs	r0, #1
    ldrb	r3, [r1, #0]
    orr	r0, r3
    strb	r0, [r1, #0]
    ldr	r0, .L_data_40
    add	r3, r2, r0
    ldr	r0, [r3, #0]
    ldr	r1, .L_data_41
    and	r0, r1
    str	r0, [r3, #0]
    ldr	r1, .L_data_42
    add	r2, r2, r1
    movs	r0, #31
    neg	r0, r0
    ldrb	r3, [r2, #0]
    and	r0, r3
    strb	r0, [r2, #0]
    ldr	r0, .L_data_43
    ldrh	r1, [r2, #0]
    and	r0, r1
    strh	r0, [r2, #0]
    ldr	r2, .L_data_44
    ldr	r3, .L_data_45
    add	r2, r2, r3
    ldr	r3, [r2, #0]
    lsl	r1, r3, #14
    lsr	r1, r1, #24
    add	r1, #1
    movs	r0, #255
    and	r1, r0
    lsl	r1, r1, #10
    ldr	r0, .L_data_46
    and	r0, r3
    orr	r0, r1
    str	r0, [r2, #0]
    ldr	r0, .L_data_47
    ldrh	r0, [r0, #24]
    lsl	r0, r0, #23
    lsr	r0, r0, #28
    cmp	r0, #7
    beq	.L_loc_48
    b	.L_loc_26
.L_loc_48:
    cmp	r5, #0
    bne	.L_loc_49
    b	.L_loc_26
.L_loc_49:
    movs	r0, #38
    bl	QueueAction
    b	.L_loc_26
    .hword 0x0000
.L_data_37:
    .word UnkRam_0202048C
.L_data_38:
    .word Duelist
.L_data_39:
    .word 0x00005669
.L_data_40:
    .word 0x00005668
.L_data_41:
    .word 0xFFFE01FF
.L_data_42:
    .word 0x0000566A
.L_data_43:
    .word 0xFFFFFE1F
.L_data_44:
    .word EffectContext
.L_data_45:
    .word EffectContext_unk_7BC_0
.L_data_46:
    .word 0xFFFC03FF
.L_data_47:
    .word DuelState
.L_loc_50:
    ldr	r2, .L_data_48
    ldr	r0, .L_data_49
    add	r2, r2, r0
    ldr	r3, [r2, #0]
    lsr	r0, r3, #10
    lsl	r0, r0, #24
    lsr	r0, r0, #8
    ldr	r1, .L_data_50
    add	r0, r0, r1
    lsr	r0, r0, #16
    movs	r1, #255
    and	r0, r1
    lsl	r0, r0, #10
    ldr	r1, .L_data_51
    and	r1, r3
    orr	r1, r0
    str	r1, [r2, #0]
    b	.L_loc_26
.L_data_48:
    .word EffectContext
.L_data_49:
    .word EffectContext_unk_7BC_0
.L_data_50:
    .word DuelState_unk_1C_17_MASK
.L_data_51:
    .word 0xFFFC03FF
.L_loc_51:
    ldr	r1, .L_data_52
    ldr	r2, .L_data_53
    add	r1, r1, r2
    movs	r0, #1
    ldrb	r1, [r1, #0]
    and	r0, r1
    cmp	r0, #0
    beq	.L_loc_52
    bl	F_08078688
    b	.L_loc_26
    .hword 0x0000
.L_data_52:
    .word Duelist
.L_data_53:
    .word 0x00005669
.L_loc_52:
    ldr	r0, .L_data_54
    add	r3, r6, r0
    ldr	r2, [r3, #0]
    lsl	r1, r2, #14
    lsr	r1, r1, #24
    add	r1, #1
    movs	r0, #255
    and	r1, r0
    lsl	r1, r1, #10
    ldr	r0, .L_data_55
    and	r0, r2
.L_loc_53:
    orr	r0, r1
    str	r0, [r3, #0]
    b	.L_loc_26
.L_data_54:
    .word EffectContext_unk_7BC_0
.L_data_55:
    .word 0xFFFC03FF
.L_loc_54:
    ldr	r1, .L_data_56
    add	r0, r6, r1
    b	.L_loc_68
    .hword 0x0000   @ pad
.L_data_56:
    .word 0x0000078C
.L_loc_55:
    cmp	r5, #0
    beq	.L_loc_56
    ldr	r0, .L_data_57
    ldr	r1, .L_data_58
    movs	r2, #24
    bl	QueueDuelCommand
    b	.L_loc_57
.L_data_57:
    .word 0x0000F054
.L_data_58:
    .word UnkRam_020204A4
.L_loc_56:
    ldr	r0, .L_data_59
    ldr	r1, .L_data_60
    movs	r2, #24
    bl	QueueDuelCommand
.L_loc_57:
    ldr	r1, .L_data_61
    movs	r2, #212
    lsl	r2, r2, #2
    add	r1, r1, r2
    movs	r0, #17
    neg	r0, r0
    ldrb	r3, [r1, #0]
    and	r0, r3
    strb	r0, [r1, #0]
    ldr	r2, .L_data_62
    ldr	r0, .L_data_63
    add	r2, r2, r0
.L_loc_58:
    ldr	r3, [r2, #0]
    lsl	r1, r3, #14
    lsr	r1, r1, #24
    add	r1, #1
    movs	r0, #255
    and	r1, r0
    lsl	r1, r1, #10
    ldr	r0, .L_data_64
    and	r0, r3
    orr	r0, r1
    str	r0, [r2, #0]
    b	.L_loc_26
    .hword 0x0000
.L_data_59:
    .word 0x0000F051
.L_data_60:
    .word UnkRam_0202048C
.L_data_61:
    .word UnkRam_02020630
.L_data_62:
    .word EffectContext
.L_data_63:
    .word EffectContext_unk_7BC_0
.L_data_64:
    .word 0xFFFC03FF
.L_loc_59:
    ldr	r0, .L_data_65
    movs	r1, #212
    lsl	r1, r1, #2
    add	r0, r0, r1
    ldrb	r0, [r0, #0]
    lsl	r0, r0, #27
    cmp	r0, #0
    blt	.L_loc_60
    b	.L_loc_26
.L_loc_60:
    ldr	r2, .L_data_66
    add	r3, r6, r2
    ldr	r2, [r3, #0]
    movs	r0, #255
    lsl	r0, r0, #10
    and	r0, r2
    movs	r1, #192
    lsl	r1, r1, #6
    cmp	r0, r1
    bne	.L_loc_61
    ldr	r0, .L_data_67
    and	r0, r2
    movs	r1, #202
    lsl	r1, r1, #9
    orr	r0, r1
    str	r0, [r3, #0]
    ldr	r0, .L_data_68
    add	r3, r6, r0
    b	.L_loc_65
.L_data_65:
    .word UnkRam_02020630
.L_data_66:
    .word EffectContext_unk_7BC_0
.L_data_67:
    .word 0xFFFC03FF
.L_data_68:
    .word 0x0000078C
.L_loc_61:
    ldr	r1, .L_data_69
    add	r0, r6, r1
    b	.L_loc_68
    .hword 0x0000   @ pad
.L_data_69:
    .word 0x0000078C
.L_loc_62:
    cmp	r5, #0
    beq	.L_loc_63
    ldr	r4, .L_data_70
    add	r0, r4, #0
    bl	F_08077414
    cmp	r0, #0
    beq	.L_loc_64
    add	r0, r4, #0
    sub	r0, #24
    b	.L_loc_68
    .hword 0x0000   @ pad
.L_data_70:
    .word UnkRam_020204A4
.L_loc_63:
    ldr	r4, .L_data_71
    add	r0, r4, #0
    movs	r1, #0
    bl	F_080772A4
    cmp	r0, #0
    beq	.L_loc_64
    ldr	r0, [r4, #0]
    ldr	r1, .L_data_72
    and	r0, r1
    str	r0, [r4, #0]
    b	.L_loc_69
.L_data_71:
    .word UnkRam_0202048C
.L_data_72:
    .word 0xFFF81FFF
.L_loc_64:
    ldr	r3, .L_data_73
    ldr	r2, .L_data_74
    add	r4, r3, r2
    ldr	r2, [r4, #0]
    movs	r0, #255
    lsl	r0, r0, #10
    and	r0, r2
    movs	r1, #168
    lsl	r1, r1, #7
    cmp	r0, r1
    bne	.L_loc_66
    ldr	r0, .L_data_75
    and	r0, r2
    movs	r1, #202
    lsl	r1, r1, #9
    orr	r0, r1
    str	r0, [r4, #0]
    ldr	r0, .L_data_76
    add	r3, r3, r0
.L_loc_65:
    ldrb	r2, [r3, #0]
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
    strb	r0, [r3, #0]
    b	.L_loc_26
.L_data_73:
    .word EffectContext
.L_data_74:
    .word EffectContext_unk_7BC_0
.L_data_75:
    .word 0xFFFC03FF
.L_data_76:
    .word 0x0000078C
.L_loc_66:
    ldr	r1, .L_data_77
    add	r0, r3, r1
    b	.L_loc_68
    .hword 0x0000   @ pad
.L_data_77:
    .word 0x0000078C
.L_loc_67:
    ldr	r2, .L_data_78
    add	r0, r6, r2
.L_loc_68:
    ldr	r1, [r0, #0]
    ldr	r2, .L_data_79
    and	r1, r2
    str	r1, [r0, #0]
.L_loc_69:
    movs	r0, #1
.L_loc_70:
    movs	r3, #128
    lsl	r3, r3, #2
    add	sp, r3
    pop	{r4, r5, r6}
    pop	{r1}
    bx	r1
    .hword 0x0000
.L_data_78:
    .word 0x0000078C
.L_data_79:
    .word 0xFFF81FFF
