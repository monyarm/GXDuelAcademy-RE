.file "loadCommandMenu.S"
.thumb
LoadCommandMenu:
    push	{r4, r5, r6, r7, lr}
    mov	r7, r9
    mov	r6, r8
    push	{r6, r7}
    lsl	r0, r0, #16
    lsr	r0, r0, #16
    mov	r9, r0
    movs	r0, #128
    lsl	r0, r0, #2
    mov	r8, r0
    ldr	r0, =CommandMenu
    movs	r1, #8
    bl	FastClearMemory
    ldr	r1, =DuelFieldState
    movs	r0, #32
    ldrh	r2, [r1, #4]
    orr	r0, r2
    strh	r0, [r1, #4]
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
    movs	r7, #1
.L_loop:
    mov	r0, r9
    asr	r0, r7
    movs	r1, #1
    and	r0, r1
    cmp	r0, #0
    bne	.L_skip
    b	.L_skip_2
.L_skip:
    sub	r0, r7, #1
    cmp	r0, #12
    bhi	.L_skip_3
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
    .word .L_case_9
    .word .L_case_10
    .word .L_case_11
    .word .L_case_12
    .word .L_case_13
.L_case:
    ldr	r5, =str_detail_screen
    b	.L_skip_4
    .ltorg
.L_case_2:
    ldr	r5, =str_defense_position
    b	.L_skip_4
    .ltorg
.L_case_3:
    ldr	r5, =str_attack_position
    b	.L_skip_4
    .ltorg
.L_case_4:
    ldr	r5, =str_flip_summon_2
    b	.L_skip_4
    .ltorg
.L_case_5:
    ldr	r5, =str_set
    b	.L_skip_4
    .ltorg
.L_case_6:
    ldr	r5, =ui_summon
    b	.L_skip_4
    .ltorg
.L_case_7:
    ldr	r5, =str_activate_effect
    b	.L_skip_4
    .ltorg
.L_case_8:
    ldr	r5, =ui_attack
    b	.L_skip_4
    .ltorg
.L_case_9:
    ldr	r5, =str_draw
    b	.L_skip_4
    .ltorg
.L_case_10:
    ldr	r5, =str_surrender
    b	.L_skip_4
    .ltorg
.L_case_11:
    ldr	r5, =ui_fusion
    b	.L_skip_4
    .ltorg
.L_case_12:
    ldr	r5, =str_special_summon_2
    b	.L_skip_4
    .ltorg
.L_case_13:
    ldr	r5, =str_activation_setting
.L_skip_4:
    add	r0, r5, #0
    bl	GetTextWidth
    add	r4, r0, #0
.L_skip_3:
    add	r4, #3
    ldr	r6, =CommandMenu
    ldrh	r0, [r6, #4]
    cmp	r4, r0
    ble	.L_skip_5
    strh	r4, [r6, #4]
.L_skip_5:
    movs	r0, #16
    movs	r1, #2
    bl	InitTextCanvas
    ldr	r2, =0x00002001
    movs	r0, #2
    movs	r1, #2
    add	r3, r5, #0
    bl	DrawText
    movs	r0, #2
    movs	r1, #2
    movs	r2, #14
    add	r3, r5, #0
    bl	DrawText
    mov	r1, r8
    lsl	r0, r1, #5
    ldr	r2, =OBJ_VRAM
    add	r0, r0, r2
    movs	r1, #0
    bl	CopyTextToObj
    mov	r0, r8
    add	r0, #64
    lsl	r0, r0, #16
    lsr	r0, r0, #16
    mov	r8, r0
    ldrh	r0, [r6, #6]
    add	r0, #1
    strh	r0, [r6, #6]
.L_skip_2:
    add	r7, #1
    cmp	r7, #15
    bgt	.L_skip_6
    b	.L_loop
.L_skip_6:
    ldr	r0, =OBJ_VRAM + 0x20
    ldr	r4, =ui_duel_slash
    add	r1, r4, #0
    movs	r2, #4
    movs	r3, #2
    bl	LoadTiles2D
    ldr	r0, =OBJ_VRAM + 0x40
    ldr	r3, =0xFFFFFF00
    add	r4, r4, r3
    add	r1, r4, #0
    movs	r2, #4
    movs	r3, #2
    bl	LoadTiles2D
    ldr	r0, =OBJ_VRAM + 0x3800
    ldr	r1, =ui_duel_command_icons
    movs	r2, #26
    movs	r3, #2
    bl	LoadTiles2D
    pop	{r3, r4}
    mov	r8, r3
    mov	r9, r4
    pop	{r4, r5, r6, r7}
    pop	{r0}
    bx	r0
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
