.file "_F_080A5AFC.S"
.thumb
F_080A5AFC:
    push	{r4, r5, r6, r7, lr}
    mov	r7, sl
    mov	r6, r9
    mov	r5, r8
    push	{r5, r6, r7}
    sub	sp, #16
    ldr	r0, =SysState
    movs	r1, #238
    lsl	r1, r1, #1
    add	r0, r0, r1
    ldr	r6, [r0, #0]
    ldr	r2, =0x00000544
    add	r1, r6, r2
    movs	r0, #48
    ldrb	r1, [r1, #0]
    and	r0, r1
    cmp	r0, #48
    beq	.L_skip
    b	.L_skip_2
.L_skip:
    ldr	r3, =0x000004FC
    add	r1, r6, r3
    ldrh	r2, [r1, #0]
    movs	r4, #0
    ldrsh	r0, [r1, r4]
    cmp	r0, #0
    ble	.L_skip_3
    sub	r0, r2, #1
    strh	r0, [r1, #0]
    b	.L_skip_2
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_3:
    movs	r1, #159
    lsl	r1, r1, #3
    add	r0, r6, r1
    ldrh	r1, [r0, #0]
    add	r1, #2
    strh	r1, [r0, #0]
    movs	r2, #0
    ldrsh	r1, [r0, r2]
    ldr	r3, =0x000004FA
    add	r0, r6, r3
    ldrh	r0, [r0, #0]
    add	r0, #32
    cmp	r1, r0
    ble	.L_skip_4
    bl	FreeExamCardText
    movs	r0, #1
    b	.L_skip_5
    .ltorg
.L_skip_4:
    movs	r3, #0
    ldr	r4, =TextState
    mov	sl, r4
    ldr	r0, =0x000004F6
    add	r0, r0, r6
    mov	r9, r0
.L_loop_3:
    movs	r1, #159
    lsl	r1, r1, #3
    add	r0, r6, r1
    movs	r2, #0
    ldrsh	r1, [r0, r2]
    lsl	r2, r3, #1
    movs	r4, #157
    lsl	r4, r4, #3
    add	r0, r6, r4
    add	r0, r0, r2
    movs	r4, #0
    ldrsh	r0, [r0, r4]
    sub	r1, r1, r0
    str	r2, [sp, #4]
    lsl	r0, r3, #2
    str	r0, [sp, #8]
    lsl	r2, r3, #5
    str	r2, [sp, #12]
    add	r3, #1
    str	r3, [sp, #0]
    cmp	r1, #32
    bgt	.L_skip_6
    b	.L_skip_7
.L_skip_6:
    movs	r3, #160
    lsl	r3, r3, #3
    add	r0, r6, r3
    ldr	r4, [sp, #8]
    add	r0, r0, r4
    ldr	r0, [r0, #0]
    ldrh	r0, [r0, #8]
    lsl	r0, r0, #20
    lsr	r0, r0, #15
    ldr	r1, =OBJ_VRAM
    add	r1, r1, r0
    mov	r8, r1
    mov	r2, sl
    ldr	r0, [r2, #0]
    ldr	r3, =0x0000FE80
    add	r7, r0, r3
    movs	r1, #2
    ldrb	r4, [r2, #8]
    orr	r1, r4
    strb	r1, [r2, #8]
    movs	r2, #2
    neg	r2, r2
    add	r0, r2, #0
    mov	r3, sl
    ldrb	r3, [r3, #16]
    and	r0, r3
    mov	r4, sl
    strb	r0, [r4, #16]
    ldr	r2, =font_desc_glyphs
    lsl	r0, r1, #30
    lsr	r0, r0, #31
    lsl	r0, r0, #2
    lsl	r1, r1, #31
    lsr	r1, r1, #31
    lsl	r1, r1, #3
    add	r0, r0, r1
    add	r0, r0, r2
    ldr	r0, [r0, #0]
    str	r0, [r4, #4]
    movs	r0, #6
    movs	r1, #2
    movs	r2, #0
    movs	r3, #2
    bl	InitTextCanvasClip
    ldr	r0, =0x000004E4
    add	r4, r6, r0
    ldr	r0, [r4, #0]
    ldrb	r0, [r0, #0]
    cmp	r0, #0
    beq	.L_skip_8
    mov	r2, r9
    movs	r3, #0
    ldrsh	r1, [r2, r3]
    add	r0, r4, #0
    bl	DrawOutlinedCharacter
    add	r2, r0, #0
    mov	r1, r9
    movs	r3, #0
    ldrsh	r0, [r1, r3]
    add	r5, r0, r2
    ldr	r0, [r4, #0]
    ldrb	r0, [r0, #0]
    cmp	r0, #0
    beq	.L_skip_8
    cmp	r5, #31
    bgt	.L_skip_9
.L_loop:
    add	r0, r4, #0
    add	r1, r5, #0
    bl	DrawOutlinedCharacter
    add	r2, r0, #0
    add	r5, r5, r2
    ldr	r0, [r4, #0]
    ldrb	r0, [r0, #0]
    cmp	r0, #0
    beq	.L_skip_8
    cmp	r5, #31
    ble	.L_loop
.L_skip_8:
    cmp	r5, #31
    ble	.L_skip_10
.L_skip_9:
    sub	r5, #32
    ldr	r4, =0x000004E4
    add	r1, r6, r4
    ldr	r3, [r1, #0]
    sub	r2, r3, #2
    movs	r0, #0
    ldrsb	r0, [r2, r0]
    cmp	r0, #0
    bge	.L_skip_11
    str	r2, [r1, #0]
    bl	GetSjisGlyphWidth
    sub	r0, r5, r0
    mov	r1, r9
    strh	r0, [r1, #0]
    b	.L_skip_10
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_11:
    sub	r0, r3, #1
    str	r0, [r1, #0]
    bl	GetCharacterWidth
    sub	r0, r5, r0
    mov	r2, r9
    strh	r0, [r2, #0]
.L_skip_10:
    add	r0, r7, #0
    movs	r1, #0
    bl	CopyTextToBg
    mov	r0, r8
    add	r1, r7, #0
    movs	r2, #128
    bl	LoadDataInWordChuncks
    movs	r3, #128
    lsl	r3, r3, #3
    add	r8, r3
    add	r7, #192
    mov	r0, r8
    add	r1, r7, #0
    movs	r2, #128
    bl	LoadDataInWordChuncks
    movs	r4, #157
    lsl	r4, r4, #3
    add	r0, r6, r4
    ldr	r1, [sp, #4]
    add	r0, r0, r1
    ldrh	r1, [r0, #0]
    add	r1, #224
    strh	r1, [r0, #0]
.L_skip_7:
    movs	r2, #159
    lsl	r2, r2, #3
    add	r0, r6, r2
    movs	r3, #0
    ldrsh	r0, [r0, r3]
    ldr	r4, [sp, #12]
    sub	r2, r4, r0
    movs	r0, #32
    neg	r0, r0
    cmp	r2, r0
    bge	.L_skip_12
.L_loop_2:
    add	r2, #224
    cmp	r2, r0
    blt	.L_loop_2
.L_skip_12:
    movs	r1, #160
    lsl	r1, r1, #3
    add	r0, r6, r1
    ldr	r3, [sp, #8]
    add	r0, r0, r3
    ldr	r1, [r0, #0]
    add	r0, r2, #0
    add	r0, #76
    strh	r0, [r1, #0]
    ldr	r3, [sp, #0]
    cmp	r3, #6
    bhi	.L_skip_2
    b	.L_loop_3
.L_skip_2:
    movs	r0, #0
.L_skip_5:
    add	sp, #16
    pop	{r3, r4, r5}
    mov	r8, r3
    mov	r9, r4
    mov	sl, r5
    pop	{r4, r5, r6, r7}
    pop	{r1}
    bx	r1
    .hword 0x0000   @ pad to 4-byte boundary
