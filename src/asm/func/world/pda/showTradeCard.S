.file "showTradeCard.S"
.thumb
ShowTradeCard:
    push	{r4, r5, r6, r7, lr}
    mov	r7, sl
    mov	r6, r9
    mov	r5, r8
    push	{r5, r6, r7}
    sub	sp, #8
    lsl	r0, r0, #16
    lsr	r0, r0, #16
    mov	r8, r0
    ldr	r0, =PLTT + 0x60
    ldr	r1, =ui_deck_stat_glyphs_pal
    movs	r2, #32
    bl	LoadDataInWordChuncks
    ldr	r0, =VRAM + 0x5540
    ldr	r1, =ui_deck_stat_glyphs
    movs	r2, #224
    lsl	r2, r2, #1
    bl	LoadDataInWordChuncks
    ldr	r0, =VRAM + 0x1D2
    mov	r1, r8
    movs	r2, #4
    movs	r3, #1
    bl	WriteNumberToBgMap
    ldr	r3, =card_stats
    mov	r0, r8
    lsl	r1, r0, #2
    add	r0, r1, r3
    ldr	r2, [r0, #0]
    movs	r0, #248
    lsl	r0, r0, #17
    and	r0, r2
    lsr	r0, r0, #20
    cmp	r0, #20
    bls	.L_skip
    b	.L_skip_2
.L_skip:
    ldr	r7, =VRAM + 0x1D6
    movs	r4, #0
    mov	r9, r3
    mov	sl, r1
    ldr	r5, =icon_attribute_large_light
    mov	r1, r8
    lsl	r1, r1, #6
    str	r1, [sp, #0]
    mov	r3, r8
    lsl	r3, r3, #10
    str	r3, [sp, #4]
    movs	r0, #240
    lsl	r0, r0, #21
    and	r2, r0
    lsr	r0, r2, #25
    ldr	r1, =0x000030B5
    add	r3, r1, #0
    movs	r2, #0
.L_loop:
    cmp	r4, r0
    bge	.L_skip_3
    strh	r3, [r7, #0]
    b	.L_skip_4
    .ltorg
.L_skip_3:
    strh	r2, [r7, #0]
.L_skip_4:
    add	r7, #2
    add	r4, #1
    cmp	r4, #11
    ble	.L_loop
    ldr	r0, =VRAM + 0x5700
    mov	r4, sl
    add	r4, r9
    ldr	r1, [r4, #0]
    lsr	r1, r1, #29
    sub	r1, #1
    lsl	r1, r1, #7
    add	r1, r1, r5
    movs	r2, #128
    bl	LoadDataInWordChuncks
    ldr	r0, =PLTT + 0x80
    ldr	r1, [r4, #0]
    lsr	r1, r1, #29
    sub	r1, #1
    lsl	r1, r1, #5
    ldr	r2, =icon_attribute_large_light_pal
    add	r1, r1, r2
    movs	r2, #32
    bl	LoadDataInWordChuncks
    ldr	r0, =VRAM + 0x5780
    ldr	r1, [r4, #0]
    movs	r5, #248
    lsl	r5, r5, #17
    and	r1, r5
    lsr	r1, r1, #13
    sub	r1, #128
    ldr	r2, =dragon_icon
    add	r1, r1, r2
    movs	r2, #128
    bl	LoadDataInWordChuncks
    ldr	r0, =PLTT + 0xA0
    ldr	r1, [r4, #0]
    and	r1, r5
    lsr	r1, r1, #15
    sub	r1, #32
    ldr	r2, =icon_palettes
    add	r1, r1, r2
    movs	r2, #32
    bl	LoadDataInWordChuncks
    movs	r6, #0
    ldr	r0, [r4, #0]
    movs	r1, #192
    lsl	r1, r1, #12
    and	r0, r1
    lsr	r0, r0, #18
    cmp	r0, #1
    beq	.L_skip_5
    cmp	r0, #1
    blt	.L_skip_6
    cmp	r0, #3
    bgt	.L_skip_6
    mov	r0, r8
    bl	IsEffectMonster
    neg	r1, r0
    orr	r1, r0
    lsr	r6, r1, #31
    b	.L_skip_6
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_5:
    mov	r0, r8
    bl	GetToonClass
    cmp	r0, #0
.L_loop_3:
    beq	.L_skip_8
    movs	r6, #2
.L_loop_4:
    b	.L_skip_6
.L_skip_8:
    mov	r0, r8
    bl	IsUnionMonster
    cmp	r0, #0
    beq	.L_skip_9
    movs	r6, #3
    b	.L_skip_6
.L_skip_9:
    mov	r0, r8
    bl	IsSpiritMonster
    cmp	r0, #0
    beq	.L_skip_6
    movs	r6, #4
.L_skip_6:
    ldr	r7, =VRAM + 0x2AA
    cmp	r6, #0
    beq	.L_skip_10
    sub	r4, r6, #1
    lsl	r5, r4, #2
    add	r5, #192
    lsl	r0, r5, #5
    ldr	r2, =VRAM + 0x4000
    add	r0, r0, r2
    lsl	r1, r4, #7
    ldr	r2, =icon_deck_marks_effect
    add	r1, r1, r2
    movs	r2, #128
    bl	LoadDataInWordChuncks
    add	r6, #6
    lsl	r0, r6, #5
    movs	r1, #160
    lsl	r1, r1, #19
    add	r0, r0, r1
    lsl	r4, r4, #5
    ldr	r1, =icon_deck_marks_effect_pal
    add	r4, r4, r1
    add	r1, r4, #0
    movs	r2, #32
    bl	LoadDataInWordChuncks
    lsl	r5, r5, #16
    lsr	r5, r5, #16
    lsl	r1, r6, #12
    add	r3, r7, #0
    add	r3, #64
    add	r2, r7, #0
    movs	r4, #1
.L_loop_2:
    add	r0, r5, #0
    orr	r0, r1
.L_skip_7:
    strh	r0, [r2, #0]
    add	r0, r5, #2
    orr	r0, r1
    strh	r0, [r3, #0]
    add	r0, r5, #1
    lsl	r0, r0, #16
    lsr	r5, r0, #16
    add	r3, #2
    add	r2, #2
    sub	r4, #1
    cmp	r4, #0
    bge	.L_loop_2
    b	.L_skip_11
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_10:
    movs	r2, #0
    add	r1, r7, #0
    add	r1, #64
    add	r0, r7, #0
    movs	r4, #1
.L_loop_5:
    strh	r2, [r0, #0]
    strh	r2, [r1, #0]
    add	r1, #2
    add	r0, #2
    sub	r4, #1
    cmp	r4, #0
    bge	.L_loop_5
.L_skip_11:
    ldr	r7, =VRAM + 0x294
    movs	r5, #184
    movs	r3, #128
    lsl	r3, r3, #7
    add	r6, r3, #0
    movs	r4, #160
    lsl	r4, r4, #7
    add	r2, r4, #0
    movs	r4, #1
.L_loop_7:
    add	r1, r7, #0
    movs	r3, #1
.L_loop_6:
    add	r0, r5, #0
    orr	r0, r6
    strh	r0, [r1, #0]
    add	r0, r5, #4
    orr	r0, r2
    strh	r0, [r1, #4]
    add	r0, r5, #1
    lsl	r0, r0, #16
    lsr	r5, r0, #16
    add	r1, #2
    sub	r3, #1
    cmp	r3, #0
    bge	.L_loop_6
    add	r7, #64
    sub	r4, #1
    cmp	r4, #0
    bge	.L_loop_7
    ldr	r7, =VRAM + 0x29E
    movs	r5, #182
    movs	r0, #192
    lsl	r0, r0, #6
    add	r2, r0, #0
    movs	r4, #1
.L_loop_8:
    add	r1, r5, #0
    add	r0, r1, #1
    lsl	r0, r0, #16
    lsr	r5, r0, #16
    orr	r1, r2
    strh	r1, [r7, #0]
    add	r7, #64
    sub	r4, #1
    cmp	r4, #0
    bge	.L_loop_8
    mov	r0, r8
    bl	HasVariableAtkDef
    lsl	r0, r0, #16
    cmp	r0, #0
    beq	.L_skip_12
    mov	r0, r8
    bl	FindStatText
    ldr	r2, =card_stat_text
    lsl	r1, r0, #2
    add	r1, r1, r0
    lsl	r1, r1, #2
    add	r1, r1, r2
    ldrb	r1, [r1, #2]
    cmp	r1, #63
    bne	.L_skip_13
    ldr	r7, =VRAM + 0x2A6
    ldr	r1, =0x000030B4
    add	r0, r1, #0
    strh	r0, [r7, #0]
    b	.L_skip_14
    .ltorg
.L_skip_13:
    ldr	r0, =VRAM + 0x2A6
    ldr	r1, =card_stats
    add	r1, sl
    ldr	r2, [r1, #0]
    lsl	r2, r2, #14
    lsr	r2, r2, #23
    lsl	r1, r2, #2
    add	r1, r1, r2
    lsl	r1, r1, #1
    movs	r2, #4
    movs	r3, #0
    bl	WriteNumberToBgMap
    b	.L_skip_14
    .ltorg
.L_skip_12:
    ldr	r0, =VRAM + 0x2A6
    ldr	r1, =card_stats
    add	r1, sl
    ldr	r2, [r1, #0]
    lsl	r2, r2, #14
    lsr	r2, r2, #23
    lsl	r1, r2, #2
    add	r1, r1, r2
    lsl	r1, r1, #1
    movs	r2, #4
    movs	r3, #0
    bl	WriteNumberToBgMap
.L_skip_14:
    mov	r0, r8
    bl	HasVariableAtkDef
    lsl	r0, r0, #16
    cmp	r0, #0
    beq	.L_skip_15
    mov	r0, r8
    bl	FindStatText
    ldr	r2, =card_stat_text
    lsl	r1, r0, #2
    add	r1, r1, r0
    lsl	r1, r1, #2
    add	r1, r1, r2
    ldrb	r1, [r1, #10]
    cmp	r1, #63
    bne	.L_skip_15
    ldr	r7, =VRAM + 0x2E6
    ldr	r2, =0x000030B4
    add	r0, r2, #0
    strh	r0, [r7, #0]
    b	.L_skip_16
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_15:
    ldr	r0, =VRAM + 0x2E6
    ldr	r1, =card_stats
    add	r1, sl
    ldr	r2, [r1, #0]
    ldr	r1, =CardStats_def_MASK
    and	r2, r1
    lsl	r1, r2, #2
    add	r1, r1, r2
    lsl	r1, r1, #1
    movs	r2, #4
    movs	r3, #0
    bl	WriteNumberToBgMap
    b	.L_skip_16
    .ltorg
.L_skip_2:
    ldr	r7, =VRAM + 0x1D4
    mov	sl, r1
    mov	r3, r8
    lsl	r3, r3, #6
    str	r3, [sp, #0]
    mov	r4, r8
    lsl	r4, r4, #10
    str	r4, [sp, #4]
    movs	r0, #0
    movs	r4, #11
.L_loop_9:
    strh	r0, [r7, #0]
    add	r7, #2
    sub	r4, #1
    cmp	r4, #0
    bge	.L_loop_9
    ldr	r7, =VRAM + 0x29E
    movs	r2, #0
    add	r1, r7, #0
    add	r1, #64
    add	r0, r7, #0
    movs	r4, #4
.L_loop_10:
    strh	r2, [r0, #0]
    strh	r2, [r1, #0]
    add	r1, #2
    add	r0, #2
    sub	r4, #1
    cmp	r4, #0
    bge	.L_loop_10
    ldr	r7, =VRAM + 0x2AA
    movs	r2, #0
    add	r1, r7, #0
    add	r1, #64
    add	r0, r7, #0
    movs	r4, #1
.L_loop_11:
    strh	r2, [r0, #0]
    strh	r2, [r1, #0]
    add	r1, #2
    add	r0, #2
    sub	r4, #1
    cmp	r4, #0
    bge	.L_loop_11
    ldr	r0, =card_stats
    add	r0, sl
    ldr	r1, [r0, #0]
    movs	r0, #248
    lsl	r0, r0, #17
    and	r0, r1
    lsr	r0, r0, #20
    cmp	r0, #22
    beq	.L_skip_17
    cmp	r0, #21
    beq	.L_skip_18
    lsr	r0, r1, #29
    sub	r0, #2
    lsl	r0, r0, #7
    ldr	r1, =icon_attribute_large_light
    add	r1, r0, r1
    b	.L_skip_19
    .ltorg
.L_skip_18:
    ldr	r1, =icon_attribute_large_trap
    b	.L_skip_19
    .ltorg
.L_skip_17:
    ldr	r1, =icon_attribute_large_spell
.L_skip_19:
    ldr	r0, =VRAM + 0x5700
    movs	r2, #128
    bl	LoadDataInWordChuncks
    ldr	r0, =card_stats
    add	r0, sl
    ldr	r1, [r0, #0]
    movs	r0, #248
    lsl	r0, r0, #17
    and	r0, r1
    lsr	r0, r0, #20
    cmp	r0, #22
    beq	.L_skip_20
    cmp	r0, #21
    beq	.L_skip_21
    lsr	r0, r1, #29
    sub	r0, #2
    lsl	r0, r0, #5
    ldr	r1, =icon_attribute_large_light_pal
    add	r1, r0, r1
    b	.L_skip_22
    .ltorg
.L_skip_21:
    ldr	r1, =icon_attribute_large_trap_pal
    b	.L_skip_22
    .ltorg
.L_skip_20:
    ldr	r1, =icon_attribute_large_spell_pal
.L_skip_22:
    ldr	r0, =PLTT + 0x80
    movs	r2, #32
    bl	LoadDataInWordChuncks
    ldr	r7, =VRAM + 0x294
    movs	r5, #184
    movs	r0, #128
    lsl	r0, r0, #7
    add	r6, r0, #0
    movs	r4, #1
.L_loop_13:
    add	r2, r7, #0
.L_loop_14:
    movs	r3, #1
.L_loop_12:
    add	r1, r5, #0
    add	r0, r1, #1
    lsl	r0, r0, #16
.L_loop_15:
    lsr	r5, r0, #16
    orr	r1, r6
    strh	r1, [r2, #0]
    add	r2, #2
    sub	r3, #1
    cmp	r3, #0
    bge	.L_loop_12
    add	r7, #64
    sub	r4, #1
    cmp	r4, #0
    bge	.L_loop_13
    ldr	r0, =card_stats
    mov	r1, sl
    add	r4, r1, r0
    ldr	r0, [r4, #0]
    movs	r6, #224
    lsl	r6, r6, #12
    and	r0, r6
    lsr	r1, r0, #17
    cmp	r1, #0
    beq	.L_skip_23
    ldr	r0, =VRAM + 0x5780
    sub	r1, #1
    lsl	r1, r1, #7
    ldr	r2, =icon_spell_trap_counter
    add	r1, r1, r2
    movs	r2, #128
    bl	LoadDataInWordChuncks
    ldr	r0, =PLTT + 0xA0
    ldr	r1, =icon_spell_trap_pal
    movs	r2, #32
    bl	LoadDataInWordChuncks
.L_skip_23:
    ldr	r7, =VRAM + 0x298
    movs	r5, #188
    ldr	r0, [r4, #0]
    and	r0, r6
    movs	r4, #1
    lsr	r6, r0, #17
    movs	r2, #160
    lsl	r2, r2, #7
    mov	ip, r2
.L_loop_17:
    add	r2, r7, #0
    add	r3, r7, #2
.L_loop_16:
    cmp	r6, #0
    beq	.L_skip_24
    add	r1, r5, #0
    add	r0, r1, #1
    lsl	r0, r0, #16
    lsr	r5, r0, #16
    mov	r0, ip
    orr	r1, r0
    strh	r1, [r2, #0]
    b	.L_skip_25
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_24:
    strh	r6, [r2, #0]
.L_skip_25:
    add	r2, #2
    cmp	r2, r3
    ble	.L_loop_16
    add	r7, #64
    sub	r4, #1
    cmp	r4, #0
    bge	.L_loop_17
.L_skip_16:
    ldr	r7, =VRAM + 0xA00
    movs	r5, #144
    lsl	r5, r5, #1
    movs	r1, #128
    lsl	r1, r1, #6
    mov	r9, r1
    movs	r2, #0
    mov	r8, r2
    movs	r4, #1
.L_loop_19:
    movs	r3, #64
    add	r3, r3, r7
    mov	ip, r3
    add	r2, r7, #0
    add	r6, r2, #0
    add	r6, #48
    add	r3, r2, #0
    add	r3, #62
.L_loop_18:
    cmp	r2, r6
    bgt	.L_skip_26
    add	r1, r5, #0
    add	r0, r1, #1
    lsl	r0, r0, #16
    lsr	r5, r0, #16
    mov	r0, r9
    orr	r1, r0
    strh	r1, [r2, #0]
    b	.L_skip_27
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_26:
    mov	r1, r8
    strh	r1, [r2, #0]
    add	r0, r5, #1
    lsl	r0, r0, #16
    lsr	r5, r0, #16
.L_skip_27:
    add	r2, #2
    cmp	r2, r3
    ble	.L_loop_18
    mov	r7, ip
    add	r0, r5, #0
    add	r0, #32
    lsl	r0, r0, #16
    lsr	r5, r0, #16
    sub	r4, #1
    cmp	r4, #0
    bge	.L_loop_19
    ldr	r0, =VRAM + 0x6400
    movs	r1, #128
    lsl	r1, r1, #5
    bl	FastClearMemory
    ldr	r2, =CardTrade
    ldr	r0, [r2, #8]
    ldr	r1, =0xFFF00FFF
    and	r0, r1
    movs	r1, #208
    lsl	r1, r1, #12
    orr	r0, r1
    str	r0, [r2, #8]
    ldr	r1, =REG_BG1HOFS
    lsl	r0, r0, #12
    asr	r0, r0, #24
    strh	r0, [r1, #0]
    movs	r0, #64
    movs	r1, #2
    movs	r2, #1
    movs	r3, #3
    bl	InitTextCanvasWrap
    ldr	r2, =TextState
    movs	r1, #2
    ldrb	r3, [r2, #8]
    orr	r1, r3
    strb	r1, [r2, #8]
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
    ldr	r0, =rom_game_code + 0x2
    ldrh	r0, [r0, #0]
    lsr	r0, r0, #8
    cmp	r0, #74
    bne	.L_skip_28
    ldr	r1, =SaveData
    movs	r0, #1
    ldrb	r1, [r1, #1]
    and	r0, r1
    cmp	r0, #0
    beq	.L_skip_28
    ldr	r0, =card_name_offsets_jp
    add	r0, sl
    ldr	r1, [r0, #0]
    ldr	r0, =card_names_jp
    b	.L_skip_29
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_28:
    ldr	r0, =card_name_offsets_lookup
    add	r0, sl
    ldr	r1, [r0, #0]
    ldr	r0, =card_names
.L_skip_29:
    add	r3, r1, r0
    movs	r0, #2
    movs	r1, #2
    ldr	r2, =0x00002008
    bl	DrawText
    ldr	r0, =rom_game_code + 0x2
    ldrh	r0, [r0, #0]
    lsr	r0, r0, #8
    cmp	r0, #74
    bne	.L_skip_30
    ldr	r1, =SaveData
    movs	r0, #1
    ldrb	r1, [r1, #1]
    and	r0, r1
    cmp	r0, #0
    beq	.L_skip_30
    ldr	r0, =card_name_offsets_jp
    add	r0, sl
    ldr	r1, [r0, #0]
    ldr	r0, =card_names_jp
    b	.L_skip_31
    .ltorg
.L_skip_30:
    ldr	r0, =card_name_offsets_lookup
    add	r0, sl
    ldr	r1, [r0, #0]
    ldr	r0, =card_names
.L_skip_31:
    add	r3, r1, r0
    movs	r0, #2
    movs	r1, #2
    movs	r2, #7
    bl	DrawText
    ldr	r0, =VRAM + 0x6400
    movs	r1, #0
    bl	CopyTextToBg
    ldr	r0, =rom_game_code + 0x2
    ldrh	r0, [r0, #0]
    lsr	r0, r0, #8
    cmp	r0, #74
    bne	.L_skip_32
    ldr	r1, =SaveData
    movs	r0, #1
    ldrb	r1, [r1, #1]
    and	r0, r1
    cmp	r0, #0
    beq	.L_skip_32
    ldr	r0, =card_name_offsets_jp
    add	r0, sl
    ldr	r1, [r0, #0]
    ldr	r0, =card_names_jp
    b	.L_skip_33
    .ltorg
.L_skip_32:
    ldr	r0, =card_name_offsets_lookup
    add	r0, sl
    ldr	r1, [r0, #0]
    ldr	r0, =card_names
.L_skip_33:
    add	r0, r1, r0
    bl	GetTextWidth
    add	r1, r0, #0
    movs	r0, #7
    and	r0, r1
    cmp	r0, #0
    beq	.L_skip_34
    add	r0, r1, #0
    cmp	r1, #0
    bge	.L_skip_35
    add	r0, r1, #7
.L_skip_35:
    asr	r0, r0, #3
    add	r2, r0, #1
    b	.L_skip_36
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_34:
    add	r0, r1, #0
    cmp	r1, #0
    bge	.L_skip_37
    add	r0, r1, #7
.L_skip_37:
    asr	r2, r0, #3
.L_skip_36:
    cmp	r1, #189
    ble	.L_skip_38
    ldr	r1, =CardTrade
    movs	r0, #31
    ldrb	r4, [r1, #11]
    and	r0, r4
    strb	r0, [r1, #11]
    movs	r0, #32
    neg	r0, r0
    ldrb	r3, [r1, #12]
    and	r0, r3
    strb	r0, [r1, #12]
    movs	r0, #255
    and	r2, r0
    lsl	r2, r2, #5
    ldr	r0, =0xFFFFE01F
    ldrh	r4, [r1, #10]
    and	r0, r4
    orr	r0, r2
    strh	r0, [r1, #10]
    movs	r0, #16
    ldrb	r2, [r1, #10]
    orr	r0, r2
    b	.L_skip_39
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_38:
    ldr	r1, .L_pool_1
    movs	r0, #17
    neg	r0, r0
    ldrb	r3, [r1, #10]
    and	r0, r3
.L_skip_39:
    strb	r0, [r1, #10]
    ldr	r0, =OBJ_PLTT + 0x80
    ldr	r1, =card_thumb_palettes
    ldr	r4, [sp, #0]
    add	r1, r4, r1
    movs	r2, #64
    bl	LoadDataInWordChuncks
    ldr	r0, =card_thumb_bitmaps
    ldr	r1, [sp, #4]
    add	r5, r1, r0
    ldr	r7, =OBJ_VRAM + 0x1D00
    movs	r4, #0
    ldr	r2, =card_stats
    mov	r9, r2
    ldr	r3, =ui_card_info_frame_small_pal_normal
    mov	ip, r3
    ldr	r0, =0x00004040
    add	r1, r0, #0
    movs	r2, #128
    lsl	r2, r2, #3
    mov	r8, r2
.L_loop_21:
    add	r6, r4, #1
    add	r2, r7, #0
    movs	r3, #127
.L_loop_20:
    ldrh	r4, [r5, #0]
.L_skip_40:
    add	r0, r1, r4
    strh	r0, [r2, #0]
    add	r5, #2
    add	r2, #2
    sub	r3, #1
    cmp	r3, #0
    bge	.L_loop_20
    add	r7, r8
    add	r4, r6, #0
    cmp	r4, #3
    ble	.L_loop_21
    mov	r0, sl
    add	r0, r9
    ldr	r2, [r0, #0]
    movs	r0, #248
    lsl	r0, r0, #17
    and	r0, r2
    lsr	r0, r0, #20
    cmp	r0, #22
    beq	.L_skip_41
    cmp	r0, #21
    beq	.L_skip_42
    movs	r0, #192
    lsl	r0, r0, #12
    and	r2, r0
    lsr	r0, r2, #18
    b	.L_skip_43
.L_pool_1:
    .word CardTrade
    .ltorg
.L_skip_42:
    movs	r0, #8
    b	.L_skip_43
.L_skip_41:
    movs	r0, #7
.L_skip_43:
    cmp	r0, #8
    bgt	.L_skip_44
    cmp	r0, #7
    blt	.L_skip_44
    mov	r0, sl
    add	r0, r9
    ldr	r1, [r0, #0]
    movs	r0, #248
    lsl	r0, r0, #17
    and	r0, r1
    lsr	r0, r0, #20
    cmp	r0, #22
    beq	.L_skip_45
    cmp	r0, #21
    beq	.L_skip_46
    movs	r0, #192
    lsl	r0, r0, #12
    and	r1, r0
    lsl	r0, r1, #6
    movs	r1, #253
    lsl	r1, r1, #24
    add	r0, r0, r1
    lsr	r0, r0, #24
    b	.L_skip_47
.L_skip_46:
    movs	r0, #5
    b	.L_skip_47
.L_skip_45:
    movs	r0, #4
    b	.L_skip_47
.L_skip_44:
    mov	r0, sl
    add	r0, r9
    ldr	r1, [r0, #0]
    movs	r0, #248
    lsl	r0, r0, #17
    and	r0, r1
    lsr	r0, r0, #20
    cmp	r0, #22
    beq	.L_skip_48
    cmp	r0, #21
    beq	.L_skip_49
    movs	r0, #192
    lsl	r0, r0, #12
    and	r1, r0
    lsr	r0, r1, #18
    b	.L_skip_47
.L_skip_49:
    movs	r0, #8
    b	.L_skip_47
.L_skip_48:
    movs	r0, #7
.L_skip_47:
    add	r1, r0, #0
    ldr	r0, =OBJ_PLTT + 0x60
    lsl	r1, r1, #5
    add	r1, ip
    movs	r2, #32
    bl	LoadDataInWordChuncks
    ldr	r0, =OBJ_VRAM + 0x1C00
    ldr	r1, =ui_card_info_frame_small
    movs	r2, #8
    movs	r3, #8
    bl	LoadTiles2D
    add	sp, #8
    pop	{r3, r4, r5}
    mov	r8, r3
    mov	r9, r4
    mov	sl, r5
    pop	{r4, r5, r6, r7}
    pop	{r0}
    bx	r0
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
