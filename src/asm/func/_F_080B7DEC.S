.file "_F_080B7DEC.S"
.thumb
F_080B7DEC:
    push	{r4, r5, r6, r7, lr}
    mov	r7, sl
    mov	r6, r9
    mov	r5, r8
    push	{r5, r6, r7}
    ldr	r0, =CurrentDeckScreen
    movs	r1, #4
    bl	FastClearMemory
    bl	FadeScreenToBlack
    movs	r5, #192
    lsl	r5, r5, #19
    movs	r1, #128
    lsl	r1, r1, #9
    add	r0, r5, #0
    bl	FastClearMemory
    movs	r0, #224
    lsl	r0, r0, #19
    movs	r4, #128
    lsl	r4, r4, #3
    add	r1, r4, #0
    bl	FastClearMemory
    bl	F_080E27CC
    movs	r1, #128
    lsl	r1, r1, #19
    movs	r0, #0
    strh	r0, [r1, #0]
    ldr	r0, =SysState
    movs	r1, #186
    lsl	r1, r1, #1
    add	r0, r0, r1
    movs	r1, #0
    strh	r1, [r0, #0]
    ldr	r1, =REG_BG0CNT
    movs	r0, #7
    strh	r0, [r1, #0]
    ldr	r2, =TextState
    movs	r0, #2
    neg	r0, r0
    ldrb	r1, [r2, #8]
    and	r0, r1
    movs	r1, #3
    neg	r1, r1
    and	r0, r1
    strb	r0, [r2, #8]
    ldr	r0, =font_desc_glyphs
    ldr	r0, [r0, #0]
    str	r0, [r2, #4]
    movs	r0, #2
    add	r6, r4, #0
.L_loop:
    add	r1, r0, #0
    add	r0, r1, #1
    lsl	r0, r0, #16
    lsr	r0, r0, #16
    strh	r1, [r5, #0]
    add	r5, #2
    sub	r6, #1
    cmp	r6, #0
    bne	.L_loop
    ldr	r0, =VRAM + 0x4040
    movs	r1, #160
    lsl	r1, r1, #7
    bl	FastClearMemory
    movs	r6, #0
    movs	r2, #9
    mov	sl, r2
    movs	r0, #8
    mov	r9, r0
    movs	r1, #192
    lsl	r1, r1, #18
    mov	r8, r1
    movs	r7, #0
    movs	r5, #128
    lsl	r5, r5, #19
.L_loop_2:
    lsr	r1, r5, #24
    lsl	r1, r1, #8
    mov	r2, sl
    orr	r1, r2
    ldr	r4, =deck_screen_records + 1
    add	r4, r7, r4
    movs	r0, #2
    movs	r2, #15
    add	r3, r4, #0
    bl	DrawStringOnMap
    mov	r0, r8
    lsr	r1, r0, #24
    lsl	r1, r1, #8
    mov	r2, r9
    orr	r1, r2
    movs	r0, #2
    movs	r2, #7
    add	r3, r4, #0
    bl	DrawStringOnMap
    movs	r0, #128
    lsl	r0, r0, #21
    add	r8, r0
    add	r7, #72
    add	r5, r5, r0
    add	r6, #1
    cmp	r6, #3
    bls	.L_loop_2
    ldr	r0, =OBJ_VRAM + 0x5980
    ldr	r1, =ui_deck_stat_glyphs
    movs	r2, #160
    lsl	r2, r2, #1
    bl	LoadDataInWordChuncks
    ldr	r0, =OBJ_PLTT + 0x60
    ldr	r1, =ui_deck_stat_glyphs_pal
    movs	r2, #32
    bl	LoadDataInWordChuncks
    movs	r1, #128
    lsl	r1, r1, #19
    movs	r2, #136
    lsl	r2, r2, #5
    add	r0, r2, #0
    strh	r0, [r1, #0]
    movs	r0, #1
    pop	{r3, r4, r5}
    mov	r8, r3
    mov	r9, r4
    mov	sl, r5
    pop	{r4, r5, r6, r7}
    pop	{r1}
    bx	r1
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
