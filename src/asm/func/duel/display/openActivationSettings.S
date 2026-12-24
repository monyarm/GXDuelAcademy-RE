.file "openActivationSettings.S"
.thumb
OpenActivationSettings:
    push	{r4, r5, r6, r7, lr}
    mov	r7, sl
    mov	r6, r9
    mov	r5, r8
    push	{r5, r6, r7}
    sub	sp, #8
    lsl	r0, r0, #16
    lsr	r0, r0, #16
    lsl	r2, r2, #16
    lsr	r2, r2, #16
    str	r2, [sp, #4]
    bl	InitActivationSettings
    ldr	r2, =ScreenWork
    movs	r0, #1
    ldr	r1, [sp, #4]
    and	r1, r0
    movs	r0, #2
    neg	r0, r0
    ldrb	r3, [r2, #1]
    and	r0, r3
    orr	r0, r1
    strb	r0, [r2, #1]
    movs	r0, #192
    lsl	r0, r0, #19
    movs	r1, #128
    lsl	r1, r1, #6
    bl	FastClearMemory
    bl	BgResetOffsets
    ldr	r0, =ScreenWork + 0x20
    bl	SetTextCanvas
    ldr	r0, =UnkRam_0203B0E0
    bl	ClearSprites
    movs	r1, #128
    lsl	r1, r1, #19
    movs	r0, #0
    strh	r0, [r1, #0]
    ldr	r0, =SysState
    movs	r1, #186
    lsl	r1, r1, #1
    add	r0, r0, r1
    movs	r1, #1
    strh	r1, [r0, #0]
    ldr	r1, =REG_BG0CNT
    movs	r0, #6
    strh	r0, [r1, #0]
    add	r1, #2
    movs	r2, #134
    lsl	r2, r2, #1
    add	r0, r2, #0
    strh	r0, [r1, #0]
    add	r1, #2
    ldr	r3, =0x00000205
    add	r0, r3, #0
    strh	r0, [r1, #0]
    add	r1, #2
    ldr	r2, =0x00000307
    add	r0, r2, #0
    strh	r0, [r1, #0]
    ldr	r3, [sp, #4]
    cmp	r3, #0
    beq	.L_skip
    ldr	r0, =OBJ_PLTT
    ldr	r4, =ui_duel_number_glyphs_pal_token
    add	r1, r4, #0
    movs	r2, #64
    bl	LoadDataInWordChuncks
    ldr	r0, =OBJ_PLTT + 0x40
    add	r4, #128
    add	r1, r4, #0
    movs	r2, #32
    bl	LoadDataInWordChuncks
    ldr	r0, =OBJ_VRAM + 0x7180
    ldr	r1, =ui_duel_small_digits
    movs	r2, #10
    movs	r3, #1
    bl	LoadTiles2D
    ldr	r0, =OBJ_VRAM + 0x69C0
    ldr	r5, =ui_duel_timer
    movs	r4, #4
    str	r4, [sp, #0]
    add	r1, r5, #0
    movs	r2, #4
    movs	r3, #2
    bl	CopyTilesToObjColumns
    ldr	r0, =OBJ_VRAM + 0x6A40
    movs	r2, #128
    lsl	r2, r2, #1
    add	r1, r5, r2
    str	r4, [sp, #0]
    movs	r2, #2
    movs	r3, #2
    bl	CopyTilesToObjColumns
    ldr	r6, =OBJ_VRAM + 0x69A0
    movs	r3, #160
    lsl	r3, r3, #1
    add	r7, r5, r3
    movs	r0, #224
    lsl	r0, r0, #1
    add	r0, r0, r5
    mov	sl, r0
    movs	r1, #240
    mov	r9, r1
    movs	r2, #15
    mov	ip, r2
    movs	r3, #15
    mov	r8, r3
    movs	r5, #1
.L_loop_2:
    movs	r4, #7
.L_loop:
    ldrh	r3, [r7, #0]
    lsr	r0, r3, #8
    add	r2, r0, #0
    mov	r1, r9
    and	r2, r1
    lsr	r2, r2, #4
    mov	r1, ip
    and	r2, r1
    mov	r1, r8
    and	r0, r1
    lsl	r0, r0, #4
    orr	r2, r0
    mov	r1, r9
    and	r1, r3
    lsr	r1, r1, #4
    mov	r0, ip
    and	r1, r0
    mov	r0, r8
    and	r0, r3
    lsl	r0, r0, #4
    orr	r1, r0
    lsl	r1, r1, #8
    orr	r2, r1
    strh	r2, [r6, #2]
    ldrh	r3, [r7, #2]
    lsr	r0, r3, #8
    add	r2, r0, #0
    mov	r1, r9
    and	r2, r1
    lsr	r2, r2, #4
    mov	r1, ip
    and	r2, r1
    mov	r1, r8
    and	r0, r1
    lsl	r0, r0, #4
    orr	r2, r0
    mov	r1, r9
    and	r1, r3
    lsr	r1, r1, #4
    mov	r0, ip
    and	r1, r0
    mov	r0, r8
    and	r0, r3
    lsl	r0, r0, #4
    orr	r1, r0
    lsl	r1, r1, #8
    orr	r2, r1
    strh	r2, [r6, #0]
    add	r6, #4
    add	r7, #4
    sub	r4, #1
    cmp	r4, #0
    bge	.L_loop
    mov	r7, sl
    ldr	r6, =OBJ_VRAM + 0x6DA0
    sub	r5, #1
    cmp	r5, #0
    bge	.L_loop_2
.L_skip:
    movs	r0, #160
    lsl	r0, r0, #19
    ldr	r5, =ui_system_debug_font_pal
    add	r1, r5, #0
    movs	r2, #32
    bl	LoadDataInWordChuncks
    ldr	r6, =PLTT + 0x10
    movs	r4, #0
    strh	r4, [r6, #0]
    ldr	r0, =PLTT + 0x140
    ldr	r1, =bg_menu_a_pal_0
    movs	r2, #128
    bl	LoadDataInWordChuncks
    ldr	r0, =OBJ_PLTT + 0x140
    ldr	r1, =ui_duel_checkbox_pal
    movs	r2, #32
    bl	LoadDataInWordChuncks
    ldr	r0, =OBJ_PLTT + 0xE0
    add	r1, r5, #0
    movs	r2, #32
    bl	LoadDataInWordChuncks
    ldr	r6, =OBJ_PLTT + 0xF0
    strh	r4, [r6, #0]
    sub	r6, #14
    strh	r4, [r6, #0]
    add	r6, #26
    ldr	r1, =0x00007BDE
    add	r0, r1, #0
    strh	r0, [r6, #0]
    ldr	r2, =card_stats
    ldr	r0, =ScreenWork
    ldrh	r0, [r0, #8]
    lsl	r1, r0, #20
    lsr	r0, r1, #18
    add	r0, r0, r2
    ldr	r0, [r0, #0]
    movs	r3, #248
    lsl	r3, r3, #17
    and	r0, r3
    lsr	r0, r0, #20
    cmp	r0, #22
    beq	.L_skip_2
.L_loop_3:
    lsr	r0, r1, #18
    add	r0, r0, r2
    ldr	r0, [r0, #0]
    and	r0, r3
    lsr	r0, r0, #20
    cmp	r0, #21
    beq	.L_skip_3
    lsr	r0, r1, #18
    add	r0, r0, r2
    ldr	r0, [r0, #0]
    lsr	r0, r0, #29
    sub	r0, #2
    lsl	r0, r0, #5
    ldr	r1, =icon_attribute_large_light_pal
    add	r1, r0, r1
    b	.L_skip_4
    .ltorg
.L_skip_3:
    ldr	r1, =icon_attribute_large_trap_pal
    b	.L_skip_4
    .ltorg
.L_skip_2:
    ldr	r1, =icon_attribute_large_spell_pal
.L_skip_4:
    ldr	r0, =OBJ_PLTT + 0x1C0
    movs	r2, #32
    bl	LoadDataInWordChuncks
    ldr	r0, =VRAM + 0x4040
    ldr	r1, =bg_menu_a
    movs	r2, #218
    lsl	r2, r2, #4
    bl	LoadDataInWordChuncks
    ldr	r2, =card_stats
    ldr	r0, =ScreenWork
    ldrh	r0, [r0, #8]
    lsl	r1, r0, #20
    lsr	r0, r1, #18
    add	r0, r0, r2
    ldr	r0, [r0, #0]
    movs	r3, #248
    lsl	r3, r3, #17
    and	r0, r3
    lsr	r0, r0, #20
    cmp	r0, #22
    beq	.L_skip_5
    lsr	r0, r1, #18
    add	r0, r0, r2
    ldr	r0, [r0, #0]
    and	r0, r3
    lsr	r0, r0, #20
    cmp	r0, #21
    beq	.L_skip_6
    lsr	r0, r1, #18
    add	r0, r0, r2
    ldr	r0, [r0, #0]
    lsr	r0, r0, #29
    sub	r0, #2
    lsl	r0, r0, #7
    ldr	r1, =icon_attribute_large_light
    add	r1, r0, r1
    b	.L_skip_7
    .ltorg
.L_skip_6:
    ldr	r1, =icon_attribute_large_trap
    b	.L_skip_7
    .ltorg
.L_skip_5:
    ldr	r1, =icon_attribute_large_spell
.L_skip_7:
    ldr	r0, =OBJ_VRAM + 0x6900
    movs	r2, #2
    movs	r3, #2
    bl	LoadTiles2D
    ldr	r0, =OBJ_VRAM + 0x4000
    ldr	r1, =ui_duel_checkbox
    movs	r2, #2
    movs	r3, #2
    bl	LoadTiles2D
    ldr	r6, =card_stats
    ldr	r5, =ScreenWork
    ldrh	r2, [r5, #8]
    lsl	r0, r2, #20
    lsr	r0, r0, #18
    add	r0, r0, r6
    ldr	r0, [r0, #0]
    movs	r4, #224
    lsl	r4, r4, #12
    and	r0, r4
    cmp	r0, #0
    beq	.L_skip_8
    ldr	r0, =OBJ_PLTT + 0x1E0
    ldr	r1, =icon_spell_trap_pal
    movs	r2, #32
    bl	LoadDataInWordChuncks
    ldr	r0, =OBJ_VRAM + 0x6940
    ldrh	r5, [r5, #8]
    lsl	r1, r5, #20
    lsr	r1, r1, #18
    add	r1, r1, r6
    ldr	r1, [r1, #0]
    and	r1, r4
    lsr	r1, r1, #10
    sub	r1, #128
    ldr	r2, =icon_spell_trap_counter
    add	r1, r1, r2
    movs	r2, #2
    movs	r3, #2
    bl	LoadTiles2D
    b	.L_skip_9
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_8:
    ldr	r0, =OBJ_VRAM + 0x6940
    movs	r1, #64
    bl	FastClearMemory
    ldr	r0, =OBJ_VRAM + 0x6D40
    movs	r1, #64
    bl	FastClearMemory
.L_skip_9:
    movs	r0, #12
    movs	r1, #2
    bl	InitTextCanvas
    ldr	r2, =TextState
.ifdef REGION_JP
    @ JP tests the save option bits instead of the cartridge game-code character.
    ldr	r0, =SaveData
    movs	r1, #7
    ldrb	r0, [r0, #0]
    and	r1, r0
    neg	r1, r1
    lsr	r1, r1, #31
    movs	r0, #2
    neg	r0, r0
.else
    ldr	r0, =rom_game_code + 0x2
    ldrh	r0, [r0, #0]
    lsr	r1, r0, #8
    movs	r0, #74
    eor	r1, r0
    neg	r1, r1
    lsr	r1, r1, #31
    sub	r0, #76
.endif
    ldrb	r3, [r2, #8]
    and	r0, r3
    orr	r0, r1
    movs	r1, #3
    neg	r1, r1
    and	r0, r1
    strb	r0, [r2, #8]
    ldr	r1, =font_desc_glyphs
    lsl	r0, r0, #31
    lsr	r0, r0, #31
    lsl	r0, r0, #3
    add	r0, r0, r1
    ldr	r0, [r0, #0]
    str	r0, [r2, #4]
    ldr	r2, =0x00002008
    ldr	r4, =str_activation_setting
    movs	r0, #2
    movs	r1, #4
    add	r3, r4, #0
    bl	DrawText
    movs	r0, #2
    movs	r1, #4
    movs	r2, #7
    add	r3, r4, #0
    bl	DrawText
    ldr	r0, =OBJ_VRAM + 0x5000
    movs	r1, #0
    bl	CopyTextToObj
    ldr	r0, [sp, #4]
    bl	F_0808C2F8
    ldr	r6, =VRAM + 0x1000
    ldr	r7, =bg_menu_a_map_0
    ldr	r0, =ScreenWork
    mov	r8, r0
    ldr	r1, =bg_menu_a_map_1
    mov	r9, r1
    ldr	r3, =0x000003FF
    movs	r5, #19
.L_loop_5:
    add	r2, r6, #0
    movs	r4, #29
.L_loop_4:
    ldrh	r1, [r7, #0]
    add	r0, r3, #0
    and	r0, r1
    cmp	r0, #0
    beq	.L_skip_10
    add	r0, r1, #1
    strh	r0, [r2, #0]
.L_skip_10:
    add	r7, #2
    add	r2, #2
    sub	r4, #1
    cmp	r4, #0
    bge	.L_loop_4
    add	r6, #64
    sub	r5, #1
    cmp	r5, #0
    bge	.L_loop_5
    ldr	r6, =VRAM + 0x1800
    mov	r7, r9
    ldr	r3, =0x000003FF
    movs	r5, #31
.L_loop_7:
    add	r2, r6, #0
    movs	r4, #29
.L_loop_6:
    ldrh	r1, [r7, #0]
    add	r0, r3, #0
    and	r0, r1
    cmp	r0, #0
    beq	.L_skip_11
    add	r0, r1, #1
    strh	r0, [r2, #0]
.L_skip_11:
    add	r7, #2
    add	r2, #2
    sub	r4, #1
    cmp	r4, #0
    bge	.L_loop_6
    add	r6, #64
    sub	r5, #1
    cmp	r5, #0
    bge	.L_loop_7
    ldr	r6, =VRAM + 0x784
    movs	r0, #111
    movs	r5, #1
.L_loop_9:
    add	r1, r6, #0
    movs	r4, #25
.L_loop_8:
    strh	r0, [r1, #0]
    add	r0, #1
    lsl	r0, r0, #16
    lsr	r0, r0, #16
    add	r1, #2
    sub	r4, #1
    cmp	r4, #0
    bge	.L_loop_8
    add	r6, #64
    sub	r5, #1
    cmp	r5, #0
    bge	.L_loop_9
    ldr	r6, =VRAM + 0x4
    movs	r0, #163
    movs	r5, #1
.L_loop_11:
    add	r1, r6, #0
    movs	r4, #25
.L_loop_10:
    strh	r0, [r1, #0]
    add	r0, #1
    lsl	r0, r0, #16
    lsr	r0, r0, #16
    add	r1, #2
    sub	r4, #1
    cmp	r4, #0
    bge	.L_loop_10
    add	r6, #64
    sub	r5, #1
    cmp	r5, #0
    bge	.L_loop_11
    ldr	r6, =VRAM + 0x84
    movs	r0, #215
    movs	r5, #27
.L_loop_13:
    add	r2, r6, #0
    add	r2, #64
    add	r1, r6, #0
    movs	r4, #25
.L_loop_12:
    strh	r0, [r1, #0]
    add	r0, #1
    lsl	r0, r0, #16
    lsr	r0, r0, #16
    add	r1, #2
    sub	r4, #1
    cmp	r4, #0
    bge	.L_loop_12
    add	r6, r2, #0
    sub	r5, #1
    cmp	r5, #0
    bge	.L_loop_13
    movs	r4, #0
    movs	r0, #7
    mov	r2, r8
    strh	r0, [r2, #2]
    sub	r0, #23
    ldrb	r3, [r2, #4]
    and	r0, r3
    movs	r1, #1
    orr	r0, r1
    strb	r0, [r2, #4]
    strh	r4, [r2, #6]
    bl	GetActivationSettingCount
    sub	r0, #2
    bl	DrawActivationSettingRow
    mov	r0, r8
    strh	r4, [r0, #2]
    bl	GetActivationSettingCount
    sub	r0, #1
    bl	DrawActivationSettingRow
    mov	r1, r8
    ldrh	r0, [r1, #2]
    add	r0, #1
    strh	r0, [r1, #2]
    movs	r5, #0
    mov	r4, r8
.L_loop_14:
    add	r0, r5, #0
    bl	DrawActivationSettingRow
    ldrh	r0, [r4, #2]
    add	r0, #1
    strh	r0, [r4, #2]
    add	r5, #1
    cmp	r5, #3
    ble	.L_loop_14
    ldr	r0, =ScreenWork
    movs	r2, #0
    movs	r1, #0
    strh	r1, [r0, #2]
    strb	r2, [r0, #0]
    strh	r1, [r0, #24]
    ldr	r0, =SysState
    movs	r2, #242
    lsl	r2, r2, #1
    add	r0, r0, r2
    ldr	r1, =UpdateActivationSettings+1
    str	r1, [r0, #0]
    bl	FadeScreenToBlack
    ldr	r0, =REG_WIN0H
    movs	r2, #240
    strh	r2, [r0, #0]
    ldr	r1, =REG_WIN0V
    ldr	r3, =0x00001030
    add	r0, r3, #0
    strh	r0, [r1, #0]
    ldr	r0, =REG_WIN1H
    strh	r2, [r0, #0]
    add	r1, #2
    ldr	r2, =0x000070A0
    add	r0, r2, #0
    strh	r0, [r1, #0]
    add	r1, #2
    ldr	r3, =0x00001F1F
    add	r0, r3, #0
    strh	r0, [r1, #0]
    add	r1, #2
    ldr	r2, =0x00001F3F
    add	r0, r2, #0
    strh	r0, [r1, #0]
    movs	r2, #128
    lsl	r2, r2, #19
    ldrh	r0, [r2, #0]
    sub	r3, #31
    add	r1, r3, #0
    orr	r0, r1
    strh	r0, [r2, #0]
    add	sp, #8
    pop	{r3, r4, r5}
    mov	r8, r3
    mov	r9, r4
    mov	sl, r5
    pop	{r4, r5, r6, r7}
    pop	{r0}
    bx	r0
    .ltorg
