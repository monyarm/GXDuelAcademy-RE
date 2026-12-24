.file "_F_080A45E4.S"
.thumb
F_080A45E4:
    push	{r4, r5, r6, r7, lr}
    mov	r7, sl
    mov	r6, r9
    mov	r5, r8
    push	{r5, r6, r7}
    sub	sp, #8
    ldr	r0, =SysState
    movs	r1, #238
    lsl	r1, r1, #1
    add	r0, r0, r1
    ldr	r0, [r0, #0]
    str	r0, [sp, #4]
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
    movs	r7, #0
    ldr	r1, [sp, #4]
    movs	r2, #152
    lsl	r2, r2, #2
    add	r0, r1, r2
    b	.L_skip
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_loop_2:
    ldr	r1, =exam_choice_tiles
    lsl	r0, r7, #1
    add	r0, r0, r1
    ldrh	r0, [r0, #0]
    mov	sl, r0
    mov	r3, sl
    lsl	r3, r3, #5
    mov	r9, r3
    ldr	r0, =OBJ_VRAM
    add	r9, r0
    movs	r0, #5
    movs	r1, #5
    movs	r2, #1
    movs	r3, #2
    bl	InitTextCanvasClip
    lsl	r0, r7, #2
    ldr	r1, [sp, #4]
    movs	r2, #155
    lsl	r2, r2, #2
    add	r1, r1, r2
    mov	r8, r1
    add	r8, r0
    mov	r0, r8
    ldr	r3, [r0, #0]
    movs	r0, #1
    movs	r1, #1
    ldr	r2, =0x000020F7
    bl	MeasureText
    add	r6, r0, #0
    movs	r0, #5
    movs	r1, #5
    movs	r2, #1
    movs	r3, #2
    bl	InitTextCanvasClip
    lsl	r5, r6, #16
    lsr	r5, r5, #16
    lsr	r6, r6, #16
    movs	r4, #40
    sub	r5, r4, r5
    lsr	r5, r5, #1
    sub	r4, r4, r6
    lsr	r4, r4, #1
    mov	r1, r8
    ldr	r3, [r1, #0]
    add	r0, r5, #0
    add	r1, r4, #0
    ldr	r2, =0x00002007
    bl	DrawText
    mov	r2, r8
    ldr	r3, [r2, #0]
    add	r0, r5, #0
    add	r1, r4, #0
    movs	r2, #1
    bl	DrawText
    mov	r0, r9
    movs	r1, #0
    bl	CopyTextToObj
    lsl	r4, r7, #4
    ldr	r3, =0x00000484
    add	r0, r4, r3
    ldr	r1, [sp, #4]
    add	r0, r1, r0
    movs	r1, #128
    lsl	r1, r1, #2
    str	r1, [sp, #0]
    ldr	r1, =0x005A0064
    ldr	r2, =0x00050005
    mov	r3, sl
    bl	CreateSprites
    add	r6, r0, #0
    movs	r5, #0
    add	r7, #1
    cmp	r5, r6
    bcs	.L_skip_2
    ldr	r2, [sp, #4]
    ldr	r3, =0x00000484
    add	r0, r2, r3
    add	r3, r4, r0
.L_loop:
    ldr	r2, [r3, #0]
    movs	r0, #96
    ldrh	r1, [r2, #20]
    and	r0, r1
    movs	r1, #2
    orr	r0, r1
    strh	r0, [r2, #20]
    ldr	r1, [r3, #0]
    movs	r0, #31
    ldrh	r2, [r1, #20]
    and	r0, r2
    strh	r0, [r1, #20]
    ldmia	r3!, {r1}
    movs	r0, #240
    ldrb	r2, [r1, #9]
    orr	r0, r2
    strb	r0, [r1, #9]
    add	r5, #1
    cmp	r5, r6
    bcc	.L_loop
.L_skip_2:
    ldr	r3, [sp, #4]
    movs	r1, #152
    lsl	r1, r1, #2
    add	r0, r3, r1
.L_skip:
    ldrh	r0, [r0, #0]
    cmp	r7, r0
    bcc	.L_loop_2
    add	sp, #8
    pop	{r3, r4, r5}
    mov	r8, r3
    mov	r9, r4
    mov	sl, r5
    pop	{r4, r5, r6, r7}
    pop	{r0}
    bx	r0
    .ltorg
