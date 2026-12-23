.file "_F_080C2E00.S"
.thumb
F_080C2E00:
    push	{r4, r5, r6, r7, lr}
    ldr	r4, =0xFFFFFDF8
    add	sp, r4
    lsl	r0, r0, #16
    lsr	r5, r0, #16
    lsl	r1, r1, #16
    lsr	r7, r1, #16
    ldr	r1, =table_17F322C
    ldr	r0, =PdaRecordScreen
    ldrb	r0, [r0, #0]
    lsl	r0, r0, #28
    lsr	r0, r0, #26
    add	r0, r0, r1
.ifdef REGION_JP
    ldrh	r4, [r0, #0]
.else
    ldrh	r0, [r0, #0]
    bl	LoadDuelistShortName
    add	r4, r0, #0
.endif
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
.ifdef REGION_JP
    add	r0, r4, #0
    bl	LoadDuelistFullName
    add	r3, r0, #0
.endif
    movs	r0, #8
    str	r0, [sp, #0]
    movs	r0, #7
    str	r0, [sp, #4]
    movs	r0, #0
    movs	r1, #44
    movs	r2, #2
.ifndef REGION_JP
    add	r3, r4, #0
.endif
    bl	DrawCenteredText
    ldr	r0, =rom_game_code + 0x2
    ldrh	r0, [r0, #0]
    lsr	r0, r0, #8
    cmp	r0, #74
    bne	.L_skip
    ldr	r0, =SaveData
    ldr	r1, =WeekDay - SaveData
    add	r0, r0, r1
    ldr	r0, [r0, #0]
    add	r0, r0, r5
    add	r0, #1
    add	r1, sp, #8
    movs	r2, #1
    bl	F_080DCA50
    b	.L_skip_2
    .ltorg
.L_skip:
    ldr	r0, =SaveData
    ldr	r2, =WeekDay - SaveData
    add	r0, r0, r2
    ldr	r0, [r0, #0]
    add	r0, r0, r5
    add	r0, #1
    add	r1, sp, #8
    movs	r2, #1
    bl	PdaFormatTime
.L_skip_2:
    add	r0, sp, #8
    bl	GetTextWidth
    lsr	r1, r0, #31
    add	r0, r0, r1
    asr	r0, r0, #1
    movs	r5, #44
    sub	r0, r5, r0
    movs	r1, #28
    movs	r2, #7
    add	r3, sp, #8
    bl	DrawText
    ldr	r6, =period_icons
    add	r0, r7, #0
    movs	r1, #3
    bl	__umodsi3
    add	r4, r0, #0
    lsl	r4, r4, #16
    lsr	r4, r4, #14
    add	r4, r4, r6
    ldr	r0, [r4, #0]
    bl	GetTextWidth
    lsr	r1, r0, #31
    add	r0, r0, r1
    asr	r0, r0, #1
    sub	r5, r5, r0
    ldr	r3, [r4, #0]
    add	r0, r5, #0
    movs	r1, #44
    movs	r2, #7
    bl	DrawText
    ldr	r3, =str_request_duel_with
    movs	r0, #4
    movs	r1, #68
    movs	r2, #8
    bl	DrawText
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
    bl	F_080C4BA4
    movs	r3, #130
    lsl	r3, r3, #2
    add	sp, r3
    pop	{r4, r5, r6, r7}
    pop	{r0}
    bx	r0
    .ltorg
