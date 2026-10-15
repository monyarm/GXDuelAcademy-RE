.file "_F_080D47C8.S"
.thumb
    push	{r4, lr}
    ldr	r0, =OBJ_VRAM + 0x5980
    ldr	r1, =ui_deck_count_digits
    movs	r2, #10
    movs	r3, #2
    bl	F_080E3D74
    ldr	r0, =OBJ_PLTT + 0x20
    ldr	r1, =ui_card_info_lr_buttons_pal
    movs	r2, #32
    bl	LoadDataInWordChuncks
    ldr	r0, =OBJ_VRAM + 0x6C00
    ldr	r1, =ui_deck_slots
    movs	r2, #12
    movs	r3, #5
    bl	F_080E3D74
    ldr	r0, =OBJ_VRAM + 0x5580
    ldr	r1, =ui_deck_meter_bar
    movs	r2, #10
    movs	r3, #1
    bl	F_080E3D74
    ldr	r0, =OBJ_PLTT + 0x80
    ldr	r1, =ui_deck_count_digits_pal
    movs	r2, #32
    bl	LoadDataInWordChuncks
    ldr	r0, =OBJ_VRAM + 0x400
    ldr	r1, =ui_deck_info_frame
    movs	r2, #19
    movs	r3, #4
    bl	F_080E3D74
    ldr	r0, =OBJ_VRAM + 0x5B00
    ldr	r1, =ui_deck_blue_bar
    movs	r2, #5
    movs	r3, #2
    bl	F_080E3D74
    ldr	r0, =OBJ_VRAM + 0x4F00
    ldr	r1, =ui_pack_complete_new
    movs	r2, #5
    movs	r3, #3
    bl	F_080E3D74
    ldr	r0, =OBJ_PLTT + 0x60
    ldr	r1, =ui_ui_elements_pal
    movs	r2, #32
    bl	LoadDataInWordChuncks
    ldr	r0, =OBJ_VRAM + 0x6300
    ldr	r1, =ui_card_info_frame_small
    movs	r2, #8
    movs	r3, #8
    bl	F_080E3D74
    ldr	r0, =OBJ_PLTT + 0x40
    ldr	r1, =ui_deck_sort_icons_pal
    movs	r2, #32
    bl	LoadDataInWordChuncks
    ldr	r0, =OBJ_PLTT + 0xE0
    ldr	r1, =ui_pack_ui_pack_digits_pal
    movs	r2, #32
    bl	LoadDataInWordChuncks
    ldr	r0, =OBJ_VRAM + 0x5180
    ldr	r4, =ui_ui_elements
    movs	r2, #160
    lsl	r2, r2, #1
    add	r1, r4, #0
    bl	LoadDataInWordChuncks
    ldr	r0, =OBJ_VRAM + 0x52C0
    movs	r1, #184
    lsl	r1, r1, #3
    add	r4, r4, r1
    add	r1, r4, #0
    movs	r2, #64
    bl	LoadDataInWordChuncks
    ldr	r4, =OBJ_PLTT
    ldr	r1, =ui_system_debug_font_pal
    add	r0, r4, #0
    movs	r2, #32
    bl	LoadDataInWordChuncks
    movs	r0, #0
    strh	r0, [r4, #0]
    pop	{r4}
    pop	{r0}
    bx	r0
    .ltorg
