.file "_F_080AD6D4.S"
.thumb
    push	{lr}
    ldr	r0, =0x05000120
    ldr	r1, =ui_deck_stat_glyphs_pal
    movs	r2, #32
    bl	LoadDataInWordChuncks
    ldr	r0, =0x06009340
    ldr	r1, =ui_deck_stat_glyphs
    movs	r2, #160
    lsl	r2, r2, #2
    bl	LoadDataInWordChuncks
    ldr	r0, =0x05000140
    ldr	r1, =ui_deck_card_type_frames_pal
    movs	r2, #32
    bl	LoadDataInWordChuncks
    ldr	r0, =0x06008EC0
    ldr	r1, =ui_deck_card_type_frames
    movs	r2, #192
    lsl	r2, r2, #2
    bl	LoadDataInWordChuncks
    pop	{r0}
    bx	r0
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
