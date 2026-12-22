.file "_F_080626DC.S"
.thumb
.balign 4
F_080626DC:
    push	{r4, r5, r6, r7, lr}
    mov	r7, sl
    mov	r6, r9
    mov	r5, r8
    push	{r5, r6, r7}
    add	r7, r0, #0
    movs	r1, #1
    sub	r0, r1, r7
    bl	CountMonsters
    cmp	r0, #0
    bne	.L_loc_2
    ldr	r0, .L_data_1
    movs	r1, #1
    ldrb	r2, [r0, #0]
    orr	r1, r2
    strb	r1, [r0, #0]
    movs	r3, #255
    lsl	r3, r3, #5
    add	r1, r3, #0
    ldrh	r4, [r0, #2]
    orr	r1, r4
    strh	r1, [r0, #2]
.L_loc_2:
    ldr	r5, .L_data_2
    ldr	r4, .L_data_3
    ldr	r3, .L_data_1
    ldr	r2, [r3, #0]
    lsl	r2, r2, #11
    lsr	r1, r2, #24
    movs	r0, #127
    mov	sl, r0
    and	r0, r1
    lsl	r1, r0, #2
    add	r1, r1, r0
    lsl	r1, r1, #4
    lsr	r2, r2, #24
    movs	r0, #128
    mov	r9, r0
    and	r0, r2
    lsl	r0, r0, #16
    lsr	r0, r0, #23
    ldr	r2, .L_data_4
    mov	r8, r2
    mov	r2, r8
    mul	r2, r0
    add	r0, r2, #0
    add	r1, r1, r0
    add	r1, r1, r4
    ldrh	r1, [r1, #36]
    lsl	r0, r1, #17
    lsr	r0, r0, #16
    add	r0, r0, r5
    ldr	r1, .L_data_5
    add	r6, r3, #0
    ldrh	r0, [r0, #0]
    cmp	r0, r1
    bne	.L_loc_3
    movs	r0, #1
    ldrb	r3, [r6, #0]
    orr	r0, r3
    strb	r0, [r6, #0]
    movs	r1, #255
    lsl	r1, r1, #5
    add	r0, r1, #0
    ldrh	r2, [r6, #2]
    orr	r0, r2
    strh	r0, [r6, #2]
.L_loc_3:
    movs	r0, #1
    ldrb	r3, [r6, #0]
    and	r0, r3
    cmp	r0, #0
    beq	.L_loc_10
    cmp	r7, #0
    beq	.L_loc_7
    movs	r3, #0
    ldr	r0, .L_data_6
    ldr	r1, .L_data_7
    add	r0, r0, r1
    ldr	r1, [r6, #0]
    lsl	r5, r1, #11
    lsr	r1, r5, #24
    ldrb	r0, [r0, #0]
    cmp	r0, r1
    bne	.L_loc_4
    movs	r3, #1
.L_loc_4:
    lsr	r1, r5, #24
    mov	r0, sl
    and	r0, r1
    lsl	r1, r0, #2
    add	r1, r1, r0
    lsl	r1, r1, #4
    lsr	r2, r5, #24
    mov	r0, r9
    and	r0, r2
    lsl	r0, r0, #16
    lsr	r0, r0, #23
    mov	r2, r8
    mul	r2, r0
    add	r0, r2, #0
    add	r1, r1, r0
    movs	r0, #40
    add	r0, r0, r4
    mov	ip, r0
    add	r1, ip
    ldr	r1, [r1, #0]
    movs	r0, #250
    lsl	r0, r0, #3
    cmp	r1, r0
    bls	.L_loc_5
    movs	r3, #1
.L_loc_5:
    lsr	r1, r5, #24
    mov	r0, sl
    and	r0, r1
    lsl	r1, r0, #2
    add	r1, r1, r0
    lsl	r1, r1, #4
    lsr	r2, r5, #24
    mov	r0, r9
    and	r0, r2
    lsl	r0, r0, #16
    lsr	r0, r0, #23
    mov	r2, r8
    mul	r2, r0
    add	r0, r2, #0
    add	r1, r1, r0
    add	r1, ip
    ldr	r2, [r4, #0]
    ldr	r0, [r1, #0]
    cmp	r2, r0
    bcs	.L_loc_6
    movs	r0, #8
    bl	F_080086EC
    movs	r3, #1
.L_loc_6:
    cmp	r3, #0
    beq	.L_loc_7
    ldr	r0, .L_data_8
    movs	r3, #130
    lsl	r3, r3, #2
    add	r0, r0, r3
    ldrh	r0, [r0, #0]
    lsl	r4, r0, #22
    lsr	r4, r4, #26
    ldr	r0, [r6, #0]
    lsl	r0, r0, #11
    lsr	r0, r0, #24
    bl	GetCardName
    add	r2, r0, #0
    add	r0, r4, #0
    movs	r1, #8
    movs	r3, #0
    bl	ShowEffectActivationDialogue
.L_loc_7:
    movs	r2, #97
    cmp	r7, #0
    beq	.L_loc_8
    ldr	r2, .L_data_9
.L_loc_8:
    ldr	r0, .L_data_1
    ldr	r1, [r0, #0]
    lsl	r1, r1, #11
    lsr	r1, r1, #24
    add	r0, r2, #0
.L_loc_9:
    movs	r2, #1
    bl	QueueActionParams
    b	.L_loc_52
    .hword 0x0000
.L_data_1:
    .word UnkRam_02020C20
.L_data_2:
    .word card_number_to_id
.L_data_3:
    .word Duelist
.L_data_4:
    .word DUELIST_SIZE
.L_data_5:
    .word CARD_INABA_WHITE_RABBIT
.L_data_6:
    .word DuelState
.L_data_7:
    .word SysState_unk_646
.L_data_8:
    .word SysState
.L_data_9:
    .word 0x00008061
.L_loc_10:
    ldr	r1, .L_data_10
    add	r0, r4, r1
    ldrh	r0, [r0, #0]
    lsl	r0, r0, #17
    lsr	r0, r0, #24
    cmp	r0, #21
    bls	.L_loc_11
    b	.L_loc_52
.L_loc_11:
    lsl	r0, r0, #2
    ldr	r1, .L_data_11
    add	r0, r0, r1
    ldr	r0, [r0, #0]
    mov	pc, r0
    .hword 0x0000
.L_data_10:
    .word 0x00005632
.L_data_11:
    .word .L_data_12
.L_data_12:
    .word .L_loc_12
    .word .L_loc_23
    .word .L_loc_27
    .word .L_loc_34
    .word .L_loc_37
    .word .L_loc_52
    .word .L_loc_52
    .word .L_loc_52
    .word .L_loc_52
    .word .L_loc_52
    .word .L_loc_39
    .word .L_loc_43
    .word .L_loc_52
    .word .L_loc_52
    .word .L_loc_52
    .word .L_loc_52
    .word .L_loc_52
    .word .L_loc_52
    .word .L_loc_52
    .word .L_loc_52
    .word .L_loc_48
    .word .L_loc_49
.L_loc_12:
    ldr	r1, [r6, #0]
    lsl	r1, r1, #11
    lsr	r1, r1, #24
    add	r0, r7, #0
    bl	F_0801F980
    cmp	r0, #0
    beq	.L_loc_14
    ldr	r0, .L_data_13
    ldr	r2, .L_data_14
    add	r0, r0, r2
    ldr	r1, .L_data_15
    ldrh	r3, [r0, #0]
    and	r1, r3
    movs	r4, #160
    lsl	r4, r4, #3
    add	r2, r4, #0
    b	.L_loc_47
.L_data_13:
    .word Duelist
.L_data_14:
    .word 0x00005632
.L_data_15:
    .word 0xFFFF807F
.L_loc_13:
    add	r0, r5, #0
    add	r1, r3, #0
    bl	F_0801AAA4
    b	.L_loc_18
.L_loc_14:
    movs	r0, #1
    sub	r5, r0, r7
    ldr	r6, .L_data_16
    add	r0, r5, #0
    add	r1, r6, #0
    bl	F_08010EEC
    cmp	r0, #0
    bgt	.L_loc_15
    b	.L_loc_22
.L_loc_15:
    movs	r4, #0
    ldr	r0, .L_data_17
    mov	r9, r0
    ldr	r1, .L_data_18
    mov	r8, r1
.L_loc_16:
    add	r0, r5, #0
    movs	r1, #5
    add	r2, r4, #0
    bl	GetCardLocationAtSlot
    add	r3, r0, #0
    cmp	r3, #255
    beq	.L_loc_17
    movs	r0, #127
    and	r0, r3
    lsl	r1, r0, #2
    add	r1, r1, r0
    lsl	r1, r1, #4
    movs	r0, #128
    and	r0, r3
    asr	r0, r0, #7
    ldr	r2, .L_data_19
    mul	r0, r2
    add	r1, r1, r0
    add	r1, r8
    ldrh	r1, [r1, #36]
    lsl	r0, r1, #17
    lsr	r0, r0, #16
    add	r0, r9
    ldrh	r0, [r0, #0]
    cmp	r0, r6
    beq	.L_loc_13
.L_loc_17:
    add	r4, #1
    cmp	r4, #4
    ble	.L_loc_16
.L_loc_18:
    movs	r0, #1
    sub	r4, r0, r7
    ldr	r5, .L_data_16
    add	r0, r4, #0
    add	r1, r5, #0
    bl	F_08010EEC
    cmp	r0, #1
    bne	.L_loc_19
    add	r0, r4, #0
    add	r1, r5, #0
    bl	F_08011170
    ldr	r2, .L_data_20
    movs	r1, #255
    and	r0, r1
    lsl	r0, r0, #5
    ldr	r1, .L_data_21
    ldrh	r3, [r2, #2]
    and	r1, r3
    orr	r1, r0
    strh	r1, [r2, #2]
    ldr	r2, .L_data_18
    ldr	r4, .L_data_22
    add	r2, r2, r4
    b	.L_loc_20
.L_data_16:
    .word CARD_ORD_4888
.L_data_17:
    .word card_number_to_id
.L_data_18:
    .word Duelist
.L_data_19:
    .word DUELIST_SIZE
.L_data_20:
    .word UnkRam_02020C20
.L_data_21:
    .word 0xFFFFE01F
.L_data_22:
    .word 0x00005632
.L_loc_19:
    cmp	r7, #0
    beq	.L_loc_21
    add	r0, r4, #0
    add	r1, r5, #0
    bl	F_08011170
    ldr	r2, .L_data_23
    movs	r1, #255
    and	r0, r1
    lsl	r0, r0, #5
    ldr	r1, .L_data_24
    ldrh	r4, [r2, #2]
    and	r1, r4
    orr	r1, r0
    strh	r1, [r2, #2]
    ldr	r2, .L_data_25
    ldr	r0, .L_data_26
    add	r2, r2, r0
.L_loc_20:
    ldr	r0, .L_data_27
    ldrh	r1, [r2, #0]
    and	r0, r1
    movs	r3, #128
    lsl	r3, r3, #2
    add	r1, r3, #0
    orr	r0, r1
    strh	r0, [r2, #0]
    b	.L_loc_28
    .hword 0x0000
.L_data_23:
    .word UnkRam_02020C20
.L_data_24:
    .word 0xFFFFE01F
.L_data_25:
    .word Duelist
.L_data_26:
    .word 0x00005632
.L_data_27:
    .word 0xFFFF807F
.L_loc_21:
    ldr	r0, .L_data_28
    ldr	r4, .L_data_29
    add	r0, r0, r4
    ldr	r1, .L_data_30
    ldrh	r2, [r0, #0]
    and	r1, r2
    movs	r3, #160
    lsl	r3, r3, #4
    b	.L_loc_46
    .hword 0x0000
.L_data_28:
    .word Duelist
.L_data_29:
    .word 0x00005632
.L_data_30:
    .word 0xFFFF807F
.L_loc_22:
    ldr	r2, .L_data_31
    ldr	r4, .L_data_32
    add	r2, r2, r4
    ldrh	r3, [r2, #0]
    lsl	r1, r3, #17
    lsr	r1, r1, #24
    add	r1, #1
    movs	r0, #255
    and	r1, r0
    lsl	r1, r1, #7
    ldr	r0, .L_data_33
    and	r0, r3
    orr	r0, r1
    strh	r0, [r2, #0]
.L_loc_23:
    cmp	r7, #0
    beq	.L_loc_26
    ldr	r3, .L_data_34
    ldrh	r2, [r3, #2]
    movs	r1, #255
    lsl	r1, r1, #5
    add	r0, r1, #0
    and	r0, r2
    cmp	r0, r1
    beq	.L_loc_24
    ldr	r0, [r3, #0]
    lsl	r0, r0, #11
    lsr	r0, r0, #24
    lsl	r1, r2, #19
    lsr	r1, r1, #24
    bl	F_080201A8
    cmp	r0, #0
    beq	.L_loc_24
    ldr	r0, .L_data_31
    ldr	r1, .L_data_32
    add	r0, r0, r1
    ldr	r1, .L_data_33
    ldrh	r2, [r0, #0]
    and	r1, r2
    movs	r3, #192
    lsl	r3, r3, #1
    b	.L_loc_46
.L_data_31:
    .word Duelist
.L_data_32:
    .word 0x00005632
.L_data_33:
    .word 0xFFFF807F
.L_data_34:
    .word UnkRam_02020C20
.L_loc_24:
    movs	r2, #98
    cmp	r7, #0
    beq	.L_loc_25
    ldr	r2, .L_data_35
.L_loc_25:
    ldr	r0, .L_data_36
    ldr	r1, [r0, #0]
    lsl	r1, r1, #11
    lsr	r1, r1, #24
    add	r0, r2, #0
    bl	QueueActionParam
    ldr	r2, .L_data_37
    ldr	r4, .L_data_38
    add	r3, r2, r4
    ldr	r0, [r3, #0]
    ldr	r1, .L_data_39
    and	r0, r1
    movs	r1, #128
    lsl	r1, r1, #8
    orr	r0, r1
    str	r0, [r3, #0]
    ldr	r0, .L_data_40
    add	r2, r2, r0
    ldr	r0, .L_data_41
    ldrh	r1, [r2, #0]
    and	r0, r1
    b	.L_loc_51
    .hword 0x0000
.L_data_35:
    .word 0x00008062
.L_data_36:
    .word UnkRam_02020C20
.L_data_37:
    .word Duelist
.L_data_38:
    .word 0x00005630
.L_data_39:
    .word 0xFF807FFF
.L_data_40:
    .word 0x00005632
.L_data_41:
    .word 0xFFFF807F
.L_loc_26:
    ldr	r0, .L_data_42
    bl	AskQuestion
    ldr	r2, .L_data_43
    ldr	r3, .L_data_44
    add	r2, r2, r3
    ldrh	r3, [r2, #0]
    lsl	r1, r3, #17
    lsr	r1, r1, #24
    add	r1, #1
    movs	r0, #255
    and	r1, r0
    lsl	r1, r1, #7
    ldr	r0, .L_data_45
    and	r0, r3
    b	.L_loc_50
.L_data_42:
    .word str_it_s_the_damage_step + 0x18
.L_data_43:
    .word Duelist
.L_data_44:
    .word 0x00005632
.L_data_45:
    .word 0xFFFF807F
.L_loc_27:
    movs	r0, #240
    lsl	r0, r0, #16
    bl	F_08009094
    cmp	r0, #0
    beq	.L_loc_30
    ldr	r4, .L_data_46
    mov	r8, r4
    ldr	r0, .L_data_47
    add	r0, r8
    ldrb	r5, [r0, #0]
    ldr	r6, .L_data_48
    ldr	r0, [r6, #0]
    lsl	r0, r0, #11
    lsr	r0, r0, #24
    add	r1, r5, #0
    bl	F_080201A8
    cmp	r0, #0
    beq	.L_loc_29
    movs	r0, #1
    bl	PlaySfx
    movs	r4, #255
    lsl	r1, r5, #5
    ldr	r0, .L_data_49
    ldrh	r2, [r6, #2]
    and	r0, r2
    orr	r0, r1
    strh	r0, [r6, #2]
    ldr	r3, .L_data_50
    add	r3, r8
    ldrh	r2, [r3, #0]
    lsl	r0, r2, #17
    lsr	r0, r0, #24
    add	r0, #1
    and	r0, r4
    lsl	r0, r0, #7
    ldr	r1, .L_data_51
    and	r1, r2
    orr	r1, r0
    strh	r1, [r3, #0]
.L_loc_28:
    movs	r0, #0
    b	.L_loc_53
.L_data_46:
    .word Duelist
.L_data_47:
    .word 0x00005668
.L_data_48:
    .word UnkRam_02020C20
.L_data_49:
    .word 0xFFFFE01F
.L_data_50:
    .word 0x00005632
.L_data_51:
    .word 0xFFFF807F
.L_loc_29:
    movs	r0, #3
    bl	PlaySfx
.L_loc_30:
    ldr	r1, .L_data_52
    movs	r3, #164
    lsl	r3, r3, #1
    add	r1, r1, r3
    movs	r0, #2
    ldrh	r1, [r1, #0]
    and	r0, r1
    cmp	r0, #0
    beq	.L_loc_28
    ldr	r1, .L_data_53
    movs	r0, #4
    ldrb	r4, [r1, #0]
    and	r0, r4
    cmp	r0, #0
    beq	.L_loc_31
    movs	r0, #2
    bl	PlaySfx
    ldr	r2, .L_data_54
    ldr	r0, .L_data_55
    add	r3, r2, r0
    ldr	r0, .L_data_56
    ldrh	r1, [r3, #0]
    and	r0, r1
    movs	r4, #192
    lsl	r4, r4, #1
    add	r1, r4, #0
    orr	r0, r1
    strh	r0, [r3, #0]
    ldr	r0, .L_data_57
    add	r2, r2, r0
    ldr	r0, [r2, #0]
    ldr	r1, .L_data_58
    and	r0, r1
    movs	r1, #192
    lsl	r1, r1, #10
    b	.L_loc_33
.L_data_52:
    .word SysState
.L_data_53:
    .word UnkRam_02020C20
.L_data_54:
    .word Duelist
.L_data_55:
    .word 0x00005632
.L_data_56:
    .word 0xFFFF807F
.L_data_57:
    .word 0x00005630
.L_data_58:
    .word 0xFF807FFF
.L_loc_31:
    movs	r0, #3
    cmp	r7, #0
    beq	.L_loc_32
    ldr	r0, .L_data_59
.L_loc_32:
    ldr	r1, [r1, #0]
    lsl	r1, r1, #11
    lsr	r1, r1, #24
    bl	QueueActionParam
    movs	r0, #2
    bl	PlaySfx
    ldr	r2, .L_data_60
    ldr	r3, .L_data_61
    add	r1, r2, r3
    ldr	r0, .L_data_62
    ldrh	r4, [r1, #0]
    and	r0, r4
    strh	r0, [r1, #0]
    ldr	r0, .L_data_63
    add	r2, r2, r0
    ldr	r0, [r2, #0]
    ldr	r1, .L_data_64
    and	r0, r1
    movs	r1, #128
    lsl	r1, r1, #8
.L_loc_33:
    orr	r0, r1
    str	r0, [r2, #0]
    b	.L_loc_28
    .hword 0x0000
.L_data_59:
    .word 0x00008003
.L_data_60:
    .word Duelist
.L_data_61:
    .word 0x00005632
.L_data_62:
    .word 0xFFFF807F
.L_data_63:
    .word 0x00005630
.L_data_64:
    .word 0xFF807FFF
.L_loc_34:
    movs	r0, #1
    ldrb	r1, [r6, #0]
    and	r0, r1
    cmp	r0, #0
    bne	.L_loc_36
    movs	r0, #1
    cmp	r7, #0
    beq	.L_loc_35
    ldr	r0, .L_data_65
.L_loc_35:
    ldrh	r2, [r6, #2]
    lsl	r1, r2, #19
    lsr	r1, r1, #24
    movs	r2, #1
    bl	QueueActionParams
    cmp	r7, #0
    beq	.L_loc_36
    ldr	r3, .L_data_66
    ldrh	r4, [r6, #2]
    lsl	r2, r4, #19
    lsr	r1, r2, #24
    movs	r0, #127
    and	r0, r1
    lsl	r1, r0, #2
    add	r1, r1, r0
    lsl	r1, r1, #4
    lsr	r2, r2, #24
    movs	r0, #128
    and	r0, r2
    lsl	r0, r0, #16
    lsr	r0, r0, #23
    ldr	r2, .L_data_67
    mul	r0, r2
    add	r1, r1, r0
    add	r1, r1, r3
    add	r1, #51
    ldrb	r1, [r1, #0]
    lsl	r0, r1, #27
    cmp	r0, #0
    bge	.L_loc_36
    ldr	r0, .L_data_68
    movs	r1, #130
    lsl	r1, r1, #2
    add	r0, r0, r1
    ldrh	r0, [r0, #0]
    lsl	r4, r0, #22
    lsr	r4, r4, #26
    ldr	r0, [r6, #0]
    lsl	r0, r0, #11
    lsr	r0, r0, #24
    bl	GetCardName
    add	r5, r0, #0
    ldrh	r6, [r6, #2]
    lsl	r0, r6, #19
    lsr	r0, r0, #24
    bl	GetCardName
    add	r3, r0, #0
    add	r0, r4, #0
    movs	r1, #10
    add	r2, r5, #0
    bl	ShowEffectActivationDialogue
.L_loc_36:
    ldr	r2, .L_data_66
    ldr	r3, .L_data_69
    add	r2, r2, r3
    ldrh	r3, [r2, #0]
    lsl	r1, r3, #17
    lsr	r1, r1, #24
    add	r1, #1
    movs	r0, #255
    and	r1, r0
    lsl	r1, r1, #7
    ldr	r0, .L_data_70
    and	r0, r3
    b	.L_loc_50
    .hword 0x0000
.L_data_65:
    .word 0x00008001
.L_data_66:
    .word Duelist
.L_data_67:
    .word DUELIST_SIZE
.L_data_68:
    .word SysState
.L_data_69:
    .word 0x00005632
.L_data_70:
    .word 0xFFFF807F
.L_loc_37:
    movs	r0, #96
    cmp	r7, #0
    beq	.L_loc_38
    ldr	r0, .L_data_71
.L_loc_38:
    ldr	r1, [r6, #0]
    lsl	r1, r1, #11
    lsr	r1, r1, #24
    ldrh	r6, [r6, #2]
    lsl	r2, r6, #19
    lsr	r2, r2, #24
    bl	QueueActionParams
    b	.L_loc_52
    .hword 0x0000   @ pad
.L_data_71:
    .word 0x00008060
.L_loc_39:
    cmp	r7, #0
    beq	.L_loc_40
    ldr	r0, .L_data_72
    ldr	r1, .L_data_73
    add	r0, r0, r1
    movs	r1, #1
    strh	r1, [r0, #0]
    b	.L_loc_41
.L_data_72:
    .word PromptState
.L_data_73:
    .word PromptState_answer
.L_loc_40:
    ldr	r1, .L_data_74
    movs	r2, #1
    add	r0, r2, #0
    ldrb	r1, [r1, #0]
    and	r0, r1
    cmp	r0, #0
    beq	.L_loc_42
    ldr	r0, .L_data_75
    ldr	r3, .L_data_76
    add	r0, r0, r3
    ldrh	r0, [r0, #0]
    cmp	r0, #80
    bne	.L_loc_42
    ldr	r0, .L_data_77
    ldr	r1, .L_data_78
    add	r0, r0, r1
    strh	r2, [r0, #0]
.L_loc_41:
    ldr	r2, .L_data_79
    add	r3, r4, r2
    ldrh	r2, [r3, #0]
    lsl	r1, r2, #17
    lsr	r1, r1, #24
    add	r1, #1
    movs	r0, #255
    and	r1, r0
    lsl	r1, r1, #7
    ldr	r0, .L_data_80
    and	r0, r2
    orr	r0, r1
    strh	r0, [r3, #0]
    b	.L_loc_28
    .hword 0x0000
.L_data_74:
    .word UnkRam_02019EE0
.L_data_75:
    .word SysState
.L_data_76:
    .word SysState_unk_20A
.L_data_77:
    .word PromptState
.L_data_78:
    .word PromptState_answer
.L_data_79:
    .word 0x00005632
.L_data_80:
    .word 0xFFFF807F
.L_loc_42:
    ldr	r0, .L_data_81
    bl	AskYesOrNoQuestion
    ldr	r2, .L_data_82
    ldr	r3, .L_data_83
    add	r2, r2, r3
    ldrh	r3, [r2, #0]
    lsl	r1, r3, #17
    lsr	r1, r1, #24
    add	r1, #1
    movs	r0, #255
    and	r1, r0
    lsl	r1, r1, #7
    ldr	r0, .L_data_84
    and	r0, r3
    b	.L_loc_50
.L_data_81:
    .word 0x0949C330
.L_data_82:
    .word Duelist
.L_data_83:
    .word 0x00005632
.L_data_84:
    .word 0xFFFF807F
.L_loc_43:
    ldr	r0, .L_data_85
    ldr	r1, .L_data_86
    add	r0, r0, r1
    ldrh	r0, [r0, #0]
    cmp	r0, #0
    beq	.L_loc_45
    movs	r0, #1
    ldrb	r2, [r6, #0]
    orr	r0, r2
    strb	r0, [r6, #0]
    movs	r0, #97
    cmp	r7, #0
    beq	.L_loc_44
    ldr	r0, .L_data_87
.L_loc_44:
    ldr	r1, [r6, #0]
    lsl	r1, r1, #11
    lsr	r1, r1, #24
    b	.L_loc_9
.L_data_85:
    .word PromptState
.L_data_86:
    .word PromptState_answer
.L_data_87:
    .word 0x00008061
.L_loc_45:
    ldr	r3, .L_data_88
    add	r0, r4, r3
    ldr	r1, .L_data_89
    ldrh	r4, [r0, #0]
    and	r1, r4
    movs	r3, #128
    lsl	r3, r3, #1
.L_loc_46:
    add	r2, r3, #0
.L_loc_47:
    orr	r1, r2
    strh	r1, [r0, #0]
    b	.L_loc_28
    .hword 0x0000
.L_data_88:
    .word 0x00005632
.L_data_89:
    .word 0xFFFF807F
.L_loc_48:
    movs	r0, #1
    sub	r0, r0, r7
    movs	r1, #24
    movs	r2, #0
    movs	r3, #0
    bl	SetTargetSelectRequest
    ldr	r2, .L_data_90
    ldr	r4, .L_data_91
    add	r2, r2, r4
    ldrh	r3, [r2, #0]
    lsl	r1, r3, #17
    lsr	r1, r1, #24
    add	r1, #1
    movs	r0, #255
    and	r1, r0
    lsl	r1, r1, #7
    ldr	r0, .L_data_92
    and	r0, r3
    b	.L_loc_50
.L_data_90:
    .word Duelist
.L_data_91:
    .word 0x00005632
.L_data_92:
    .word 0xFFFF807F
.L_loc_49:
    ldr	r1, .L_data_93
    add	r0, r4, r1
    ldrb	r0, [r0, #0]
    lsl	r1, r0, #5
    ldr	r0, .L_data_94
    ldrh	r2, [r6, #2]
    and	r0, r2
    orr	r0, r1
    strh	r0, [r6, #2]
    ldr	r3, .L_data_95
    add	r2, r4, r3
    ldr	r0, .L_data_96
    ldrh	r4, [r2, #0]
    and	r0, r4
    movs	r3, #192
    lsl	r3, r3, #1
    add	r1, r3, #0
.L_loc_50:
    orr	r0, r1
.L_loc_51:
    strh	r0, [r2, #0]
    b	.L_loc_28
.L_data_93:
    .word 0x00005656
.L_data_94:
    .word 0xFFFFE01F
.L_data_95:
    .word 0x00005632
.L_data_96:
    .word 0xFFFF807F
.L_loc_52:
    movs	r0, #1
.L_loc_53:
    pop	{r3, r4, r5}
    mov	r8, r3
    mov	r9, r4
    mov	sl, r5
    pop	{r4, r5, r6, r7}
    pop	{r1}
    bx	r1
