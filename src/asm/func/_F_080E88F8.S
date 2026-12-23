.file "_F_080E88F8.S"
.thumb
F_080E88F8:
    push	{r4, r5, r6, lr}
    sub	sp, #4
    ldr	r0, =VRAM + 0x20
    ldr	r1, =bg_title_scenery
    movs	r2, #199
    lsl	r2, r2, #5
    bl	LoadDataInWordChuncks
    movs	r0, #160
    lsl	r0, r0, #19
    ldr	r1, =ScreenWork
    ldrb	r3, [r1, #16]
    lsl	r2, r3, #30
    lsr	r2, r2, #30
    lsl	r1, r2, #1
    add	r1, r1, r2
    lsl	r2, r1, #4
    add	r1, r1, r2
    lsl	r1, r1, #6
    lsr	r3, r3, #2
    lsl	r2, r3, #1
    add	r2, r2, r3
    lsl	r2, r2, #6
    ldr	r3, =bg_title_scenery_palettes
    add	r2, r2, r3
    add	r1, r1, r2
    movs	r2, #192
    bl	LoadDataInWordChuncks
    ldr	r0, =VRAM + 0xF000
    ldr	r1, =bg_title_scenery_map_0
    ldr	r2, =0x00004020
    movs	r3, #0
    str	r3, [sp, #0]
    bl	CopyScreenMap
    ldr	r0, =rom_game_code + 0x2
    ldrh	r0, [r0, #0]
    lsr	r0, r0, #8
    cmp	r0, #74
    bne	.L_skip
    bl	F_080E8BC8
    b	.L_skip_2
    .ltorg
.L_skip:
    bl	F_080E8B30
.L_skip_2:
    ldr	r0, =OBJ_VRAM
    ldr	r1, =ui_title_backdrop
    movs	r2, #16
    movs	r3, #16
    bl	LoadTiles2D
    ldr	r0, =OBJ_VRAM + 0x200
    ldr	r1, =ui_title_backdrop_part2
    movs	r2, #16
    movs	r3, #16
    bl	LoadTiles2D
    ldr	r0, =OBJ_VRAM + 0x4000
    ldr	r1, =ui_title_menu_buttons
    movs	r2, #16
    movs	r3, #8
    bl	LoadTiles2D
    ldr	r0, =OBJ_PLTT
    ldr	r1, =ui_title_backdrop_pal_0
    movs	r2, #224
    bl	LoadDataInWordChuncks
    movs	r5, #0
    ldr	r4, =ScreenWork + 0x1C
    add	r6, r4, #0
.L_loop:
    cmp	r5, #2
    bne	.L_skip_3
    add	r0, r6, #0
    add	r0, #40
    ldr	r1, =ui_title_menu_buttons_layout
    movs	r2, #128
    lsl	r2, r2, #18
    movs	r3, #1
    bl	ObjAnimeInit
    b	.L_skip_4
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_3:
    add	r0, r4, #0
    ldr	r1, =ui_title_backdrop_layout
    movs	r2, #0
    movs	r3, #1
    bl	ObjAnimeInit
    lsl	r1, r5, #16
    lsr	r1, r1, #16
    add	r0, r4, #0
    movs	r2, #1
    bl	ObjAnimeSetAnim
.L_skip_4:
    movs	r0, #1
    ldrb	r1, [r4, #19]
    orr	r0, r1
    movs	r1, #32
    orr	r0, r1
    strb	r0, [r4, #19]
    add	r4, #20
    add	r5, #1
    cmp	r5, #2
    ble	.L_loop
    ldr	r1, =REG_BG3VOFS
    movs	r2, #164
    lsl	r2, r2, #1
    add	r0, r2, #0
    strh	r0, [r1, #0]
    add	sp, #4
    pop	{r4, r5, r6}
    pop	{r0}
    bx	r0
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
