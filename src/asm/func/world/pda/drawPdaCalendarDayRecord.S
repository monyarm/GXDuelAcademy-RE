.file "drawPdaCalendarDayRecord.S"
.thumb
DrawPdaCalendarDayRecord:
    push	{r4, r5, r6, r7, lr}
    mov	r7, r9
    mov	r6, r8
    push	{r6, r7}
    ldr	r4, =0xFFFFFD00
    add	sp, r4
    mov	r8, r0
    ldr	r0, =ScreenWork
    add	r0, #40
    ldrb	r0, [r0, #0]
    lsl	r0, r0, #27
    lsr	r0, r0, #28
    cmp	r0, #4
    bls	.L_skip
    b	.L_skip_2
.L_skip:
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
.L_case:
    ldr	r1, =TextState
    movs	r0, #2
    ldrb	r2, [r1, #8]
    orr	r0, r2
    strb	r0, [r1, #8]
    add	r1, #44
    movs	r0, #1
    ldrb	r3, [r1, #0]
    orr	r0, r3
    strb	r0, [r1, #0]
    movs	r0, #8
    movs	r1, #2
    bl	InitTextCanvas
    ldr	r0, =rom_game_code + 0x2
    ldrh	r0, [r0, #0]
    lsr	r0, r0, #8
    cmp	r0, #74
    bne	.L_skip_3
    ldr	r0, =ScreenWork
    ldr	r0, [r0, #24]
    mov	r1, sp
    movs	r2, #0
    bl	FormatDate
    b	.L_skip_4
    .ltorg
.L_skip_3:
    ldr	r0, =ScreenWork
    ldr	r0, [r0, #24]
    mov	r1, sp
    movs	r2, #0
    bl	PdaFormatTime
.L_skip_4:
    ldr	r2, =TEXT_OUTLINE | TEXT_WHITE
    movs	r0, #0
    movs	r1, #4
    mov	r3, sp
    bl	DrawText
    movs	r0, #0
    movs	r1, #4
    movs	r2, #8
    mov	r3, sp
    bl	DrawText
    ldr	r4, =OBJ_VRAM + 0x4A00
    add	r0, r4, #0
    movs	r1, #0
    bl	CopyTextToBg
    add	r0, r4, #0
    movs	r1, #0
    movs	r2, #1
    bl	CopyCanvasRows
    ldr	r4, =OBJ_VRAM + 0x4E00
    add	r0, r4, #0
    movs	r1, #1
    movs	r2, #1
    bl	CopyCanvasRows
    ldr	r1, =OBJ_VRAM + 0x4B00
    movs	r2, #128
    lsl	r2, r2, #1
    add	r0, r4, #0
    bl	LoadDataInWordChuncks
    ldr	r2, =ScreenWork
    add	r2, #40
    movs	r0, #31
    neg	r0, r0
    ldrb	r1, [r2, #0]
    and	r0, r1
    movs	r1, #2
    orr	r0, r1
    strb	r0, [r2, #0]
    b	.L_skip_5
    .ltorg
.L_case_2:
    ldr	r5, =TextState
    movs	r0, #3
    neg	r0, r0
    ldrb	r2, [r5, #8]
    and	r0, r2
    strb	r0, [r5, #8]
    movs	r0, #12
    movs	r1, #64
    movs	r2, #1
    movs	r3, #2
    bl	InitTextCanvasWrap
    add	r4, sp, #256
    mov	r0, r8
    movs	r1, #3
    add	r2, r4, #0
    bl	FormatDayRecord
    lsl	r0, r0, #16
    cmp	r0, #0
    beq	.L_skip_6
    ldr	r2, =TEXT_OUTLINE | TEXT_WHITE
    movs	r0, #3
    movs	r1, #14
    add	r3, r4, #0
    bl	DrawText
    movs	r0, #3
    movs	r1, #14
    movs	r2, #9
    add	r3, r4, #0
    bl	DrawText
    ldrh	r5, [r5, #14]
    lsl	r0, r5, #22
    lsr	r0, r0, #22
    add	r6, r0, #2
    b	.L_skip_7
    .ltorg
.L_skip_6:
    movs	r6, #26
.L_skip_7:
    add	r0, r6, #1
    lsl	r0, r0, #16
    lsr	r0, r0, #16
    bl	DrawTextCursorLine
    add	r6, #6
    ldr	r2, =TextState
    ldr	r3, =TextState_bottom_MASK
    add	r0, r3, #0
    add	r1, r6, #0
    and	r1, r0
    ldr	r0, =~TextState_bottom_MASK
    ldrh	r3, [r2, #14]
    and	r0, r3
    orr	r0, r1
    strh	r0, [r2, #14]
    ldr	r2, =ScreenWork
    add	r2, #40
    movs	r0, #31
    neg	r0, r0
    ldrb	r1, [r2, #0]
    and	r0, r1
    movs	r1, #4
    b	.L_skip_8
    .ltorg
.L_case_3:
    ldr	r7, =TextState
    ldrh	r2, [r7, #14]
    lsl	r0, r2, #22
    lsr	r6, r0, #22
    movs	r4, #3
    neg	r4, r4
    add	r0, r4, #0
    ldrb	r3, [r7, #8]
    and	r0, r3
    strb	r0, [r7, #8]
    ldr	r0, =TEXT_OUTLINE | TEXT_WHITE
    mov	r9, r0
    ldr	r5, =ui_am
    movs	r0, #1
    add	r1, r6, #0
    mov	r2, r9
    add	r3, r5, #0
    bl	DrawText
    movs	r0, #1
    add	r1, r6, #0
    movs	r2, #8
    add	r3, r5, #0
    bl	DrawText
    ldrh	r1, [r7, #14]
    lsl	r0, r1, #22
    lsr	r5, r0, #22
    add	r6, r5, #2
    ldrb	r2, [r7, #8]
    and	r4, r2
    strb	r4, [r7, #8]
    add	r4, sp, #256
    mov	r0, r8
    movs	r1, #0
    add	r2, r4, #0
    bl	FormatDayRecord
    lsl	r0, r0, #16
    cmp	r0, #0
    beq	.L_skip_9
    movs	r0, #3
    add	r1, r6, #0
    mov	r2, r9
    add	r3, r4, #0
    bl	DrawText
    movs	r0, #3
    add	r1, r6, #0
    movs	r2, #9
    add	r3, r4, #0
    bl	DrawText
    ldrh	r7, [r7, #14]
    lsl	r0, r7, #22
    lsr	r0, r0, #22
    add	r6, r0, #2
    b	.L_skip_10
    .ltorg
.L_skip_9:
    add	r6, r5, #0
    add	r6, #14
.L_skip_10:
    add	r0, r6, #1
    lsl	r0, r0, #16
    lsr	r0, r0, #16
    bl	DrawTextCursorLine
    add	r6, #6
    ldr	r2, =TextState
    ldr	r3, =TextState_bottom_MASK
    add	r0, r3, #0
    add	r1, r6, #0
    and	r1, r0
    ldr	r0, =~TextState_bottom_MASK
    ldrh	r3, [r2, #14]
    and	r0, r3
    orr	r0, r1
    strh	r0, [r2, #14]
    ldr	r2, =ScreenWork
    add	r2, #40
    movs	r0, #31
    neg	r0, r0
    ldrb	r1, [r2, #0]
    and	r0, r1
    movs	r1, #6
    b	.L_skip_8
    .ltorg
.L_case_4:
    ldr	r7, =TextState
    ldrh	r2, [r7, #14]
    lsl	r0, r2, #22
    lsr	r6, r0, #22
    movs	r4, #3
    neg	r4, r4
    add	r0, r4, #0
    ldrb	r3, [r7, #8]
    and	r0, r3
    strb	r0, [r7, #8]
    ldr	r0, =TEXT_OUTLINE | TEXT_WHITE
    mov	r9, r0
    ldr	r5, =ui_pm
    movs	r0, #1
    add	r1, r6, #0
    mov	r2, r9
    add	r3, r5, #0
    bl	DrawText
    movs	r0, #1
    add	r1, r6, #0
    movs	r2, #8
    add	r3, r5, #0
    bl	DrawText
    ldrh	r1, [r7, #14]
    lsl	r0, r1, #22
    lsr	r5, r0, #22
    add	r6, r5, #2
    ldrb	r2, [r7, #8]
    and	r4, r2
    strb	r4, [r7, #8]
    add	r4, sp, #256
    mov	r0, r8
    movs	r1, #1
    add	r2, r4, #0
    bl	FormatDayRecord
    lsl	r0, r0, #16
    cmp	r0, #0
    beq	.L_skip_11
    movs	r0, #3
    add	r1, r6, #0
    mov	r2, r9
    add	r3, r4, #0
    bl	DrawText
    movs	r0, #3
    add	r1, r6, #0
    movs	r2, #9
    add	r3, r4, #0
    bl	DrawText
    ldrh	r7, [r7, #14]
    lsl	r0, r7, #22
    lsr	r0, r0, #22
    add	r6, r0, #2
    b	.L_skip_12
    .ltorg
.L_skip_11:
    add	r6, r5, #0
    add	r6, #14
.L_skip_12:
    add	r0, r6, #1
    lsl	r0, r0, #16
    lsr	r0, r0, #16
    bl	DrawTextCursorLine
    add	r6, #6
    ldr	r2, =TextState
    ldr	r3, =TextState_bottom_MASK
    add	r0, r3, #0
    add	r1, r6, #0
    and	r1, r0
    ldr	r0, =~TextState_bottom_MASK
    ldrh	r3, [r2, #14]
    and	r0, r3
    orr	r0, r1
    strh	r0, [r2, #14]
    ldr	r2, =ScreenWork
    add	r2, #40
    movs	r0, #31
    neg	r0, r0
    ldrb	r1, [r2, #0]
    and	r0, r1
    movs	r1, #8
.L_skip_8:
    orr	r0, r1
    strb	r0, [r2, #0]
    b	.L_skip_13
    .ltorg
.L_case_5:
    ldr	r7, =TextState
    ldrh	r2, [r7, #14]
    lsl	r0, r2, #22
    lsr	r6, r0, #22
    movs	r4, #3
    neg	r4, r4
    add	r0, r4, #0
    ldrb	r3, [r7, #8]
    and	r0, r3
    strb	r0, [r7, #8]
    ldr	r0, =TEXT_OUTLINE | TEXT_WHITE
    mov	r9, r0
    ldr	r5, =ui_night
    movs	r0, #1
    add	r1, r6, #0
    mov	r2, r9
    add	r3, r5, #0
    bl	DrawText
    movs	r0, #1
    add	r1, r6, #0
    movs	r2, #8
    add	r3, r5, #0
    bl	DrawText
    ldrh	r1, [r7, #14]
    lsl	r0, r1, #22
    lsr	r5, r0, #22
    add	r6, r5, #2
    ldrb	r2, [r7, #8]
    and	r4, r2
    strb	r4, [r7, #8]
    add	r4, sp, #256
    mov	r0, r8
    movs	r1, #2
    add	r2, r4, #0
    bl	FormatDayRecord
    lsl	r0, r0, #16
    cmp	r0, #0
    beq	.L_skip_14
    movs	r0, #3
    add	r1, r6, #0
    mov	r2, r9
    add	r3, r4, #0
    bl	DrawText
    movs	r0, #3
    add	r1, r6, #0
    movs	r2, #9
    add	r3, r4, #0
    bl	DrawText
    ldrh	r7, [r7, #14]
    lsl	r0, r7, #22
    lsr	r0, r0, #22
    add	r6, r0, #2
    b	.L_skip_15
    .ltorg
.L_skip_14:
    add	r6, r5, #0
    add	r6, #14
.L_skip_15:
    ldr	r2, =TextState
    add	r1, r2, #0
    add	r1, #44
    movs	r0, #2
    neg	r0, r0
    ldrb	r3, [r1, #0]
    and	r0, r3
    strb	r0, [r1, #0]
    ldr	r1, =0x000003FF
    add	r0, r1, #0
    add	r1, r6, #0
    and	r1, r0
    ldr	r0, =~TextState_bottom_MASK
    ldrh	r3, [r2, #14]
    and	r0, r3
    orr	r0, r1
    strh	r0, [r2, #14]
.L_skip_2:
    ldr	r0, =ScreenWork
    add	r0, #40
    movs	r1, #31
    neg	r1, r1
    ldrb	r2, [r0, #0]
    and	r1, r2
    movs	r2, #12
    orr	r1, r2
    strb	r1, [r0, #0]
.L_skip_13:
    ldr	r1, =ScreenWork
    movs	r0, #0
    strh	r0, [r1, #44]
    add	r0, r6, #7
    cmp	r0, #0
    bge	.L_skip_16
    add	r0, #7
.L_skip_16:
    asr	r0, r0, #3
    strh	r0, [r1, #42]
    ldr	r0, =VRAM + 0xB7C0
    movs	r1, #0
    movs	r2, #16
    bl	CopyCanvasRows
    bl	FillRowTextMap
.L_skip_5:
    movs	r3, #192
    lsl	r3, r3, #2
    add	sp, r3
    pop	{r3, r4}
    mov	r8, r3
    mov	r9, r4
    pop	{r4, r5, r6, r7}
    pop	{r0}
    bx	r0
    .ltorg
