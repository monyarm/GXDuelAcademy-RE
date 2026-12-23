.file "_F_080CBAEC.S"
.thumb
F_080CBAEC:
    push	{r4, r5, r6, r7, lr}
    mov	r7, sl
    mov	r6, r9
    mov	r5, r8
    push	{r5, r6, r7}
    sub	sp, #52
    add	r5, r1, #0
    mov	sl, r2
    add	r6, r3, #0
    movs	r1, #0
    mov	r8, r1
    ldr	r3, =TextState
    movs	r1, #1
    ldrb	r2, [r3, #16]
    orr	r1, r2
    strb	r1, [r3, #16]
    movs	r2, #2
    ldrb	r4, [r3, #8]
    orr	r2, r4
    strb	r2, [r3, #8]
    movs	r1, #125
    neg	r1, r1
    ldrb	r7, [r3, #15]
    and	r1, r7
    strb	r1, [r3, #15]
    ldr	r4, =font_desc_glyphs
    lsl	r1, r2, #30
    lsr	r1, r1, #31
    lsl	r1, r1, #2
    lsl	r2, r2, #31
    lsr	r2, r2, #31
    lsl	r2, r2, #3
    add	r1, r1, r2
    add	r1, r1, r4
    ldr	r1, [r1, #0]
    str	r1, [r3, #4]
    add	r1, sp, #4
    movs	r2, #1
    bl	FormatDate
    add	r0, sp, #4
    bl	GetTextWidth
    add	r4, r0, #0
    add	r0, r4, #2
    mov	r9, r0
    add	r4, #9
    asr	r4, r4, #3
    add	r0, r4, #0
    movs	r1, #2
    bl	InitTextCanvas
    ldr	r2, =0x00002107
    movs	r0, #1
    movs	r1, #2
    add	r3, sp, #4
    bl	DrawText
    ldr	r2, =0x00000101
    movs	r0, #1
    movs	r1, #2
    add	r3, sp, #4
    bl	DrawText
    lsl	r0, r5, #5
    ldr	r1, =OBJ_VRAM
    add	r0, r0, r1
    movs	r1, #0
    bl	CopyTextToObj
    movs	r1, #240
    lsl	r1, r1, #15
    lsl	r4, r4, #16
    lsr	r4, r4, #16
    movs	r0, #128
    lsl	r0, r0, #10
    orr	r4, r0
    lsl	r5, r5, #16
    lsr	r5, r5, #16
    mov	r2, sl
    lsl	r0, r2, #16
    orr	r5, r0
    mov	r7, r8
    str	r7, [sp, #0]
    add	r0, r6, #0
    add	r2, r4, #0
    add	r3, r5, #0
    bl	F_080A8194
    mov	r8, r0
    movs	r3, #0
    cmp	r3, r8
    bcs	.L_skip
    movs	r0, #31
    mov	ip, r0
    movs	r5, #96
    ldr	r4, =0x0000FCFF
    add	r2, r6, #0
.L_loop:
    ldr	r1, [r2, #0]
    mov	r0, ip
    ldrh	r7, [r1, #20]
    and	r0, r7
    strh	r0, [r1, #20]
    ldr	r1, [r2, #0]
    add	r0, r5, #0
    ldrh	r7, [r1, #20]
.L_loop_2:
    and	r0, r7
    strh	r0, [r1, #20]
    ldmia	r2!, {r1}
    add	r0, r4, #0
    ldrh	r7, [r1, #12]
    and	r0, r7
    strh	r0, [r1, #12]
    add	r3, #1
    cmp	r3, r8
    bcc	.L_loop
.L_skip:
    ldr	r0, [r6, #0]
    movs	r4, #0
    mov	r1, r9
    strh	r1, [r0, #14]
    mov	r2, sl
    lsl	r0, r2, #5
    ldr	r7, =OBJ_PLTT
    add	r0, r0, r7
    ldr	r1, =ui_system_debug_font_pal
    movs	r2, #32
    bl	LoadDataInWordChuncks
    movs	r0, #160
    lsl	r0, r0, #19
    strh	r4, [r0, #0]
    bl	FadeScreenToBlack
    mov	r0, r8
    add	sp, #52
    pop	{r3, r4, r5}
    mov	r8, r3
    mov	r9, r4
    mov	sl, r5
    pop	{r4, r5, r6, r7}
    pop	{r1}
    bx	r1
    .ltorg
