.file "updateLanguageSelect.S"
.thumb
UpdateLanguageSelect:
    push	{r4, r5, r6, lr}
    ldr	r3, =SysState
    movs	r0, #250
    lsl	r0, r0, #1
    add	r5, r3, r0
    ldrh	r1, [r5, #0]
    lsl	r0, r1, #18
    lsr	r2, r0, #24
    cmp	r2, #2
    beq	.L_skip
    cmp	r2, #2
    bgt	.L_skip_2
    cmp	r2, #1
    beq	.L_skip_3
    b	.L_skip_4
    .ltorg
.L_skip_2:
    cmp	r2, #3
    beq	.L_skip_5
    b	.L_skip_4
.L_skip_3:
    ldr	r0, =SaveData
    ldrb	r0, [r0, #0]
    lsl	r0, r0, #27
    lsr	r0, r0, #30
    add	r0, #1
    bl	FadeOut
    cmp	r0, #0
    bne	.L_skip_6
    b	.L_skip_7
.L_skip_6:
    ldr	r0, =ScreenWork
    ldrh	r0, [r0, #0]
    ldr	r2, =NextScreen
    ldr	r3, =ScreenWork + 0x10
    movs	r1, #0
    bl	OpenCardDetailScreen
    b	.L_skip_8
    .ltorg
.L_skip:
    bl	RunCardDetailScreen
    lsl	r0, r0, #16
    cmp	r0, #0
    bne	.L_skip_8
    b	.L_skip_7
.L_skip_8:
    ldrh	r2, [r5, #0]
    lsl	r1, r2, #18
    lsr	r1, r1, #24
    add	r1, #1
    movs	r0, #255
    and	r1, r0
    lsl	r1, r1, #6
    ldr	r0, =~SysState_step_3_MASK
    and	r0, r2
    orr	r0, r1
    strh	r0, [r5, #0]
    b	.L_skip_7
    .ltorg
.L_skip_5:
    ldr	r0, =~SysState_step_3_MASK
    and	r0, r1
    strh	r0, [r5, #0]
    ldr	r1, =SysState_step_1 + 0x1
    add	r1, r1, r3
    mov	ip, r1
    ldrb	r4, [r1, #0]
    lsr	r0, r4, #6
    movs	r3, #63
    add	r1, r3, #0
    ldrb	r6, [r5, #0]
    and	r1, r6
    lsl	r1, r1, #2
    orr	r1, r0
    sub	r1, #1
    and	r2, r1
    lsl	r2, r2, #6
    add	r0, r3, #0
    and	r0, r4
    orr	r0, r2
    mov	r2, ip
    strb	r0, [r2, #0]
    lsr	r1, r1, #2
    and	r1, r3
    movs	r0, #64
    neg	r0, r0
    ldrb	r6, [r5, #0]
    and	r0, r6
    orr	r0, r1
    strb	r0, [r5, #0]
    b	.L_skip_7
.ifndef REGION_JP
    .ltorg
.endif
    .ltorg
.L_skip_4:
    ldr	r1, =SysState
    movs	r0, #164
    lsl	r0, r0, #1
    add	r1, r1, r0
    movs	r0, #64
    ldrh	r1, [r1, #0]
    and	r0, r1
    cmp	r0, #0
    beq	.L_skip_9
    ldr	r1, =ScreenWork
    ldrh	r0, [r1, #0]
    cmp	r0, #1
    bls	.L_skip_9
    sub	r0, #1
    strh	r0, [r1, #0]
    ldrh	r0, [r1, #0]
    bl	DrawLanguageSelectCard
.L_skip_9:
    ldr	r1, =SysState
    movs	r2, #164
    lsl	r2, r2, #1
    add	r1, r1, r2
    movs	r0, #128
    ldrh	r1, [r1, #0]
    and	r0, r1
    cmp	r0, #0
    beq	.L_skip_10
    ldr	r2, =ScreenWork
    ldr	r0, =card_total_number
    ldrh	r1, [r2, #0]
    ldrh	r0, [r0, #0]
    cmp	r1, r0
    bcs	.L_skip_10
    add	r0, r1, #1
    strh	r0, [r2, #0]
    ldrh	r0, [r2, #0]
    bl	DrawLanguageSelectCard
.L_skip_10:
    ldr	r1, =SysState
    movs	r6, #164
    lsl	r6, r6, #1
    add	r1, r1, r6
    movs	r0, #32
    ldrh	r1, [r1, #0]
    and	r0, r1
    cmp	r0, #0
    beq	.L_skip_11
    ldr	r1, =ScreenWork
    ldrh	r0, [r1, #0]
    cmp	r0, #10
    bls	.L_skip_12
    sub	r0, #10
    strh	r0, [r1, #0]
    ldrh	r0, [r1, #0]
    bl	DrawLanguageSelectCard
    b	.L_skip_11
    .ltorg
.L_skip_12:
    movs	r0, #1
    strh	r0, [r1, #0]
    bl	DrawLanguageSelectCard
.L_skip_11:
    ldr	r1, =SysState
    movs	r0, #164
    lsl	r0, r0, #1
    add	r1, r1, r0
    movs	r0, #16
    ldrh	r1, [r1, #0]
    and	r0, r1
    cmp	r0, #0
    beq	.L_skip_13
    ldr	r1, =ScreenWork
    ldr	r0, =card_total_number
    ldrh	r2, [r1, #0]
    ldrh	r0, [r0, #0]
    cmp	r2, r0
    bcs	.L_skip_14
    add	r0, r2, #0
    add	r0, #10
    strh	r0, [r1, #0]
    ldrh	r0, [r1, #0]
    bl	DrawLanguageSelectCard
    b	.L_skip_13
    .ltorg
.L_skip_14:
    strh	r0, [r1, #0]
    ldrh	r0, [r1, #0]
    bl	DrawLanguageSelectCard
.L_skip_13:
    ldr	r1, =SysState
    movs	r2, #164
    lsl	r2, r2, #1
    add	r1, r1, r2
    movs	r0, #128
    lsl	r0, r0, #2
    ldrh	r1, [r1, #0]
    and	r0, r1
    cmp	r0, #0
    beq	.L_skip_15
    ldr	r1, =ScreenWork
    ldrh	r0, [r1, #0]
    cmp	r0, #100
    bls	.L_skip_16
    sub	r0, #100
    strh	r0, [r1, #0]
    ldrh	r0, [r1, #0]
    bl	DrawLanguageSelectCard
    b	.L_skip_15
    .ltorg
.L_skip_16:
    movs	r0, #1
    strh	r0, [r1, #0]
    bl	DrawLanguageSelectCard
.L_skip_15:
    ldr	r1, =SysState
    movs	r6, #164
    lsl	r6, r6, #1
    add	r1, r1, r6
    movs	r0, #128
    lsl	r0, r0, #1
    ldrh	r1, [r1, #0]
    and	r0, r1
    cmp	r0, #0
    beq	.L_skip_17
    ldr	r2, =ScreenWork
    ldrh	r3, [r2, #0]
    ldr	r0, =card_total_number
    ldrh	r1, [r0, #0]
    add	r0, r1, #0
    sub	r0, #101
    cmp	r3, r0
    bge	.L_skip_18
    add	r0, r3, #0
    add	r0, #100
    strh	r0, [r2, #0]
    ldrh	r0, [r2, #0]
    bl	DrawLanguageSelectCard
    b	.L_skip_17
    .ltorg
.L_skip_18:
    strh	r1, [r2, #0]
    ldrh	r0, [r2, #0]
    bl	DrawLanguageSelectCard
.L_skip_17:
.ifdef REGION_JP
    ldr	r4, =SysState
.else
    ldr	r1, =SysState
.endif
    movs	r0, #164
    lsl	r0, r0, #1
.ifdef REGION_JP
    add	r5, r4, r0
    movs	r0, #4
    ldrh	r1, [r5, #0]
.else
    add	r1, r1, r0
    movs	r0, #4
    ldrh	r1, [r1, #0]
.endif
    and	r0, r1
    cmp	r0, #0
    beq	.L_skip_19
.ifdef REGION_JP
    ldr	r0, =SaveData
    ldrb	r0, [r0, #0]
    lsl	r0, r0, #29
    lsr	r0, r0, #29
    add	r0, #1
    lsr	r1, r0, #1
    lsl	r1, r1, #1
    sub	r0, r0, r1
    lsl	r0, r0, #16
    lsr	r0, r0, #16
.else
    movs	r1, #0
    ldr	r0, =rom_game_code + 0x2
    ldrh	r0, [r0, #0]
    lsr	r0, r0, #8
    cmp	r0, #74
    bne	.L_skip_20
    movs	r1, #1
.L_skip_20:
    add	r0, r1, #0
.endif
    bl	SetLanguage
    bl	DrawPushSelectButton
.L_skip_19:
.ifdef REGION_JP
    ldrh	r1, [r5, #0]
.else
    ldr	r2, =SysState
    movs	r1, #164
    lsl	r1, r1, #1
    add	r0, r2, r1
    ldrh	r1, [r0, #0]
.endif
    movs	r0, #2
    and	r0, r1
    cmp	r0, #0
    beq	.L_skip_21
    movs	r0, #1
    b	.L_return
    .ltorg
.L_skip_21:
    movs	r0, #1
    and	r0, r1
    cmp	r0, #0
    beq	.L_skip_7
.ifdef REGION_JP
    movs	r2, #250
    lsl	r2, r2, #1
    add	r0, r4, r2
    ldr	r1, =~SysState_step_3_MASK
    ldrh	r6, [r0, #0]
    and	r1, r6
.else
    movs	r6, #250
    lsl	r6, r6, #1
    add	r0, r2, r6
    ldr	r1, =~SysState_step_3_MASK
    ldrh	r2, [r0, #0]
    and	r1, r2
.endif
    movs	r2, #64
    orr	r1, r2
    strh	r1, [r0, #0]
.L_skip_7:
    movs	r0, #0
.L_return:
    pop	{r4, r5, r6}
    pop	{r1}
    bx	r1
    .ltorg
