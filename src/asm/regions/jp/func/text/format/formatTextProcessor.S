.file "formatTextProcessor.S"
.thumb
.balign 4
FormatTextProcessor:
    push	{r4, r5, r6, r7, lr}
    mov	r7, sl
    mov	r6, r9
    mov	r5, r8
    push	{r5, r6, r7}
    sub	sp, #52
    ldr	r0, .L_data_1
    movs	r1, #228
    lsl	r1, r1, #1
    add	r0, r0, r1
    ldr	r0, [r0, #0]
    mov	r8, r0
    movs	r2, #0
    str	r2, [sp, #40]
    cmp	r0, #0
    bne	.L_loc_2
    bl	F_080BCB70
.L_loc_2:
    mov	r7, r8
    add	r7, #68
    movs	r1, #128
    lsl	r1, r1, #1
    add	r0, r7, #0
    bl	CallsFastClearMemory
    mov	r3, r8
    ldr	r6, [r3, #64]
    ldrh	r0, [r3, #60]
    add	r5, sp, #36
    strh	r0, [r5, #0]
    mov	r4, r8
    add	r4, #28
    add	r0, sp, #4
    add	r1, r4, #0
    movs	r2, #32
    bl	F_080E1CBC
    str	r7, [sp, #48]
    mov	r9, r5
    mov	sl, r4
    b	.L_loc_24
    .hword 0x0000   @ pad
.L_data_1:
    .word SysState
.L_loc_3:
    add	r0, r6, #0
    bl	GetFormatCodeArgLength
    add	r5, r0, #0
    cmp	r5, #0
    bne	.L_loc_6
    ldrb	r1, [r6, #0]
    movs	r0, #0
    ldrsb	r0, [r6, r0]
    cmp	r0, #0
    bge	.L_loc_4
    strb	r1, [r7, #0]
    add	r6, #1
    add	r7, #1
    ldrb	r0, [r6, #0]
    strb	r0, [r7, #0]
    b	.L_loc_5
.L_loc_4:
    strb	r1, [r7, #0]
.L_loc_5:
    add	r6, #1
    add	r7, #1
    b	.L_loc_24
.L_loc_6:
    add	r2, r6, #1
    ldrb	r0, [r6, #1]
    sub	r0, #35
    cmp	r0, #86
    bls	.L_loc_7
    b	.L_loc_23
.L_loc_7:
    lsl	r0, r0, #2
    ldr	r1, .L_data_2
    add	r0, r0, r1
    ldr	r0, [r0, #0]
    mov	pc, r0
.L_data_2:
    .word .L_data_3
.L_data_3:
    .word .L_loc_8
    .word .L_loc_8
    .word .L_loc_23
    .word .L_loc_23
    .word .L_loc_23
    .word .L_loc_23
    .word .L_loc_23
    .word .L_loc_23
    .word .L_loc_23
    .word .L_loc_23
    .word .L_loc_23
    .word .L_loc_23
    .word .L_loc_23
    .word .L_loc_23
    .word .L_loc_23
    .word .L_loc_23
    .word .L_loc_23
    .word .L_loc_23
    .word .L_loc_23
    .word .L_loc_23
    .word .L_loc_23
    .word .L_loc_23
    .word .L_loc_23
    .word .L_loc_23
    .word .L_loc_23
    .word .L_loc_23
    .word .L_loc_23
    .word .L_loc_23
    .word .L_loc_23
    .word .L_loc_23
    .word .L_loc_23
    .word .L_loc_23
    .word .L_loc_23
    .word .L_loc_23
    .word .L_loc_23
    .word .L_loc_23
    .word .L_loc_23
    .word .L_loc_23
    .word .L_loc_23
    .word .L_loc_23
    .word .L_loc_23
    .word .L_loc_16
    .word .L_loc_23
    .word .L_loc_23
    .word .L_loc_23
    .word .L_loc_12
    .word .L_loc_23
    .word .L_loc_23
    .word .L_loc_14
    .word .L_loc_23
    .word .L_loc_23
    .word .L_loc_23
    .word .L_loc_23
    .word .L_loc_23
    .word .L_loc_19
    .word .L_loc_23
    .word .L_loc_23
    .word .L_loc_23
    .word .L_loc_23
    .word .L_loc_23
    .word .L_loc_23
    .word .L_loc_23
    .word .L_loc_23
    .word .L_loc_23
    .word .L_loc_9
    .word .L_loc_23
    .word .L_loc_23
    .word .L_loc_23
    .word .L_loc_23
    .word .L_loc_23
    .word .L_loc_23
    .word .L_loc_23
    .word .L_loc_23
    .word .L_loc_17
    .word .L_loc_15
    .word .L_loc_23
    .word .L_loc_23
    .word .L_loc_11
    .word .L_loc_23
    .word .L_loc_23
    .word .L_loc_13
    .word .L_loc_22
    .word .L_loc_23
    .word .L_loc_23
    .word .L_loc_23
    .word .L_loc_23
    .word .L_loc_20
.L_loc_8:
    ldrb	r0, [r2, #0]
    strb	r0, [r7, #0]
    add	r7, #1
    b	.L_loc_23
.L_loc_9:
    add	r0, r2, #1
    sub	r1, r5, #2
    bl	ParseDecimalDigits
    lsl	r0, r0, #16
    lsr	r0, r0, #16
    bl	CardIdToNumber
    lsl	r0, r0, #16
    lsr	r4, r0, #16
    add	r6, r6, r5
    add	r0, r6, #0
    add	r1, sp, #4
    mov	r2, r9
    bl	PushFormatStack
    ldr	r1, .L_data_4
    movs	r0, #1
    ldrb	r1, [r1, #1]
    and	r0, r1
    cmp	r0, #0
    beq	.L_loc_10
    ldr	r1, .L_data_5
    lsl	r0, r4, #2
    add	r0, r0, r1
    ldr	r1, [r0, #0]
    ldr	r0, .L_data_6
    add	r6, r1, r0
    b	.L_loc_24
    .hword 0x0000
.L_data_4:
    .word SaveData
.L_data_5:
    .word card_name_offsets_jp
.L_data_6:
    .word card_names_jp
.L_loc_10:
    ldr	r1, .L_data_7
    lsl	r0, r4, #2
    add	r0, r0, r1
    ldr	r1, [r0, #0]
    ldr	r0, .L_data_8
    add	r6, r1, r0
    b	.L_loc_24
    .hword 0x0000
.L_data_7:
    .word card_name_offsets
.L_data_8:
    .word card_names
.L_loc_11:
    add	r0, r2, #1
    sub	r1, r5, #2
    bl	ParseDecimalDigits
    add	r4, r0, #0
    add	r6, r6, r5
    add	r0, r6, #0
    add	r1, sp, #4
    mov	r2, r9
    bl	PushFormatStack
    add	r0, r4, #0
    bl	LoadDuelistShortName
    add	r6, r0, #0
    b	.L_loc_24
.L_loc_12:
    add	r0, r2, #1
    sub	r1, r5, #2
    bl	ParseDecimalDigits
    add	r4, r0, #0
    add	r6, r6, r5
    add	r0, r6, #0
    add	r1, sp, #4
    mov	r2, r9
    bl	PushFormatStack
    add	r0, r4, #0
    bl	LoadDuelistFullName
    add	r6, r0, #0
    b	.L_loc_24
.L_loc_13:
    add	r0, r2, #1
    sub	r1, r5, #2
    bl	ParseDecimalDigits
    add	r4, r0, #0
    add	r6, r6, r5
    add	r0, r6, #0
    add	r1, sp, #4
    mov	r2, r9
    bl	PushFormatStack
    add	r0, r4, #0
    bl	LoadPlaceName
    add	r6, r0, #0
    b	.L_loc_24
.L_loc_14:
    add	r0, r2, #1
    sub	r1, r5, #2
    bl	ParseDecimalDigits
    add	r4, r0, #0
    add	r6, r6, r5
    add	r0, r6, #0
    add	r1, sp, #4
    mov	r2, r9
    bl	PushFormatStack
    add	r0, r4, #0
    bl	LoadAreaName
    add	r6, r0, #0
    b	.L_loc_24
.L_loc_15:
    add	r0, r2, #1
    sub	r1, r5, #2
    bl	ParseDecimalDigits
    add	r4, r0, #0
    add	r6, r6, r5
    add	r0, r6, #0
    add	r1, sp, #4
    mov	r2, r9
    bl	PushFormatStack
    add	r0, r4, #0
    bl	GameUiStringById
    add	r6, r0, #0
    b	.L_loc_24
.L_loc_16:
    add	r6, r6, r5
    add	r0, r6, #0
    add	r1, sp, #4
    mov	r2, r9
    bl	PushFormatStack
    ldr	r0, .L_data_9
    ldr	r4, .L_data_10
    add	r0, r0, r4
    ldrb	r0, [r0, #0]
    lsl	r0, r0, #26
    lsr	r0, r0, #28
    b	.L_loc_18
    .hword 0x0000
.L_data_9:
    .word SaveData
.L_data_10:
    .word SaveData_dorm
.L_loc_17:
    add	r0, r2, #1
    sub	r1, r5, #2
    bl	ParseDecimalDigits
    add	r4, r0, #0
    add	r6, r6, r5
    add	r0, r6, #0
    add	r1, sp, #4
    mov	r2, r9
    bl	PushFormatStack
    add	r0, r4, #0
.L_loc_18:
    bl	GetRankTitle
    add	r6, r0, #0
    b	.L_loc_24
.L_loc_19:
    add	r6, r6, r5
    add	r0, r6, #0
    add	r1, sp, #4
    mov	r2, r9
    bl	PushFormatStack
    ldr	r0, .L_data_11
    ldr	r6, .L_data_12
    add	r0, r0, r6
    ldrb	r0, [r0, #0]
    lsl	r0, r0, #30
    lsr	r0, r0, #30
    b	.L_loc_21
    .hword 0x0000
.L_data_11:
    .word SaveData
.L_data_12:
    .word SaveData_dorm
.L_loc_20:
    add	r0, r2, #1
    sub	r1, r5, #2
    bl	ParseDecimalDigits
    add	r4, r0, #0
    add	r6, r6, r5
    add	r0, r6, #0
    add	r1, sp, #4
    mov	r2, r9
    bl	PushFormatStack
    add	r0, r4, #0
.L_loc_21:
    bl	GetDormText
    add	r6, r0, #0
    b	.L_loc_24
.L_loc_22:
    add	r6, r6, r5
    add	r0, r6, #0
    add	r1, sp, #4
    mov	r2, r9
    bl	PushFormatStack
    ldr	r0, .L_data_13
    ldr	r6, [r0, #0]
    b	.L_loc_24
    .hword 0x0000   @ pad
.L_data_13:
    .word D_097F0D94
.L_loc_23:
    add	r6, r6, r5
.L_loc_24:
    ldrb	r0, [r6, #0]
    cmp	r0, #0
    bne	.L_loc_25
    add	r0, sp, #4
    mov	r1, r9
    bl	PopFormatStack
    add	r6, r0, #0
    cmp	r6, #0
    beq	.L_loc_26
.L_loc_25:
    add	r0, r6, #0
    bl	HandleHashFormatCodes
    cmp	r0, #0
    bne	.L_loc_26
    mov	r1, r8
    ldr	r0, [r1, #52]
    cmp	r0, #0
    bne	.L_loc_26
    b	.L_loc_3
.L_loc_26:
    ldr	r0, .L_data_14
    ldrh	r0, [r0, #0]
    lsr	r0, r0, #8
    cmp	r0, #74
    beq	.L_loc_29
    ldr	r7, [sp, #48]
    add	r2, r7, #0
    ldrb	r2, [r2, #0]
    cmp	r2, #32
    bne	.L_loc_28
.L_loc_27:
    add	r7, #1
    ldr	r3, [sp, #40]
    add	r3, #1
    str	r3, [sp, #40]
    ldrb	r4, [r7, #0]
    cmp	r4, #32
    beq	.L_loc_27
.L_loc_28:
    ldr	r6, [sp, #40]
    cmp	r6, #0
    beq	.L_loc_30
    movs	r2, #128
    lsl	r2, r2, #1
    sub	r2, r2, r6
    ldr	r0, [sp, #48]
    add	r1, r7, #0
    bl	StrCopy
    b	.L_loc_30
    .hword 0x0000   @ pad
.L_data_14:
    .word rom_game_code + 0x2
.L_loc_29:
    movs	r0, #0
    str	r0, [sp, #40]
.L_loc_30:
    mov	r1, r8
    ldrb	r0, [r1, #18]
    sub	r0, #2
    movs	r1, #2
    movs	r2, #1
    movs	r3, #2
    bl	F_080DF004
    ldr	r5, .L_data_15
    movs	r0, #1
    ldrb	r2, [r5, #16]
    orr	r0, r2
    strb	r0, [r5, #16]
    movs	r1, #3
    neg	r1, r1
    ldrb	r3, [r5, #8]
    and	r1, r3
    movs	r0, #2
    orr	r1, r0
    strb	r1, [r5, #8]
    movs	r0, #125
    neg	r0, r0
    ldrb	r4, [r5, #15]
    and	r0, r4
    movs	r2, #8
    orr	r0, r2
    strb	r0, [r5, #15]
    ldr	r2, .L_data_16
    lsl	r0, r1, #30
    lsr	r0, r0, #31
    lsl	r0, r0, #2
    lsl	r1, r1, #31
    lsr	r1, r1, #31
    lsl	r1, r1, #3
    add	r0, r0, r1
    add	r0, r0, r2
    ldr	r0, [r0, #0]
    str	r0, [r5, #4]
    ldrh	r2, [r5, #10]
    lsl	r1, r2, #20
    lsr	r1, r1, #22
    sub	r1, #9
    ldr	r0, .L_data_17
    add	r6, r0, #0
    and	r1, r6
    lsl	r1, r1, #2
    ldr	r4, .L_data_18
    add	r0, r4, #0
    and	r0, r2
    orr	r0, r1
    strh	r0, [r5, #10]
    movs	r0, #162
    lsl	r0, r0, #1
    add	r0, r8
    movs	r2, #128
    lsl	r2, r2, #1
    ldrb	r0, [r0, #0]
    orr	r2, r0
    movs	r1, #1
    str	r1, [sp, #0]
    movs	r0, #0
    movs	r1, #2
    ldr	r3, [sp, #48]
    bl	F_080E00C4
    lsl	r0, r0, #16
    lsr	r0, r0, #16
    str	r0, [sp, #44]
    ldrh	r1, [r5, #10]
    lsl	r0, r1, #20
    lsr	r0, r0, #22
    add	r0, #9
    and	r0, r6
    lsl	r0, r0, #2
    and	r4, r1
    orr	r4, r0
    strh	r4, [r5, #10]
    ldr	r0, [sp, #44]
    add	r0, #7
    lsr	r0, r0, #3
    movs	r2, #163
    lsl	r2, r2, #1
    add	r2, r8
    strh	r0, [r2, #0]
    mov	r3, r8
    ldrb	r1, [r3, #18]
    sub	r1, #2
    cmp	r0, #0
    beq	.L_loc_31
    cmp	r0, r1
    blt	.L_loc_32
    b	.L_loc_33
.L_data_15:
    .word TextState
.L_data_16:
    .word font_desc_glyphs
.L_data_17:
    .word TextState_unk_8_0_MASK
.L_data_18:
    .word 0xFFFFF003
.L_loc_31:
    cmp	r1, #0
    ble	.L_loc_33
.L_loc_32:
    movs	r0, #163
    lsl	r0, r0, #1
    add	r0, r8
    ldrh	r1, [r0, #0]
    b	.L_loc_34
.L_loc_33:
    mov	r4, r8
    ldrb	r1, [r4, #18]
    sub	r1, #2
.L_loc_34:
    movs	r0, #163
    lsl	r0, r0, #1
    add	r0, r8
    strh	r1, [r0, #0]
    mov	r6, r8
    ldrb	r0, [r6, #18]
    sub	r0, #2
    movs	r1, #2
    movs	r2, #0
    movs	r3, #2
    bl	F_080DF004
    ldr	r2, .L_data_19
    movs	r1, #1
    ldrb	r0, [r2, #16]
    orr	r0, r1
    strb	r0, [r2, #16]
    movs	r0, #1
    and	r0, r1
    lsl	r0, r0, #1
    movs	r1, #3
    neg	r1, r1
    ldrb	r3, [r2, #8]
    and	r1, r3
    orr	r1, r0
    strb	r1, [r2, #8]
    movs	r4, #2
    lsl	r3, r4, #2
    movs	r0, #125
    neg	r0, r0
    ldrb	r6, [r2, #15]
    and	r0, r6
    orr	r0, r3
    strb	r0, [r2, #15]
    ldr	r3, .L_data_20
    lsl	r0, r1, #30
    lsr	r0, r0, #31
    lsl	r0, r0, #2
    lsl	r1, r1, #31
    lsr	r1, r1, #31
    lsl	r1, r1, #3
    add	r0, r0, r1
    add	r0, r0, r3
    ldr	r0, [r0, #0]
    str	r0, [r2, #4]
    movs	r0, #0
    mov	r9, r0
    ldr	r1, [sp, #44]
    cmp	r9, r1
    bcc	.L_loc_35
    b	.L_loc_85
.L_loc_35:
    mov	r2, r8
    ldr	r0, [r2, #64]
    ldrb	r0, [r0, #0]
    cmp	r0, #0
    bne	.L_loc_37
    mov	r1, r8
    add	r1, #60
    mov	r0, sl
    bl	PopFormatStack
    mov	r3, r8
    str	r0, [r3, #64]
    movs	r2, #204
    lsl	r2, r2, #1
    add	r2, r8
    movs	r0, #32
    ldrb	r4, [r2, #0]
    and	r0, r4
    cmp	r0, #0
    beq	.L_loc_36
    movs	r1, #162
    lsl	r1, r1, #1
    add	r1, r8
    movs	r0, #1
    strh	r0, [r1, #0]
    sub	r0, #34
    ldrb	r6, [r2, #0]
    and	r0, r6
    strb	r0, [r2, #0]
.L_loc_36:
    mov	r1, r8
    ldr	r0, [r1, #64]
    cmp	r0, #0
    bne	.L_loc_37
    b	.L_loc_85
.L_loc_37:
    mov	r2, r8
    ldr	r0, [r2, #64]
    bl	GetFormatCodeArgLength
    add	r7, r0, #0
    cmp	r7, #0
    bne	.L_loc_41
    mov	r3, r8
    ldr	r0, [r3, #64]
    ldrb	r4, [r0, #0]
    lsl	r1, r4, #24
    cmp	r1, #0
    bge	.L_loc_38
    lsl	r5, r4, #8
    ldrb	r0, [r0, #1]
    orr	r5, r0
    mov	r1, r9
    add	r1, #1
    movs	r2, #2
    add	r2, #1
    movs	r6, #162
    lsl	r6, r6, #1
    add	r6, r8
    ldrb	r3, [r6, #0]
    add	r3, #8
    lsl	r3, r3, #24
    lsr	r3, r3, #24
    movs	r0, #1
    lsl	r4, r0, #8
    orr	r3, r4
    add	r0, r5, #0
    bl	F_080DFB34
    ldrb	r6, [r6, #0]
    orr	r4, r6
    add	r0, r5, #0
    mov	r1, r9
    movs	r2, #2
    add	r3, r4, #0
    bl	F_080DFB34
    add	r0, r5, #0
    bl	F_080DE6C8
    add	r9, r0
    mov	r1, r8
    ldr	r0, [r1, #64]
    add	r0, #2
    str	r0, [r1, #64]
    b	.L_loc_84
    .hword 0x0000
.L_data_19:
    .word TextState
.L_data_20:
    .word font_desc_glyphs
.L_loc_38:
    ldr	r0, .L_data_21
    ldrh	r0, [r0, #0]
    lsr	r0, r0, #8
    cmp	r0, #74
    beq	.L_loc_39
    ldr	r2, [sp, #40]
    cmp	r2, #0
    beq	.L_loc_39
    lsr	r0, r1, #24
    cmp	r0, #32
    bne	.L_loc_39
    sub	r2, #1
    str	r2, [sp, #40]
    b	.L_loc_40
.L_data_21:
    .word rom_game_code + 0x2
.L_loc_39:
    mov	r3, r8
    ldr	r0, [r3, #64]
    ldrb	r0, [r0, #0]
    mov	r1, r9
    add	r1, #1
    movs	r2, #2
    add	r2, #1
    movs	r5, #162
    lsl	r5, r5, #1
    add	r5, r8
    ldrb	r3, [r5, #0]
    add	r3, #8
    lsl	r3, r3, #24
    lsr	r3, r3, #24
    movs	r6, #1
    lsl	r4, r6, #8
    orr	r3, r4
    bl	F_080DFB58
    mov	r1, r8
    ldr	r0, [r1, #64]
    ldrb	r0, [r0, #0]
    ldrb	r5, [r5, #0]
    orr	r4, r5
    mov	r1, r9
    movs	r2, #2
    add	r3, r4, #0
    bl	F_080DFB58
    mov	r2, r8
    ldr	r0, [r2, #64]
    ldrb	r0, [r0, #0]
    bl	F_080DE6B8
    add	r9, r0
.L_loc_40:
    mov	r3, r8
    ldr	r0, [r3, #64]
    add	r0, #1
    str	r0, [r3, #64]
    b	.L_loc_84
.L_loc_41:
    mov	r4, r8
    ldr	r0, [r4, #64]
    add	r6, r0, #1
    ldrb	r1, [r0, #1]
    sub	r1, #35
    add	r2, r0, #0
    cmp	r1, #86
    bls	.L_loc_42
    b	.L_loc_81
.L_loc_42:
    lsl	r0, r1, #2
    ldr	r1, .L_data_22
    add	r0, r0, r1
    ldr	r0, [r0, #0]
    mov	pc, r0
.L_data_22:
    .word .L_data_23
.L_data_23:
    .word .L_loc_43
    .word .L_loc_43
    .word .L_loc_81
    .word .L_loc_81
    .word .L_loc_81
    .word .L_loc_81
    .word .L_loc_81
    .word .L_loc_81
    .word .L_loc_81
    .word .L_loc_81
    .word .L_loc_81
    .word .L_loc_81
    .word .L_loc_81
    .word .L_loc_81
    .word .L_loc_81
    .word .L_loc_81
    .word .L_loc_81
    .word .L_loc_81
    .word .L_loc_81
    .word .L_loc_81
    .word .L_loc_81
    .word .L_loc_81
    .word .L_loc_81
    .word .L_loc_81
    .word .L_loc_81
    .word .L_loc_81
    .word .L_loc_81
    .word .L_loc_81
    .word .L_loc_81
    .word .L_loc_81
    .word .L_loc_81
    .word .L_loc_81
    .word .L_loc_77
    .word .L_loc_81
    .word .L_loc_81
    .word .L_loc_81
    .word .L_loc_81
    .word .L_loc_81
    .word .L_loc_81
    .word .L_loc_81
    .word .L_loc_81
    .word .L_loc_62
    .word .L_loc_81
    .word .L_loc_81
    .word .L_loc_81
    .word .L_loc_51
    .word .L_loc_81
    .word .L_loc_81
    .word .L_loc_57
    .word .L_loc_81
    .word .L_loc_81
    .word .L_loc_81
    .word .L_loc_81
    .word .L_loc_81
    .word .L_loc_68
    .word .L_loc_81
    .word .L_loc_81
    .word .L_loc_81
    .word .L_loc_81
    .word .L_loc_81
    .word .L_loc_81
    .word .L_loc_81
    .word .L_loc_81
    .word .L_loc_81
    .word .L_loc_44
    .word .L_loc_81
    .word .L_loc_81
    .word .L_loc_81
    .word .L_loc_81
    .word .L_loc_81
    .word .L_loc_81
    .word .L_loc_81
    .word .L_loc_81
    .word .L_loc_65
    .word .L_loc_61
    .word .L_loc_81
    .word .L_loc_81
    .word .L_loc_48
    .word .L_loc_81
    .word .L_loc_81
    .word .L_loc_54
    .word .L_loc_75
    .word .L_loc_81
    .word .L_loc_81
    .word .L_loc_81
    .word .L_loc_81
    .word .L_loc_71
.L_loc_43:
    ldrb	r0, [r6, #0]
    mov	r1, r9
    add	r1, #1
    movs	r2, #2
    add	r2, #1
    mov	ip, r2
    movs	r5, #162
    lsl	r5, r5, #1
    add	r5, r8
    ldrb	r3, [r5, #0]
    add	r3, #8
    lsl	r3, r3, #24
    lsr	r3, r3, #24
    movs	r2, #1
    lsl	r4, r2, #8
    orr	r3, r4
    mov	r2, ip
    bl	F_080DFB58
    ldrb	r0, [r6, #0]
    ldrb	r5, [r5, #0]
    orr	r4, r5
    mov	r1, r9
    movs	r2, #2
    add	r3, r4, #0
    bl	F_080DFB58
    ldrb	r0, [r6, #0]
    bl	F_080DE6B8
    add	r9, r0
    mov	r3, r8
    ldr	r0, [r3, #64]
    add	r0, r0, r7
    str	r0, [r3, #64]
    b	.L_loc_84
.L_loc_44:
    add	r0, r6, #1
    sub	r1, r7, #2
    bl	ParseDecimalDigits
    lsl	r0, r0, #16
    lsr	r0, r0, #16
    bl	CardIdToNumber
    lsl	r0, r0, #16
    lsr	r4, r0, #16
    mov	r6, r8
    ldr	r0, [r6, #64]
    add	r0, r0, r7
    str	r0, [r6, #64]
    mov	r2, r8
    add	r2, #60
    mov	r1, sl
    bl	PushFormatStack
    movs	r1, #162
    lsl	r1, r1, #1
    add	r1, r8
    ldrh	r0, [r1, #0]
    cmp	r0, #1
    bne	.L_loc_45
    movs	r0, #2
    strh	r0, [r1, #0]
    movs	r1, #204
    lsl	r1, r1, #1
    add	r1, r8
    movs	r0, #32
    ldrb	r2, [r1, #0]
    orr	r0, r2
    b	.L_loc_46
.L_loc_45:
    movs	r1, #204
    lsl	r1, r1, #1
    add	r1, r8
    movs	r0, #33
    neg	r0, r0
    ldrb	r3, [r1, #0]
    and	r0, r3
.L_loc_46:
    strb	r0, [r1, #0]
    ldr	r1, .L_data_24
    movs	r0, #1
    ldrb	r1, [r1, #1]
    and	r0, r1
    cmp	r0, #0
    beq	.L_loc_47
    ldr	r1, .L_data_25
    lsl	r0, r4, #2
    add	r0, r0, r1
    ldr	r0, [r0, #0]
    ldr	r1, .L_data_26
    add	r0, r0, r1
    b	.L_loc_60
    .hword 0x0000
.L_data_24:
    .word SaveData
.L_data_25:
    .word card_name_offsets_jp
.L_data_26:
    .word card_names_jp
.L_loc_47:
    ldr	r1, .L_data_27
    lsl	r0, r4, #2
    add	r0, r0, r1
    ldr	r0, [r0, #0]
    ldr	r1, .L_data_28
    add	r0, r0, r1
    b	.L_loc_82
    .hword 0x0000
.L_data_27:
    .word card_name_offsets
.L_data_28:
    .word card_names
.L_loc_48:
    add	r0, r6, #1
    sub	r1, r7, #2
    bl	ParseDecimalDigits
    add	r4, r0, #0
    mov	r1, r8
    ldr	r0, [r1, #64]
    add	r0, r0, r7
    str	r0, [r1, #64]
    mov	r2, r8
    add	r2, #60
    mov	r1, sl
    bl	PushFormatStack
    movs	r1, #162
    lsl	r1, r1, #1
    add	r1, r8
    ldrh	r2, [r1, #0]
    cmp	r2, #1
    bne	.L_loc_49
    movs	r0, #4
    strh	r0, [r1, #0]
    movs	r1, #204
    lsl	r1, r1, #1
    add	r1, r8
    movs	r0, #32
    ldrb	r3, [r1, #0]
    orr	r0, r3
    b	.L_loc_50
.L_loc_49:
    movs	r1, #204
    lsl	r1, r1, #1
    add	r1, r8
    movs	r0, #33
    neg	r0, r0
    ldrb	r6, [r1, #0]
    and	r0, r6
.L_loc_50:
    strb	r0, [r1, #0]
    add	r0, r4, #0
    bl	LoadDuelistShortName
    b	.L_loc_74
.L_loc_51:
    add	r0, r6, #1
    sub	r1, r7, #2
    bl	ParseDecimalDigits
    add	r4, r0, #0
    mov	r2, r8
    ldr	r0, [r2, #64]
    add	r0, r0, r7
    str	r0, [r2, #64]
    add	r2, #60
    mov	r1, sl
    bl	PushFormatStack
    movs	r1, #162
    lsl	r1, r1, #1
    add	r1, r8
    ldrh	r3, [r1, #0]
    cmp	r3, #1
    bne	.L_loc_52
    movs	r0, #4
    strh	r0, [r1, #0]
    movs	r1, #204
    lsl	r1, r1, #1
    add	r1, r8
    movs	r0, #32
    ldrb	r6, [r1, #0]
    orr	r0, r6
    b	.L_loc_53
.L_loc_52:
    movs	r1, #204
    lsl	r1, r1, #1
    add	r1, r8
    movs	r0, #33
    neg	r0, r0
    ldrb	r2, [r1, #0]
    and	r0, r2
.L_loc_53:
    strb	r0, [r1, #0]
    add	r0, r4, #0
    bl	LoadDuelistFullName
    b	.L_loc_76
.L_loc_54:
    add	r0, r6, #1
    sub	r1, r7, #2
    bl	ParseDecimalDigits
    add	r4, r0, #0
    mov	r6, r8
    ldr	r0, [r6, #64]
    add	r0, r0, r7
    str	r0, [r6, #64]
    mov	r2, r8
    add	r2, #60
    mov	r1, sl
    bl	PushFormatStack
    movs	r1, #162
    lsl	r1, r1, #1
    add	r1, r8
    ldrh	r0, [r1, #0]
    cmp	r0, #1
    bne	.L_loc_55
    movs	r0, #3
    strh	r0, [r1, #0]
    movs	r1, #204
    lsl	r1, r1, #1
    add	r1, r8
    movs	r0, #32
    ldrb	r2, [r1, #0]
    orr	r0, r2
    b	.L_loc_56
.L_loc_55:
    movs	r1, #204
    lsl	r1, r1, #1
    add	r1, r8
    movs	r0, #33
    neg	r0, r0
    ldrb	r3, [r1, #0]
    and	r0, r3
.L_loc_56:
    strb	r0, [r1, #0]
    add	r0, r4, #0
    bl	LoadPlaceName
    b	.L_loc_60
.L_loc_57:
    add	r0, r6, #1
    sub	r1, r7, #2
    bl	ParseDecimalDigits
    add	r4, r0, #0
    mov	r6, r8
    ldr	r0, [r6, #64]
    add	r0, r0, r7
    str	r0, [r6, #64]
    mov	r2, r8
    add	r2, #60
    mov	r1, sl
    bl	PushFormatStack
    movs	r1, #162
    lsl	r1, r1, #1
    add	r1, r8
    ldrh	r0, [r1, #0]
    cmp	r0, #1
    bne	.L_loc_58
    movs	r0, #3
    strh	r0, [r1, #0]
    movs	r1, #204
    lsl	r1, r1, #1
    add	r1, r8
    movs	r0, #32
    ldrb	r2, [r1, #0]
    orr	r0, r2
    b	.L_loc_59
.L_loc_58:
    movs	r1, #204
    lsl	r1, r1, #1
    add	r1, r8
    movs	r0, #33
    neg	r0, r0
    ldrb	r3, [r1, #0]
    and	r0, r3
.L_loc_59:
    strb	r0, [r1, #0]
    add	r0, r4, #0
    bl	LoadAreaName
.L_loc_60:
    mov	r4, r8
    str	r0, [r4, #64]
    b	.L_loc_84
.L_loc_61:
    add	r0, r6, #1
    sub	r1, r7, #2
    bl	ParseDecimalDigits
    add	r4, r0, #0
    mov	r6, r8
    ldr	r0, [r6, #64]
    add	r0, r0, r7
    str	r0, [r6, #64]
    mov	r2, r8
    add	r2, #60
    mov	r1, sl
    bl	PushFormatStack
    add	r0, r4, #0
    bl	GameUiStringById
    b	.L_loc_83
.L_loc_62:
    add	r0, r2, r7
    mov	r1, r8
    str	r0, [r1, #64]
    mov	r2, r8
    add	r2, #60
    mov	r1, sl
    bl	PushFormatStack
    movs	r1, #162
    lsl	r1, r1, #1
    add	r1, r8
    ldrh	r2, [r1, #0]
    cmp	r2, #1
    bne	.L_loc_63
    movs	r0, #3
    strh	r0, [r1, #0]
    movs	r1, #204
    lsl	r1, r1, #1
    add	r1, r8
    movs	r0, #32
    ldrb	r3, [r1, #0]
    orr	r0, r3
    b	.L_loc_64
.L_loc_63:
    movs	r1, #204
    lsl	r1, r1, #1
    add	r1, r8
    movs	r0, #33
    neg	r0, r0
    ldrb	r4, [r1, #0]
    and	r0, r4
.L_loc_64:
    strb	r0, [r1, #0]
    ldr	r0, .L_data_29
    ldr	r6, .L_data_30
    add	r0, r0, r6
    ldrb	r0, [r0, #0]
    lsl	r0, r0, #26
    lsr	r0, r0, #28
    bl	GetRankTitle
    b	.L_loc_74
    .hword 0x0000
.L_data_29:
    .word SaveData
.L_data_30:
    .word SaveData_dorm
.L_loc_65:
    add	r0, r6, #1
    sub	r1, r7, #2
    bl	ParseDecimalDigits
    add	r4, r0, #0
    mov	r2, r8
    ldr	r0, [r2, #64]
    add	r0, r0, r7
    str	r0, [r2, #64]
    add	r2, #60
    mov	r1, sl
    bl	PushFormatStack
    movs	r1, #162
    lsl	r1, r1, #1
    add	r1, r8
    ldrh	r3, [r1, #0]
    cmp	r3, #1
    bne	.L_loc_66
    movs	r0, #3
    strh	r0, [r1, #0]
    movs	r1, #204
    lsl	r1, r1, #1
    add	r1, r8
    movs	r0, #32
    ldrb	r6, [r1, #0]
    orr	r0, r6
    b	.L_loc_67
.L_loc_66:
    movs	r1, #204
    lsl	r1, r1, #1
    add	r1, r8
    movs	r0, #33
    neg	r0, r0
    ldrb	r2, [r1, #0]
    and	r0, r2
.L_loc_67:
    strb	r0, [r1, #0]
    add	r0, r4, #0
    bl	GetRankTitle
    b	.L_loc_76
.L_loc_68:
    add	r0, r2, r7
    mov	r4, r8
    str	r0, [r4, #64]
    mov	r2, r8
    add	r2, #60
    mov	r1, sl
    bl	PushFormatStack
    movs	r1, #162
    lsl	r1, r1, #1
    add	r1, r8
    ldrh	r6, [r1, #0]
    cmp	r6, #1
    bne	.L_loc_69
    movs	r0, #3
    strh	r0, [r1, #0]
    movs	r1, #204
    lsl	r1, r1, #1
    add	r1, r8
    movs	r0, #32
    ldrb	r2, [r1, #0]
    orr	r0, r2
    b	.L_loc_70
.L_loc_69:
    movs	r1, #204
    lsl	r1, r1, #1
    add	r1, r8
    movs	r0, #33
    neg	r0, r0
    ldrb	r3, [r1, #0]
    and	r0, r3
.L_loc_70:
    strb	r0, [r1, #0]
    ldr	r0, .L_data_31
    ldr	r4, .L_data_32
    add	r0, r0, r4
    ldrb	r0, [r0, #0]
    lsl	r0, r0, #30
    lsr	r0, r0, #30
    bl	GetDormText
    b	.L_loc_82
.L_data_31:
    .word SaveData
.L_data_32:
    .word SaveData_dorm
.L_loc_71:
    add	r0, r6, #1
    sub	r1, r7, #2
    bl	ParseDecimalDigits
    add	r4, r0, #0
    mov	r1, r8
    ldr	r0, [r1, #64]
    add	r0, r0, r7
    str	r0, [r1, #64]
    mov	r2, r8
    add	r2, #60
    mov	r1, sl
    bl	PushFormatStack
    movs	r1, #162
    lsl	r1, r1, #1
    add	r1, r8
    ldrh	r2, [r1, #0]
    cmp	r2, #1
    bne	.L_loc_72
    movs	r0, #3
    strh	r0, [r1, #0]
    movs	r1, #204
    lsl	r1, r1, #1
    add	r1, r8
    movs	r0, #32
    ldrb	r3, [r1, #0]
    orr	r0, r3
    b	.L_loc_73
.L_loc_72:
    movs	r1, #204
    lsl	r1, r1, #1
    add	r1, r8
    movs	r0, #33
    neg	r0, r0
    ldrb	r6, [r1, #0]
    and	r0, r6
.L_loc_73:
    strb	r0, [r1, #0]
    add	r0, r4, #0
    bl	GetDormText
.L_loc_74:
    mov	r1, r8
    str	r0, [r1, #64]
    b	.L_loc_84
.L_loc_75:
    add	r0, r2, r7
    mov	r2, r8
    str	r0, [r2, #64]
    add	r2, #60
    mov	r1, sl
    bl	PushFormatStack
    ldr	r0, .L_data_33
    ldr	r0, [r0, #0]
.L_loc_76:
    mov	r3, r8
    str	r0, [r3, #64]
    b	.L_loc_84
    .hword 0x0000   @ pad
.L_data_33:
    .word D_097F0D94
.L_loc_77:
    ldrb	r1, [r6, #1]
    sub	r1, #48
    movs	r2, #162
    lsl	r2, r2, #1
    add	r2, r8
    strh	r1, [r2, #0]
    lsl	r0, r1, #16
    lsr	r0, r0, #16
    cmp	r0, #1
    bls	.L_loc_78
    cmp	r1, #3
    bgt	.L_loc_79
.L_loc_78:
    cmp	r0, #1
    bcs	.L_loc_80
    movs	r1, #1
    b	.L_loc_80
.L_loc_79:
    movs	r1, #4
.L_loc_80:
    movs	r0, #162
    lsl	r0, r0, #1
    add	r0, r8
    strh	r1, [r0, #0]
    mov	r4, r8
    ldr	r0, [r4, #64]
    add	r0, r0, r7
    str	r0, [r4, #64]
    b	.L_loc_84
.L_loc_81:
    add	r0, r2, r7
.L_loc_82:
    mov	r6, r8
.L_loc_83:
    str	r0, [r6, #64]
.L_loc_84:
    ldr	r0, [sp, #44]
    cmp	r9, r0
    bcs	.L_loc_85
    b	.L_loc_35
.L_loc_85:
    bl	F_080BB860
    add	r5, r0, #0
    mov	r2, r8
    ldrb	r1, [r2, #18]
    sub	r1, #2
    movs	r0, #164
    lsl	r0, r0, #1
    add	r0, r8
    ldrh	r0, [r0, #0]
    mul	r0, r1
    lsl	r0, r0, #1
    ldrh	r3, [r2, #10]
    add	r0, r3, r0
    lsl	r0, r0, #5
    add	r5, r5, r0
    ldr	r0, [r2, #0]
    movs	r1, #6
    and	r0, r1
    neg	r4, r0
    orr	r4, r0
    lsr	r4, r4, #31
    bl	F_080BB860
    add	r1, r0, #0
    mov	r6, r8
    ldrh	r6, [r6, #12]
    add	r4, r6, r4
    lsl	r4, r4, #5
    add	r1, r1, r4
    add	r0, r5, #0
    movs	r2, #32
    bl	F_080E1CBC
    add	r0, r5, #0
    add	r0, #32
    mov	r1, r8
    ldrb	r1, [r1, #18]
    lsl	r2, r1, #6
    sub	r2, #160
    add	r1, r5, #0
    bl	F_080E1CBC
    add	r0, r5, #0
    movs	r1, #0
    bl	F_080E0BAC
