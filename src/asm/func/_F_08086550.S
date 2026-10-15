.file "_F_08086550.S"
.thumb
    push	{lr}
    ldr	r0, =0x06010400
    ldr	r1, =ui_card_info_frame
    movs	r2, #19
    movs	r3, #4
    bl	F_080E3D74
    ldr	r0, =0x05000280
    ldr	r1, =ui_card_info_frame_pal
    movs	r2, #32
    bl	LoadDataInWordChuncks
    ldr	r0, =0x06015180
    ldr	r1, =ui_card_info_digits
    movs	r2, #11
    movs	r3, #1
    bl	F_080E3D74
    ldr	r0, =0x05000220
    ldr	r1, =ui_card_info_lr_buttons_pal
    movs	r2, #32
    bl	LoadDataInWordChuncks
    ldr	r0, =0x06015300
    ldr	r1, =ui_card_info_lr_buttons
    movs	r2, #6
    movs	r3, #2
    bl	F_080E3D74
    pop	{r0}
    bx	r0
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
