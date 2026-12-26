.file "openPdaCalendar.S"
.thumb
OpenPdaCalendar:
    push	{r4, r5, r6, r7, lr}
    mov	r7, sl
    mov	r6, r9
    mov	r5, r8
    push	{r5, r6, r7}
    sub	sp, #8
    ldr	r7, =PdaScreen
    ldrh	r6, [r7, #18]
    cmp	r6, #1
    bne	.L_skip
    b	.L_skip_2
.L_skip:
    cmp	r6, #1
    bgt	.L_skip_3
    cmp	r6, #0
    beq	.L_skip_4
    b	.L_skip_5
    .ltorg
.L_skip_3:
    cmp	r6, #2
    bne	.L_skip_6
    b	.L_skip_7
.L_skip_6:
    cmp	r6, #3
    bne	.L_skip_8
    b	.L_skip_9
.L_skip_8:
    b	.L_skip_5
.L_skip_4:
    ldr	r5, =ScreenWork
    add	r0, r5, #0
    movs	r1, #48
    bl	FastClearMemory
    ldr	r4, =SaveData
    ldr	r0, =WeekDay - SaveData
    add	r4, r4, r0
    ldr	r0, [r4, #0]
    add	r1, r5, #0
    stmia	r1!, {r0}
    bl	DaysToDate
    ldrb	r2, [r5, #4]
    lsl	r1, r2, #26
    lsr	r1, r1, #26
    add	r1, #1
    movs	r3, #63
    and	r1, r3
    movs	r0, #64
    neg	r0, r0
    ldrb	r2, [r5, #20]
    and	r0, r2
    orr	r0, r1
    strb	r0, [r5, #20]
    movs	r7, #15
    movs	r1, #240
    lsl	r1, r1, #2
    ldrh	r3, [r5, #4]
    and	r1, r3
    ldr	r0, =~Date_month_MASK
    mov	sl, r0
    ldrh	r2, [r5, #20]
    and	r0, r2
    orr	r0, r1
    strh	r0, [r5, #20]
    movs	r3, #3
    mov	r9, r3
    mov	r0, r9
    ldrb	r1, [r5, #21]
    and	r0, r1
    movs	r2, #4
    mov	r8, r2
    mov	r3, r8
    orr	r0, r3
    strb	r0, [r5, #21]
    add	r0, r5, #0
    add	r0, #20
    bl	StructDateToDays
    str	r0, [r5, #16]
    ldr	r1, [r4, #0]
    ldr	r0, =0x0000018B
    cmp	r1, r0
    bhi	.L_skip_10
    str	r6, [r5, #8]
    add	r1, r5, #0
    add	r1, #12
    movs	r0, #0
    bl	DaysToYearMonthDay
    b	.L_skip_11
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_10:
    ldrb	r1, [r5, #4]
    lsl	r0, r1, #26
    lsr	r0, r0, #26
    sub	r0, #1
    movs	r2, #63
    and	r0, r2
    movs	r1, #64
    neg	r1, r1
    ldrb	r3, [r5, #12]
    and	r1, r3
    orr	r1, r0
    strb	r1, [r5, #12]
    ldrh	r1, [r5, #4]
    lsl	r0, r1, #22
    lsr	r0, r0, #28
    and	r7, r0
.L_loop:
    lsl	r1, r7, #6
    mov	r0, sl
    ldrh	r2, [r5, #12]
    and	r0, r2
    orr	r0, r1
    strh	r0, [r5, #12]
    mov	r0, r9
    ldrb	r3, [r5, #13]
    and	r0, r3
    mov	r1, r8
    orr	r0, r1
    strb	r0, [r5, #13]
    add	r0, r5, #0
    add	r0, #12
    bl	StructDateToDays
    str	r0, [r5, #8]
.L_skip_11:
    ldr	r5, =ScreenWork
    ldr	r0, [r5, #0]
    str	r0, [r5, #24]
    add	r1, r5, #0
    add	r1, #32
    bl	DaysToDate
    ldr	r0, [r5, #28]
    add	r1, r5, #0
    add	r1, #36
    bl	DaysToDate
    bl	UpdateCalendarGrid
    ldr	r4, =OBJ_VRAM + 0x200
    movs	r1, #128
    lsl	r1, r1, #7
    add	r0, r4, #0
    bl	FastClearMemory
    ldr	r0, =OBJ_PLTT + 0x60
    ldr	r1, =ui_calendar_grid_pal
    movs	r2, #32
    bl	LoadDataInWordChuncks
.L_loop_2:
    ldr	r1, =ui_calendar_grid
    add	r0, r4, #0
    movs	r2, #13
    movs	r3, #15
    bl	LoadTiles2D
    ldr	r0, =OBJ_PLTT + 0x80
    ldr	r1, =ui_calendar_days_pal_0
    movs	r2, #192
    bl	LoadDataInWordChuncks
    ldr	r0, =OBJ_VRAM + 0x5100
    ldr	r1, =ui_calendar_days
    movs	r2, #10
    movs	r3, #5
    bl	LoadTiles2D
    ldr	r0, =OBJ_PLTT + 0x140
    ldr	r1, =ui_calendar_icons_pal
    movs	r2, #32
    bl	LoadDataInWordChuncks
    ldr	r0, =OBJ_VRAM + 0x5000
    ldr	r1, =ui_calendar_icons
    movs	r2, #8
    movs	r3, #5
    bl	LoadTiles2D
    ldr	r1, =OBJ_PLTT + 0x10
    movs	r0, #0
    strh	r0, [r1, #0]
    ldrh	r5, [r5, #32]
    lsl	r0, r5, #22
    lsr	r0, r0, #28
    bl	DrawMonthName
    ldr	r1, =PdaScreen
    ldrh	r0, [r1, #18]
    add	r0, #1
    strh	r0, [r1, #18]
    b	.L_skip_5
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_2:
    movs	r4, #128
    lsl	r4, r4, #19
    ldrh	r1, [r4, #0]
    ldr	r0, =0x0000FDFF
    and	r0, r1
    strh	r0, [r4, #0]
    movs	r0, #192
    lsl	r0, r0, #19
    movs	r5, #128
    lsl	r5, r5, #4
    add	r1, r5, #0
    bl	FastClearMemory
    ldr	r1, =REG_BG3CNT
    movs	r0, #8
    strh	r0, [r1, #0]
    bl	LoadCalendarGrayTile
    ldr	r1, =REG_BG3HOFS
    movs	r0, #4
    strh	r0, [r1, #0]
    ldr	r0, =ScreenWork
    ldr	r0, [r0, #24]
    bl	F_080BEC70
    ldr	r1, =REG_WIN0H
    ldr	r2, =0x000078F0
    add	r0, r2, #0
    strh	r0, [r1, #0]
    add	r1, #4
    ldr	r3, =0x00009719
    add	r0, r3, #0
    strh	r0, [r1, #0]
    add	r1, #6
    movs	r0, #63
    strh	r0, [r1, #0]
    sub	r1, #2
    movs	r0, #55
    strh	r0, [r1, #0]
    ldrh	r0, [r4, #0]
    movs	r2, #128
    lsl	r2, r2, #6
    add	r1, r2, #0
    orr	r0, r1
    strh	r0, [r4, #0]
    ldr	r4, =VRAM + 0x1000
    add	r0, r4, #0
    add	r1, r5, #0
    bl	FastClearMemory
    movs	r0, #200
    str	r0, [sp, #0]
    ldr	r0, =scene_pda_unknown_01
    str	r0, [sp, #4]
    add	r0, r4, #0
    movs	r1, #1
    movs	r2, #15
    movs	r3, #9
    b	.L_skip_12
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_7:
    ldr	r0, =VRAM + 0x1000
    movs	r1, #8
    str	r1, [sp, #0]
    ldr	r1, =scene_pda_ui_1
    str	r1, [sp, #4]
    movs	r1, #1
    movs	r2, #0
    movs	r3, #15
.L_skip_12:
    bl	CardPileBackgroundLoad
    ldrh	r0, [r7, #18]
    add	r0, #1
    strh	r0, [r7, #18]
    b	.L_skip_5
    .ltorg
.L_skip_9:
    ldr	r1, =REG_BG0CNT
    movs	r3, #194
    lsl	r3, r3, #2
    add	r0, r3, #0
    strh	r0, [r1, #0]
    bl	F_080BE980
    movs	r2, #128
    lsl	r2, r2, #19
    ldrh	r0, [r2, #0]
    movs	r3, #160
    lsl	r3, r3, #4
    add	r1, r3, #0
    orr	r0, r1
    strh	r0, [r2, #0]
    ldr	r1, =REG_BLDCNT
    ldr	r2, =0x00001E41
    add	r0, r2, #0
    strh	r0, [r1, #0]
    add	r1, #2
    ldr	r3, =0x00000808
    add	r0, r3, #0
    strh	r0, [r1, #0]
    bl	DrawPdaCalendar
    movs	r0, #0
    strh	r0, [r7, #18]
    movs	r0, #1
    b	.L_skip_13
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_5:
    movs	r0, #0
.L_skip_13:
    add	sp, #8
    pop	{r3, r4, r5}
    mov	r8, r3
    mov	r9, r4
    mov	sl, r5
    pop	{r4, r5, r6, r7}
    pop	{r1}
    bx	r1
    .hword 0x0000   @ pad to 4-byte boundary
