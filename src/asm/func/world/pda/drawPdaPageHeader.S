.file "drawPdaPageHeader.S"
.thumb
DrawPdaPageHeader:
    push	{r4, lr}
    sub	sp, #8
    ldr	r1, =TextState
    movs	r0, #2
    ldrb	r2, [r1, #8]
    orr	r0, r2
    strb	r0, [r1, #8]
    add	r1, #44
    movs	r0, #1
    ldrb	r2, [r1, #0]
    orr	r0, r2
    strb	r0, [r1, #0]
    movs	r0, #11
    movs	r1, #13
    movs	r2, #1
    movs	r3, #2
    bl	InitTextCanvasWrap
    ldr	r0, =PdaScreen
    ldrh	r0, [r0, #0]
    lsl	r0, r0, #22
    lsr	r0, r0, #24
    cmp	r0, #7
    bls	.L_skip
    b	.L_skip_3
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
    .word .L_case_6
    .word .L_case_7
    .word .L_case_8
.L_case:
    ldr	r4, =str_status_2
    movs	r0, #8
    str	r0, [sp, #0]
    movs	r0, #7
    str	r0, [sp, #4]
    movs	r0, #0
    movs	r1, #44
    movs	r2, #2
    add	r3, r4, #0
    bl	DrawCenteredText
    ldr	r1, =TextState
.ifdef REGION_JP
    movs	r0, #3
    neg	r0, r0
    ldrb	r2, [r1, #8]
    and	r0, r2
    strb	r0, [r1, #8]
    add	r4, #92
.else
    movs	r0, #2
    ldrb	r2, [r1, #8]
    orr	r0, r2
    strb	r0, [r1, #8]
    add	r4, #74
.endif
    b	.L_skip_2
    .ltorg
.L_case_2:
    ldr	r4, =str_limitation
    movs	r0, #8
    str	r0, [sp, #0]
    movs	r0, #7
    str	r0, [sp, #4]
    movs	r0, #0
    movs	r1, #44
    movs	r2, #2
    add	r3, r4, #0
    bl	DrawCenteredText
    ldr	r1, =TextState
.ifdef REGION_JP
    movs	r0, #3
    neg	r0, r0
    ldrb	r2, [r1, #8]
    and	r0, r2
    strb	r0, [r1, #8]
    add	r4, #116
.else
    movs	r0, #2
    ldrb	r2, [r1, #8]
    orr	r0, r2
    strb	r0, [r1, #8]
    add	r4, #90
.endif
    b	.L_skip_2
    .ltorg
.L_case_3:
    ldr	r4, =str_calendar
    movs	r0, #8
    str	r0, [sp, #0]
    movs	r0, #7
    str	r0, [sp, #4]
    movs	r0, #0
    movs	r1, #44
    movs	r2, #2
    add	r3, r4, #0
    bl	DrawCenteredText
    ldr	r1, =TextState
.ifdef REGION_JP
    movs	r0, #3
    neg	r0, r0
    ldrb	r2, [r1, #8]
    and	r0, r2
    strb	r0, [r1, #8]
    add	r4, #148
.else
    movs	r0, #2
    ldrb	r2, [r1, #8]
    orr	r0, r2
    strb	r0, [r1, #8]
    add	r4, #112
.endif
    b	.L_skip_2
    .ltorg
.L_case_4:
    ldr	r4, =str_edit_deck
    movs	r0, #8
    str	r0, [sp, #0]
    movs	r0, #7
    str	r0, [sp, #4]
    movs	r0, #0
    movs	r1, #44
    movs	r2, #2
    add	r3, r4, #0
    bl	DrawCenteredText
    ldr	r1, =TextState
.ifdef REGION_JP
    movs	r0, #3
    neg	r0, r0
    ldrb	r2, [r1, #8]
    and	r0, r2
    strb	r0, [r1, #8]
    add	r4, #164
.else
    movs	r0, #2
    ldrb	r2, [r1, #8]
    orr	r0, r2
    strb	r0, [r1, #8]
    add	r4, #120
.endif
    b	.L_skip_2
    .ltorg
.L_case_5:
    ldr	r4, =str_save
    movs	r0, #8
    str	r0, [sp, #0]
    movs	r0, #7
    str	r0, [sp, #4]
    movs	r0, #0
    movs	r1, #44
    movs	r2, #2
    add	r3, r4, #0
    bl	DrawCenteredText
    ldr	r1, =TextState
.ifdef REGION_JP
    movs	r0, #3
    neg	r0, r0
    ldrb	r2, [r1, #8]
    and	r0, r2
    strb	r0, [r1, #8]
    add	r4, #190
.else
    movs	r0, #2
    ldrb	r2, [r1, #8]
    orr	r0, r2
    strb	r0, [r1, #8]
    add	r4, #126
.endif
    b	.L_skip_2
    .ltorg
.L_case_6:
    ldr	r4, =str_send_mail
    movs	r0, #8
    str	r0, [sp, #0]
    movs	r0, #7
    str	r0, [sp, #4]
    movs	r0, #0
    movs	r1, #44
    movs	r2, #2
    add	r3, r4, #0
    bl	DrawCenteredText
    ldr	r1, =TextState
.ifdef REGION_JP
    movs	r0, #3
    neg	r0, r0
    ldrb	r2, [r1, #8]
    and	r0, r2
    strb	r0, [r1, #8]
    add	r4, #222
.else
    movs	r0, #2
    ldrb	r2, [r1, #8]
    orr	r0, r2
    strb	r0, [r1, #8]
    add	r4, #136
.endif
    b	.L_skip_2
    .ltorg
.L_case_7:
    ldr	r4, =str_option
    movs	r0, #8
    str	r0, [sp, #0]
    movs	r0, #7
    str	r0, [sp, #4]
    movs	r0, #0
    movs	r1, #44
    movs	r2, #2
    add	r3, r4, #0
    bl	DrawCenteredText
    ldr	r1, =TextState
.ifdef REGION_JP
    movs	r0, #3
    neg	r0, r0
    ldrb	r2, [r1, #8]
    and	r0, r2
    strb	r0, [r1, #8]
    movs	r0, #132
    lsl	r0, r0, #1
    add	r4, r4, r0
.else
    movs	r0, #2
    ldrb	r2, [r1, #8]
    orr	r0, r2
    strb	r0, [r1, #8]
    add	r4, #158
.endif
.L_skip_2:
    movs	r0, #4
    movs	r1, #20
    movs	r2, #8
    add	r3, r4, #0
    bl	DrawText
    b	.L_skip_3
    .ltorg
.L_case_8:
    ldr	r4, =str_transmit
    movs	r0, #8
    str	r0, [sp, #0]
    movs	r0, #7
    str	r0, [sp, #4]
    movs	r0, #0
    movs	r1, #44
    movs	r2, #2
    add	r3, r4, #0
    bl	DrawCenteredText
    ldr	r1, =TextState
.ifdef REGION_JP
    movs	r0, #3
    neg	r0, r0
    ldrb	r2, [r1, #8]
    and	r0, r2
    strb	r0, [r1, #8]
    movs	r0, #172
    lsl	r0, r0, #1
    add	r4, r4, r0
.else
    movs	r0, #2
    ldrb	r2, [r1, #8]
    orr	r0, r2
    strb	r0, [r1, #8]
    add	r4, #202
.endif
    movs	r0, #4
    movs	r1, #20
    movs	r2, #8
    add	r3, r4, #0
    bl	DrawText
.L_skip_3:
    ldr	r0, =VRAM + 0xA940
    movs	r1, #0
    bl	CopyTextToBg
    ldr	r1, =TextState
    add	r1, #44
    movs	r0, #2
    neg	r0, r0
    ldrb	r2, [r1, #0]
    and	r0, r2
    strb	r0, [r1, #0]
    bl	FillDuelRecordTextMap
    add	sp, #8
    pop	{r4}
    pop	{r0}
    bx	r0
    .ltorg
