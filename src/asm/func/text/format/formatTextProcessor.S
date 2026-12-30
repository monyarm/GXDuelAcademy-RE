.file "formatTextProcessor.S"
.thumb
FormatTextProcessor:
    push	{r4, r5, r6, r7, lr}
    mov	r7, sl
    mov	r6, r9
    mov	r5, r8
    push	{r5, r6, r7}
    sub	sp, #52
    ldr	r0, =SysState
    movs	r1, #228
    lsl	r1, r1, #1
    add	r0, r0, r1
    ldr	r0, [r0, #0]
    mov	r8, r0
    movs	r2, #0
    str	r2, [sp, #40]
    cmp	r0, #0
    bne	.L_skip
    bl	.L_return_1
.L_skip:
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
    bl	CopyData
    str	r7, [sp, #48]
    mov	r9, r5
    mov	sl, r4
    b	.L_skip_2
    .ltorg
.L_loop:
    add	r0, r6, #0
    bl	GetFormatCodeArgLength
    add	r5, r0, #0
    cmp	r5, #0
    bne	.L_skip_3
    ldrb	r1, [r6, #0]
    movs	r0, #0
    ldrsb	r0, [r6, r0]
    cmp	r0, #0
    bge	.L_skip_4
    strb	r1, [r7, #0]
    add	r6, #1
    add	r7, #1
    ldrb	r0, [r6, #0]
    strb	r0, [r7, #0]
    b	.L_skip_5
.L_skip_4:
    strb	r1, [r7, #0]
.L_skip_5:
    add	r6, #1
    add	r7, #1
    b	.L_skip_2
.L_skip_3:
    add	r2, r6, #1
    ldrb	r0, [r6, #1]
    sub	r0, #35
    cmp	r0, #86
    bls	.L_skip_6
    b	.L_case_2
.L_skip_6:
    lsl	r0, r0, #2
    ldr	r1, =.L_jumptable
    add	r0, r0, r1
    ldr	r0, [r0, #0]
    mov	pc, r0
    .ltorg
.L_jumptable:
    .word .L_case
    .word .L_case
    .word .L_case_2
    .word .L_case_2
    .word .L_case_2
    .word .L_case_2
    .word .L_case_2
    .word .L_case_2
    .word .L_case_2
    .word .L_case_2
    .word .L_case_2
    .word .L_case_2
    .word .L_case_2
    .word .L_case_2
    .word .L_case_2
    .word .L_case_2
    .word .L_case_2
    .word .L_case_2
    .word .L_case_2
    .word .L_case_2
    .word .L_case_2
    .word .L_case_2
    .word .L_case_2
    .word .L_case_2
    .word .L_case_2
    .word .L_case_2
    .word .L_case_2
    .word .L_case_2
    .word .L_case_2
.ifdef REGION_JP
    .word .L_case_2
.else
    .word .L_case
.endif
    .word .L_case_2
    .word .L_case_2
    .word .L_case_2
    .word .L_case_2
    .word .L_case_2
    .word .L_case_2
    .word .L_case_2
    .word .L_case_2
    .word .L_case_2
    .word .L_case_2
    .word .L_case_2
    .word .L_case_3
    .word .L_case_2
    .word .L_case_2
    .word .L_case_2
    .word .L_case_4
    .word .L_case_2
    .word .L_case_2
    .word .L_case_5
    .word .L_case_2
    .word .L_case_2
    .word .L_case_2
    .word .L_case_2
    .word .L_case_2
    .word .L_case_6
    .word .L_case_2
    .word .L_case_2
    .word .L_case_2
    .word .L_case_2
    .word .L_case_2
    .word .L_case_2
    .word .L_case_2
    .word .L_case_2
    .word .L_case_2
    .word .L_case_7
    .word .L_case_2
    .word .L_case_2
    .word .L_case_2
    .word .L_case_2
    .word .L_case_2
    .word .L_case_2
    .word .L_case_2
    .word .L_case_2
    .word .L_case_8
    .word .L_case_9
    .word .L_case_2
    .word .L_case_2
    .word .L_case_10
    .word .L_case_2
    .word .L_case_2
    .word .L_case_11
    .word .L_case_12
    .word .L_case_2
    .word .L_case_2
    .word .L_case_2
    .word .L_case_2
    .word .L_case_13
.L_case:
    ldrb	r0, [r2, #0]
    strb	r0, [r7, #0]
    add	r7, #1
    b	.L_case_2
.L_case_7:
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
.ifndef REGION_JP
    ldr	r0, =rom_game_code + 0x2
    ldrh	r0, [r0, #0]
    lsr	r0, r0, #8
    cmp	r0, #74
    bne	.L_skip_7
.endif
    ldr	r1, =SaveData
    movs	r0, #1
    ldrb	r1, [r1, #1]
    and	r0, r1
    cmp	r0, #0
    beq	.L_skip_7
    ldr	r1, =card_name_offsets_jp
    lsl	r0, r4, #2
    add	r0, r0, r1
    ldr	r1, [r0, #0]
    ldr	r0, =card_names_jp
    add	r6, r1, r0
    b	.L_skip_2
    .ltorg
.L_skip_7:
.ifdef REGION_JP
    ldr	r1, =card_name_offsets
.else
    ldr	r1, =card_name_offsets - 0x4
.endif
    lsl	r0, r4, #2
    add	r0, r0, r1
    ldr	r1, [r0, #0]
    ldr	r0, =card_names
    add	r6, r1, r0
    b	.L_skip_2
    .ltorg
.L_case_10:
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
    b	.L_skip_2
.L_case_4:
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
    b	.L_skip_2
.L_case_11:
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
    b	.L_skip_2
.L_case_5:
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
    b	.L_skip_2
.L_case_9:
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
    b	.L_skip_2
.L_case_3:
    add	r6, r6, r5
    add	r0, r6, #0
    add	r1, sp, #4
    mov	r2, r9
    bl	PushFormatStack
    ldr	r0, =SaveData
    ldr	r4, =SaveData_player + SavePlayer_dorm
    add	r0, r0, r4
    ldrb	r0, [r0, #0]
    lsl	r0, r0, #26
    lsr	r0, r0, #28
    b	.L_skip_8
    .ltorg
.L_case_8:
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
.L_skip_8:
    bl	GetRankTitle
    add	r6, r0, #0
    b	.L_skip_2
.L_case_6:
    add	r6, r6, r5
    add	r0, r6, #0
    add	r1, sp, #4
    mov	r2, r9
    bl	PushFormatStack
    ldr	r0, =SaveData
    ldr	r6, =SaveData_player + SavePlayer_dorm
    add	r0, r0, r6
    ldrb	r0, [r0, #0]
    lsl	r0, r0, #30
    lsr	r0, r0, #30
    b	.L_skip_9
    .ltorg
.L_case_13:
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
.L_skip_9:
    bl	GetDormText
    add	r6, r0, #0
    b	.L_skip_2
.L_case_12:
    add	r6, r6, r5
    add	r0, r6, #0
    add	r1, sp, #4
    mov	r2, r9
    bl	PushFormatStack
    ldr	r0, =music_note_text
    ldr	r6, [r0, #0]
    b	.L_skip_2
    .ltorg
.L_case_2:
    add	r6, r6, r5
.L_skip_2:
    ldrb	r0, [r6, #0]
    cmp	r0, #0
    bne	.L_skip_10
    add	r0, sp, #4
    mov	r1, r9
    bl	PopFormatStack
    add	r6, r0, #0
    cmp	r6, #0
    beq	.L_skip_11
.L_skip_10:
    add	r0, r6, #0
    bl	HandleHashFormatCodes
    cmp	r0, #0
    bne	.L_skip_11
    mov	r1, r8
    ldr	r0, [r1, #52]
    cmp	r0, #0
    bne	.L_skip_11
    b	.L_loop
.L_skip_11:
    ldr	r0, =rom_game_code + 0x2
    ldrh	r0, [r0, #0]
    lsr	r0, r0, #8
    cmp	r0, #74
    beq	.L_skip_12
    ldr	r7, [sp, #48]
    add	r2, r7, #0
    ldrb	r2, [r2, #0]
    cmp	r2, #32
    bne	.L_skip_13
.L_loop_2:
    add	r7, #1
    ldr	r3, [sp, #40]
    add	r3, #1
    str	r3, [sp, #40]
    ldrb	r4, [r7, #0]
    cmp	r4, #32
    beq	.L_loop_2
.L_skip_13:
    ldr	r6, [sp, #40]
    cmp	r6, #0
    beq	.L_skip_14
    movs	r2, #128
    lsl	r2, r2, #1
    sub	r2, r2, r6
    ldr	r0, [sp, #48]
    add	r1, r7, #0
    bl	StrCopy
    b	.L_skip_14
    .ltorg
.L_skip_12:
    movs	r0, #0
    str	r0, [sp, #40]
.L_skip_14:
    mov	r1, r8
    ldrb	r0, [r1, #18]
    sub	r0, #2
    movs	r1, #2
    movs	r2, #1
    movs	r3, #2
    bl	InitTextCanvasClip
    ldr	r5, =TextState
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
    ldr	r2, =font_desc_glyphs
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
    ldr	r0, =0x000003FF
    add	r6, r0, #0
    and	r1, r6
    lsl	r1, r1, #2
    ldr	r4, =~TextState_wrap_width_MASK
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
    bl	MeasureTextWithClip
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
    beq	.L_skip_15
    cmp	r0, r1
    blt	.L_skip_16
    b	.L_skip_17
    .ltorg
.L_skip_15:
    cmp	r1, #0
    ble	.L_skip_17
.L_skip_16:
    movs	r0, #163
    lsl	r0, r0, #1
    add	r0, r8
    ldrh	r1, [r0, #0]
    b	.L_skip_18
.L_skip_17:
    mov	r4, r8
    ldrb	r1, [r4, #18]
    sub	r1, #2
.L_skip_18:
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
    bl	InitTextCanvasClip
    ldr	r2, =TextState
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
    ldr	r3, =font_desc_glyphs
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
    bcc	.L_skip_19
    b	.L_skip_20
.L_skip_19:
    mov	r2, r8
    ldr	r0, [r2, #64]
    ldrb	r0, [r0, #0]
    cmp	r0, #0
    bne	.L_skip_21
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
    beq	.L_skip_22
    movs	r1, #162
    lsl	r1, r1, #1
    add	r1, r8
    movs	r0, #1
    strh	r0, [r1, #0]
    sub	r0, #34
    ldrb	r6, [r2, #0]
    and	r0, r6
    strb	r0, [r2, #0]
.L_skip_22:
    mov	r1, r8
    ldr	r0, [r1, #64]
    cmp	r0, #0
    bne	.L_skip_21
    b	.L_skip_20
.L_skip_21:
    mov	r2, r8
    ldr	r0, [r2, #64]
    bl	GetFormatCodeArgLength
    add	r7, r0, #0
    cmp	r7, #0
    bne	.L_skip_23
    mov	r3, r8
    ldr	r0, [r3, #64]
    ldrb	r4, [r0, #0]
    lsl	r1, r4, #24
    cmp	r1, #0
    bge	.L_skip_24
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
    bl	DrawSjisGlyph
    ldrb	r6, [r6, #0]
    orr	r4, r6
    add	r0, r5, #0
    mov	r1, r9
    movs	r2, #2
    add	r3, r4, #0
    bl	DrawSjisGlyph
    add	r0, r5, #0
    bl	GetSjisGlyphWidth
    add	r9, r0
    mov	r1, r8
    ldr	r0, [r1, #64]
    add	r0, #2
    str	r0, [r1, #64]
.ifdef REGION_JP
    b	.L_jp
.else
    b	.L_skip_25
.endif
    .ltorg
.L_skip_24:
    ldr	r0, =rom_game_code + 0x2
    ldrh	r0, [r0, #0]
    lsr	r0, r0, #8
    cmp	r0, #74
    beq	.L_skip_26
    ldr	r2, [sp, #40]
    cmp	r2, #0
    beq	.L_skip_26
    lsr	r0, r1, #24
    cmp	r0, #32
    bne	.L_skip_26
    sub	r2, #1
    str	r2, [sp, #40]
    b	.L_skip_27
    .ltorg
.L_skip_26:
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
    bl	DrawAsciiGlyph
    mov	r1, r8
    ldr	r0, [r1, #64]
    ldrb	r0, [r0, #0]
    ldrb	r5, [r5, #0]
    orr	r4, r5
    mov	r1, r9
    movs	r2, #2
    add	r3, r4, #0
    bl	DrawAsciiGlyph
    mov	r2, r8
    ldr	r0, [r2, #64]
    ldrb	r0, [r0, #0]
    bl	GetCharacterWidth
    add	r9, r0
.L_skip_27:
    mov	r3, r8
    ldr	r0, [r3, #64]
    add	r0, #1
    str	r0, [r3, #64]
.ifdef REGION_JP
    b	.L_jp
.else
    b	.L_skip_25
.endif
.L_skip_23:
    mov	r4, r8
    ldr	r0, [r4, #64]
    add	r6, r0, #1
    ldrb	r1, [r0, #1]
    sub	r1, #35
    add	r2, r0, #0
    cmp	r1, #86
    bls	.L_skip_28
    b	.L_case_15
.L_skip_28:
    lsl	r0, r1, #2
    ldr	r1, =.L_jumptable_2
    add	r0, r0, r1
    ldr	r0, [r0, #0]
    mov	pc, r0
    .ltorg
.L_jumptable_2:
    .word .L_case_14
    .word .L_case_14
    .word .L_case_15
    .word .L_case_15
    .word .L_case_15
    .word .L_case_15
    .word .L_case_15
    .word .L_case_15
    .word .L_case_15
    .word .L_case_15
    .word .L_case_15
    .word .L_case_15
    .word .L_case_15
    .word .L_case_15
.ifdef REGION_JP
    .word .L_case_15
    .word .L_case_15
    .word .L_case_15
    .word .L_case_15
    .word .L_case_15
    .word .L_case_15
    .word .L_case_15
.else
    .word .L_case_16
    .word .L_case_16
    .word .L_case_16
    .word .L_case_16
    .word .L_case_16
    .word .L_case_16
    .word .L_case_17
.endif
    .word .L_case_15
    .word .L_case_15
    .word .L_case_15
    .word .L_case_15
    .word .L_case_15
    .word .L_case_15
    .word .L_case_15
    .word .L_case_15
    .word .L_case_15
    .word .L_case_15
    .word .L_case_15
.ifdef REGION_JP
    .word .L_case_16
.else
    .word .L_case_18
.endif
    .word .L_case_15
    .word .L_case_15
    .word .L_case_15
    .word .L_case_15
    .word .L_case_15
    .word .L_case_15
    .word .L_case_15
    .word .L_case_15
    .word .L_case_19
    .word .L_case_15
    .word .L_case_15
    .word .L_case_15
    .word .L_case_20
    .word .L_case_15
    .word .L_case_15
    .word .L_case_21
    .word .L_case_15
    .word .L_case_15
    .word .L_case_15
    .word .L_case_15
    .word .L_case_15
    .word .L_case_22
    .word .L_case_15
    .word .L_case_15
    .word .L_case_15
    .word .L_case_15
    .word .L_case_15
    .word .L_case_15
    .word .L_case_15
    .word .L_case_15
    .word .L_case_15
    .word .L_case_23
    .word .L_case_15
    .word .L_case_15
    .word .L_case_15
    .word .L_case_15
    .word .L_case_15
    .word .L_case_15
    .word .L_case_15
    .word .L_case_15
    .word .L_case_24
    .word .L_case_25
    .word .L_case_15
    .word .L_case_15
    .word .L_case_26
    .word .L_case_15
    .word .L_case_15
    .word .L_case_27
    .word .L_case_28
    .word .L_case_15
    .word .L_case_15
    .word .L_case_15
    .word .L_case_15
    .word .L_case_29
.L_case_14:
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
    bl	DrawAsciiGlyph
    ldrb	r0, [r6, #0]
    ldrb	r5, [r5, #0]
    orr	r4, r5
    mov	r1, r9
    movs	r2, #2
    add	r3, r4, #0
    bl	DrawAsciiGlyph
    ldrb	r0, [r6, #0]
    bl	GetCharacterWidth
    add	r9, r0
.ifdef REGION_JP
    mov	r3, r8
    ldr	r0, [r3, #64]
    add	r0, r0, r7
    str	r0, [r3, #64]
    b	.L_jp
.else
    b	.L_skip_29
.endif
.L_case_23:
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
    bne	.L_skip_30
    movs	r0, #2
    strh	r0, [r1, #0]
    movs	r1, #204
    lsl	r1, r1, #1
    add	r1, r8
    movs	r0, #32
    ldrb	r2, [r1, #0]
    orr	r0, r2
    b	.L_skip_31
.L_skip_30:
    movs	r1, #204
    lsl	r1, r1, #1
    add	r1, r8
    movs	r0, #33
    neg	r0, r0
    ldrb	r3, [r1, #0]
    and	r0, r3
.L_skip_31:
    strb	r0, [r1, #0]
.ifndef REGION_JP
    ldr	r0, =rom_game_code + 0x2
    ldrh	r0, [r0, #0]
    lsr	r0, r0, #8
    cmp	r0, #74
    bne	.L_skip_32
.endif
    ldr	r1, =SaveData
    movs	r0, #1
    ldrb	r1, [r1, #1]
    and	r0, r1
    cmp	r0, #0
    beq	.L_skip_32
    ldr	r1, =card_name_offsets_jp
    lsl	r0, r4, #2
    add	r0, r0, r1
    ldr	r0, [r0, #0]
    ldr	r1, =card_names_jp
    add	r0, r0, r1
.ifdef REGION_JP
    b	.L_jp_2
.else
    b	.L_skip_33
.endif
    .ltorg
.L_skip_32:
.ifdef REGION_JP
    ldr	r1, =card_name_offsets
.else
    ldr	r1, =card_name_offsets - 0x4
.endif
    lsl	r0, r4, #2
    add	r0, r0, r1
    ldr	r0, [r0, #0]
    ldr	r1, =card_names
    add	r0, r0, r1
.ifdef REGION_JP
    b	.L_skip_33
.else
    b	.L_skip_34
.endif
    .ltorg
.L_case_26:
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
    bne	.L_skip_35
    movs	r0, #4
    strh	r0, [r1, #0]
    movs	r1, #204
    lsl	r1, r1, #1
    add	r1, r8
    movs	r0, #32
    ldrb	r3, [r1, #0]
    orr	r0, r3
    b	.L_skip_36
.L_skip_35:
    movs	r1, #204
    lsl	r1, r1, #1
    add	r1, r8
    movs	r0, #33
    neg	r0, r0
    ldrb	r6, [r1, #0]
    and	r0, r6
.L_skip_36:
    strb	r0, [r1, #0]
    add	r0, r4, #0
    bl	LoadDuelistShortName
    b	.L_skip_37
.L_case_20:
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
    bne	.L_skip_38
    movs	r0, #4
    strh	r0, [r1, #0]
    movs	r1, #204
    lsl	r1, r1, #1
    add	r1, r8
    movs	r0, #32
    ldrb	r6, [r1, #0]
    orr	r0, r6
    b	.L_skip_39
.L_skip_38:
    movs	r1, #204
    lsl	r1, r1, #1
    add	r1, r8
    movs	r0, #33
    neg	r0, r0
    ldrb	r2, [r1, #0]
    and	r0, r2
.L_skip_39:
    strb	r0, [r1, #0]
    add	r0, r4, #0
    bl	LoadDuelistFullName
    b	.L_skip_40
.L_case_27:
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
    bne	.L_skip_41
    movs	r0, #3
    strh	r0, [r1, #0]
    movs	r1, #204
    lsl	r1, r1, #1
    add	r1, r8
    movs	r0, #32
    ldrb	r2, [r1, #0]
    orr	r0, r2
    b	.L_skip_42
.L_skip_41:
    movs	r1, #204
    lsl	r1, r1, #1
    add	r1, r8
    movs	r0, #33
    neg	r0, r0
    ldrb	r3, [r1, #0]
    and	r0, r3
.L_skip_42:
    strb	r0, [r1, #0]
    add	r0, r4, #0
    bl	LoadPlaceName
.ifdef REGION_JP
    b	.L_jp_2
.else
    b	.L_skip_33
.endif
.L_case_21:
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
    bne	.L_skip_43
    movs	r0, #3
    strh	r0, [r1, #0]
    movs	r1, #204
    lsl	r1, r1, #1
    add	r1, r8
    movs	r0, #32
    ldrb	r2, [r1, #0]
    orr	r0, r2
    b	.L_skip_44
.L_skip_43:
    movs	r1, #204
    lsl	r1, r1, #1
    add	r1, r8
    movs	r0, #33
    neg	r0, r0
    ldrb	r3, [r1, #0]
    and	r0, r3
.L_skip_44:
    strb	r0, [r1, #0]
    add	r0, r4, #0
    bl	LoadAreaName
.L_jp_2:
.ifdef REGION_JP
    mov	r4, r8
    str	r0, [r4, #64]
    b	.L_jp
.else
    b	.L_skip_33
.endif
.L_case_25:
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
.ifdef REGION_JP
    b	.L_jp_3
.else
    str	r0, [r6, #64]
    b	.L_skip_25
.endif
.L_case_19:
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
    bne	.L_skip_45
    movs	r0, #3
    strh	r0, [r1, #0]
    movs	r1, #204
    lsl	r1, r1, #1
    add	r1, r8
    movs	r0, #32
    ldrb	r3, [r1, #0]
    orr	r0, r3
    b	.L_skip_46
.L_skip_45:
    movs	r1, #204
    lsl	r1, r1, #1
    add	r1, r8
    movs	r0, #33
    neg	r0, r0
    ldrb	r4, [r1, #0]
    and	r0, r4
.L_skip_46:
    strb	r0, [r1, #0]
    ldr	r0, =SaveData
    ldr	r6, =SaveData_player + SavePlayer_dorm
    add	r0, r0, r6
    ldrb	r0, [r0, #0]
    lsl	r0, r0, #26
    lsr	r0, r0, #28
    bl	GetRankTitle
    b	.L_skip_37
    .ltorg
.L_case_24:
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
    bne	.L_skip_47
    movs	r0, #3
    strh	r0, [r1, #0]
    movs	r1, #204
    lsl	r1, r1, #1
    add	r1, r8
    movs	r0, #32
    ldrb	r6, [r1, #0]
    orr	r0, r6
    b	.L_skip_48
.L_skip_47:
    movs	r1, #204
    lsl	r1, r1, #1
    add	r1, r8
    movs	r0, #33
    neg	r0, r0
    ldrb	r2, [r1, #0]
    and	r0, r2
.L_skip_48:
    strb	r0, [r1, #0]
    add	r0, r4, #0
    bl	GetRankTitle
    b	.L_skip_40
.L_case_22:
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
    bne	.L_skip_49
    movs	r0, #3
    strh	r0, [r1, #0]
    movs	r1, #204
    lsl	r1, r1, #1
    add	r1, r8
    movs	r0, #32
    ldrb	r2, [r1, #0]
    orr	r0, r2
    b	.L_skip_50
.L_skip_49:
    movs	r1, #204
    lsl	r1, r1, #1
    add	r1, r8
    movs	r0, #33
    neg	r0, r0
    ldrb	r3, [r1, #0]
    and	r0, r3
.L_skip_50:
    strb	r0, [r1, #0]
    ldr	r0, =SaveData
    ldr	r4, =SaveData_player + SavePlayer_dorm
    add	r0, r0, r4
    ldrb	r0, [r0, #0]
    lsl	r0, r0, #30
    lsr	r0, r0, #30
    bl	GetDormText
.L_skip_34:
.ifdef REGION_JP
    b	.L_skip_33
.else
    mov	r6, r8
    str	r0, [r6, #64]
    b	.L_skip_25
.endif
    .ltorg
.L_case_29:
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
    bne	.L_skip_51
    movs	r0, #3
    strh	r0, [r1, #0]
    movs	r1, #204
    lsl	r1, r1, #1
    add	r1, r8
    movs	r0, #32
    ldrb	r3, [r1, #0]
    orr	r0, r3
    b	.L_skip_52
.L_skip_51:
    movs	r1, #204
    lsl	r1, r1, #1
    add	r1, r8
    movs	r0, #33
    neg	r0, r0
    ldrb	r6, [r1, #0]
    and	r0, r6
.L_skip_52:
    strb	r0, [r1, #0]
    add	r0, r4, #0
    bl	GetDormText
.L_skip_37:
    mov	r1, r8
    str	r0, [r1, #64]
.ifdef REGION_JP
    b	.L_jp
.else
    b	.L_skip_25
.endif
.L_case_28:
    add	r0, r2, r7
    mov	r2, r8
    str	r0, [r2, #64]
    add	r2, #60
    mov	r1, sl
    bl	PushFormatStack
    ldr	r0, =music_note_text
    ldr	r0, [r0, #0]
.L_skip_40:
    mov	r3, r8
    str	r0, [r3, #64]
.ifdef REGION_JP
    b	.L_jp
.else
    b	.L_skip_25
.endif
    .ltorg
.L_case_16:
.ifndef REGION_JP
    mov	r4, r8
    ldr	r0, [r4, #64]
    ldrb	r0, [r0, #0]
    cmp	r0, #64
    bne	.L_skip_53
.endif
    ldrb	r1, [r6, #1]
    sub	r1, #48
    movs	r2, #162
    lsl	r2, r2, #1
    add	r2, r8
    strh	r1, [r2, #0]
    lsl	r0, r1, #16
    lsr	r0, r0, #16
    cmp	r0, #1
    bls	.L_skip_54
    cmp	r1, #3
    bgt	.L_skip_55
.L_skip_54:
    cmp	r0, #1
    bcs	.L_skip_56
    movs	r1, #1
    b	.L_skip_56
.L_skip_55:
    movs	r1, #4
.L_skip_56:
    movs	r0, #162
    lsl	r0, r0, #1
    add	r0, r8
    strh	r1, [r0, #0]
.L_skip_53:
.ifdef REGION_JP
    mov	r4, r8
    ldr	r0, [r4, #64]
    add	r0, r0, r7
    str	r0, [r4, #64]
    b	.L_jp
.else
    mov	r6, r8
    ldr	r0, [r6, #64]
    add	r0, r0, r7
    str	r0, [r6, #64]
    b	.L_skip_25
.L_case_18:
    ldrb	r1, [r6, #1]
    sub	r1, #48
    movs	r2, #162
    lsl	r2, r2, #1
    add	r2, r8
    strh	r1, [r2, #0]
    lsl	r0, r1, #16
    lsr	r0, r0, #16
    cmp	r0, #1
    bls	.L_skip_57
    cmp	r1, #3
    bgt	.L_skip_58
.L_skip_57:
    cmp	r0, #1
    bcs	.L_skip_59
    movs	r1, #1
    b	.L_skip_59
.L_skip_58:
    movs	r1, #4
.L_skip_59:
    movs	r0, #162
    lsl	r0, r0, #1
    add	r0, r8
    strh	r1, [r0, #0]
    mov	r1, r8
    ldr	r0, [r1, #64]
    add	r0, r0, r7
    str	r0, [r1, #64]
    b	.L_skip_25
.L_case_17:
    mov	r2, r8
    ldr	r0, [r2, #64]
    ldrb	r0, [r0, #0]
    cmp	r0, #64
    bne	.L_skip_29
    movs	r1, #162
    lsl	r1, r1, #1
    add	r1, r8
    movs	r0, #1
    strh	r0, [r1, #0]
.L_skip_29:
    mov	r3, r8
    ldr	r0, [r3, #64]
    add	r0, r0, r7
    str	r0, [r3, #64]
    b	.L_skip_25
.endif
.L_case_15:
    add	r0, r2, r7
.L_skip_33:
.ifdef REGION_JP
    mov	r6, r8
.L_jp_3:
    str	r0, [r6, #64]
.L_jp:
    ldr	r0, [sp, #44]
    cmp	r9, r0
.else
    mov	r4, r8
    str	r0, [r4, #64]
.L_skip_25:
    ldr	r6, [sp, #44]
    cmp	r9, r6
.endif
    bcs	.L_skip_20
    b	.L_skip_19
.L_skip_20:
    bl	GetDialogueTiles
    add	r5, r0, #0
.ifdef REGION_JP
    mov	r2, r8
    ldrb	r1, [r2, #18]
.else
    mov	r0, r8
    ldrb	r1, [r0, #18]
.endif
    sub	r1, #2
    movs	r0, #164
    lsl	r0, r0, #1
    add	r0, r8
    ldrh	r0, [r0, #0]
    mul	r0, r1
    lsl	r0, r0, #1
.ifdef REGION_JP
    ldrh	r3, [r2, #10]
    add	r0, r3, r0
.else
    mov	r1, r8
    ldrh	r1, [r1, #10]
    add	r0, r1, r0
.endif
    lsl	r0, r0, #5
    add	r5, r5, r0
.ifndef REGION_JP
    mov	r2, r8
.endif
    ldr	r0, [r2, #0]
    movs	r1, #6
    and	r0, r1
    neg	r4, r0
    orr	r4, r0
    lsr	r4, r4, #31
    bl	GetDialogueTiles
    add	r1, r0, #0
.ifdef REGION_JP
    mov	r6, r8
    ldrh	r6, [r6, #12]
    add	r4, r6, r4
.else
    mov	r3, r8
    ldrh	r3, [r3, #12]
    add	r4, r3, r4
.endif
    lsl	r4, r4, #5
    add	r1, r1, r4
    add	r0, r5, #0
    movs	r2, #32
    bl	CopyData
    add	r0, r5, #0
    add	r0, #32
.ifdef REGION_JP
    mov	r1, r8
    ldrb	r1, [r1, #18]
    lsl	r2, r1, #6
.else
    mov	r4, r8
    ldrb	r4, [r4, #18]
    lsl	r2, r4, #6
.endif
    sub	r2, #160
    add	r1, r5, #0
    bl	CopyData
    add	r0, r5, #0
    movs	r1, #0
    bl	DrawTextOnBg
.L_return_1:
    movs	r0, #1
    add	sp, #52
    pop	{r3, r4, r5}
    mov	r8, r3
    mov	r9, r4
    mov	sl, r5
    pop	{r4, r5, r6, r7}
    pop	{r1}
    bx	r1
    .hword 0x0000   @ pad to 4-byte boundary
