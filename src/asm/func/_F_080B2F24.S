.file "_F_080B2F24.S"
.thumb
F_080B2F24:
    push	{r4, r5, r6, lr}
    lsl	r0, r0, #16
    lsr	r6, r0, #16
    ldr	r1, =TextState
    movs	r0, #2
    ldrb	r2, [r1, #8]
    orr	r0, r2
    strb	r0, [r1, #8]
    movs	r0, #29
    movs	r1, #2
    movs	r2, #1
    movs	r3, #12
    bl	InitTextCanvasClip
    ldr	r0, =CardListScreen
    ldr	r1, =CardListScreen_unk_180C_0
    add	r0, r0, r1
    ldrb	r0, [r0, #0]
    lsl	r0, r0, #27
    lsr	r0, r0, #28
    cmp	r0, #1
    beq	.L_skip
    cmp	r0, #3
    beq	.L_skip_2
    ldr	r0, =str_there_are_no_cards
    bl	GetTextWidth
    movs	r1, #232
    sub	r1, r1, r0
    lsr	r0, r1, #31
    add	r1, r1, r0
    asr	r5, r1, #1
    b	.L_skip_3
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip:
    ldr	r0, =str_there_are_no_cards
    bl	GetTextWidth
    movs	r1, #112
    b	.L_skip_4
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_2:
    ldr	r0, =str_there_are_no_cards
    bl	GetTextWidth
    movs	r1, #152
.L_skip_4:
    sub	r1, r1, r0
    lsr	r0, r1, #31
    add	r1, r1, r0
    asr	r1, r1, #1
    add	r5, r1, #1
.L_skip_3:
    ldr	r2, =0x0000200B
    ldr	r4, =str_there_are_no_cards
    add	r0, r5, #0
    movs	r1, #3
    add	r3, r4, #0
    bl	DrawText
    add	r0, r5, #0
    movs	r1, #3
    movs	r2, #10
    add	r3, r4, #0
    bl	DrawText
    cmp	r6, #1
    bne	.L_skip_5
    ldr	r0, =VRAM + 0xE240
    movs	r1, #0
    bl	CopyTextToBg
    bl	F_080B2D54
    b	.L_return
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_5:
    ldr	r0, =VRAM + 0xB6C0
    movs	r1, #0
    bl	CopyTextToBg
    bl	F_080B2BC0
.L_return:
    pop	{r4, r5, r6}
    pop	{r0}
    bx	r0
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
