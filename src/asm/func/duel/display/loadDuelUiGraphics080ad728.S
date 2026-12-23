.file "loadDuelUiGraphics080ad728.S"
.thumb
LoadDuelUiGraphics080ad728:
    push	{r4, lr}
    ldr	r0, =OBJ_VRAM + 0x5980
    ldr	r1, =ui_deck_count_digits
    movs	r2, #10
    movs	r3, #2
    bl	LoadTiles2D
    ldr	r0, =OBJ_PLTT + 0x20
    ldr	r1, =CardListScreen
    ldr	r2, =CardListScreen_unk_1903_0
    add	r1, r1, r2
    ldrb	r1, [r1, #0]
    lsl	r1, r1, #30
    lsr	r1, r1, #25
    ldr	r2, =ui_deck_slots_pal_slifer
    add	r1, r1, r2
    movs	r2, #32
    bl	LoadDataInWordChuncks
    ldr	r0, =OBJ_VRAM + 0x6C00
    ldr	r1, =ui_deck_slots
    movs	r2, #12
    movs	r3, #5
    bl	LoadTiles2D
    ldr	r0, =OBJ_VRAM + 0x5580
    ldr	r1, =ui_deck_meter_bar
    movs	r2, #10
    movs	r3, #1
    bl	LoadTiles2D
    ldr	r0, =OBJ_PLTT + 0x80
    ldr	r1, =ui_deck_count_digits_pal
    movs	r2, #32
    bl	LoadDataInWordChuncks
    ldr	r0, =OBJ_VRAM + 0x400
    ldr	r1, =ui_deck_info_frame
    movs	r2, #19
    movs	r3, #4
    bl	LoadTiles2D
    ldr	r0, =OBJ_VRAM + 0x5B00
    ldr	r1, =ui_deck_blue_bar
    movs	r2, #5
    movs	r3, #2
    bl	LoadTiles2D
.L_loop:
    ldr	r0, =OBJ_PLTT + 0x60
    ldr	r1, =ui_ui_elements_pal
    movs	r2, #32
    bl	LoadDataInWordChuncks
    ldr	r0, =OBJ_VRAM + 0x6300
    ldr	r1, =ui_card_info_frame_small
    movs	r2, #8
    movs	r3, #8
    bl	LoadTiles2D
    ldr	r4, =OBJ_PLTT
    ldr	r1, =ui_system_debug_font_pal
    add	r0, r4, #0
    movs	r2, #32
    bl	LoadDataInWordChuncks
    movs	r0, #0
    strh	r0, [r4, #0]
    ldr	r0, =OBJ_PLTT + 0x40
.L_loop_2:
    ldr	r1, =ui_deck_sort_icons_pal
    movs	r2, #32
    bl	LoadDataInWordChuncks
    pop	{r4}
    pop	{r0}
    bx	r0
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
