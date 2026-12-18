.file "_F_080E92D4.S"
.thumb
F_080E92D4:
    push	{lr}
    sub	sp, #4
    bl	F_080E8A30
    bl	BgResetOffsets
    ldr	r1, =REG_BG0CNT
    movs	r2, #208
    lsl	r2, r2, #5
    add	r0, r2, #0
    strh	r0, [r1, #0]
    add	r1, #6
    ldr	r3, =0x00009E03
    add	r0, r3, #0
    strh	r0, [r1, #0]
    ldr	r0, =PLTT + 0x20
    ldr	r1, =bg_menu_b_pal_0
    movs	r2, #32
    bl	LoadDataInWordChuncks
    ldr	r0, =VRAM + 0x6820
    ldr	r1, =bg_menu_b
    movs	r2, #158
    lsl	r2, r2, #4
    bl	LoadDataInWordChuncks
.L_loop:
    ldr	r0, =VRAM + 0xF000
    ldr	r1, =bg_menu_b_map_1
    ldr	r2, =0x0000141E
    movs	r3, #208
    lsl	r3, r3, #2
    str	r3, [sp, #0]
    movs	r3, #1
    bl	F_080DC76C
    movs	r0, #160
    lsl	r0, r0, #19
    ldr	r1, =ui_system_debug_font_pal
    movs	r2, #32
    bl	LoadDataInWordChuncks
    bl	F_080E254C
    movs	r2, #128
    lsl	r2, r2, #19
    ldrh	r0, [r2, #0]
    movs	r3, #144
    lsl	r3, r3, #4
    add	r1, r3, #0
    orr	r0, r1
    strh	r0, [r2, #0]
    bl	F_080E6DF4
    movs	r0, #1
    add	sp, #4
    pop	{r1}
    bx	r1
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
