.file "drawTimedDuelResults.S"
.thumb
DrawTimedDuelResults:
    push	{r4, r5, r6, r7, lr}
    mov	r7, sl
    mov	r6, r9
    mov	r5, r8
    push	{r5, r6, r7}
    sub	sp, #16
    movs	r0, #12
    str	r0, [sp, #8]
    ldr	r0, =SysState
    ldr	r1, =SysState_duel
    add	r0, r0, r1
    ldrh	r0, [r0, #0]
    bl	GetTimedDuelSeconds
    add	r7, r0, #0
    ldr	r2, =Duelist
    ldr	r4, [r2, #4]
    sub	r3, r7, r4
    str	r3, [sp, #12]
    movs	r0, #1
    bl	InitResultTextCanvas
    ldr	r5, =Duelist
    ldr	r1, =TargetSelect - Duelist + TargetSelect_unused_1F_0
    add	r0, r5, r1
    ldrb	r0, [r0, #0]
    lsr	r0, r0, #5
    cmp	r0, #4
    beq	.L_skip
    cmp	r0, #5
    bne	.L_skip_2
    b	.L_skip_3
.L_skip_2:
    b	.L_skip_4
    .ltorg
.L_skip:
    ldr	r2, =str_correct
    mov	r8, r2
    mov	r0, r8
    bl	StringLength
    ldr	r2, =font_desc_width
    ldr	r3, =TextState
    ldrb	r3, [r3, #8]
    lsl	r1, r3, #30
    lsr	r1, r1, #31
    lsl	r1, r1, #2
    add	r2, #8
    mov	sl, r2
    add	r1, sl
    ldr	r1, [r1, #0]
    mul	r0, r1
    lsr	r1, r0, #31
    add	r0, r0, r1
    asr	r0, r0, #1
    movs	r5, #120
    mov	r9, r5
    sub	r5, r5, r0
    add	r0, r5, #0
    movs	r1, #24
    ldr	r2, =TEXT_OUTLINE | TEXT_WHITE
    mov	r3, r8
    bl	DrawText
    add	r0, r5, #0
    movs	r1, #24
    movs	r2, #1
    mov	r3, r8
    bl	DrawText
    lsl	r0, r4, #4
    sub	r0, r0, r4
    lsl	r6, r0, #3
    add	r0, r6, #0
    add	r1, r7, #0
    bl	__divsi3
    add	r6, r0, #0
    cmp	r6, #100
    ble	.L_skip_5
    movs	r6, #100
.L_skip_5:
    cmp	r6, #59
    bgt	.L_skip_6
    movs	r6, #60
.L_skip_6:
    mov	r4, r8
.ifdef REGION_JP
    add	r4, #14
.else
    add	r4, #18
.endif
    add	r0, r4, #0
    bl	StringLength
    add	r0, #6
    ldr	r2, =TextState
    ldrb	r2, [r2, #8]
    lsl	r1, r2, #30
    lsr	r1, r1, #31
    lsl	r1, r1, #2
    add	r1, sl
    ldr	r1, [r1, #0]
    mul	r0, r1
    lsr	r1, r0, #31
    add	r0, r0, r1
    asr	r0, r0, #1
    mov	r3, r9
    sub	r5, r3, r0
    movs	r0, #48
    str	r0, [sp, #8]
    add	r0, r5, #0
    movs	r1, #48
    ldr	r2, =TEXT_OUTLINE | TEXT_WHITE
    add	r3, r4, #0
    bl	DrawText
    add	r0, r5, #0
    movs	r1, #48
    movs	r2, #8
    add	r3, r4, #0
    bl	DrawText
    ldr	r0, [sp, #12]
    mov	r1, sp
    bl	FormatTimeMMSS
    add	r0, r4, #0
    bl	StringLength
    add	r0, #1
    ldr	r2, =TextState
    ldrb	r2, [r2, #8]
    lsl	r1, r2, #30
    lsr	r1, r1, #31
    lsl	r1, r1, #2
    add	r1, sl
    ldr	r1, [r1, #0]
    mul	r0, r1
    add	r5, r5, r0
    add	r0, r5, #0
    movs	r1, #48
    ldr	r2, =TEXT_OUTLINE | TEXT_WHITE
    mov	r3, sp
    bl	DrawText
    add	r0, r5, #0
    movs	r1, #48
    movs	r2, #8
    mov	r3, sp
    bl	DrawText
    ldr	r3, =Duelist
    ldr	r5, =TargetSelect - Duelist + TargetSelect_link_lost + 0x1
    add	r7, r3, r5
    mov	r0, r9
    ldrb	r1, [r7, #0]
    and	r0, r1
    cmp	r0, #0
    beq	.L_skip_4
.ifdef REGION_JP
    add	r4, #182
.else
    movs	r4, #143
    lsl	r4, r4, #1
    add	r4, r8
.endif
    add	r0, r4, #0
    bl	StringLength
    add	r0, #4
    ldr	r2, =TextState
    ldrb	r2, [r2, #8]
    lsl	r1, r2, #30
    lsr	r1, r1, #31
    lsl	r1, r1, #2
    add	r1, sl
    ldr	r1, [r1, #0]
    mul	r0, r1
    lsr	r1, r0, #31
    add	r0, r0, r1
    asr	r0, r0, #1
    mov	r3, r9
    sub	r5, r3, r0
    movs	r0, #64
    str	r0, [sp, #8]
    add	r0, r5, #0
    movs	r1, #64
    ldr	r2, =TEXT_OUTLINE | TEXT_WHITE
    add	r3, r4, #0
    bl	DrawText
    add	r0, r5, #0
    movs	r1, #64
    movs	r2, #8
    add	r3, r4, #0
    bl	DrawText
    add	r0, r4, #0
    bl	StringLength
    add	r0, #1
    ldr	r2, =TextState
    ldrb	r2, [r2, #8]
    lsl	r1, r2, #30
    lsr	r1, r1, #31
    lsl	r1, r1, #2
    add	r1, sl
    ldr	r1, [r1, #0]
    mul	r0, r1
    add	r5, r5, r0
    ldrb	r0, [r7, #0]
    lsl	r3, r0, #25
    lsr	r3, r3, #28
    add	r0, r5, #0
    movs	r1, #64
    ldr	r2, =TEXT_OUTLINE | TEXT_WHITE
    bl	DrawSjisNumber
    ldrb	r1, [r7, #0]
    lsl	r3, r1, #25
    lsr	r3, r3, #28
    add	r0, r5, #0
    movs	r1, #64
    movs	r2, #1
    bl	DrawSjisNumber
    ldrb	r7, [r7, #0]
    lsl	r1, r7, #25
    lsr	r1, r1, #28
    lsl	r0, r1, #2
    add	r0, r0, r1
    lsl	r0, r0, #1
    sub	r6, r6, r0
    cmp	r6, #0
    bge	.L_skip_4
    b	.L_skip_7
    .ltorg
.L_skip_3:
    ldr	r4, =str_incorrect
    add	r0, r4, #0
    bl	StringLength
    ldr	r2, =font_desc_width
    ldr	r1, =TextState
    ldrb	r1, [r1, #8]
    lsl	r1, r1, #30
    lsr	r1, r1, #31
    lsl	r1, r1, #2
    add	r2, #8
    add	r1, r1, r2
    ldr	r1, [r1, #0]
    mul	r0, r1
    lsr	r1, r0, #31
    add	r0, r0, r1
    asr	r0, r0, #1
    movs	r1, #120
    sub	r5, r1, r0
    movs	r2, #36
    str	r2, [sp, #8]
    ldr	r2, =TEXT_OUTLINE | TEXT_WHITE
    add	r0, r5, #0
    movs	r1, #36
    add	r3, r4, #0
    bl	DrawText
    add	r0, r5, #0
    movs	r1, #36
    movs	r2, #2
    add	r3, r4, #0
    bl	DrawText
.L_skip_7:
    movs	r6, #0
.L_skip_4:
    ldr	r3, [sp, #8]
    add	r3, #14
    str	r3, [sp, #8]
    bl	CopyResultCanvasToBg
    bl	InitResultLinesCanvas
    ldr	r2, =TEXT_OUTLINE | TEXT_BLUE
    ldr	r4, =str_timed_duel_score
    movs	r0, #2
    movs	r1, #9
    add	r3, r4, #0
    bl	DrawText
    movs	r0, #2
    movs	r1, #9
    movs	r2, #7
    add	r3, r4, #0
    bl	DrawText
    ldr	r2, =TEXT_OUTLINE | TEXT_WHITE
    movs	r0, #192
    movs	r1, #21
    add	r3, r6, #0
    bl	DrawSjisNumber
    movs	r0, #192
    movs	r1, #21
    movs	r2, #1
    add	r3, r6, #0
    bl	DrawSjisNumber
    bl	CopyResultTextToBg
    ldr	r1, =SysState
    ldr	r5, =SysState_written_exam_correct
    add	r1, r1, r5
    movs	r0, #127
    and	r6, r0
    lsl	r2, r6, #4
    ldr	r0, =~SysState_timed_duel_score_MASK
    ldrh	r3, [r1, #0]
    and	r0, r3
    orr	r0, r2
    strh	r0, [r1, #0]
    ldr	r0, [sp, #8]
    add	sp, #16
    pop	{r3, r4, r5}
    mov	r8, r3
    mov	r9, r4
    mov	sl, r5
    pop	{r4, r5, r6, r7}
    pop	{r1}
    bx	r1
    .ltorg
