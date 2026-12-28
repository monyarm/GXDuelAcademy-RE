.file "formatSpeechText.S"
.thumb
FormatSpeechText:
    push	{r4, r5, r6, r7, lr}
    mov	r7, sl
    mov	r6, r9
    mov	r5, r8
    push	{r5, r6, r7}
.ifdef REGION_JP
    sub	sp, #4
.else
    sub	sp, #8
.endif
    add	r7, r0, #0
    ldr	r4, =DuelFieldState
    ldrb	r0, [r4, #30]
    mov	r9, r0
    ldrh	r1, [r4, #30]
    lsr	r5, r1, #8
    lsl	r0, r0, #1
    add	r0, r9
    lsl	r0, r0, #1
    add	r0, #2
    mov	r8, r0
    lsl	r0, r5, #3
    sub	r0, r0, r5
    lsl	r0, r0, #1
    add	r0, #2
    mov	sl, r0
    add	r0, r4, #0
    add	r0, #34
    ldrb	r0, [r0, #0]
    lsl	r0, r0, #28
    lsr	r0, r0, #28
    str	r0, [sp, #0]
.ifndef REGION_JP
    movs	r2, #0
    str	r2, [sp, #4]
.endif
    movs	r0, #18
    movs	r1, #8
    bl	InitTextCanvas
    ldr	r2, =TextState
.ifdef REGION_JP
    ldr	r0, =SaveData
    movs	r1, #7
    ldrb	r0, [r0, #0]
    and	r1, r0
.else
    ldr	r0, =rom_game_code + 0x2
    ldrh	r0, [r0, #0]
    lsr	r1, r0, #8
    movs	r0, #74
    eor	r1, r0
.endif
    neg	r1, r1
    lsr	r1, r1, #31
.ifdef REGION_JP
    movs	r0, #2
    neg	r0, r0
.else
    sub	r0, #76
.endif
    ldrb	r3, [r2, #8]
    and	r0, r3
    orr	r0, r1
    movs	r1, #2
    orr	r0, r1
    strb	r0, [r2, #8]
    ldr	r3, =font_desc_glyphs
    lsl	r1, r0, #30
    lsr	r1, r1, #31
    lsl	r1, r1, #2
    lsl	r0, r0, #31
    lsr	r0, r0, #31
    lsl	r0, r0, #3
    add	r1, r1, r0
    add	r1, r1, r3
    ldr	r0, [r1, #0]
    str	r0, [r2, #4]
    movs	r0, #16
    ldrb	r1, [r4, #29]
    orr	r0, r1
    strb	r0, [r4, #29]
    b	.L_skip
    .ltorg
.L_loop_2:
    ldrb	r0, [r7, #0]
    cmp	r0, #36
    beq	.L_skip_2
    cmp	r0, #36
    bgt	.L_skip_3
    cmp	r0, #35
    beq	.L_skip_4
    cmp	r0, #0
    bne	.L_skip_5
    b	.L_skip_6
.L_skip_5:
    cmp	r0, #10
    bne	.L_skip_7
    b	.L_skip_8
.L_skip_7:
    b	.L_skip_9
.L_skip_3:
    cmp	r0, #64
    bne	.L_skip_10
    b	.L_skip_11
.L_skip_10:
    b	.L_skip_9
.L_skip_4:
    add	r7, #1
    ldrb	r0, [r7, #0]
    cmp	r0, #110
    beq	.L_skip_12
    cmp	r0, #110
    bgt	.L_skip_13
    cmp	r0, #107
    beq	.L_skip_14
    b	.L_skip_15
.L_skip_13:
    cmp	r0, #114
    beq	.L_skip_16
    b	.L_skip_15
.L_skip_12:
    mov	r2, r9
    cmp	r2, #0
    bgt	.L_skip_17
    b	.L_skip_15
.L_skip_17:
    b	.L_skip_8
.L_skip_16:
    ldr	r1, =DuelFieldState
    movs	r0, #128
    ldrb	r2, [r1, #29]
    orr	r0, r2
    strb	r0, [r1, #29]
.L_skip_14:
    ldr	r2, =DuelFieldState
    movs	r0, #64
    ldrb	r3, [r2, #29]
    orr	r0, r3
    strb	r0, [r2, #29]
    add	r0, r7, #1
    str	r0, [r2, #36]
    b	.L_skip_18
    .ltorg
.L_skip_2:
    add	r7, #1
    ldrb	r0, [r7, #0]
    cmp	r0, #102
    beq	.L_skip_19
    cmp	r0, #102
    bgt	.L_skip_20
    cmp	r0, #70
    beq	.L_skip_21
    b	.L_skip_15
.L_skip_20:
    cmp	r0, #116
    beq	.L_skip_22
    b	.L_skip_15
.L_skip_19:
    add	r7, #1
    ldrb	r1, [r7, #0]
    sub	r1, #48
    lsl	r0, r1, #2
    add	r0, r0, r1
    lsl	r6, r0, #1
    add	r0, r6, #0
    sub	r0, #48
    add	r7, #1
    ldrb	r1, [r7, #0]
    add	r6, r1, r0
    ldr	r2, =DuelFieldState
    mov	ip, r2
    ldrh	r4, [r2, #28]
    lsl	r2, r4, #20
    lsr	r1, r2, #20
    movs	r0, #127
    and	r0, r1
    cmp	r6, r0
    bne	.L_skip_23
    b	.L_skip_15
.L_skip_23:
    add	r0, r1, #0
    ldr	r2, =0x00000F7F
    and	r2, r0
    ldr	r3, =~DuelFieldState_speaker_MASK
    add	r0, r3, #0
    and	r0, r4
    orr	r0, r2
    movs	r1, #248
    lsl	r1, r1, #4
    and	r2, r1
    movs	r1, #127
    and	r6, r1
    orr	r2, r6
    and	r0, r3
    orr	r0, r2
    mov	r2, ip
    strh	r0, [r2, #28]
    b	.L_skip_15
    .ltorg
.L_skip_21:
    add	r7, #1
    ldrb	r1, [r7, #0]
    sub	r1, #48
    lsl	r0, r1, #2
    add	r0, r0, r1
    lsl	r6, r0, #1
    add	r0, r6, #0
    sub	r0, #48
    add	r7, #1
    ldrb	r3, [r7, #0]
    add	r6, r3, r0
    ldr	r0, =DuelFieldState
    mov	ip, r0
    ldrh	r3, [r0, #28]
    lsl	r0, r3, #20
    lsr	r0, r0, #20
    ldr	r1, =0x00000F7F
    and	r1, r0
    ldr	r4, =~DuelFieldState_speaker_MASK
    add	r2, r4, #0
    and	r2, r3
    orr	r2, r1
    movs	r3, #248
    lsl	r3, r3, #4
    and	r3, r1
    movs	r0, #127
    and	r6, r0
    orr	r3, r6
    and	r2, r4
    add	r7, #1
    ldrb	r1, [r7, #0]
    sub	r1, #48
    lsl	r0, r1, #2
    add	r0, r0, r1
    lsl	r6, r0, #1
    add	r0, r6, #0
    sub	r0, #48
    add	r7, #1
    ldrb	r1, [r7, #0]
    add	r6, r1, r0
    orr	r2, r3
    movs	r0, #255
    and	r3, r0
    movs	r0, #15
    and	r6, r0
    lsl	r0, r6, #8
    orr	r3, r0
    and	r2, r4
    orr	r2, r3
    mov	r3, ip
    strh	r2, [r3, #28]
    b	.L_skip_15
    .ltorg
.L_skip_22:
    add	r7, #1
    ldrb	r1, [r7, #0]
    sub	r1, #48
    lsl	r0, r1, #2
    add	r0, r0, r1
    lsl	r6, r0, #1
    add	r0, r6, #0
    sub	r0, #48
    add	r7, #1
    ldrb	r1, [r7, #0]
    add	r6, r1, r0
    ldr	r2, =DuelFieldState
    mov	ip, r2
    ldrh	r4, [r2, #28]
    lsl	r1, r4, #20
    lsr	r0, r1, #28
    cmp	r6, r0
    bne	.L_skip_24
    b	.L_skip_15
.L_skip_24:
    lsr	r0, r1, #20
    ldr	r2, =0x00000F7F
    and	r2, r0
    ldr	r3, =~DuelFieldState_speaker_MASK
    add	r1, r3, #0
    and	r1, r4
    orr	r1, r2
    movs	r0, #255
    and	r2, r0
    movs	r0, #15
    and	r6, r0
    lsl	r0, r6, #8
    orr	r2, r0
    and	r1, r3
    orr	r1, r2
    mov	r3, ip
    strh	r1, [r3, #28]
    b	.L_skip_15
    .ltorg
.L_skip_6:
    ldr	r0, =DuelFieldState
    movs	r1, #64
    ldrb	r2, [r0, #29]
    orr	r1, r2
    movs	r2, #32
    orr	r1, r2
    strb	r1, [r0, #29]
    b	.L_skip_15
    .ltorg
.L_skip_8:
    movs	r3, #2
    mov	r8, r3
    movs	r0, #14
    add	sl, r0
    movs	r1, #0
    mov	r9, r1
    add	r5, #1
    b	.L_skip_15
.L_skip_11:
.ifndef REGION_JP
    sub	r0, r7, #1
    ldrb	r0, [r0, #0]
    cmp	r0, #32
    bne	.L_skip_25
    movs	r2, #1
    str	r2, [sp, #4]
.endif
.L_skip_25:
    ldrb	r0, [r7, #1]
    sub	r0, #48
    cmp	r0, #22
.ifdef REGION_JP
    bhi	.L_case
.else
    bhi	.L_case_4
.endif
    lsl	r0, r0, #2
    ldr	r1, =.L_jumptable
    add	r0, r0, r1
    ldr	r0, [r0, #0]
    mov	pc, r0
    .ltorg
.L_jumptable:
.ifdef REGION_JP
    .word .L_case_7
    .word .L_jp
    .word .L_case_6
    .word .L_case
    .word .L_case
    .word .L_jp_2
    .word .L_jp_3
    .word .L_case
    .word .L_case
    .word .L_case
    .word .L_case
    .word .L_case
    .word .L_case
    .word .L_case
    .word .L_case
    .word .L_case
    .word .L_case
    .word .L_case
    .word .L_case
    .word .L_case
    .word .L_case
    .word .L_case
    .word .L_jp_4
.L_jp_2:
    movs	r2, #10
    str	r2, [sp, #0]
    b	.L_skip_26
.L_jp_3:
    movs	r3, #5
.else
    .word .L_case
    .word .L_case_2
    .word .L_case_3
    .word .L_case_4
    .word .L_case_4
    .word .L_case_5
    .word .L_case_6
    .word .L_case_4
    .word .L_case_4
    .word .L_case_4
    .word .L_case_4
    .word .L_case_4
    .word .L_case_4
    .word .L_case_4
    .word .L_case_4
    .word .L_case_4
    .word .L_case_4
    .word .L_case_4
    .word .L_case_4
    .word .L_case_4
    .word .L_case_4
    .word .L_case_4
    .word .L_case_7
.L_case_5:
    movs	r3, #10
.endif
    str	r3, [sp, #0]
    b	.L_skip_26
.L_case_6:
.ifdef REGION_JP
    movs	r0, #3
    b	.L_jp_5
.L_jp:
    movs	r1, #8
    str	r1, [sp, #0]
    b	.L_skip_26
.L_jp_4:
    movs	r2, #7
.else
    movs	r0, #5
    str	r0, [sp, #0]
    b	.L_skip_26
.L_case_3:
    movs	r1, #3
    b	.L_skip_27
.L_case_2:
    movs	r2, #8
.endif
    str	r2, [sp, #0]
    b	.L_skip_26
.L_case_7:
.ifdef REGION_JP
    movs	r3, #1
.else
    movs	r3, #7
.endif
    str	r3, [sp, #0]
    b	.L_skip_26
.L_case:
.ifdef REGION_JP
    movs	r0, #15
.L_jp_5:
    str	r0, [sp, #0]
.else
    movs	r0, #1
    str	r0, [sp, #0]
    b	.L_skip_26
.L_case_4:
    movs	r1, #15
.L_skip_27:
    str	r1, [sp, #0]
.endif
.L_skip_26:
    ldr	r1, =DuelFieldState
    add	r1, #34
    movs	r0, #16
    neg	r0, r0
    ldrb	r2, [r1, #0]
    and	r0, r2
    ldr	r3, [sp, #0]
    orr	r0, r3
    strb	r0, [r1, #0]
.ifdef REGION_JP
    b	.L_skip_43
.else
    add	r7, #1
    ldrb	r0, [r7, #1]
    cmp	r0, #32
    bne	.L_skip_28
    ldr	r1, [sp, #4]
    cmp	r1, #0
    beq	.L_skip_28
    add	r7, #1
.L_skip_28:
    movs	r2, #0
    str	r2, [sp, #4]
    b	.L_skip_15
.endif
    .ltorg
.L_skip_9:
.ifdef REGION_JP
    ldrb	r2, [r7, #0]
    lsl	r1, r2, #24
.else
    ldrb	r3, [r7, #0]
    lsl	r1, r3, #24
.endif
    cmp	r1, #0
    blt	.L_skip_29
    lsr	r0, r1, #24
    cmp	r0, #32
    bne	.L_skip_30
.ifdef REGION_JP
    mov	r3, r9
    cmp	r3, #0
.else
    mov	r0, r9
    cmp	r0, #0
.endif
    bne	.L_skip_30
    b	.L_skip_15
.L_skip_30:
    add	r0, r7, #0
    bl	GetAsciiWordLength
.ifdef REGION_JP
    lsl	r1, r0, #1
    add	r1, r1, r0
    lsl	r1, r1, #1
    add	r1, r8
    cmp	r1, #144
    ble	.L_skip_32
    movs	r0, #2
    mov	r8, r0
    movs	r1, #14
    add	sl, r1
    movs	r2, #0
    mov	r9, r2
.else
    add	r1, r0, #0
    add	r2, r7, r1
    sub	r0, r2, #1
    ldrb	r0, [r0, #0]
    cmp	r0, #46
    bne	.L_skip_31
    ldrb	r2, [r2, #0]
    cmp	r2, #34
    bne	.L_skip_31
    add	r1, #1
.L_skip_31:
    lsl	r0, r1, #1
    add	r0, r0, r1
    lsl	r0, r0, #1
    add	r0, r8
    cmp	r0, #143
    ble	.L_skip_32
    movs	r1, #2
    mov	r8, r1
    movs	r2, #14
    add	sl, r2
    movs	r3, #0
    mov	r9, r3
.endif
    add	r5, #1
.L_skip_32:
    cmp	r5, #3
    bgt	.L_skip_33
    cmp	r5, #3
    bne	.L_skip_34
.ifdef REGION_JP
    mov	r3, r9
    cmp	r3, #25
.else
    mov	r0, r9
    cmp	r0, #25
.endif
    bne	.L_skip_34
.L_skip_33:
    ldr	r2, =DuelFieldState
    movs	r0, #128
    ldrb	r1, [r2, #29]
    orr	r0, r1
    movs	r1, #64
    orr	r0, r1
    strb	r0, [r2, #29]
    str	r7, [r2, #36]
    mov	r3, r9
    lsl	r1, r3, #24
    b	.L_skip_35
    .ltorg
.L_skip_34:
    ldrb	r0, [r7, #0]
    ldr	r3, =0x00002C0B
    mov	r1, r8
    mov	r2, sl
    bl	DrawAsciiGlyph
    ldrb	r0, [r7, #0]
    movs	r2, #192
    lsl	r2, r2, #4
    add	r1, r2, #0
    ldr	r3, [sp, #0]
    orr	r3, r1
    mov	r1, r8
    mov	r2, sl
    bl	DrawAsciiGlyph
    movs	r3, #6
    add	r8, r3
    movs	r0, #1
    add	r9, r0
    mov	r0, r8
    add	r0, #6
    cmp	r0, #143
    ble	.L_skip_15
    movs	r1, #2
    mov	r8, r1
    movs	r2, #14
    add	sl, r2
    movs	r3, #0
    mov	r9, r3
    add	r5, #1
    b	.L_skip_15
    .ltorg
.L_skip_29:
    lsl	r4, r0, #8
    ldrb	r0, [r7, #1]
    orr	r4, r0
    add	r1, r7, #2
    mov	r2, r8
    add	r2, #24
    ldrb	r3, [r7, #2]
    cmp	r3, #64
    bne	.L_skip_36
.L_loop:
    add	r1, #2
    ldrb	r0, [r1, #0]
    cmp	r0, #64
    beq	.L_loop
.L_skip_36:
    ldrb	r3, [r1, #0]
    lsl	r0, r3, #8
    ldrb	r1, [r1, #1]
    orr	r0, r1
    cmp	r2, #143
    ble	.L_skip_37
    bl	IsLineStartForbidden
    cmp	r0, #0
    bne	.L_skip_38
    add	r0, r4, #0
    bl	IsLineEndForbidden
    cmp	r0, #0
    beq	.L_skip_37
.L_skip_38:
    movs	r0, #2
    mov	r8, r0
    movs	r1, #14
    add	sl, r1
    movs	r2, #0
    mov	r9, r2
    add	r5, #1
.L_skip_37:
    mov	r0, r8
    add	r0, #12
    cmp	r0, #143
    ble	.L_skip_39
    movs	r3, #2
    mov	r8, r3
    movs	r0, #14
    add	sl, r0
    movs	r1, #0
    mov	r9, r1
    add	r5, #1
.L_skip_39:
    cmp	r5, #3
    bgt	.L_skip_40
    cmp	r5, #3
    bne	.L_skip_41
    mov	r2, r9
    cmp	r2, #23
    bne	.L_skip_41
.L_skip_40:
    ldr	r2, =DuelFieldState
    movs	r0, #128
    ldrb	r3, [r2, #29]
    orr	r0, r3
    movs	r1, #64
    orr	r0, r1
    strb	r0, [r2, #29]
    str	r7, [r2, #36]
.L_skip_18:
    mov	r0, r9
    lsl	r1, r0, #24
.L_skip_35:
    lsr	r1, r1, #24
    lsl	r0, r5, #24
    lsr	r0, r0, #16
    orr	r1, r0
    strh	r1, [r2, #30]
    b	.L_skip_42
    .ltorg
.L_skip_41:
    ldr	r3, =0x00002C0B
    add	r0, r4, #0
    mov	r1, r8
    mov	r2, sl
    bl	DrawSjisGlyph
    movs	r1, #192
    lsl	r1, r1, #4
    add	r0, r1, #0
    ldr	r3, [sp, #0]
    orr	r3, r0
    add	r0, r4, #0
    mov	r1, r8
    mov	r2, sl
    bl	DrawSjisGlyph
    movs	r2, #12
    add	r8, r2
    movs	r3, #2
    add	r9, r3
    mov	r0, r8
    add	r0, #12
    cmp	r0, #143
    ble	.L_skip_43
    mov	r8, r3
    movs	r0, #14
    add	sl, r0
    movs	r1, #0
    mov	r9, r1
    add	r5, #1
.L_skip_43:
    add	r7, #1
.L_skip_15:
    add	r7, #1
.L_skip:
    ldrb	r0, [r7, #0]
    cmp	r0, #0
    beq	.L_skip_44
    b	.L_loop_2
.L_skip_44:
    ldr	r2, =DuelFieldState
    str	r7, [r2, #36]
    mov	r3, r9
    lsl	r1, r3, #24
    lsr	r1, r1, #24
    lsl	r0, r5, #24
    lsr	r0, r0, #16
    orr	r1, r0
    strh	r1, [r2, #30]
    movs	r0, #64
    ldrb	r1, [r2, #29]
    orr	r0, r1
    movs	r1, #32
    orr	r0, r1
    strb	r0, [r2, #29]
.L_skip_42:
.ifdef REGION_JP
    add	sp, #4
.else
    add	sp, #8
.endif
    pop	{r3, r4, r5}
    mov	r8, r3
    mov	r9, r4
    mov	sl, r5
    pop	{r4, r5, r6, r7}
    pop	{r0}
    bx	r0
    .ltorg
