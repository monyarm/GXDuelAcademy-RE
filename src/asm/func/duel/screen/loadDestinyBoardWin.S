.file "loadDestinyBoardWin.S"
.thumb
LoadDestinyBoardWin:
    push	{r4, r5, r6, r7, lr}
    mov	r7, r9
    mov	r6, r8
    push	{r6, r7}
    movs	r4, #1
    bl	FadeScreenToBlack
    movs	r1, #128
    lsl	r1, r1, #19
    movs	r0, #0
    strh	r0, [r1, #0]
    ldr	r0, =SysState
    movs	r1, #186
    lsl	r1, r1, #1
    add	r0, r0, r1
    strh	r4, [r0, #0]
    ldr	r1, =REG_BG0CNT
    movs	r0, #5
    strh	r0, [r1, #0]
    add	r1, #2
    movs	r2, #131
    lsl	r2, r2, #1
    add	r0, r2, #0
    strh	r0, [r1, #0]
    ldr	r3, =scene_destiny_board
    movs	r0, #0
    movs	r1, #16
    movs	r2, #1
    bl	DrawPicture
    add	r2, r0, #0
    add	r2, #1
    lsl	r2, r2, #16
    lsr	r2, r2, #16
    movs	r0, #128
    lsl	r0, r0, #3
    ldr	r3, =scene_explosion
    movs	r1, #32
    bl	DrawPicture
    ldr	r0, =PLTT + 0x40
    ldrh	r0, [r0, #0]
    ldr	r1, =destiny_board_palette_steps
    movs	r2, #128
    lsl	r2, r2, #1
    bl	LoadDataInWordChuncks
    ldr	r0, =OBJ_PLTT + 0x140
    ldr	r1, =sprites_destiny_board_letters_pal
    movs	r2, #32
    bl	LoadDataInWordChuncks
    ldr	r0, =OBJ_VRAM
    ldr	r1, =sprites_destiny_board_letters
    movs	r2, #16
    movs	r3, #16
    bl	LoadTiles2D
    ldr	r0, =OBJ_VRAM + 0x200
    ldr	r1, =sprites_destiny_board_letters_part2
    movs	r2, #16
    movs	r3, #16
    bl	LoadTiles2D
    ldr	r0, =OBJ_VRAM + 0x4000
    ldr	r1, =sprites_destiny_board_effects
    movs	r2, #16
    movs	r3, #16
    bl	LoadTiles2D
    ldr	r0, =OBJ_VRAM + 0x4200
    ldr	r1, =sprites_destiny_board_effects_part2
    movs	r2, #16
    movs	r3, #16
    bl	LoadTiles2D
    movs	r7, #0
    movs	r6, #192
    lsl	r6, r6, #11
    movs	r5, #0
.L_loop:
    ldr	r0, =UnkRam_0202B500
    mov	r9, r0
    add	r4, r5, r0
    add	r0, r4, #0
    ldr	r1, =sprites_destiny_board_letters_layout
    movs	r2, #10
    movs	r3, #1
    bl	ObjAnimeInit
    movs	r1, #1
    mov	r8, r1
    mov	r0, r8
    ldrb	r2, [r4, #19]
    orr	r0, r2
    strb	r0, [r4, #19]
    lsr	r1, r6, #16
    add	r0, r4, #0
    movs	r2, #0
    bl	ObjAnimeSetAnim
    movs	r0, #128
    lsl	r0, r0, #9
    add	r6, r6, r0
    add	r5, #20
    add	r7, #1
    cmp	r7, #4
    ble	.L_loop
    movs	r5, #0
    mov	r4, r9
    sub	r4, #40
    ldr	r1, =sprites_destiny_board_effects_layout
    ldr	r2, =(0x200 << 16) | 10
    add	r0, r4, #0
    movs	r3, #1
    bl	ObjAnimeInit
    mov	r0, r8
    ldrb	r1, [r4, #19]
    orr	r0, r1
    strb	r0, [r4, #19]
    add	r0, r4, #0
    movs	r1, #0
    movs	r2, #0
    bl	ObjAnimeSetAnim
    ldr	r1, =REG_BG0VOFS
    ldr	r2, =0x0000FFC0
    add	r0, r2, #0
    strh	r0, [r1, #0]
    movs	r0, #160
    lsl	r0, r0, #19
    strh	r5, [r0, #0]
    mov	r3, r9
    sub	r3, #48
    ldr	r2, =0xFFFFF00F
    add	r0, r2, #0
    ldrh	r1, [r3, #0]
    and	r0, r1
    strh	r0, [r3, #0]
    ldr	r0, [r3, #0]
    ldr	r1, =0xFFF00FFF
    and	r0, r1
    str	r0, [r3, #0]
    ldrh	r0, [r3, #2]
    and	r2, r0
    strh	r2, [r3, #2]
    movs	r1, #128
    lsl	r1, r1, #19
    movs	r2, #136
    lsl	r2, r2, #5
.L_loop_2:
    add	r0, r2, #0
    strh	r0, [r1, #0]
    movs	r0, #16
    bl	PlayMusic
    pop	{r3, r4}
    mov	r8, r3
    mov	r9, r4
    pop	{r4, r5, r6, r7}
    pop	{r0}
    bx	r0
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
