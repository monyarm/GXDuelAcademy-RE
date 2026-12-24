.file "loadDuelResults.S"
.thumb
LoadDuelResults:
    push	{r4, r5, r6, r7, lr}
    mov	r7, r8
    push	{r7}
    sub	sp, #4
    lsl	r0, r0, #16
    lsr	r6, r0, #16
    ldr	r5, =DuelEndScreen
    add	r0, r5, #0
    movs	r1, #28
    bl	FastClearMemory
    movs	r0, #192
    lsl	r0, r0, #19
    movs	r1, #128
    lsl	r1, r1, #6
    bl	FastClearMemory
    bl	BgResetOffsets
    bl	FadeScreenToBlack
    ldr	r0, =SpecialWinScreen
    bl	SetTextCanvas
    ldr	r0, =ScreenWork
    bl	ClearSprites
    movs	r0, #1
    add	r1, r6, #0
    and	r1, r0
    movs	r0, #2
    neg	r0, r0
    ldrb	r2, [r5, #0]
    and	r0, r2
    orr	r0, r1
    strb	r0, [r5, #0]
    movs	r1, #128
    lsl	r1, r1, #19
    movs	r0, #0
    strh	r0, [r1, #0]
    ldr	r3, =SysState
    mov	r8, r3
    movs	r1, #186
    lsl	r1, r1, #1
    add	r1, r8
    movs	r7, #0
    movs	r0, #1
    strh	r0, [r1, #0]
    ldr	r1, =REG_BG0CNT
    movs	r0, #4
    strh	r0, [r1, #0]
    add	r1, #2
    ldr	r2, =0x00000105
    add	r0, r2, #0
    strh	r0, [r1, #0]
    add	r1, #2
    ldr	r3, =0x0000820A
    add	r0, r3, #0
    strh	r0, [r1, #0]
    add	r1, #2
    ldr	r2, =0x00000407
    add	r0, r2, #0
    strh	r0, [r1, #0]
    ldr	r0, =PLTT + 0x20
    ldr	r1, =bg_menu_b_pal_0
    movs	r2, #32
    bl	LoadDataInWordChuncks
    movs	r0, #160
    lsl	r0, r0, #19
    ldr	r1, =ui_system_debug_font_pal
    movs	r2, #32
    bl	LoadDataInWordChuncks
    ldr	r0, =PLTT + 0x8
    strh	r7, [r0, #0]
    ldr	r0, =OBJ_PLTT + 0x20
    ldr	r1, =ui_duel_number_glyphs_pal_token
    movs	r2, #32
    bl	LoadDataInWordChuncks
    ldr	r0, =VRAM + 0x4020
    ldr	r1, =bg_menu_b
    movs	r2, #158
    lsl	r2, r2, #4
    bl	LoadDataInWordChuncks
    ldr	r0, =OBJ_VRAM + 0x40
    ldr	r1, =ui_scroll_arrows
    movs	r2, #2
    movs	r3, #1
    bl	LoadTiles2D
    ldr	r0, =VRAM + 0x8000
    movs	r1, #32
    bl	FastClearMemory
    ldr	r0, =VRAM + 0x2000
.L_loop:
    ldr	r1, =bg_menu_b_map_1
    ldr	r4, =0x0000141E
    str	r7, [sp, #0]
    add	r2, r4, #0
    movs	r3, #1
    bl	CopyScreenMap
    ldr	r1, =bg_menu_b_map_0
    cmp	r6, #0
    beq	.L_skip
    ldr	r1, =bg_menu_b_map_2
.L_skip:
    str	r7, [sp, #0]
    ldr	r0, =VRAM + 0x800
    add	r2, r4, #0
    movs	r3, #1
    bl	CopyScreenMap
    movs	r0, #130
    lsl	r0, r0, #2
    add	r0, r8
    ldrb	r0, [r0, #0]
    lsl	r0, r0, #29
    lsr	r0, r0, #29
    cmp	r0, #3
    beq	.L_skip_2
    cmp	r0, #3
    bgt	.L_skip_3
    cmp	r0, #2
    beq	.L_skip_4
    b	.L_skip_5
    .ltorg
.L_skip_3:
    cmp	r0, #5
    beq	.L_skip_6
    b	.L_skip_5
.L_skip_4:
    cmp	r6, #0
    beq	.L_skip_7
    ldr	r0, =str_duel_results
    bl	DrawResultTitle
    bl	CalculateDP
    b	.L_skip_8
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_7:
    ldr	r0, =str_mid_duel_progress
    bl	DrawResultTitle
    bl	F_0808A4F8
    b	.L_skip_8
    .ltorg
.L_skip_2:
    ldr	r0, =str_timed_duel_results
    bl	DrawResultTitle
    bl	F_0808B51C
    b	.L_skip_8
    .ltorg
.L_skip_6:
    cmp	r6, #0
    beq	.L_skip_9
    ldr	r0, =str_practical_exam_decision
    bl	DrawResultTitle
    bl	F_0808A45C
    b	.L_skip_8
    .ltorg
.L_skip_9:
    ldr	r0, =str_practical_exam_progress
    bl	DrawResultTitle
    bl	F_0808A444
.L_skip_8:
    strh	r0, [r5, #2]
.L_skip_5:
    ldr	r4, =DuelEndScreen + 8
    ldr	r1, =ui_scroll_arrows_layout
    ldr	r2, =0x00020001
    add	r0, r4, #0
    movs	r3, #1
    bl	ObjAnimeInit
    movs	r0, #1
    ldrb	r3, [r4, #19]
    orr	r0, r3
    strb	r0, [r4, #19]
    sub	r4, #8
    movs	r0, #1
    ldrb	r1, [r4, #0]
    and	r0, r1
    movs	r1, #24
    cmp	r0, #0
    beq	.L_skip_10
    movs	r1, #56
.L_skip_10:
    strh	r1, [r4, #4]
    ldr	r1, =REG_BG2VOFS
    ldrh	r4, [r4, #4]
    neg	r0, r4
    strh	r0, [r1, #0]
    add	r1, #38
    movs	r0, #240
    strh	r0, [r1, #0]
    movs	r1, #15
    cmp	r6, #0
    beq	.L_skip_11
    movs	r1, #54
.L_skip_11:
    ldr	r0, =REG_WIN0V
    strh	r1, [r0, #0]
    ldr	r1, =REG_WININ
    movs	r0, #43
    strh	r0, [r1, #0]
    add	r1, #2
    movs	r0, #63
    strh	r0, [r1, #0]
    movs	r2, #128
    lsl	r2, r2, #19
    ldrh	r0, [r2, #0]
    movs	r3, #252
    lsl	r3, r3, #6
    add	r1, r3, #0
    orr	r0, r1
    strh	r0, [r2, #0]
    movs	r0, #1
    add	sp, #4
    pop	{r3}
    mov	r8, r3
    pop	{r4, r5, r6, r7}
    pop	{r1}
    bx	r1
    .ltorg
