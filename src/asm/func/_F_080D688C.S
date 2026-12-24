.file "_F_080D688C.S"
.thumb
F_080D688C:
    push	{r4, r5, r6, r7, lr}
    lsl	r0, r0, #16
    lsr	r5, r0, #16
    ldr	r1, =card_stats
    lsl	r0, r5, #2
    add	r0, r0, r1
    ldr	r2, [r0, #0]
    movs	r0, #248
    lsl	r0, r0, #17
    and	r0, r2
    lsr	r0, r0, #20
    cmp	r0, #22
.L_loop:
    bne	.L_skip
    b	.L_return
.L_skip:
    cmp	r0, #21
    bne	.L_skip_2
    b	.L_return
.L_skip_2:
    lsl	r1, r2, #14
    lsr	r1, r1, #23
    lsl	r0, r1, #2
    add	r0, r0, r1
    lsl	r6, r0, #1
    ldr	r1, =0x000001FF
    and	r1, r2
    lsl	r0, r1, #2
    add	r0, r0, r1
    lsl	r7, r0, #1
    movs	r0, #14
    movs	r1, #2
    bl	InitTextCanvas8bpp
    ldr	r4, =stat_font + 10 * 8
    add	r0, r4, #0
    movs	r1, #26
    movs	r2, #1
    movs	r3, #8
    bl	DrawDebugGlyph
    add	r0, r4, #0
    add	r0, #8
    movs	r1, #34
    movs	r2, #1
    movs	r3, #8
    bl	DrawDebugGlyph
    add	r0, r4, #0
    add	r0, #16
    movs	r1, #64
    movs	r2, #1
    movs	r3, #8
    bl	DrawDebugGlyph
    add	r4, #24
    add	r0, r4, #0
    movs	r1, #72
    movs	r2, #1
    movs	r3, #8
    bl	DrawDebugGlyph
    add	r0, r5, #0
    bl	HasVariableAtkDef
    lsl	r0, r0, #16
    cmp	r0, #0
    beq	.L_skip_3
    add	r0, r5, #0
    bl	FindStatText
    add	r7, r0, #0
    lsl	r4, r7, #2
    add	r4, r4, r7
    lsl	r4, r4, #2
    ldr	r0, =card_stat_text + 2
    add	r4, r4, r0
    add	r0, r4, #0
    bl	StringLength
    add	r6, r0, #0
    sub	r0, r6, #1
    add	r4, r4, r0
    movs	r5, #0
    cmp	r5, r6
    bge	.L_skip_4
.L_loop_2:
    ldrb	r0, [r4, #0]
    cmp	r0, #63
    beq	.L_skip_5
    cmp	r0, #88
    beq	.L_skip_6
    sub	r0, #48
    movs	r1, #10
    bl	__modsi3
    b	.L_skip_7
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_5:
    movs	r0, #14
    b	.L_skip_7
.L_skip_6:
    movs	r0, #15
.L_skip_7:
    lsl	r0, r0, #3
    ldr	r1, =stat_font
    add	r0, r0, r1
    lsl	r2, r5, #2
    movs	r1, #54
    sub	r1, r1, r2
    movs	r2, #1
    movs	r3, #8
    bl	DrawDebugGlyph
    sub	r4, #1
    add	r5, #1
    cmp	r5, r6
    blt	.L_loop_2
.L_skip_4:
    lsl	r4, r7, #2
    add	r4, r4, r7
    lsl	r4, r4, #2
    ldr	r0, =card_stat_text + 10
    add	r4, r4, r0
    add	r0, r4, #0
    bl	StringLength
    add	r6, r0, #0
    sub	r0, r6, #1
    add	r4, r4, r0
    add	r4, r4, r0
    movs	r5, #0
    cmp	r5, r6
    bge	.L_skip_8
.L_loop_3:
    ldrb	r0, [r4, #0]
    cmp	r0, #63
    beq	.L_skip_9
    cmp	r0, #88
    beq	.L_skip_10
    sub	r0, #48
    movs	r1, #10
    bl	__modsi3
    b	.L_skip_11
    .ltorg
.L_skip_9:
    movs	r0, #14
    b	.L_skip_11
.L_skip_10:
    movs	r0, #15
.L_skip_11:
    lsl	r0, r0, #3
    ldr	r1, =stat_font
    add	r0, r0, r1
    lsl	r2, r5, #2
    movs	r1, #92
    sub	r1, r1, r2
    movs	r2, #1
    movs	r3, #8
    bl	DrawDebugGlyph
    sub	r4, #1
    add	r5, #1
    cmp	r5, r6
    blt	.L_loop_3
    b	.L_skip_8
    .ltorg
.L_skip_3:
    movs	r5, #0
.L_loop_4:
    cmp	r5, #0
    beq	.L_skip_12
    cmp	r6, #0
    beq	.L_skip_13
.L_skip_12:
    add	r0, r6, #0
    movs	r1, #10
    bl	__umodsi3
    lsl	r0, r0, #16
    lsr	r0, r0, #13
    ldr	r1, =stat_font
    add	r0, r0, r1
    lsl	r2, r5, #2
    movs	r1, #54
    sub	r1, r1, r2
    movs	r2, #1
    movs	r3, #8
    bl	DrawDebugGlyph
.L_skip_13:
    add	r0, r6, #0
    movs	r1, #10
    bl	__udivsi3
    lsl	r0, r0, #16
    lsr	r6, r0, #16
    add	r5, #1
    cmp	r5, #3
    ble	.L_loop_4
    movs	r5, #0
.L_loop_5:
    cmp	r5, #0
    beq	.L_skip_14
    cmp	r7, #0
    beq	.L_skip_15
.L_skip_14:
    add	r0, r7, #0
    movs	r1, #10
    bl	__umodsi3
    lsl	r0, r0, #16
    lsr	r0, r0, #13
    ldr	r1, =stat_font
    add	r0, r0, r1
    lsl	r2, r5, #2
    movs	r1, #92
    sub	r1, r1, r2
    movs	r2, #1
    movs	r3, #8
    bl	DrawDebugGlyph
.L_skip_15:
    add	r0, r7, #0
    movs	r1, #10
    bl	__udivsi3
    lsl	r0, r0, #16
    lsr	r7, r0, #16
    add	r5, #1
    cmp	r5, #3
    ble	.L_loop_5
.L_skip_8:
    movs	r0, #224
    lsl	r0, r0, #6
    ldr	r1, =VRAM + 0x4040
    add	r0, r0, r1
    ldr	r1, =0x00000808
    bl	DrawTextMaskOnTiles
.L_return:
    pop	{r4, r5, r6, r7}
.L_return_2:
    pop	{r0}
    bx	r0
    .ltorg
