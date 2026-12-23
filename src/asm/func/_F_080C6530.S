.file "_F_080C6530.S"
.thumb
F_080C6530:
.ifdef REGION_JP
    push	{r4, r5, lr}
.else
    push	{r4, r5, r6, lr}
.endif
    sub	sp, #8
    ldr	r5, =TextState
.ifdef REGION_JP
    movs	r0, #2
    ldrb	r1, [r5, #8]
    orr	r0, r1
.else
    movs	r6, #2
    ldrb	r0, [r5, #8]
    orr	r0, r6
.endif
    strb	r0, [r5, #8]
    add	r1, r5, #0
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
    ldrb	r0, [r0, #1]
    lsl	r0, r0, #29
    lsr	r0, r0, #31
    cmp	r0, #0
    beq	.L_skip
    cmp	r0, #1
    bne	.L_skip_2
    ldr	r4, =ui_link_battle
    movs	r0, #8
    str	r0, [sp, #0]
    movs	r0, #7
    str	r0, [sp, #4]
    movs	r0, #0
    movs	r1, #44
    movs	r2, #2
    add	r3, r4, #0
    bl	DrawCenteredText
.ifdef REGION_JP
    movs	r0, #3
    neg	r0, r0
    ldrb	r1, [r5, #8]
    and	r0, r1
    strb	r0, [r5, #8]
    ldr	r2, =0x000003B6
    add	r4, r4, r2
.else
    ldrb	r0, [r5, #8]
    orr	r0, r6
    strb	r0, [r5, #8]
    ldr	r0, =0x000002AA
    add	r4, r4, r0
.endif
    movs	r0, #4
    movs	r1, #20
    movs	r2, #8
    add	r3, r4, #0
    bl	DrawText
    b	.L_skip_2
    .ltorg
.L_skip:
    ldr	r4, =str_trade_card
    movs	r0, #8
    str	r0, [sp, #0]
    movs	r0, #7
    str	r0, [sp, #4]
    movs	r0, #0
    movs	r1, #44
    movs	r2, #2
    add	r3, r4, #0
    bl	DrawCenteredText
.ifdef REGION_JP
    movs	r0, #3
    neg	r0, r0
    ldrb	r1, [r5, #8]
    and	r0, r1
    strb	r0, [r5, #8]
    ldr	r2, =0x00000504
.else
    ldrb	r0, [r5, #8]
    orr	r0, r6
    strb	r0, [r5, #8]
    ldr	r2, =0x000003CE
.endif
    add	r4, r4, r2
    movs	r0, #4
    movs	r1, #20
    movs	r2, #8
    add	r3, r4, #0
    bl	DrawText
.L_skip_2:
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
    add	sp, #8
.ifdef REGION_JP
    pop	{r4, r5}
.else
    pop	{r4, r5, r6}
.endif
    pop	{r0}
    bx	r0
    .ltorg
