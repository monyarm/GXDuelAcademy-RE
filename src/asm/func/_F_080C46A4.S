.file "_F_080C46A4.S"
.thumb
    push	{lr}
    ldr	r0, =0x05000180
    ldr	r1, =ui_pda_dp_digits_pal_normal
    movs	r2, #32
    bl	LoadDataInWordChuncks
    ldr	r0, =0x06008040
    ldr	r1, =ui_pda_dp_digits
    movs	r2, #224
    lsl	r2, r2, #2
    bl	LoadDataInWordChuncks
    ldr	r0, =0x050003C0
    ldr	r1, =ui_pda_record_labels_pal
    movs	r2, #32
    bl	LoadDataInWordChuncks
    ldr	r0, =0x060169C0
    ldr	r1, =ui_pda_record_labels
    movs	r2, #9
    movs	r3, #2
    bl	F_080E3D74
    ldr	r0, =0x050003E0
    ldr	r1, =ui_pda_hex_tiles_pal
    movs	r2, #32
    bl	LoadDataInWordChuncks
    ldr	r0, =0x06017180
    ldr	r1, =ui_pda_hex_tiles
    movs	r2, #8
    movs	r3, #4
    bl	F_080E3D74
    ldr	r0, =0x06017280
    ldr	r1, =ui_pda_hexagon
    movs	r2, #4
    movs	r3, #4
    bl	F_080E3D74
    ldr	r0, =0x05000340
    ldr	r1, =ui_pda_menu_icons_pal_0
    movs	r2, #128
    bl	LoadDataInWordChuncks
    ldr	r0, =0x06016800
    ldr	r1, =ui_pda_menu_icons
    movs	r2, #12
    movs	r3, #6
    bl	F_080E3D74
    ldr	r1, =0x0200A1D0
    movs	r0, #1
    ldrb	r1, [r1, #0]
    and	r0, r1
    cmp	r0, #0
    beq	.L_skip
    ldr	r0, =0x05000320
    ldr	r1, =ui_pda_icon_2_pal
    movs	r2, #32
    bl	LoadDataInWordChuncks
    ldr	r0, =0x06017300
    ldr	r1, =ui_pda_icon_2
    movs	r2, #4
    movs	r3, #4
    bl	F_080E3D74
    b	.L_return
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip:
    ldr	r0, =0x05000320
    ldr	r1, =ui_pda_vs_icons_pal
    movs	r2, #32
    bl	LoadDataInWordChuncks
    ldr	r0, =0x06017300
    ldr	r1, =ui_pda_vs_icons
    movs	r2, #6
    movs	r3, #3
    bl	F_080E3D74
.L_return:
    pop	{r0}
    bx	r0
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
