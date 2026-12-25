.file "_F_0809CE64.S"
.thumb
F_0809CE64:
    push	{r4, r5, r6, r7, lr}
    mov	r7, sl
    mov	r6, r9
    mov	r5, r8
    push	{r5, r6, r7}
    sub	sp, #28
    str	r0, [sp, #0]
    str	r1, [sp, #4]
    str	r2, [sp, #8]
    lsl	r0, r0, #16
    lsr	r0, r0, #16
    bl	GetCardFrameScene
    ldrh	r2, [r0, #0]
    lsl	r1, r2, #1
    add	r2, r1, #0
    add	r2, #8
    add	r2, r0, r2
    add	r1, #16
    add	r0, r0, r1
    mov	sl, r0
    ldrh	r2, [r2, #0]
    lsl	r0, r2, #5
    add	r0, sl
    str	r0, [sp, #12]
    add	r0, #8
    mov	r9, r0
    ldr	r3, [sp, #4]
    lsl	r0, r3, #5
    ldr	r5, =OBJ_VRAM
    add	r5, r0, r5
    str	r5, [sp, #16]
    movs	r4, #0
    ldr	r0, [sp, #12]
    ldrh	r0, [r0, #0]
    cmp	r4, r0
    blt	.L_skip
    b	.L_skip_2
.L_skip:
    mov	r2, r9
    ldrh	r1, [r2, #0]
    movs	r3, #2
    add	r9, r3
    mov	r5, r9
    ldrh	r2, [r5, #0]
    ldr	r3, =0x000003FF
    add	r0, r3, #0
    add	r3, r0, #0
    and	r3, r2
    movs	r5, #192
    lsl	r5, r5, #4
    add	r0, r5, #0
    and	r2, r0
    movs	r0, #2
    add	r9, r0
    lsl	r0, r1, #24
    lsr	r0, r0, #19
    ldr	r5, [sp, #16]
    add	r0, r5, r0
    lsr	r1, r1, #8
    lsl	r1, r1, #10
    add	r0, r0, r1
    mov	r8, r0
    movs	r0, #128
    lsl	r0, r0, #3
    add	r1, r0, #0
    add	r0, r2, #0
    and	r0, r1
    cmp	r0, #0
    beq	.L_skip_3
    lsl	r0, r3, #5
    add	r4, #1
    mov	ip, r4
    movs	r6, #240
    movs	r5, #15
    movs	r4, #15
    add	r0, sl
    str	r0, [sp, #24]
    movs	r7, #7
.L_loop:
    ldr	r1, [sp, #24]
    ldmia	r1!, {r3}
    str	r1, [sp, #24]
    lsr	r1, r3, #16
    lsr	r0, r1, #8
    add	r2, r0, #0
    and	r2, r6
    lsr	r2, r2, #4
    and	r2, r5
    and	r0, r4
    lsl	r0, r0, #4
    orr	r2, r0
    add	r0, r1, #0
    and	r0, r6
    lsr	r0, r0, #4
    and	r0, r5
    and	r1, r4
    lsl	r1, r1, #4
    orr	r0, r1
    lsl	r0, r0, #8
    orr	r2, r0
    lsl	r0, r3, #16
    lsr	r0, r0, #24
    add	r1, r0, #0
    and	r1, r6
    lsr	r1, r1, #4
    and	r1, r5
    and	r0, r4
    lsl	r0, r0, #4
    orr	r1, r0
    add	r0, r3, #0
    and	r0, r6
    lsr	r0, r0, #4
    and	r0, r5
    and	r3, r4
    lsl	r3, r3, #4
    orr	r0, r3
    lsl	r0, r0, #8
    orr	r1, r0
    lsl	r1, r1, #16
    orr	r2, r1
    mov	r3, r8
    add	r3, #4
    mov	r8, r3
    sub	r3, #4
    stmia	r3!, {r2}
    sub	r7, #1
    cmp	r7, #0
    bge	.L_loop
    b	.L_skip_4
    .ltorg
.L_skip_3:
    movs	r5, #128
    lsl	r5, r5, #4
    add	r0, r5, #0
    and	r2, r0
    cmp	r2, #0
    beq	.L_skip_5
    movs	r7, #7
    lsl	r0, r3, #5
    add	r4, #1
    mov	ip, r4
    add	r0, sl
    add	r1, r0, #0
    add	r1, #28
.L_loop_2:
    ldr	r0, [r1, #0]
    mov	r2, r8
    add	r2, #4
    mov	r8, r2
    sub	r2, #4
    stmia	r2!, {r0}
    sub	r1, #4
    sub	r7, #1
    cmp	r7, #0
    bge	.L_loop_2
    b	.L_skip_4
.L_skip_5:
    lsl	r1, r3, #5
    add	r1, sl
    mov	r0, r8
    movs	r2, #32
    bl	CopyData
    add	r4, #1
    mov	ip, r4
.L_skip_4:
    mov	r4, ip
    ldr	r3, [sp, #12]
    ldrh	r3, [r3, #0]
    cmp	r4, r3
    bge	.L_skip_2
    b	.L_skip
.L_skip_2:
    ldr	r5, [sp, #8]
    lsl	r4, r5, #1
    ldr	r0, =OBJ_PLTT
    add	r4, r4, r0
    ldr	r0, [sp, #0]
    bl	GetCardFramePalette
    add	r1, r0, #0
    add	r0, r4, #0
    movs	r2, #32
    bl	CopyData
    movs	r0, #9
    movs	r1, #2
    bl	InitTextCanvas
    ldr	r3, =TextState
    movs	r0, #1
    ldrb	r1, [r3, #16]
    orr	r0, r1
    strb	r0, [r3, #16]
    movs	r1, #2
    ldrb	r2, [r3, #8]
    orr	r1, r2
    strb	r1, [r3, #8]
    movs	r0, #125
    neg	r0, r0
    ldrb	r5, [r3, #15]
    and	r0, r5
    movs	r2, #64
    orr	r0, r2
    strb	r0, [r3, #15]
    ldr	r4, =font_desc_glyphs
    lsl	r0, r1, #30
    lsr	r0, r0, #31
    lsl	r0, r0, #2
    lsl	r1, r1, #31
    lsr	r1, r1, #31
    lsl	r1, r1, #3
    add	r0, r0, r1
    add	r0, r0, r4
    ldr	r0, [r0, #0]
    str	r0, [r3, #4]
    ldr	r0, =rom_game_code + 0x2
    ldrh	r0, [r0, #0]
    lsr	r0, r0, #8
    cmp	r0, #74
    bne	.L_skip_6
    ldr	r0, =card_name_offsets_lookup
    ldr	r1, [sp, #0]
    lsl	r2, r1, #2
    add	r0, r2, r0
    ldr	r1, [r0, #0]
    ldr	r0, =card_names
    add	r6, r1, r0
    ldr	r0, =card_stats
    add	r0, r2, r0
    ldr	r0, [r0, #0]
    movs	r1, #248
    lsl	r1, r1, #17
    and	r0, r1
    lsr	r0, r0, #20
    ldr	r3, =0x00000107
    mov	r9, r2
    cmp	r0, #20
    bhi	.L_skip_7
    add	r3, #1
.L_skip_7:
    movs	r0, #0
    movs	r1, #0
    add	r2, r3, #0
    add	r3, r6, #0
    bl	DrawText
    b	.L_skip_8
    .ltorg
.L_skip_6:
    movs	r2, #1
    str	r2, [sp, #20]
    movs	r5, #0
    mov	sl, r5
    ldr	r0, =card_name_offsets_lookup
    ldr	r1, [sp, #0]
    lsl	r2, r1, #2
    add	r0, r2, r0
    ldr	r1, [r0, #0]
    ldr	r0, =card_names
    add	r6, r1, r0
    ldrb	r0, [r6, #0]
    mov	r9, r2
    cmp	r0, #0
    beq	.L_skip_8
    mov	r8, r3
.L_loop_3:
    ldrb	r5, [r6, #0]
    ldr	r0, =toupper_table
    add	r0, r5, r0
    ldrb	r2, [r0, #0]
    cmp	r2, r5
    beq	.L_skip_9
    ldrb	r5, [r0, #0]
    movs	r3, #3
    neg	r3, r3
    add	r0, r3, #0
    mov	r1, r8
    ldrb	r1, [r1, #8]
    and	r0, r1
    mov	r2, r8
    strb	r0, [r2, #8]
    lsl	r0, r0, #31
    lsr	r0, r0, #31
    lsl	r0, r0, #3
    ldr	r3, =font_desc_glyphs
    add	r0, r0, r3
    ldr	r0, [r0, #0]
    str	r0, [r2, #4]
    movs	r7, #2
    b	.L_skip_10
    .ltorg
.L_skip_9:
    movs	r0, #2
    mov	r1, r8
    ldrb	r1, [r1, #8]
    orr	r0, r1
    mov	r2, r8
    strb	r0, [r2, #8]
    lsl	r1, r0, #30
    lsr	r1, r1, #31
    lsl	r1, r1, #2
    lsl	r0, r0, #31
    lsr	r0, r0, #31
    lsl	r0, r0, #3
    add	r1, r1, r0
    ldr	r3, =font_desc_glyphs
    add	r1, r1, r3
    ldr	r0, [r1, #0]
    str	r0, [r2, #4]
    movs	r7, #1
.L_skip_10:
    add	r0, r5, #0
    bl	GetCharacterWidth
    mov	r1, sl
    add	r4, r1, r0
    cmp	r4, #71
    bgt	.L_skip_11
    ldr	r0, =card_stats
    add	r0, r9
    ldr	r1, [r0, #0]
    movs	r0, #248
    lsl	r0, r0, #17
    and	r1, r0
    lsr	r1, r1, #20
    movs	r3, #7
    cmp	r1, #20
    bhi	.L_skip_12
    movs	r3, #8
.L_skip_12:
    add	r0, r5, #0
    mov	r1, sl
    add	r2, r7, #0
    bl	DrawAsciiGlyph
    mov	sl, r4
    b	.L_skip_13
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_11:
    movs	r2, #0
    str	r2, [sp, #20]
.L_skip_13:
    add	r6, #1
    ldrb	r0, [r6, #0]
    cmp	r0, #0
    beq	.L_skip_8
    ldr	r3, [sp, #20]
    cmp	r3, #0
    bne	.L_loop_3
.L_skip_8:
    ldr	r0, =card_stats
    mov	r5, r9
    add	r6, r5, r0
    ldr	r1, [r6, #0]
    movs	r0, #248
    lsl	r0, r0, #17
    and	r0, r1
    lsr	r0, r0, #20
    cmp	r0, #21
    bne	.L_skip_14
    b	.L_skip_15
.L_skip_14:
    cmp	r0, #21
    bgt	.L_skip_16
    cmp	r0, #1
    bge	.L_skip_17
    b	.L_skip_18
.L_skip_17:
    ldr	r0, [sp, #4]
    add	r0, #16
    lsl	r0, r0, #5
    ldr	r4, =OBJ_VRAM
    add	r0, r0, r4
    movs	r1, #0
    bl	CopyTextToObj
    ldr	r0, [sp, #8]
    add	r0, #32
    lsl	r0, r0, #1
    ldr	r5, =OBJ_PLTT
    add	r0, r0, r5
    ldr	r1, =ui_system_debug_font_pal
    movs	r2, #32
.L_loop_4:
    bl	CopyData
    ldr	r0, [sp, #4]
    add	r0, #80
    lsl	r0, r0, #5
    add	r0, r0, r4
    ldr	r1, [r6, #0]
    lsr	r1, r1, #29
    sub	r1, #1
    lsl	r1, r1, #7
    ldr	r2, =icon_attribute_small_light
    add	r1, r1, r2
    movs	r2, #2
    movs	r3, #2
    bl	LoadTiles2D
    ldr	r0, [sp, #8]
    add	r0, #48
    lsl	r0, r0, #1
    add	r0, r0, r5
    ldr	r1, [r6, #0]
    lsr	r1, r1, #29
    sub	r1, #1
    lsl	r1, r1, #5
    ldr	r2, =icon_attribute_small_light_pal
    add	r1, r1, r2
    movs	r2, #32
    bl	LoadDataInWordChuncks
    ldr	r0, [sp, #4]
    add	r0, #144
    lsl	r0, r0, #5
    add	r0, r0, r4
    movs	r1, #192
    lsl	r1, r1, #1
    bl	FastClearMemory
    movs	r4, #0
    ldr	r0, [sp, #0]
    lsl	r6, r0, #16
    ldr	r5, [sp, #8]
    add	r5, #64
    b	.L_skip_19
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_16:
    cmp	r0, #22
    beq	.L_skip_20
    b	.L_skip_18
.L_skip_20:
    movs	r0, #224
    lsl	r0, r0, #12
    and	r1, r0
    lsr	r6, r1, #17
    ldr	r0, [sp, #4]
    add	r0, #16
    lsl	r0, r0, #5
    ldr	r4, =OBJ_VRAM
    add	r0, r0, r4
    movs	r1, #0
    bl	CopyTextToObj
    ldr	r0, [sp, #8]
    add	r0, #32
    lsl	r0, r0, #1
    ldr	r5, =OBJ_PLTT
    add	r0, r0, r5
    ldr	r1, =ui_system_debug_font_pal
    movs	r2, #32
.L_loop_5:
    bl	CopyData
    ldr	r0, [sp, #4]
    add	r0, #80
    lsl	r0, r0, #5
    add	r0, r0, r4
    ldr	r1, =icon_attribute_small_spell
    movs	r2, #2
    movs	r3, #2
    bl	LoadTiles2D
    ldr	r0, [sp, #8]
    add	r0, #48
    lsl	r0, r0, #1
    add	r0, r0, r5
    ldr	r1, =icon_attribute_small_spell_pal
    movs	r2, #32
    bl	LoadDataInWordChuncks
    cmp	r6, #0
    bne	.L_skip_21
    b	.L_skip_18
.L_skip_21:
    ldr	r1, [sp, #4]
    lsl	r0, r1, #5
    ldr	r2, =OBJ_VRAM + 0x1200
    add	r0, r0, r2
    movs	r1, #192
    lsl	r1, r1, #1
    bl	FastClearMemory
    ldr	r3, [sp, #4]
    lsl	r0, r3, #5
    ldr	r5, =OBJ_VRAM + 0x1340
    add	r0, r0, r5
    sub	r1, r6, #1
    lsl	r1, r1, #5
    ldr	r2, =ui_duel_subtype_marks
    add	r1, r1, r2
    movs	r2, #32
    bl	LoadDataInWordChuncks
    ldr	r1, [sp, #8]
    lsl	r0, r1, #1
    ldr	r2, =OBJ_PLTT + 0x80
    add	r0, r0, r2
    b	.L_skip_22
    .ltorg
.L_skip_15:
    movs	r0, #224
    lsl	r0, r0, #12
    and	r1, r0
    lsr	r6, r1, #17
    ldr	r0, [sp, #4]
    add	r0, #16
    lsl	r0, r0, #5
    ldr	r4, =OBJ_VRAM
    add	r0, r0, r4
    movs	r1, #0
    bl	CopyTextToObj
    ldr	r0, [sp, #8]
    add	r0, #32
    lsl	r0, r0, #1
    ldr	r5, =OBJ_PLTT
    add	r0, r0, r5
    ldr	r1, =ui_system_debug_font_pal
    movs	r2, #32
    bl	CopyData
    ldr	r0, [sp, #4]
    add	r0, #80
    lsl	r0, r0, #5
.L_loop_6:
    add	r0, r0, r4
    ldr	r1, =icon_attribute_small_trap
    movs	r2, #2
    movs	r3, #2
    bl	LoadTiles2D
    ldr	r0, [sp, #8]
    add	r0, #48
    lsl	r0, r0, #1
    add	r0, r0, r5
    ldr	r1, =icon_attribute_small_trap_pal
    movs	r2, #32
    bl	LoadDataInWordChuncks
    cmp	r6, #0
    bne	.L_skip_23
    b	.L_skip_18
.L_skip_23:
    ldr	r3, [sp, #4]
    lsl	r0, r3, #5
    ldr	r5, =OBJ_VRAM + 0x1200
    add	r0, r0, r5
    movs	r1, #192
    lsl	r1, r1, #1
    bl	FastClearMemory
    ldr	r1, [sp, #4]
    lsl	r0, r1, #5
    ldr	r2, =OBJ_VRAM + 0x1340
    add	r0, r0, r2
    sub	r1, r6, #1
    lsl	r1, r1, #5
    ldr	r2, =ui_duel_subtype_marks
    add	r1, r1, r2
    movs	r2, #32
    bl	LoadDataInWordChuncks
    ldr	r3, [sp, #8]
    lsl	r0, r3, #1
    ldr	r5, =OBJ_PLTT + 0x80
    add	r0, r0, r5
.L_skip_22:
    ldr	r1, =ui_duel_subtype_marks_pal_main
    movs	r2, #32
    bl	CopyData
    b	.L_skip_18
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_19:
    ldr	r0, =card_stats
    add	r0, r9
    ldr	r1, [r0, #0]
    movs	r0, #240
    lsl	r0, r0, #21
    and	r1, r0
    lsr	r1, r1, #25
    movs	r0, #11
    sub	r0, r0, r4
    cmp	r1, r0
    blt	.L_skip_26
    add	r0, r4, #0
    add	r0, #144
    ldr	r1, [sp, #4]
    add	r0, r1, r0
    lsl	r0, r0, #5
    ldr	r2, =OBJ_VRAM
    add	r0, r0, r2
    ldr	r1, =ui_system_debug_font + 0x20
    movs	r2, #32
    bl	LoadDataInWordChuncks
    b	.L_skip_27
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_26:
    add	r0, r4, #0
    add	r0, #144
    ldr	r3, [sp, #4]
    add	r0, r3, r0
    lsl	r0, r0, #5
    ldr	r1, =OBJ_VRAM
    add	r0, r0, r1
    movs	r1, #32
    bl	FastClearMemory
.L_skip_27:
    add	r4, #1
    cmp	r4, #10
.L_skip_28:
    ble	.L_skip_19
    lsl	r0, r5, #1
    ldr	r2, =OBJ_PLTT
    add	r0, r0, r2
    ldr	r1, =ui_system_debug_font_pal
    movs	r2, #32
    bl	CopyData
    movs	r0, #14
    movs	r1, #2
    bl	InitTextCanvas
    ldr	r4, =stat_font + 10 * 8
    add	r0, r4, #0
.L_skip_25:
    movs	r1, #26
    movs	r2, #1
    movs	r3, #1
    bl	DrawDebugGlyph
    add	r0, r4, #0
    add	r0, #8
    movs	r1, #34
    movs	r2, #1
    movs	r3, #1
    bl	DrawDebugGlyph
    add	r0, r4, #0
    add	r0, #16
    movs	r1, #64
    movs	r2, #1
    movs	r3, #1
    bl	DrawDebugGlyph
    add	r4, #24
    add	r0, r4, #0
    movs	r1, #72
    movs	r2, #1
    movs	r3, #1
    bl	DrawDebugGlyph
    movs	r7, #1
    neg	r7, r7
    lsr	r4, r6, #16
    add	r0, r4, #0
    bl	HasVariableAtkDef
.L_loop_10:
    lsl	r0, r0, #16
    cmp	r0, #0
    beq	.L_skip_29
    add	r0, r4, #0
    bl	FindStatText
    add	r7, r0, #0
.L_skip_29:
    movs	r0, #1
    neg	r0, r0
    cmp	r7, r0
    bne	.L_skip_30
    ldr	r0, =card_stats
    add	r0, r9
    ldr	r2, [r0, #0]
    lsl	r1, r2, #14
    lsr	r1, r1, #23
    lsl	r0, r1, #2
    add	r0, r0, r1
    lsl	r5, r0, #1
    ldr	r1, =0x000001FF
    and	r1, r2
    lsl	r0, r1, #2
    add	r0, r0, r1
    lsl	r6, r0, #1
    movs	r4, #0
.L_loop_7:
    cmp	r4, #0
    beq	.L_skip_31
    cmp	r5, #0
.L_skip_24:
    beq	.L_skip_32
.L_skip_31:
    add	r0, r5, #0
    movs	r1, #10
    bl	__umodsi3
    lsl	r0, r0, #3
.L_loop_9:
    ldr	r1, =stat_font
    add	r0, r0, r1
    lsl	r2, r4, #2
    movs	r1, #54
    sub	r1, r1, r2
    movs	r2, #1
    movs	r3, #1
    bl	DrawDebugGlyph
.L_skip_32:
    add	r0, r5, #0
    movs	r1, #10
    bl	__udivsi3
    add	r5, r0, #0
    add	r4, #1
    cmp	r4, #3
    ble	.L_loop_7
    movs	r4, #0
.L_loop_8:
    cmp	r4, #0
    beq	.L_skip_33
    cmp	r6, #0
    beq	.L_skip_34
.L_skip_33:
    add	r0, r6, #0
    movs	r1, #10
    bl	__umodsi3
    lsl	r0, r0, #3
    ldr	r1, =stat_font
    add	r0, r0, r1
    lsl	r2, r4, #2
    movs	r1, #92
    sub	r1, r1, r2
    movs	r2, #1
    movs	r3, #1
    bl	DrawDebugGlyph
.L_skip_34:
    add	r0, r6, #0
    movs	r1, #10
    bl	__udivsi3
    add	r6, r0, #0
    add	r4, #1
    cmp	r4, #3
    ble	.L_loop_8
    b	.L_skip_35
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_30:
    lsl	r5, r7, #2
    add	r4, r5, r7
    lsl	r4, r4, #2
    ldr	r0, =card_stat_text + 2
    add	r4, r4, r0
    add	r0, r4, #0
    bl	StringLength
    mov	r8, r0
    sub	r0, #1
    add	r6, r4, r0
    movs	r4, #0
    cmp	r4, r8
    bcs	.L_skip_37
.L_loop_11:
    ldrb	r0, [r6, #0]
    cmp	r0, #63
    beq	.L_skip_38
    cmp	r0, #88
    beq	.L_skip_39
    sub	r0, #48
    movs	r1, #10
    bl	__modsi3
    b	.L_skip_40
    .ltorg
.L_skip_38:
    movs	r0, #14
    b	.L_skip_40
.L_skip_39:
    movs	r0, #15
.L_skip_40:
    lsl	r0, r0, #3
    ldr	r1, =stat_font
    add	r0, r0, r1
    lsl	r2, r4, #2
    movs	r1, #54
    sub	r1, r1, r2
    movs	r2, #1
    movs	r3, #1
    bl	DrawDebugGlyph
    sub	r6, #1
    add	r4, #1
    cmp	r4, r8
    bcc	.L_loop_11
.L_skip_37:
    add	r4, r5, r7
    lsl	r4, r4, #2
    ldr	r0, =card_stat_text + 10
    add	r4, r4, r0
    add	r0, r4, #0
    bl	StringLength
    mov	r8, r0
    sub	r0, #1
    add	r6, r4, r0
    add	r6, r6, r0
    movs	r4, #0
    cmp	r4, r8
    bcs	.L_skip_35
.L_loop_12:
    ldrb	r0, [r6, #0]
    cmp	r0, #63
    beq	.L_skip_41
    cmp	r0, #88
    beq	.L_skip_42
    sub	r0, #48
    movs	r1, #10
    bl	__modsi3
    b	.L_skip_43
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_41:
    movs	r0, #14
    b	.L_skip_43
.L_skip_42:
    movs	r0, #15
.L_skip_43:
    lsl	r0, r0, #3
    ldr	r1, =stat_font
    add	r0, r0, r1
    lsl	r2, r4, #2
    movs	r1, #92
    sub	r1, r1, r2
    movs	r2, #1
    movs	r3, #1
    bl	DrawDebugGlyph
    sub	r6, #1
    add	r4, #1
    cmp	r4, r8
.L_skip_36:
    bcc	.L_loop_12
.L_skip_35:
    ldr	r3, [sp, #4]
    lsl	r0, r3, #5
    ldr	r5, =OBJ_VRAM + 0x4000
    add	r0, r0, r5
    movs	r1, #0
    bl	DrawTextOnObj
.L_skip_18:
    add	sp, #28
    pop	{r3, r4, r5}
    mov	r8, r3
    mov	r9, r4
    mov	sl, r5
    pop	{r4, r5, r6, r7}
    pop	{r0}
    bx	r0
    .ltorg
