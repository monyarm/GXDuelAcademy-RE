.file "_F_080A41AC.S"
.thumb
F_080A41AC:
    push	{r4, r5, r6, r7, lr}
    ldr	r0, =SysState
    movs	r1, #238
    lsl	r1, r1, #1
    add	r0, r0, r1
    ldr	r6, [r0, #0]
    ldr	r7, =VRAM + 0x4040
    movs	r2, #128
    lsl	r2, r2, #19
    ldrh	r1, [r2, #0]
    ldr	r0, =0x0000FBFF
    and	r0, r1
    strh	r0, [r2, #0]
    ldr	r2, =TextState
    movs	r1, #3
    neg	r1, r1
    ldrb	r3, [r2, #8]
    and	r1, r3
    strb	r1, [r2, #8]
    movs	r0, #1
    ldrb	r3, [r2, #16]
    orr	r0, r3
    strb	r0, [r2, #16]
    ldr	r0, =font_desc_glyphs
    lsl	r1, r1, #31
    lsr	r1, r1, #31
    lsl	r1, r1, #3
    add	r1, r1, r0
    ldr	r0, [r1, #0]
    str	r0, [r2, #4]
    movs	r5, #0
    b	.L_skip
    .ltorg
.L_loop:
    movs	r0, #26
    movs	r1, #4
    movs	r2, #1
    movs	r3, #0
    bl	InitTextCanvasClip
    lsl	r0, r5, #2
    movs	r2, #155
    lsl	r2, r2, #2
    add	r4, r6, r2
    add	r4, r4, r0
    ldr	r3, [r4, #0]
    movs	r0, #1
    movs	r1, #1
    ldr	r2, =0x00002008
    bl	DrawText
    ldr	r3, [r4, #0]
    movs	r0, #1
    movs	r1, #1
    movs	r2, #7
    bl	DrawText
    add	r0, r7, #0
    movs	r1, #0
    bl	CopyTextToBg
    movs	r3, #208
    lsl	r3, r3, #4
    add	r7, r7, r3
    add	r5, #1
.L_skip:
    movs	r1, #152
    lsl	r1, r1, #2
    add	r0, r6, r1
    ldrh	r0, [r0, #0]
    cmp	r5, r0
    bcc	.L_loop
    ldr	r0, =OBJ_VRAM
    ldr	r1, =exam_ui_tiles_table
    ldr	r1, [r1, #104]
    movs	r2, #1
    movs	r3, #2
    bl	LoadTiles2D
    ldr	r0, =0x05000600
    ldr	r1, =exam_ui_palettes_table
    ldr	r1, [r1, #104]
    movs	r2, #32
    bl	CopyData
    movs	r5, #0
    movs	r7, #0
    movs	r4, #128
    lsl	r4, r4, #12
.L_loop_2:
    asr	r0, r4, #16
    movs	r1, #112
    movs	r2, #0
    bl	AllocateSprite
    lsl	r1, r5, #2
    ldr	r3, =0x000004D4
    add	r2, r6, r3
    add	r2, r2, r1
    str	r0, [r2, #0]
    movs	r1, #31
    ldrh	r3, [r0, #20]
    and	r1, r3
    strh	r1, [r0, #20]
    ldr	r3, [r2, #0]
    movs	r0, #96
    ldrh	r1, [r3, #20]
    and	r0, r1
    movs	r1, #2
    orr	r0, r1
    strh	r0, [r3, #20]
    ldr	r1, [r2, #0]
    movs	r3, #128
    lsl	r3, r3, #2
    add	r0, r3, #0
    ldrh	r3, [r1, #12]
    orr	r0, r3
    strh	r0, [r1, #12]
    ldr	r1, [r2, #0]
    ldr	r0, =table_17D7178
    ldrh	r0, [r0, #8]
    strh	r0, [r1, #10]
    ldr	r1, [r2, #0]
    movs	r0, #15
    ldrb	r3, [r1, #9]
    and	r0, r3
    strb	r0, [r1, #9]
    ldr	r1, [r2, #0]
    movs	r0, #4
    strh	r0, [r1, #4]
    ldr	r1, [r2, #0]
    movs	r0, #8
    strh	r0, [r1, #6]
    movs	r0, #224
    lsl	r0, r0, #16
    add	r4, r4, r0
    add	r5, #1
    cmp	r5, #1
    bls	.L_loop_2
    movs	r1, #155
    lsl	r1, r1, #3
    add	r0, r6, r1
    ldr	r1, [r0, #0]
    movs	r0, #16
    ldrh	r2, [r1, #12]
    orr	r0, r2
    strh	r0, [r1, #12]
    pop	{r4, r5, r6, r7}
    pop	{r0}
    bx	r0
    .ltorg
