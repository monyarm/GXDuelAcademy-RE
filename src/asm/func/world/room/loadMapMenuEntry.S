.file "loadMapMenuEntry.S"
.thumb
LoadMapMenuEntry:
    push	{r4, r5, r6, r7, lr}
    mov	r7, sl
    mov	r6, r9
    mov	r5, r8
    push	{r5, r6, r7}
    sub	sp, #4
    add	r4, r0, #0
    ldr	r0, =MapMenu
    mov	sl, r0
    ldr	r3, =table_17D7A7C
    lsl	r1, r1, #4
    add	r0, r3, #0
    add	r0, #8
    add	r0, r1, r0
    ldr	r0, [r0, #0]
    mov	r9, r0
    cmp	r4, #6
    bls	.L_skip
    movs	r4, #6
.L_skip:
    lsl	r0, r4, #3
    sub	r0, r0, r4
    lsl	r0, r0, #2
    add	sl, r0
    add	r0, r1, r3
    ldrh	r0, [r0, #12]
    sub	r0, #1
    cmp	r0, r2
    bls	.L_skip_2
    add	r0, r2, #0
.L_skip_2:
    lsl	r0, r0, #1
    add	r9, r0
    lsl	r4, r4, #11
    ldr	r1, =OBJ_VRAM + 0x4000
    add	r5, r4, r1
    movs	r0, #16
    ldr	r2, =OBJ_VRAM + 0x4180
    add	r6, r4, r2
    mov	r3, sl
    strh	r0, [r3, #18]
    ldr	r0, =island_map_panel_tiles
    ldr	r1, [r0, #0]
    add	r0, r6, #0
    movs	r2, #4
    movs	r3, #2
    bl	LoadTiles2D
    movs	r7, #0
    str	r4, [sp, #0]
    movs	r4, #128
    lsl	r4, r4, #3
    movs	r0, #11
    mov	r8, r0
.L_loop:
    add	r0, r5, #0
    add	r1, r6, #0
    movs	r2, #32
    bl	CopyData
    add	r0, r5, #0
    add	r0, #32
    add	r1, r5, #0
    mov	r3, r8
    lsl	r2, r3, #5
    bl	CopyData
    add	r6, r6, r4
    add	r5, r5, r4
    add	r7, #1
    cmp	r7, #1
    bls	.L_loop
    movs	r0, #14
    movs	r1, #2
    bl	InitTextCanvas
    ldr	r2, =TextState
    movs	r0, #2
    neg	r0, r0
    ldrb	r5, [r2, #16]
    and	r0, r5
    strb	r0, [r2, #16]
    movs	r1, #2
    ldrb	r0, [r2, #8]
    orr	r1, r0
    strb	r1, [r2, #8]
    movs	r0, #125
    neg	r0, r0
    ldrb	r3, [r2, #15]
    and	r0, r3
    strb	r0, [r2, #15]
    ldr	r3, =font_desc_glyphs
    lsl	r0, r1, #30
    lsr	r0, r0, #31
    lsl	r0, r0, #2
    lsl	r1, r1, #31
    lsr	r1, r1, #31
    lsl	r1, r1, #3
    add	r0, r0, r1
    add	r0, r0, r3
    ldr	r0, [r0, #0]
    str	r0, [r2, #4]
    ldr	r4, =0x00000101
    mov	r5, r9
    ldrh	r0, [r5, #0]
    bl	LoadPlaceName
    add	r3, r0, #0
    movs	r0, #4
    movs	r1, #2
    add	r2, r4, #0
    bl	DrawText
    ldr	r1, [sp, #0]
    ldr	r2, =OBJ_VRAM + 0x4000
    add	r0, r1, r2
    movs	r1, #0
    bl	DrawTextOnObj
    movs	r7, #0
    ldr	r0, =table_17D7178
    ldrh	r3, [r0, #12]
    movs	r4, #31
    mov	r2, sl
.L_loop_2:
    ldr	r0, [r2, #0]
    strh	r3, [r0, #10]
    ldmia	r2!, {r1}
    add	r0, r4, #0
    ldrh	r5, [r1, #20]
    and	r0, r5
    strh	r0, [r1, #20]
    add	r7, #1
    cmp	r7, #3
    bls	.L_loop_2
    add	sp, #4
    pop	{r3, r4, r5}
    mov	r8, r3
    mov	r9, r4
    mov	sl, r5
    pop	{r4, r5, r6, r7}
    pop	{r0}
    bx	r0
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
