.file "_F_080BA538.S"
.thumb
F_080BA538:
    push	{r4, lr}
    ldr	r0, =VRAM + 0x1800
    movs	r1, #128
    lsl	r1, r1, #4
    bl	FastClearMemory
    ldr	r1, =REG_BG1CNT
    movs	r2, #193
    lsl	r2, r2, #2
    add	r0, r2, #0
    strh	r0, [r1, #0]
    movs	r2, #128
    lsl	r2, r2, #19
    ldrh	r0, [r2, #0]
    movs	r3, #128
    lsl	r3, r3, #2
    add	r1, r3, #0
    orr	r0, r1
    strh	r0, [r2, #0]
    ldr	r0, =REG_BG1HOFS
    movs	r1, #0
    strh	r1, [r0, #0]
    add	r0, #2
    strh	r1, [r0, #0]
    movs	r0, #18
    movs	r1, #8
    movs	r2, #1
    movs	r3, #2
    bl	InitTextCanvasWrap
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
    movs	r4, #2
    neg	r4, r4
    add	r0, r4, #0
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
    ldr	r0, =PLTT + 0x1E0
    ldr	r1, =ui_duel_number_glyphs_pal_token
    movs	r2, #32
    bl	LoadDataInWordChuncks
    ldr	r2, =UnkRam_02028250
    movs	r0, #65
    neg	r0, r0
    ldrb	r1, [r2, #3]
    and	r0, r1
    movs	r1, #127
    and	r0, r1
    strb	r0, [r2, #3]
    ldrb	r3, [r2, #4]
    and	r4, r3
    strb	r4, [r2, #4]
    movs	r0, #0
    strh	r0, [r2, #6]
    movs	r0, #15
    ldrb	r1, [r2, #10]
    orr	r0, r1
    strb	r0, [r2, #10]
    pop	{r4}
    pop	{r0}
    bx	r0
    .ltorg
