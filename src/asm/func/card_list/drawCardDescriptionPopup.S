.file "drawCardDescriptionPopup.S"
.thumb
DrawCardDescriptionPopup:
    push	{r4, r5, lr}
    sub	sp, #256
    add	r4, r0, #0
    movs	r5, #0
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
    movs	r0, #16
    movs	r1, #64
    movs	r2, #1
    movs	r3, #2
    bl	InitTextCanvasWrap
    ldr	r1, =CardListData
    ldr	r0, =0x0000E189
    add	r1, r1, r0
    movs	r0, #120
    ldrb	r1, [r1, #0]
    and	r0, r1
    cmp	r0, #40
    bne	.L_skip
    add	r0, r4, #0
    mov	r1, sp
    bl	FormatSpecialCardDescription
    cmp	r0, #0
    beq	.L_skip
    movs	r0, #2
    movs	r1, #0
    movs	r2, #7
    mov	r3, sp
    bl	DrawText
    movs	r5, #1
.L_skip:
    cmp	r5, #0
    bne	.L_skip_2
    ldr	r1, =card_desc_offsets_lookup
    ldr	r0, [r4, #0]
    lsl	r0, r0, #21
    lsr	r0, r0, #19
    add	r0, r0, r1
    ldr	r3, [r0, #0]
    ldr	r0, =card_descriptions
    add	r3, r3, r0
    movs	r0, #2
    movs	r1, #0
    movs	r2, #7
    bl	DrawText
.L_skip_2:
    ldr	r5, =CardListScreen
    ldr	r4, =TextState
    ldrh	r1, [r4, #14]
    lsl	r0, r1, #22
    lsr	r0, r0, #22
    add	r1, r0, #7
    asr	r1, r1, #3
    ldr	r2, =CardListScreen_unk_18E6
    add	r0, r5, r2
    strh	r1, [r0, #0]
    ldr	r0, =OBJ_VRAM + 0x2C00
    movs	r1, #0
    movs	r2, #14
    bl	F_080B64E8
    add	r1, r4, #0
    add	r1, #44
    movs	r0, #2
    neg	r0, r0
    ldrb	r2, [r1, #0]
    and	r0, r2
    strb	r0, [r1, #0]
    ldr	r0, =CardListScreen_unk_18E4_0
    add	r1, r5, r0
    movs	r0, #1
    ldrb	r2, [r1, #0]
    orr	r0, r2
    strb	r0, [r1, #0]
    add	sp, #256
    pop	{r4, r5}
    pop	{r0}
    bx	r0
    .ltorg
