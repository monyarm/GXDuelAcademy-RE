.file "_F_080C14DC.S"
.thumb
    push	{lr}
    ldr	r0, =OBJ_PLTT + 0xA0
    ldr	r1, =ui_deck_warning_box_pal
    movs	r2, #32
    bl	LoadDataInWordChuncks
    ldr	r0, =OBJ_VRAM + 0x2400
    ldr	r1, =ui_deck_warning_box
    movs	r2, #24
    movs	r3, #8
    bl	F_080E3D74
    pop	{r0}
    bx	r0
    .ltorg
