.file "drawQuestion.S"
.thumb
DrawQuestion:
    push	{r4, r5, r6, r7, lr}
    mov	r7, r8
    push	{r7}
    sub	sp, #4
    movs	r7, #1
    bl	InitMessageCanvas
    ldr	r4, =PromptState
    ldrb	r0, [r4, #1]
    cmp	r0, #0
    beq	.L_skip
    add	r2, r4, #1
    movs	r0, #1
    movs	r1, #1
    bl	DrawPromptLine
    lsl	r0, r0, #16
    lsr	r7, r0, #16
.L_skip:
    ldr	r1, =PromptState_kind
    add	r0, r4, r1
    ldrb	r0, [r0, #0]
    cmp	r0, #7
    bls	.L_skip_2
    b	.L_case_8
.L_skip_2:
    lsl	r0, r0, #2
    ldr	r1, =.L_jumptable
    add	r0, r0, r1
    ldr	r0, [r0, #0]
    mov	pc, r0
    .ltorg
.L_jumptable:
    .word .L_case
    .word .L_case_2
    .word .L_case_3
    .word .L_case_4
    .word .L_case_5
    .word .L_case_6
    .word .L_case_7
    .word .L_case_8
.L_case:
    ldr	r0, =PromptState
    sub	r1, r7, #3
    ldr	r2, =PromptState_choice_y
    add	r0, r0, r2
    strh	r1, [r0, #0]
    b	.L_case_8
    .ltorg
.L_case_2:
    ldr	r4, =PromptState
    add	r1, r7, #0
    add	r1, #11
    ldr	r3, =PromptState_choice_y
    add	r0, r4, r3
    strh	r1, [r0, #0]
    add	r1, r7, #1
    ldr	r0, =PromptState_lines + 0x200
    add	r2, r4, r0
    movs	r0, #20
    bl	DrawPromptLine
    lsl	r0, r0, #16
    lsr	r7, r0, #16
    add	r1, r7, #0
    add	r1, #11
    ldr	r2, =PromptState_choice_y + 2
    add	r0, r4, r2
    strh	r1, [r0, #0]
    add	r1, r7, #1
    ldr	r3, =0x00000401
    b	.L_skip_3
    .ltorg
.L_case_3:
    ldr	r4, =PromptState
    add	r1, r7, #0
    add	r1, #11
    ldr	r2, =PromptState_choice_y
    add	r0, r4, r2
    strh	r1, [r0, #0]
    add	r1, r7, #1
    ldr	r3, =PromptState_lines + 0x200
    add	r2, r4, r3
    movs	r0, #20
    bl	DrawPromptLine
    lsl	r0, r0, #16
    lsr	r7, r0, #16
    add	r7, #8
    add	r1, r7, #0
    add	r1, #11
    ldr	r2, =PromptState_choice_y + 2
    add	r0, r4, r2
    strh	r1, [r0, #0]
    add	r1, r7, #1
    ldr	r3, =0x00000401
    b	.L_skip_3
    .ltorg
.L_case_4:
    ldr	r4, =PromptState
    add	r1, r7, #0
    add	r1, #11
    ldr	r2, =PromptState_choice_y
    add	r0, r4, r2
    strh	r1, [r0, #0]
    add	r1, r7, #1
    ldr	r3, =PromptState_lines + 0x200
    add	r2, r4, r3
    movs	r0, #20
    bl	DrawPromptLine
    lsl	r0, r0, #16
    lsr	r7, r0, #16
    add	r1, r7, #0
    add	r1, #11
    ldr	r2, =PromptState_choice_y + 2
    add	r0, r4, r2
    strh	r1, [r0, #0]
    add	r1, r7, #1
    ldr	r3, =PromptState_lines + 0x400
    add	r2, r4, r3
    movs	r0, #20
    bl	DrawPromptLine
    lsl	r0, r0, #16
    lsr	r7, r0, #16
    add	r1, r7, #0
    add	r1, #11
    ldr	r2, =PromptState_choice_y + 4
    add	r0, r4, r2
    strh	r1, [r0, #0]
    add	r1, r7, #1
    ldr	r3, =0x00000601
.L_skip_3:
    add	r4, r4, r3
    movs	r0, #20
    add	r2, r4, #0
    bl	DrawPromptLine
    lsl	r0, r0, #16
    lsr	r7, r0, #16
    b	.L_case_8
    .ltorg
.L_case_5:
    ldr	r4, =PromptState
    add	r1, r7, #0
    add	r1, #14
    ldr	r2, =PromptState_choice_y
    add	r0, r4, r2
    strh	r1, [r0, #0]
    add	r7, #28
    ldr	r0, =OBJ_VRAM + 0x800
    ldr	r5, =ui_duel_cursor
    add	r1, r5, #0
    movs	r2, #4
    movs	r3, #4
    bl	LoadTiles2D
    ldr	r3, =PromptState_player
    add	r4, r4, r3
    movs	r0, #128
    ldrb	r4, [r4, #0]
    and	r0, r4
    cmp	r0, #0
    beq	.L_skip_4
    ldr	r0, =OBJ_VRAM + 0x1080
    movs	r2, #144
    lsl	r2, r2, #2
    add	r1, r5, r2
    movs	r2, #4
    str	r2, [sp, #0]
    movs	r2, #2
    movs	r3, #2
    bl	CopyTilesToObjColumns
    b	.L_skip_5
    .ltorg
.L_skip_4:
    ldr	r0, =OBJ_VRAM + 0x1080
    movs	r3, #208
    lsl	r3, r3, #2
    add	r1, r5, r3
    movs	r2, #4
    str	r2, [sp, #0]
    movs	r2, #2
    movs	r3, #2
    bl	CopyTilesToObjColumns
.L_skip_5:
    ldr	r0, =OBJ_VRAM + 0x880
    ldr	r1, =ui_duel_cursor + 0x200
    movs	r2, #4
    str	r2, [sp, #0]
    movs	r2, #2
    movs	r3, #2
    bl	CopyTilesToObjColumns
    b	.L_case_8
    .ltorg
.L_case_6:
    ldr	r4, =PromptState
    ldr	r0, =PromptState_choice_y
    add	r1, r4, r0
    movs	r0, #0
    strh	r0, [r1, #0]
    add	r7, #48
    ldr	r0, =OBJ_PLTT + 0x160
    ldr	r1, =ui_duel_cursor_pal
    movs	r2, #32
    bl	LoadDataInWordChuncks
    ldr	r2, =PromptState_refused_answer
    add	r1, r4, r2
    ldrb	r0, [r1, #0]
    cmp	r0, #0
    beq	.L_skip_6
    ldrb	r0, [r1, #0]
    sub	r0, #1
    ldr	r3, =PromptState_cursor
    add	r1, r4, r3
    strh	r0, [r1, #0]
    ldr	r0, =OBJ_PLTT + 0x180
    ldrh	r1, [r1, #0]
    lsl	r1, r1, #5
    ldr	r2, =icon_palettes
    add	r1, r1, r2
    movs	r2, #32
    bl	LoadDataInWordChuncks
    b	.L_skip_7
    .ltorg
.L_skip_6:
    ldr	r0, =OBJ_PLTT + 0x180
    ldr	r1, =icon_palettes
    movs	r2, #32
    bl	LoadDataInWordChuncks
.L_skip_7:
    movs	r6, #1
    movs	r0, #0
    mov	r8, r0
.L_loop:
    sub	r5, r6, #1
    add	r0, r5, #0
    movs	r1, #10
    bl	__modsi3
    add	r4, r0, #0
    lsl	r4, r4, #1
    add	r0, r5, #0
    movs	r1, #10
    bl	__divsi3
    lsl	r0, r0, #6
    movs	r1, #224
    lsl	r1, r1, #2
    add	r0, r0, r1
    add	r4, r4, r0
    lsl	r4, r4, #5
    ldr	r2, =OBJ_VRAM
    add	r4, r4, r2
    ldr	r1, =dragon_icon
    add	r1, r8
    add	r0, r4, #0
    movs	r2, #2
    movs	r3, #2
    bl	LoadTiles2D
    movs	r3, #128
    add	r8, r3
    add	r6, #1
    cmp	r6, #20
    ble	.L_loop
    b	.L_case_8
    .ltorg
.L_case_7:
    ldr	r4, =PromptState
    ldr	r0, =PromptState_choice_y
    add	r1, r4, r0
    movs	r0, #0
    strh	r0, [r1, #0]
    add	r7, #32
    ldr	r0, =OBJ_PLTT + 0x160
    ldr	r1, =ui_duel_cursor_pal
.L_skip_8:
    movs	r2, #32
    bl	LoadDataInWordChuncks
    ldr	r2, =PromptState_refused_answer
    add	r1, r4, r2
    ldrb	r0, [r1, #0]
    cmp	r0, #0
    beq	.L_skip_10
    ldrb	r0, [r1, #0]
    sub	r0, #1
    ldr	r3, =PromptState_cursor
    add	r1, r4, r3
    strh	r0, [r1, #0]
    ldr	r0, =OBJ_PLTT + 0x180
    ldrh	r1, [r1, #0]
    lsl	r1, r1, #5
    ldr	r2, =icon_attribute_large_light_pal
    add	r1, r1, r2
    movs	r2, #32
    bl	LoadDataInWordChuncks
    b	.L_skip_11
    .ltorg
.L_skip_10:
    ldr	r0, =OBJ_PLTT + 0x180
    ldr	r1, =icon_attribute_large_light_pal
    movs	r2, #32
    bl	LoadDataInWordChuncks
.L_skip_11:
    movs	r6, #1
.L_skip_9:
    movs	r0, #0
    mov	r8, r0
.L_loop_2:
    sub	r5, r6, #1
    add	r0, r5, #0
    movs	r1, #10
    bl	__modsi3
    add	r4, r0, #0
    lsl	r4, r4, #1
    add	r0, r5, #0
    movs	r1, #10
    bl	__divsi3
    lsl	r0, r0, #6
    movs	r1, #224
    lsl	r1, r1, #2
    add	r0, r0, r1
    add	r4, r4, r0
    lsl	r4, r4, #5
    ldr	r2, =OBJ_VRAM
    add	r4, r4, r2
    ldr	r1, =icon_attribute_large_light
    add	r1, r8
    add	r0, r4, #0
    movs	r2, #2
    movs	r3, #2
    bl	LoadTiles2D
    movs	r3, #128
    add	r8, r3
    add	r6, #1
    cmp	r6, #6
    ble	.L_loop_2
.L_case_8:
    sub	r7, #2
    add	r0, r7, #0
    cmp	r7, #0
    bge	.L_skip_12
    add	r0, r7, #7
.L_skip_12:
    asr	r0, r0, #3
    lsl	r0, r0, #24
    lsr	r4, r0, #24
    movs	r0, #7
    and	r7, r0
    cmp	r7, #0
    beq	.L_skip_13
    add	r0, r4, #1
    lsl	r0, r0, #24
    lsr	r4, r0, #24
.L_skip_13:
    ldr	r5, =0x00000221
    ldr	r0, =DuelFieldState
    ldrh	r0, [r0, #28]
    lsl	r1, r0, #20
    lsr	r1, r1, #20
    movs	r0, #128
    and	r0, r1
    cmp	r0, #0
    beq	.L_skip_14
    cmp	r4, #7
    bhi	.L_skip_15
    movs	r4, #8
.L_skip_15:
    add	r5, #8
.L_skip_14:
    add	r4, #2
    lsl	r1, r4, #24
    lsr	r1, r1, #24
    movs	r2, #128
    lsl	r2, r2, #2
    movs	r0, #28
    bl	LoadLifePointsFrame
    lsl	r0, r5, #5
    ldr	r1, =OBJ_VRAM
    add	r0, r0, r1
    movs	r1, #0
    bl	DrawTextOnObj
    movs	r6, #15
    ldr	r1, =PromptState
    ldr	r2, =PromptState_refused_answer
    add	r0, r1, r2
    ldrb	r5, [r0, #0]
    ldr	r3, =PromptState_cursor
    add	r0, r1, r3
    ldrh	r0, [r0, #0]
    add	r0, #1
    add	r7, r4, #0
    cmp	r5, r0
    bne	.L_skip_16
    movs	r6, #3
.L_skip_16:
    cmp	r5, #0
    bne	.L_skip_17
    movs	r5, #1
.L_skip_17:
    ldr	r2, =PromptState_kind
    add	r0, r1, r2
    ldrb	r0, [r0, #0]
    cmp	r0, #5
    beq	.L_skip_18
    cmp	r0, #5
    bgt	.L_skip_19
    b	.L_skip_20
.L_skip_19:
    cmp	r0, #6
    beq	.L_skip_21
    b	.L_skip_20
    .ltorg
.L_skip_18:
    movs	r0, #26
    movs	r1, #2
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
    ldr	r2, =TEXT_OUTLINE | TEXT_DARK_MAGENTA
    ldr	r0, =type_names
    lsl	r4, r5, #2
    add	r4, r4, r0
    ldr	r3, [r4, #0]
    movs	r0, #2
    movs	r1, #2
    bl	DrawText
    ldr	r3, [r4, #0]
    movs	r0, #2
    movs	r1, #2
    add	r2, r6, #0
    bl	DrawText
    ldr	r0, =OBJ_VRAM + 0x6800
    movs	r1, #0
    bl	CopyTextToObj
    b	.L_skip_20
    .ltorg
.L_skip_21:
    movs	r0, #26
    movs	r1, #2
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
    ldr	r2, =TEXT_OUTLINE | TEXT_DARK_MAGENTA
    ldr	r0, =attribute_names
    lsl	r4, r5, #2
    add	r4, r4, r0
    ldr	r3, [r4, #0]
    movs	r0, #2
    movs	r1, #2
    bl	DrawText
    ldr	r3, [r4, #0]
    movs	r0, #2
    movs	r1, #2
    add	r2, r6, #0
    bl	DrawText
    ldr	r0, =OBJ_VRAM + 0x6800
    movs	r1, #0
    bl	CopyTextToObj
.L_skip_20:
    ldr	r0, =PromptState
    lsl	r1, r7, #3
    ldr	r2, =PromptState_box_height
    add	r0, r0, r2
    strb	r1, [r0, #0]
    add	sp, #4
    pop	{r3}
    mov	r8, r3
    pop	{r4, r5, r6, r7}
    pop	{r0}
    bx	r0
    .ltorg
