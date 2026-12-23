.file "_F_080C42B8.S"
.thumb
F_080C42B8:
    push	{r4, r5, r6, lr}
    sub	sp, #8
    add	r6, r0, #0
    ldrh	r0, [r6, #0]
    cmp	r0, #0
    beq	.L_skip
    cmp	r0, #1
    beq	.L_skip_2
    b	.L_skip_3
.L_skip:
    ldr	r5, =UnkRam_02019D50
    add	r0, r5, #0
    movs	r1, #24
    bl	FastClearMemory
    bl	F_080C388C
    movs	r2, #128
    lsl	r2, r2, #19
    ldrh	r1, [r2, #0]
    ldr	r0, =0x0000FDFF
    and	r0, r1
    strh	r0, [r2, #0]
    ldr	r4, =VRAM + 0x1000
    movs	r1, #128
    lsl	r1, r1, #4
    add	r0, r4, #0
    bl	FastClearMemory
    movs	r0, #2
    str	r0, [sp, #0]
    ldr	r0, =scene_pda_call_dialog_element_2
    str	r0, [sp, #4]
    add	r0, r4, #0
    movs	r1, #1
    movs	r2, #207
    movs	r3, #10
    bl	CardPileBackgroundLoad
    ldr	r0, =OBJ_PLTT + 0x80
    ldr	r1, =ui_pda_green_panel_pal
    movs	r2, #32
    bl	LoadDataInWordChuncks
    ldr	r0, =OBJ_VRAM + 0x200
    ldr	r1, =ui_pda_green_panel
    movs	r2, #12
    movs	r3, #8
    bl	LoadTiles2D
    ldr	r0, =OBJ_PLTT + 0x40
    ldr	r1, =ui_pda_red_arrows_pal
    movs	r2, #32
    bl	LoadDataInWordChuncks
    ldr	r0, =OBJ_VRAM + 0x6180
    ldr	r1, =ui_pda_red_arrows
    movs	r2, #5
    movs	r3, #2
    bl	LoadTiles2D
    ldr	r0, =OBJ_PLTT + 0x60
    ldr	r1, =ui_duel_number_glyphs_pal_normal
    movs	r2, #32
    bl	LoadDataInWordChuncks
    ldr	r0, =OBJ_VRAM + 0x800
    ldr	r1, =sprites_field_cards_b_tiles_table
    ldr	r1, [r1, #88]
    movs	r2, #16
    movs	r3, #4
    bl	LoadTiles2D
    add	r5, #4
    ldr	r0, =sprites_field_cards_b_layouts_table
    ldr	r1, [r0, #88]
    ldr	r2, =0x00400003
    add	r0, r5, #0
    movs	r3, #1
    bl	ObjAnimeInit
    add	r0, r5, #0
    movs	r1, #0
    movs	r2, #1
    bl	ObjAnimeSetAnim
    ldrh	r0, [r6, #0]
    add	r0, #1
    strh	r0, [r6, #0]
    b	.L_skip_3
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_2:
    bl	F_080C395C
    bl	F_080C40B4
    movs	r0, #0
    strh	r0, [r6, #0]
    movs	r0, #1
    b	.L_skip_4
.L_skip_3:
    movs	r0, #0
.L_skip_4:
    add	sp, #8
    pop	{r4, r5, r6}
    pop	{r1}
    bx	r1
    .hword 0x0000   @ pad to 4-byte boundary
