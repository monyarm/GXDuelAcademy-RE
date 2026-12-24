.file "_F_080A3F08.S"
.thumb
F_080A3F08:
    push	{r4, r5, r6, lr}
    mov	r6, sl
    mov	r5, r9
    mov	r4, r8
    push	{r4, r5, r6}
    ldr	r0, =SysState
    movs	r1, #238
    lsl	r1, r1, #1
    add	r0, r0, r1
    ldr	r5, [r0, #0]
    ldr	r0, =OBJ_VRAM + 0x2A80
    ldr	r4, =exam_ui_tiles_table
    ldr	r1, [r4, #12]
    movs	r2, #4
    movs	r3, #1
    bl	LoadTiles2D
    ldr	r0, =OBJ_VRAM + 0x2B00
    ldr	r1, [r4, #16]
    movs	r2, #4
    movs	r3, #1
    bl	LoadTiles2D
    ldr	r0, =OBJ_VRAM + 0x3C0
    ldr	r1, [r4, #20]
    movs	r2, #1
    movs	r3, #4
    bl	LoadTiles2D
    ldr	r0, =OBJ_VRAM + 0x3E0
    ldr	r1, [r4, #24]
    movs	r2, #1
    movs	r3, #4
    bl	LoadTiles2D
    ldr	r0, =OBJ_PLTT + 0x20
    ldr	r1, =exam_ui_palettes_table
    ldr	r1, [r1, #12]
    movs	r2, #32
    bl	CopyData
    ldrh	r0, [r5, #34]
    bl	GetExamChoiceX
    ldr	r2, =0x000004C4
    add	r4, r5, r2
    strh	r0, [r4, #0]
    ldr	r3, =0x000004C6
    add	r6, r5, r3
    movs	r0, #90
    strh	r0, [r6, #0]
    movs	r1, #0
    ldrsh	r0, [r4, r1]
    movs	r1, #90
    movs	r2, #30
    bl	AllocateSprite
    ldr	r2, =0x000004D4
    add	r2, r2, r5
    mov	r8, r2
    str	r0, [r2, #0]
    ldrh	r0, [r4, #0]
    add	r0, #8
    lsl	r0, r0, #16
    asr	r0, r0, #16
    movs	r3, #0
    ldrsh	r1, [r6, r3]
    movs	r2, #170
    lsl	r2, r2, #1
    bl	AllocateSprite
    movs	r1, #155
    lsl	r1, r1, #3
    add	r1, r1, r5
    mov	sl, r1
    str	r0, [r1, #0]
    ldrh	r0, [r4, #0]
    add	r0, #32
    lsl	r0, r0, #16
    asr	r0, r0, #16
    ldrh	r1, [r6, #0]
    add	r1, #8
    lsl	r1, r1, #16
    asr	r1, r1, #16
    movs	r2, #31
    bl	AllocateSprite
    ldr	r2, =0x000004DC
    add	r2, r2, r5
    mov	r9, r2
    str	r0, [r2, #0]
    movs	r3, #0
    ldrsh	r0, [r4, r3]
    ldrh	r1, [r6, #0]
    add	r1, #32
    lsl	r1, r1, #16
    asr	r1, r1, #16
    movs	r2, #172
    lsl	r2, r2, #1
    bl	AllocateSprite
    movs	r1, #156
    lsl	r1, r1, #3
    add	r5, r5, r1
    str	r0, [r5, #0]
    mov	r2, r8
    ldr	r0, [r2, #0]
    ldr	r1, =sprite_shapes
    ldrh	r2, [r1, #16]
    strh	r2, [r0, #10]
    mov	r3, sl
    ldr	r0, [r3, #0]
    ldrh	r1, [r1, #4]
    strh	r1, [r0, #10]
    mov	r3, r9
    ldr	r0, [r3, #0]
    strh	r2, [r0, #10]
    ldr	r0, [r5, #0]
    strh	r1, [r0, #10]
    movs	r4, #0
    mov	r3, r8
    movs	r5, #15
.L_loop:
    ldr	r2, [r3, #0]
    add	r0, r5, #0
    ldrb	r1, [r2, #9]
    and	r0, r1
    movs	r1, #16
    orr	r0, r1
    strb	r0, [r2, #9]
    ldr	r2, [r3, #0]
    movs	r0, #96
    ldrh	r1, [r2, #20]
    and	r0, r1
    movs	r1, #1
    orr	r0, r1
    strh	r0, [r2, #20]
    ldmia	r3!, {r1}
    movs	r0, #31
    ldrh	r2, [r1, #20]
    and	r0, r2
    strh	r0, [r1, #20]
    add	r4, #1
    cmp	r4, #3
    bls	.L_loop
    pop	{r3, r4, r5}
    mov	r8, r3
    mov	r9, r4
    mov	sl, r5
    pop	{r4, r5, r6}
    pop	{r0}
    bx	r0
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
